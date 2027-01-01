import 'package:barcode_widget/barcode_widget.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/router/route_names.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/el_safy_card.dart';
import '../../../../core/widgets/el_safy_logo.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../../../core/widgets/trainee_bottom_nav.dart';
import 'managers/trainee_home_view_model.dart';

/// Trainee My QR screen matching `design/screens/23-trainee-qr`.
class TraineeQrScreen extends ConsumerWidget {
  const TraineeQrScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final homeAsync = ref.watch(traineeHomeViewModelProvider);

    return homeAsync.when(
      loading: () => const Scaffold(body: LoadingView()),
      error: (err, _) => Scaffold(body: Center(child: Text(l10n.errorGeneric))),
      data: (state) {
        final user = state.user;
        final code = user.checkInCode ?? '000000';
        final formattedCode = code.length == 6
            ? '${code.substring(0, 3)} ${code.substring(3)}'
            : code;

        return Scaffold(
          appBar: AppBar(
            shape: Border(bottom: BorderSide(color: scheme.outlineVariant)),
            title: Row(
              children: [
                const ElSafyLogo(size: 36, borderRadius: 9999),
                const SizedBox(width: AppTheme.gutterSm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l10n.appTitle, style: textTheme.labelSmall),
                      Text(l10n.myQrTitle, style: textTheme.headlineSmall),
                    ],
                  ),
                ),
              ],
            ),
            actions: [
              IconButton.filledTonal(
                onPressed: () => context.push(RouteNames.settings),
                icon: const Icon(Symbols.person, size: 20),
              ),
              const SizedBox(width: 8),
            ],
          ),
          bottomNavigationBar: TraineeBottomNav(
            currentIndex: 1,
            isVip: state.isVip,
          ),
          body: SafeArea(
            child: ListView(
              padding: const EdgeInsets.all(AppTheme.pageMargin),
              children: [
                Column(
                  children: [
                    Text(
                      user.name,
                      style: textTheme.headlineMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: AppTheme.gutterXs),
                    StatusBadge(
                      label:
                          '${state.isVip ? l10n.levelVip : l10n.levelRegular} · ${state.isExpired ? l10n.statusExpired : l10n.statusActive}',
                      tone: state.isExpired
                          ? StatusBadgeTone.danger
                          : (state.isVip
                              ? StatusBadgeTone.accent
                              : StatusBadgeTone.success),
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
                          borderRadius:
                              BorderRadius.circular(AppTheme.radiusCard),
                        ),
                        child: BarcodeWidget(
                          barcode: Barcode.qrCode(),
                          data: user.qrToken ?? user.uid,
                          width: 210,
                          height: 210,
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(height: AppTheme.gutterMd),
                      Text(l10n.sixDigitCode, style: textTheme.labelSmall),
                      const SizedBox(height: AppTheme.gutterXs),
                      Text(
                        formattedCode,
                        style: AppTypography.monoLarge(scheme.primary),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppTheme.gutterMd),
                Text(
                  l10n.showQrToTrainer,
                  style: textTheme.bodySmall,
                  textAlign: TextAlign.center,
                ),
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
                          color: scheme.primary,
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
              ],
            ),
          ),
        );
      },
    );
  }
}
