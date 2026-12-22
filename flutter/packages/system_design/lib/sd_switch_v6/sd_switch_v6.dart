import 'package:material_ui/material_ui.dart';

import '../sd_theme_v6/sd_theme_v6.dart';

/// Platform switch in the app's colours.
class SdSwitchV6 extends StatelessWidget {
  const SdSwitchV6({super.key, required this.value, required this.onChanged, required this.semanticLabel});

  final bool value;
  final ValueChanged<bool> onChanged;
  final String semanticLabel;

  @override
  Widget build(BuildContext context) {
    final SdThemeV6 theme = context.sdTheme6;

    return Semantics(
      label: semanticLabel,
      child: Switch.adaptive(value: value, onChanged: onChanged, activeTrackColor: theme.primary, inactiveTrackColor: theme.track),
    );
  }
}
