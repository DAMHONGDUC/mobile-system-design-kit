import 'package:material_ui/material_ui.dart';
import 'package:system_design_core/core.dart';

import '../sd_theme_v6/sd_theme_v6.dart';

/// Icon at a size from [SdIconSizeV6]; never a raw `Icon` in feature code.
class SdIconV6 extends StatelessWidget {
  const SdIconV6(this.icon, {super.key, this.size = SdIconSizeV6.medium, this.color, this.semanticLabel});

  final IconData icon;
  final SdIconSizeV6 size;
  final Color? color;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) => Icon(icon, size: size.dimension, color: color ?? context.sdTheme6.ink, semanticLabel: semanticLabel);
}

/// Icon sizes; a widget never types a number for an icon.
enum SdIconSizeV6 {
  small,
  medium,
  large,

  /// Illustration size, for the one icon a page is about (onboarding).
  hero;

  double get dimension => switch (this) {
        small => SdSpacingConstant.r16,
        medium => SdSpacingConstant.r20,
        large => SdSpacingConstant.r24,
        hero => SdSpacingConstant.r48,
      };
}
