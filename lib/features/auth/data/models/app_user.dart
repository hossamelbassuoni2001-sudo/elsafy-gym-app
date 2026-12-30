import 'package:freezed_annotation/freezed_annotation.dart';

import 'user_role.dart';

part 'app_user.freezed.dart';
part 'app_user.g.dart';

/// Domain & Firestore model for `users/{uid}`.
@freezed
abstract class AppUser with _$AppUser {
  const factory AppUser({
    required String uid,
    required String name,
    required String email,
    @Default('') String phone,
    required UserRole role,
    @Default(true) bool active,
    TraineeLevel? level,
    String? qrToken,
    String? checkInCode,
    String? currentSubscriptionId,
    DateTime? subscriptionEndDate,
    @Default(false) bool mustChangePassword,
  }) = _AppUser;

  factory AppUser.fromJson(Map<String, dynamic> json) =>
      _$AppUserFromJson(json);
}
