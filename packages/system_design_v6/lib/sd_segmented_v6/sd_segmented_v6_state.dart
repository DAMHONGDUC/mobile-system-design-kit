part of 'sd_segmented_v6.dart';

class _SdSegmentedV6State<T> extends State<SdSegmentedV6<T>> {
  /// The box the thumb and the labels share; every rect below is in its coordinates.
  final GlobalKey _stackKey = GlobalKey();

  /// One key per pill, to measure each one: shrink-wrapped pills are as wide as their labels.
  List<GlobalKey> _keys = <GlobalKey>[];

  /// Each pill's rect, measured after layout; null until the first frame, when the selected pill paints its own background.
  List<Rect>? _rects;

  /// Where the finger is along the track while it drags, else null and the thumb sits on the selected segment.
  double? _dragX;

  /// The last value this drag picked, so a finger resting on one segment fires it once.
  T? _dragged;

  List<GlobalKey> get _pillKeys {
    if (_keys.length != widget.segments.length) {
      _keys = List<GlobalKey>.generate(widget.segments.length, (_) => GlobalKey());
      _rects = null;
    }
    return _keys;
  }

  /// Reads the pills' rects after layout, and rebuilds only when one moved (a label changed, the width changed).
  void _measure() {
    if (!mounted) return;
    final RenderObject? stack = _stackKey.currentContext?.findRenderObject();
    if (stack is! RenderBox || !stack.hasSize) return;
    final List<Rect> rects = <Rect>[];
    for (final GlobalKey key in _keys) {
      final RenderObject? pill = key.currentContext?.findRenderObject();
      if (pill is! RenderBox || !pill.hasSize) return;
      rects.add(pill.localToGlobal(Offset.zero, ancestor: stack) & pill.size);
    }
    final List<Rect>? old = _rects;
    if (old != null && old.length == rects.length && <int>[for (int i = 0; i < rects.length; i++) i].every((int i) => old[i] == rects[i])) return;
    setState(() => _rects = rects);
  }

  void _dragTo(Offset global) {
    final RenderObject? stack = _stackKey.currentContext?.findRenderObject();
    final List<Rect>? rects = _rects;
    if (stack is! RenderBox || rects == null || rects.isEmpty) return;
    final double x = stack.globalToLocal(global).dx.clamp(rects.first.left, rects.last.right);
    setState(() => _dragX = x);

    final int index = rects.indexWhere((Rect rect) => x >= rect.left && x <= rect.right);
    if (index < 0) return;
    final T value = widget.segments[index].value;
    if (value == (_dragged ?? widget.selected)) return;
    _dragged = value;
    SdMotionV6.selection();
    widget.onChanged(value);
  }

  void _release() {
    if (_dragX == null) return;
    setState(() {
      _dragX = null;
      _dragged = null;
    });
  }

  /// The thumb: on the selected pill at rest; while dragging, centred on the finger, its width eased between the two
  /// pills the finger is between, and kept inside the track.
  Rect _thumb(List<Rect> rects) {
    final int selected = widget.segments.indexWhere((SdSegmentV6<T> segment) => segment.value == widget.selected);
    final Rect home = rects[selected < 0 ? 0 : selected];
    final double? x = _dragX;
    if (x == null) return home;

    double width = rects.first.width;
    for (int i = 0; i < rects.length; i++) {
      if (x <= rects[i].center.dx) {
        if (i == 0) {
          width = rects[0].width;
        } else {
          final double t = (x - rects[i - 1].center.dx) / (rects[i].center.dx - rects[i - 1].center.dx);
          width = lerpDouble(rects[i - 1].width, rects[i].width, t) ?? rects[i].width;
        }
        break;
      }
      width = rects[i].width;
    }
    final double left = (x - width / 2).clamp(rects.first.left, rects.last.right - width);
    return Rect.fromLTWH(left, home.top, width, home.height);
  }

  @override
  Widget build(BuildContext context) {
    final SdThemeV6 theme = context.sdTheme6;
    final BorderRadius radius = BorderRadius.circular(SdSpacingConstant.r999);
    final List<GlobalKey> keys = _pillKeys;
    final List<Rect>? rects = _rects;
    WidgetsBinding.instance.addPostFrameCallback((_) => _measure());

    // Every pill at one width and every label at one size; full width splits evenly, shrink-wrapped fits the widest label.
    // Only a control too narrow for its widest label shrinks the labels, all by one factor.
    final Widget labels = LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final TextStyle style = SdTextStyleV6.bodyStrong(theme);
        final TextScaler scaler = MediaQuery.textScalerOf(context);
        final double inset = SdSpacingConstant.w8 * 2;
        final List<double> textWidths = <double>[
          for (final SdSegmentV6<T> segment in widget.segments)
            (TextPainter(text: TextSpan(text: segment.label, style: style), textDirection: Directionality.of(context), textScaler: scaler, maxLines: 1)..layout()).width,
        ];
        final int count = textWidths.length;
        final double widest = textWidths.fold<double>(0, math.max);
        final double available = constraints.maxWidth;
        final double scale = available.isFinite && (widest + inset) * count > available ? ((available / count - inset) / widest).clamp(0.5, 1) : 1;
        final double natural = widest * scale + inset;
        // Never wider than the track: a full-width control always splits it evenly.
        final double pill = !available.isFinite ? natural : (widget.shrinkWrap ? math.min(natural, available / count) : available / count);

        return Row(
          mainAxisSize: widget.shrinkWrap ? MainAxisSize.min : MainAxisSize.max,
          children: <Widget>[
            for (final (int index, SdSegmentV6<T> segment) in widget.segments.indexed)
              _SegmentPill<T>(
                key: keys[index],
                segment: segment,
                selected: segment.value == widget.selected,
                paintBackground: rects == null,
                width: pill,
                fontScale: scale,
                onTap: () => widget.onChanged(segment.value),
              ),
          ],
        );
      },
    );

    final Widget track = GestureDetector(
      behavior: HitTestBehavior.opaque,
      onHorizontalDragStart: (DragStartDetails details) {
        _dragged = null;
        _dragTo(details.globalPosition);
      },
      onHorizontalDragUpdate: (DragUpdateDetails details) => _dragTo(details.globalPosition),
      onHorizontalDragEnd: (_) => _release(),
      onHorizontalDragCancel: _release,
      child: Padding(
        padding: EdgeInsets.all(SdSpacingConstant.w4),
        child: Stack(
          key: _stackKey,
          children: <Widget>[
            if (rects != null && rects.length == widget.segments.length)
              Builder(
                builder: (BuildContext context) {
                  final Rect thumb = _thumb(rects);
                  return AnimatedPositioned.fromRect(
                    // Glued to the finger while it drags, a short settle once it lets go or a tap moves it.
                    duration: _dragX == null ? SdMotionV6.of(context, SdMotionV6.fast) : Duration.zero,
                    curve: SdMotionV6.enter,
                    rect: thumb,
                    child: DecoratedBox(decoration: BoxDecoration(color: theme.segmentOn, borderRadius: radius)),
                  );
                },
              ),
            labels,
          ],
        ),
      ),
    );

    if (context.sdLook6.glass) return SdGlassV6(borderRadius: radius, tint: theme.glassTrack, child: track);

    return DecoratedBox(decoration: BoxDecoration(color: theme.segment, borderRadius: radius), child: track);
  }
}
