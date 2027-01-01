import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../auth/data/models/user_role.dart';

part 'subscription.freezed.dart';
part 'subscription.g.dart';

/// Gym subscription pricing defaults in EGP.
abstract final class GymPricing {
  static const double regularMonthlyEgp = 300;
  static const double vipMonthlyEgp = 500;

  static double monthlyPrice(TraineeLevel level) =>
      level == TraineeLevel.vip ? vipMonthlyEgp : regularMonthlyEgp;
}

/// Shared subscription status and days-left rules.
abstract final class SubscriptionStatusRules {
  static int daysLeft(DateTime? endDate, [DateTime? now]) {
    if (endDate == null) return 0;
    final ref = now ?? DateTime.now();
    final diff = endDate.difference(ref).inDays;
    return diff < 0 ? 0 : diff;
  }

  static bool isExpired(DateTime? endDate, [DateTime? now]) {
    if (endDate == null) return true;
    final ref = now ?? DateTime.now();
    return endDate.isBefore(ref);
  }

  static bool isExpiringSoon(DateTime? endDate, [DateTime? now]) {
    if (isExpired(endDate, now)) return false;
    return daysLeft(endDate, now) <= 7;
  }
}

/// Firestore model for `subscriptions/{subId}`.
@freezed
abstract class Subscription with _$Subscription {
  const Subscription._();

  const factory Subscription({
    required String id,
    required String traineeId,
    required String traineeName,
    required TraineeLevel level,
    required int durationMonths,
    required DateTime startDate,
    required DateTime endDate,
    required double basePrice,
    String? discountId,
    String? discountTitle,
    @Default(0) double discountAmount,
    required double finalAmount,
    required String recordedBy,
    required String recordedByName,
    @Default(false) bool isRenewal,
    DateTime? paidAt,
  }) = _Subscription;

  int daysLeft([DateTime? now]) =>
      SubscriptionStatusRules.daysLeft(endDate, now);

  bool isExpired([DateTime? now]) =>
      SubscriptionStatusRules.isExpired(endDate, now);

  bool isExpiringSoon([DateTime? now]) =>
      SubscriptionStatusRules.isExpiringSoon(endDate, now);

  factory Subscription.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionFromJson(json);
}
