// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AppUser _$AppUserFromJson(Map<String, dynamic> json) => _AppUser(
  uid: json['uid'] as String,
  name: json['name'] as String,
  email: json['email'] as String,
  phone: json['phone'] as String? ?? '',
  role: $enumDecode(_$UserRoleEnumMap, json['role']),
  active: json['active'] as bool? ?? true,
  level: $enumDecodeNullable(_$TraineeLevelEnumMap, json['level']),
  qrToken: json['qrToken'] as String?,
  checkInCode: json['checkInCode'] as String?,
  currentSubscriptionId: json['currentSubscriptionId'] as String?,
  subscriptionEndDate: json['subscriptionEndDate'] == null
      ? null
      : DateTime.parse(json['subscriptionEndDate'] as String),
  mustChangePassword: json['mustChangePassword'] as bool? ?? false,
);

Map<String, dynamic> _$AppUserToJson(_AppUser instance) => <String, dynamic>{
  'uid': instance.uid,
  'name': instance.name,
  'email': instance.email,
  'phone': instance.phone,
  'role': _$UserRoleEnumMap[instance.role]!,
  'active': instance.active,
  'level': _$TraineeLevelEnumMap[instance.level],
  'qrToken': instance.qrToken,
  'checkInCode': instance.checkInCode,
  'currentSubscriptionId': instance.currentSubscriptionId,
  'subscriptionEndDate': instance.subscriptionEndDate?.toIso8601String(),
  'mustChangePassword': instance.mustChangePassword,
};

const _$UserRoleEnumMap = {
  UserRole.admin: 'admin',
  UserRole.trainer: 'trainer',
  UserRole.trainee: 'trainee',
};

const _$TraineeLevelEnumMap = {
  TraineeLevel.regular: 'regular',
  TraineeLevel.vip: 'vip',
};
