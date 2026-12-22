import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

import '../../surfaces/sd_icon/sd_icon.dart';
import '../sd_glass_action_button/sd_glass_action_button.dart';

/// The round action floating at a screen's bottom right, above the tab bar if there is one; the bar's scan button look.
/// A hairline instead of a shadow: nothing hovers (owner's rule).
class SDFloatingButton extends StatelessWidget {
  const SDFloatingButton({super.key, required this.icon, required this.label, required this.onTap});

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  /// From the screen's bottom edge to the button's: past the home indicator and, on a tab, the bar, then a small gap.
  static double bottom(BuildContext context, {bool overBar = true}) =>
      MediaQueryData.fromView(View.of(context)).viewPadding.bottom + (overBar ? SDDimension.navHeight : 0) + SDSpacingConstant.h12;

  /// What a list under the button leaves at its end, so its last row scrolls clear of it.
  static double clearance(BuildContext context, {bool overBar = true}) => bottom(context, overBar: overBar) + SDDimension.navAddButton + SDSpacingConstant.h24;

  @override
  Widget build(BuildContext context) {
    if (context.sdLook.glass) return SDGlassActionButton(icon: icon, label: label, onTap: onTap);
    final SDTheme theme = context.sdTheme;

    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: SDDimension.navAddButton,
          height: SDDimension.navAddButton,
          decoration: BoxDecoration(
            color: theme.primary,
            shape: BoxShape.circle,
            border: Border.all(color: theme.line, width: SDDimension.hairline),
          ),
          child: Center(child: SDIcon(icon, color: theme.onPrimary)),
        ),
      ),
    );
  }
}
