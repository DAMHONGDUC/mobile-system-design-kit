import 'dart:math' as math;

import 'package:flutter/rendering.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_design_core/core.dart';

import '../sd_dimension_v6/sd_dimension_v6.dart';
import '../sd_text_style_v6/sd_text_style_v6.dart';
import '../sd_theme_v6/sd_theme_v6.dart';

part 'sd_bottom_actions_v6_keyboard.dart';
part 'sd_bottom_actions_v6_row.dart';

/// A screen's buttons pinned under its scrolling body, [SdDimensionV6.bottomEdge] above the safe area, [SdDimensionV6.actionGap] apart.
/// Last child of a Column with an Expanded body; stays behind the keyboard on a screen, rises with it in a sheet ([inset] off).
class SdBottomActionsV6 extends StatelessWidget {
  const SdBottomActionsV6({super.key, required this.actions, this.above = const <Widget>[], this.footer, this.inset = true});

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
    final SdThemeV6 theme = context.sdTheme6;
    final String? note = footer;

    final Widget bar = SafeArea(
      top: false,
      child: Padding(
        padding: inset ? EdgeInsets.fromLTRB(SdDimensionV6.gutter, SdSpacingConstant.h8, SdDimensionV6.gutter, SdDimensionV6.bottomEdge) : EdgeInsets.only(top: SdSpacingConstant.h16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            if (above.isNotEmpty) ...<Widget>[_ActionRow(children: above), SizedBox(height: SdDimensionV6.actionGap)],
            _ActionRow(children: actions),
            if (note != null) ...<Widget>[
              SizedBox(height: SdSpacingConstant.h8),
              Text(note, textAlign: TextAlign.center, style: SdTextStyleV6.caption(theme)),
            ],
          ],
        ),
      ),
    );

    return inset ? _BehindKeyboard(child: bar) : bar;
  }
}
