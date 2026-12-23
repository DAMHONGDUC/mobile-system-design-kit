import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

import '../../surfaces/sd_glyph/sd_glyph.dart';
import '../../surfaces/sd_icon/sd_icon.dart';

/// A form error: an icon and red text, so colour is not the only signal.
class SDErrorLine extends StatelessWidget {
  const SDErrorLine({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final SDTheme theme = context.sdTheme;

    return Row(
      children: <Widget>[
        SDIcon(SDGlyph.warning, size: SDIconSize.small, color: theme.danger),
        SizedBox(width: SDSpacingConstant.w4),
        Text(text, style: SDTextStyle.caption(theme).copyWith(color: theme.danger)),
      ],
    );
  }
}
