import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/el_safy_card.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../../auth/data/models/app_user.dart';
import '../../../auth/data/models/user_role.dart';
import '../../data/models/subscription.dart';

/// Interactive row card for a trainee in [TraineesListScreen].
class TraineeListTile extends StatelessWidget {
  const TraineeListTile({
    super.key,
    required this.trainee,
    required this.onTap,
    this.highlightNew = false,
  });

  final AppUser trainee;
  final VoidCallback onTap;
  final bool highlightNew;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final isVip = trainee.level == TraineeLevel.vip;

    final endDate = trainee.subscriptionEndDate;
    final daysLeft = SubscriptionStatusRules.daysLeft(endDate);
    final isExpired = SubscriptionStatusRules.isExpired(endDate);
    final isExpiringSoon = SubscriptionStatusRules.isExpiringSoon(endDate);

    final statusText = isExpired
        ? l10n.statusExpired
        : '${l10n.daysLeftLabel(daysLeft)} · ${isExpiringSoon ? l10n.statusExpiringSoon : l10n.statusActive}';
    final semantic = AppSemanticColors.of(context);
    final statusColor = isExpired
        ? semantic.danger
        : (isExpiringSoon ? semantic.warning : scheme.onSurfaceVariant);

    return ElSafyCard(
      onTap: onTap,
      borderColor: highlightNew ? semantic.accentHighlight : null,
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
                        trainee.name,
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
                  statusText,
                  style: textTheme.bodySmall?.copyWith(color: statusColor),
                ),
              ],
            ),
          ),
          Icon(
            Symbols.chevron_right,
            color: scheme.onSurfaceVariant,
          ),
        ],
      ),
    );
  }
}
