import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

/// Sentence-case header above a group ("Security").
class SDSectionHeader extends StatelessWidget {
  const SDSectionHeader(this.text, {super.key, this.info, this.action, this.caption});

  final String text;

  /// The group's explanation, behind an info icon right after the header; never a paragraph under the group.
  final Widget? info;

  /// A control for the whole group, such as Edit, at the header's far end.
  final Widget? action;

  /// One quiet line under it, such as a total for the group.
  final String? caption;

  @override
  Widget build(BuildContext context) {
    final Widget label = Text(text, style: SDTextStyle.overline(context.sdTheme));

    final Widget title = switch (info) {
      final Widget button => Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Flexible(child: label),
          button,
        ],
      ),
      null => label,
    };

    final Widget heading = switch (caption) {
      final String text => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[title, Text(text, style: SDTextStyle.caption(context.sdTheme))],
      ),
      null => title,
    };

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: SDSpacingConstant.w4),
      child: switch (action) {
        final Widget control => Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Flexible(child: heading),
            control,
          ],
        ),
        null => heading,
      },
    );
  }
}
