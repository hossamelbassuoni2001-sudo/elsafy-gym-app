import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/app_exception.dart';
import '../../../auth/data/models/app_user.dart';
import '../../../auth/data/models/user_role.dart';
import '../../../auth/views/managers/auth_view_model.dart';
import '../../data/models/level_change_log.dart';
import '../../data/models/subscription.dart';
import '../../data/models/vip_upgrade_pricing.dart';
import '../../data/repositories/subscription_repository.dart';
import 'upgrade_request_view_model.dart';

final traineeDetailProvider =
    StreamProvider.autoDispose.family<AppUser?, String>((ref, traineeId) {
  final user = ref.watch(authStateProvider).valueOrNull;
  if (user == null) return Stream.value(null);
  return ref.watch(subscriptionRepositoryProvider).watchTrainee(traineeId);
});

final traineeSubscriptionsProvider =
    StreamProvider.autoDispose.family<List<Subscription>, String>(
        (ref, traineeId) {
  final user = ref.watch(authStateProvider).valueOrNull;
  if (user == null) return Stream.value(const []);
  return ref
      .watch(subscriptionRepositoryProvider)
      .watchTraineeSubscriptions(traineeId);
});

final traineeLevelChangesProvider =
    StreamProvider.autoDispose.family<List<LevelChangeLog>, String>(
        (ref, traineeId) {
  final user = ref.watch(authStateProvider).valueOrNull;
  if (user == null) return Stream.value(const []);
  return ref
      .watch(subscriptionRepositoryProvider)
      .watchLevelChanges(traineeId);
});

sealed class TraineeDetailsActionState {
  const TraineeDetailsActionState();
}

final class TraineeDetailsIdle extends TraineeDetailsActionState {
  const TraineeDetailsIdle();
}

final class TraineeDetailsSubmitting extends TraineeDetailsActionState {
  const TraineeDetailsSubmitting();
}

final class TraineeDetailsSuccess extends TraineeDetailsActionState {
  const TraineeDetailsSuccess();
}

final class TraineeDetailsError extends TraineeDetailsActionState {
  const TraineeDetailsError(this.error);
  final AppException error;
}

class TraineeDetailsViewModel extends Notifier<TraineeDetailsActionState> {
  @override
  TraineeDetailsActionState build() => const TraineeDetailsIdle();

  double computeUpgradePriceDifference(
    AppUser trainee, {
    DateTime? now,
    VipPricingConfig? config,
  }) {
    final activeConfig = config ??
        ref.read(vipPricingConfigProvider).valueOrNull ??
        const VipPricingConfig();
    return VipUpgradePricing.computeDiscountedRemainingDaysPrice(
      subscriptionEndDate: trainee.subscriptionEndDate,
      config: activeConfig,
      now: now,
    );
  }

  Future<void> changeLevel({
    required AppUser trainee,
    required TraineeLevel toLevel,
    double? customPriceDifference,
  }) async {
    final actor = ref.read(authStateProvider).valueOrNull;
    if (actor == null) {
      state = const TraineeDetailsError(PermissionFailure());
      return;
    }

    var diff = 0.0;
    if (toLevel == TraineeLevel.vip) {
      if (customPriceDifference != null) {
        diff = customPriceDifference;
      } else {
        final config = await ref.read(vipPricingConfigProvider.future);
        diff = computeUpgradePriceDifference(trainee, config: config);
      }
    }

    state = const TraineeDetailsSubmitting();
    try {
      await ref.read(subscriptionRepositoryProvider).changeTraineeLevel(
            trainee: trainee,
            toLevel: toLevel,
            priceDifference: diff,
            changedBy: actor.uid,
            changedByName: actor.name,
          );
      state = const TraineeDetailsSuccess();
    } on AppException catch (e) {
      state = TraineeDetailsError(e);
    } catch (e) {
      state = TraineeDetailsError(UnknownFailure(e.toString()));
    }
  }

  void resetState() => state = const TraineeDetailsIdle();
}

final traineeDetailsViewModelProvider =
    NotifierProvider<TraineeDetailsViewModel, TraineeDetailsActionState>(
  TraineeDetailsViewModel.new,
);
