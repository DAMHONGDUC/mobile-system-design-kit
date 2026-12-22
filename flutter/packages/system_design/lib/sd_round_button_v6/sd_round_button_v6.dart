import 'package:material_ui/material_ui.dart';
import 'package:system_design_core/core.dart';

import '../sd_dimension_v6/sd_dimension_v6.dart';
import '../sd_glass_v6/sd_glass_v6.dart';
import '../sd_icon_v6/sd_icon_v6.dart';
import '../sd_look_v6/sd_look_v6.dart';
import '../sd_text_style_v6/sd_text_style_v6.dart';
import '../sd_theme_v6/sd_theme_v6.dart';

/// 40 round surface button, flat like a card: back, close, search in the designs. The tap area is 44.
class SdRoundButtonV6 extends StatelessWidget {
  const SdRoundButtonV6({super.key, required this.icon, required this.label, required this.onTap, this.badge = 0, this.iconColor});

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  /// A count worn on the button's top-right corner; 0 shows none, above 9 reads "9+".
  final int badge;

  /// The icon's colour, such as red for Delete; null is the ink.
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    final SdThemeV6 theme = context.sdTheme6;

    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      child: InkResponse(
        onTap: onTap,
        radius: SdDimensionV6.touchTarget / 2,
        child: SizedBox.square(
          dimension: SdDimensionV6.touchTarget,
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: <Widget>[
              Center(
            child: context.sdLook6.glass
                ? SdGlassV6(
                    borderRadius: BorderRadius.circular(SdDimensionV6.rowIcon / 2),
                    shine: false,
                    child: SizedBox.square(
                      dimension: SdDimensionV6.rowIcon,
                      child: Center(child: SdIconV6(icon, size: SdIconSizeV6.small, color: iconColor)),
                    ),
                  )
                : Container(
                    width: SdDimensionV6.rowIcon,
                    height: SdDimensionV6.rowIcon,
                    decoration: BoxDecoration(
                      color: theme.surface,
                      shape: BoxShape.circle,
                      border: theme.surface == theme.background ? Border.all(color: theme.line, width: SdDimensionV6.hairline) : null,
                    ),
                    child: Center(child: SdIconV6(icon, size: SdIconSizeV6.small, color: iconColor)),
                  ),
              ),
              if (badge > 0)
                Positioned(
                  top: SdSpacingConstant.h2,
                  right: SdSpacingConstant.w2,
                  child: _CountBadge(count: badge),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The small red count on a round button.
class _CountBadge extends StatelessWidget {
  const _CountBadge({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    final SdThemeV6 theme = context.sdTheme6;
    final double size = SdSpacingConstant.w16;

    return Container(
      constraints: BoxConstraints(minWidth: size, minHeight: size),
      padding: EdgeInsets.symmetric(horizontal: SdSpacingConstant.w4),
      decoration: BoxDecoration(color: theme.danger, borderRadius: BorderRadius.circular(SdSpacingConstant.r999), border: Border.all(color: theme.background, width: SdSpacingConstant.h2 / 2)),
      alignment: Alignment.center,
      child: Text(count > 9 ? '9+' : '$count', style: SdTextStyleV6.captionStrong(theme).copyWith(color: theme.onPrimary, fontSize: SdSpacingConstant.sp10, height: 1)),
    );
  }
}
