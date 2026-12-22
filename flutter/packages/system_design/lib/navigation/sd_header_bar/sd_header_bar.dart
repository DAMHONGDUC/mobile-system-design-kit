import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

import '../../buttons/sd_round_button/sd_round_button.dart';
import '../../surfaces/sd_glyph/sd_glyph.dart';

/// Top of a pushed screen, a round back or close button, then the title.
/// [large] puts a 20-size title next to the button; otherwise a small title is centred.
class SDHeaderBar extends StatelessWidget implements PreferredSizeWidget {
  const SDHeaderBar({super.key, required this.title, this.subtitle, required this.leadingLabel, required this.onLeading, this.large = false, this.close = false, this.actions = const <Widget>[]});

  final String title;

  /// One muted line under the title.
  final String? subtitle;

  /// Read out for the round button, and what it does: back, or close when [close] is on.
  final String leadingLabel;
  final VoidCallback onLeading;
  final bool large;

  /// A cross instead of a back arrow, for screens opened as a sheet or dialog.
  final bool close;
  final List<Widget> actions;

  @override
  Size get preferredSize => Size.fromHeight(SDSpacingConstant.h56 + SDSpacingConstant.h12);

  @override
  Widget build(BuildContext context) {
    final SDTheme theme = context.sdTheme;
    final Widget button = SDRoundButton(
      icon: close ? SDGlyph.close : SDGlyph.back,
      label: leadingLabel,
      onTap: onLeading,
    );
    final Text heading = Text(
      title,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      textAlign: large ? TextAlign.start : TextAlign.center,
      style: large ? SDTextStyle.title(theme) : SDTextStyle.bodyStrong(theme),
    );

    return SafeArea(
      bottom: false,
      child: Padding(
        padding: EdgeInsets.fromLTRB(SDSpacingConstant.w16, SDSpacingConstant.h12, SDSpacingConstant.w16, 0),
        child: SizedBox(
          height: SDSpacingConstant.h56,
          child: Row(
            children: <Widget>[
              button,
              SizedBox(width: SDSpacingConstant.w8),
              Expanded(
                child: switch (subtitle) {
                  final String text => Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: large ? CrossAxisAlignment.start : CrossAxisAlignment.center,
                    children: <Widget>[
                      heading,
                      Text(text, maxLines: 1, overflow: TextOverflow.ellipsis, style: SDTextStyle.caption(theme)),
                    ],
                  ),
                  null => heading,
                },
              ),
              SizedBox(width: SDSpacingConstant.w8),
              // A centred title stays centred: the end gets at least the button's width.
              ConstrainedBox(
                constraints: BoxConstraints(minWidth: large ? 0 : SDDimension.touchTarget),
                child: Row(mainAxisSize: MainAxisSize.min, children: actions),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
