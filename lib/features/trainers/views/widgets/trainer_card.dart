import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/el_safy_card.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../../auth/data/models/app_user.dart';

/// Card displaying a trainer in [TrainersManagementScreen].
class TrainerCard extends StatelessWidget {
  const TrainerCard({
    super.key,
    required this.trainer,
    required this.onToggleActive,
  });

  final AppUser trainer;
  final VoidCallback onToggleActive;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final initials = _initials(trainer.name);

    return ElSafyCard(
      child: Row(
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor:
                trainer.active ? AppColors.accent : scheme.surfaceContainerHigh,
            child: Text(
              initials,
              style: textTheme.titleMedium?.copyWith(
                color: trainer.active ? AppColors.onAccent : scheme.onSurface,
              ),
            ),
          ),
          const SizedBox(width: AppTheme.gutterMd),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  trainer.name,
                  style: textTheme.titleMedium,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  trainer.phone.isNotEmpty ? trainer.phone : trainer.email,
                  style: textTheme.bodySmall,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: AppTheme.gutterSm),
          StatusBadge(
            label: trainer.active ? l10n.onDuty : l10n.inactive,
            tone: trainer.active
                ? StatusBadgeTone.success
                : StatusBadgeTone.neutral,
          ),
          IconButton(
            onPressed: onToggleActive,
            tooltip: trainer.active ? l10n.deactivate : l10n.activate,
            icon: Icon(
              trainer.active
                  ? Icons.person_off_outlined
                  : Icons.person_add_alt_1_outlined,
              color: scheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  String _initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return 'TR';
    if (parts.length == 1) {
      return parts.first.characters.take(2).toString().toUpperCase();
    }
    return '${parts.first.characters.first}${parts.last.characters.first}'
        .toUpperCase();
  }
}
