import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

import '../../surfaces/sd_icon/sd_icon.dart';

/// A short highlighted tag beside a value (suggested, default), in the accent tint.
class SDTagPill extends StatelessWidget {
  const SDTagPill({super.key, required this.label, this.icon, this.onMedia = false, this.color});

  final String label;

  /// Drawn before the label, in its colour.
  final IconData? icon;

  /// Laid over a photo: ink on a dense surface, readable on any picture.
  final bool onMedia;

  /// The value's own colour, such as a category's, over a wash of it; null is the accent.
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final SDTheme theme = context.sdTheme;
    final Color foreground = color ?? (onMedia ? theme.ink : theme.primary);
    final Color wash = color?.withValues(alpha: SDTheme.washOpacity) ?? theme.accentSoft;
    final Widget text = Text(label, maxLines: 1, overflow: TextOverflow.ellipsis, style: SDTextStyle.captionStrong(theme).copyWith(color: foreground));

    return DecoratedBox(
      decoration: BoxDecoration(
        color: onMedia ? theme.surface.withValues(alpha: SDTheme.onMediaOpacity) : wash,
        borderRadius: BorderRadius.circular(SDSpacingConstant.r999),
        // A white label on a white picture needs an edge.
        border: onMedia ? Border.all(color: theme.line, width: SDDimension.hairline) : null,
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: SDSpacingConstant.w8, vertical: SDSpacingConstant.h2),
        child: switch (icon) {
          final IconData glyph => Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[SDIcon(glyph, size: SDIconSize.small, color: foreground), SizedBox(width: SDSpacingConstant.w4), Flexible(child: text)],
          ),
          null => text,
        },
      ),
    );
  }
}
