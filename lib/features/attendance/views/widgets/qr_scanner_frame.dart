import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/theme/app_theme.dart';

/// Reusable QR scanner viewfinder wrapping `mobile_scanner` with corner reticles
/// and an optional static preview mode for widget tests.
class QrScannerFrame extends StatelessWidget {
  const QrScannerFrame({
    super.key,
    required this.controller,
    required this.onDetect,
    required this.title,
    required this.subtitle,
    this.isScanningPaused = false,
    this.useMockViewfinder = false,
  });

  final MobileScannerController? controller;
  final void Function(String rawValue) onDetect;
  final String title;
  final String subtitle;
  final bool isScanningPaused;
  final bool useMockViewfinder;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 300, maxHeight: 300),
          child: AspectRatio(
            aspectRatio: 1,
            child: Container(
              decoration: BoxDecoration(
                color: scheme.surfaceContainerLowest,
                borderRadius: BorderRadius.circular(AppTheme.radiusXl),
                border: Border.all(color: scheme.outlineVariant),
              ),
              clipBehavior: Clip.antiAlias,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  if (!useMockViewfinder && controller != null)
                    MobileScanner(
                      controller: controller,
                      onDetect: (capture) {
                        if (isScanningPaused) return;
                        final code = capture.barcodes.firstOrNull?.rawValue;
                        if (code != null && code.isNotEmpty) {
                          onDetect(code);
                        }
                      },
                      errorBuilder: (context, error, child) {
                        return _ScannerPlaceholder(
                          title: l10n.cameraDeniedTitle,
                          subtitle: l10n.cameraDeniedBody,
                          icon: Symbols.no_photography,
                          isError: true,
                        );
                      },
                    )
                  else
                    _ScannerPlaceholder(
                      title: title,
                      subtitle: subtitle,
                      icon: Symbols.qr_code_scanner,
                    ),
                  const _CornerReticles(),
                ],
              ),
            ),
          ),
        ),
        if (controller != null) ...[
          const SizedBox(height: AppTheme.gutterMd),
          OutlinedButton.icon(
            onPressed: () => controller?.toggleTorch(),
            icon: const Icon(Symbols.flashlight_on, size: 18),
            label: Text(l10n.toggleFlash, style: textTheme.labelMedium),
          ),
        ],
      ],
    );
  }
}

class _ScannerPlaceholder extends StatelessWidget {
  const _ScannerPlaceholder({
    required this.title,
    required this.subtitle,
    required this.icon,
    this.isError = false,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final bool isError;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.all(AppTheme.gutterXl),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 48,
            color: isError
                ? AppSemanticColors.of(context).danger
                : scheme.onSurfaceVariant,
          ),
          const SizedBox(height: AppTheme.gutterSm),
          Text(
            title,
            style: textTheme.titleMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppTheme.gutterXs),
          Text(
            subtitle,
            style: textTheme.bodySmall,
            textAlign: TextAlign.center,
          ),
          if (!isError) ...[
            const SizedBox(height: AppTheme.gutterLg),
            Container(
              width: 180,
              height: 2,
              color: AppSemanticColors.of(context).accentHighlight,
            ),
          ],
        ],
      ),
    );
  }
}

class _CornerReticles extends StatelessWidget {
  const _CornerReticles();

  @override
  Widget build(BuildContext context) {
    const size = 28.0;
    const stroke = 4.0;
    final reticleColor = AppSemanticColors.of(context).accentHighlight;
    return IgnorePointer(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Stack(
          children: [
            Positioned(
              top: 0,
              left: 0,
              child: Container(
                width: size,
                height: size,
                decoration: BoxDecoration(
                  border: Border(
                    top: BorderSide(color: reticleColor, width: stroke),
                    left: BorderSide(color: reticleColor, width: stroke),
                  ),
                ),
              ),
            ),
            Positioned(
              top: 0,
              right: 0,
              child: Container(
                width: size,
                height: size,
                decoration: BoxDecoration(
                  border: Border(
                    top: BorderSide(color: reticleColor, width: stroke),
                    right: BorderSide(color: reticleColor, width: stroke),
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              child: Container(
                width: size,
                height: size,
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: reticleColor, width: stroke),
                    left: BorderSide(color: reticleColor, width: stroke),
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              right: 0,
              child: Container(
                width: size,
                height: size,
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: reticleColor, width: stroke),
                    right: BorderSide(color: reticleColor, width: stroke),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
