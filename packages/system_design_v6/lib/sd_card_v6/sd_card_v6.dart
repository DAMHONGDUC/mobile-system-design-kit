import 'package:material_ui/material_ui.dart';
import 'package:system_design_core/core.dart';

import '../sd_dimension_v6/sd_dimension_v6.dart';
import '../sd_theme_v6/sd_theme_v6.dart';

/// Surface + radius, flat: no shadow ever (owner's rule: nothing hovers), a hairline edge where the card matches the page.
/// No padding and no margin: the content and the parent own those.
class SdCardV6 extends StatelessWidget {
  const SdCardV6({super.key, required this.child, this.color, this.onTap, this.radius, this.outline});

  final Widget child;
  final Color? color;
  final VoidCallback? onTap;

  /// Corner radius; cards are 24, single rows 20.
  final double? radius;

  /// A stroke in this colour around the card, marking it out, such as an amount input in its amount's colour.
  final Color? outline;

  @override
  Widget build(BuildContext context) {
    final SdThemeV6 theme = context.sdTheme6;
    final BorderRadius corners = BorderRadius.circular(radius ?? SdSpacingConstant.r24);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: color ?? theme.surface,
        borderRadius: corners,
        // A white card on the white light page needs an edge.
        border: switch (outline) {
          final Color edge => Border.all(color: edge, width: SdDimensionV6.stroke),
          null => theme.surface == theme.background ? Border.all(color: theme.line, width: SdDimensionV6.hairline) : null,
        },
      ),
      // Clipped, so a pressed row inside (its first or last) keeps the card's rounded corners.
      child: ClipRRect(
        borderRadius: corners,
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(borderRadius: corners, onTap: onTap, child: child),
        ),
      ),
    );
  }
}
