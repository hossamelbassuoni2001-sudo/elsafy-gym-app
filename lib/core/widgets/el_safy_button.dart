import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

/// Primary, secondary, or destructive button styled per `design/components/button.html`.
class ElSafyButton extends StatelessWidget {
  const ElSafyButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.mirrorIconInRtl = false,
    this.isLoading = false,
    this.isDestructive = false,
    this.fullWidth = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool mirrorIconInRtl;
  final bool isLoading;
  final bool isDestructive;
  final bool fullWidth;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final semantic = AppSemanticColors.of(context);
    final bgColor =
        isDestructive ? scheme.errorContainer : semantic.accentHighlight;
    final fgColor =
        isDestructive ? scheme.onErrorContainer : semantic.onAccentHighlight;

    final button = ElevatedButton(
      onPressed: isLoading ? null : onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: bgColor,
        foregroundColor: fgColor,
        disabledBackgroundColor: bgColor.withValues(alpha: 0.5),
        disabledForegroundColor: fgColor.withValues(alpha: 0.7),
        elevation: 0,
        minimumSize: Size(fullWidth ? double.infinity : 0, 48),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTheme.radiusDefault),
        ),
      ),
      child: isLoading
          ? SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(strokeWidth: 2, color: fgColor),
            )
          : Row(
              mainAxisSize: fullWidth ? MainAxisSize.max : MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Flexible(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.labelLarge
                        ?.copyWith(color: fgColor),
                  ),
                ),
                if (icon != null) ...[
                  const SizedBox(width: AppTheme.gutterSm),
                  if (mirrorIconInRtl &&
                      Directionality.of(context) == TextDirection.rtl)
                    Transform.flip(
                      flipX: true,
                      child: Icon(icon, size: 18, color: fgColor),
                    )
                  else
                    Icon(icon, size: 18, color: fgColor),
                ],
              ],
            ),
    );

    return button;
  }
}
