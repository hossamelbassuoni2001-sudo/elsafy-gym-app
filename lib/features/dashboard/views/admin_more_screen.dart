import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/router/route_names.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/admin_bottom_nav.dart';
import '../../../../core/widgets/el_safy_card.dart';
import '../../../../core/widgets/el_safy_logo.dart';
import '../../notifications/views/managers/notifications_view_model.dart';

/// Admin More screen consolidating secondary admin tools and navigation.
class AdminMoreScreen extends ConsumerWidget {
  const AdminMoreScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final unread = ref.watch(unreadNotificationsCountProvider);

    final items = <({IconData icon, String title, String route})>[
      (
        icon: Symbols.local_offer,
        title: l10n.discountsTitle,
        route: RouteNames.adminDiscounts,
      ),
      (
        icon: Symbols.campaign,
        title: l10n.sendNotificationTitle,
        route: RouteNames.adminSendNotification,
      ),
      (
        icon: Symbols.qr_code_2,
        title: l10n.exitQrTitle,
        route: RouteNames.adminExitQr,
      ),
      (
        icon: Symbols.fact_check,
        title: l10n.attendanceReportTitle,
        route: RouteNames.adminAttendance,
      ),
      (
        icon: Symbols.badge,
        title: l10n.trainersTitle,
        route: RouteNames.adminTrainers,
      ),
      (
        icon: Symbols.sensors,
        title: l10n.liveFloorTitle,
        route: RouteNames.adminLiveFloor,
      ),
      (
        icon: Symbols.settings,
        title: l10n.profileAndSettings,
        route: RouteNames.settings,
      ),
    ];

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
                  Text(l10n.navMore, style: textTheme.headlineSmall),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButton.filledTonal(
            onPressed: () => context.push(RouteNames.notifications),
            icon: Badge.count(
              count: unread,
              isLabelVisible: unread > 0,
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
      bottomNavigationBar: const AdminBottomNav(currentIndex: 4),
      body: SafeArea(
        child: ListView.separated(
          padding: const EdgeInsets.all(AppTheme.pageMargin),
          itemCount: items.length,
          separatorBuilder: (_, _) => const SizedBox(height: AppTheme.gutterSm),
          itemBuilder: (context, index) {
            final item = items[index];
            return ElSafyCard(
              onTap: () => context.push(item.route),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: scheme.primary.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(AppTheme.radiusDefault),
                    ),
                    child: Icon(
                      item.icon,
                      size: 20,
                      color: scheme.primary,
                    ),
                  ),
                  const SizedBox(width: AppTheme.gutterMd),
                  Expanded(
                    child: Text(
                      item.title,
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
            );
          },
        ),
      ),
    );
  }
}
