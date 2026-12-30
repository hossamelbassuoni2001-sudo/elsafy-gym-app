import 'package:firebase_auth/firebase_auth.dart';

/// Typed application errors surfaced by repositories and ViewModels.
sealed class AppException implements Exception {
  const AppException(this.message, [this.code]);

  final String message;
  final String? code;

  @override
  String toString() => 'AppException($code): $message';
}

final class AuthFailure extends AppException {
  const AuthFailure(super.message, [super.code]);
}

final class AccountDisabledFailure extends AppException {
  const AccountDisabledFailure()
      : super('Account is deactivated', 'account-disabled');
}

final class NetworkFailure extends AppException {
  const NetworkFailure([String message = 'Network error'])
      : super(message, 'network-error');
}

final class PermissionFailure extends AppException {
  const PermissionFailure([String message = 'Permission denied'])
      : super(message, 'permission-denied');
}

final class UnknownFailure extends AppException {
  const UnknownFailure([String message = 'Unexpected error'])
      : super(message, 'unknown');
}

final class ValidationFailure extends AppException {
  const ValidationFailure(super.message, [super.code = 'validation-error']);
}

/// Typed attendance failures for check-in, check-out, and session management.
enum AttendanceErrorCode {
  subscriptionExpired,
  alreadyCheckedInToday,
  traineeNotFound,
  invalidExitToken,
  noActiveSession,
  alreadyCheckedOut,
  offline,
}

final class AttendanceFailure extends AppException {
  AttendanceFailure(this.reason, [String? message])
      : super(message ?? reason.name, reason.name);

  final AttendanceErrorCode reason;
}

/// Maps FirebaseAuthException and generic errors into [AppException].
abstract final class FirebaseErrorMapper {
  static AppException mapAuth(Object error) {
    if (error is AppException) return error;
    if (error is FirebaseAuthException) {
      switch (error.code) {
        case 'invalid-credential':
        case 'wrong-password':
        case 'user-not-found':
        case 'invalid-email':
          return AuthFailure(error.message ?? 'Invalid credentials', error.code);
        case 'user-disabled':
          return const AccountDisabledFailure();
        case 'network-request-failed':
          return const NetworkFailure();
        case 'requires-recent-login':
          return const AuthFailure(
            'Please sign in again before changing your password',
            'requires-recent-login',
          );
        default:
          return AuthFailure(error.message ?? error.code, error.code);
      }
    }
    return UnknownFailure(error.toString());
  }
}
