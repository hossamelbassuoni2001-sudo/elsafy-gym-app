import '../../../expenses/data/models/expense.dart';

/// Immutable Admin Dashboard metrics for a selected month in `Africa/Cairo`.
class DashboardMetrics {
  const DashboardMetrics({
    required this.year,
    required this.month,
    required this.revenue,
    required this.expenses,
    required this.electricityKwh,
    required this.electricityCost,
    required this.waterM3,
    required this.waterCost,
    required this.activeSubscriptions,
    required this.expiringSubscriptions,
    required this.traineesCount,
    required this.trainersCount,
    required this.liveOccupancy,
    required this.todayAttendance,
    required this.expensesByCategory,
  });

  final int year;
  final int month;
  final double revenue;
  final double expenses;
  final double electricityKwh;
  final double electricityCost;
  final double waterM3;
  final double waterCost;
  final int activeSubscriptions;
  final int expiringSubscriptions;
  final int traineesCount;
  final int trainersCount;
  final int liveOccupancy;
  final int todayAttendance;
  final Map<ExpenseCategory, double> expensesByCategory;

  double get netProfit => revenue - expenses;
  bool get isEmptyMonth => revenue == 0 && expenses == 0;
}

/// Pure financial & utility aggregator (unit-testable).
abstract final class DashboardCalculator {
  static DashboardMetrics compute({
    required int year,
    required int month,
    required List<double> subscriptionPayments,
    required List<double> levelChangePayments,
    required List<Expense> monthExpenses,
    required int activeSubscriptions,
    required int expiringSubscriptions,
    required int traineesCount,
    required int trainersCount,
    required int liveOccupancy,
    required int todayAttendance,
  }) {
    final subRev = subscriptionPayments.fold<double>(0, (s, v) => s + v);
    final upgradeRev = levelChangePayments.fold<double>(0, (s, v) => s + v);
    final revenue = subRev + upgradeRev;

    double totalExpenses = 0;
    double kwh = 0;
    double elecCost = 0;
    double m3 = 0;
    double waterCost = 0;
    final byCategory = <ExpenseCategory, double>{};

    for (final e in monthExpenses) {
      totalExpenses += e.amount;
      byCategory[e.category] = (byCategory[e.category] ?? 0) + e.amount;
      if (e.category == ExpenseCategory.electricity) {
        elecCost += e.amount;
        kwh += e.kwhReading ?? 0;
      } else if (e.category == ExpenseCategory.water) {
        waterCost += e.amount;
        m3 += e.m3Reading ?? 0;
      }
    }

    return DashboardMetrics(
      year: year,
      month: month,
      revenue: revenue,
      expenses: totalExpenses,
      electricityKwh: kwh,
      electricityCost: elecCost,
      waterM3: m3,
      waterCost: waterCost,
      activeSubscriptions: activeSubscriptions,
      expiringSubscriptions: expiringSubscriptions,
      traineesCount: traineesCount,
      trainersCount: trainersCount,
      liveOccupancy: liveOccupancy,
      todayAttendance: todayAttendance,
      expensesByCategory: byCategory,
    );
  }
}
