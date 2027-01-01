import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../router/route_names.dart';
import 'el_safy_bottom_nav.dart';

/// Shared bottom navigation bar for Trainer screens.
class TrainerBottomNav extends StatelessWidget {
  const TrainerBottomNav({super.key, required this.currentIndex});

  final int currentIndex;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return ElSafyBottomNav(
      currentIndex: currentIndex,
      onTap: (index) {
        switch (index) {
          case 0:
            context.go(RouteNames.trainerCheckIn);
          case 1:
            context.go(RouteNames.trainerTrainees);
          case 2:
            context.go(RouteNames.trainerPracticesHistory);
          case 3:
            context.go(RouteNames.notifications);
        }
      },
      items: [
        ElSafyNavItem(icon: Symbols.qr_code_scanner, label: l10n.navCheckIn),
        ElSafyNavItem(icon: Symbols.group, label: l10n.navTrainees),
        ElSafyNavItem(icon: Symbols.fitness_center, label: l10n.navPractices),
        ElSafyNavItem(icon: Symbols.notifications, label: l10n.navNotifications),
      ],
    );
  }
}
