import 'package:material_ui/material_ui.dart';
import 'package:system_design_core/core.dart';

import '../sd_glyph_v6/sd_glyph_v6.dart';
import '../sd_icon_v6/sd_icon_v6.dart';
import '../sd_text_style_v6/sd_text_style_v6.dart';
import '../sd_theme_v6/sd_theme_v6.dart';

/// What a status says, which sets its colour and icon (the icon says it too, not the colour alone).
enum SdStatusKindV6 {
  /// Done: paid, received, ready.
  success,

  /// Needs the user now: overdue, failed.
  danger,

  /// Not done yet, nothing wrong: unpaid before its due date.
  neutral,
}

/// One status ("Paid this period", "Overdue 05/01") as a small tinted pill with its icon.
class SdStatusPillV6 extends StatelessWidget {
  const SdStatusPillV6({super.key, required this.label, required this.kind});

  final String label;
  final SdStatusKindV6 kind;

  @override
  Widget build(BuildContext context) {
    final SdThemeV6 theme = context.sdTheme6;
    final (Color colour, Color fill, IconData icon) = switch (kind) {
      SdStatusKindV6.success => (theme.success, theme.successSoft, SdGlyphV6.check),
      SdStatusKindV6.danger => (theme.danger, theme.danger.withValues(alpha: SdThemeV6.washOpacity), SdGlyphV6.warning),
      SdStatusKindV6.neutral => (theme.muted, theme.chip, SdGlyphV6.pending),
    };

    return DecoratedBox(
      decoration: BoxDecoration(color: fill, borderRadius: BorderRadius.circular(SdSpacingConstant.r999)),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: SdSpacingConstant.w8, vertical: SdSpacingConstant.h2),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            SdIconV6(icon, size: SdIconSizeV6.small, color: colour),
            SizedBox(width: SdSpacingConstant.w4),
            Flexible(child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis, style: SdTextStyleV6.captionStrong(theme).copyWith(color: colour))),
          ],
        ),
      ),
    );
  }
}
