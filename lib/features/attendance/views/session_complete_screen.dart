import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/router/route_names.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/el_safy_button.dart';
import '../../../../core/widgets/el_safy_card.dart';
import '../data/models/attendance_record.dart';

/// Trainee Session Complete screen matching `design/screens/38-session-complete`.
class SessionCompleteScreen extends StatelessWidget {
  const SessionCompleteScreen({super.key, required this.record});

  final AttendanceRecord record;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final semantic = AppSemanticColors.of(context);
    final dur = record.duration ?? Duration.zero;
    final durText = '${dur.inHours}h ${dur.inMinutes % 60}m';

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppTheme.pageMargin),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElSafyCard(
                padding: const EdgeInsets.all(AppTheme.gutterXl),
                child: Column(
                  children: [
                    Container(
                      width: 64,
                      height: 64,
                      decoration: BoxDecoration(
                        color: semantic.success.withValues(alpha: 0.15),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Symbols.check_circle,
                        size: 36,
                        color: semantic.success,
                      ),
                    ),
                    const SizedBox(height: AppTheme.gutterMd),
                    Text(
                      l10n.sessionCompleteTitle,
                      style: textTheme.headlineMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: AppTheme.gutterXs),
                    Text(
                      l10n.sessionCompleteBody,
                      style: textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: AppTheme.gutterLg),
                    Text(l10n.durationLabelShort, style: textTheme.labelSmall),
                    Text(
                      durText,
                      style: textTheme.headlineLarge?.copyWith(
                        color: semantic.accentHighlight,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppTheme.gutterLg),
              ElSafyButton(
                label: l10n.backToHome,
                onPressed: () => context.go(RouteNames.traineeHome),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
