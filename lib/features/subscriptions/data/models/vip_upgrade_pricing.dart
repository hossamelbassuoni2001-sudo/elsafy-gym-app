import '../../../auth/data/models/user_role.dart';
import '../../../discounts/data/models/discount.dart';
import 'subscription.dart';

/// Stored gym monthly prices and active VIP discounts.
class VipPricingConfig {
  const VipPricingConfig({
    this.regularMonthly = GymPricing.regularMonthlyEgp,
    this.vipMonthly = GymPricing.vipMonthlyEgp,
    this.vipDiscounts = const [],
  });

  final double regularMonthly;
  final double vipMonthly;
  final List<Discount> vipDiscounts;
}

/// Pure pricing helper used by Trainee preview, Trainer level-change preview,
/// and Trainer server-verified confirmation.
abstract final class VipUpgradePricing {
  /// Computes remaining regular days eligible for a VIP upgrade.
  ///
  /// Returns `0` when [subscriptionEndDate] is `null` or not after [now].
  /// Otherwise clamps `.inDays` to `[1, 365]`.
  static int computeRemainingDays({
    required DateTime? subscriptionEndDate,
    DateTime? now,
  }) {
    final ref = now ?? DateTime.now();
    if (subscriptionEndDate == null || !subscriptionEndDate.isAfter(ref)) {
      return 0;
    }
    return subscriptionEndDate.difference(ref).inDays.clamp(1, 365);
  }

  static double computeRemainingDaysPrice({
    required DateTime? subscriptionEndDate,
    double regularMonthly = GymPricing.regularMonthlyEgp,
    double vipMonthly = GymPricing.vipMonthlyEgp,
    double discountPercent = 0,
    DateTime? now,
  }) {
    final daysLeft = computeRemainingDays(
      subscriptionEndDate: subscriptionEndDate,
      now: now,
    );
    if (daysLeft == 0) {
      return 0;
    }
    final dailyDiff = (vipMonthly - regularMonthly) / 30.0;
    final raw = (dailyDiff * daysLeft).roundToDouble();
    final discount = raw * (discountPercent / 100.0);
    return (raw - discount).clamp(0, raw).roundToDouble();
  }

  static double computeRenewAsVipPrice({
    required int durationMonths,
    double vipMonthly = GymPricing.vipMonthlyEgp,
    double discountPercent = 0,
  }) {
    final raw = vipMonthly * durationMonths;
    final discount = raw * (discountPercent / 100.0);
    return (raw - discount).clamp(0, raw).roundToDouble();
  }

  /// Computes the final VIP upgrade price using stored [config] prices and
  /// the best applicable VIP discount from [config.vipDiscounts].
  static double computeDiscountedRemainingDaysPrice({
    required DateTime? subscriptionEndDate,
    VipPricingConfig config = const VipPricingConfig(),
    DateTime? now,
  }) {
    final ref = now ?? DateTime.now();
    final raw = computeRemainingDaysPrice(
      subscriptionEndDate: subscriptionEndDate,
      regularMonthly: config.regularMonthly,
      vipMonthly: config.vipMonthly,
      now: ref,
    );
    if (raw <= 0) return 0;
    final best = DiscountCalculator.bestApplicableDiscount(
      discounts: config.vipDiscounts,
      basePrice: raw,
      level: TraineeLevel.vip,
      now: ref,
    );
    return DiscountCalculator.applyDiscount(
      basePrice: raw,
      discount: best,
      level: TraineeLevel.vip,
      now: ref,
    ).finalAmount;
  }

  static double computeDiscountedRenewAsVipPrice({
    required int durationMonths,
    VipPricingConfig config = const VipPricingConfig(),
    DateTime? now,
  }) {
    final ref = now ?? DateTime.now();
    final raw = computeRenewAsVipPrice(
      durationMonths: durationMonths,
      vipMonthly: config.vipMonthly,
    );
    final best = DiscountCalculator.bestApplicableDiscount(
      discounts: config.vipDiscounts,
      basePrice: raw,
      level: TraineeLevel.vip,
      now: ref,
    );
    return DiscountCalculator.applyDiscount(
      basePrice: raw,
      discount: best,
      level: TraineeLevel.vip,
      now: ref,
    ).finalAmount;
  }
}
