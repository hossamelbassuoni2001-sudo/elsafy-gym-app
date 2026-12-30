import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/app_exception.dart';
import '../../../../core/services/local_notification_service.dart';
import '../../data/models/app_user.dart';
import '../../data/repositories/auth_repository.dart';

/// Streams the authenticated [AppUser] (or null when signed out).
final authStateProvider = StreamProvider<AppUser?>((ref) {
  return ref.watch(authRepositoryProvider).watchAuthUser();
});

/// Immutable UI state for login & password-reset actions.
sealed class AuthActionState {
  const AuthActionState();
}

final class AuthActionIdle extends AuthActionState {
  const AuthActionIdle();
}

final class AuthActionSubmitting extends AuthActionState {
  const AuthActionSubmitting();
}

final class AuthActionSuccess extends AuthActionState {
  const AuthActionSuccess(this.user);
  final AppUser user;
}

final class AuthActionError extends AuthActionState {
  const AuthActionError(this.error);
  final AppException error;
}

/// ViewModel for [LoginScreen] and [SplashScreen] session actions.
class AuthViewModel extends Notifier<AuthActionState> {
  @override
  AuthActionState build() => const AuthActionIdle();

  Future<void> signIn({
    required String identifier,
    required String password,
  }) async {
    state = const AuthActionSubmitting();
    try {
      final user = await ref.read(authRepositoryProvider).signInWithIdentifier(
            identifier: identifier,
            password: password,
          );
      state = AuthActionSuccess(user);
    } on AppException catch (e) {
      state = AuthActionError(e);
    } catch (e) {
      state = AuthActionError(UnknownFailure(e.toString()));
    }
  }

  Future<bool> sendPasswordReset(String email) async {
    state = const AuthActionSubmitting();
    try {
      await ref.read(authRepositoryProvider).sendPasswordResetEmail(email);
      state = const AuthActionIdle();
      return true;
    } on AppException catch (e) {
      state = AuthActionError(e);
      return false;
    } catch (e) {
      state = AuthActionError(UnknownFailure(e.toString()));
      return false;
    }
  }

  Future<void> signOut() async {
    final user = ref.read(authStateProvider).valueOrNull;
    if (user != null) {
      await ref
          .read(localNotificationServiceProvider)
          .cancelExpiryReminders(user.uid);
    }
    await ref.read(authRepositoryProvider).signOut();
    state = const AuthActionIdle();
  }

  void resetError() {
    if (state is AuthActionError) {
      state = const AuthActionIdle();
    }
  }
}

final authViewModelProvider =
    NotifierProvider<AuthViewModel, AuthActionState>(AuthViewModel.new);
