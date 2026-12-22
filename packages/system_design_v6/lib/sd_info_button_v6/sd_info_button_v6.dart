import 'package:material_ui/material_ui.dart';

import '../sd_explain_sheet_v6/sd_explain_sheet_v6.dart';
import '../sd_glyph_v6/sd_glyph_v6.dart';
import '../sd_icon_v6/sd_icon_v6.dart';
import '../sd_sheet_v6/sd_sheet_v6.dart';
import '../sd_theme_v6/sd_theme_v6.dart';

/// The info icon beside a title: a section's explanation lives behind it, in an [SdExplainSheetV6], never as a paragraph on the screen.
class SdInfoButtonV6 extends StatelessWidget {
  const SdInfoButtonV6({super.key, required this.title, required this.message, required this.tooltip, required this.closeLabel});

  /// The sheet's title, in sentence case (the section's name, not its small-caps header).
  final String title;

  /// The explanation the sheet shows.
  final String message;
  final String tooltip;

  /// The sheet's close button, read out.
  final String closeLabel;

  @override
  Widget build(BuildContext context) => IconButton(
    tooltip: tooltip,
    visualDensity: VisualDensity.compact,
    onPressed: () => SdSheetV6(closeLabel: closeLabel, child: SdExplainSheetV6(title: title, message: message)).show<void>(context),
    icon: SdIconV6(SdGlyphV6.info, size: SdIconSizeV6.medium, color: context.sdTheme6.muted),
  );
}
