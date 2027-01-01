import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

enum StatusBadgeTone { accent, success, warning, danger, neutral }

/// Pill status badge matching `design/components/badge.html`.
class StatusBadge extends StatelessWidget {
  const StatusBadge({
    super.key,
    required this.label,
    this.tone = StatusBadgeTone.accent,
  });

  final String label;
  final StatusBadgeTone tone;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final semantic = AppSemanticColors.of(context);
    final (bg, fg) = switch (tone) {
      StatusBadgeTone.accent => (
        semantic.accentHighlight,
        semantic.onAccentHighlight,
      ),
      StatusBadgeTone.success => (semantic.success, semantic.onSuccess),
      StatusBadgeTone.warning => (semantic.warning, semantic.onWarning),
      StatusBadgeTone.danger => (semantic.danger, semantic.onDanger),
      StatusBadgeTone.neutral => (
        scheme.surfaceContainerHigh,
        scheme.onSurfaceVariant,
      ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppTheme.gutterMd,
        vertical: AppTheme.gutterXs,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(9999),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(color: fg),
      ),
    );
  }
}
