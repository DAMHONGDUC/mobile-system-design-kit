part of 'sd_segmented.dart';

class _SegmentPill<T> extends StatelessWidget {
  const _SegmentPill({
    super.key,
    required this.segment,
    required this.selected,
    required this.paintBackground,
    required this.width,
    required this.fontScale,
    required this.onTap,
  });

  final SDSegment<T> segment;
  final bool selected;

  /// Only before the thumb is measured: the selected pill paints the thumb's colour itself for that first frame.
  final bool paintBackground;

  /// Worked out by the control for all its pills at once, so they share one text size.
  final double width;
  final double fontScale;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final SDTheme theme = context.sdTheme;
    final TextStyle base = SDTextStyle.bodyStrong(theme);

    return Semantics(
      selected: selected,
      button: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          SDMotion.selection();
          onTap();
        },
        child: Container(
          width: width,
          height: SDDimension.segmentHeight,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected && paintBackground ? theme.segmentOn : Colors.transparent,
            borderRadius: BorderRadius.circular(SDSpacingConstant.r999),
          ),
          child: AnimatedDefaultTextStyle(
            duration: SDMotion.of(context, SDMotion.fast),
            style: base.copyWith(color: selected ? theme.ink : theme.muted, fontSize: (base.fontSize ?? 14) * fontScale),
            child: Text(segment.label, maxLines: 1, softWrap: false, overflow: TextOverflow.visible),
          ),
        ),
      ),
    );
  }
}
