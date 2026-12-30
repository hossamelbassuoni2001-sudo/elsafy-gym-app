import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/firestore_collections.dart';
import '../../../../core/utils/cairo_time.dart';
import '../../../expenses/data/models/expense.dart';
import '../models/dashboard_metrics.dart';

abstract class DashboardRepository {
  Future<DashboardMetrics> fetchMetrics({
    required int year,
    required int month,
  });
}

class FirebaseDashboardRepository implements DashboardRepository {
  FirebaseDashboardRepository(this._firestore);

  final FirebaseFirestore _firestore;

  @override
  Future<DashboardMetrics> fetchMetrics({
    required int year,
    required int month,
  }) async {
    final bounds = CairoTime.monthBoundsUtc(year, month);
    final startTs = Timestamp.fromDate(bounds.startUtc);
    final endTs = Timestamp.fromDate(bounds.endUtc);
    final now = DateTime.now();
    final nowTs = Timestamp.fromDate(now);
    final soonTs = Timestamp.fromDate(now.add(const Duration(days: 7)));
    final todayKey = CairoTime.dateKey();

    // Bounded month queries + server-side count aggregations (avoids reading whole collections).
    final subsFuture = _firestore
        .collection(FirestoreCollections.subscriptions)
        .where('paidAt', isGreaterThanOrEqualTo: startTs)
        .where('paidAt', isLessThan: endTs)
        .get();

    final levelChangesFuture = _firestore
        .collection(FirestoreCollections.levelChanges)
        .where('changedAt', isGreaterThanOrEqualTo: startTs)
        .where('changedAt', isLessThan: endTs)
        .get();

    final expensesFuture = _firestore
        .collection(FirestoreCollections.expenses)
        .where('date', isGreaterThanOrEqualTo: startTs)
        .where('date', isLessThan: endTs)
        .get();

    final traineesCountFuture = _firestore
        .collection(FirestoreCollections.users)
        .where('role', isEqualTo: 'trainee')
        .where('active', isEqualTo: true)
        .count()
        .get();

    final trainersCountFuture = _firestore
        .collection(FirestoreCollections.users)
        .where('role', isEqualTo: 'trainer')
        .where('active', isEqualTo: true)
        .count()
        .get();

    final activeSubsCountFuture = _firestore
        .collection(FirestoreCollections.users)
        .where('role', isEqualTo: 'trainee')
        .where('active', isEqualTo: true)
        .where('subscriptionEndDate', isGreaterThanOrEqualTo: nowTs)
        .count()
        .get();

    final expiringSubsCountFuture = _firestore
        .collection(FirestoreCollections.users)
        .where('role', isEqualTo: 'trainee')
        .where('active', isEqualTo: true)
        .where('subscriptionEndDate', isGreaterThanOrEqualTo: nowTs)
        .where('subscriptionEndDate', isLessThanOrEqualTo: soonTs)
        .count()
        .get();

    final todayAttendanceFuture = _firestore
        .collection(FirestoreCollections.attendance)
        .where('dateKey', isEqualTo: todayKey)
        .get();

    final results = await Future.wait<dynamic>([
      subsFuture,
      levelChangesFuture,
      expensesFuture,
      traineesCountFuture,
      trainersCountFuture,
      activeSubsCountFuture,
      expiringSubsCountFuture,
      todayAttendanceFuture,
    ]);

    final subsSnap = results[0] as QuerySnapshot<Map<String, dynamic>>;
    final levelSnap = results[1] as QuerySnapshot<Map<String, dynamic>>;
    final expSnap = results[2] as QuerySnapshot<Map<String, dynamic>>;
    final traineesCountSnap = results[3] as AggregateQuerySnapshot;
    final trainersCountSnap = results[4] as AggregateQuerySnapshot;
    final activeSubsSnap = results[5] as AggregateQuerySnapshot;
    final expiringSubsSnap = results[6] as AggregateQuerySnapshot;
    final todayAttSnap = results[7] as QuerySnapshot<Map<String, dynamic>>;

    final subPayments = subsSnap.docs
        .map((d) => (d.data()['finalAmount'] as num?)?.toDouble() ?? 0.0)
        .toList();

    final levelPayments = levelSnap.docs
        .map((d) => (d.data()['priceDifference'] as num?)?.toDouble() ?? 0.0)
        .where((v) => v > 0)
        .toList();

    final expenses = expSnap.docs.map((doc) {
      final data = Map<String, dynamic>.from(doc.data());
      data['id'] = doc.id;
      for (final key in ['date', 'createdAt', 'updatedAt']) {
        final v = data[key];
        if (v is Timestamp) data[key] = v.toDate().toIso8601String();
      }
      return Expense.fromJson(data);
    }).toList();

    final liveOccupancy = todayAttSnap.docs
        .where((d) => d.data()['status'] == 'active')
        .length;

    return DashboardCalculator.compute(
      year: year,
      month: month,
      subscriptionPayments: subPayments,
      levelChangePayments: levelPayments,
      monthExpenses: expenses,
      activeSubscriptions: activeSubsSnap.count ?? 0,
      expiringSubscriptions: expiringSubsSnap.count ?? 0,
      traineesCount: traineesCountSnap.count ?? 0,
      trainersCount: trainersCountSnap.count ?? 0,
      liveOccupancy: liveOccupancy,
      todayAttendance: todayAttSnap.docs.length,
    );
  }
}

class UnconfiguredDashboardRepository implements DashboardRepository {
  @override
  Future<DashboardMetrics> fetchMetrics({
    required int year,
    required int month,
  }) async {
    return DashboardMetrics(
      year: year,
      month: month,
      revenue: 0,
      expenses: 0,
      electricityKwh: 0,
      electricityCost: 0,
      waterM3: 0,
      waterCost: 0,
      activeSubscriptions: 0,
      expiringSubscriptions: 0,
      traineesCount: 0,
      trainersCount: 0,
      liveOccupancy: 0,
      todayAttendance: 0,
      expensesByCategory: const {},
    );
  }
}

final dashboardRepositoryProvider = Provider<DashboardRepository>((ref) {
  if (Firebase.apps.isEmpty) {
    return UnconfiguredDashboardRepository();
  }
  return FirebaseDashboardRepository(FirebaseFirestore.instance);
});
