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
  const SDButton({super.key, required this.label, required this.onPressed, this.variant = SDButtonVariant.primary, this.icon, this.leading, this.size = SDButtonSize.regular, this.busy = false});

  final String label;
  final VoidCallback? onPressed;
  final SDButtonVariant variant;
  final IconData? icon;

  /// A mark held at the start edge; the button then fills the width and the label stays centred.
  /// Its [IconTheme] has the label's colour.
  final Widget? leading;
  final SDButtonSize size;

  /// Its work is running: a ring stands where the icon or the mark was, and a second tap does nothing.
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
    final Widget? mark = leading;
    final SDIconSize iconSize = small ? SDIconSize.small : SDIconSize.medium;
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
              mainAxisSize: mark == null ? MainAxisSize.min : MainAxisSize.max,
              children: <Widget>[
                if (busy && mark == null)
                  // The ring stands in the icon's own box, so the button keeps its width while it waits.
                  ...<Widget>[
                    SizedBox.square(dimension: icon == null ? null : iconSize.dimension, child: Center(widthFactor: 1, child: SDLoading(color: foreground))),
                    SizedBox(width: SDSpacingConstant.w8),
                  ]
                else if (icon case final IconData glyph)
                  ...<Widget>[SDIcon(glyph, size: iconSize, color: foreground), SizedBox(width: SDSpacingConstant.w8)],
                if (mark != null) ...<Widget>[
                  SizedBox.square(
                    dimension: SDDimension.socialLogo,
                    child: busy ? SDLoading(color: foreground) : IconTheme.merge(data: IconThemeData(color: foreground), child: mark),
                  ),
                  SizedBox(width: SDSpacingConstant.w8),
                ],
                // Long labels and large text sizes shorten the label instead of overflowing the pill.
                Flexible(
                  fit: mark == null ? FlexFit.loose : FlexFit.tight,
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: mark == null ? null : TextAlign.center,
                    style: (small ? SDTextStyle.captionStrong(theme) : SDTextStyle.bodyStrong(theme)).copyWith(color: foreground),
                  ),
                ),
                // The mark's own width again, so the label's centre is the button's.
                if (mark != null) SizedBox(width: SDSpacingConstant.w8 + SDDimension.socialLogo),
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
