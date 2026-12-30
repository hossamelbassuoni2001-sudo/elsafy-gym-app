import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/router/route_names.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/admin_bottom_nav.dart';
import '../../../../core/widgets/empty_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_view.dart';
import 'managers/subscriptions_list_view_model.dart';
import 'widgets/subscription_list_tile.dart';

/// Admin Subscriptions List screen matching `design/screens/06-subscriptions-list`.
class SubscriptionsListScreen extends ConsumerWidget {
  const SubscriptionsListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final subsAsync = ref.watch(allSubscriptionsProvider);
    final filterState = ref.watch(subscriptionsListViewModelProvider);
    final filterVm = ref.read(subscriptionsListViewModelProvider.notifier);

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
                  Text(l10n.roleAdmin, style: textTheme.labelSmall),
                  Text(
                    l10n.subscriptionsTitle,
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
      bottomNavigationBar: const AdminBottomNav(currentIndex: 1),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppTheme.pageMargin),
          child: Column(
            children: [
              TextField(
                onChanged: filterVm.setQuery,
                decoration: InputDecoration(
                  hintText: l10n.searchSubscriptionsHint,
                  prefixIcon: Icon(
                    Icons.search_rounded,
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ),
              const SizedBox(height: AppTheme.gutterMd),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    for (final entry in [
                      (SubscriptionListFilter.all, l10n.filterAll),
                      (SubscriptionListFilter.active, l10n.filterActive),
                      (SubscriptionListFilter.expiring, l10n.filterExpiring),
                      (SubscriptionListFilter.expired, l10n.filterExpired),
                      (SubscriptionListFilter.vip, l10n.levelVip),
                      (SubscriptionListFilter.regular, l10n.levelRegular),
                    ]) ...[
                      ChoiceChip(
                        label: Text(entry.$2),
                        selected: filterState.filter == entry.$1,
                        onSelected: (_) => filterVm.setFilter(entry.$1),
                        selectedColor: AppColors.accent,
                        backgroundColor: scheme.surfaceContainer,
                        labelStyle: textTheme.labelMedium?.copyWith(
                          color: filterState.filter == entry.$1
                              ? AppColors.onAccent
                              : scheme.onSurfaceVariant,
                        ),
                        side: BorderSide(
                          color: filterState.filter == entry.$1
                              ? AppColors.accent
                              : scheme.outlineVariant,
                        ),
                        shape: const StadiumBorder(),
                        showCheckmark: false,
                      ),
                      const SizedBox(width: AppTheme.gutterSm),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: AppTheme.gutterLg),
              Expanded(
                child: subsAsync.when(
                  loading: () => const LoadingView(),
                  error: (err, _) => ErrorView(
                    message: l10n.errorGeneric,
                    onRetry: () => ref.invalidate(allSubscriptionsProvider),
                    retryLabel: l10n.retry,
                  ),
                  data: (subs) {
                    final filtered = filterVm.filterSubscriptions(subs);
                    if (filtered.isEmpty) {
                      return EmptyView(
                        title: l10n.noSubscriptionsFound,
                        icon: Icons.receipt_long_outlined,
                      );
                    }
                    return ListView.separated(
                      itemCount: filtered.length,
                      separatorBuilder: (_, _) =>
                          const SizedBox(height: AppTheme.gutterMd),
                      itemBuilder: (context, index) {
                        final sub = filtered[index];
                        return SubscriptionListTile(
                          subscription: sub,
                          onTap: () => context.push(
                            '${RouteNames.adminSubscriptions}/${sub.id}',
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
