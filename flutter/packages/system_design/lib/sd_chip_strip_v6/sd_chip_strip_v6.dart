import 'package:material_ui/material_ui.dart';
import 'package:system_design_core/core.dart';

/// A row of choices that scrolls sideways inside a card, so a pick never leaves the screen for a sheet.
class SdChipStripV6 extends StatelessWidget {
  const SdChipStripV6({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsets.fromLTRB(SdSpacingConstant.w16, 0, SdSpacingConstant.w16, SdSpacingConstant.h12),
      child: Row(
        children: <Widget>[
          for (final (int index, Widget child) in children.indexed) ...<Widget>[
            if (index > 0) SizedBox(width: SdSpacingConstant.w8),
            child,
          ],
        ],
      ),
    );
  }
}
