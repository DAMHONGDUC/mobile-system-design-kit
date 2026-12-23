import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

import '../../surfaces/sd_glass/sd_glass.dart';
import '../../surfaces/sd_icon/sd_icon.dart';

/// A round glass button tinted with the brand colour: the scan action in the middle of the bar.
class SDGlassActionButton extends StatelessWidget {
  const SDGlassActionButton({super.key, required this.icon, required this.label, required this.onTap});

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final SDTheme theme = context.sdTheme;

    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        onTap: onTap,
        child: SDGlass(
          borderRadius: BorderRadius.circular(SDDimension.navAddButton / 2),
          tint: theme.glassProminent,
          shine: false,
          child: SizedBox.square(
            dimension: SDDimension.navAddButton,
            child: Center(child: SDIcon(icon, color: theme.onPrimary)),
          ),
        ),
      ),
    );
  }
}
