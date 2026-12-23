import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

import '../../surfaces/sd_glyph/sd_glyph.dart';
import '../sd_floating_button/sd_floating_button.dart';

/// A screen's body with its add button floating over it: the one place an add button sits (owner's rule).
/// The body runs to the screen's bottom edge and leaves [SDFloatingButton.clearance] at its end.
class SDFloatingAdd extends StatelessWidget {
  const SDFloatingAdd({super.key, required this.label, required this.onAdd, required this.child, this.overBar = false});

  /// What the plus adds, read out by a screen reader.
  final String label;

  /// Null leaves the button out.
  final VoidCallback? onAdd;

  /// On a tab the button sits above the tab bar.
  final bool overBar;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: <Widget>[
        Positioned.fill(child: child),
        if (onAdd case final VoidCallback add)
          Positioned(
            right: SDDimension.gutter,
            bottom: SDFloatingButton.bottom(context, overBar: overBar),
            child: SDFloatingButton(icon: SDGlyph.add, label: label, onTap: add),
          ),
      ],
    );
  }
}
