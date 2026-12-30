import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../router/route_names.dart';
import '../theme/app_colors.dart';

/// Trainee bottom navigation bar: 4 tabs for VIP (includes Practices),
/// 3 tabs for Regular (no Practices tab).
class TraineeBottomNav extends StatelessWidget {
  const TraineeBottomNav({
    super.key,
    required this.currentIndex,
    required this.isVip,
  });

  final int currentIndex;
  final bool isVip;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;

    final destinations = <NavigationDestination>[
      NavigationDestination(
        icon: const Icon(Icons.home_outlined),
        selectedIcon: const Icon(Icons.home_rounded, color: AppColors.accent),
        label: l10n.navHome,
      ),
      NavigationDestination(
        icon: const Icon(Icons.qr_code_2_rounded),
        selectedIcon:
            const Icon(Icons.qr_code_2_rounded, color: AppColors.accent),
        label: l10n.navMyQr,
      ),
      if (isVip)
        NavigationDestination(
          icon: const Icon(Icons.fitness_center_rounded),
          selectedIcon:
              const Icon(Icons.fitness_center_rounded, color: AppColors.accent),
          label: l10n.navPractices,
        ),
      NavigationDestination(
        icon: const Icon(Icons.notifications_outlined),
        selectedIcon:
            const Icon(Icons.notifications_rounded, color: AppColors.accent),
        label: l10n.navNotifications,
      ),
    ];

    return NavigationBar(
      selectedIndex: currentIndex.clamp(0, destinations.length - 1),
      backgroundColor: scheme.surfaceContainerLow,
      indicatorColor: AppColors.accent.withValues(alpha: 0.16),
      onDestinationSelected: (index) {
        if (index == 0) {
          context.go(RouteNames.traineeHome);
        } else if (index == 1) {
          context.go(RouteNames.traineeQr);
        } else if (isVip && index == 2) {
          context.go(RouteNames.traineePractices);
        } else {
          context.go(RouteNames.traineeHome);
        }
      },
      destinations: destinations,
    );
  }
}
