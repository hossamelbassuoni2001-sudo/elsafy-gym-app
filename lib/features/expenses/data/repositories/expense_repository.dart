import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/firestore_collections.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../../core/utils/cairo_time.dart';
import '../models/expense.dart';

abstract class ExpenseRepository {
  Stream<List<Expense>> watchExpensesForMonth({
    required int year,
    required int month,
  });

  Future<void> addExpense({
    required ExpenseCategory category,
    required double amount,
    required DateTime date,
    required String note,
    double? kwhReading,
    double? m3Reading,
    required String createdBy,
  });

  Future<void> updateExpense({
    required Expense existing,
    required ExpenseCategory category,
    required double amount,
    required DateTime date,
    required String note,
    double? kwhReading,
    double? m3Reading,
  });
}

class FirebaseExpenseRepository implements ExpenseRepository {
  FirebaseExpenseRepository(this._firestore);

  final FirebaseFirestore _firestore;

  Expense _fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = Map<String, dynamic>.from(doc.data()!);
    data['id'] = doc.id;
    for (final key in ['date', 'createdAt', 'updatedAt']) {
      final v = data[key];
      if (v is Timestamp) {
        data[key] = v.toDate().toIso8601String();
      }
    }
    return Expense.fromJson(data);
  }

  @override
  Stream<List<Expense>> watchExpensesForMonth({
    required int year,
    required int month,
  }) {
    final bounds = CairoTime.monthBoundsUtc(year, month);
    return _firestore
        .collection(FirestoreCollections.expenses)
        .where(
          'date',
          isGreaterThanOrEqualTo: Timestamp.fromDate(bounds.startUtc),
        )
        .where('date', isLessThan: Timestamp.fromDate(bounds.endUtc))
        .snapshots()
        .map((snap) {
      final list = snap.docs.map(_fromDoc).toList();
      list.sort((a, b) => b.date.compareTo(a.date));
      return list;
    });
  }

  @override
  Future<void> addExpense({
    required ExpenseCategory category,
    required double amount,
    required DateTime date,
    required String note,
    double? kwhReading,
    double? m3Reading,
    required String createdBy,
  }) async {
    if (amount <= 0) {
      throw const ValidationFailure('Amount must be greater than 0.');
    }
    final ref = _firestore.collection(FirestoreCollections.expenses).doc();
    await ref.set({
      'id': ref.id,
      'category': category.value,
      'amount': amount,
      'date': Timestamp.fromDate(date),
      'note': note.trim(),
      'kwhReading': category == ExpenseCategory.electricity ? kwhReading : null,
      'm3Reading': category == ExpenseCategory.water ? m3Reading : null,
      'createdBy': createdBy,
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  @override
  Future<void> updateExpense({
    required Expense existing,
    required ExpenseCategory category,
    required double amount,
    required DateTime date,
    required String note,
    double? kwhReading,
    double? m3Reading,
  }) async {
    if (amount <= 0) {
      throw const ValidationFailure('Amount must be greater than 0.');
    }
    await _firestore
        .collection(FirestoreCollections.expenses)
        .doc(existing.id)
        .update({
      'category': category.value,
      'amount': amount,
      'date': Timestamp.fromDate(date),
      'note': note.trim(),
      'kwhReading': category == ExpenseCategory.electricity ? kwhReading : null,
      'm3Reading': category == ExpenseCategory.water ? m3Reading : null,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }
}

class UnconfiguredExpenseRepository implements ExpenseRepository {
  @override
  Stream<List<Expense>> watchExpensesForMonth({
    required int year,
    required int month,
  }) =>
      Stream.value(const []);

  @override
  Future<void> addExpense({
    required ExpenseCategory category,
    required double amount,
    required DateTime date,
    required String note,
    double? kwhReading,
    double? m3Reading,
    required String createdBy,
  }) async {
    throw const UnknownFailure('Firebase is not configured.');
  }

  @override
  Future<void> updateExpense({
    required Expense existing,
    required ExpenseCategory category,
    required double amount,
    required DateTime date,
    required String note,
    double? kwhReading,
    double? m3Reading,
  }) async {
    throw const UnknownFailure('Firebase is not configured.');
  }
}

final expenseRepositoryProvider = Provider<ExpenseRepository>((ref) {
  if (Firebase.apps.isEmpty) {
    return UnconfiguredExpenseRepository();
  }
  return FirebaseExpenseRepository(FirebaseFirestore.instance);
});
