import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../router/route_names.dart';
import '../theme/app_colors.dart';

/// Shared bottom navigation bar for Trainer screens.
class TrainerBottomNav extends StatelessWidget {
  const TrainerBottomNav({super.key, required this.currentIndex});

  final int currentIndex;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;

    return NavigationBar(
      selectedIndex: currentIndex,
      backgroundColor: scheme.surfaceContainerLow,
      indicatorColor: AppColors.accent.withValues(alpha: 0.16),
      onDestinationSelected: (index) {
        switch (index) {
          case 0:
            context.go(RouteNames.trainerCheckIn);
          case 1:
            context.go(RouteNames.trainerTrainees);
          case 2:
            context.go(RouteNames.trainerPracticesHistory);
          case 3:
            context.go(RouteNames.trainerTrainees);
        }
      },
      destinations: [
        NavigationDestination(
          icon: const Icon(Icons.qr_code_scanner_rounded),
          label: l10n.navCheckIn,
        ),
        NavigationDestination(
          icon: const Icon(Icons.group_outlined),
          selectedIcon: const Icon(Icons.group_rounded, color: AppColors.accent),
          label: l10n.navTrainees,
        ),
        NavigationDestination(
          icon: const Icon(Icons.fitness_center_rounded),
          label: l10n.navPractices,
        ),
        NavigationDestination(
          icon: const Icon(Icons.notifications_outlined),
          label: l10n.navNotifications,
        ),
      ],
    );
  }
}
