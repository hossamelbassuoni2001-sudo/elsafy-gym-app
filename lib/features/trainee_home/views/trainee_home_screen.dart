import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/router/route_names.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/el_safy_button.dart';
import '../../../../core/widgets/el_safy_card.dart';
import '../../../../core/widgets/el_safy_logo.dart';
import '../../../../core/widgets/empty_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../../../core/widgets/trainee_bottom_nav.dart';
import '../../attendance/data/models/attendance_record.dart';
import '../../notifications/views/managers/notifications_view_model.dart';
import '../../subscriptions/views/managers/upgrade_request_view_model.dart';
import 'managers/trainee_home_view_model.dart';
import 'widgets/subscription_countdown_card.dart';

/// Trainee Home screen covering VIP (`22`), Regular (`26`), Pending Upgrade (`30`),
/// and Active Session (`36`) states.
class TraineeHomeScreen extends ConsumerWidget {
  const TraineeHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final locale = Localizations.localeOf(context).languageCode;
    ref.watch(expiryReminderSyncProvider);
    final unreadCount = ref.watch(unreadNotificationsCountProvider);
    final homeAsync = ref.watch(traineeHomeViewModelProvider);

    return homeAsync.when(
      loading: () => const Scaffold(body: LoadingView()),
      error: (err, _) => Scaffold(
        body: ErrorView(
          message: l10n.errorGeneric,
          onRetry: () => ref.invalidate(traineeHomeViewModelProvider),
          retryLabel: l10n.retry,
        ),
      ),
      data: (state) {
        final scheme = Theme.of(context).colorScheme;
        final semantic = AppSemanticColors.of(context);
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
                      Text(l10n.appTitle, style: textTheme.labelSmall),
                      Text(l10n.navHome, style: textTheme.headlineSmall),
                    ],
                  ),
                ),
              ],
            ),
            actions: [
              IconButton.filledTonal(
                onPressed: () => context.push(RouteNames.notifications),
                icon: Badge.count(
                  count: unreadCount,
                  isLabelVisible: unreadCount > 0,
                  child: const Icon(Symbols.notifications, size: 20),
                ),
              ),
              const SizedBox(width: 4),
              IconButton.filledTonal(
                onPressed: () => context.push(RouteNames.settings),
                icon: const Icon(Symbols.person, size: 20),
              ),
              const SizedBox(width: 8),
            ],
          ),
          bottomNavigationBar: TraineeBottomNav(
            currentIndex: 0,
            isVip: state.isVip,
          ),
          body: SafeArea(
            child: ListView(
              padding: const EdgeInsets.all(AppTheme.pageMargin),
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(l10n.welcomeBackComma, style: textTheme.bodyMedium),
                          Text(
                            state.user.name,
                            style: textTheme.headlineMedium,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: AppTheme.gutterSm),
                    StatusBadge(
                      label: state.isVip ? l10n.levelVip : l10n.levelRegular,
                      tone: state.isVip
                          ? StatusBadgeTone.accent
                          : StatusBadgeTone.neutral,
                    ),
                  ],
                ),
                const SizedBox(height: AppTheme.gutterMd),
                if (state.hasActiveSession) ...[
                  ElSafyCard(
                    borderColor: semantic.success,
                    child: Row(
                      children: [
                        Icon(
                          Symbols.directions_run,
                          color: semantic.success,
                        ),
                        const SizedBox(width: AppTheme.gutterMd),
                        Expanded(
                          child: Text(
                            l10n.checkedInBannerTitle,
                            style: textTheme.titleMedium,
                          ),
                        ),
                        ElevatedButton(
                          onPressed: () =>
                              context.push(RouteNames.traineeExitScan),
                          child: Text(l10n.scanExitQrAction),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppTheme.gutterMd),
                ],
                if (state.isExpired) ...[
                  ElSafyCard(
                    borderColor: semantic.danger,
                    child: Row(
                      children: [
                        Icon(Symbols.error, color: semantic.danger),
                        const SizedBox(width: AppTheme.gutterMd),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.subscriptionExpiredTitle,
                                style: textTheme.titleMedium,
                              ),
                              Text(
                                l10n.subscriptionExpiredBody,
                                style: textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppTheme.gutterMd),
                ] else if (state.isExpiringSoon) ...[
                  ElSafyCard(
                    borderColor: semantic.warning,
                    child: Row(
                      children: [
                        Icon(
                          Symbols.warning,
                          color: semantic.warning,
                        ),
                        const SizedBox(width: AppTheme.gutterMd),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.expiringSoonTitle,
                                style: textTheme.titleMedium,
                              ),
                              Text(
                                l10n.expiringSoonBody(state.daysLeft),
                                style: textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppTheme.gutterMd),
                ],
                if (!state.isVip && state.pendingUpgradeRequest != null) ...[
                  ElSafyCard(
                    borderColor: semantic.accentHighlight,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.pendingUpgradeTitle,
                          style: textTheme.titleMedium,
                        ),
                        const SizedBox(height: AppTheme.gutterXs),
                        Text(
                          l10n.pendingUpgradeBody(
                            state.pendingUpgradeRequest!.requestCode,
                          ),
                          style: textTheme.bodySmall,
                        ),
                        const SizedBox(height: AppTheme.gutterSm),
                        OutlinedButton(
                          onPressed: () => ref
                              .read(upgradeRequestViewModelProvider.notifier)
                              .cancelPendingRequest(
                                state.pendingUpgradeRequest!.id,
                              ),
                          child: Text(l10n.cancelRequest),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppTheme.gutterMd),
                ] else if (!state.isVip) ...[
                  ElSafyButton(
                    label: l10n.upgradeToVipTitle,
                    icon: Symbols.workspace_premium,
                    onPressed: () => context.push(RouteNames.traineeVipBenefits),
                  ),
                  const SizedBox(height: AppTheme.gutterMd),
                ],
                SubscriptionCountdownCard(
                  daysLeft: state.daysLeft,
                  totalDays: state.totalDays,
                  startDate: state.latestSubscription?.startDate,
                  endDate: state.latestSubscription?.endDate ??
                      state.user.subscriptionEndDate,
                  isExpired: state.isExpired,
                  isExpiringSoon: state.isExpiringSoon,
                ),
                const SizedBox(height: AppTheme.gutterLg),
                Text(
                  l10n.recentAttendanceTitle,
                  style: textTheme.titleLarge,
                ),
                const SizedBox(height: AppTheme.gutterSm),
                if (state.recentAttendance.isEmpty)
                  EmptyView(
                    title: l10n.noAttendanceYet,
                    icon: Symbols.event_available,
                  )
                else
                  for (final r in state.recentAttendance.take(5)) ...[
                    ElSafyCard(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Row(
                              children: [
                                Icon(
                                  Symbols.check_circle,
                                  color: semantic.accentHighlight,
                                ),
                                const SizedBox(width: AppTheme.gutterMd),
                                Flexible(
                                  child: Text(
                                    DateFormat.yMMMd(locale)
                                        .format(r.checkInAt),
                                    style: textTheme.titleMedium,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: AppTheme.gutterSm),
                          StatusBadge(
                            label: r.status == AttendanceStatus.active
                                ? l10n.activeInGym
                                : DateFormat.Hm(locale).format(r.checkInAt),
                            tone: r.status == AttendanceStatus.active
                                ? StatusBadgeTone.success
                                : StatusBadgeTone.neutral,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppTheme.gutterSm),
                  ],
              ],
            ),
          ),
        );
      },
    );
  }
}
