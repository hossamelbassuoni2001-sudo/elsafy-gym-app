import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../router/route_names.dart';
import 'el_safy_bottom_nav.dart';

/// Shared bottom navigation bar for Admin screens.
class AdminBottomNav extends StatelessWidget {
  const AdminBottomNav({super.key, required this.currentIndex});

  final int currentIndex;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return ElSafyBottomNav(
      currentIndex: currentIndex,
      onTap: (index) {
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
            context.go(RouteNames.adminMore);
          default:
            context.go(RouteNames.adminDashboard);
        }
      },
      items: [
        ElSafyNavItem(icon: Symbols.home, label: l10n.navDashboard),
        ElSafyNavItem(icon: Symbols.group, label: l10n.navMembers),
        ElSafyNavItem(icon: Symbols.payments, label: l10n.navFinance),
        ElSafyNavItem(icon: Symbols.build, label: l10n.navMaintenance),
        ElSafyNavItem(icon: Symbols.menu, label: l10n.navMore),
      ],
    );
  }
}
