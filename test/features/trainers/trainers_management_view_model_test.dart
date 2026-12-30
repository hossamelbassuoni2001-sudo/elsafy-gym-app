import 'package:elsafy_gym_app/features/auth/data/models/app_user.dart';
import 'package:elsafy_gym_app/features/auth/data/models/user_role.dart';
import 'package:elsafy_gym_app/features/auth/views/managers/auth_view_model.dart';
import 'package:elsafy_gym_app/features/trainers/data/repositories/trainer_management_repository.dart';
import 'package:elsafy_gym_app/features/trainers/views/managers/trainers_management_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class FakeTrainerManagementRepository implements TrainerManagementRepository {
  bool createdCalled = false;
  bool? lastActiveSet;

  @override
  Stream<List<AppUser>> watchTrainers() => Stream.value(const []);

  @override
  Future<String> createTrainer({
    required String name,
    required String email,
    required String phone,
    required String createdByUid,
  }) async {
    createdCalled = true;
    return 'ES-9999';
  }

  @override
  Future<void> setTrainerActive({
    required String uid,
    required bool active,
  }) async {
    lastActiveSet = active;
  }
}

void main() {
  const admin = AppUser(
    uid: 'admin-1',
    name: 'Admin',
    email: 'admin@elsafy.app',
    role: UserRole.admin,
  );

  test('TrainersManagementViewModel creates trainer and toggles active',
      () async {
    final fakeRepo = FakeTrainerManagementRepository();
    final container = ProviderContainer(
      overrides: [
        trainerManagementRepositoryProvider.overrideWithValue(fakeRepo),
        authStateProvider.overrideWith((ref) => Stream.value(admin)),
      ],
    );
    addTearDown(container.dispose);
    await container.read(authStateProvider.future);

    final vm = container.read(trainersManagementViewModelProvider.notifier);
    await vm.createTrainer(
      name: 'Sara',
      email: 'sara@elsafy.app',
      phone: '+201000000001',
    );

    expect(fakeRepo.createdCalled, isTrue);
    final state = container.read(trainersManagementViewModelProvider);
    expect(state, isA<TrainersActionSuccess>());
    expect((state as TrainersActionSuccess).temporaryPassword, 'ES-9999');

    await vm.toggleTrainerActive(
      const AppUser(
        uid: 'tr-1',
        name: 'Sara',
        email: 'sara@elsafy.app',
        role: UserRole.trainer,
        active: true,
      ),
    );
    expect(fakeRepo.lastActiveSet, isFalse);
  });
}
