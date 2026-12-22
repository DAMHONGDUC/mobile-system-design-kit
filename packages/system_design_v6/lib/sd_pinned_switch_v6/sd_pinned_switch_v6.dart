import 'package:flutter/rendering.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_design_core/core.dart';

import '../sd_dimension_v6/sd_dimension_v6.dart';
import '../sd_theme_v6/sd_theme_v6.dart';

/// A sliver that keeps [child], a list's switch, on top while the rows scroll under it.
/// A hairline shows under it once something is under it.
class SdPinnedSwitchV6 extends StatelessWidget {
  const SdPinnedSwitchV6({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final SdThemeV6 theme = context.sdTheme6;

    return SliverLayoutBuilder(
      builder: (BuildContext _, SliverConstraints scroll) => PinnedHeaderSliver(
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: theme.background,
            border: Border(bottom: BorderSide(color: scroll.scrollOffset > 0 ? theme.line : theme.background, width: SdDimensionV6.hairline)),
          ),
          child: Padding(padding: EdgeInsets.symmetric(horizontal: SdDimensionV6.gutter, vertical: SdSpacingConstant.h8), child: child),
        ),
      ),
    );
  }
}
