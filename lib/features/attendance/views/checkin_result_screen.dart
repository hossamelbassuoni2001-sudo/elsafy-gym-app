import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/errors/app_exception.dart';
import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/el_safy_button.dart';
import '../../../../core/widgets/el_safy_card.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../../../core/widgets/trainer_bottom_nav.dart';
import '../../auth/data/models/user_role.dart';
import 'managers/check_in_view_model.dart';

/// Check-in result screen matching `design/screens/15-checkin-result`.
class CheckInResultScreen extends ConsumerWidget {
  const CheckInResultScreen({super.key, required this.result});

  final CheckInActionState result;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;

    final isSuccess = result is CheckInSuccess;
    final record = isSuccess ? (result as CheckInSuccess).record : null;
    final error = result is CheckInError ? (result as CheckInError).error : null;

    final errorMessage = switch (error) {
      AttendanceFailure(reason: AttendanceErrorCode.subscriptionExpired) =>
        l10n.subscriptionExpiredError,
      AttendanceFailure(reason: AttendanceErrorCode.alreadyCheckedInToday) =>
        l10n.alreadyCheckedInToday,
      AttendanceFailure(reason: AttendanceErrorCode.traineeNotFound) =>
        l10n.traineeNotFoundError,
      AttendanceFailure(reason: AttendanceErrorCode.offline) =>
        l10n.offlineBody,
      _ => l10n.errorGeneric,
    };

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            ref.read(checkInViewModelProvider.notifier).reset();
            context.pop();
          },
          icon: const Icon(Icons.arrow_back_rounded),
        ),
        title: Text(
          isSuccess ? l10n.checkInSuccessTitle : l10n.checkInRejectedTitle,
        ),
      ),
      bottomNavigationBar: const TrainerBottomNav(currentIndex: 0),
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
                        color: (isSuccess ? AppColors.success : AppColors.danger)
                            .withValues(alpha: 0.15),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        isSuccess
                            ? Icons.check_circle_rounded
                            : Icons.cancel_rounded,
                        size: 36,
                        color: isSuccess ? AppColors.success : AppColors.danger,
                      ),
                    ),
                    const SizedBox(height: AppTheme.gutterMd),
                    Text(
                      isSuccess
                          ? record!.traineeName
                          : l10n.checkInRejectedTitle,
                      style: textTheme.headlineMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: AppTheme.gutterSm),
                    if (isSuccess)
                      StatusBadge(
                        label: record!.level == TraineeLevel.vip
                            ? l10n.levelVip
                            : l10n.levelRegular,
                        tone: record.level == TraineeLevel.vip
                            ? StatusBadgeTone.accent
                            : StatusBadgeTone.neutral,
                      )
                    else
                      Text(
                        errorMessage,
                        style: textTheme.bodyMedium,
                        textAlign: TextAlign.center,
                      ),
                  ],
                ),
              ),
              const SizedBox(height: AppTheme.gutterLg),
              ElSafyButton(
                label: l10n.backToCheckIn,
                onPressed: () {
                  ref.read(checkInViewModelProvider.notifier).reset();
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
