part of 'sd_glass_tab_bar.dart';

class _SDGlassTabBarState extends State<SDGlassTabBar> {
  /// The tab under the finger while dragging; null otherwise.
  int? _carried;

  @override
  Widget build(BuildContext context) {
    final SDTheme theme = context.sdTheme;
    final int shown = _carried ?? widget.selected;
    final double inset = SDSpacingConstant.w4;

    return SDGlass(
      borderRadius: BorderRadius.circular(SDSpacingConstant.r999),
      tint: theme.glassClear,
      child: SizedBox(
        height: SDDimension.navHeight,
        child: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            final double slot = constraints.maxWidth / widget.slots;

            return GestureDetector(
              behavior: HitTestBehavior.opaque,
              onHorizontalDragStart: (DragStartDetails details) => _carry(details.localPosition.dx, slot),
              onHorizontalDragUpdate: (DragUpdateDetails details) => _carry(details.localPosition.dx, slot),
              onHorizontalDragEnd: (DragEndDetails _) => _release(),
              onHorizontalDragCancel: () => setState(() => _carried = null),
              child: Stack(
                children: <Widget>[
                  AnimatedPositioned(
                    duration: SDMotion.of(context, SDMotion.base),
                    curve: SDMotion.enter,
                    left: slot * widget.slotOf(shown) + inset,
                    top: inset,
                    bottom: inset,
                    width: slot - inset * 2,
                    child: AnimatedScale(
                      duration: SDMotion.of(context, SDMotion.fast),
                      scale: _carried == null ? 1 : SDGlassTabBar.carriedScale,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: theme.glassLens,
                          borderRadius: BorderRadius.circular(SDSpacingConstant.r999),
                          border: Border.all(color: theme.glassEdge, width: SDSpacingConstant.h2 / 2),
                        ),
                      ),
                    ),
                  ),
                  Row(
                    children: <Widget>[
                      for (final (int index, SDGlassTab tab) in widget.tabs.indexed) ...<Widget>[
                        if (widget.center case final Widget center when index == widget.centerSlot) Expanded(child: Center(child: center)),
                        Expanded(
                          child: _GlassTabItem(tab: tab, selected: index == shown, showLabel: widget.showLabels, onTap: () => widget.onSelect(index)),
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
    final int at = (dx / slot).floor().clamp(0, widget.slots - 1);

    // Over the middle slot the lens stays where it was.
    if (widget.center != null && at == widget.centerSlot) return;
    final int index = widget.center == null || at < widget.centerSlot ? at : at - 1;

    if (index == _carried) return;
    SDMotion.selection();
    setState(() => _carried = index);
  }

  void _release() {
    final int? index = _carried;

    setState(() => _carried = null);
    if (index != null) widget.onSelect(index);
  }
}
