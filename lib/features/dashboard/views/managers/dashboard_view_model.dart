import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/utils/cairo_time.dart';
import '../../../auth/views/managers/auth_view_model.dart';
import '../../../expenses/data/models/expense.dart';
import '../../../expenses/data/repositories/expense_repository.dart';
import '../../data/models/dashboard_metrics.dart';
import '../../data/repositories/dashboard_repository.dart';

/// Real-time utility usage totals and period-over-period comparison derived
/// from [ExpenseRepository] records.
class UtilityUsageSummary {
  const UtilityUsageSummary({
    required this.electricityKwh,
    required this.electricityCost,
    required this.hasElectricity,
    required this.waterM3,
    required this.waterCost,
    required this.hasWater,
    this.electricityChangePercent,
    this.waterChangePercent,
    required this.electricityProgress,
    required this.waterProgress,
  });

  static const empty = UtilityUsageSummary(
    electricityKwh: 0,
    electricityCost: 0,
    hasElectricity: false,
    waterM3: 0,
    waterCost: 0,
    hasWater: false,
    electricityProgress: 0,
    waterProgress: 0,
  );

  final double electricityKwh;
  final double electricityCost;
  final bool hasElectricity;
  final double waterM3;
  final double waterCost;
  final bool hasWater;
  final double? electricityChangePercent;
  final double? waterChangePercent;
  final double electricityProgress;
  final double waterProgress;

  bool get isEmpty => !hasElectricity && !hasWater;

  double get totalCost => electricityCost + waterCost;

  double get electricityShare =>
      totalCost > 0 ? (electricityCost / totalCost).clamp(0.0, 1.0) : 0.0;

  double get waterShare =>
      totalCost > 0 ? (waterCost / totalCost).clamp(0.0, 1.0) : 0.0;

  static UtilityUsageSummary compute({
    required List<Expense> currentMonth,
    required List<Expense> previousMonth,
  }) {
    final curElec = currentMonth
        .where((e) => e.category == ExpenseCategory.electricity)
        .toList();
    final curWater =
        currentMonth.where((e) => e.category == ExpenseCategory.water).toList();
    final prevElec = previousMonth
        .where((e) => e.category == ExpenseCategory.electricity)
        .toList();
    final prevWater = previousMonth
        .where((e) => e.category == ExpenseCategory.water)
        .toList();

    final elecKwh =
        curElec.fold<double>(0, (s, e) => s + (e.kwhReading ?? 0.0));
    final elecCost = curElec.fold<double>(0, (s, e) => s + e.amount);
    final prevElecKwh =
        prevElec.fold<double>(0, (s, e) => s + (e.kwhReading ?? 0.0));
    final prevElecCost = prevElec.fold<double>(0, (s, e) => s + e.amount);

    final waterM3 =
        curWater.fold<double>(0, (s, e) => s + (e.m3Reading ?? 0.0));
    final waterCost = curWater.fold<double>(0, (s, e) => s + e.amount);
    final prevWaterM3 =
        prevWater.fold<double>(0, (s, e) => s + (e.m3Reading ?? 0.0));
    final prevWaterCost = prevWater.fold<double>(0, (s, e) => s + e.amount);

    final totalMonthExpenses =
        currentMonth.fold<double>(0, (s, e) => s + e.amount);
    final totalUtilityCost = elecCost + waterCost;
    final hasBoth = curElec.isNotEmpty && curWater.isNotEmpty;

    return UtilityUsageSummary(
      electricityKwh: elecKwh,
      electricityCost: elecCost,
      hasElectricity: curElec.isNotEmpty,
      waterM3: waterM3,
      waterCost: waterCost,
      hasWater: curWater.isNotEmpty,
      electricityChangePercent: _deltaPercent(
        curPrimary: elecKwh,
        prevPrimary: prevElecKwh,
        curFallback: elecCost,
        prevFallback: prevElecCost,
      ),
      waterChangePercent: _deltaPercent(
        curPrimary: waterM3,
        prevPrimary: prevWaterM3,
        curFallback: waterCost,
        prevFallback: prevWaterCost,
      ),
      electricityProgress: _computeProgress(
        hasCurrent: curElec.isNotEmpty,
        curPrimary: elecKwh,
        prevPrimary: prevElecKwh,
        curCost: elecCost,
        prevCost: prevElecCost,
        totalUtilityCost: totalUtilityCost,
        totalMonthExpenses: totalMonthExpenses,
        hasBothUtilities: hasBoth,
      ),
      waterProgress: _computeProgress(
        hasCurrent: curWater.isNotEmpty,
        curPrimary: waterM3,
        prevPrimary: prevWaterM3,
        curCost: waterCost,
        prevCost: prevWaterCost,
        totalUtilityCost: totalUtilityCost,
        totalMonthExpenses: totalMonthExpenses,
        hasBothUtilities: hasBoth,
      ),
    );
  }

  static double _computeProgress({
    required bool hasCurrent,
    required double curPrimary,
    required double prevPrimary,
    required double curCost,
    required double prevCost,
    required double totalUtilityCost,
    required double totalMonthExpenses,
    required bool hasBothUtilities,
  }) {
    if (!hasCurrent) return 0.0;
    if (prevPrimary > 0 && curPrimary > 0) {
      return (curPrimary / (curPrimary + prevPrimary)).clamp(0.08, 1.0);
    }
    if (prevCost > 0 && curCost > 0) {
      return (curCost / (curCost + prevCost)).clamp(0.08, 1.0);
    }
    if (hasBothUtilities && totalUtilityCost > 0) {
      return (curCost / totalUtilityCost).clamp(0.08, 1.0);
    }
    if (totalMonthExpenses > 0 && curCost > 0) {
      return (curCost / totalMonthExpenses).clamp(0.08, 1.0);
    }
    return 0.5;
  }

  static double? _deltaPercent({
    required double curPrimary,
    required double prevPrimary,
    required double curFallback,
    required double prevFallback,
  }) {
    if (prevPrimary > 0 && curPrimary > 0) {
      return ((curPrimary - prevPrimary) / prevPrimary) * 100.0;
    }
    if (prevFallback > 0 && curFallback > 0) {
      return ((curFallback - prevFallback) / prevFallback) * 100.0;
    }
    return null;
  }
}

class DashboardMonthNotifier extends Notifier<({int year, int month})> {
  @override
  ({int year, int month}) build() {
    final now = CairoTime.now();
    return (year: now.year, month: now.month);
  }

  void setMonth(int year, int month) {
    state = (year: year, month: month);
  }
}

final dashboardMonthProvider =
    NotifierProvider<DashboardMonthNotifier, ({int year, int month})>(
  DashboardMonthNotifier.new,
);

final dashboardMetricsProvider =
    FutureProvider.autoDispose<DashboardMetrics>((ref) async {
  final user = ref.watch(authStateProvider).valueOrNull;
  final period = ref.watch(dashboardMonthProvider);
  if (user == null) {
    return DashboardMetrics(
      year: period.year,
      month: period.month,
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
  return ref
      .watch(dashboardRepositoryProvider)
      .fetchMetrics(year: period.year, month: period.month);
});

final utilityUsageProvider = StreamProvider.autoDispose<UtilityUsageSummary>((
  ref,
) {
  final user = ref.watch(authStateProvider).valueOrNull;
  if (user == null) return Stream.value(UtilityUsageSummary.empty);

  final period = ref.watch(dashboardMonthProvider);
  final prevDate = DateTime(period.year, period.month - 1, 1);
  final repo = ref.watch(expenseRepositoryProvider);

  final controller = StreamController<UtilityUsageSummary>();
  List<Expense>? currentList;
  var previousList = const <Expense>[];

  void emitIfReady() {
    if (currentList == null || controller.isClosed) return;
    controller.add(
      UtilityUsageSummary.compute(
        currentMonth: currentList!,
        previousMonth: previousList,
      ),
    );
  }

  final subCur = repo
      .watchExpensesForMonth(year: period.year, month: period.month)
      .listen(
        (items) {
          currentList = items;
          emitIfReady();
        },
        onError: (Object err, StackTrace st) {
          if (!controller.isClosed) controller.addError(err, st);
        },
      );

  final subPrev = repo
      .watchExpensesForMonth(year: prevDate.year, month: prevDate.month)
      .listen(
        (items) {
          previousList = items;
          emitIfReady();
        },
        onError: (_, _) {},
      );

  ref.onDispose(() async {
    await subCur.cancel();
    await subPrev.cancel();
    await controller.close();
  });

  return controller.stream;
});
