import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../auth/data/models/app_user.dart';
import '../../../auth/data/models/user_role.dart';

part 'app_notification.freezed.dart';
part 'app_notification.g.dart';

enum NotificationAudience {
  all('all'),
  trainers('trainers'),
  trainees('trainees'),
  vip('vip'),
  regular('regular'),
  user('user');

  const NotificationAudience(this.value);
  final String value;

  static NotificationAudience fromString(String? value) {
    return NotificationAudience.values.firstWhere(
      (e) => e.value == value,
      orElse: () => NotificationAudience.all,
    );
  }
}

@Freezed(makeCollectionsUnmodifiable: false)
abstract class AppNotification with _$AppNotification {
  const AppNotification._();

  const factory AppNotification({
    required String id,
    required String title,
    required String body,
    required NotificationAudience audienceType,
    @Default(<String>[]) List<String> audienceKeys,
    String? targetUserId,
    String? targetUserName,
    required String createdBy,
    @Default('') String createdByName,
    DateTime? createdAt,
    @Default(<String>[]) List<String> readBy,
  }) = _AppNotification;

  factory AppNotification.fromJson(Map<String, dynamic> json) =>
      _$AppNotificationFromJson(json);

  bool isReadBy(String uid) => readBy.contains(uid);

  static List<String> buildAudienceKeys({
    required NotificationAudience audience,
    String? targetUserId,
  }) {
    switch (audience) {
      case NotificationAudience.all:
        return const ['all'];
      case NotificationAudience.trainers:
        return const ['trainers'];
      case NotificationAudience.trainees:
        return const ['trainees'];
      case NotificationAudience.vip:
        return const ['vip'];
      case NotificationAudience.regular:
        return const ['regular'];
      case NotificationAudience.user:
        if (targetUserId == null || targetUserId.isEmpty) {
          return const [];
        }
        return ['user_$targetUserId'];
    }
  }

  static List<String> audienceKeysForUser(AppUser user) {
    final keys = <String>['all', 'user_${user.uid}'];
    if (user.role == UserRole.trainer) {
      keys.add('trainers');
    } else if (user.role == UserRole.trainee) {
      keys.add('trainees');
      keys.add(user.level == TraineeLevel.vip ? 'vip' : 'regular');
    }
    return keys;
  }
}
