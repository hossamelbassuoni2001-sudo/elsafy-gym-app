import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../router/route_names.dart';
import 'el_safy_bottom_nav.dart';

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

    final items = <ElSafyNavItem>[
      ElSafyNavItem(icon: Symbols.home, label: l10n.navHome),
      ElSafyNavItem(icon: Symbols.qr_code_2, label: l10n.navMyQr),
      if (isVip)
        ElSafyNavItem(icon: Symbols.fitness_center, label: l10n.navPractices),
      ElSafyNavItem(icon: Symbols.notifications, label: l10n.navNotifications),
    ];

    return ElSafyBottomNav(
      currentIndex: currentIndex.clamp(0, items.length - 1),
      items: items,
      onTap: (index) {
        if (index == 0) {
          context.go(RouteNames.traineeHome);
        } else if (index == 1) {
          context.go(RouteNames.traineeQr);
        } else if (isVip && index == 2) {
          context.go(RouteNames.traineePractices);
        } else {
          context.go(RouteNames.notifications);
        }
      },
    );
  }
}
