part of 'sd_bottom_actions_v6.dart';

/// Keeps a screen's actions where they sit with the keyboard closed. The Scaffold lifts the page for the keyboard and takes the
/// inset out of the body's MediaQuery, so the keyboard is read from the view, and rebuilt on every metrics change.
class _BehindKeyboard extends StatefulWidget {
  const _BehindKeyboard({required this.child});

  final Widget child;

  @override
  State<_BehindKeyboard> createState() => _BehindKeyboardState();
}

class _BehindKeyboardState extends State<_BehindKeyboard> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeMetrics() => setState(() {});

  @override
  Widget build(BuildContext context) {
    // How far the page was lifted: the view's inset, less what the Scaffold left in the body's MediaQuery.
    final double lifted = MediaQueryData.fromView(View.of(context)).viewInsets.bottom - MediaQuery.viewInsetsOf(context).bottom;

    return _GiveBack(keyboard: math.max(0, lifted), child: widget.child);
  }
}

/// Gives back [keyboard] of the bar's height, clipping its bottom: the body above grows into the space, as it would over a bar
/// left behind the keyboard.
class _GiveBack extends SingleChildRenderObjectWidget {
  const _GiveBack({required this.keyboard, required super.child});

  final double keyboard;

  @override
  _RenderGiveBack createRenderObject(BuildContext context) => _RenderGiveBack(keyboard);

  @override
  void updateRenderObject(BuildContext context, _RenderGiveBack renderObject) => renderObject.keyboard = keyboard;
}

class _RenderGiveBack extends RenderProxyBox {
  _RenderGiveBack(this._keyboard);

  double _keyboard;
  set keyboard(double value) {
    if (value == _keyboard) return;
    _keyboard = value;
    markNeedsLayout();
  }

  final LayerHandle<ClipRectLayer> _clip = LayerHandle<ClipRectLayer>();

  @override
  void performLayout() {
    final RenderBox box = child!;
    box.layout(constraints.loosen().copyWith(maxHeight: double.infinity), parentUsesSize: true);
    size = constraints.constrain(Size(box.size.width, math.max(0, box.size.height - _keyboard)));
  }

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) => (Offset.zero & size).contains(position) && super.hitTestChildren(result, position: position);

  @override
  void paint(PaintingContext context, Offset offset) {
    if (size.height <= 0) {
      _clip.layer = null;
      return;
    }
    _clip.layer = context.pushClipRect(needsCompositing, offset, Offset.zero & size, super.paint, oldLayer: _clip.layer);
  }

  @override
  void dispose() {
    _clip.layer = null;
    super.dispose();
  }
}
