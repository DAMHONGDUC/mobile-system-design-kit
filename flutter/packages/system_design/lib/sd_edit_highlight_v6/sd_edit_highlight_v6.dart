import 'package:material_ui/material_ui.dart';

import '../sd_motion_v6/sd_motion_v6.dart';
import '../sd_theme_v6/sd_theme_v6.dart';

/// A typed field (an amount card, a text line in a card): a tap anywhere on [child] starts the edit with the cursor
/// at the end, and the whole area tints while [focusNode] has focus, so the user sees what is being edited.
class SdEditHighlightV6 extends StatelessWidget {
  const SdEditHighlightV6({super.key, required this.focusNode, required this.controller, required this.child, this.tone});

  final FocusNode focusNode;
  final TextEditingController controller;
  final Widget child;

  /// An amount's colour: while typed the area deepens in it rather than in the neutral shade.
  final Color? tone;

  void _edit() {
    focusNode.requestFocus();
    controller.selection = TextSelection.collapsed(offset: controller.text.length);
  }

  @override
  Widget build(BuildContext context) {
    final SdThemeV6 theme = context.sdTheme6;

    return ListenableBuilder(
      listenable: focusNode,
      builder: (BuildContext context, Widget? field) => GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _edit,
        child: AnimatedContainer(
          duration: SdMotionV6.of(context, SdMotionV6.fast),
          // A neutral shade one step off the card's surface marks a text field; an amount deepens in its own colour.
          color: switch (tone) {
            final Color amount => amount.withValues(alpha: focusNode.hasFocus ? SdThemeV6.toneFocusOpacity : 0),
            null => focusNode.hasFocus ? theme.chip : theme.chip.withValues(alpha: 0),
          },
          child: field,
        ),
      ),
      child: child,
    );
  }
}
