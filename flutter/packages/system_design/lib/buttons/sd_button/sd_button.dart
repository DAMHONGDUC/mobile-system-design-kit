import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

import '../../feedback/sd_loading/sd_loading.dart';
import '../../surfaces/sd_glass/sd_glass.dart';
import '../../surfaces/sd_icon/sd_icon.dart';

/// Owner's rule: the main action is filled, a side action is outlined, a delete is filled red.
enum SDButtonVariant { primary, secondary, danger }

/// [small] is for a button inside a card, row or header; a screen's own actions stay [regular].
enum SDButtonSize { regular, small }

/// The one labelled button; the look is the [variant].
class SDButton extends StatelessWidget {
  const SDButton({super.key, required this.label, required this.onPressed, this.variant = SDButtonVariant.primary, this.icon, this.logo, this.size = SDButtonSize.regular, this.busy = false});

  final String label;
  final VoidCallback? onPressed;
  final SDButtonVariant variant;
  final IconData? icon;

  /// An SVG asset in place of [icon], for a button that names another company. `currentColor` in it is the label's colour.
  final String? logo;
  final SDButtonSize size;

  /// Its work is running: a ring stands where the icon was, and a second tap does nothing.
  final bool busy;

  @override
  Widget build(BuildContext context) {
    final SDTheme theme = context.sdTheme;
    final bool enabled = onPressed != null && !busy;
    final bool small = size == SDButtonSize.small;
    // Fill (null: none), label colour, outline (null: none).
    final (Color? fill, Color foreground, Color? outline) = switch (variant) {
      SDButtonVariant.primary => (theme.primary, theme.onPrimary, null),
      SDButtonVariant.secondary => (null, theme.primary, theme.primary),
      // A delete is outlined in red, never filled: it reads as a warning without taking over the row.
      SDButtonVariant.danger => (null, theme.danger, theme.danger),
    };
    final StadiumBorder shape = StadiumBorder(side: outline == null ? BorderSide.none : BorderSide(color: outline, width: SDDimension.stroke));
    // Liquid Glass: the button becomes glass, a filled one tinted with its colour.
    final bool glass = context.sdLook.glass;
    final Widget button = Material(
      color: glass ? Colors.transparent : (fill ?? Colors.transparent),
      shape: shape,
      child: InkWell(
        customBorder: shape,
        onTap: busy ? null : onPressed,
        child: SizedBox(
          height: small ? SDDimension.touchTarget : SDDimension.buttonHeight,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: small ? SDSpacingConstant.w16 : SDSpacingConstant.w20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                if (busy)
                  ...<Widget>[SDLoading(color: foreground), SizedBox(width: SDSpacingConstant.w8)]
                else if (icon case final IconData glyph)
                  ...<Widget>[SDIcon(glyph, size: small ? SDIconSize.small : SDIconSize.medium, color: foreground), SizedBox(width: SDSpacingConstant.w8)]
                else if (logo case final String asset) ...<Widget>[
                  SvgPicture.asset(asset, width: SDIconSize.medium.dimension, height: SDIconSize.medium.dimension, theme: SvgTheme(currentColor: foreground)),
                  SizedBox(width: SDSpacingConstant.w8),
                ],
                // Long labels and large text sizes shorten the label instead of overflowing the pill.
                Flexible(
                  child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis, style: (small ? SDTextStyle.captionStrong(theme) : SDTextStyle.bodyStrong(theme)).copyWith(color: foreground)),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    return Semantics(
      container: true,
      button: true,
      enabled: enabled,
      child: Opacity(
        opacity: enabled || busy ? 1 : 0.4,
        child: glass ? SDGlass(borderRadius: BorderRadius.circular(SDSpacingConstant.r999), tint: fill, shine: false, child: button) : button,
      ),
    );
  }
}
