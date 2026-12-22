import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

/// Holds one column of content at a readable width on a tablet and centres it; does nothing on a phone.
class SDPageWidth extends StatelessWidget {
  const SDPageWidth({super.key, required this.child, this.maxWidth = SDDimension.contentMaxWidth});

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) => Align(
    // Top, so a short page does not float to the middle of the screen.
    alignment: Alignment.topCenter,
    child: ConstrainedBox(constraints: BoxConstraints(maxWidth: maxWidth), child: child),
  );
}
