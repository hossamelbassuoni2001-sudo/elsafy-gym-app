import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/app_exception.dart';
import '../../../auth/data/models/app_user.dart';
import '../../../auth/views/managers/auth_view_model.dart';
import '../../data/models/app_notification.dart';
import '../../data/repositories/notification_repository.dart';

final activeNotificationRecipientsProvider =
    StreamProvider.autoDispose<List<AppUser>>((ref) {
  final user = ref.watch(authStateProvider).valueOrNull;
  if (user == null) return Stream.value(const []);
  return ref.watch(notificationRepositoryProvider).watchAllActiveUsers();
});

sealed class SendNotificationState {
  const SendNotificationState();
}

final class SendNotificationIdle extends SendNotificationState {
  const SendNotificationIdle();
}

final class SendNotificationSubmitting extends SendNotificationState {
  const SendNotificationSubmitting();
}

final class SendNotificationSuccess extends SendNotificationState {
  const SendNotificationSuccess();
}

final class SendNotificationError extends SendNotificationState {
  const SendNotificationError(this.error);
  final AppException error;
}

class SendNotificationViewModel extends Notifier<SendNotificationState> {
  @override
  SendNotificationState build() => const SendNotificationIdle();

  Future<bool> send({
    required String title,
    required String body,
    required NotificationAudience audience,
    AppUser? targetUser,
  }) async {
    final admin = ref.read(authStateProvider).valueOrNull;
    if (admin == null) {
      state = const SendNotificationError(PermissionFailure());
      return false;
    }

    state = const SendNotificationSubmitting();
    try {
      await ref.read(notificationRepositoryProvider).sendNotification(
            title: title,
            body: body,
            audience: audience,
            targetUser: targetUser,
            createdBy: admin.uid,
            createdByName: admin.name,
          );
      state = const SendNotificationSuccess();
      return true;
    } on AppException catch (e) {
      state = SendNotificationError(e);
      return false;
    } catch (e) {
      state = SendNotificationError(UnknownFailure(e.toString()));
      return false;
    }
  }

  void reset() => state = const SendNotificationIdle();
}

final sendNotificationViewModelProvider =
    NotifierProvider<SendNotificationViewModel, SendNotificationState>(
  SendNotificationViewModel.new,
);
