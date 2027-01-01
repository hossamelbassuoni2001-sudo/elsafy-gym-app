import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/router/route_names.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/widgets/el_safy_button.dart';
import '../../../../core/widgets/el_safy_card.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../../../core/widgets/trainer_bottom_nav.dart';
import '../../auth/data/models/app_user.dart';
import '../../auth/data/models/user_role.dart';
import '../data/models/subscription.dart';
import 'managers/trainee_details_view_model.dart';
import 'managers/upgrade_request_view_model.dart';

/// Trainer Trainee Details screen matching `design/screens/19-trainee-details`.
class TraineeDetailsScreen extends ConsumerWidget {
  const TraineeDetailsScreen({super.key, required this.traineeId});

  final String traineeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final locale = Localizations.localeOf(context).languageCode;

    final traineeAsync = ref.watch(traineeDetailProvider(traineeId));
    final subsAsync = ref.watch(traineeSubscriptionsProvider(traineeId));
    final actionState = ref.watch(traineeDetailsViewModelProvider);
    ref.watch(vipPricingConfigProvider);

    ref.listen(traineeDetailsViewModelProvider, (prev, next) {
      if (next is TraineeDetailsError) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(next.error.message)),
        );
      }
    });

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
        title: Text(l10n.traineeDetailsTitle, style: textTheme.headlineSmall),
      ),
      bottomNavigationBar: const TrainerBottomNav(currentIndex: 1),
      body: traineeAsync.when(
        loading: () => const LoadingView(),
        error: (err, _) => ErrorView(
          message: l10n.errorGeneric,
          onRetry: () => ref.invalidate(traineeDetailProvider(traineeId)),
          retryLabel: l10n.retry,
        ),
        data: (trainee) {
          if (trainee == null) {
            return ErrorView(message: l10n.noTraineesFound);
          }

          final isVip = trainee.level == TraineeLevel.vip;
          final currentSub = subsAsync.valueOrNull?.firstOrNull;
          final daysLeft = currentSub?.daysLeft() ??
              SubscriptionStatusRules.daysLeft(trainee.subscriptionEndDate);
          final dateFmt = DateFormat.yMMMd(locale);

          return ListView(
            padding: const EdgeInsets.all(AppTheme.pageMargin),
            children: [
              ElSafyCard(
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundColor: scheme.primary,
                      child: Text(
                        _initials(trainee.name),
                        style: textTheme.headlineSmall?.copyWith(
                          color: scheme.onPrimary,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppTheme.gutterLg),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(trainee.name, style: textTheme.titleLarge),
                          const SizedBox(height: AppTheme.gutterXs),
                          Text(
                            '${trainee.phone} · #${trainee.checkInCode ?? '---'}',
                            style: AppTypography.monoMedium(
                              scheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppTheme.gutterMd),
              ElSafyCard(
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(l10n.membershipLevel, style: textTheme.titleMedium),
                          const SizedBox(height: AppTheme.gutterXs),
                          Text(l10n.vipPracticesHint, style: textTheme.bodySmall),
                        ],
                      ),
                    ),
                    const SizedBox(width: AppTheme.gutterSm),
                    _LevelToggle(
                      isVip: isVip,
                      isSubmitting: actionState is TraineeDetailsSubmitting,
                      onSelect: (target) {
                        if ((target == TraineeLevel.vip) == isVip) return;
                        _confirmLevelChange(context, ref, trainee, target);
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppTheme.gutterMd),
              ElSafyCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            l10n.currentSubscription,
                            style: textTheme.titleMedium,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: AppTheme.gutterSm),
                        StatusBadge(
                          label: l10n.daysLeftLabel(daysLeft),
                          tone: daysLeft <= 7
                              ? StatusBadgeTone.warning
                              : StatusBadgeTone.success,
                        ),
                      ],
                    ),
                    const SizedBox(height: AppTheme.gutterMd),
                    if (currentSub != null)
                      Column(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: _DetailItem(
                                  label: l10n.startDate,
                                  value: dateFmt.format(currentSub.startDate),
                                ),
                              ),
                              const SizedBox(width: AppTheme.gutterMd),
                              Expanded(
                                child: _DetailItem(
                                  label: l10n.endDate,
                                  value: dateFmt.format(currentSub.endDate),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: AppTheme.gutterMd),
                          Row(
                            children: [
                              Expanded(
                                child: _DetailItem(
                                  label: l10n.planLabel,
                                  value:
                                      l10n.monthsCount(currentSub.durationMonths),
                                ),
                              ),
                              const SizedBox(width: AppTheme.gutterMd),
                              Expanded(
                                child: _DetailItem(
                                  label: l10n.amountPaid,
                                  value: CurrencyFormatter.formatEgp(
                                    currentSub.finalAmount,
                                    locale: locale,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      )
                    else
                      Text(
                        l10n.noSubscriptionsFound,
                        style: textTheme.bodyMedium,
                      ),
                  ],
                ),
              ),
              const SizedBox(height: AppTheme.gutterLg),
              ElSafyButton(
                label: l10n.renewSubscription,
                onPressed: () => context.push(
                  RouteNames.newSubscription,
                  extra: trainee,
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _confirmLevelChange(
    BuildContext context,
    WidgetRef ref,
    AppUser trainee,
    TraineeLevel target,
  ) async {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final vm = ref.read(traineeDetailsViewModelProvider.notifier);
    final diff = target == TraineeLevel.vip
        ? vm.computeUpgradePriceDifference(trainee)
        : 0.0;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.confirmLevelChangeTitle),
        content: Text(
          target == TraineeLevel.vip
              ? l10n.upgradePriceDiffBody(
                  CurrencyFormatter.formatEgp(diff, locale: locale),
                )
              : l10n.downgradeWarningBody,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l10n.cancel),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(l10n.confirm),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await vm.changeLevel(
        trainee: trainee,
        toLevel: target,
        customPriceDifference: diff,
      );
    }
  }

  String _initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return 'TR';
    if (parts.length == 1) {
      return parts.first.characters.take(2).toString().toUpperCase();
    }
    return '${parts.first.characters.first}${parts.last.characters.first}'
        .toUpperCase();
  }
}

class _LevelToggle extends StatelessWidget {
  const _LevelToggle({
    required this.isVip,
    required this.isSubmitting,
    required this.onSelect,
  });

  final bool isVip;
  final bool isSubmitting;
  final ValueChanged<TraineeLevel> onSelect;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(AppTheme.gutterXs),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(9999),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _PillBtn(
            label: l10n.levelRegular,
            selected: !isVip,
            onTap: isSubmitting ? null : () => onSelect(TraineeLevel.regular),
          ),
          _PillBtn(
            label: l10n.levelVip,
            selected: isVip,
            onTap: isSubmitting ? null : () => onSelect(TraineeLevel.vip),
          ),
        ],
      ),
    );
  }
}

class _PillBtn extends StatelessWidget {
  const _PillBtn({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppTheme.gutterMd,
          vertical: AppTheme.gutterXs,
        ),
        decoration: BoxDecoration(
          color: selected ? scheme.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(9999),
        ),
        child: Text(
          label,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: selected ? scheme.onPrimary : scheme.onSurfaceVariant,
              ),
        ),
      ),
    );
  }
}

class _DetailItem extends StatelessWidget {
  const _DetailItem({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: textTheme.bodySmall),
        Text(value, style: textTheme.titleMedium),
      ],
    );
  }
}
