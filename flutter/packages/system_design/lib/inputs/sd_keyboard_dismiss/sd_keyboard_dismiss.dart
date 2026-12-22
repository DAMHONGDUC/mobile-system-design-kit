import 'package:material_ui/material_ui.dart';

/// A tap on nothing closes the keyboard; wraps the whole app once.
class SDKeyboardDismiss extends StatelessWidget {
  const SDKeyboardDismiss({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
      return GestureDetector(behavior: HitTestBehavior.translucent, onTap: () => FocusManager.instance.primaryFocus?.unfocus(), child: child);
    }
}
