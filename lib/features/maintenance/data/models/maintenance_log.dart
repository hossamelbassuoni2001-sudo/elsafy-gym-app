import 'package:freezed_annotation/freezed_annotation.dart';

part 'maintenance_log.freezed.dart';
part 'maintenance_log.g.dart';

@freezed
abstract class MaintenanceLog with _$MaintenanceLog {
  const MaintenanceLog._();

  const factory MaintenanceLog({
    required String id,
    required String equipmentId,
    @Default('') String equipmentName,
    required String description,
    required double cost,
    required DateTime performedAt,
    DateTime? nextServiceDate,
    String? linkedExpenseId,
    required String recordedBy,
    DateTime? createdAt,
  }) = _MaintenanceLog;

  factory MaintenanceLog.fromJson(Map<String, dynamic> json) =>
      _$MaintenanceLogFromJson(json);
}
