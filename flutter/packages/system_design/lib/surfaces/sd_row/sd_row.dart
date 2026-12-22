import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

/// Label on the left, value or control on the right; one settings / form row.
class SDRow extends StatelessWidget {
  const SDRow({super.key, required this.label, this.subtitle, this.leading, this.trailing, this.onTap, this.emphasized = false});

  final String label;
  final String? subtitle;

  /// An icon or picture before the label.
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onTap;

  /// Label in ink rather than muted, for rows that are actions rather than fields.
  final bool emphasized;

  @override
  Widget build(BuildContext context) {
    final SDTheme theme = context.sdTheme;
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
        constraints: BoxConstraints(minHeight: SDDimension.rowHeight),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: SDSpacingConstant.w20, vertical: SDSpacingConstant.h8),
          child: Row(
            children: <Widget>[
              ?leading,
              if (leading != null) SizedBox(width: SDSpacingConstant.w12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Text(label, style: emphasized ? SDTextStyle.body(theme) : SDTextStyle.body(theme).copyWith(color: theme.muted)),
                    if (subtitle != null) SizedBox(height: SDSpacingConstant.h2),
                    if (subtitle != null) Text(subtitle!, style: SDTextStyle.caption(theme)),
                  ],
                ),
              ),
              if (trailing != null) SizedBox(width: SDSpacingConstant.w12),
              ?trailing,
            ],
          ),
        ),
      ),
    );
  }
}
