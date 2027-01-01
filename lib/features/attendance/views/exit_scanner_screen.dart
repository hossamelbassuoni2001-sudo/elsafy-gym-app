import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../../core/errors/app_exception.dart';
import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/router/route_names.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/el_safy_button.dart';
import '../../../../core/widgets/el_safy_card.dart';
import '../../../../core/widgets/status_badge.dart';
import 'managers/exit_scan_view_model.dart';
import 'widgets/qr_scanner_frame.dart';

/// Trainee Exit Scanner screen (`37` + `37a` invalid, `37b` no session,
/// `37c` already out, `37d` offline, `37e` camera denied).
class ExitScannerScreen extends ConsumerStatefulWidget {
  const ExitScannerScreen({
    super.key,
    this.useMockScanner = false,
  });

  final bool useMockScanner;

  @override
  ConsumerState<ExitScannerScreen> createState() => _ExitScannerScreenState();
}

class _ExitScannerScreenState extends ConsumerState<ExitScannerScreen> {
  MobileScannerController? _controller;

  @override
  void initState() {
    super.initState();
    if (!widget.useMockScanner) {
      _controller = MobileScannerController();
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final scanState = ref.watch(exitScanViewModelProvider);

    ref.listen(exitScanViewModelProvider, (prev, next) {
      if (next is ExitScanSuccess) {
        ref.read(exitScanViewModelProvider.notifier).reset();
        context.pushReplacement(RouteNames.sessionComplete, extra: next.record);
      }
    });

    final errorInfo = switch (scanState) {
      ExitScanError(
        error: AttendanceFailure(reason: AttendanceErrorCode.invalidExitToken),
      ) =>
        (l10n.invalidExitQrTitle, l10n.invalidExitQrBody),
      ExitScanError(
        error: AttendanceFailure(reason: AttendanceErrorCode.noActiveSession),
      ) =>
        (l10n.noActiveSessionTitle, l10n.noActiveSessionBody),
      ExitScanError(
        error: AttendanceFailure(reason: AttendanceErrorCode.alreadyCheckedOut),
      ) =>
        (l10n.alreadyCheckedOutTitle, l10n.alreadyCheckedOutBody),
      ExitScanError(
        error: AttendanceFailure(reason: AttendanceErrorCode.offline),
      ) =>
        (l10n.offlineTitle, l10n.offlineBody),
      ExitScanError() => (l10n.errorGeneric, l10n.offlineBody),
      _ => null,
    };

    return Scaffold(
      appBar: AppBar(
        shape: Border(
          bottom: BorderSide(color: Theme.of(context).colorScheme.outlineVariant),
        ),
        leading: Padding(
          padding: const EdgeInsets.all(8),
          child: IconButton.filledTonal(
            onPressed: () {
              ref.read(exitScanViewModelProvider.notifier).reset();
              context.pop();
            },
            icon: const Icon(Symbols.arrow_back, size: 20),
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.appTitle, style: textTheme.labelSmall),
            Text(l10n.exitScannerTitle, style: textTheme.headlineSmall),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppTheme.pageMargin),
            child: Center(
              child: StatusBadge(
                label: l10n.activeInGym,
                tone: StatusBadgeTone.success,
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppTheme.pageMargin),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Center(
                  child: errorInfo != null
                      ? ElSafyCard(
                          padding: const EdgeInsets.all(AppTheme.gutterXl),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Symbols.error,
                                size: 48,
                                color: AppSemanticColors.of(context).danger,
                              ),
                              const SizedBox(height: AppTheme.gutterMd),
                              Text(
                                errorInfo.$1,
                                style: textTheme.headlineSmall,
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: AppTheme.gutterXs),
                              Text(
                                errorInfo.$2,
                                style: textTheme.bodyMedium,
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: AppTheme.gutterLg),
                              ElSafyButton(
                                label: l10n.retry,
                                onPressed: () => ref
                                    .read(exitScanViewModelProvider.notifier)
                                    .reset(),
                              ),
                            ],
                          ),
                        )
                      : QrScannerFrame(
                          controller: _controller,
                          useMockViewfinder: widget.useMockScanner,
                          isScanningPaused: scanState is ExitScanSubmitting,
                          title: l10n.pointAtExitQr,
                          subtitle: l10n.checkoutRecordsAuto,
                          onDetect: (token) {
                            ref
                                .read(exitScanViewModelProvider.notifier)
                                .submitExitQr(token);
                          },
                        ),
                ),
              ),
              ElSafyButton(
                label: l10n.backToHome,
                onPressed: () {
                  ref.read(exitScanViewModelProvider.notifier).reset();
                  context.pop();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
