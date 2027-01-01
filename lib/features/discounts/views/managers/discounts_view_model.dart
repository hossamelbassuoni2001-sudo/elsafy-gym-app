import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/app_exception.dart';
import '../../../auth/data/models/user_role.dart';
import '../../../auth/views/managers/auth_view_model.dart';
import '../../data/models/discount.dart';
import '../../data/repositories/discount_repository.dart';

final discountsProvider = StreamProvider.autoDispose<List<Discount>>((ref) {
  final user = ref.watch(authStateProvider).valueOrNull;
  if (user == null) return Stream.value(const []);
  return ref.watch(discountRepositoryProvider).watchDiscounts();
});

final applicableDiscountsProvider =
    StreamProvider.autoDispose.family<List<Discount>, TraineeLevel>(
        (ref, level) {
  final user = ref.watch(authStateProvider).valueOrNull;
  if (user == null) return Stream.value(const []);
  return ref.watch(discountRepositoryProvider).watchApplicableDiscounts(level);
});

sealed class DiscountsActionState {
  const DiscountsActionState();
}

final class DiscountsIdle extends DiscountsActionState {
  const DiscountsIdle();
}

final class DiscountsSubmitting extends DiscountsActionState {
  const DiscountsSubmitting();
}

final class DiscountsSuccess extends DiscountsActionState {
  const DiscountsSuccess();
}

final class DiscountsError extends DiscountsActionState {
  const DiscountsError(this.error);
  final AppException error;
}

class DiscountsViewModel extends Notifier<DiscountsActionState> {
  @override
  DiscountsActionState build() => const DiscountsIdle();

  Future<bool> createDiscount({
    required String name,
    required DiscountType type,
    required double value,
    required DateTime startDate,
    required DateTime endDate,
    required DiscountTarget appliesTo,
  }) async {
    final admin = ref.read(authStateProvider).valueOrNull;
    if (admin == null) {
      state = const DiscountsError(PermissionFailure());
      return false;
    }

    state = const DiscountsSubmitting();
    try {
      await ref.read(discountRepositoryProvider).createDiscount(
            name: name,
            type: type,
            value: value,
            startDate: startDate,
            endDate: endDate,
            appliesTo: appliesTo,
            createdBy: admin.uid,
          );
      state = const DiscountsSuccess();
      return true;
    } on AppException catch (e) {
      state = DiscountsError(e);
      return false;
    } catch (e) {
      state = DiscountsError(UnknownFailure(e.toString()));
      return false;
    }
  }

  Future<void> toggleActive(String discountId, bool active) async {
    await ref
        .read(discountRepositoryProvider)
        .toggleActive(discountId, active);
  }
}

final discountsViewModelProvider =
    NotifierProvider<DiscountsViewModel, DiscountsActionState>(
  DiscountsViewModel.new,
);
