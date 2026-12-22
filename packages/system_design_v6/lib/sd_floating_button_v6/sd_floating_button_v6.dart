import 'package:material_ui/material_ui.dart';
import 'package:system_design_core/core.dart';

import '../sd_dimension_v6/sd_dimension_v6.dart';
import '../sd_glass_action_button_v6/sd_glass_action_button_v6.dart';
import '../sd_icon_v6/sd_icon_v6.dart';
import '../sd_look_v6/sd_look_v6.dart';
import '../sd_theme_v6/sd_theme_v6.dart';

/// The round action floating at a screen's bottom right, above the tab bar if there is one; the bar's scan button look.
/// A hairline instead of a shadow: nothing hovers (owner's rule).
class SdFloatingButtonV6 extends StatelessWidget {
  const SdFloatingButtonV6({super.key, required this.icon, required this.label, required this.onTap});

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  /// From the screen's bottom edge to the button's: past the home indicator and, on a tab, the bar, then a small gap.
  static double bottom(BuildContext context, {bool overBar = true}) =>
      MediaQueryData.fromView(View.of(context)).viewPadding.bottom + (overBar ? SdDimensionV6.navHeight : 0) + SdSpacingConstant.h12;

  /// What a list under the button leaves at its end, so its last row scrolls clear of it.
  static double clearance(BuildContext context, {bool overBar = true}) => bottom(context, overBar: overBar) + SdDimensionV6.navAddButton + SdSpacingConstant.h24;

  @override
  Widget build(BuildContext context) {
    if (context.sdLook6.glass) return SdGlassActionButtonV6(icon: icon, label: label, onTap: onTap);
    final SdThemeV6 theme = context.sdTheme6;

    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: SdDimensionV6.navAddButton,
          height: SdDimensionV6.navAddButton,
          decoration: BoxDecoration(
            color: theme.primary,
            shape: BoxShape.circle,
            border: Border.all(color: theme.line, width: SdDimensionV6.hairline),
          ),
          child: Center(child: SdIconV6(icon, color: theme.onPrimary)),
        ),
      ),
    );
  }
}
