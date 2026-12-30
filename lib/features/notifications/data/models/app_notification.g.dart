// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_notification.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AppNotification _$AppNotificationFromJson(Map<String, dynamic> json) =>
    _AppNotification(
      id: json['id'] as String,
      title: json['title'] as String,
      body: json['body'] as String,
      audienceType: $enumDecode(
        _$NotificationAudienceEnumMap,
        json['audienceType'],
      ),
      audienceKeys:
          (json['audienceKeys'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      targetUserId: json['targetUserId'] as String?,
      targetUserName: json['targetUserName'] as String?,
      createdBy: json['createdBy'] as String,
      createdByName: json['createdByName'] as String? ?? '',
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      readBy:
          (json['readBy'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
    );

Map<String, dynamic> _$AppNotificationToJson(_AppNotification instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'body': instance.body,
      'audienceType': _$NotificationAudienceEnumMap[instance.audienceType]!,
      'audienceKeys': instance.audienceKeys,
      'targetUserId': instance.targetUserId,
      'targetUserName': instance.targetUserName,
      'createdBy': instance.createdBy,
      'createdByName': instance.createdByName,
      'createdAt': instance.createdAt?.toIso8601String(),
      'readBy': instance.readBy,
    };

const _$NotificationAudienceEnumMap = {
  NotificationAudience.all: 'all',
  NotificationAudience.trainers: 'trainers',
  NotificationAudience.trainees: 'trainees',
  NotificationAudience.vip: 'vip',
  NotificationAudience.regular: 'regular',
  NotificationAudience.user: 'user',
};
