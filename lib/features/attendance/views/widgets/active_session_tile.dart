import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/el_safy_card.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../../auth/data/models/user_role.dart';
import '../../data/models/attendance_record.dart';

/// Displays an active trainee session with duration badge and optional "End Session".
class ActiveSessionTile extends StatelessWidget {
  const ActiveSessionTile({
    super.key,
    required this.record,
    required this.maxSessionMinutes,
    this.onEndSession,
  });

  final AttendanceRecord record;
  final int maxSessionMinutes;
  final VoidCallback? onEndSession;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final locale = Localizations.localeOf(context).languageCode;
    final isVip = record.level == TraineeLevel.vip;
    final elapsed = DateTime.now().difference(record.checkInAt);
    final isMissed = record.isMissedCheckout(
      maxSessionMinutes: maxSessionMinutes,
    );
    final timeStr = DateFormat.Hm(locale).format(record.checkInAt);
    final hours = elapsed.inHours;
    final mins = elapsed.inMinutes % 60;
    final elapsedLabel = hours > 0 ? '${hours}h ${mins}m' : '${mins}m';

    final semantic = AppSemanticColors.of(context);

    return ElSafyCard(
      borderColor: isMissed ? semantic.warning : null,
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            record.traineeName,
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
                      '${l10n.checkedInAt(timeStr)} · #${record.checkInCode ?? '---'}',
                      style: textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppTheme.gutterSm),
              StatusBadge(
                label: elapsedLabel,
                tone: isMissed
                    ? StatusBadgeTone.warning
                    : StatusBadgeTone.success,
              ),
            ],
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: AppTheme.gutterSm),
            child: Divider(),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  isMissed ? l10n.missedCheckoutLabel : l10n.activeInGym,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.labelSmall?.copyWith(
                    color: isMissed ? semantic.warning : semantic.success,
                  ),
                ),
              ),
              if (onEndSession != null) ...[
                const SizedBox(width: AppTheme.gutterSm),
                OutlinedButton(
                  onPressed: onEndSession,
                  child: Text(l10n.endSession),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
