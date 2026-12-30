import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/router/route_names.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/el_safy_button.dart';
import '../../../../core/widgets/el_safy_card.dart';

/// Trainee VIP Benefits comparison screen matching `design/screens/27-vip-benefits`.
class VipBenefitsScreen extends StatelessWidget {
  const VipBenefitsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back_rounded),
        ),
        title: Text(l10n.upgradeToVipTitle),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppTheme.pageMargin),
          children: [
            ElSafyCard(
              borderColor: AppColors.accent,
              padding: const EdgeInsets.all(AppTheme.gutterXl),
              child: Column(
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    decoration: const BoxDecoration(
                      color: AppColors.accent,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.workspace_premium_rounded,
                      size: 32,
                      color: AppColors.onAccent,
                    ),
                  ),
                  const SizedBox(height: AppTheme.gutterMd),
                  Text(
                    l10n.trainSmarterWithVip,
                    style: textTheme.headlineMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppTheme.gutterXs),
                  Text(
                    l10n.vipBenefitsSubtitle,
                    style: textTheme.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppTheme.gutterLg),
            ElSafyCard(
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        flex: 6,
                        child: Text(
                          l10n.featuresLabel,
                          style: textTheme.titleMedium,
                        ),
                      ),
                      Expanded(
                        flex: 3,
                        child: Text(
                          l10n.levelRegular,
                          style: textTheme.labelSmall,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      Expanded(
                        flex: 3,
                        child: Text(
                          l10n.levelVip,
                          style: textTheme.labelSmall?.copyWith(
                            color: AppColors.accent,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                  const Divider(height: AppTheme.gutterLg),
                  _FeatureRow(
                    label: l10n.featureQrCheckIn,
                    regularIncluded: true,
                    vipIncluded: true,
                    scheme: scheme,
                  ),
                  const Divider(height: AppTheme.gutterMd),
                  _FeatureRow(
                    label: l10n.featureSubTracking,
                    regularIncluded: true,
                    vipIncluded: true,
                    scheme: scheme,
                  ),
                  const Divider(height: AppTheme.gutterMd),
                  _FeatureRow(
                    label: l10n.featureNotifications,
                    regularIncluded: true,
                    vipIncluded: true,
                    scheme: scheme,
                  ),
                  const Divider(height: AppTheme.gutterMd),
                  _FeatureRow(
                    label: l10n.featureVipPractices,
                    regularIncluded: false,
                    vipIncluded: true,
                    scheme: scheme,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppTheme.gutterLg),
            ElSafyButton(
              label: l10n.upgradeToVipTitle,
              onPressed: () => context.push(RouteNames.traineeUpgradeSummary),
            ),
          ],
        ),
      ),
    );
  }
}

class _FeatureRow extends StatelessWidget {
  const _FeatureRow({
    required this.label,
    required this.regularIncluded,
    required this.vipIncluded,
    required this.scheme,
  });

  final String label;
  final bool regularIncluded;
  final bool vipIncluded;
  final ColorScheme scheme;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 6,
          child: Text(label, style: Theme.of(context).textTheme.bodyMedium),
        ),
        Expanded(
          flex: 3,
          child: Icon(
            regularIncluded ? Icons.check_circle_rounded : Icons.remove_rounded,
            size: 20,
            color: regularIncluded ? AppColors.success : scheme.onSurfaceVariant,
          ),
        ),
        Expanded(
          flex: 3,
          child: Icon(
            vipIncluded ? Icons.check_circle_rounded : Icons.remove_rounded,
            size: 20,
            color: vipIncluded ? AppColors.accent : scheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
