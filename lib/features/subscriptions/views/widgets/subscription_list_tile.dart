import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/el_safy_card.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../../auth/data/models/user_role.dart';
import '../../data/models/subscription.dart';

/// Interactive subscription card in [SubscriptionsListScreen].
class SubscriptionListTile extends StatelessWidget {
  const SubscriptionListTile({
    super.key,
    required this.subscription,
    required this.onTap,
  });

  final Subscription subscription;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final isVip = subscription.level == TraineeLevel.vip;
    final expired = subscription.isExpired();
    final expiring = subscription.isExpiringSoon();

    final statusLabel = expired
        ? l10n.statusExpired
        : (expiring ? l10n.statusExpiringSoon : l10n.statusActive);
    final statusTone = expired
        ? StatusBadgeTone.danger
        : (expiring ? StatusBadgeTone.warning : StatusBadgeTone.success);

    return ElSafyCard(
      onTap: onTap,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        subscription.traineeName,
                        style: textTheme.titleMedium,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: AppTheme.gutterSm),
                    StatusBadge(
                      label: isVip ? l10n.levelVip : l10n.levelRegular,
                      tone: isVip
                          ? StatusBadgeTone.accent
                          : StatusBadgeTone.neutral,
                    ),
                  ],
                ),
                const SizedBox(height: AppTheme.gutterXs),
                Text(
                  '${l10n.monthsCount(subscription.durationMonths)} · ${l10n.daysLeftLabel(subscription.daysLeft())}',
                  style: textTheme.bodySmall,
                ),
              ],
            ),
          ),
          const SizedBox(width: AppTheme.gutterSm),
          StatusBadge(label: statusLabel, tone: statusTone),
        ],
      ),
    );
  }
}
