import 'package:material_ui/material_ui.dart';
import 'package:system_design_core/core.dart';

import '../sd_glyph_v6/sd_glyph_v6.dart';
import '../sd_icon_v6/sd_icon_v6.dart';
import '../sd_theme_v6/sd_theme_v6.dart';

/// A row's leading icon with a small bell in its corner: notifications on (primary) or off (muted, struck).
/// Read out as words, so the state never rests on colour alone.
class SdNotifyBadgeV6 extends StatelessWidget {
  const SdNotifyBadgeV6({super.key, required this.on, required this.label, required this.child});

  final bool on;

  /// The state in words, such as "Notifications on".
  final String label;

  /// The leading icon: a category circle, the budget ring.
  final Widget child;

  /// How far the bell hangs past the icon's edge.
  static double get overhang => SdSpacingConstant.w4;

  @override
  Widget build(BuildContext context) {
    final SdThemeV6 theme = context.sdTheme6;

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
              padding: EdgeInsets.all(SdSpacingConstant.h2 / 2),
              child: SdIconV6(
                on ? SdGlyphV6.bellOn : SdGlyphV6.bellOff,
                size: SdIconSizeV6.small,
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
