import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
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
    final dateKey = ref.watch(selectedReportDateProvider);
    final recordsAsync = ref.watch(attendanceByDateProvider(dateKey));

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back_rounded),
        ),
        title: Text(l10n.attendanceReportTitle),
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
                            '${records.length}',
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
                              color: AppColors.accent,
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
                    icon: Icons.event_busy_outlined,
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
