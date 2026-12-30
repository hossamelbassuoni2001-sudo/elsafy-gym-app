// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'maintenance_log.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MaintenanceLog _$MaintenanceLogFromJson(Map<String, dynamic> json) =>
    _MaintenanceLog(
      id: json['id'] as String,
      equipmentId: json['equipmentId'] as String,
      equipmentName: json['equipmentName'] as String? ?? '',
      description: json['description'] as String,
      cost: (json['cost'] as num).toDouble(),
      performedAt: DateTime.parse(json['performedAt'] as String),
      nextServiceDate: json['nextServiceDate'] == null
          ? null
          : DateTime.parse(json['nextServiceDate'] as String),
      linkedExpenseId: json['linkedExpenseId'] as String?,
      recordedBy: json['recordedBy'] as String,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$MaintenanceLogToJson(_MaintenanceLog instance) =>
    <String, dynamic>{
      'id': instance.id,
      'equipmentId': instance.equipmentId,
      'equipmentName': instance.equipmentName,
      'description': instance.description,
      'cost': instance.cost,
      'performedAt': instance.performedAt.toIso8601String(),
      'nextServiceDate': instance.nextServiceDate?.toIso8601String(),
      'linkedExpenseId': instance.linkedExpenseId,
      'recordedBy': instance.recordedBy,
      'createdAt': instance.createdAt?.toIso8601String(),
    };
