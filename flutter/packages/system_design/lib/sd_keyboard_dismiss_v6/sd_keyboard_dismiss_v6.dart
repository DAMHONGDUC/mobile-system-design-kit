import 'package:material_ui/material_ui.dart';

/// A tap on nothing closes the keyboard; wraps the whole app once.
class SdKeyboardDismissV6 extends StatelessWidget {
  const SdKeyboardDismissV6({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) =>
      GestureDetector(behavior: HitTestBehavior.translucent, onTap: () => FocusManager.instance.primaryFocus?.unfocus(), child: child);
}
