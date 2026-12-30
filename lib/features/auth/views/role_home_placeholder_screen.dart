import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/router/route_names.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/admin_bottom_nav.dart';
import '../../../core/widgets/el_safy_button.dart';
import '../../../core/widgets/el_safy_card.dart';
import '../data/models/user_role.dart';

/// Temporary role landing screen replaced as each phase completes.
class RoleHomePlaceholderScreen extends StatelessWidget {
  const RoleHomePlaceholderScreen({super.key, required this.role});

  final UserRole role;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final title = switch (role) {
      UserRole.admin => l10n.dashboardPlaceholderTitle,
      UserRole.trainer => l10n.trainerHomePlaceholderTitle,
      UserRole.trainee => l10n.traineeHomePlaceholderTitle,
    };

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        actions: [
          IconButton(
            onPressed: () => context.push(RouteNames.settings),
            icon: const Icon(Icons.settings_outlined),
            tooltip: l10n.openSettings,
          ),
        ],
      ),
      bottomNavigationBar:
          role == UserRole.admin ? const AdminBottomNav(currentIndex: 0) : null,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(AppTheme.pageMargin),
          child: ElSafyCard(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(title, style: Theme.of(context).textTheme.headlineMedium),
                const SizedBox(height: AppTheme.gutterSm),
                Text(
                  l10n.comingInNextPhase,
                  style: Theme.of(context).textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppTheme.gutterLg),
                if (role == UserRole.admin) ...[
                  ElSafyButton(
                    label: l10n.liveFloorTitle,
                    icon: Icons.sensors_rounded,
                    onPressed: () => context.push(RouteNames.adminLiveFloor),
                  ),
                  const SizedBox(height: AppTheme.gutterSm),
                  ElSafyButton(
                    label: l10n.exitQrTitle,
                    icon: Icons.qr_code_2_rounded,
                    onPressed: () => context.push(RouteNames.adminExitQr),
                  ),
                  const SizedBox(height: AppTheme.gutterSm),
                  ElSafyButton(
                    label: l10n.attendanceReportTitle,
                    icon: Icons.fact_check_outlined,
                    onPressed: () => context.push(RouteNames.adminAttendance),
                  ),
                  const SizedBox(height: AppTheme.gutterSm),
                  ElSafyButton(
                    label: l10n.subscriptionsTitle,
                    icon: Icons.receipt_long_outlined,
                    onPressed: () => context.push(RouteNames.adminSubscriptions),
                  ),
                  const SizedBox(height: AppTheme.gutterSm),
                  ElSafyButton(
                    label: l10n.trainersTitle,
                    icon: Icons.badge_outlined,
                    onPressed: () => context.push(RouteNames.adminTrainers),
                  ),
                  const SizedBox(height: AppTheme.gutterSm),
                ],
                if (role == UserRole.trainee) ...[
                  ElSafyButton(
                    label: l10n.exitScannerTitle,
                    icon: Icons.qr_code_scanner_rounded,
                    onPressed: () => context.push(RouteNames.traineeExitScan),
                  ),
                  const SizedBox(height: AppTheme.gutterSm),
                ],
                ElSafyButton(
                  label: l10n.openSettings,
                  icon: Icons.settings_outlined,
                  onPressed: () => context.push(RouteNames.settings),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
