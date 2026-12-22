import 'package:material_ui/material_ui.dart';

import '../sd_motion_v6/sd_motion_v6.dart';
import '../sd_theme_v6/sd_theme_v6.dart';

/// Options that only count while a switch above them is on: faded and not tappable while off, their values kept.
class SdDimmedV6 extends StatelessWidget {
  const SdDimmedV6({super.key, required this.enabled, required this.child});

  final bool enabled;
  final Widget child;

  @override
  Widget build(BuildContext context) => IgnorePointer(
        ignoring: !enabled,
        child: AnimatedOpacity(
          opacity: enabled ? 1 : SdThemeV6.disabledOpacity,
          duration: SdMotionV6.of(context, SdMotionV6.fast),
          child: child,
        ),
      );
}
