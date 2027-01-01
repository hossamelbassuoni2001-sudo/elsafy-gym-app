import 'package:barcode_widget/barcode_widget.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/admin_bottom_nav.dart';
import '../../../../core/widgets/el_safy_button.dart';
import '../../../../core/widgets/el_safy_card.dart';
import 'managers/live_floor_view_model.dart';
import 'managers/my_session_view_model.dart';

/// Admin Exit QR screen matching `design/screens/42-admin-exit-qr`.
class AdminExitQrScreen extends ConsumerWidget {
  const AdminExitQrScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final token = ref.watch(exitTokenProvider).valueOrNull ?? 'EXIT-GYM-01';
    final maxMinutes = ref.watch(maxSessionMinutesProvider).valueOrNull ?? 180;
    final actionState = ref.watch(adminExitQrViewModelProvider);

    return Scaffold(
      appBar: AppBar(
        shape: Border(bottom: BorderSide(color: scheme.outlineVariant)),
        leading: Padding(
          padding: const EdgeInsets.all(8),
          child: IconButton.filledTonal(
            onPressed: () => context.pop(),
            icon: const Icon(Symbols.arrow_back, size: 20),
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.roleAdmin, style: textTheme.labelSmall),
            Text(l10n.exitQrTitle, style: textTheme.headlineSmall),
          ],
        ),
      ),
      bottomNavigationBar: const AdminBottomNav(currentIndex: 4),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppTheme.pageMargin),
          children: [
            ElSafyCard(
              padding: const EdgeInsets.all(AppTheme.gutterXl),
              child: Column(
                children: [
                  Text(l10n.exitGateTitle, style: textTheme.titleLarge),
                  const SizedBox(height: AppTheme.gutterXs),
                  Text(
                    l10n.exitGateSubtitle,
                    style: textTheme.bodySmall,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppTheme.gutterLg),
                  Container(
                    padding: const EdgeInsets.all(AppTheme.gutterLg),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(AppTheme.radiusCard),
                    ),
                    child: BarcodeWidget(
                      barcode: Barcode.qrCode(),
                      data: token,
                      width: 192,
                      height: 192,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: AppTheme.gutterMd),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppTheme.gutterMd,
                      vertical: AppTheme.gutterXs,
                    ),
                    decoration: BoxDecoration(
                      color: scheme.surfaceContainerHigh,
                      borderRadius: BorderRadius.circular(9999),
                    ),
                    child: Text(
                      token,
                      style: AppTypography.monoMedium(scheme.onSurface),
                    ),
                  ),
                  const SizedBox(height: AppTheme.gutterLg),
                  ElSafyButton(
                    label: l10n.generateNewCode,
                    icon: Symbols.refresh,
                    isLoading: actionState is ExitQrSubmitting,
                    onPressed: () => _confirmRotate(context, ref),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppTheme.gutterMd),
            ElSafyCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.maxSessionLengthTitle,
                    style: textTheme.titleMedium,
                  ),
                  const SizedBox(height: AppTheme.gutterXs),
                  Text(l10n.maxSessionLengthDesc, style: textTheme.bodySmall),
                  const SizedBox(height: AppTheme.gutterMd),
                  Row(
                    children: [
                      for (final hours in [2, 3, 4, 5]) ...[
                        Expanded(
                          child: ChoiceChip(
                            label: Text('${hours}h'),
                            selected: maxMinutes == hours * 60,
                            onSelected: (_) => ref
                                .read(adminExitQrViewModelProvider.notifier)
                                .updateMaxSessionMinutes(hours * 60),
                            selectedColor: scheme.primary,
                            labelStyle: textTheme.labelMedium?.copyWith(
                              color: maxMinutes == hours * 60
                                  ? scheme.onPrimary
                                  : scheme.onSurface,
                            ),
                            shape: const StadiumBorder(),
                            showCheckmark: false,
                          ),
                        ),
                        if (hours != 5) const SizedBox(width: AppTheme.gutterXs),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _confirmRotate(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.rotateWarningTitle),
        content: Text(l10n.rotateWarningBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l10n.keepCurrent),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(l10n.confirmNewCode),
          ),
        ],
      ),
    );
    if (ok == true) {
      await ref.read(adminExitQrViewModelProvider.notifier).rotateToken();
    }
  }
}
