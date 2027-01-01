import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/widgets/admin_bottom_nav.dart';
import '../../../../core/widgets/el_safy_card.dart';
import '../../../../core/widgets/empty_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../core/widgets/status_badge.dart';
import '../data/models/attendance_record.dart';
import 'managers/live_floor_view_model.dart';

/// Admin Attendance Report screen matching `design/screens/08-attendance-report`.
class AdminAttendanceReportScreen extends ConsumerWidget {
  const AdminAttendanceReportScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final locale = Localizations.localeOf(context).languageCode;
    final scheme = Theme.of(context).colorScheme;
    final semantic = AppSemanticColors.of(context);
    final dateKey = ref.watch(selectedReportDateProvider);
    final recordsAsync = ref.watch(attendanceByDateProvider(dateKey));

    return Scaffold(
      appBar: AppBar(
        shape: Border(bottom: BorderSide(color: scheme.outlineVariant)),
        leading: Padding(
          padding: const EdgeInsets.all(8),
          child: IconButton.filledTonal(
            onPressed: () => context.pop(),
            icon: const Icon(Symbols.arrow_back, size: 20),
          ),
        ),
        title: Text(l10n.attendanceReportTitle, style: textTheme.headlineSmall),
      ),
      bottomNavigationBar: const AdminBottomNav(currentIndex: 0),
      body: SafeArea(
        child: recordsAsync.when(
          loading: () => const LoadingView(),
          error: (err, _) => ErrorView(
            message: l10n.errorGeneric,
            onRetry: () => ref.invalidate(attendanceByDateProvider(dateKey)),
            retryLabel: l10n.retry,
          ),
          data: (records) {
            final avg = LiveFloorViewModel.averageSessionDuration(records);
            final avgText = '${avg.inHours}h ${avg.inMinutes % 60}m';

            return ListView(
              padding: const EdgeInsets.all(AppTheme.pageMargin),
              children: [
                ElSafyCard(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(l10n.checkInsToday, style: textTheme.labelSmall),
                          Text(
                            CurrencyFormatter.formatNumber(
                              records.length,
                              locale: locale,
                            ),
                            style: textTheme.headlineMedium,
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            l10n.avgDurationLabel,
                            style: textTheme.labelSmall,
                          ),
                          Text(
                            avgText,
                            style: textTheme.headlineMedium?.copyWith(
                              color: semantic.accentHighlight,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppTheme.gutterMd),
                if (records.isEmpty)
                  EmptyView(
                    title: l10n.noAttendanceForDate,
                    icon: Symbols.event_busy,
                  )
                else
                  for (final r in records) ...[
                    ElSafyCard(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(r.traineeName, style: textTheme.titleMedium),
                                Text(
                                  DateFormat.Hm(locale).format(r.checkInAt),
                                  style: textTheme.bodySmall,
                                ),
                              ],
                            ),
                          ),
                          StatusBadge(
                            label: r.status == AttendanceStatus.active
                                ? l10n.activeInGym
                                : (r.checkOutMethod == CheckOutMethod.autoClosed
                                    ? l10n.methodAutoClosed
                                    : l10n.departedToday),
                            tone: r.status == AttendanceStatus.active
                                ? StatusBadgeTone.success
                                : (r.checkOutMethod == CheckOutMethod.autoClosed
                                    ? StatusBadgeTone.warning
                                    : StatusBadgeTone.neutral),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppTheme.gutterSm),
                  ],
              ],
            );
          },
        ),
      ),
    );
  }
}
