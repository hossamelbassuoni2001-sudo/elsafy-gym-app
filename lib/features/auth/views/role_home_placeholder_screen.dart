import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/router/route_names.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/el_safy_button.dart';
import '../../../core/widgets/el_safy_card.dart';
import '../data/models/user_role.dart';

/// Temporary Phase 1 role landing screen replaced in Phases 2-7.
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
