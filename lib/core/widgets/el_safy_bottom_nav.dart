import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

/// Destination item for [ElSafyBottomNav].
class ElSafyNavItem {
  const ElSafyNavItem({
    required this.icon,
    required this.label,
  });

  final IconData icon;
  final String label;
}

/// Stitch-matched bottom navigation bar: `surfaceContainerLow`, 1px top border,
/// 20px Material Symbols icon (`fill: 1` when active), 4px gap, `labelSmall` text.
class ElSafyBottomNav extends StatelessWidget {
  const ElSafyBottomNav({
    super.key,
    required this.currentIndex,
    required this.items,
    required this.onTap,
  });

  final int currentIndex;
  final List<ElSafyNavItem> items;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final labelStyle = Theme.of(context).textTheme.labelSmall;

    return Container(
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLow,
        border: Border(top: BorderSide(color: scheme.outlineVariant)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppTheme.gutterSm,
            vertical: AppTheme.gutterXs,
          ),
          child: Row(
            children: [
              for (var i = 0; i < items.length; i++)
                Expanded(
                  child: InkWell(
                    borderRadius: BorderRadius.circular(AppTheme.radiusDefault),
                    onTap: () => onTap(i),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: AppTheme.gutterXs,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            items[i].icon,
                            size: 20,
                            fill: i == currentIndex ? 1 : 0,
                            color: i == currentIndex
                                ? scheme.primary
                                : scheme.onSurfaceVariant,
                          ),
                          const SizedBox(height: AppTheme.gutterXs),
                          Text(
                            items[i].label,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: labelStyle?.copyWith(
                              color: i == currentIndex
                                  ? scheme.primary
                                  : scheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
