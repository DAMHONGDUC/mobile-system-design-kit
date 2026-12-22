part of 'sd_nav_panel.dart';

/// The panel's surface, laid out at full [width] and clipped, so nothing reflows while it slides.
class _NavPanelColumn extends StatelessWidget {
  const _NavPanelColumn({required this.width, required this.expanded, required this.children});

  final double width;

  /// Off, the column is on its way out: it takes no taps and is not read out.
  final bool expanded;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final SDTheme theme = context.sdTheme;

    return ClipRect(
      child: OverflowBox(
        alignment: AlignmentDirectional.topStart,
        minWidth: width,
        maxWidth: width,
        child: ExcludeSemantics(
          excluding: !expanded,
          child: IgnorePointer(
            ignoring: !expanded,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: theme.surface,
                border: BorderDirectional(end: BorderSide(color: theme.line, width: SDDimension.hairline)),
              ),
              child: SafeArea(
                right: false,
                child: ListView(padding: EdgeInsets.all(SDSpacingConstant.w12), children: children),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
