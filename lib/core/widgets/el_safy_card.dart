import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

/// Tonal surface container card matching `design/components/card.html`.
class ElSafyCard extends StatelessWidget {
  const ElSafyCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(AppTheme.gutterLg),
    this.onTap,
    this.backgroundColor,
    this.borderColor,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final Color? backgroundColor;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppTheme.radiusCard),
      side: BorderSide(color: borderColor ?? scheme.outlineVariant),
    );

    final content = Padding(padding: padding, child: child);

    return Material(
      color: backgroundColor ?? scheme.surfaceContainer,
      shape: shape,
      clipBehavior: Clip.antiAlias,
      child: onTap != null ? InkWell(onTap: onTap, child: content) : content,
    );
  }
}
