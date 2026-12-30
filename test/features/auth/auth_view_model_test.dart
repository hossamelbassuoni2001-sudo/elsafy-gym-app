import 'dart:async';

import 'package:elsafy_gym_app/core/errors/app_exception.dart';
import 'package:elsafy_gym_app/features/auth/data/models/app_user.dart';
import 'package:elsafy_gym_app/features/auth/data/models/user_role.dart';
import 'package:elsafy_gym_app/features/auth/data/repositories/auth_repository.dart';
import 'package:elsafy_gym_app/features/auth/views/managers/auth_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class FakeAuthRepository implements AuthRepository {
  FakeAuthRepository({this.userToReturn, this.errorToThrow});

  final AppUser? userToReturn;
  final Object? errorToThrow;
  final _controller = StreamController<AppUser?>.broadcast();
  bool signedOut = false;

  @override
  Stream<AppUser?> watchAuthUser() => _controller.stream;

  @override
  Future<AppUser> signInWithIdentifier({
    required String identifier,
    required String password,
  }) async {
    if (errorToThrow != null) throw errorToThrow!;
    return userToReturn!;
  }

  @override
  Future<void> sendPasswordResetEmail(String email) async {
    if (errorToThrow != null) throw errorToThrow!;
  }

  @override
  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {}

  @override
  Future<void> signOut() async {
    signedOut = true;
    _controller.add(null);
  }

  @override
  Future<int> getMaxSessionMinutes() async => 180;

  @override
  Future<void> updateMaxSessionMinutes(int minutes) async {}
}

void main() {
  const adminUser = AppUser(
    uid: 'u1',
    name: 'Admin User',
    email: 'admin@elsafy.app',
    role: UserRole.admin,
  );

  test('signIn emits AuthActionSuccess on valid credentials', () async {
    final fakeRepo = FakeAuthRepository(userToReturn: adminUser);
    final container = ProviderContainer(
      overrides: [authRepositoryProvider.overrideWithValue(fakeRepo)],
    );
    addTearDown(container.dispose);

    await container
        .read(authViewModelProvider.notifier)
        .signIn(identifier: 'admin@elsafy.app', password: 'secret');

    final state = container.read(authViewModelProvider);
    expect(state, isA<AuthActionSuccess>());
    expect((state as AuthActionSuccess).user.uid, 'u1');
  });

  test('signIn emits AuthActionError when account is disabled', () async {
    final fakeRepo = FakeAuthRepository(
      errorToThrow: const AccountDisabledFailure(),
    );
    final container = ProviderContainer(
      overrides: [authRepositoryProvider.overrideWithValue(fakeRepo)],
    );
    addTearDown(container.dispose);

    await container
        .read(authViewModelProvider.notifier)
        .signIn(identifier: 'disabled@elsafy.app', password: 'secret');

    final state = container.read(authViewModelProvider);
    expect(state, isA<AuthActionError>());
    expect((state as AuthActionError).error, isA<AccountDisabledFailure>());
  });

  test('signOut resets state to AuthActionIdle', () async {
    final fakeRepo = FakeAuthRepository(userToReturn: adminUser);
    final container = ProviderContainer(
      overrides: [authRepositoryProvider.overrideWithValue(fakeRepo)],
    );
    addTearDown(container.dispose);

    await container
        .read(authViewModelProvider.notifier)
        .signIn(identifier: 'admin@elsafy.app', password: 'secret');
    await container.read(authViewModelProvider.notifier).signOut();

    expect(fakeRepo.signedOut, isTrue);
    expect(container.read(authViewModelProvider), isA<AuthActionIdle>());
  });
}
