import 'package:material_ui/material_ui.dart';
import 'package:system_design_core/core.dart';

import '../sd_dimension_v6/sd_dimension_v6.dart';
import '../sd_glyph_v6/sd_glyph_v6.dart';
import '../sd_round_button_v6/sd_round_button_v6.dart';
import '../sd_text_style_v6/sd_text_style_v6.dart';
import '../sd_theme_v6/sd_theme_v6.dart';

/// Top of a pushed screen, a round back or close button, then the title.
/// [large] puts a 20-size title next to the button; otherwise a small title is centred.
class SdHeaderBarV6 extends StatelessWidget implements PreferredSizeWidget {
  const SdHeaderBarV6({super.key, required this.title, required this.leadingLabel, required this.onLeading, this.large = false, this.close = false, this.actions = const <Widget>[]});

  final String title;

  /// Read out for the round button, and what it does: back, or close when [close] is on.
  final String leadingLabel;
  final VoidCallback onLeading;
  final bool large;

  /// A cross instead of a back arrow, for screens opened as a sheet or dialog.
  final bool close;
  final List<Widget> actions;

  @override
  Size get preferredSize => Size.fromHeight(SdSpacingConstant.h56 + SdSpacingConstant.h12);

  @override
  Widget build(BuildContext context) {
    final SdThemeV6 theme = context.sdTheme6;
    final Widget button = SdRoundButtonV6(
      icon: close ? SdGlyphV6.close : SdGlyphV6.back,
      label: leadingLabel,
      onTap: onLeading,
    );
    final Text heading = Text(
      title,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      textAlign: large ? TextAlign.start : TextAlign.center,
      style: large ? SdTextStyleV6.title(theme) : SdTextStyleV6.bodyStrong(theme),
    );

    return SafeArea(
      bottom: false,
      child: Padding(
        padding: EdgeInsets.fromLTRB(SdSpacingConstant.w16, SdSpacingConstant.h12, SdSpacingConstant.w16, 0),
        child: SizedBox(
          height: SdSpacingConstant.h56,
          child: Row(
            children: <Widget>[
              button,
              SizedBox(width: SdSpacingConstant.w8),
              Expanded(child: heading),
              SizedBox(width: SdSpacingConstant.w8),
              // A centred title stays centred: the end gets at least the button's width.
              ConstrainedBox(
                constraints: BoxConstraints(minWidth: large ? 0 : SdDimensionV6.touchTarget),
                child: Row(mainAxisSize: MainAxisSize.min, children: actions),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
