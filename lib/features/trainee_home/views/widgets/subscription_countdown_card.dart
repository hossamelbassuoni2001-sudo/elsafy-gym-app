import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/el_safy_card.dart';

/// Circular subscription countdown card matching `design/screens/22-trainee-home`.
class SubscriptionCountdownCard extends StatelessWidget {
  const SubscriptionCountdownCard({
    super.key,
    required this.daysLeft,
    required this.totalDays,
    required this.startDate,
    required this.endDate,
    required this.isExpired,
    required this.isExpiringSoon,
  });

  final int daysLeft;
  final int totalDays;
  final DateTime? startDate;
  final DateTime? endDate;
  final bool isExpired;
  final bool isExpiringSoon;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final locale = Localizations.localeOf(context).languageCode;
    final fmt = DateFormat.yMMMd(locale);

    final semantic = AppSemanticColors.of(context);
    final progress = totalDays > 0 ? (daysLeft / totalDays).clamp(0.0, 1.0) : 0.0;
    final ringColor = isExpired
        ? semantic.danger
        : (isExpiringSoon ? semantic.warning : semantic.accentHighlight);

    return ElSafyCard(
      padding: const EdgeInsets.all(AppTheme.gutterXl),
      child: Column(
        children: [
          SizedBox(
            width: 168,
            height: 168,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 168,
                  height: 168,
                  child: CircularProgressIndicator(
                    value: progress,
                    strokeWidth: 12,
                    backgroundColor: scheme.surfaceContainerHigh,
                    color: ringColor,
                    strokeCap: StrokeCap.round,
                  ),
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '$daysLeft',
                      style: textTheme.displayLarge,
                    ),
                    Text(
                      l10n.daysLeftWord,
                      style: textTheme.labelMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: AppTheme.gutterMd),
            child: Divider(),
          ),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.startDate, style: textTheme.labelSmall),
                    Text(
                      startDate != null ? fmt.format(startDate!) : '--',
                      style: textTheme.titleMedium,
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(l10n.endDate, style: textTheme.labelSmall),
                    Text(
                      endDate != null ? fmt.format(endDate!) : '--',
                      style: textTheme.titleMedium,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
