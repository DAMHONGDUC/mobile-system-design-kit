import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

import '../sd_glyph/sd_glyph.dart';
import '../sd_icon/sd_icon.dart';

/// A picture with rounded corners; a quiet tile with an icon stands in when it cannot be read.
class SDImage extends StatelessWidget {
  const SDImage({super.key, required this.image, this.width, this.height, this.fit = BoxFit.cover, this.radius, this.semanticLabel});

  final ImageProvider image;
  final double? width;
  final double? height;
  final BoxFit fit;

  /// Corner radius; 12 unless given.
  final double? radius;

  /// What the picture shows; null marks it as decoration, which screen readers skip.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final SDTheme theme = context.sdTheme;

    return ClipRRect(
      borderRadius: BorderRadius.circular(radius ?? SDSpacingConstant.r12),
      child: Image(
        image: image,
        width: width,
        height: height,
        fit: fit,
        semanticLabel: semanticLabel,
        excludeFromSemantics: semanticLabel == null,
        errorBuilder: (BuildContext _, Object _, StackTrace? _) {
          return Container(
            width: width,
            height: height,
            color: theme.chip,
            alignment: Alignment.center,
            child: SDIcon(SDGlyph.noImage, color: theme.faint),
          );
        },
      ),
    );
  }
}
