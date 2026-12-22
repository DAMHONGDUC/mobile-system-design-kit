import 'package:material_ui/material_ui.dart';
import 'package:system_design_core/core.dart';

import '../sd_glyph_v6/sd_glyph_v6.dart';
import '../sd_icon_v6/sd_icon_v6.dart';
import '../sd_text_style_v6/sd_text_style_v6.dart';
import '../sd_theme_v6/sd_theme_v6.dart';

/// A form error: an icon and red text, so colour is not the only signal.
class SdErrorLineV6 extends StatelessWidget {
  const SdErrorLineV6({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final SdThemeV6 theme = context.sdTheme6;

    return Row(
      children: <Widget>[
        SdIconV6(SdGlyphV6.warning, size: SdIconSizeV6.small, color: theme.danger),
        SizedBox(width: SdSpacingConstant.w4),
        Text(text, style: SdTextStyleV6.caption(theme).copyWith(color: theme.danger)),
      ],
    );
  }
}
