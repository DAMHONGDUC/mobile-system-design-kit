import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

/// Platform switch in the app's colours.
class SDSwitch extends StatelessWidget {
  const SDSwitch({super.key, required this.value, required this.onChanged, required this.semanticLabel});

  final bool value;
  final ValueChanged<bool> onChanged;
  final String semanticLabel;

  @override
  Widget build(BuildContext context) {
    final SDTheme theme = context.sdTheme;

    return Semantics(
      label: semanticLabel,
      child: Switch.adaptive(value: value, onChanged: onChanged, activeTrackColor: theme.primary, inactiveTrackColor: theme.track),
    );
  }
}
