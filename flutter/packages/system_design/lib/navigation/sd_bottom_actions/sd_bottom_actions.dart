import 'dart:math' as math;

import 'package:flutter/rendering.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

part 'sd_bottom_actions_keyboard.dart';
part 'sd_bottom_actions_row.dart';

/// A screen's buttons pinned under its scrolling body, [SDDimension.bottomEdge] above the safe area, [SDDimension.actionGap] apart.
/// Last child of a Column with an Expanded body; stays behind the keyboard on a screen, rises with it in a sheet ([inset] off).
class SDBottomActions extends StatelessWidget {
  const SDBottomActions({super.key, required this.actions, this.above = const <Widget>[], this.footer, this.inset = true});

  /// The main row, primary action last.
  final List<Widget> actions;

  /// An optional row over the main one, for a second group of actions.
  final List<Widget> above;

  /// A caption under the buttons, such as where an exported file can go.
  final String? footer;

  /// Off inside a sheet, which already pads its sides and bottom.
  final bool inset;

  @override
  Widget build(BuildContext context) {
    final SDTheme theme = context.sdTheme;
    final String? note = footer;

    final Widget bar = SafeArea(
      top: false,
      child: Padding(
        padding: inset ? EdgeInsets.fromLTRB(SDDimension.gutter, SDSpacingConstant.h8, SDDimension.gutter, SDDimension.bottomEdge) : EdgeInsets.only(top: SDSpacingConstant.h16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            if (above.isNotEmpty) ...<Widget>[_ActionRow(children: above), SizedBox(height: SDDimension.actionGap)],
            _ActionRow(children: actions),
            if (note != null) ...<Widget>[
              SizedBox(height: SDSpacingConstant.h8),
              Text(note, textAlign: TextAlign.center, style: SDTextStyle.caption(theme)),
            ],
          ],
        ),
      ),
    );

    return inset ? _BehindKeyboard(child: bar) : bar;
  }
}
