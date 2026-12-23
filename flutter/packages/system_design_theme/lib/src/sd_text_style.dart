import 'package:material_ui/material_ui.dart';
import 'package:system_design_core/core.dart';

import 'sd_theme.dart';

/// The type scale: 4 sizes and a small note, 2 weights, tabular figures for amounts.
/// Colour is applied at the call site with [TextStyle.copyWith] only when it differs from the style's own.
final class SDTextStyle {
  static const FontWeight regular = FontWeight.w400;
  static const FontWeight semibold = FontWeight.w600;
  static const List<FontFeature> tabular = <FontFeature>[FontFeature.tabularFigures()];

  static TextStyle display(SDTheme theme) => TextStyle(
        fontFamily: theme.fontFamily,
        fontSize: SDSpacingConstant.sp44,
        fontWeight: semibold,
        height: 1.1,
        letterSpacing: -1.2,
        color: theme.ink,
        fontFeatures: tabular,
      );

  static TextStyle title(SDTheme theme) => TextStyle(
        fontFamily: theme.fontFamily,
        fontSize: SDSpacingConstant.sp20,
        fontWeight: semibold,
        color: theme.ink,
      );

  static TextStyle body(SDTheme theme) => TextStyle(
        fontFamily: theme.fontFamily,
        fontSize: SDSpacingConstant.sp15,
        fontWeight: regular,
        color: theme.ink,
      );

  static TextStyle bodyStrong(SDTheme theme) => body(theme).copyWith(fontWeight: semibold);

  static TextStyle amount(SDTheme theme) => bodyStrong(theme).copyWith(fontFeatures: tabular);

  static TextStyle caption(SDTheme theme) => TextStyle(
        fontFamily: theme.fontFamily,
        fontSize: SDSpacingConstant.sp12,
        fontWeight: regular,
        color: theme.muted,
      );

  /// A note under a card title: a step smaller than the title, so it reads as an aside.
  static TextStyle note(SDTheme theme) => caption(theme).copyWith(fontSize: SDSpacingConstant.sp10);

  static TextStyle captionStrong(SDTheme theme) => caption(theme).copyWith(fontWeight: semibold);

  /// Section and card titles, in sentence case ("Security"), never all caps.
  static TextStyle overline(SDTheme theme) => captionStrong(theme);
}
