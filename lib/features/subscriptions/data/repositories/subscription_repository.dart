import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/firestore_collections.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../../core/utils/code_generator.dart';
import '../../../auth/data/models/app_user.dart';
import '../../../auth/data/models/user_role.dart';
import '../../../auth/data/services/secondary_firebase_app_service.dart';
import '../models/level_change_log.dart';
import '../models/subscription.dart';
import '../models/subscription_creation_result.dart';

/// Repository for trainee management, subscriptions, renewals, and level changes.
abstract class SubscriptionRepository {
  Stream<List<AppUser>> watchTrainees();
  Stream<AppUser?> watchTrainee(String traineeId);
  Stream<List<Subscription>> watchSubscriptions();
  Stream<Subscription?> watchSubscription(String subscriptionId);
  Stream<List<Subscription>> watchTraineeSubscriptions(String traineeId);
  Stream<List<LevelChangeLog>> watchLevelChanges(String traineeId);

  Future<SubscriptionCreationResult> createTraineeWithSubscription({
    required String name,
    required String email,
    required String phone,
    required TraineeLevel level,
    required int durationMonths,
    required double basePrice,
    required double discountAmount,
    required double finalAmount,
    String? discountId,
    String? discountTitle,
    required String recordedBy,
    required String recordedByName,
  });

  Future<SubscriptionCreationResult> renewSubscription({
    required AppUser trainee,
    required TraineeLevel level,
    required int durationMonths,
    required double basePrice,
    required double discountAmount,
    required double finalAmount,
    String? discountId,
    String? discountTitle,
    required String recordedBy,
    required String recordedByName,
  });

  Future<void> changeTraineeLevel({
    required AppUser trainee,
    required TraineeLevel toLevel,
    required double priceDifference,
    required String changedBy,
    required String changedByName,
  });
}

class FirebaseSubscriptionRepository implements SubscriptionRepository {
  FirebaseSubscriptionRepository({
    required FirebaseFirestore firestore,
    required SecondaryFirebaseAppService secondaryAuthService,
  }) : this._(firestore, secondaryAuthService);

  FirebaseSubscriptionRepository._(this._firestore, this._secondaryAuthService);

  final FirebaseFirestore _firestore;
  final SecondaryFirebaseAppService _secondaryAuthService;

  AppUser _userFromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = Map<String, dynamic>.from(doc.data()!);
    data['uid'] = doc.id;
    final subEnd = data['subscriptionEndDate'];
    if (subEnd is Timestamp) {
      data['subscriptionEndDate'] = subEnd.toDate().toIso8601String();
    }
    return AppUser.fromJson(data);
  }

  Subscription _subFromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = Map<String, dynamic>.from(doc.data()!);
    data['id'] = doc.id;
    for (final key in ['startDate', 'endDate', 'paidAt']) {
      final v = data[key];
      if (v is Timestamp) {
        data[key] = v.toDate().toIso8601String();
      }
    }
    return Subscription.fromJson(data);
  }

  LevelChangeLog _levelChangeFromDoc(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = Map<String, dynamic>.from(doc.data()!);
    data['id'] = doc.id;
    final changedAt = data['changedAt'];
    if (changedAt is Timestamp) {
      data['changedAt'] = changedAt.toDate().toIso8601String();
    }
    return LevelChangeLog.fromJson(data);
  }

  @override
  Stream<List<AppUser>> watchTrainees() {
    return _firestore
        .collection(FirestoreCollections.users)
        .where('role', isEqualTo: UserRole.trainee.value)
        .snapshots()
        .map((snap) => snap.docs.map(_userFromDoc).toList());
  }

  @override
  Stream<AppUser?> watchTrainee(String traineeId) {
    return _firestore
        .collection(FirestoreCollections.users)
        .doc(traineeId)
        .snapshots()
        .map((doc) => doc.exists && doc.data() != null ? _userFromDoc(doc) : null);
  }

  @override
  Stream<List<Subscription>> watchSubscriptions() {
    return _firestore
        .collection(FirestoreCollections.subscriptions)
        .orderBy('paidAt', descending: true)
        .snapshots()
        .map((snap) => snap.docs.map(_subFromDoc).toList());
  }

  @override
  Stream<Subscription?> watchSubscription(String subscriptionId) {
    return _firestore
        .collection(FirestoreCollections.subscriptions)
        .doc(subscriptionId)
        .snapshots()
        .map((doc) => doc.exists && doc.data() != null ? _subFromDoc(doc) : null);
  }

  @override
  Stream<List<Subscription>> watchTraineeSubscriptions(String traineeId) {
    return _firestore
        .collection(FirestoreCollections.subscriptions)
        .where('traineeId', isEqualTo: traineeId)
        .snapshots()
        .map((snap) {
      final list = snap.docs.map(_subFromDoc).toList();
      list.sort((a, b) => b.endDate.compareTo(a.endDate));
      return list;
    });
  }

  @override
  Stream<List<LevelChangeLog>> watchLevelChanges(String traineeId) {
    return _firestore
        .collection(FirestoreCollections.levelChanges)
        .where('traineeId', isEqualTo: traineeId)
        .snapshots()
        .map((snap) => snap.docs.map(_levelChangeFromDoc).toList());
  }

  @override
  Future<SubscriptionCreationResult> createTraineeWithSubscription({
    required String name,
    required String email,
    required String phone,
    required TraineeLevel level,
    required int durationMonths,
    required double basePrice,
    required double discountAmount,
    required double finalAmount,
    String? discountId,
    String? discountTitle,
    required String recordedBy,
    required String recordedByName,
  }) async {
    try {
      final tempPassword = CodeGenerator.generateTemporaryPassword();
      final uid = await _secondaryAuthService.createAuthUser(
        email: email,
        temporaryPassword: tempPassword,
      );
      final qrToken = CodeGenerator.generateQrToken();
      final checkInCode = CodeGenerator.generateCheckInCode();

      final now = DateTime.now();
      final endDate = DateTime(
        now.year,
        now.month + durationMonths,
        now.day,
        23,
        59,
        59,
      );

      final userRef =
          _firestore.collection(FirestoreCollections.users).doc(uid);
      final subRef =
          _firestore.collection(FirestoreCollections.subscriptions).doc();

      final batch = _firestore.batch();
      batch.set(userRef, {
        'uid': uid,
        'name': name.trim(),
        'email': email.trim(),
        'phone': phone.trim(),
        'role': UserRole.trainee.value,
        'active': true,
        'level': level.value,
        'qrToken': qrToken,
        'checkInCode': checkInCode,
        'currentSubscriptionId': subRef.id,
        'subscriptionEndDate': Timestamp.fromDate(endDate),
        'mustChangePassword': true,
        'createdBy': recordedBy,
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });

      batch.set(subRef, {
        'id': subRef.id,
        'traineeId': uid,
        'traineeName': name.trim(),
        'level': level.value,
        'durationMonths': durationMonths,
        'startDate': Timestamp.fromDate(now),
        'endDate': Timestamp.fromDate(endDate),
        'basePrice': basePrice,
        'discountId': discountId,
        'discountTitle': discountTitle,
        'discountAmount': discountAmount,
        'finalAmount': finalAmount,
        'recordedBy': recordedBy,
        'recordedByName': recordedByName,
        'isRenewal': false,
        'paidAt': FieldValue.serverTimestamp(),
        'createdAt': FieldValue.serverTimestamp(),
      });

      await batch.commit();

      final trainee = AppUser(
        uid: uid,
        name: name.trim(),
        email: email.trim(),
        phone: phone.trim(),
        role: UserRole.trainee,
        level: level,
        qrToken: qrToken,
        checkInCode: checkInCode,
        currentSubscriptionId: subRef.id,
        subscriptionEndDate: endDate,
        mustChangePassword: true,
      );

      final subscription = Subscription(
        id: subRef.id,
        traineeId: uid,
        traineeName: name.trim(),
        level: level,
        durationMonths: durationMonths,
        startDate: now,
        endDate: endDate,
        basePrice: basePrice,
        discountId: discountId,
        discountTitle: discountTitle,
        discountAmount: discountAmount,
        finalAmount: finalAmount,
        recordedBy: recordedBy,
        recordedByName: recordedByName,
        isRenewal: false,
        paidAt: now,
      );

      return SubscriptionCreationResult(
        trainee: trainee,
        subscription: subscription,
        temporaryPassword: tempPassword,
      );
    } catch (e) {
      throw FirebaseErrorMapper.mapAuth(e);
    }
  }

  @override
  Future<SubscriptionCreationResult> renewSubscription({
    required AppUser trainee,
    required TraineeLevel level,
    required int durationMonths,
    required double basePrice,
    required double discountAmount,
    required double finalAmount,
    String? discountId,
    String? discountTitle,
    required String recordedBy,
    required String recordedByName,
  }) async {
    try {
      final now = DateTime.now();
      final baseStart = (trainee.subscriptionEndDate != null &&
              trainee.subscriptionEndDate!.isAfter(now))
          ? trainee.subscriptionEndDate!
          : now;
      final endDate = DateTime(
        baseStart.year,
        baseStart.month + durationMonths,
        baseStart.day,
        23,
        59,
        59,
      );

      final userRef =
          _firestore.collection(FirestoreCollections.users).doc(trainee.uid);
      final subRef =
          _firestore.collection(FirestoreCollections.subscriptions).doc();

      final batch = _firestore.batch();
      batch.update(userRef, {
        'level': level.value,
        'currentSubscriptionId': subRef.id,
        'subscriptionEndDate': Timestamp.fromDate(endDate),
        'updatedAt': FieldValue.serverTimestamp(),
      });
      batch.set(subRef, {
        'id': subRef.id,
        'traineeId': trainee.uid,
        'traineeName': trainee.name,
        'level': level.value,
        'durationMonths': durationMonths,
        'startDate': Timestamp.fromDate(baseStart),
        'endDate': Timestamp.fromDate(endDate),
        'basePrice': basePrice,
        'discountId': discountId,
        'discountTitle': discountTitle,
        'discountAmount': discountAmount,
        'finalAmount': finalAmount,
        'recordedBy': recordedBy,
        'recordedByName': recordedByName,
        'isRenewal': true,
        'paidAt': FieldValue.serverTimestamp(),
        'createdAt': FieldValue.serverTimestamp(),
      });

      await batch.commit();

      final updatedTrainee = trainee.copyWith(
        level: level,
        currentSubscriptionId: subRef.id,
        subscriptionEndDate: endDate,
      );
      final subscription = Subscription(
        id: subRef.id,
        traineeId: trainee.uid,
        traineeName: trainee.name,
        level: level,
        durationMonths: durationMonths,
        startDate: baseStart,
        endDate: endDate,
        basePrice: basePrice,
        discountId: discountId,
        discountTitle: discountTitle,
        discountAmount: discountAmount,
        finalAmount: finalAmount,
        recordedBy: recordedBy,
        recordedByName: recordedByName,
        isRenewal: true,
        paidAt: now,
      );

      return SubscriptionCreationResult(
        trainee: updatedTrainee,
        subscription: subscription,
      );
    } catch (e) {
      throw FirebaseErrorMapper.mapAuth(e);
    }
  }

  @override
  Future<void> changeTraineeLevel({
    required AppUser trainee,
    required TraineeLevel toLevel,
    required double priceDifference,
    required String changedBy,
    required String changedByName,
  }) async {
    final fromLevel = trainee.level ?? TraineeLevel.regular;
    if (fromLevel == toLevel) return;

    final userRef =
        _firestore.collection(FirestoreCollections.users).doc(trainee.uid);
    final logRef =
        _firestore.collection(FirestoreCollections.levelChanges).doc();

    final batch = _firestore.batch();
    batch.update(userRef, {
      'level': toLevel.value,
      'updatedAt': FieldValue.serverTimestamp(),
    });
    batch.set(logRef, {
      'id': logRef.id,
      'traineeId': trainee.uid,
      'subscriptionId': trainee.currentSubscriptionId ?? '',
      'fromLevel': fromLevel.value,
      'toLevel': toLevel.value,
      'priceDifference': toLevel == TraineeLevel.vip ? priceDifference : 0,
      'changedBy': changedBy,
      'changedByName': changedByName,
      'changedAt': FieldValue.serverTimestamp(),
    });
    await batch.commit();
  }
}

class UnconfiguredSubscriptionRepository implements SubscriptionRepository {
  @override
  Stream<List<AppUser>> watchTrainees() => Stream.value(const []);

  @override
  Stream<AppUser?> watchTrainee(String traineeId) => Stream.value(null);

  @override
  Stream<List<Subscription>> watchSubscriptions() => Stream.value(const []);

  @override
  Stream<Subscription?> watchSubscription(String subscriptionId) =>
      Stream.value(null);

  @override
  Stream<List<Subscription>> watchTraineeSubscriptions(String traineeId) =>
      Stream.value(const []);

  @override
  Stream<List<LevelChangeLog>> watchLevelChanges(String traineeId) =>
      Stream.value(const []);

  @override
  Future<SubscriptionCreationResult> createTraineeWithSubscription({
    required String name,
    required String email,
    required String phone,
    required TraineeLevel level,
    required int durationMonths,
    required double basePrice,
    required double discountAmount,
    required double finalAmount,
    String? discountId,
    String? discountTitle,
    required String recordedBy,
    required String recordedByName,
  }) async {
    throw const AuthFailure('Firebase is not configured yet.');
  }

  @override
  Future<SubscriptionCreationResult> renewSubscription({
    required AppUser trainee,
    required TraineeLevel level,
    required int durationMonths,
    required double basePrice,
    required double discountAmount,
    required double finalAmount,
    String? discountId,
    String? discountTitle,
    required String recordedBy,
    required String recordedByName,
  }) async {
    throw const AuthFailure('Firebase is not configured yet.');
  }

  @override
  Future<void> changeTraineeLevel({
    required AppUser trainee,
    required TraineeLevel toLevel,
    required double priceDifference,
    required String changedBy,
    required String changedByName,
  }) async {}
}

final subscriptionRepositoryProvider = Provider<SubscriptionRepository>((ref) {
  if (Firebase.apps.isEmpty) {
    return UnconfiguredSubscriptionRepository();
  }
  return FirebaseSubscriptionRepository(
    firestore: FirebaseFirestore.instance,
    secondaryAuthService: SecondaryFirebaseAppService(),
  );
});
