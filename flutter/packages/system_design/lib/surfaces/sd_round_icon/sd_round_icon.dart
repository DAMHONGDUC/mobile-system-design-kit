import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

import '../sd_icon/sd_icon.dart';

/// An icon in a soft primary circle: the lead of a row or panel, or the one icon a page is about.
class SDRoundIcon extends StatelessWidget {
  const SDRoundIcon(this.icon, {super.key, this.size = SDIconSize.small, this.color});

  final IconData icon;
  final SDIconSize size;

  /// The thing's own colour, such as a category's, over a wash of it; null is the primary.
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final SDTheme theme = context.sdTheme;
    final double side = size == SDIconSize.hero ? SDDimension.heroCircle : SDDimension.rowIcon;

    return Container(
      width: side,
      height: side,
      decoration: BoxDecoration(color: color?.withValues(alpha: SDTheme.washOpacity) ?? theme.accentSoft, shape: BoxShape.circle),
      child: Center(child: SDIcon(icon, size: size, color: color ?? theme.primary)),
    );
  }
}
