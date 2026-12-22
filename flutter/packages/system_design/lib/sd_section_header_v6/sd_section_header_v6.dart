import 'package:material_ui/material_ui.dart';
import 'package:system_design_core/core.dart';

import '../sd_text_style_v6/sd_text_style_v6.dart';
import '../sd_theme_v6/sd_theme_v6.dart';

/// Sentence-case header above a group ("Security").
class SdSectionHeaderV6 extends StatelessWidget {
  const SdSectionHeaderV6(this.text, {super.key, this.info, this.action});

  final String text;

  /// The group's explanation, behind an info icon right after the header; never a paragraph under the group.
  final Widget? info;

  /// A control for the whole group, such as Edit, at the header's far end.
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final Widget label = Text(text, style: SdTextStyleV6.overline(context.sdTheme6));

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

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: SdSpacingConstant.w4),
      child: switch (action) {
        final Widget control => Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Flexible(child: title),
            control,
          ],
        ),
        null => title,
      },
    );
  }
}
