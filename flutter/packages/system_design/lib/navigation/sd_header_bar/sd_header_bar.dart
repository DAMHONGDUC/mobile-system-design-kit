import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

import '../../buttons/sd_round_button/sd_round_button.dart';
import '../../surfaces/sd_glyph/sd_glyph.dart';
import '../../surfaces/sd_icon/sd_icon.dart';
import '../sd_nav_panel/sd_nav_panel.dart';

/// Top of a screen: a round back or close button on a pushed one, then the title.
/// [large] puts a 20-size title next to the button; otherwise a small title is centred.
class SDHeaderBar extends StatelessWidget implements PreferredSizeWidget {
  const SDHeaderBar({super.key, required this.title, this.subtitle, this.leadingLabel, this.onLeading, this.onTitle, this.large = false, this.close = false, this.actions = const <Widget>[], this.bottom});

  final String title;

  /// One muted line under the title.
  final String? subtitle;

  /// Read out for the round button, and what it does: back, or close when [close] is on. A tab's own screen has neither.
  final String? leadingLabel;
  final VoidCallback? onLeading;

  /// The title opens something, such as a list of workspaces; a chevron after it says so.
  final VoidCallback? onTitle;
  final bool large;

  /// A cross instead of a back arrow, for screens opened as a sheet or dialog.
  final bool close;
  final List<Widget> actions;

  /// A control that stays under the title, such as a search field or an SDSegmented.
  final PreferredSizeWidget? bottom;

  @override
  Size get preferredSize => Size.fromHeight(SDSpacingConstant.h56 + SDSpacingConstant.h12 + (bottom?.preferredSize.height ?? 0));

  @override
  Widget build(BuildContext context) {
    final SDTheme theme = context.sdTheme;
    final Widget? button = switch (onLeading) {
      final VoidCallback leave => SDRoundButton(icon: close ? SDGlyph.close : SDGlyph.back, label: leadingLabel ?? '', onTap: leave),
      // A tab screen beside a closed tablet panel opens it from here.
      null => (SDNavPanelScope.of(context)?.isExpanded ?? true) ? null : const SDNavPanelToggle(),
    };
    final Widget heading = _title(Text(
      title,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      textAlign: large ? TextAlign.start : TextAlign.center,
      style: large ? SDTextStyle.title(theme) : SDTextStyle.bodyStrong(theme),
    ));

    final Widget bar = Padding(
        padding: EdgeInsets.fromLTRB(button == null ? SDDimension.gutter : SDSpacingConstant.w16, SDSpacingConstant.h12, SDSpacingConstant.w16, 0),
        child: SizedBox(
          height: SDSpacingConstant.h56,
          child: Row(
            children: <Widget>[
              if (button != null)
                ...<Widget>[button, SizedBox(width: SDSpacingConstant.w8)]
              else if (!large)
                SizedBox(width: SDDimension.touchTarget + SDSpacingConstant.w8),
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
      );

    return SafeArea(
      bottom: false,
      child: switch (bottom) {
        final PreferredSizeWidget under => Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[bar, SizedBox(height: under.preferredSize.height, child: under)],
        ),
        null => bar,
      },
    );
  }

  Widget _title(Text text) {
    return switch (onTitle) {
      final VoidCallback open => Semantics(
        button: true,
        child: InkWell(
          onTap: open,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: large ? MainAxisAlignment.start : MainAxisAlignment.center,
            children: <Widget>[Flexible(child: text), SizedBox(width: SDSpacingConstant.w4), const SDIcon(SDGlyph.expand)],
          ),
        ),
      ),
      null => text,
    };
  }
}
