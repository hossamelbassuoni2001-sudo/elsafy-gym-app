import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/app_exception.dart';
import '../../../auth/data/models/app_user.dart';
import '../../../auth/views/managers/auth_view_model.dart';
import '../../data/repositories/trainer_management_repository.dart';

final trainersListProvider = StreamProvider.autoDispose<List<AppUser>>((ref) {
  final user = ref.watch(authStateProvider).valueOrNull;
  if (user == null) return Stream.value(const []);
  return ref.watch(trainerManagementRepositoryProvider).watchTrainers();
});

sealed class TrainersActionState {
  const TrainersActionState();
}

final class TrainersActionIdle extends TrainersActionState {
  const TrainersActionIdle();
}

final class TrainersActionSubmitting extends TrainersActionState {
  const TrainersActionSubmitting();
}

final class TrainersActionSuccess extends TrainersActionState {
  const TrainersActionSuccess({this.temporaryPassword});
  final String? temporaryPassword;
}

final class TrainersActionError extends TrainersActionState {
  const TrainersActionError(this.error);
  final AppException error;
}

class TrainersManagementViewModel extends Notifier<TrainersActionState> {
  @override
  TrainersActionState build() => const TrainersActionIdle();

  Future<void> createTrainer({
    required String name,
    required String email,
    required String phone,
  }) async {
    final currentUser = ref.read(authStateProvider).valueOrNull;
    if (currentUser == null) {
      state = const TrainersActionError(PermissionFailure());
      return;
    }

    state = const TrainersActionSubmitting();
    try {
      final tempPass =
          await ref.read(trainerManagementRepositoryProvider).createTrainer(
                name: name,
                email: email,
                phone: phone,
                createdByUid: currentUser.uid,
              );
      state = TrainersActionSuccess(temporaryPassword: tempPass);
    } on AppException catch (e) {
      state = TrainersActionError(e);
    } catch (e) {
      state = TrainersActionError(UnknownFailure(e.toString()));
    }
  }

  Future<void> toggleTrainerActive(AppUser trainer) async {
    state = const TrainersActionSubmitting();
    try {
      await ref.read(trainerManagementRepositoryProvider).setTrainerActive(
            uid: trainer.uid,
            active: !trainer.active,
          );
      state = const TrainersActionSuccess();
    } on AppException catch (e) {
      state = TrainersActionError(e);
    } catch (e) {
      state = TrainersActionError(UnknownFailure(e.toString()));
    }
  }

  void resetState() => state = const TrainersActionIdle();
}

final trainersManagementViewModelProvider =
    NotifierProvider<TrainersManagementViewModel, TrainersActionState>(
  TrainersManagementViewModel.new,
);
