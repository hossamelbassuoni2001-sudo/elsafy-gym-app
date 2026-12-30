import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../router/route_names.dart';
import '../theme/app_colors.dart';

/// Shared bottom navigation bar for Admin screens.
class AdminBottomNav extends StatelessWidget {
  const AdminBottomNav({super.key, required this.currentIndex});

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
            context.go(RouteNames.adminDashboard);
          case 1:
            context.go(RouteNames.adminSubscriptions);
          case 2:
            context.go(RouteNames.adminExpenses);
          case 3:
            context.go(RouteNames.adminMaintenance);
          case 4:
            context.go(RouteNames.adminTrainers);
          default:
            context.go(RouteNames.adminDashboard);
        }
      },
      destinations: [
        NavigationDestination(
          icon: const Icon(Icons.dashboard_outlined),
          selectedIcon:
              const Icon(Icons.dashboard_rounded, color: AppColors.accent),
          label: l10n.navDashboard,
        ),
        NavigationDestination(
          icon: const Icon(Icons.group_outlined),
          selectedIcon:
              const Icon(Icons.group_rounded, color: AppColors.accent),
          label: l10n.navMembers,
        ),
        NavigationDestination(
          icon: const Icon(Icons.payments_outlined),
          label: l10n.navFinance,
        ),
        NavigationDestination(
          icon: const Icon(Icons.build_outlined),
          label: l10n.navMaintenance,
        ),
        NavigationDestination(
          icon: const Icon(Icons.menu_rounded),
          selectedIcon:
              const Icon(Icons.menu_rounded, color: AppColors.accent),
          label: l10n.navMore,
        ),
      ],
    );
  }
}
