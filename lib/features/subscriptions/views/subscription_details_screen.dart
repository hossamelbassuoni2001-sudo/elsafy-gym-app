import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/widgets/admin_bottom_nav.dart';
import '../../../../core/widgets/el_safy_card.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../auth/data/models/user_role.dart';
import 'managers/subscriptions_list_view_model.dart';

/// Admin Subscription Details screen matching `design/screens/07-subscription-details`.
class SubscriptionDetailsScreen extends ConsumerWidget {
  const SubscriptionDetailsScreen({super.key, required this.subscriptionId});

  final String subscriptionId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final locale = Localizations.localeOf(context).languageCode;
    final subAsync = ref.watch(subscriptionDetailProvider(subscriptionId));

    final scheme = Theme.of(context).colorScheme;
    final semantic = AppSemanticColors.of(context);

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
        title: Text(l10n.subscriptionDetailsTitle, style: textTheme.headlineSmall),
      ),
      bottomNavigationBar: const AdminBottomNav(currentIndex: 1),
      body: subAsync.when(
        loading: () => const LoadingView(),
        error: (err, _) => ErrorView(
          message: l10n.errorGeneric,
          onRetry: () =>
              ref.invalidate(subscriptionDetailProvider(subscriptionId)),
          retryLabel: l10n.retry,
        ),
        data: (sub) {
          if (sub == null) {
            return ErrorView(message: l10n.noSubscriptionsFound);
          }

          final isVip = sub.level == TraineeLevel.vip;
          final daysLeft = sub.daysLeft();
          final expired = sub.isExpired();
          final expiring = sub.isExpiringSoon();
          final dateFmt = DateFormat.yMMMd(locale);

          return ListView(
            padding: const EdgeInsets.all(AppTheme.pageMargin),
            children: [
              ElSafyCard(
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Flexible(
                                child: Text(
                                  sub.traineeName,
                                  style: textTheme.titleLarge,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              const SizedBox(width: AppTheme.gutterSm),
                              StatusBadge(
                                label:
                                    isVip ? l10n.levelVip : l10n.levelRegular,
                                tone: isVip
                                    ? StatusBadgeTone.accent
                                    : StatusBadgeTone.neutral,
                              ),
                            ],
                          ),
                          const SizedBox(height: AppTheme.gutterXs),
                          Text(
                            '${l10n.recordedBy}: ${sub.recordedByName}',
                            style: textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          CurrencyFormatter.formatNumber(
                            daysLeft,
                            locale: locale,
                          ),
                          style: textTheme.headlineLarge?.copyWith(
                            color: expired
                                ? semantic.danger
                                : (daysLeft <= 7
                                    ? semantic.warning
                                    : semantic.success),
                          ),
                        ),
                        Text(
                          l10n.daysLeftLabel(daysLeft),
                          style: textTheme.labelSmall,
                        ),
                      ],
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
                        Text(l10n.planAndPayment, style: textTheme.titleMedium),
                        StatusBadge(
                          label: expired
                              ? l10n.statusExpired
                              : (expiring
                                  ? l10n.statusExpiringSoon
                                  : l10n.statusActive),
                          tone: expired
                              ? StatusBadgeTone.danger
                              : (expiring
                                  ? StatusBadgeTone.warning
                                  : StatusBadgeTone.success),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppTheme.gutterMd),
                    Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: _InfoCell(
                                label: l10n.planLabel,
                                value: l10n.monthsCount(sub.durationMonths),
                              ),
                            ),
                            const SizedBox(width: AppTheme.gutterMd),
                            Expanded(
                              child: _InfoCell(
                                label: l10n.amountPaid,
                                value: CurrencyFormatter.formatEgp(
                                  sub.finalAmount,
                                  locale: locale,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppTheme.gutterMd),
                        Row(
                          children: [
                            Expanded(
                              child: _InfoCell(
                                label: l10n.startDate,
                                value: dateFmt.format(sub.startDate),
                              ),
                            ),
                            const SizedBox(width: AppTheme.gutterMd),
                            Expanded(
                              child: _InfoCell(
                                label: l10n.endDate,
                                value: dateFmt.format(sub.endDate),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _InfoCell extends StatelessWidget {
  const _InfoCell({required this.label, required this.value});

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
