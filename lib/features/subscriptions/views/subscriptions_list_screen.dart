import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/router/route_names.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/admin_bottom_nav.dart';
import '../../../../core/widgets/el_safy_logo.dart';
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
        shape: Border(bottom: BorderSide(color: scheme.outlineVariant)),
        title: Row(
          children: [
            const ElSafyLogo(size: 36, borderRadius: 9999),
            const SizedBox(width: AppTheme.gutterSm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.adminSubtitle, style: textTheme.labelSmall),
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
          IconButton.filledTonal(
            onPressed: () => context.push(RouteNames.notifications),
            icon: const Icon(Symbols.notifications, size: 20),
          ),
          const SizedBox(width: 4),
          IconButton.filledTonal(
            onPressed: () => context.push(RouteNames.settings),
            icon: const Icon(Symbols.person, size: 20),
          ),
          const SizedBox(width: 8),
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
                    Symbols.search,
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
                        selectedColor: scheme.primary,
                        backgroundColor: scheme.surfaceContainer,
                        labelStyle: textTheme.labelMedium?.copyWith(
                          color: filterState.filter == entry.$1
                              ? scheme.onPrimary
                              : scheme.onSurfaceVariant,
                        ),
                        side: BorderSide(
                          color: filterState.filter == entry.$1
                              ? scheme.primary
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
                        icon: Symbols.receipt_long,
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
