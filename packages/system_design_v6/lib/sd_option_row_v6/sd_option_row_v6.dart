import 'package:material_ui/material_ui.dart';
import 'package:system_design_core/core.dart';

import '../sd_glyph_v6/sd_glyph_v6.dart';
import '../sd_icon_v6/sd_icon_v6.dart';
import '../sd_option_sheet_v6/sd_option_sheet_v6.dart';
import '../sd_row_v6/sd_row_v6.dart';
import '../sd_text_style_v6/sd_text_style_v6.dart';
import '../sd_theme_v6/sd_theme_v6.dart';

/// A settings row that shows its current choice and opens an [SdOptionSheetV6].
class SdOptionRowV6<T> extends StatelessWidget {
  const SdOptionRowV6({super.key, required this.label, required this.options, required this.selected, required this.onChanged, required this.closeLabel});

  final String label;
  final List<SdOptionV6<T>> options;
  final T selected;
  final ValueChanged<T> onChanged;

  /// The sheet's close button, read out.
  final String closeLabel;

  @override
  Widget build(BuildContext context) {
    final SdThemeV6 theme = context.sdTheme6;
    final String current = options.firstWhere((SdOptionV6<T> option) => option.value == selected, orElse: () => options.first).label;

    return Semantics(
      button: true,
      label: '$label, $current',
      excludeSemantics: true,
      child: SdRowV6(
        label: label,
        emphasized: true,
        onTap: () async {
          final T? picked = await SdOptionSheetV6<T>(title: label, options: options, selected: selected).show(context, closeLabel: closeLabel);

          if (picked != null && picked != selected) onChanged(picked);
        },
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Text(current, style: SdTextStyleV6.body(theme).copyWith(color: theme.muted)),
            SizedBox(width: SdSpacingConstant.w4),
            SdIconV6(SdGlyphV6.chevron, size: SdIconSizeV6.small, color: theme.muted),
          ],
        ),
      ),
    );
  }
}
