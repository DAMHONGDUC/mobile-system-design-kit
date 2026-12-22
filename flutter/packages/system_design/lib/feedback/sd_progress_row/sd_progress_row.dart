import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

/// How much of a whole: [label] and [value] over a track filled to [fraction].
class SDProgressRow extends StatelessWidget {
  const SDProgressRow({super.key, required this.label, required this.value, required this.fraction, this.tone});

  final String label;

  /// Already formatted, such as "12 of 40".
  final String value;

  /// 0 to 1; anything outside is held at the nearest end.
  final double fraction;

  /// Colour of the filled part; null is the primary colour.
  final Color? tone;

  @override
  Widget build(BuildContext context) {
    final SDTheme theme = context.sdTheme;
    final BorderRadius round = BorderRadius.circular(SDSpacingConstant.r999);

    return MergeSemantics(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis, style: SDTextStyle.caption(theme))),
              SizedBox(width: SDSpacingConstant.w12),
              Text(value, style: SDTextStyle.captionStrong(theme).copyWith(color: theme.ink, fontFeatures: SDTextStyle.tabular)),
            ],
          ),
          SizedBox(height: SDSpacingConstant.h6),
          DecoratedBox(
            decoration: BoxDecoration(color: theme.track, borderRadius: round),
            child: SizedBox(
              height: SDSpacingConstant.h8,
              child: TweenAnimationBuilder<double>(
                tween: Tween<double>(end: fraction.clamp(0, 1).toDouble()),
                duration: SDMotion.of(context, SDMotion.base),
                curve: SDMotion.enter,
                builder: (BuildContext _, double shown, Widget? fill) {
                  return FractionallySizedBox(alignment: AlignmentDirectional.centerStart, widthFactor: shown, child: fill);
                },
                child: DecoratedBox(decoration: BoxDecoration(color: tone ?? theme.primary, borderRadius: round)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
