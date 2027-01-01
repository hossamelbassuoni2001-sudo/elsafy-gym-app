import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../auth/data/models/user_role.dart';
import '../../../auth/views/managers/auth_view_model.dart';
import '../../data/models/subscription.dart';
import '../../data/repositories/subscription_repository.dart';

enum SubscriptionListFilter { all, active, expiring, expired, vip, regular }

class SubscriptionsFilterState {
  const SubscriptionsFilterState({
    this.query = '',
    this.filter = SubscriptionListFilter.all,
  });

  final String query;
  final SubscriptionListFilter filter;

  SubscriptionsFilterState copyWith({
    String? query,
    SubscriptionListFilter? filter,
  }) {
    return SubscriptionsFilterState(
      query: query ?? this.query,
      filter: filter ?? this.filter,
    );
  }
}

final allSubscriptionsProvider =
    StreamProvider.autoDispose<List<Subscription>>((ref) {
  final user = ref.watch(authStateProvider).valueOrNull;
  if (user == null) return Stream.value(const []);
  return ref.watch(subscriptionRepositoryProvider).watchSubscriptions();
});

final subscriptionDetailProvider =
    StreamProvider.autoDispose.family<Subscription?, String>((ref, subId) {
  final user = ref.watch(authStateProvider).valueOrNull;
  if (user == null) return Stream.value(null);
  return ref.watch(subscriptionRepositoryProvider).watchSubscription(subId);
});

class SubscriptionsListViewModel extends Notifier<SubscriptionsFilterState> {
  @override
  SubscriptionsFilterState build() => const SubscriptionsFilterState();

  void setQuery(String query) => state = state.copyWith(query: query);

  void setFilter(SubscriptionListFilter filter) =>
      state = state.copyWith(filter: filter);

  List<Subscription> filterSubscriptions(List<Subscription> items) {
    final q = state.query.trim().toLowerCase();
    final now = DateTime.now();
    return items.where((sub) {
      final matchesFilter = switch (state.filter) {
        SubscriptionListFilter.all => true,
        SubscriptionListFilter.active => !sub.isExpired(now),
        SubscriptionListFilter.expiring => sub.isExpiringSoon(now),
        SubscriptionListFilter.expired => sub.isExpired(now),
        SubscriptionListFilter.vip => sub.level == TraineeLevel.vip,
        SubscriptionListFilter.regular => sub.level == TraineeLevel.regular,
      };
      if (!matchesFilter) return false;
      if (q.isEmpty) return true;
      return sub.traineeName.toLowerCase().contains(q) ||
          sub.id.toLowerCase().contains(q);
    }).toList();
  }
}

final subscriptionsListViewModelProvider =
    NotifierProvider<SubscriptionsListViewModel, SubscriptionsFilterState>(
  SubscriptionsListViewModel.new,
);
