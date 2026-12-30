import 'package:freezed_annotation/freezed_annotation.dart';

part 'practice_plan.freezed.dart';
part 'practice_plan.g.dart';

/// Validates that an optional exercise video URL uses HTTPS with a valid host.
bool isValidHttpsVideoUrl(String? raw) {
  if (raw == null || raw.trim().isEmpty) return true;
  final uri = Uri.tryParse(raw.trim());
  if (uri == null) return false;
  return uri.scheme == 'https' && uri.host.isNotEmpty;
}

@freezed
abstract class PracticeExercise with _$PracticeExercise {
  const factory PracticeExercise({
    required String name,
    @Default(3) int sets,
    @Default('10') String reps,
    @Default('60s') String rest,
    @Default('') String notes,
    String? videoUrl,
  }) = _PracticeExercise;

  factory PracticeExercise.fromJson(Map<String, dynamic> json) =>
      _$PracticeExerciseFromJson(json);
}

@Freezed(makeCollectionsUnmodifiable: false)
abstract class PracticePlan with _$PracticePlan {
  const factory PracticePlan({
    required String id,
    required String traineeId,
    required String traineeName,
    required String trainerId,
    required String trainerName,
    required String title,
    required DateTime scheduledDate,
    required List<PracticeExercise> exercises,
    @Default(false) bool isDone,
    DateTime? doneAt,
    DateTime? createdAt,
  }) = _PracticePlan;

  factory PracticePlan.fromJson(Map<String, dynamic> json) =>
      _$PracticePlanFromJson(json);
}
