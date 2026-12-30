import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/app_exception.dart';
import '../../../auth/data/models/app_user.dart';
import '../../../auth/views/managers/auth_view_model.dart';
import '../../data/models/practice_plan.dart';
import '../../data/repositories/practice_repository.dart';

final sentPracticesProvider = StreamProvider<List<PracticePlan>>((ref) {
  final user = ref.watch(authStateProvider).valueOrNull;
  if (user == null) return Stream.value(const []);
  return ref.watch(practiceRepositoryProvider).watchSentPractices(user.uid);
});

sealed class PracticeBuilderState {
  const PracticeBuilderState();
}

final class PracticeBuilderIdle extends PracticeBuilderState {
  const PracticeBuilderIdle();
}

final class PracticeBuilderSubmitting extends PracticeBuilderState {
  const PracticeBuilderSubmitting();
}

final class PracticeBuilderSuccess extends PracticeBuilderState {
  const PracticeBuilderSuccess();
}

final class PracticeBuilderError extends PracticeBuilderState {
  const PracticeBuilderError(this.error);
  final AppException error;
}

class PracticeBuilderViewModel extends Notifier<PracticeBuilderState> {
  @override
  PracticeBuilderState build() => const PracticeBuilderIdle();

  Future<void> sendPractice({
    required List<AppUser> trainees,
    required String title,
    required DateTime scheduledDate,
    required List<PracticeExercise> exercises,
  }) async {
    final trainer = ref.read(authStateProvider).valueOrNull;
    if (trainer == null) {
      state = const PracticeBuilderError(PermissionFailure());
      return;
    }
    if (trainees.isEmpty || title.trim().isEmpty || exercises.isEmpty) {
      state = const PracticeBuilderError(
        AuthFailure('Select at least one VIP trainee and add an exercise.'),
      );
      return;
    }
    for (final ex in exercises) {
      if (!isValidHttpsVideoUrl(ex.videoUrl)) {
        state = const PracticeBuilderError(
          AuthFailure('Video link must start with https://'),
        );
        return;
      }
    }

    state = const PracticeBuilderSubmitting();
    try {
      await ref.read(practiceRepositoryProvider).sendPracticeToTrainees(
            trainees: trainees,
            trainerId: trainer.uid,
            trainerName: trainer.name,
            title: title,
            scheduledDate: scheduledDate,
            exercises: exercises,
          );
      state = const PracticeBuilderSuccess();
    } on AppException catch (e) {
      state = PracticeBuilderError(e);
    } catch (e) {
      state = PracticeBuilderError(UnknownFailure(e.toString()));
    }
  }

  void reset() => state = const PracticeBuilderIdle();
}

final practiceBuilderViewModelProvider =
    NotifierProvider<PracticeBuilderViewModel, PracticeBuilderState>(
  PracticeBuilderViewModel.new,
);
