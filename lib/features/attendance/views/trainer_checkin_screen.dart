import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/router/route_names.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/el_safy_button.dart';
import '../../../../core/widgets/el_safy_card.dart';
import '../../../../core/widgets/trainer_bottom_nav.dart';
import '../data/models/attendance_record.dart';
import 'managers/check_in_view_model.dart';
import 'managers/present_trainees_view_model.dart';
import 'widgets/qr_scanner_frame.dart';

/// Trainer Check-in screen matching `design/screens/14-trainer-checkin`.
class TrainerCheckInScreen extends ConsumerStatefulWidget {
  const TrainerCheckInScreen({
    super.key,
    this.useMockScanner = false,
  });

  final bool useMockScanner;

  @override
  ConsumerState<TrainerCheckInScreen> createState() =>
      _TrainerCheckInScreenState();
}

class _TrainerCheckInScreenState extends ConsumerState<TrainerCheckInScreen> {
  final _codeCtrl = TextEditingController();
  MobileScannerController? _scannerController;

  @override
  void initState() {
    super.initState();
    if (!widget.useMockScanner) {
      _scannerController = MobileScannerController();
    }
  }

  @override
  void dispose() {
    _codeCtrl.dispose();
    _scannerController?.dispose();
    super.dispose();
  }

  Future<void> _submitCode() async {
    final code = _codeCtrl.text.trim();
    if (code.length < 4) return;
    await ref.read(checkInViewModelProvider.notifier).submitCheckIn(
          qrOrCode: code,
          method: CheckInMethod.trainerCode,
        );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final activeCount =
        ref.watch(activeAttendanceProvider).valueOrNull?.length ?? 0;
    final actionState = ref.watch(checkInViewModelProvider);

    ref.listen(checkInViewModelProvider, (prev, next) {
      if (next is CheckInSuccess || next is CheckInError) {
        context.push(RouteNames.trainerCheckInResult, extra: next);
      }
    });

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: AppColors.accent,
                borderRadius: BorderRadius.circular(AppTheme.radiusDefault),
              ),
              child: const Icon(
                Icons.fitness_center_rounded,
                size: 18,
                color: AppColors.onAccent,
              ),
            ),
            const SizedBox(width: AppTheme.gutterSm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.roleTrainer, style: textTheme.labelSmall),
                  Text(
                    l10n.checkInTitle,
                    style: textTheme.headlineSmall,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () => context.push(RouteNames.settings),
            icon: const Icon(Icons.person_outline_rounded),
          ),
        ],
      ),
      bottomNavigationBar: const TrainerBottomNav(currentIndex: 0),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppTheme.pageMargin),
          children: [
            ElSafyCard(
              onTap: () => context.push(RouteNames.trainerCurrentlyInGym),
              child: Row(
                children: [
                  Container(
                    width: 10,
                    height: 10,
                    decoration: const BoxDecoration(
                      color: AppColors.success,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: AppTheme.gutterSm),
                  Expanded(
                    child: Text(
                      l10n.currentlyInGymCount(activeCount),
                      style: textTheme.titleMedium,
                    ),
                  ),
                  Icon(
                    Icons.chevron_right_rounded,
                    color: scheme.onSurfaceVariant,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppTheme.gutterLg),
            Center(
              child: QrScannerFrame(
                controller: _scannerController,
                useMockViewfinder: widget.useMockScanner,
                isScanningPaused: actionState is CheckInSubmitting,
                title: l10n.alignTraineeQr,
                subtitle: l10n.scansAutomatically,
                onDetect: (qr) {
                  ref.read(checkInViewModelProvider.notifier).submitCheckIn(
                        qrOrCode: qr,
                        method: CheckInMethod.trainerQr,
                      );
                },
              ),
            ),
            const SizedBox(height: AppTheme.gutterLg),
            ElSafyCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.enterTraineeCode, style: textTheme.titleMedium),
                  const SizedBox(height: AppTheme.gutterXs),
                  Text(l10n.enterTraineeCodeHint, style: textTheme.bodySmall),
                  const SizedBox(height: AppTheme.gutterMd),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _codeCtrl,
                          keyboardType: TextInputType.number,
                          maxLength: 6,
                          style: AppTypography.monoMedium(scheme.onSurface),
                          decoration: const InputDecoration(
                            hintText: '482910',
                            counterText: '',
                          ),
                          onSubmitted: (_) => _submitCode(),
                        ),
                      ),
                      const SizedBox(width: AppTheme.gutterSm),
                      ElSafyButton(
                        label: l10n.verifyCode,
                        fullWidth: false,
                        isLoading: actionState is CheckInSubmitting,
                        onPressed: _submitCode,
                      ),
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
}
