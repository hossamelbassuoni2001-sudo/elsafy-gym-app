import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/router/route_names.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/widgets/el_safy_button.dart';
import '../../../../core/widgets/el_safy_card.dart';
import '../data/models/upgrade_request.dart';

/// Trainee Request Sent confirmation screen matching `design/screens/29-request-sent`.
class RequestSentScreen extends StatelessWidget {
  const RequestSentScreen({super.key, required this.request});

  final UpgradeRequest request;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final locale = Localizations.localeOf(context).languageCode;
    final semantic = AppSemanticColors.of(context);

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
                        Symbols.mark_email_read,
                        size: 36,
                        color: semantic.success,
                      ),
                    ),
                    const SizedBox(height: AppTheme.gutterMd),
                    Text(
                      l10n.requestSentTitle,
                      style: textTheme.headlineMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: AppTheme.gutterXs),
                    Text(
                      l10n.requestSentBody,
                      style: textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: AppTheme.gutterLg),
                    Text(l10n.requestCodeLabel, style: textTheme.labelSmall),
                    Text(
                      request.requestCode,
                      style: AppTypography.monoLarge(semantic.accentHighlight),
                    ),
                    const SizedBox(height: AppTheme.gutterSm),
                    Text(
                      CurrencyFormatter.formatEgp(
                        request.estimatedAmount,
                        locale: locale,
                      ),
                      style: textTheme.titleMedium,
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
