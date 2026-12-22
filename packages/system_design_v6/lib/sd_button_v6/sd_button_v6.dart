import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_design_core/core.dart';

import '../sd_dimension_v6/sd_dimension_v6.dart';
import '../sd_glass_v6/sd_glass_v6.dart';
import '../sd_icon_v6/sd_icon_v6.dart';
import '../sd_look_v6/sd_look_v6.dart';
import '../sd_text_style_v6/sd_text_style_v6.dart';
import '../sd_theme_v6/sd_theme_v6.dart';

/// Owner's rule: the main action is filled, a side action is outlined, a delete is filled red.
enum SdButtonVariantV6 { primary, secondary, danger }

/// The one labelled button; the look is the [variant], size and padding are the same for all.
class SdButtonV6 extends StatelessWidget {
  const SdButtonV6({super.key, required this.label, required this.onPressed, this.variant = SdButtonVariantV6.primary, this.icon, this.logo});

  final String label;
  final VoidCallback? onPressed;
  final SdButtonVariantV6 variant;
  final IconData? icon;

  /// An SVG asset in place of [icon], for a button that names another company. `currentColor` in it is the label's colour.
  final String? logo;

  @override
  Widget build(BuildContext context) {
    final SdThemeV6 theme = context.sdTheme6;
    final bool enabled = onPressed != null;
    // Fill (null: none), label colour, outline (null: none).
    final (Color? fill, Color foreground, Color? outline) = switch (variant) {
      SdButtonVariantV6.primary => (theme.primary, theme.onPrimary, null),
      SdButtonVariantV6.secondary => (null, theme.primary, theme.primary),
      // A delete is outlined in red, never filled: it reads as a warning without taking over the row.
      SdButtonVariantV6.danger => (null, theme.danger, theme.danger),
    };
    final StadiumBorder shape = StadiumBorder(side: outline == null ? BorderSide.none : BorderSide(color: outline, width: SdDimensionV6.stroke));
    // Liquid Glass: the button becomes glass, a filled one tinted with its colour.
    final bool glass = context.sdLook6.glass;
    final Widget button = Material(
      color: glass ? Colors.transparent : (fill ?? Colors.transparent),
      shape: shape,
      child: InkWell(
        customBorder: shape,
        onTap: onPressed,
        child: SizedBox(
          height: SdDimensionV6.buttonHeight,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: SdSpacingConstant.w20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                if (icon case final IconData glyph) ...<Widget>[SdIconV6(glyph, color: foreground), SizedBox(width: SdSpacingConstant.w8)],
                if (logo case final String asset) ...<Widget>[
                  SvgPicture.asset(asset, width: SdIconSizeV6.medium.dimension, height: SdIconSizeV6.medium.dimension, theme: SvgTheme(currentColor: foreground)),
                  SizedBox(width: SdSpacingConstant.w8),
                ],
                // Long labels and large text sizes shorten the label instead of overflowing the pill.
                Flexible(
                  child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis, style: SdTextStyleV6.bodyStrong(theme).copyWith(color: foreground)),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    return Opacity(
      opacity: enabled ? 1 : 0.4,
      child: glass ? SdGlassV6(borderRadius: BorderRadius.circular(SdSpacingConstant.r999), tint: fill, shine: false, child: button) : button,
    );
  }
}
