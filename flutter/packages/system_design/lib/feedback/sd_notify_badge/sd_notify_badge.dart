import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

import '../../surfaces/sd_glyph/sd_glyph.dart';
import '../../surfaces/sd_icon/sd_icon.dart';

/// A row's leading icon with a small bell in its corner: notifications on (primary) or off (muted, struck).
/// Read out as words, so the state never rests on colour alone.
class SDNotifyBadge extends StatelessWidget {
  const SDNotifyBadge({super.key, required this.on, required this.label, required this.child});

  final bool on;

  /// The state in words, such as "Notifications on".
  final String label;

  /// The leading icon: a category circle, the budget ring.
  final Widget child;

  /// How far the bell hangs past the icon's edge.
  static double get overhang => SDSpacingConstant.w4;

  @override
  Widget build(BuildContext context) {
    final SDTheme theme = context.sdTheme;

    return Stack(
      clipBehavior: Clip.none,
      children: <Widget>[
        child,
        Positioned(
          right: -overhang,
          bottom: -overhang,
          // A ring of the card colour cuts the bell out of the icon under it.
          child: DecoratedBox(
            decoration: BoxDecoration(shape: BoxShape.circle, color: theme.surface),
            child: Padding(
              padding: EdgeInsets.all(SDSpacingConstant.h2 / 2),
              child: SDIcon(
                on ? SDGlyph.bellOn : SDGlyph.bellOff,
                size: SDIconSize.small,
                color: on ? theme.primary : theme.muted,
                semanticLabel: label,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
