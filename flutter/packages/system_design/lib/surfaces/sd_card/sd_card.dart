import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

/// Surface + radius, flat: no shadow ever (owner's rule: nothing hovers), a hairline edge where the card matches the page.
/// No margin, and no padding unless asked: rows and pictures run to the edge.
class SDCard extends StatelessWidget {
  const SDCard({super.key, required this.child, this.color, this.onTap, this.radius, this.outline, this.padding, this.semanticLabel});

  final Widget child;
  final Color? color;
  final VoidCallback? onTap;

  /// Corner radius; cards are 24, single rows 20.
  final double? radius;

  /// A stroke in this colour around the card, marking it out, such as an amount input in its amount's colour.
  final Color? outline;

  /// Around free content, such as a form; leave it out for rows, which pad themselves.
  final EdgeInsetsGeometry? padding;

  /// What a screen reader says for a card that opens something; null reads its content.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final SDTheme theme = context.sdTheme;
    final BorderRadius corners = BorderRadius.circular(radius ?? SDSpacingConstant.r24);

    final Widget card = DecoratedBox(
      decoration: BoxDecoration(
        color: color ?? theme.surface,
        borderRadius: corners,
        // A white card on the white light page needs an edge.
        border: switch (outline) {
          final Color edge => Border.all(color: edge, width: SDDimension.stroke),
          null => theme.surface == theme.background ? Border.all(color: theme.line, width: SDDimension.hairline) : null,
        },
      ),
      // Clipped, so a pressed row inside (its first or last) keeps the card's rounded corners.
      child: ClipRRect(
        borderRadius: corners,
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(borderRadius: corners, onTap: onTap, child: padding == null ? child : Padding(padding: padding!, child: child)),
        ),
      ),
    );

    return onTap == null && semanticLabel == null ? card : Semantics(button: onTap != null, label: semanticLabel, child: card);
  }
}
