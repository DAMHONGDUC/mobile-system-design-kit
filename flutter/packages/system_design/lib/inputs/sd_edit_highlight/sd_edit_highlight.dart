import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

/// A typed field (an amount card, a text line in a card): a tap anywhere on [child] starts the edit with the cursor
/// at the end, and the whole area tints while [focusNode] has focus, so the user sees what is being edited.
class SDEditHighlight extends StatelessWidget {
  const SDEditHighlight({super.key, required this.focusNode, required this.controller, required this.child, this.tone});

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
    final SDTheme theme = context.sdTheme;

    return ListenableBuilder(
      listenable: focusNode,
      builder: (BuildContext context, Widget? field) {
        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: _edit,
          child: AnimatedContainer(
            duration: SDMotion.of(context, SDMotion.fast),
            // A neutral shade one step off the card's surface marks a text field; an amount deepens in its own colour.
            color: switch (tone) {
              final Color amount => amount.withValues(alpha: focusNode.hasFocus ? SDTheme.toneFocusOpacity : 0),
              null => focusNode.hasFocus ? theme.chip : theme.chip.withValues(alpha: 0),
            },
            child: field,
          ),
        );
      },
      child: child,
    );
  }
}
