import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/app_exception.dart';
import '../../../auth/views/managers/auth_view_model.dart';
import '../../data/models/upgrade_request.dart';
import '../../data/models/vip_upgrade_pricing.dart';
import '../../data/repositories/upgrade_request_repository.dart';

final vipPricingConfigProvider =
    FutureProvider.autoDispose<VipPricingConfig>((ref) async {
  final user = ref.watch(authStateProvider).valueOrNull;
  if (user == null) return const VipPricingConfig();
  return ref.watch(upgradeRequestRepositoryProvider).fetchPricingConfig();
});

/// Clock provider for testable date/time calculations in upgrade providers.
final upgradeClockProvider = Provider<DateTime Function()>((ref) => DateTime.now);

class UpgradeSummaryPreview {
  const UpgradeSummaryPreview({
    required this.daysLeft,
    required this.estimatedPrice,
  });

  final int daysLeft;
  final double estimatedPrice;
}

final upgradeSummaryPreviewProvider = Provider.autoDispose
    .family<UpgradeSummaryPreview, ({UpgradeType type, int durationMonths})>(
        (ref, args) {
  final user = ref.watch(authStateProvider).valueOrNull;
  final config =
      ref.watch(vipPricingConfigProvider).valueOrNull ?? const VipPricingConfig();
  final now = ref.watch(upgradeClockProvider)();
  final end = user?.subscriptionEndDate;

  final daysLeft = VipUpgradePricing.computeRemainingDays(
    subscriptionEndDate: end,
    now: now,
  );
  final estimated = args.type == UpgradeType.remainingDays
      ? VipUpgradePricing.computeDiscountedRemainingDaysPrice(
          subscriptionEndDate: end,
          config: config,
          now: now,
        )
      : VipUpgradePricing.computeDiscountedRenewAsVipPrice(
          durationMonths: args.durationMonths,
          config: config,
          now: now,
        );

  return UpgradeSummaryPreview(
    daysLeft: daysLeft,
    estimatedPrice: estimated,
  );
});

final pendingUpgradeRequestsProvider =
    StreamProvider.autoDispose<List<UpgradeRequest>>((ref) {
  final user = ref.watch(authStateProvider).valueOrNull;
  if (user == null) return Stream.value(const []);
  return ref.watch(upgradeRequestRepositoryProvider).watchPendingRequests();
});

sealed class UpgradeActionState {
  const UpgradeActionState();
}

final class UpgradeActionIdle extends UpgradeActionState {
  const UpgradeActionIdle();
}

final class UpgradeActionSubmitting extends UpgradeActionState {
  const UpgradeActionSubmitting();
}

final class UpgradeRequestCreated extends UpgradeActionState {
  const UpgradeRequestCreated(this.request);
  final UpgradeRequest request;
}

final class UpgradeActionCompleted extends UpgradeActionState {
  const UpgradeActionCompleted({this.confirmedAmount});
  final double? confirmedAmount;
}

final class UpgradeActionError extends UpgradeActionState {
  const UpgradeActionError(this.error);
  final AppException error;
}

class UpgradeRequestViewModel extends Notifier<UpgradeActionState> {
  @override
  UpgradeActionState build() => const UpgradeActionIdle();

  Future<void> submitRequest({
    required UpgradeType type,
    int durationMonths = 1,
  }) async {
    final trainee = ref.read(authStateProvider).valueOrNull;
    if (trainee == null) {
      state = const UpgradeActionError(PermissionFailure());
      return;
    }

    state = const UpgradeActionSubmitting();
    try {
      final created =
          await ref.read(upgradeRequestRepositoryProvider).createRequest(
                trainee: trainee,
                type: type,
                durationMonths: durationMonths,
              );
      state = UpgradeRequestCreated(created);
    } on AppException catch (e) {
      state = UpgradeActionError(e);
    } catch (e) {
      state = UpgradeActionError(UnknownFailure(e.toString()));
    }
  }

  Future<void> cancelPendingRequest(String requestId) async {
    state = const UpgradeActionSubmitting();
    try {
      await ref
          .read(upgradeRequestRepositoryProvider)
          .cancelRequest(requestId);
      state = const UpgradeActionCompleted();
    } on AppException catch (e) {
      state = UpgradeActionError(e);
    } catch (e) {
      state = UpgradeActionError(UnknownFailure(e.toString()));
    }
  }

  Future<void> confirmByTrainer(UpgradeRequest request) async {
    final trainer = ref.read(authStateProvider).valueOrNull;
    if (trainer == null) {
      state = const UpgradeActionError(PermissionFailure());
      return;
    }

    state = const UpgradeActionSubmitting();
    try {
      final amount =
          await ref.read(upgradeRequestRepositoryProvider).confirmRequest(
                request: request,
                trainerUid: trainer.uid,
                trainerName: trainer.name,
              );
      state = UpgradeActionCompleted(confirmedAmount: amount);
    } on AppException catch (e) {
      state = UpgradeActionError(e);
    } catch (e) {
      state = UpgradeActionError(UnknownFailure(e.toString()));
    }
  }

  Future<void> rejectByTrainer(String requestId) async {
    final trainer = ref.read(authStateProvider).valueOrNull;
    if (trainer == null) {
      state = const UpgradeActionError(PermissionFailure());
      return;
    }

    state = const UpgradeActionSubmitting();
    try {
      await ref.read(upgradeRequestRepositoryProvider).rejectRequest(
            requestId: requestId,
            trainerUid: trainer.uid,
          );
      state = const UpgradeActionCompleted();
    } on AppException catch (e) {
      state = UpgradeActionError(e);
    } catch (e) {
      state = UpgradeActionError(UnknownFailure(e.toString()));
    }
  }

  void reset() => state = const UpgradeActionIdle();
}

final upgradeRequestViewModelProvider =
    NotifierProvider<UpgradeRequestViewModel, UpgradeActionState>(
  UpgradeRequestViewModel.new,
);
