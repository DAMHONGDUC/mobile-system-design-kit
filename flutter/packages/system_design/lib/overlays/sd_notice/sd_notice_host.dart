part of 'sd_notice.dart';

/// Keeps a notice up for [visibleFor]; a swipe up or sideways throws it away sooner, and a finger on it stops the clock.
class _NoticeHost extends StatefulWidget {
  const _NoticeHost({required this.visibleFor, required this.tappable, required this.onGone, required this.child});

  /// How far a swipe goes before the notice leaves.
  static const double throwDistance = 40;

  final Duration visibleFor;

  /// The notice has a button; without one every tap goes to the page.
  final bool tappable;
  final VoidCallback onGone;
  final Widget child;

  @override
  State<_NoticeHost> createState() => _NoticeHostState();
}

class _NoticeHostState extends State<_NoticeHost> {
  Offset _pulled = Offset.zero;
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = _countDown();
  }

  Timer _countDown() => Timer(widget.visibleFor, widget.onGone);

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  void _pull(DragUpdateDetails drag) => setState(() {
    final Offset next = _pulled + drag.delta;

    // Never down into the page, where it would cover what the user reads.
    _pulled = Offset(next.dx, next.dy > 0 ? 0 : next.dy);
  });

  void _letGo(DragEndDetails _) {
    if (_pulled.distance >= _NoticeHost.throwDistance) return widget.onGone();
    setState(() => _pulled = Offset.zero);
    _timer = _countDown();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Align(
        alignment: Alignment.topCenter,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: SDDimension.gutter, vertical: SDSpacingConstant.h8),
          child: Transform.translate(
            offset: _pulled,
            // Translucent over an IgnorePointer: a drag moves the notice, a tap falls through to the page unless there is an action.
            child: GestureDetector(
              behavior: HitTestBehavior.translucent,
              onPanStart: (DragStartDetails _) => _timer.cancel(),
              onPanUpdate: _pull,
              onPanEnd: _letGo,
              onPanCancel: () => _timer.isActive ? null : _timer = _countDown(),
              child: IgnorePointer(ignoring: !widget.tappable, child: Material(type: MaterialType.transparency, child: widget.child)),
            ),
          ),
        ),
      ),
    );
  }
}
