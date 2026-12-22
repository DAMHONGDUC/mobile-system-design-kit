import 'package:material_ui/material_ui.dart';
import 'package:system_design_core/core.dart';

import '../sd_text_style_v6/sd_text_style_v6.dart';
import '../sd_theme_v6/sd_theme_v6.dart';

/// A titled explanation in a bottom sheet; a long one scrolls inside the sheet's 80% height.
class SdExplainSheetV6 extends StatelessWidget {
  const SdExplainSheetV6({super.key, required this.title, required this.message});

  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    final SdThemeV6 theme = context.sdTheme6;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        // Clear of the sheet's close button at the right.
        Padding(
          padding: EdgeInsets.only(right: SdSpacingConstant.w24 + SdSpacingConstant.w16),
          child: Text(title, style: SdTextStyleV6.title(theme)),
        ),
        SizedBox(height: SdSpacingConstant.h12),
        Flexible(child: SingleChildScrollView(child: Text(message, style: SdTextStyleV6.body(theme)))),
        SizedBox(height: SdSpacingConstant.h8),
      ],
    );
  }
}
