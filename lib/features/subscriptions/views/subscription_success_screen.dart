import 'package:barcode_widget/barcode_widget.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/router/route_names.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/el_safy_button.dart';
import '../../../../core/widgets/el_safy_card.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../../../core/widgets/trainer_bottom_nav.dart';
import '../../auth/data/models/user_role.dart';
import '../data/models/subscription_creation_result.dart';

/// Confirmation screen matching `design/screens/18-subscription-success`.
class SubscriptionSuccessScreen extends StatelessWidget {
  const SubscriptionSuccessScreen({super.key, required this.result});

  final SubscriptionCreationResult result;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final semantic = AppSemanticColors.of(context);
    final trainee = result.trainee;
    final sub = result.subscription;
    final isVip = sub.level == TraineeLevel.vip;
    final days = sub.durationMonths * 30;
    final code = trainee.checkInCode ?? '000000';
    final formattedCode =
        code.length == 6 ? '${code.substring(0, 3)} ${code.substring(3)}' : code;

    return Scaffold(
      appBar: AppBar(
        shape: Border(bottom: BorderSide(color: scheme.outlineVariant)),
        leading: Padding(
          padding: const EdgeInsets.all(8),
          child: IconButton.filledTonal(
            onPressed: () => context.go(RouteNames.trainerTrainees),
            icon: const Icon(Symbols.arrow_back, size: 20),
          ),
        ),
        title: Text(l10n.subscriptionActivated, style: textTheme.headlineSmall),
      ),
      bottomNavigationBar: const TrainerBottomNav(currentIndex: 1),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppTheme.pageMargin),
          children: [
            Column(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: semantic.success,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Symbols.check,
                    color: semantic.onSuccess,
                    size: 28,
                  ),
                ),
                const SizedBox(height: AppTheme.gutterSm),
                Text(
                  trainee.name,
                  style: textTheme.headlineMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppTheme.gutterXs),
                StatusBadge(
                  label:
                      '${isVip ? l10n.levelVip : l10n.levelRegular} · ${l10n.daysLeftLabel(days)}',
                  tone: isVip ? StatusBadgeTone.accent : StatusBadgeTone.neutral,
                ),
              ],
            ),
            const SizedBox(height: AppTheme.gutterLg),
            ElSafyCard(
              padding: const EdgeInsets.all(AppTheme.gutterXl),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(AppTheme.gutterLg),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(AppTheme.radiusCard),
                    ),
                    child: BarcodeWidget(
                      barcode: Barcode.qrCode(),
                      data: trainee.qrToken ?? trainee.uid,
                      width: 176,
                      height: 176,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: AppTheme.gutterMd),
                  Text(l10n.sixDigitCode, style: textTheme.labelSmall),
                  const SizedBox(height: AppTheme.gutterXs),
                  Text(
                    formattedCode,
                    style: AppTypography.monoLarge(semantic.accentHighlight),
                  ),
                ],
              ),
            ),
            if (result.temporaryPassword != null) ...[
              const SizedBox(height: AppTheme.gutterMd),
              ElSafyCard(
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.temporaryPassword,
                            style: textTheme.labelSmall,
                          ),
                          const SizedBox(height: AppTheme.gutterXs),
                          Text(
                            result.temporaryPassword!,
                            style: AppTypography.monoLarge(scheme.onSurface),
                          ),
                        ],
                      ),
                    ),
                    OutlinedButton(
                      onPressed: () {
                        Clipboard.setData(
                          ClipboardData(text: result.temporaryPassword!),
                        );
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(l10n.copiedToClipboard)),
                        );
                      },
                      child: Text(l10n.copy),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: AppTheme.gutterMd),
            Center(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppTheme.gutterMd,
                  vertical: AppTheme.gutterXs,
                ),
                decoration: BoxDecoration(
                  color: scheme.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(9999),
                  border: Border.all(color: scheme.outlineVariant),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Symbols.shield,
                      size: 16,
                      color: semantic.accentHighlight,
                    ),
                    const SizedBox(width: AppTheme.gutterXs),
                    Flexible(
                      child: Text(
                        l10n.screenProtectedNotice,
                        style: textTheme.labelSmall,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppTheme.gutterLg),
            ElSafyButton(
              label: l10n.done,
              onPressed: () => context.go(RouteNames.trainerTrainees),
            ),
          ],
        ),
      ),
    );
  }
}
