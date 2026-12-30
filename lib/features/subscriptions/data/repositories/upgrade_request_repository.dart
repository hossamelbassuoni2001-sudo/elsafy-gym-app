import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/firestore_collections.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../../core/utils/code_generator.dart';
import '../../../auth/data/models/app_user.dart';
import '../../../auth/data/models/user_role.dart';
import '../../../discounts/data/models/discount.dart';
import '../models/subscription.dart';
import '../models/upgrade_request.dart';

/// Pure pricing helper used by both Trainee preview and Trainer server-verified confirmation.
abstract final class VipUpgradePricing {
  static double computeRemainingDaysPrice({
    required DateTime? subscriptionEndDate,
    double regularMonthly = GymPricing.regularMonthlyEgp,
    double vipMonthly = GymPricing.vipMonthlyEgp,
    double discountPercent = 0,
    DateTime? now,
  }) {
    final ref = now ?? DateTime.now();
    if (subscriptionEndDate == null || !subscriptionEndDate.isAfter(ref)) {
      return 0;
    }
    final daysLeft = subscriptionEndDate.difference(ref).inDays.clamp(1, 365);
    final dailyDiff = (vipMonthly - regularMonthly) / 30.0;
    final raw = (dailyDiff * daysLeft).roundToDouble();
    final discount = raw * (discountPercent / 100.0);
    return (raw - discount).clamp(0, raw).roundToDouble();
  }

  static double computeRenewAsVipPrice({
    required int durationMonths,
    double vipMonthly = GymPricing.vipMonthlyEgp,
    double discountPercent = 0,
  }) {
    final raw = vipMonthly * durationMonths;
    final discount = raw * (discountPercent / 100.0);
    return (raw - discount).clamp(0, raw).roundToDouble();
  }
}

abstract class UpgradeRequestRepository {
  Stream<List<UpgradeRequest>> watchMyRequests(String traineeId);
  Stream<List<UpgradeRequest>> watchPendingRequests();

  Future<UpgradeRequest> createRequest({
    required AppUser trainee,
    required UpgradeType type,
    int durationMonths = 1,
  });

  Future<void> cancelRequest(String requestId);

  /// Trainer confirms request: recalculates price from stored gym plans and
  /// active VIP discounts rather than trusting any client-submitted amount.
  Future<double> confirmRequest({
    required UpgradeRequest request,
    required String trainerUid,
    required String trainerName,
  });

  Future<void> rejectRequest({
    required String requestId,
    required String trainerUid,
  });
}

class FirebaseUpgradeRequestRepository implements UpgradeRequestRepository {
  FirebaseUpgradeRequestRepository(this._firestore);

  final FirebaseFirestore _firestore;

  UpgradeRequest _fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = Map<String, dynamic>.from(doc.data()!);
    data['id'] = doc.id;
    for (final key in ['requestedAt', 'reviewedAt']) {
      final v = data[key];
      if (v is Timestamp) {
        data[key] = v.toDate().toIso8601String();
      }
    }
    return UpgradeRequest.fromJson(data);
  }

  @override
  Stream<List<UpgradeRequest>> watchMyRequests(String traineeId) {
    return _firestore
        .collection(FirestoreCollections.upgradeRequests)
        .where('traineeId', isEqualTo: traineeId)
        .snapshots()
        .map((snap) {
      final list = snap.docs.map(_fromDoc).toList();
      list.sort(
        (a, b) => (b.requestedAt ?? DateTime(2000))
            .compareTo(a.requestedAt ?? DateTime(2000)),
      );
      return list;
    });
  }

  @override
  Stream<List<UpgradeRequest>> watchPendingRequests() {
    return _firestore
        .collection(FirestoreCollections.upgradeRequests)
        .where('status', isEqualTo: UpgradeRequestStatus.pending.value)
        .snapshots()
        .map((snap) => snap.docs.map(_fromDoc).toList());
  }

  Future<(double regularMonthly, double vipMonthly, List<Discount> vipDiscounts)>
      _loadStoredPricing() async {
    final gymDoc = await _firestore
        .collection(FirestoreCollections.settings)
        .doc(FirestoreCollections.gymSettingsDoc)
        .get();
    final gymData = gymDoc.data();
    final regularMonthly =
        (gymData?['regularMonthlyPrice'] as num?)?.toDouble() ??
            GymPricing.regularMonthlyEgp;
    final vipMonthly = (gymData?['vipMonthlyPrice'] as num?)?.toDouble() ??
        GymPricing.vipMonthlyEgp;

    final discSnap = await _firestore
        .collection(FirestoreCollections.discounts)
        .where('active', isEqualTo: true)
        .get();

    final vipDiscounts = <Discount>[];
    for (final d in discSnap.docs) {
      final data = Map<String, dynamic>.from(d.data());
      data['id'] = d.id;
      for (final key in ['startDate', 'endDate', 'createdAt']) {
        final v = data[key];
        if (v is Timestamp) {
          data[key] = v.toDate().toIso8601String();
        }
      }
      final discount = Discount.fromJson(data);
      if (DiscountCalculator.isApplicable(
        discount: discount,
        level: TraineeLevel.vip,
      )) {
        vipDiscounts.add(discount);
      }
    }

    return (regularMonthly, vipMonthly, vipDiscounts);
  }

  @override
  Future<UpgradeRequest> createRequest({
    required AppUser trainee,
    required UpgradeType type,
    int durationMonths = 1,
  }) async {
    try {
      final (regularMonthly, vipMonthly, vipDiscounts) =
          await _loadStoredPricing();
      final rawAmount = type == UpgradeType.remainingDays
          ? VipUpgradePricing.computeRemainingDaysPrice(
              subscriptionEndDate: trainee.subscriptionEndDate,
              regularMonthly: regularMonthly,
              vipMonthly: vipMonthly,
            )
          : VipUpgradePricing.computeRenewAsVipPrice(
              durationMonths: durationMonths,
              vipMonthly: vipMonthly,
            );
      final best = DiscountCalculator.bestApplicableDiscount(
        discounts: vipDiscounts,
        basePrice: rawAmount,
        level: TraineeLevel.vip,
      );
      final estimated = DiscountCalculator.applyDiscount(
        basePrice: rawAmount,
        discount: best,
        level: TraineeLevel.vip,
      ).finalAmount;

      final docRef =
          _firestore.collection(FirestoreCollections.upgradeRequests).doc();
      final code = 'REQ-${CodeGenerator.generateCheckInCode().substring(0, 4)}';

      await docRef.set({
        'id': docRef.id,
        'requestCode': code,
        'traineeId': trainee.uid,
        'traineeName': trainee.name,
        'type': type.value,
        'durationMonths': durationMonths,
        'estimatedAmount': estimated,
        'status': UpgradeRequestStatus.pending.value,
        'requestedAt': FieldValue.serverTimestamp(),
      });

      return UpgradeRequest(
        id: docRef.id,
        requestCode: code,
        traineeId: trainee.uid,
        traineeName: trainee.name,
        type: type,
        durationMonths: durationMonths,
        estimatedAmount: estimated,
        status: UpgradeRequestStatus.pending,
        requestedAt: DateTime.now(),
      );
    } catch (e) {
      throw UnknownFailure(e.toString());
    }
  }

  @override
  Future<void> cancelRequest(String requestId) async {
    await _firestore
        .collection(FirestoreCollections.upgradeRequests)
        .doc(requestId)
        .update({'status': UpgradeRequestStatus.cancelled.value});
  }

  @override
  Future<double> confirmRequest({
    required UpgradeRequest request,
    required String trainerUid,
    required String trainerName,
  }) async {
    final (regularMonthly, vipMonthly, vipDiscounts) =
        await _loadStoredPricing();

    final userRef = _firestore
        .collection(FirestoreCollections.users)
        .doc(request.traineeId);
    final reqRef = _firestore
        .collection(FirestoreCollections.upgradeRequests)
        .doc(request.id);

    final userSnap = await userRef.get();
    final userData = userSnap.data();
    if (userData == null) {
      throw const AuthFailure('Trainee not found');
    }

    final currentEnd =
        (userData['subscriptionEndDate'] as Timestamp?)?.toDate();
    final now = DateTime.now();

    final rawAmount = request.type == UpgradeType.remainingDays
        ? VipUpgradePricing.computeRemainingDaysPrice(
            subscriptionEndDate: currentEnd,
            regularMonthly: regularMonthly,
            vipMonthly: vipMonthly,
            now: now,
          )
        : VipUpgradePricing.computeRenewAsVipPrice(
            durationMonths: request.durationMonths,
            vipMonthly: vipMonthly,
          );

    final bestDiscount = DiscountCalculator.bestApplicableDiscount(
      discounts: vipDiscounts,
      basePrice: rawAmount,
      level: TraineeLevel.vip,
      now: now,
    );
    final pricing = DiscountCalculator.applyDiscount(
      basePrice: rawAmount,
      discount: bestDiscount,
      level: TraineeLevel.vip,
      now: now,
    );
    final recalculated = pricing.finalAmount;

    final batch = _firestore.batch();

    if (request.type == UpgradeType.remainingDays) {
      batch.update(userRef, {
        'level': TraineeLevel.vip.value,
        'updatedAt': FieldValue.serverTimestamp(),
      });
      final logRef =
          _firestore.collection(FirestoreCollections.levelChanges).doc();
      batch.set(logRef, {
        'id': logRef.id,
        'traineeId': request.traineeId,
        'subscriptionId': userData['currentSubscriptionId'] ?? '',
        'fromLevel': TraineeLevel.regular.value,
        'toLevel': TraineeLevel.vip.value,
        'priceDifference': recalculated,
        'changedBy': trainerUid,
        'changedByName': trainerName,
        'changedAt': FieldValue.serverTimestamp(),
      });
    } else {
      final baseStart =
          (currentEnd != null && currentEnd.isAfter(now)) ? currentEnd : now;
      final newEnd = DateTime(
        baseStart.year,
        baseStart.month + request.durationMonths,
        baseStart.day,
        23,
        59,
        59,
      );
      final subRef =
          _firestore.collection(FirestoreCollections.subscriptions).doc();
      final basePrice = vipMonthly * request.durationMonths;
      batch.update(userRef, {
        'level': TraineeLevel.vip.value,
        'currentSubscriptionId': subRef.id,
        'subscriptionEndDate': Timestamp.fromDate(newEnd),
        'updatedAt': FieldValue.serverTimestamp(),
      });
      batch.set(subRef, {
        'id': subRef.id,
        'traineeId': request.traineeId,
        'traineeName': request.traineeName,
        'level': TraineeLevel.vip.value,
        'durationMonths': request.durationMonths,
        'startDate': Timestamp.fromDate(baseStart),
        'endDate': Timestamp.fromDate(newEnd),
        'basePrice': basePrice,
        'discountAmount': pricing.discountAmount,
        'finalAmount': recalculated,
        'discountId': bestDiscount?.id,
        'discountTitle': bestDiscount?.name,
        'recordedBy': trainerUid,
        'recordedByName': trainerName,
        'isRenewal': true,
        'paidAt': FieldValue.serverTimestamp(),
        'createdAt': FieldValue.serverTimestamp(),
      });
    }

    batch.update(reqRef, {
      'status': UpgradeRequestStatus.approved.value,
      'confirmedAmount': recalculated,
      'reviewedBy': trainerUid,
      'reviewedAt': FieldValue.serverTimestamp(),
    });

    await batch.commit();
    return recalculated;
  }

  @override
  Future<void> rejectRequest({
    required String requestId,
    required String trainerUid,
  }) async {
    await _firestore
        .collection(FirestoreCollections.upgradeRequests)
        .doc(requestId)
        .update({
      'status': UpgradeRequestStatus.rejected.value,
      'reviewedBy': trainerUid,
      'reviewedAt': FieldValue.serverTimestamp(),
    });
  }
}

class UnconfiguredUpgradeRequestRepository implements UpgradeRequestRepository {
  @override
  Stream<List<UpgradeRequest>> watchMyRequests(String traineeId) =>
      Stream.value(const []);

  @override
  Stream<List<UpgradeRequest>> watchPendingRequests() =>
      Stream.value(const []);

  @override
  Future<UpgradeRequest> createRequest({
    required AppUser trainee,
    required UpgradeType type,
    int durationMonths = 1,
  }) async {
    throw const AuthFailure('Not configured');
  }

  @override
  Future<void> cancelRequest(String requestId) async {}

  @override
  Future<double> confirmRequest({
    required UpgradeRequest request,
    required String trainerUid,
    required String trainerName,
  }) async =>
      0;

  @override
  Future<void> rejectRequest({
    required String requestId,
    required String trainerUid,
  }) async {}
}

final upgradeRequestRepositoryProvider =
    Provider<UpgradeRequestRepository>((ref) {
  if (Firebase.apps.isEmpty) {
    return UnconfiguredUpgradeRequestRepository();
  }
  return FirebaseUpgradeRequestRepository(FirebaseFirestore.instance);
});
