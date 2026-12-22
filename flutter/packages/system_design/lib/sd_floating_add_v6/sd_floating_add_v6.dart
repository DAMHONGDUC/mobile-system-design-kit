import 'package:material_ui/material_ui.dart';

import '../sd_dimension_v6/sd_dimension_v6.dart';
import '../sd_floating_button_v6/sd_floating_button_v6.dart';
import '../sd_glyph_v6/sd_glyph_v6.dart';

/// A screen's body with its add button floating over it: the one place an add button sits (owner's rule).
/// The body runs to the screen's bottom edge and leaves [SdFloatingButtonV6.clearance] at its end.
class SdFloatingAddV6 extends StatelessWidget {
  const SdFloatingAddV6({super.key, required this.label, required this.onAdd, required this.child, this.overBar = false});

  /// What the plus adds, read out by a screen reader.
  final String label;

  /// Null leaves the button out.
  final VoidCallback? onAdd;

  /// On a tab the button sits above the tab bar.
  final bool overBar;
  final Widget child;

  @override
  Widget build(BuildContext context) => Stack(
    children: <Widget>[
      Positioned.fill(child: child),
      if (onAdd case final VoidCallback add)
        Positioned(
          right: SdDimensionV6.gutter,
          bottom: SdFloatingButtonV6.bottom(context, overBar: overBar),
          child: SdFloatingButtonV6(icon: SdGlyphV6.add, label: label, onTap: add),
        ),
    ],
  );
}
