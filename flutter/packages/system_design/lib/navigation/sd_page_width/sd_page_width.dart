import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

/// Holds a panel (onboarding, a paywall, one short form) at a readable width on a tablet; does nothing on a phone.
/// An ordinary screen fills its window instead.
class SDPageWidth extends StatelessWidget {
  const SDPageWidth({super.key, required this.child, this.maxWidth = SDDimension.panelMaxWidth});

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return Align(
      // Top, so a short page does not float to the middle of the screen.
      alignment: Alignment.topCenter,
      child: ConstrainedBox(constraints: BoxConstraints(maxWidth: maxWidth), child: child),
    );
  }
}
