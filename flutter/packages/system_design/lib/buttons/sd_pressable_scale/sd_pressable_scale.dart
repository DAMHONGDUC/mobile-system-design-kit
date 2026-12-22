import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

/// A tappable child that shrinks a little while pressed; still under Reduce Motion.
class SDPressableScale extends StatefulWidget {
  const SDPressableScale({super.key, required this.label, required this.onTap, required this.child});

  static const double pressedScale = 0.96;

  /// Read out for the whole child.
  final String label;
  final VoidCallback onTap;
  final Widget child;

  @override
  State<SDPressableScale> createState() => _SDPressableScaleState();
}

class _SDPressableScaleState extends State<SDPressableScale> {
  bool _pressed = false;

  void _set(bool pressed) => setState(() => _pressed = pressed);

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: widget.label,
      excludeSemantics: true,
      onTap: widget.onTap,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (TapDownDetails _) => _set(true),
        onTapUp: (TapUpDetails _) => _set(false),
        onTapCancel: () => _set(false),
        onTap: widget.onTap,
        child: AnimatedScale(
          scale: _pressed && !SDMotion.reduced(context) ? SDPressableScale.pressedScale : 1,
          duration: SDMotion.of(context, SDMotion.fast),
          child: widget.child,
        ),
      ),
    );
  }
}
