import 'package:material_ui/material_ui.dart';
import 'package:system_design/system_design.dart';

import 'sd_preview_media_config.dart';

/// A photo shown whole, as wide as the screen lets it be.
class SDImagePreview extends StatelessWidget {
  const SDImagePreview({super.key, required this.config, this.semanticLabel});

  final SDPreviewMediaConfig config;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    return SDImage(image: config.image, fit: BoxFit.contain, radius: 0, semanticLabel: semanticLabel);
  }
}
