import 'package:material_ui/material_ui.dart';
import 'package:system_design_core/core.dart';

import '../sd_text_style_v6/sd_text_style_v6.dart';
import '../sd_theme_v6/sd_theme_v6.dart';

/// A short highlighted tag beside a value (suggested, default), in the accent tint.
class SdTagPillV6 extends StatelessWidget {
  const SdTagPillV6({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final SdThemeV6 theme = context.sdTheme6;

    return DecoratedBox(
      decoration: BoxDecoration(color: theme.accentSoft, borderRadius: BorderRadius.circular(SdSpacingConstant.r999)),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: SdSpacingConstant.w8, vertical: SdSpacingConstant.h2),
        child: Text(label, maxLines: 1, style: SdTextStyleV6.captionStrong(theme).copyWith(color: theme.primary)),
      ),
    );
  }
}
