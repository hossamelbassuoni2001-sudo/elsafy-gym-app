import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/errors/app_exception.dart';
import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/el_safy_button.dart';
import '../../../../core/widgets/el_safy_card.dart';
import '../../../../core/widgets/trainer_bottom_nav.dart';
import '../data/models/attendance_record.dart';
import 'managers/present_trainees_view_model.dart';

/// Trainer End Session confirmation, success (`40a`), and already-out (`40b`) screen.
class TrainerEndSessionScreen extends ConsumerWidget {
  const TrainerEndSessionScreen({super.key, required this.record});

  final AttendanceRecord record;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final actionState = ref.watch(presentTraineesViewModelProvider);

    final isSuccess = actionState is EndSessionSuccess;
    final isAlreadyOut = actionState is EndSessionError &&
        actionState.error is AttendanceFailure &&
        (actionState.error as AttendanceFailure).reason ==
            AttendanceErrorCode.alreadyCheckedOut;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            ref.read(presentTraineesViewModelProvider.notifier).reset();
            context.pop();
          },
          icon: const Icon(Icons.arrow_back_rounded),
        ),
        title: Text(l10n.endSessionTitle),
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
                    Icon(
                      isSuccess
                          ? Icons.check_circle_rounded
                          : (isAlreadyOut
                              ? Icons.info_outline_rounded
                              : Icons.logout_rounded),
                      size: 48,
                      color: isSuccess
                          ? AppColors.success
                          : (isAlreadyOut
                              ? AppColors.warning
                              : AppColors.accent),
                    ),
                    const SizedBox(height: AppTheme.gutterMd),
                    Text(record.traineeName, style: textTheme.headlineMedium),
                    const SizedBox(height: AppTheme.gutterSm),
                    Text(
                      isSuccess
                          ? l10n.sessionEndedTitle
                          : (isAlreadyOut
                              ? l10n.alreadyCheckedOutBody
                              : l10n.confirmEndSessionBody),
                      style: textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppTheme.gutterLg),
              if (isSuccess || isAlreadyOut)
                ElSafyButton(
                  label: l10n.backToCurrentlyInGym,
                  onPressed: () {
                    ref.read(presentTraineesViewModelProvider.notifier).reset();
                    context.pop();
                  },
                )
              else ...[
                ElSafyButton(
                  label: l10n.endSession,
                  isLoading: actionState is EndSessionSubmitting,
                  onPressed: () => ref
                      .read(presentTraineesViewModelProvider.notifier)
                      .endSession(record.id),
                ),
                const SizedBox(height: AppTheme.gutterSm),
                ElSafyButton(
                  label: l10n.cancel,
                  isDestructive: true,
                  onPressed: () {
                    ref.read(presentTraineesViewModelProvider.notifier).reset();
                    context.pop();
                  },
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
