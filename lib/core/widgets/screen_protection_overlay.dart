import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../services/screen_protection_service.dart';
import '../theme/app_theme.dart';
import 'el_safy_card.dart';
import 'el_safy_logo.dart';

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
          child: switch (mode) {
            ScreenProtectionOverlayMode.appSwitcher =>
              const _AppSwitcherCover(),
            ScreenProtectionOverlayMode.screenRecording =>
              const _ScreenRecordingOverlay(),
            ScreenProtectionOverlayMode.screenshotWarning =>
              const _ScreenshotWarningOverlay(),
            ScreenProtectionOverlayMode.none => const SizedBox.shrink(),
          },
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
            const ElSafyLogo(size: 96, borderRadius: 9999),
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
    final semantic = AppSemanticColors.of(context);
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
                      color: semantic.danger.withValues(alpha: 0.15),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Symbols.lock,
                      size: 32,
                      color: semantic.danger,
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

class _ScreenshotWarningOverlay extends ConsumerWidget {
  const _ScreenshotWarningOverlay();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = Theme.of(context).colorScheme;
    final semantic = AppSemanticColors.of(context);
    final l10n = AppLocalizations.of(context);
    return ColoredBox(
      color: scheme.surface.withValues(alpha: 0.85),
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
                    color: semantic.warning.withValues(alpha: 0.15),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Symbols.warning,
                    size: 32,
                    color: semantic.warning,
                  ),
                ),
                const SizedBox(height: AppTheme.gutterMd),
                Text(
                  l10n.screenshotWarningTitle,
                  style: Theme.of(context).textTheme.headlineMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppTheme.gutterXs),
                Text(
                  l10n.screenshotWarningBody,
                  style: Theme.of(context).textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppTheme.gutterLg),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => ref
                        .read(screenProtectionServiceProvider)
                        .dismissScreenshotWarning(),
                    child: Text(l10n.done),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
