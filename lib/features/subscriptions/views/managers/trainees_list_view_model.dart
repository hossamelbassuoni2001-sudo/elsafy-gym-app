import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../auth/data/models/app_user.dart';
import '../../../auth/data/models/user_role.dart';
import '../../../auth/views/managers/auth_view_model.dart';
import '../../data/repositories/subscription_repository.dart';

enum TraineeTierFilter { all, vip, regular }

class TraineesFilterState {
  const TraineesFilterState({
    this.query = '',
    this.tier = TraineeTierFilter.all,
  });

  final String query;
  final TraineeTierFilter tier;

  TraineesFilterState copyWith({
    String? query,
    TraineeTierFilter? tier,
  }) {
    return TraineesFilterState(
      query: query ?? this.query,
      tier: tier ?? this.tier,
    );
  }
}

final allTraineesProvider = StreamProvider.autoDispose<List<AppUser>>((ref) {
  final user = ref.watch(authStateProvider).valueOrNull;
  if (user == null) return Stream.value(const []);
  return ref.watch(subscriptionRepositoryProvider).watchTrainees();
});

class TraineesListViewModel extends Notifier<TraineesFilterState> {
  @override
  TraineesFilterState build() => const TraineesFilterState();

  void setQuery(String query) {
    state = state.copyWith(query: query);
  }

  void setTier(TraineeTierFilter tier) {
    state = state.copyWith(tier: tier);
  }

  List<AppUser> filterTrainees(List<AppUser> trainees) {
    final q = state.query.trim().toLowerCase();
    return trainees.where((t) {
      final matchesTier = switch (state.tier) {
        TraineeTierFilter.all => true,
        TraineeTierFilter.vip => t.level == TraineeLevel.vip,
        TraineeTierFilter.regular => t.level != TraineeLevel.vip,
      };
      if (!matchesTier) return false;
      if (q.isEmpty) return true;
      return t.name.toLowerCase().contains(q) ||
          t.phone.toLowerCase().contains(q) ||
          (t.checkInCode?.contains(q) ?? false);
    }).toList();
  }
}

final traineesListViewModelProvider =
    NotifierProvider<TraineesListViewModel, TraineesFilterState>(
  TraineesListViewModel.new,
);
