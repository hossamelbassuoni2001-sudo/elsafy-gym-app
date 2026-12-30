import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/app_exception.dart';
import '../../../auth/data/models/app_user.dart';
import '../../../auth/data/models/user_role.dart';
import '../../../auth/views/managers/auth_view_model.dart';
import '../../data/models/subscription.dart';
import '../../data/models/subscription_creation_result.dart';
import '../../data/repositories/subscription_repository.dart';

sealed class NewSubscriptionActionState {
  const NewSubscriptionActionState();
}

final class NewSubscriptionIdle extends NewSubscriptionActionState {
  const NewSubscriptionIdle();
}

final class NewSubscriptionSubmitting extends NewSubscriptionActionState {
  const NewSubscriptionSubmitting();
}

final class NewSubscriptionSuccess extends NewSubscriptionActionState {
  const NewSubscriptionSuccess(this.result);
  final SubscriptionCreationResult result;
}

final class NewSubscriptionError extends NewSubscriptionActionState {
  const NewSubscriptionError(this.error);
  final AppException error;
}

class NewSubscriptionViewModel extends Notifier<NewSubscriptionActionState> {
  @override
  NewSubscriptionActionState build() => const NewSubscriptionIdle();

  double computeBasePrice(TraineeLevel level, int durationMonths) {
    return GymPricing.monthlyPrice(level) * durationMonths;
  }

  Future<void> createNewTraineeSubscription({
    required String name,
    required String email,
    required String phone,
    required TraineeLevel level,
    required int durationMonths,
    double discountAmount = 0,
    double? customFinalAmount,
    String? discountId,
    String? discountTitle,
  }) async {
    final actor = ref.read(authStateProvider).valueOrNull;
    if (actor == null) {
      state = const NewSubscriptionError(PermissionFailure());
      return;
    }

    final basePrice = computeBasePrice(level, durationMonths);
    final finalAmount =
        customFinalAmount ?? (basePrice - discountAmount).clamp(0, basePrice);

    state = const NewSubscriptionSubmitting();
    try {
      final result = await ref
          .read(subscriptionRepositoryProvider)
          .createTraineeWithSubscription(
            name: name,
            email: email,
            phone: phone,
            level: level,
            durationMonths: durationMonths,
            basePrice: basePrice,
            discountAmount: discountAmount,
            finalAmount: finalAmount,
            discountId: discountId,
            discountTitle: discountTitle,
            recordedBy: actor.uid,
            recordedByName: actor.name,
          );
      state = NewSubscriptionSuccess(result);
    } on AppException catch (e) {
      state = NewSubscriptionError(e);
    } catch (e) {
      state = NewSubscriptionError(UnknownFailure(e.toString()));
    }
  }

  Future<void> renewTraineeSubscription({
    required AppUser trainee,
    required TraineeLevel level,
    required int durationMonths,
    double discountAmount = 0,
    double? customFinalAmount,
    String? discountId,
    String? discountTitle,
  }) async {
    final actor = ref.read(authStateProvider).valueOrNull;
    if (actor == null) {
      state = const NewSubscriptionError(PermissionFailure());
      return;
    }

    final basePrice = computeBasePrice(level, durationMonths);
    final finalAmount =
        customFinalAmount ?? (basePrice - discountAmount).clamp(0, basePrice);

    state = const NewSubscriptionSubmitting();
    try {
      final result =
          await ref.read(subscriptionRepositoryProvider).renewSubscription(
                trainee: trainee,
                level: level,
                durationMonths: durationMonths,
                basePrice: basePrice,
                discountAmount: discountAmount,
                finalAmount: finalAmount,
                discountId: discountId,
                discountTitle: discountTitle,
                recordedBy: actor.uid,
                recordedByName: actor.name,
              );
      state = NewSubscriptionSuccess(result);
    } on AppException catch (e) {
      state = NewSubscriptionError(e);
    } catch (e) {
      state = NewSubscriptionError(UnknownFailure(e.toString()));
    }
  }

  void resetState() => state = const NewSubscriptionIdle();
}

final newSubscriptionViewModelProvider =
    NotifierProvider<NewSubscriptionViewModel, NewSubscriptionActionState>(
  NewSubscriptionViewModel.new,
);
