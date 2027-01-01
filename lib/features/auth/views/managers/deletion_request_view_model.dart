import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/app_exception.dart';
import '../../data/models/deletion_request.dart';
import '../../data/repositories/deletion_request_repository.dart';
import 'auth_view_model.dart';

final myDeletionRequestProvider = StreamProvider<DeletionRequest?>((ref) {
  final user = ref.watch(authStateProvider).valueOrNull;
  if (user == null) return Stream.value(null);
  return ref.watch(deletionRequestRepositoryProvider).watchMyRequest(user.uid);
});

final allDeletionRequestsProvider =
    StreamProvider.autoDispose<List<DeletionRequest>>((ref) {
  final user = ref.watch(authStateProvider).valueOrNull;
  if (user == null) return Stream.value(const []);
  return ref.watch(deletionRequestRepositoryProvider).watchAllRequests();
});

sealed class DeletionRequestActionState {
  const DeletionRequestActionState();
}

final class DeletionRequestIdle extends DeletionRequestActionState {
  const DeletionRequestIdle();
}

final class DeletionRequestSubmitting extends DeletionRequestActionState {
  const DeletionRequestSubmitting();
}

final class DeletionRequestSubmitted extends DeletionRequestActionState {
  const DeletionRequestSubmitted();
}

final class DeletionRequestError extends DeletionRequestActionState {
  const DeletionRequestError(this.error);
  final AppException error;
}

class DeletionRequestViewModel extends Notifier<DeletionRequestActionState> {
  @override
  DeletionRequestActionState build() => const DeletionRequestIdle();

  Future<bool> submit({String reason = ''}) async {
    final user = ref.read(authStateProvider).valueOrNull;
    if (user == null) {
      state = const DeletionRequestError(PermissionFailure());
      return false;
    }

    state = const DeletionRequestSubmitting();
    try {
      await ref
          .read(deletionRequestRepositoryProvider)
          .submitRequest(user: user, reason: reason);
      state = const DeletionRequestSubmitted();
      return true;
    } on AppException catch (e) {
      state = DeletionRequestError(e);
      return false;
    } catch (e) {
      state = DeletionRequestError(UnknownFailure(e.toString()));
      return false;
    }
  }

  Future<void> markCompleted(String requestId) async {
    final admin = ref.read(authStateProvider).valueOrNull;
    if (admin == null) return;
    await ref.read(deletionRequestRepositoryProvider).updateStatus(
          requestId: requestId,
          status: DeletionRequestStatus.completed,
          adminUid: admin.uid,
        );
  }
}

final deletionRequestViewModelProvider =
    NotifierProvider<DeletionRequestViewModel, DeletionRequestActionState>(
  DeletionRequestViewModel.new,
);
