import 'package:material_ui/material_ui.dart';

import '../sd_dimension_v6/sd_dimension_v6.dart';
import '../sd_glass_v6/sd_glass_v6.dart';
import '../sd_icon_v6/sd_icon_v6.dart';
import '../sd_theme_v6/sd_theme_v6.dart';

/// A round glass button tinted with the brand colour: the scan action in the middle of the bar.
class SdGlassActionButtonV6 extends StatelessWidget {
  const SdGlassActionButtonV6({super.key, required this.icon, required this.label, required this.onTap});

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final SdThemeV6 theme = context.sdTheme6;

    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: onTap,
        child: SdGlassV6(
          borderRadius: BorderRadius.circular(SdDimensionV6.navAddButton / 2),
          tint: theme.glassProminent,
          shine: false,
          child: SizedBox.square(
            dimension: SdDimensionV6.navAddButton,
            child: Center(child: SdIconV6(icon, color: theme.onPrimary)),
          ),
        ),
      ),
    );
  }
}
