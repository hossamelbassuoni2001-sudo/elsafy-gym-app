// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'practice_plan.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PracticeExercise _$PracticeExerciseFromJson(Map<String, dynamic> json) =>
    _PracticeExercise(
      name: json['name'] as String,
      sets: (json['sets'] as num?)?.toInt() ?? 3,
      reps: json['reps'] as String? ?? '10',
      rest: json['rest'] as String? ?? '60s',
      notes: json['notes'] as String? ?? '',
      videoUrl: json['videoUrl'] as String?,
    );

Map<String, dynamic> _$PracticeExerciseToJson(_PracticeExercise instance) =>
    <String, dynamic>{
      'name': instance.name,
      'sets': instance.sets,
      'reps': instance.reps,
      'rest': instance.rest,
      'notes': instance.notes,
      'videoUrl': instance.videoUrl,
    };

_PracticePlan _$PracticePlanFromJson(Map<String, dynamic> json) =>
    _PracticePlan(
      id: json['id'] as String,
      traineeId: json['traineeId'] as String,
      traineeName: json['traineeName'] as String,
      trainerId: json['trainerId'] as String,
      trainerName: json['trainerName'] as String,
      title: json['title'] as String,
      scheduledDate: DateTime.parse(json['scheduledDate'] as String),
      exercises: (json['exercises'] as List<dynamic>)
          .map((e) => PracticeExercise.fromJson(e as Map<String, dynamic>))
          .toList(),
      isDone: json['isDone'] as bool? ?? false,
      doneAt: json['doneAt'] == null
          ? null
          : DateTime.parse(json['doneAt'] as String),
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$PracticePlanToJson(_PracticePlan instance) =>
    <String, dynamic>{
      'id': instance.id,
      'traineeId': instance.traineeId,
      'traineeName': instance.traineeName,
      'trainerId': instance.trainerId,
      'trainerName': instance.trainerName,
      'title': instance.title,
      'scheduledDate': instance.scheduledDate.toIso8601String(),
      'exercises': instance.exercises,
      'isDone': instance.isDone,
      'doneAt': instance.doneAt?.toIso8601String(),
      'createdAt': instance.createdAt?.toIso8601String(),
    };
