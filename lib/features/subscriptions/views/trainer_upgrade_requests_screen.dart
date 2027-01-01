import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/widgets/el_safy_card.dart';
import '../../../../core/widgets/empty_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../../../core/widgets/trainer_bottom_nav.dart';
import '../data/models/upgrade_request.dart';
import 'managers/upgrade_request_view_model.dart';

/// Trainer Upgrade Requests screen matching `design/screens/33-trainer-upgrade-requests`.
class TrainerUpgradeRequestsScreen extends ConsumerWidget {
  const TrainerUpgradeRequestsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final locale = Localizations.localeOf(context).languageCode;
    final requestsAsync = ref.watch(pendingUpgradeRequestsProvider);
    final actionState = ref.watch(upgradeRequestViewModelProvider);

    ref.listen(upgradeRequestViewModelProvider, (prev, next) {
      if (next is UpgradeActionCompleted && next.confirmedAmount != null) {
        final formatted = CurrencyFormatter.formatEgp(
          next.confirmedAmount!,
          locale: locale,
        );
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.upgradeConfirmedMsg(formatted))),
        );
        ref.read(upgradeRequestViewModelProvider.notifier).reset();
      } else if (next is UpgradeActionError) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(next.error.message)),
        );
      }
    });

    final scheme = Theme.of(context).colorScheme;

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
        title: Text(l10n.upgradeRequestsTitle, style: textTheme.headlineSmall),
      ),
      bottomNavigationBar: const TrainerBottomNav(currentIndex: 1),
      body: SafeArea(
        child: requestsAsync.when(
          loading: () => const LoadingView(),
          error: (err, _) => ErrorView(
            message: l10n.errorGeneric,
            onRetry: () => ref.invalidate(pendingUpgradeRequestsProvider),
            retryLabel: l10n.retry,
          ),
          data: (requests) {
            if (requests.isEmpty) {
              return EmptyView(
                title: l10n.noPendingRequests,
                icon: Symbols.verified_user,
              );
            }
            return ListView.separated(
              padding: const EdgeInsets.all(AppTheme.pageMargin),
              itemCount: requests.length,
              separatorBuilder: (_, _) =>
                  const SizedBox(height: AppTheme.gutterMd),
              itemBuilder: (context, index) {
                final req = requests[index];
                final typeLabel = req.type == UpgradeType.remainingDays
                    ? l10n.upgradeRemainingDaysOption
                    : l10n.renewAsVipOption;
                final isBusy = actionState is UpgradeActionSubmitting;

                return ElSafyCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              req.traineeName,
                              style: textTheme.titleLarge,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: AppTheme.gutterSm),
                          StatusBadge(
                            label: req.requestCode,
                            tone: StatusBadgeTone.accent,
                          ),
                        ],
                      ),
                      const SizedBox(height: AppTheme.gutterXs),
                      Text(
                        '$typeLabel · ${CurrencyFormatter.formatEgp(req.estimatedAmount, locale: locale)}',
                        style: textTheme.bodyMedium,
                      ),
                      const SizedBox(height: AppTheme.gutterMd),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          OutlinedButton(
                            onPressed: isBusy
                                ? null
                                : () => ref
                                    .read(
                                      upgradeRequestViewModelProvider.notifier,
                                    )
                                    .rejectByTrainer(req.id),
                            style: OutlinedButton.styleFrom(
                              foregroundColor:
                                  AppSemanticColors.of(context).danger,
                            ),
                            child: Text(l10n.rejectUpgrade),
                          ),
                          const SizedBox(width: AppTheme.gutterSm),
                          ElevatedButton(
                            onPressed: isBusy
                                ? null
                                : () => ref
                                    .read(
                                      upgradeRequestViewModelProvider.notifier,
                                    )
                                    .confirmByTrainer(req),
                            child: Text(l10n.confirmUpgrade),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
