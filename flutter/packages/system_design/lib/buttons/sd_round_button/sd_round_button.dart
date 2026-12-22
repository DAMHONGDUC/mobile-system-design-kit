import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

import '../../surfaces/sd_glass/sd_glass.dart';
import '../../surfaces/sd_icon/sd_icon.dart';

/// 40 round surface button, flat like a card: back, close, search in the designs. The tap area is 44.
class SDRoundButton extends StatelessWidget {
  const SDRoundButton({super.key, required this.icon, required this.label, required this.onTap, this.badge = 0, this.iconColor});

  final IconData icon;
  final String label;
  /// Null dims the button and stops the tap, such as while the page saves.
  final VoidCallback? onTap;

  /// A count worn on the button's top-right corner; 0 shows none, above 9 reads "9+".
  final int badge;

  /// The icon's colour, such as red for Delete; null is the ink.
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    final SDTheme theme = context.sdTheme;

    return Semantics(
      button: true,
      enabled: onTap != null,
      label: label,
      excludeSemantics: true,
      onTap: onTap,
      child: Opacity(
        opacity: onTap == null ? SDTheme.disabledOpacity : 1,
        child: InkResponse(
          onTap: onTap,
          radius: SDDimension.touchTarget / 2,
          child: SizedBox.square(
            dimension: SDDimension.touchTarget,
            child: Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: <Widget>[
                Center(
              child: context.sdLook.glass
                  ? SDGlass(
                      borderRadius: BorderRadius.circular(SDDimension.rowIcon / 2),
                      shine: false,
                      child: SizedBox.square(
                        dimension: SDDimension.rowIcon,
                        child: Center(child: SDIcon(icon, size: SDIconSize.small, color: iconColor)),
                      ),
                    )
                  : Container(
                      width: SDDimension.rowIcon,
                      height: SDDimension.rowIcon,
                      decoration: BoxDecoration(
                        color: theme.surface,
                        shape: BoxShape.circle,
                        border: theme.surface == theme.background ? Border.all(color: theme.line, width: SDDimension.hairline) : null,
                      ),
                      child: Center(child: SDIcon(icon, size: SDIconSize.small, color: iconColor)),
                    ),
                ),
                if (badge > 0)
                  Positioned(
                    top: SDSpacingConstant.h2,
                    right: SDSpacingConstant.w2,
                    child: _CountBadge(count: badge),
                  ),
              ],
            ),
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
    final SDTheme theme = context.sdTheme;
    final double size = SDSpacingConstant.w16;

    return Container(
      constraints: BoxConstraints(minWidth: size, minHeight: size),
      padding: EdgeInsets.symmetric(horizontal: SDSpacingConstant.w4),
      decoration: BoxDecoration(color: theme.danger, borderRadius: BorderRadius.circular(SDSpacingConstant.r999), border: Border.all(color: theme.background, width: SDSpacingConstant.h2 / 2)),
      alignment: Alignment.center,
      child: Text(count > 9 ? '9+' : '$count', style: SDTextStyle.captionStrong(theme).copyWith(color: theme.onPrimary, fontSize: SDSpacingConstant.sp10, height: 1)),
    );
  }
}
