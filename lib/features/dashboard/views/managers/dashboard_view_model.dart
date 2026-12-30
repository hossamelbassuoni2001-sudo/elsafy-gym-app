import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/utils/cairo_time.dart';
import '../../data/models/dashboard_metrics.dart';
import '../../data/repositories/dashboard_repository.dart';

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

final dashboardMetricsProvider = FutureProvider<DashboardMetrics>((ref) {
  final period = ref.watch(dashboardMonthProvider);
  return ref
      .watch(dashboardRepositoryProvider)
      .fetchMetrics(year: period.year, month: period.month);
});
