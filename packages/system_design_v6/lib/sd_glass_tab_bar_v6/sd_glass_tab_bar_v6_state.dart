part of 'sd_glass_tab_bar_v6.dart';

class _SdGlassTabBarV6State extends State<SdGlassTabBarV6> {
  /// The tab under the finger while dragging; null otherwise.
  int? _carried;

  @override
  Widget build(BuildContext context) {
    final SdThemeV6 theme = context.sdTheme6;
    final int shown = _carried ?? widget.selected;
    final double inset = SdSpacingConstant.w4;

    return SdGlassV6(
      borderRadius: BorderRadius.circular(SdSpacingConstant.r999),
      tint: theme.glassClear,
      child: SizedBox(
        height: SdDimensionV6.navHeight,
        child: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            final double slot = constraints.maxWidth / (widget.tabs.length + 1);

            return GestureDetector(
              behavior: HitTestBehavior.opaque,
              onHorizontalDragStart: (DragStartDetails details) => _carry(details.localPosition.dx, slot),
              onHorizontalDragUpdate: (DragUpdateDetails details) => _carry(details.localPosition.dx, slot),
              onHorizontalDragEnd: (DragEndDetails _) => _release(),
              onHorizontalDragCancel: () => setState(() => _carried = null),
              child: Stack(
                children: <Widget>[
                  AnimatedPositioned(
                    duration: SdMotionV6.of(context, SdMotionV6.base),
                    curve: SdMotionV6.enter,
                    left: slot * widget.slotOf(shown) + inset,
                    top: inset,
                    bottom: inset,
                    width: slot - inset * 2,
                    child: AnimatedScale(
                      duration: SdMotionV6.of(context, SdMotionV6.fast),
                      scale: _carried == null ? 1 : SdGlassTabBarV6.carriedScale,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: theme.glassLens,
                          borderRadius: BorderRadius.circular(SdSpacingConstant.r999),
                          border: Border.all(color: theme.glassEdge, width: SdSpacingConstant.h2 / 2),
                        ),
                      ),
                    ),
                  ),
                  Row(
                    children: <Widget>[
                      for (final (int index, SdGlassTabV6 tab) in widget.tabs.indexed) ...<Widget>[
                        if (index == widget.centerSlot) Expanded(child: Center(child: widget.center)),
                        Expanded(
                          child: _GlassTabItem(tab: tab, selected: index == shown, onTap: () => widget.onSelect(index)),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  void _carry(double dx, double slot) {
    final int at = (dx / slot).floor().clamp(0, widget.tabs.length);

    // Over the middle slot the lens stays where it was.
    if (at == widget.centerSlot) return;
    final int index = at < widget.centerSlot ? at : at - 1;

    if (index == _carried) return;
    SdMotionV6.selection();
    setState(() => _carried = index);
  }

  void _release() {
    final int? index = _carried;

    setState(() => _carried = null);
    if (index != null) widget.onSelect(index);
  }
}
