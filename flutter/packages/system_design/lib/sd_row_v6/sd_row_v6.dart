import 'package:material_ui/material_ui.dart';
import 'package:system_design_core/core.dart';

import '../sd_dimension_v6/sd_dimension_v6.dart';
import '../sd_text_style_v6/sd_text_style_v6.dart';
import '../sd_theme_v6/sd_theme_v6.dart';

/// Label on the left, value or control on the right; one settings / form row.
class SdRowV6 extends StatelessWidget {
  const SdRowV6({super.key, required this.label, this.subtitle, this.trailing, this.onTap, this.emphasized = false});

  final String label;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  /// Label in ink rather than muted, for rows that are actions rather than fields.
  final bool emphasized;

  @override
  Widget build(BuildContext context) {
    final SdThemeV6 theme = context.sdTheme6;
    final VoidCallback? action = onTap;

    return InkWell(
      // The field being typed in loses focus first, whatever the row then opens.
      onTap: action == null
          ? null
          : () {
              FocusManager.instance.primaryFocus?.unfocus();
              action();
            },
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: SdDimensionV6.rowHeight),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: SdSpacingConstant.w20, vertical: SdSpacingConstant.h8),
          child: Row(
            children: <Widget>[
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Text(label, style: emphasized ? SdTextStyleV6.body(theme) : SdTextStyleV6.body(theme).copyWith(color: theme.muted)),
                    if (subtitle != null) SizedBox(height: SdSpacingConstant.h2),
                    if (subtitle != null) Text(subtitle!, style: SdTextStyleV6.caption(theme)),
                  ],
                ),
              ),
              if (trailing != null) SizedBox(width: SdSpacingConstant.w12),
              ?trailing,
            ],
          ),
        ),
      ),
    );
  }
}
