import '../../../auth/data/models/app_user.dart';
import 'subscription.dart';

/// Result returned after creating or renewing a trainee subscription.
class SubscriptionCreationResult {
  const SubscriptionCreationResult({
    required this.trainee,
    required this.subscription,
    this.temporaryPassword,
  });

  final AppUser trainee;
  final Subscription subscription;
  final String? temporaryPassword;
}
