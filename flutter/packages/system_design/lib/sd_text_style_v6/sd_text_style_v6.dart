import 'package:material_ui/material_ui.dart';
import 'package:system_design_core/core.dart';

import '../sd_theme_v6/sd_theme_v6.dart';

/// The type scale: 4 sizes and a small note, 2 weights, tabular figures for amounts.
/// Colour is applied at the call site with [TextStyle.copyWith] only when it differs from the style's own.
final class SdTextStyleV6 {
  static const FontWeight regular = FontWeight.w400;
  static const FontWeight semibold = FontWeight.w600;
  static const List<FontFeature> tabular = <FontFeature>[FontFeature.tabularFigures()];

  static TextStyle display(SdThemeV6 theme) => TextStyle(
        fontFamily: theme.fontFamily,
        fontSize: SdSpacingConstant.sp44,
        fontWeight: semibold,
        height: 1.1,
        letterSpacing: -1.2,
        color: theme.ink,
        fontFeatures: tabular,
      );

  static TextStyle title(SdThemeV6 theme) => TextStyle(
        fontFamily: theme.fontFamily,
        fontSize: SdSpacingConstant.sp20,
        fontWeight: semibold,
        color: theme.ink,
      );

  static TextStyle body(SdThemeV6 theme) => TextStyle(
        fontFamily: theme.fontFamily,
        fontSize: SdSpacingConstant.sp15,
        fontWeight: regular,
        color: theme.ink,
      );

  static TextStyle bodyStrong(SdThemeV6 theme) => body(theme).copyWith(fontWeight: semibold);

  static TextStyle amount(SdThemeV6 theme) => bodyStrong(theme).copyWith(fontFeatures: tabular);

  static TextStyle caption(SdThemeV6 theme) => TextStyle(
        fontFamily: theme.fontFamily,
        fontSize: SdSpacingConstant.sp12,
        fontWeight: regular,
        color: theme.muted,
      );

  /// A note under a card title: a step smaller than the title, so it reads as an aside.
  static TextStyle note(SdThemeV6 theme) => caption(theme).copyWith(fontSize: SdSpacingConstant.sp10);

  static TextStyle captionStrong(SdThemeV6 theme) => caption(theme).copyWith(fontWeight: semibold);

  /// Section and card titles, in sentence case ("Security"), never all caps.
  static TextStyle overline(SdThemeV6 theme) => captionStrong(theme);
}
