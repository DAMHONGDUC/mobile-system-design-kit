import 'package:flutter/rendering.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

/// A sliver that keeps [child], a list's switch, on top while the rows scroll under it.
/// A hairline shows under it once something is under it.
class SDPinnedSwitch extends StatelessWidget {
  const SDPinnedSwitch({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final SDTheme theme = context.sdTheme;

    return SliverLayoutBuilder(
      builder: (BuildContext _, SliverConstraints scroll) {
        return PinnedHeaderSliver(
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: theme.background,
              border: Border(bottom: BorderSide(color: scroll.scrollOffset > 0 ? theme.line : theme.background, width: SDDimension.hairline)),
            ),
            child: Padding(padding: EdgeInsets.symmetric(horizontal: SDDimension.gutter, vertical: SDSpacingConstant.h8), child: child),
          ),
        );
      },
    );
  }
}
