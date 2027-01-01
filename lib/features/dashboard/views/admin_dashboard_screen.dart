import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/router/route_names.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/cairo_time.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/widgets/admin_bottom_nav.dart';
import '../../../../core/widgets/el_safy_card.dart';
import '../../../../core/widgets/el_safy_logo.dart';
import '../../../../core/widgets/empty_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../attendance/views/managers/live_floor_view_model.dart';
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
    final scheme = Theme.of(context).colorScheme;
    final semantic = AppSemanticColors.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final period = ref.watch(dashboardMonthProvider);
    final metricsAsync = ref.watch(dashboardMetricsProvider);
    final liveFloor = ref.watch(liveFloorViewModelProvider).valueOrNull;
    final unread = ref.watch(unreadNotificationsCountProvider);

    final nowCairo = CairoTime.now();
    final months = List.generate(12, (i) {
      final dt = DateTime(nowCairo.year, nowCairo.month - i, 1);
      return (year: dt.year, month: dt.month);
    });

    return Scaffold(
      appBar: AppBar(
        shape: Border(bottom: BorderSide(color: scheme.outlineVariant)),
        title: Row(
          children: [
            const ElSafyLogo(size: 36, borderRadius: 9999),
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
          Padding(
            padding: const EdgeInsetsDirectional.only(end: AppTheme.gutterSm),
            child: IconButton.filledTonal(
              onPressed: () => context.push(RouteNames.notifications),
              style: IconButton.styleFrom(
                backgroundColor: scheme.surfaceContainerHigh,
                foregroundColor: scheme.onSurface,
              ),
              icon: Badge(
                isLabelVisible: unread > 0,
                backgroundColor: semantic.accentHighlight,
                child: const Icon(Symbols.notifications, size: 20),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsetsDirectional.only(end: AppTheme.pageMargin),
            child: IconButton.filledTonal(
              onPressed: () => context.push(RouteNames.settings),
              style: IconButton.styleFrom(
                backgroundColor: scheme.surfaceContainerHigh,
                foregroundColor: scheme.onSurface,
              ),
              icon: const Icon(Symbols.person, size: 20),
            ),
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
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppTheme.gutterMd,
                      vertical: AppTheme.gutterXs,
                    ),
                    decoration: BoxDecoration(
                      color: scheme.surfaceContainerHigh,
                      borderRadius: BorderRadius.circular(9999),
                      border: Border.all(color: scheme.outlineVariant),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<(int, int)>(
                        value: (period.year, period.month),
                        isDense: true,
                        icon: Icon(
                          Symbols.keyboard_arrow_down,
                          size: 18,
                          color: scheme.onSurfaceVariant,
                        ),
                        style: textTheme.labelMedium,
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
                    ),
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
                    value: CurrencyFormatter.formatNumber(
                      m.activeSubscriptions,
                      locale: locale,
                    ),
                    icon: Symbols.card_membership,
                    color: scheme.primary,
                  ),
                  _KpiTile(
                    label: l10n.expiring7dLabel,
                    value: CurrencyFormatter.formatNumber(
                      m.expiringSubscriptions,
                      locale: locale,
                    ),
                    icon: Symbols.schedule,
                    color: semantic.warning,
                  ),
                  _KpiTile(
                    label: l10n.traineesLabel,
                    value: CurrencyFormatter.formatNumber(
                      m.traineesCount,
                      locale: locale,
                    ),
                    icon: Symbols.groups,
                    color: scheme.primary,
                  ),
                  _KpiTile(
                    label: l10n.trainersLabel,
                    value: CurrencyFormatter.formatNumber(
                      m.trainersCount,
                      locale: locale,
                    ),
                    icon: Symbols.sports,
                    color: scheme.primary,
                  ),
                ],
              ),
              const SizedBox(height: AppTheme.gutterMd),
              ElSafyCard(
                onTap: () => context.push(RouteNames.adminLiveFloor),
                borderColor: semantic.success.withValues(alpha: 0.4),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppTheme.gutterMd,
                            vertical: AppTheme.gutterXs,
                          ),
                          decoration: BoxDecoration(
                            color: semantic.success.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(9999),
                            border: Border.all(
                              color: semantic.success.withValues(alpha: 0.3),
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 8,
                                height: 8,
                                decoration: BoxDecoration(
                                  color: semantic.success,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: AppTheme.gutterXs),
                              Text(
                                l10n.liveFloorTitle,
                                style: textTheme.labelSmall?.copyWith(
                                  color: semantic.success,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: AppTheme.gutterSm),
                        Expanded(
                          child: Text(
                            l10n.insideCount(
                              liveFloor?.liveOccupancy ?? m.liveOccupancy,
                            ),
                            style: textTheme.titleMedium,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Icon(
                          Symbols.chevron_right,
                          color: scheme.onSurfaceVariant,
                        ),
                      ],
                    ),
                    const Divider(height: AppTheme.gutterLg),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.todayAttendanceLabel,
                                style: textTheme.labelSmall,
                              ),
                              Text(
                                CurrencyFormatter.formatNumber(
                                  liveFloor?.totalCheckInsToday ??
                                      m.todayAttendance,
                                  locale: locale,
                                ),
                                style: textTheme.titleMedium,
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.departedToday,
                                style: textTheme.labelSmall,
                              ),
                              Text(
                                CurrencyFormatter.formatNumber(
                                  liveFloor?.departedToday.length ?? 0,
                                  locale: locale,
                                ),
                                style: textTheme.titleMedium,
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                l10n.missedToday,
                                style: textTheme.labelSmall?.copyWith(
                                  color: semantic.warning,
                                ),
                              ),
                              Text(
                                CurrencyFormatter.formatNumber(
                                  liveFloor?.missedCheckouts.length ?? 0,
                                  locale: locale,
                                ),
                                style: textTheme.titleMedium?.copyWith(
                                  color: semantic.warning,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppTheme.gutterMd),
              _UtilityUsageSection(
                locale: locale,
                l10n: l10n,
              ),
              if (m.expenses > 0) ...[
                const SizedBox(height: AppTheme.gutterMd),
                _ExpensesChartCard(metrics: m, l10n: l10n),
              ],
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
    final scheme = Theme.of(context).colorScheme;
    final semantic = AppSemanticColors.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final positive = metrics.netProfit >= 0;

    return ElSafyCard(
      borderColor: semantic.accentHighlight,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.netProfitLabel, style: textTheme.titleMedium),
          const SizedBox(height: AppTheme.gutterXs),
          Text(
            CurrencyFormatter.formatEgp(metrics.netProfit, locale: locale),
            style: textTheme.displaySmall?.copyWith(
              color: positive ? scheme.primary : semantic.danger,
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
                      CurrencyFormatter.formatEgp(
                        metrics.revenue,
                        locale: locale,
                      ),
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
                      CurrencyFormatter.formatEgp(
                        metrics.expenses,
                        locale: locale,
                      ),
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

class _UtilityUsageSection extends ConsumerWidget {
  const _UtilityUsageSection({
    required this.locale,
    required this.l10n,
  });

  final String locale;
  final AppLocalizations l10n;

  String? _formatDelta(double? delta) {
    if (delta == null) return null;
    final prefix = delta >= 0 ? '+' : '';
    return '$prefix${CurrencyFormatter.formatNumber(delta, locale: locale)}% ${l10n.vsPreviousPeriod}';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final semantic = AppSemanticColors.of(context);
    final utilityAsync = ref.watch(utilityUsageProvider);

    return ElSafyCard(
      child: utilityAsync.when(
        loading: () => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.utilitiesUsageTitle, style: textTheme.titleMedium),
            const SizedBox(height: AppTheme.gutterMd),
            const LoadingView(),
          ],
        ),
        error: (_, _) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.utilitiesUsageTitle, style: textTheme.titleMedium),
            const SizedBox(height: AppTheme.gutterSm),
            ErrorView(
              message: l10n.errorGeneric,
              onRetry: () => ref.invalidate(utilityUsageProvider),
              retryLabel: l10n.retry,
            ),
          ],
        ),
        data: (u) {
          if (u.isEmpty) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.utilitiesUsageTitle, style: textTheme.titleMedium),
                EmptyView(
                  title: l10n.noUtilityDataForMonth,
                  icon: Symbols.bolt,
                ),
              ],
            );
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.utilitiesUsageTitle, style: textTheme.titleMedium),
              const SizedBox(height: AppTheme.gutterMd),
              Row(
                children: [
                  Expanded(
                    child: _UtilityTile(
                      icon: Symbols.bolt,
                      color: semantic.warning,
                      label: l10n.electricityLabel,
                      reading: u.hasElectricity
                          ? CurrencyFormatter.formatKwh(
                              u.electricityKwh,
                              locale: locale,
                            )
                          : l10n.notRecorded,
                      cost: u.hasElectricity
                          ? CurrencyFormatter.formatEgp(
                              u.electricityCost,
                              locale: locale,
                            )
                          : '—',
                      deltaText: _formatDelta(u.electricityChangePercent),
                    ),
                  ),
                  const SizedBox(width: AppTheme.gutterMd),
                  Expanded(
                    child: _UtilityTile(
                      icon: Symbols.water_drop,
                      color: scheme.tertiary,
                      label: l10n.waterLabel,
                      reading: u.hasWater
                          ? CurrencyFormatter.formatM3(
                              u.waterM3,
                              locale: locale,
                            )
                          : l10n.notRecorded,
                      cost: u.hasWater
                          ? CurrencyFormatter.formatEgp(
                              u.waterCost,
                              locale: locale,
                            )
                          : '—',
                      deltaText: _formatDelta(u.waterChangePercent),
                    ),
                  ),
                ],
              ),
            ],
          );
        },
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
    this.deltaText,
  });

  final IconData icon;
  final Color color;
  final String label;
  final String reading;
  final String cost;
  final String? deltaText;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(AppTheme.gutterMd),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(AppTheme.radiusDefault),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 18, color: color),
              const SizedBox(width: AppTheme.gutterXs),
              Expanded(
                child: Text(
                  label,
                  style: textTheme.labelSmall?.copyWith(color: color),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppTheme.gutterXs),
          Text(reading, style: textTheme.titleMedium),
          Text(cost, style: textTheme.bodySmall),
          if (deltaText != null) ...[
            const SizedBox(height: 2),
            Text(
              deltaText!,
              style: textTheme.labelSmall?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ],
      ),
    );
  }
}

class _ExpensesChartCard extends StatelessWidget {
  const _ExpensesChartCard({required this.metrics, required this.l10n});

  final DashboardMetrics metrics;
  final AppLocalizations l10n;

  String _categoryLabel(ExpenseCategory cat, AppLocalizations l10n) {
    return switch (cat) {
      ExpenseCategory.electricity => l10n.catElectricity,
      ExpenseCategory.water => l10n.catWater,
      ExpenseCategory.maintenance => l10n.catMaintenance,
      ExpenseCategory.salaries => l10n.catSalaries,
      ExpenseCategory.rent => l10n.catRent,
      ExpenseCategory.other => l10n.catOther,
    };
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final cats = ExpenseCategory.values;
    final maxVal = cats.fold<double>(
      0,
      (m, c) => (metrics.expensesByCategory[c] ?? 0) > m
          ? (metrics.expensesByCategory[c] ?? 0)
          : m,
    );

    return ElSafyCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.expenseBreakdownTitle, style: textTheme.titleMedium),
          const SizedBox(height: AppTheme.gutterMd),
          SizedBox(
            height: 184,
            child: BarChart(
              BarChartData(
                maxY: maxVal > 0 ? maxVal * 1.32 : 100,
                barTouchData: BarTouchData(
                  touchTooltipData: BarTouchTooltipData(
                    getTooltipColor: (_) => scheme.surfaceContainerHighest,
                    tooltipBorder: BorderSide(color: scheme.outlineVariant),
                    tooltipRoundedRadius: 8,
                    fitInsideVertically: true,
                    fitInsideHorizontally: true,
                    getTooltipItem: (group, groupIndex, rod, rodIndex) {
                      final locale = Localizations.localeOf(context).languageCode;
                      return BarTooltipItem(
                        CurrencyFormatter.formatEgp(rod.toY, locale: locale),
                        (textTheme.labelMedium ?? const TextStyle()).copyWith(
                          color: scheme.onSurface,
                          fontWeight: FontWeight.w700,
                        ),
                      );
                    },
                  ),
                ),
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
                            _categoryLabel(cats[idx], l10n),
                            style: textTheme.labelSmall,
                            overflow: TextOverflow.ellipsis,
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
                          color: AppSemanticColors.of(context).accentHighlight,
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
