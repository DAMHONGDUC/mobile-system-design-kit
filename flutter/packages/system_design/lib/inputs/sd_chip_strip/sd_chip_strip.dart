import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

/// A row of choices that scrolls sideways inside a card, so a pick never leaves the screen for a sheet.
class SDChipStrip extends StatelessWidget {
  const SDChipStrip({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsets.fromLTRB(SDSpacingConstant.w16, 0, SDSpacingConstant.w16, SDSpacingConstant.h12),
      child: Row(
        children: <Widget>[
          for (final (int index, Widget child) in children.indexed) ...<Widget>[
            if (index > 0) SizedBox(width: SDSpacingConstant.w8),
            child,
          ],
        ],
      ),
    );
  }
}
