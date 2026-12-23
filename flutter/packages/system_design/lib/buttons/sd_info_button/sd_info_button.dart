import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

import '../../overlays/sd_explain_sheet/sd_explain_sheet.dart';
import '../../overlays/sd_sheet/sd_sheet.dart';
import '../../surfaces/sd_glyph/sd_glyph.dart';
import '../../surfaces/sd_icon/sd_icon.dart';

/// The info icon beside a title: a section's explanation lives behind it, in an [SDExplainSheet], never as a paragraph on the screen.
class SDInfoButton extends StatelessWidget {
  const SDInfoButton({super.key, required this.title, required this.message, required this.tooltip, required this.closeLabel});

  /// The sheet's title, in sentence case (the section's name, not its small-caps header).
  final String title;

  /// The explanation the sheet shows.
  final String message;
  final String tooltip;

  /// The sheet's close button, read out.
  final String closeLabel;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: tooltip,
      visualDensity: VisualDensity.compact,
      onPressed: () => SDSheet(closeLabel: closeLabel, child: SDExplainSheet(title: title, message: message)).show<void>(context),
      icon: SDIcon(SDGlyph.info, size: SDIconSize.medium, color: context.sdTheme.muted),
    );
  }
}
