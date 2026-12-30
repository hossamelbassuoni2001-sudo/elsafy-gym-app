import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../auth/data/models/user_role.dart';

part 'level_change_log.freezed.dart';
part 'level_change_log.g.dart';

/// Audit record for Regular <-> VIP transitions in `level_changes/{changeId}`.
@freezed
abstract class LevelChangeLog with _$LevelChangeLog {
  const factory LevelChangeLog({
    required String id,
    required String traineeId,
    required String subscriptionId,
    required TraineeLevel fromLevel,
    required TraineeLevel toLevel,
    required double priceDifference,
    required String changedBy,
    required String changedByName,
    DateTime? changedAt,
  }) = _LevelChangeLog;

  factory LevelChangeLog.fromJson(Map<String, dynamic> json) =>
      _$LevelChangeLogFromJson(json);
}
