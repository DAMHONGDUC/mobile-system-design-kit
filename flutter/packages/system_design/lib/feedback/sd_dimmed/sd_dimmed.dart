import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

/// Options that only count while a switch above them is on: faded and not tappable while off, their values kept.
class SDDimmed extends StatelessWidget {
  const SDDimmed({super.key, required this.enabled, required this.child});

  final bool enabled;
  final Widget child;

  @override
  Widget build(BuildContext context) {
        return IgnorePointer(
          ignoring: !enabled,
          child: AnimatedOpacity(
            opacity: enabled ? 1 : SDTheme.disabledOpacity,
            duration: SDMotion.of(context, SDMotion.fast),
            child: child,
          ),
        );
      }
}
