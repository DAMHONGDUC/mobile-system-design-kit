import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

import '../../surfaces/sd_glyph/sd_glyph.dart';
import '../../surfaces/sd_icon/sd_icon.dart';

/// A tick box with its label; the whole row toggles it. A setting that acts at once is an SDSwitch instead.
class SDCheckbox extends StatelessWidget {
  const SDCheckbox({super.key, required this.label, required this.value, required this.onChanged});

  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  void _toggle() {
    SDMotion.selection();
    onChanged(!value);
  }

  @override
  Widget build(BuildContext context) {
    final SDTheme theme = context.sdTheme;

    return Semantics(
      checked: value,
      label: label,
      excludeSemantics: true,
      onTap: _toggle,
      child: InkWell(
        borderRadius: BorderRadius.circular(SDSpacingConstant.r12),
        onTap: _toggle,
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: SDDimension.touchTarget),
          child: Row(
            children: <Widget>[
              AnimatedContainer(
                duration: SDMotion.of(context, SDMotion.fast),
                width: SDSpacingConstant.r24,
                height: SDSpacingConstant.r24,
                decoration: BoxDecoration(
                  color: value ? theme.primary : Colors.transparent,
                  borderRadius: BorderRadius.circular(SDSpacingConstant.r8),
                  border: Border.all(color: value ? theme.primary : theme.faint, width: SDDimension.stroke),
                ),
                child: value ? Center(child: SDIcon(SDGlyph.check, size: SDIconSize.small, color: theme.onPrimary)) : null,
              ),
              SizedBox(width: SDSpacingConstant.w12),
              Expanded(child: Text(label, style: SDTextStyle.body(theme))),
            ],
          ),
        ),
      ),
    );
  }
}
