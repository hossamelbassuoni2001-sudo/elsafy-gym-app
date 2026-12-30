import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/app_exception.dart';
import '../../../../core/services/local_notification_service.dart';
import '../../../auth/data/models/user_role.dart';
import '../../../auth/views/managers/auth_view_model.dart';
import '../../data/models/practice_plan.dart';
import '../../data/repositories/practice_repository.dart';

final myPracticesProvider = StreamProvider<List<PracticePlan>>((ref) {
  final user = ref.watch(authStateProvider).valueOrNull;
  if (user == null || user.level != TraineeLevel.vip) {
    return Stream.value(const []);
  }

  final repo = ref.watch(practiceRepositoryProvider);
  final notifications = ref.watch(localNotificationServiceProvider);
  Set<String>? knownIds;

  return repo.watchMyPractices(user.uid).map((practices) {
    if (knownIds == null) {
      knownIds = practices.map((p) => p.id).toSet();
    } else {
      for (final p in practices) {
        if (!knownIds!.contains(p.id)) {
          knownIds!.add(p.id);
          notifications.showInAppNotification(
            id: p.id.hashCode,
            title: p.title,
            body: '${p.trainerName} · ${p.exercises.length} exercises',
          );
        }
      }
    }
    return practices;
  });
});

final practiceDetailProvider =
    StreamProvider.family<PracticePlan?, String>((ref, id) {
  return ref.watch(practiceRepositoryProvider).watchPractice(id);
});

sealed class PracticeMarkState {
  const PracticeMarkState();
}

final class PracticeMarkIdle extends PracticeMarkState {
  const PracticeMarkIdle();
}

final class PracticeMarkSubmitting extends PracticeMarkState {
  const PracticeMarkSubmitting();
}

final class PracticeMarkError extends PracticeMarkState {
  const PracticeMarkError(this.error);
  final AppException error;
}

class VipPracticesViewModel extends Notifier<PracticeMarkState> {
  @override
  PracticeMarkState build() => const PracticeMarkIdle();

  Future<void> toggleDone(PracticePlan plan) async {
    state = const PracticeMarkSubmitting();
    try {
      await ref.read(practiceRepositoryProvider).markPracticeDone(
            practiceId: plan.id,
            isDone: !plan.isDone,
          );
      state = const PracticeMarkIdle();
    } on AppException catch (e) {
      state = PracticeMarkError(e);
    } catch (e) {
      state = PracticeMarkError(UnknownFailure(e.toString()));
    }
  }
}

final vipPracticesViewModelProvider =
    NotifierProvider<VipPracticesViewModel, PracticeMarkState>(
  VipPracticesViewModel.new,
);
