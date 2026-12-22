import 'package:material_ui/material_ui.dart';
import 'package:system_design_core/core.dart';

import '../sd_dimension_v6/sd_dimension_v6.dart';
import '../sd_glyph_v6/sd_glyph_v6.dart';
import '../sd_icon_v6/sd_icon_v6.dart';
import '../sd_motion_v6/sd_motion_v6.dart';
import '../sd_text_style_v6/sd_text_style_v6.dart';
import '../sd_theme_v6/sd_theme_v6.dart';

/// A pill that toggles on its own, for multi-select choices; the check icon marks it on.
class SdChoiceChipV6 extends StatelessWidget {
  const SdChoiceChipV6({super.key, required this.label, required this.selected, required this.onTap, this.leading, this.fill = false});

  final String label;

  /// Takes the width it is given and centres its content in tighter padding: for equal chips across a row, where the
  /// check a picked chip gains must not change the row.
  final bool fill;

  /// Drawn before the label, such as a wallet's logo.
  final Widget? leading;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final SdThemeV6 theme = context.sdTheme6;

    return Semantics(
      button: true,
      selected: selected,
      label: label,
      excludeSemantics: true,
      child: Material(
        color: selected ? theme.accentSoft : theme.chip,
        shape: StadiumBorder(side: BorderSide(color: selected ? theme.primary : Colors.transparent)),
        child: InkWell(
          customBorder: const StadiumBorder(),
          onTap: () {
            SdMotionV6.selection();
            onTap();
          },
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: SdDimensionV6.touchTarget),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: fill ? SdSpacingConstant.w8 : SdSpacingConstant.w16),
              child: Row(
                mainAxisSize: fill ? MainAxisSize.max : MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  if (selected) ...<Widget>[SdIconV6(SdGlyphV6.check, size: SdIconSizeV6.small, color: theme.primary), SizedBox(width: SdSpacingConstant.w4)],
                  if (leading case final Widget mark) ...<Widget>[mark, SizedBox(width: SdSpacingConstant.w8)],
                  // A filled chip shrinks a label that cannot fit (large text sizes) instead of wrapping the row.
                  if (fill)
                    Flexible(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(label, maxLines: 1, style: SdTextStyleV6.captionStrong(theme).copyWith(color: selected ? theme.ink : theme.muted)),
                      ),
                    )
                  else
                    Text(label, style: SdTextStyleV6.captionStrong(theme).copyWith(color: selected ? theme.ink : theme.muted)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
