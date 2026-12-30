import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/router/route_names.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/cairo_time.dart';
import '../../../../core/widgets/admin_bottom_nav.dart';
import '../../../../core/widgets/el_safy_card.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../expenses/data/models/expense.dart';
import '../../notifications/views/managers/notifications_view_model.dart';
import '../data/models/dashboard_metrics.dart';
import 'managers/dashboard_view_model.dart';

/// Admin Dashboard screen matching `design/screens/05-admin-dashboard`.
class AdminDashboardScreen extends ConsumerWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final locale = Localizations.localeOf(context).languageCode;
    final period = ref.watch(dashboardMonthProvider);
    final metricsAsync = ref.watch(dashboardMetricsProvider);
    final unread = ref.watch(unreadNotificationsCountProvider);

    final nowCairo = CairoTime.now();
    final months = List.generate(12, (i) {
      final dt = DateTime(nowCairo.year, nowCairo.month - i, 1);
      return (year: dt.year, month: dt.month);
    });

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: AppColors.accent,
                borderRadius: BorderRadius.circular(AppTheme.radiusDefault),
              ),
              child: const Icon(
                Icons.fitness_center_rounded,
                size: 18,
                color: AppColors.onAccent,
              ),
            ),
            const SizedBox(width: AppTheme.gutterSm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.adminSubtitle, style: textTheme.labelSmall),
                  Text(l10n.dashboardTitle, style: textTheme.headlineSmall),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () => context.push(RouteNames.notifications),
            icon: Badge.count(
              count: unread,
              isLabelVisible: unread > 0,
              child: const Icon(Icons.notifications_outlined),
            ),
          ),
          IconButton(
            onPressed: () => context.push(RouteNames.settings),
            icon: const Icon(Icons.person_outline_rounded),
          ),
        ],
      ),
      bottomNavigationBar: const AdminBottomNav(currentIndex: 0),
      body: SafeArea(
        child: metricsAsync.when(
          loading: () => const LoadingView(),
          error: (_, _) => ErrorView(
            message: l10n.errorGeneric,
            onRetry: () => ref.invalidate(dashboardMetricsProvider),
            retryLabel: l10n.retry,
          ),
          data: (m) => ListView(
            padding: const EdgeInsets.all(AppTheme.pageMargin),
            children: [
              Row(
                children: [
                  Expanded(
                    child:
                        Text(l10n.overviewPeriod, style: textTheme.labelMedium),
                  ),
                  DropdownButton<(int, int)>(
                    value: (period.year, period.month),
                    underline: const SizedBox.shrink(),
                    items: months
                        .map(
                          (mo) => DropdownMenuItem(
                            value: (mo.year, mo.month),
                            child: Text(
                              DateFormat.yMMMM(locale)
                                  .format(DateTime(mo.year, mo.month)),
                            ),
                          ),
                        )
                        .toList(),
                    onChanged: (v) {
                      if (v != null) {
                        ref
                            .read(dashboardMonthProvider.notifier)
                            .setMonth(v.$1, v.$2);
                      }
                    },
                  ),
                ],
              ),
              const SizedBox(height: AppTheme.gutterMd),
              _NetProfitCard(metrics: m, l10n: l10n),
              if (m.isEmptyMonth) ...[
                const SizedBox(height: AppTheme.gutterSm),
                ElSafyCard(
                  child: Text(
                    l10n.noFinancialDataMonth,
                    style: textTheme.bodySmall,
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
              const SizedBox(height: AppTheme.gutterMd),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: AppTheme.gutterMd,
                mainAxisSpacing: AppTheme.gutterMd,
                childAspectRatio: 1.55,
                children: [
                  _KpiTile(
                    label: l10n.activeSubsLabel,
                    value: '${m.activeSubscriptions}',
                    icon: Icons.card_membership_rounded,
                    color: AppColors.accent,
                  ),
                  _KpiTile(
                    label: l10n.expiring7dLabel,
                    value: '${m.expiringSubscriptions}',
                    icon: Icons.schedule_rounded,
                    color: AppColors.warning,
                  ),
                  _KpiTile(
                    label: l10n.traineesLabel,
                    value: '${m.traineesCount}',
                    icon: Icons.groups_rounded,
                    color: AppColors.accent,
                  ),
                  _KpiTile(
                    label: l10n.trainersLabel,
                    value: '${m.trainersCount}',
                    icon: Icons.sports_rounded,
                    color: AppColors.accent,
                  ),
                ],
              ),
              const SizedBox(height: AppTheme.gutterMd),
              ElSafyCard(
                onTap: () => context.push(RouteNames.adminLiveFloor),
                borderColor: AppColors.success.withValues(alpha: 0.45),
                child: Row(
                  children: [
                    const Icon(Icons.sensors_rounded, color: AppColors.success),
                    const SizedBox(width: AppTheme.gutterSm),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(l10n.liveFloorTitle, style: textTheme.titleMedium),
                          Text(
                            '${l10n.insideCount(m.liveOccupancy)} · ${l10n.todayAttendanceLabel}: ${m.todayAttendance}',
                            style: textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right_rounded),
                  ],
                ),
              ),
              const SizedBox(height: AppTheme.gutterMd),
              ElSafyCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.utilitiesUsageTitle,
                        style: textTheme.titleMedium),
                    const SizedBox(height: AppTheme.gutterSm),
                    Row(
                      children: [
                        Expanded(
                          child: _UtilityTile(
                            icon: Icons.bolt_rounded,
                            color: AppColors.warning,
                            label: l10n.electricityLabel,
                            reading:
                                '${m.electricityKwh.toStringAsFixed(0)} kWh',
                            cost: '${m.electricityCost.toStringAsFixed(0)} EGP',
                          ),
                        ),
                        const SizedBox(width: AppTheme.gutterMd),
                        Expanded(
                          child: _UtilityTile(
                            icon: Icons.water_drop_rounded,
                            color: AppColors.accent,
                            label: l10n.waterLabel,
                            reading: '${m.waterM3.toStringAsFixed(0)} m³',
                            cost: '${m.waterCost.toStringAsFixed(0)} EGP',
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              if (m.expenses > 0) ...[
                const SizedBox(height: AppTheme.gutterMd),
                _ExpensesChartCard(metrics: m, l10n: l10n),
              ],
              const SizedBox(height: AppTheme.gutterLg),
              Wrap(
                spacing: AppTheme.gutterSm,
                runSpacing: AppTheme.gutterSm,
                children: [
                  ActionChip(
                    avatar: const Icon(Icons.local_offer_outlined, size: 18),
                    label: Text(l10n.discountsTitle),
                    onPressed: () => context.push(RouteNames.adminDiscounts),
                  ),
                  ActionChip(
                    avatar: const Icon(Icons.campaign_outlined, size: 18),
                    label: Text(l10n.sendNotificationTitle),
                    onPressed: () =>
                        context.push(RouteNames.adminSendNotification),
                  ),
                  ActionChip(
                    avatar: const Icon(Icons.qr_code_2_rounded, size: 18),
                    label: Text(l10n.exitQrTitle),
                    onPressed: () => context.push(RouteNames.adminExitQr),
                  ),
                  ActionChip(
                    avatar: const Icon(Icons.fact_check_outlined, size: 18),
                    label: Text(l10n.attendanceReportTitle),
                    onPressed: () => context.push(RouteNames.adminAttendance),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NetProfitCard extends StatelessWidget {
  const _NetProfitCard({required this.metrics, required this.l10n});

  final DashboardMetrics metrics;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final positive = metrics.netProfit >= 0;

    return ElSafyCard(
      borderColor: AppColors.accent,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.netProfitLabel, style: textTheme.titleMedium),
          const SizedBox(height: AppTheme.gutterXs),
          Text(
            '${metrics.netProfit.toStringAsFixed(0)} EGP',
            style: textTheme.displaySmall?.copyWith(
              color: positive ? AppColors.accent : AppColors.danger,
              fontWeight: FontWeight.w800,
            ),
          ),
          const Divider(height: AppTheme.gutterLg),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.revenueLabel, style: textTheme.bodySmall),
                    Text(
                      '${metrics.revenue.toStringAsFixed(0)} EGP',
                      style: textTheme.titleMedium,
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.expensesLabel, style: textTheme.bodySmall),
                    Text(
                      '${metrics.expenses.toStringAsFixed(0)} EGP',
                      style: textTheme.titleMedium,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _KpiTile extends StatelessWidget {
  const _KpiTile({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return ElSafyCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: textTheme.labelMedium,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Icon(icon, size: 18, color: color),
            ],
          ),
          Text(
            value,
            style: textTheme.headlineMedium?.copyWith(color: color),
          ),
        ],
      ),
    );
  }
}

class _UtilityTile extends StatelessWidget {
  const _UtilityTile({
    required this.icon,
    required this.color,
    required this.label,
    required this.reading,
    required this.cost,
  });

  final IconData icon;
  final Color color;
  final String label;
  final String reading;
  final String cost;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 18, color: color),
            const SizedBox(width: 4),
            Expanded(
              child: Text(
                label,
                style: textTheme.labelMedium,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(reading, style: textTheme.titleMedium),
        Text(cost, style: textTheme.bodySmall),
      ],
    );
  }
}

class _ExpensesChartCard extends StatelessWidget {
  const _ExpensesChartCard({required this.metrics, required this.l10n});

  final DashboardMetrics metrics;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final cats = ExpenseCategory.values;

    return ElSafyCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.expenseBreakdownTitle, style: textTheme.titleMedium),
          const SizedBox(height: AppTheme.gutterMd),
          SizedBox(
            height: 150,
            child: BarChart(
              BarChartData(
                gridData: const FlGridData(show: false),
                borderData: FlBorderData(show: false),
                titlesData: FlTitlesData(
                  topTitles: const AxisTitles(),
                  rightTitles: const AxisTitles(),
                  leftTitles: const AxisTitles(),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (val, _) {
                        final idx = val.toInt();
                        if (idx < 0 || idx >= cats.length) {
                          return const SizedBox.shrink();
                        }
                        return Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Text(
                            cats[idx].value.substring(0, 3).toUpperCase(),
                            style: textTheme.labelSmall,
                          ),
                        );
                      },
                    ),
                  ),
                ),
                barGroups: [
                  for (var i = 0; i < cats.length; i++)
                    BarChartGroupData(
                      x: i,
                      barRods: [
                        BarChartRodData(
                          toY: metrics.expensesByCategory[cats[i]] ?? 0,
                          color: AppColors.accent,
                          width: 18,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
