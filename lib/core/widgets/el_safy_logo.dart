import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

/// Brand logo widget rendering `assets/images/el-safy-logo.png`.
class ElSafyLogo extends StatelessWidget {
  const ElSafyLogo({
    super.key,
    this.size = 40,
    this.borderRadius = AppTheme.radiusDefault,
  });

  final double size;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: Image.asset(
        'assets/images/el-safy-logo.png',
        width: size,
        height: size,
        fit: BoxFit.cover,
      ),
    );
  }
}
