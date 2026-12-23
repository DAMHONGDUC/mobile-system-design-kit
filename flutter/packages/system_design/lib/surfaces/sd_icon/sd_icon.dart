import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

/// Icon at a size from [SDIconSize]; never a raw `Icon` in feature code.
class SDIcon extends StatelessWidget {
  const SDIcon(this.icon, {super.key, this.size = SDIconSize.medium, this.color, this.semanticLabel});

  final IconData icon;
  final SDIconSize size;
  final Color? color;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    return Icon(icon, size: size.dimension, color: color ?? context.sdTheme.ink, semanticLabel: semanticLabel);
  }
}

/// Icon sizes; a widget never types a number for an icon.
enum SDIconSize {
  small,
  medium,
  large,

  /// Illustration size, for the one icon a page is about (onboarding).
  hero;

  double get dimension => switch (this) {
        small => SDSpacingConstant.r16,
        medium => SDSpacingConstant.r20,
        large => SDSpacingConstant.r24,
        hero => SDSpacingConstant.r48,
      };
}
