import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

import '../../surfaces/sd_glyph/sd_glyph.dart';
import '../../surfaces/sd_icon/sd_icon.dart';
import '../sd_sheet/sd_sheet.dart';

/// One choice in an [SDOptionSheet].
final class SDOption<T> {
  const SDOption(this.value, this.label, {this.icon, this.leading});

  final T value;
  final String label;
  final IconData? icon;

  /// A widget before the label in place of [icon], such as a brand's mark.
  final Widget? leading;
}

/// A titled list of choices with a check on the current one; pops the picked value.
class SDOptionSheet<T> extends StatelessWidget {
  const SDOptionSheet({super.key, required this.title, required this.options, required this.selected});

  final String title;
  final List<SDOption<T>> options;
  final T selected;

  /// Opens the sheet; null when it is closed without a choice.
  Future<T?> show(BuildContext context, {required String closeLabel}) => SDSheet(closeLabel: closeLabel, child: this).show<T>(context);

  @override
  Widget build(BuildContext context) {
    final SDTheme theme = context.sdTheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(title, style: SDTextStyle.title(theme)),
        SizedBox(height: SDSpacingConstant.h12),
        for (final SDOption<T> option in options)
          Semantics(
            button: true,
            selected: option.value == selected,
            inMutuallyExclusiveGroup: true,
            label: option.label,
            excludeSemantics: true,
            onTap: () => Navigator.of(context).pop(option.value),
            child: InkWell(
              borderRadius: BorderRadius.circular(SDSpacingConstant.r12),
              onTap: () => Navigator.of(context).pop(option.value),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: SDDimension.rowHeight),
                child: Row(
                  children: <Widget>[
                    if (option.leading case final Widget mark) ...<Widget>[mark, SizedBox(width: SDSpacingConstant.w12)]
                    else if (option.icon case final IconData icon) ...<Widget>[
                      SDIcon(icon, color: option.value == selected ? theme.primary : theme.muted),
                      SizedBox(width: SDSpacingConstant.w12),
                    ],
                    Expanded(
                      child: Text(
                        option.label,
                        style: option.value == selected ? SDTextStyle.bodyStrong(theme) : SDTextStyle.body(theme),
                      ),
                    ),
                    if (option.value == selected) SDIcon(SDGlyph.check, color: theme.primary),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}
