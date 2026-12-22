part of 'sd_segmented_v6.dart';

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

  final SdSegmentV6<T> segment;
  final bool selected;

  /// Only before the thumb is measured: the selected pill paints the thumb's colour itself for that first frame.
  final bool paintBackground;

  /// Worked out by the control for all its pills at once, so they share one text size.
  final double width;
  final double fontScale;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final SdThemeV6 theme = context.sdTheme6;
    final TextStyle base = SdTextStyleV6.bodyStrong(theme);

    return Semantics(
      selected: selected,
      button: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          SdMotionV6.selection();
          onTap();
        },
        child: Container(
          width: width,
          height: SdDimensionV6.segmentHeight,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected && paintBackground ? theme.segmentOn : Colors.transparent,
            borderRadius: BorderRadius.circular(SdSpacingConstant.r999),
          ),
          child: AnimatedDefaultTextStyle(
            duration: SdMotionV6.of(context, SdMotionV6.fast),
            style: base.copyWith(color: selected ? theme.ink : theme.muted, fontSize: (base.fontSize ?? 14) * fontScale),
            child: Text(segment.label, maxLines: 1, softWrap: false, overflow: TextOverflow.visible),
          ),
        ),
      ),
    );
  }
}
