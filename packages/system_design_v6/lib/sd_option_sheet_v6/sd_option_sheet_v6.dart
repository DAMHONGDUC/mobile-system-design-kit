import 'package:material_ui/material_ui.dart';
import 'package:system_design_core/core.dart';

import '../sd_dimension_v6/sd_dimension_v6.dart';
import '../sd_glyph_v6/sd_glyph_v6.dart';
import '../sd_icon_v6/sd_icon_v6.dart';
import '../sd_sheet_v6/sd_sheet_v6.dart';
import '../sd_text_style_v6/sd_text_style_v6.dart';
import '../sd_theme_v6/sd_theme_v6.dart';

/// One choice in an [SdOptionSheetV6].
final class SdOptionV6<T> {
  const SdOptionV6(this.value, this.label, {this.icon, this.leading});

  final T value;
  final String label;
  final IconData? icon;

  /// A widget before the label in place of [icon], such as a brand's mark.
  final Widget? leading;
}

/// A titled list of choices with a check on the current one; pops the picked value.
class SdOptionSheetV6<T> extends StatelessWidget {
  const SdOptionSheetV6({super.key, required this.title, required this.options, required this.selected});

  final String title;
  final List<SdOptionV6<T>> options;
  final T selected;

  /// Opens the sheet; null when it is closed without a choice.
  Future<T?> show(BuildContext context, {required String closeLabel}) => SdSheetV6(closeLabel: closeLabel, child: this).show<T>(context);

  @override
  Widget build(BuildContext context) {
    final SdThemeV6 theme = context.sdTheme6;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(title, style: SdTextStyleV6.title(theme)),
        SizedBox(height: SdSpacingConstant.h12),
        for (final SdOptionV6<T> option in options)
          Semantics(
            button: true,
            selected: option.value == selected,
            inMutuallyExclusiveGroup: true,
            label: option.label,
            excludeSemantics: true,
            child: InkWell(
              borderRadius: BorderRadius.circular(SdSpacingConstant.r12),
              onTap: () => Navigator.of(context).pop(option.value),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: SdDimensionV6.rowHeight),
                child: Row(
                  children: <Widget>[
                    if (option.leading case final Widget mark) ...<Widget>[mark, SizedBox(width: SdSpacingConstant.w12)]
                    else if (option.icon case final IconData icon) ...<Widget>[
                      SdIconV6(icon, color: option.value == selected ? theme.primary : theme.muted),
                      SizedBox(width: SdSpacingConstant.w12),
                    ],
                    Expanded(
                      child: Text(
                        option.label,
                        style: option.value == selected ? SdTextStyleV6.bodyStrong(theme) : SdTextStyleV6.body(theme),
                      ),
                    ),
                    if (option.value == selected) SdIconV6(SdGlyphV6.check, color: theme.primary),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}
