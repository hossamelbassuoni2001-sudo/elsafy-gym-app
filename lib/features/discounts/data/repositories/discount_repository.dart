import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/firestore_collections.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../auth/data/models/user_role.dart';
import '../models/discount.dart';

abstract class DiscountRepository {
  Stream<List<Discount>> watchDiscounts();

  Stream<List<Discount>> watchApplicableDiscounts(TraineeLevel level);

  Future<void> createDiscount({
    required String name,
    required DiscountType type,
    required double value,
    required DateTime startDate,
    required DateTime endDate,
    required DiscountTarget appliesTo,
    required String createdBy,
  });

  Future<void> toggleActive(String discountId, bool active);
}

class FirebaseDiscountRepository implements DiscountRepository {
  FirebaseDiscountRepository(this._firestore);

  final FirebaseFirestore _firestore;

  Discount _fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = Map<String, dynamic>.from(doc.data()!);
    data['id'] = doc.id;
    for (final key in ['startDate', 'endDate', 'createdAt']) {
      final v = data[key];
      if (v is Timestamp) {
        data[key] = v.toDate().toIso8601String();
      }
    }
    return Discount.fromJson(data);
  }

  @override
  Stream<List<Discount>> watchDiscounts() {
    return _firestore
        .collection(FirestoreCollections.discounts)
        .snapshots()
        .map((snap) {
      final list = snap.docs.map(_fromDoc).toList();
      list.sort(
        (a, b) => (b.createdAt ?? b.startDate)
            .compareTo(a.createdAt ?? a.startDate),
      );
      return list;
    });
  }

  @override
  Stream<List<Discount>> watchApplicableDiscounts(TraineeLevel level) {
    return watchDiscounts().map(
      (list) => list
          .where((d) => DiscountCalculator.isApplicable(discount: d, level: level))
          .toList(),
    );
  }

  @override
  Future<void> createDiscount({
    required String name,
    required DiscountType type,
    required double value,
    required DateTime startDate,
    required DateTime endDate,
    required DiscountTarget appliesTo,
    required String createdBy,
  }) async {
    final trimmedName = name.trim();
    if (trimmedName.isEmpty) {
      throw const ValidationFailure('Discount name is required.');
    }
    if (value <= 0) {
      throw const ValidationFailure('Discount value must be greater than 0.');
    }
    if (type == DiscountType.percentage && value > 100) {
      throw const ValidationFailure('Percentage cannot exceed 100%.');
    }
    if (endDate.isBefore(startDate)) {
      throw const ValidationFailure('End date must be after start date.');
    }

    final ref = _firestore.collection(FirestoreCollections.discounts).doc();
    await ref.set({
      'id': ref.id,
      'name': trimmedName,
      'type': type.value,
      'value': value,
      'startDate': Timestamp.fromDate(
        DateTime(startDate.year, startDate.month, startDate.day),
      ),
      'endDate': Timestamp.fromDate(
        DateTime(endDate.year, endDate.month, endDate.day, 23, 59, 59, 999),
      ),
      'appliesTo': appliesTo.value,
      'active': true,
      'createdBy': createdBy,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  @override
  Future<void> toggleActive(String discountId, bool active) async {
    await _firestore
        .collection(FirestoreCollections.discounts)
        .doc(discountId)
        .update({'active': active});
  }
}

class UnconfiguredDiscountRepository implements DiscountRepository {
  @override
  Stream<List<Discount>> watchDiscounts() => Stream.value(const []);

  @override
  Stream<List<Discount>> watchApplicableDiscounts(TraineeLevel level) =>
      Stream.value(const []);

  @override
  Future<void> createDiscount({
    required String name,
    required DiscountType type,
    required double value,
    required DateTime startDate,
    required DateTime endDate,
    required DiscountTarget appliesTo,
    required String createdBy,
  }) async {
    throw const UnknownFailure('Firebase is not configured.');
  }

  @override
  Future<void> toggleActive(String discountId, bool active) async {}
}

final discountRepositoryProvider = Provider<DiscountRepository>((ref) {
  if (Firebase.apps.isEmpty) {
    return UnconfiguredDiscountRepository();
  }
  return FirebaseDiscountRepository(FirebaseFirestore.instance);
});
