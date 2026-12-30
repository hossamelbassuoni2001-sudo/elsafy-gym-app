import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/app_exception.dart';
import '../../../../core/services/local_notification_service.dart';
import '../../../auth/views/managers/auth_view_model.dart';
import '../../data/models/attendance_record.dart';
import '../../data/repositories/attendance_repository.dart';

sealed class ExitScanActionState {
  const ExitScanActionState();
}

final class ExitScanIdle extends ExitScanActionState {
  const ExitScanIdle();
}

final class ExitScanSubmitting extends ExitScanActionState {
  const ExitScanSubmitting();
}

final class ExitScanSuccess extends ExitScanActionState {
  const ExitScanSuccess(this.record);
  final AttendanceRecord record;
}

final class ExitScanError extends ExitScanActionState {
  const ExitScanError(this.error);
  final AppException error;
}

class ExitScanViewModel extends Notifier<ExitScanActionState> {
  @override
  ExitScanActionState build() => const ExitScanIdle();

  Future<void> submitExitQr(String scannedToken) async {
    if (state is ExitScanSubmitting) return;
    final trainee = ref.read(authStateProvider).valueOrNull;
    if (trainee == null) {
      state = const ExitScanError(PermissionFailure());
      return;
    }

    state = const ExitScanSubmitting();
    try {
      final completed =
          await ref.read(attendanceRepositoryProvider).checkOutByExitQr(
                traineeId: trainee.uid,
                submittedExitToken: scannedToken,
              );
      await ref
          .read(localNotificationServiceProvider)
          .cancelCheckoutReminder(completed.id);
      state = ExitScanSuccess(completed);
    } on AppException catch (e) {
      state = ExitScanError(e);
    } catch (e) {
      state = ExitScanError(UnknownFailure(e.toString()));
    }
  }

  void reset() => state = const ExitScanIdle();
}

final exitScanViewModelProvider =
    NotifierProvider<ExitScanViewModel, ExitScanActionState>(
  ExitScanViewModel.new,
);
