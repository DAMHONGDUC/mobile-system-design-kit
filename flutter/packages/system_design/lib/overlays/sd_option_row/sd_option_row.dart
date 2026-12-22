import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

import '../../surfaces/sd_glyph/sd_glyph.dart';
import '../../surfaces/sd_icon/sd_icon.dart';
import '../../surfaces/sd_row/sd_row.dart';
import '../sd_option_sheet/sd_option_sheet.dart';

/// A settings row that shows its current choice and opens an [SDOptionSheet].
class SDOptionRow<T> extends StatelessWidget {
  const SDOptionRow({super.key, required this.label, required this.options, required this.selected, required this.onChanged, required this.closeLabel});

  final String label;
  final List<SDOption<T>> options;
  final T selected;
  final ValueChanged<T> onChanged;

  /// The sheet's close button, read out.
  final String closeLabel;

  Future<void> _pick(BuildContext context) async {
    final T? picked = await SDOptionSheet<T>(title: label, options: options, selected: selected).show(context, closeLabel: closeLabel);

    if (picked != null && picked != selected) onChanged(picked);
  }

  @override
  Widget build(BuildContext context) {
    final SDTheme theme = context.sdTheme;
    final String current = options.firstWhere((SDOption<T> option) => option.value == selected, orElse: () => options.first).label;

    return Semantics(
      button: true,
      label: '$label, $current',
      excludeSemantics: true,
      onTap: () => _pick(context),
      child: SDRow(
        label: label,
        emphasized: true,
        onTap: () => _pick(context),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Text(current, style: SDTextStyle.body(theme).copyWith(color: theme.muted)),
            SizedBox(width: SDSpacingConstant.w4),
            SDIcon(SDGlyph.chevron, size: SDIconSize.small, color: theme.muted),
          ],
        ),
      ),
    );
  }
}
