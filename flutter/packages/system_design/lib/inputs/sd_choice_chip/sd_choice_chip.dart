import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

import '../../surfaces/sd_glyph/sd_glyph.dart';
import '../../surfaces/sd_icon/sd_icon.dart';

/// A pill that toggles on its own, for multi-select choices; the check icon marks it on.
class SDChoiceChip extends StatelessWidget {
  const SDChoiceChip({super.key, required this.label, required this.selected, required this.onTap, this.leading, this.fill = false, this.opensSheet = false});

  final String label;

  /// Takes the width it is given and centres its content in tighter padding: for equal chips across a row, where the
  /// check a picked chip gains must not change the row.
  final bool fill;

  /// The options are in a sheet: a chevron stands at the end, and no check at the start.
  final bool opensSheet;

  /// Drawn before the label, such as a wallet's logo.
  final Widget? leading;
  final bool selected;
  final VoidCallback onTap;

  void _pick() {
    SDMotion.selection();
    onTap();
  }

  @override
  Widget build(BuildContext context) {
    final SDTheme theme = context.sdTheme;

    return Semantics(
      button: true,
      selected: selected,
      label: label,
      excludeSemantics: true,
      onTap: _pick,
      child: Material(
        color: selected ? theme.accentSoft : theme.chip,
        shape: StadiumBorder(side: BorderSide(color: selected ? theme.primary : Colors.transparent)),
        child: InkWell(
          customBorder: const StadiumBorder(),
          onTap: _pick,
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: SDDimension.touchTarget),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: fill ? SDSpacingConstant.w8 : SDSpacingConstant.w16),
              child: Row(
                mainAxisSize: fill ? MainAxisSize.max : MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  if (selected && !opensSheet) ...<Widget>[SDIcon(SDGlyph.check, size: SDIconSize.small, color: theme.primary), SizedBox(width: SDSpacingConstant.w4)],
                  if (leading case final Widget mark) ...<Widget>[mark, SizedBox(width: SDSpacingConstant.w8)],
                  // A filled chip shrinks a label that cannot fit (large text sizes) instead of wrapping the row.
                  if (fill)
                    Flexible(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(label, maxLines: 1, style: SDTextStyle.captionStrong(theme).copyWith(color: selected ? theme.ink : theme.muted)),
                      ),
                    )
                  else
                    Text(label, style: SDTextStyle.captionStrong(theme).copyWith(color: selected ? theme.ink : theme.muted)),
                  if (opensSheet) ...<Widget>[SizedBox(width: SDSpacingConstant.w4), SDIcon(SDGlyph.expand, size: SDIconSize.small, color: selected ? theme.primary : theme.muted)],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
