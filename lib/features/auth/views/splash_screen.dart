import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/el_safy_logo.dart';

/// Splash screen matching `design/screens/01-splash/Splash.html`.
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppTheme.pageMargin,
            vertical: AppTheme.gutterXl,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(l10n.splashSubtitle, style: textTheme.labelSmall),
                  Text(
                    'v1.0.0',
                    style: AppTypography.monoMedium(scheme.onSurfaceVariant),
                  ),
                ],
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const ElSafyLogo(size: 144, borderRadius: 9999),
                  const SizedBox(height: AppTheme.gutterLg),
                  Text(l10n.appTitle, style: textTheme.displayLarge),
                  const SizedBox(height: AppTheme.gutterXs),
                  Text(
                    l10n.appTagline,
                    style: textTheme.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    width: 192,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(9999),
                      child: LinearProgressIndicator(
                        minHeight: 6,
                        backgroundColor: scheme.surfaceContainerHighest,
                        color: AppColors.accent,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppTheme.gutterMd),
                  Text(l10n.splashLoading, style: textTheme.labelSmall),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
