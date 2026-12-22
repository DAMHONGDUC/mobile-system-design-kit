import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:system_design_core/core.dart';

import '../sd_card_v6/sd_card_v6.dart';
import '../sd_dimension_v6/sd_dimension_v6.dart';
import '../sd_glass_v6/sd_glass_v6.dart';
import '../sd_glyph_v6/sd_glyph_v6.dart';
import '../sd_icon_v6/sd_icon_v6.dart';
import '../sd_look_v6/sd_look_v6.dart';
import '../sd_text_style_v6/sd_text_style_v6.dart';
import '../sd_theme_v6/sd_theme_v6.dart';

enum SdNoticeKindV6 { success, error }

/// A short message drawn into the root overlay, so it shows above sheets too.
/// The kind picks a different icon, so colour is never the only signal.
class SdNoticeV6 extends StatelessWidget {
  const SdNoticeV6({super.key, required this.message, this.kind = SdNoticeKindV6.success});

  static const Duration visibleFor = Duration(seconds: 3);

  final String message;
  final SdNoticeKindV6 kind;

  @override
  Widget build(BuildContext context) {
    final SdThemeV6 theme = context.sdTheme6;
    final bool isError = kind == SdNoticeKindV6.error;
    final Widget body = Padding(
      padding: EdgeInsets.symmetric(horizontal: SdSpacingConstant.w16, vertical: SdSpacingConstant.h12),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          SdIconV6(isError ? SdGlyphV6.warning : SdGlyphV6.check, color: isError ? theme.danger : theme.success),
          SizedBox(width: SdSpacingConstant.w8),
          Flexible(child: Text(message, style: SdTextStyleV6.bodyStrong(theme))),
        ],
      ),
    );

    return SafeArea(
      child: Align(
        alignment: Alignment.topCenter,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: SdDimensionV6.gutter, vertical: SdSpacingConstant.h8),
          child: context.sdLook6.glass ? SdGlassV6(borderRadius: BorderRadius.circular(SdSpacingConstant.r24), child: body) : SdCardV6(child: body),
        ),
      ),
    );
  }
}

extension SdNoticePresenterV6 on SdNoticeV6 {
  void show(BuildContext context) {
    final OverlayState overlay = Overlay.of(context, rootOverlay: true);
    final OverlayEntry entry = OverlayEntry(
      builder: (BuildContext _) => Material(type: MaterialType.transparency, child: this),
    );

    overlay.insert(entry);
    Timer(SdNoticeV6.visibleFor, entry.remove);
  }
}
