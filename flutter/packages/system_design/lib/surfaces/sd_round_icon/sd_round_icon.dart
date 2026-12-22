import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

import '../sd_icon/sd_icon.dart';

/// An icon in a soft primary circle: the lead of a row or panel, or the one icon a page is about.
class SDRoundIcon extends StatelessWidget {
  const SDRoundIcon(this.icon, {super.key, this.size = SDIconSize.small});

  final IconData icon;
  final SDIconSize size;

  @override
  Widget build(BuildContext context) {
    final SDTheme theme = context.sdTheme;
    final double side = size == SDIconSize.hero ? SDDimension.heroCircle : SDDimension.rowIcon;

    return Container(
      width: side,
      height: side,
      decoration: BoxDecoration(color: theme.accentSoft, shape: BoxShape.circle),
      child: Center(child: SDIcon(icon, size: size, color: theme.primary)),
    );
  }
}
