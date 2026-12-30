import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/app_exception.dart';
import '../../data/repositories/auth_repository.dart';

sealed class ProfileSettingsActionState {
  const ProfileSettingsActionState();
}

final class ProfileSettingsIdle extends ProfileSettingsActionState {
  const ProfileSettingsIdle();
}

final class ProfileSettingsSubmitting extends ProfileSettingsActionState {
  const ProfileSettingsSubmitting();
}

final class ProfileSettingsSuccess extends ProfileSettingsActionState {
  const ProfileSettingsSuccess(this.messageKey);
  final String messageKey;
}

final class ProfileSettingsError extends ProfileSettingsActionState {
  const ProfileSettingsError(this.error);
  final AppException error;
}

/// ViewModel for [ProfileSettingsScreen].
class ProfileSettingsViewModel extends Notifier<ProfileSettingsActionState> {
  @override
  ProfileSettingsActionState build() => const ProfileSettingsIdle();

  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    state = const ProfileSettingsSubmitting();
    try {
      await ref.read(authRepositoryProvider).changePassword(
            currentPassword: currentPassword,
            newPassword: newPassword,
          );
      state = const ProfileSettingsSuccess('passwordUpdated');
    } on AppException catch (e) {
      state = ProfileSettingsError(e);
    } catch (e) {
      state = ProfileSettingsError(UnknownFailure(e.toString()));
    }
  }

  Future<int> loadMaxSessionMinutes() {
    return ref.read(authRepositoryProvider).getMaxSessionMinutes();
  }

  Future<void> updateMaxSessionMinutes(int minutes) async {
    state = const ProfileSettingsSubmitting();
    try {
      await ref.read(authRepositoryProvider).updateMaxSessionMinutes(minutes);
      state = const ProfileSettingsSuccess('gymSettingsSaved');
    } on AppException catch (e) {
      state = ProfileSettingsError(e);
    } catch (e) {
      state = ProfileSettingsError(UnknownFailure(e.toString()));
    }
  }

  void resetState() => state = const ProfileSettingsIdle();
}

final profileSettingsViewModelProvider =
    NotifierProvider<ProfileSettingsViewModel, ProfileSettingsActionState>(
  ProfileSettingsViewModel.new,
);
