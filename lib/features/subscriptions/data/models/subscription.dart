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

  int daysLeft([DateTime? now]) {
    final ref = now ?? DateTime.now();
    final diff = endDate.difference(ref).inDays;
    return diff < 0 ? 0 : diff;
  }

  bool isExpired([DateTime? now]) {
    final ref = now ?? DateTime.now();
    return endDate.isBefore(ref);
  }

  bool isExpiringSoon([DateTime? now]) {
    if (isExpired(now)) return false;
    return daysLeft(now) <= 7;
  }

  factory Subscription.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionFromJson(json);
}
