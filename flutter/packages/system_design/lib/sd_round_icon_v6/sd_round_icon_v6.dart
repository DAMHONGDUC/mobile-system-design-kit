import 'package:material_ui/material_ui.dart';

import '../sd_dimension_v6/sd_dimension_v6.dart';
import '../sd_icon_v6/sd_icon_v6.dart';
import '../sd_theme_v6/sd_theme_v6.dart';

/// An icon in a soft primary circle: the lead of a row or panel, or the one icon a page is about.
class SdRoundIconV6 extends StatelessWidget {
  const SdRoundIconV6(this.icon, {super.key, this.size = SdIconSizeV6.small});

  final IconData icon;
  final SdIconSizeV6 size;

  @override
  Widget build(BuildContext context) {
    final SdThemeV6 theme = context.sdTheme6;
    final double side = size == SdIconSizeV6.hero ? SdDimensionV6.heroCircle : SdDimensionV6.rowIcon;

    return Container(
      width: side,
      height: side,
      decoration: BoxDecoration(color: theme.accentSoft, shape: BoxShape.circle),
      child: Center(child: SdIconV6(icon, size: size, color: theme.primary)),
    );
  }
}
