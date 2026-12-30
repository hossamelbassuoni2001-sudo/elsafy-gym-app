import 'dart:ui';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../l10n/app_localizations.dart';
import '../services/screen_protection_service.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'el_safy_card.dart';

/// Global privacy overlay rendering `34-screen-recording-overlay` and
/// `35-app-switcher-cover` when [ScreenProtectionService] detects capture or
/// app-switcher backgrounding.
class ScreenProtectionOverlay extends ConsumerWidget {
  const ScreenProtectionOverlay({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode =
        ref.watch(screenProtectionOverlayProvider).valueOrNull ??
        ScreenProtectionOverlayMode.none;

    if (mode == ScreenProtectionOverlayMode.none) {
      return child;
    }

    return Stack(
      children: [
        child,
        Positioned.fill(
          child: mode == ScreenProtectionOverlayMode.appSwitcher
              ? const _AppSwitcherCover()
              : const _ScreenRecordingOverlay(),
        ),
      ],
    );
  }
}

class _AppSwitcherCover extends StatelessWidget {
  const _AppSwitcherCover();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);
    return ColoredBox(
      color: scheme.surface,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                color: AppColors.accent,
                borderRadius: BorderRadius.circular(AppTheme.radiusXl),
              ),
              child: const Icon(
                Icons.fitness_center_rounded,
                size: 44,
                color: AppColors.onAccent,
              ),
            ),
            const SizedBox(height: AppTheme.gutterLg),
            Text(
              l10n.appTitle,
              style: Theme.of(context).textTheme.displayLarge,
            ),
          ],
        ),
      ),
    );
  }
}

class _ScreenRecordingOverlay extends StatelessWidget {
  const _ScreenRecordingOverlay();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
      child: ColoredBox(
        color: scheme.surface.withValues(alpha: 0.78),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(AppTheme.pageMargin),
            child: ElSafyCard(
              padding: const EdgeInsets.all(AppTheme.gutterXl),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      color: AppColors.danger.withValues(alpha: 0.15),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.lock_rounded,
                      size: 32,
                      color: AppColors.danger,
                    ),
                  ),
                  const SizedBox(height: AppTheme.gutterMd),
                  Text(
                    l10n.screenRecordingTitle,
                    style: Theme.of(context).textTheme.headlineMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppTheme.gutterXs),
                  Text(
                    l10n.screenRecordingBody,
                    style: Theme.of(context).textTheme.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
