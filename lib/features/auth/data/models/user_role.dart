import 'package:json_annotation/json_annotation.dart';

/// User role stored in `users/{uid}.role`.
@JsonEnum(valueField: 'value')
enum UserRole {
  admin('admin'),
  trainer('trainer'),
  trainee('trainee');

  const UserRole(this.value);
  final String value;
}

/// Trainee membership tier stored in `users/{uid}.level`.
@JsonEnum(valueField: 'value')
enum TraineeLevel {
  regular('regular'),
  vip('vip');

  const TraineeLevel(this.value);
  final String value;
}
