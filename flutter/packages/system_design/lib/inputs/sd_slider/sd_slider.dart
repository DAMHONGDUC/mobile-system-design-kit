import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

/// A number set by dragging: its [label] and the value in words, [readout], over the track.
class SDSlider extends StatelessWidget {
  const SDSlider({super.key, required this.label, required this.readout, required this.value, required this.onChanged, this.min = 0, this.max = 1, this.divisions, this.tone});

  final String label;

  /// The value as the user reads it, already localized ("7 of 10"); also what a screen reader says.
  final String readout;
  final double value;
  final ValueChanged<double> onChanged;
  final double min;
  final double max;

  /// Steps along the track; null slides freely.
  final int? divisions;

  /// Colour of the value and the filled track; null is the primary colour.
  final Color? tone;

  @override
  Widget build(BuildContext context) {
    final SDTheme theme = context.sdTheme;
    final Color color = tone ?? theme.primary;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Row(
          children: <Widget>[
            Expanded(child: Text(label, style: SDTextStyle.body(theme).copyWith(color: theme.muted))),
            SizedBox(width: SDSpacingConstant.w12),
            Text(readout, style: SDTextStyle.amount(theme).copyWith(color: color)),
          ],
        ),
        SliderTheme(
          data: SliderThemeData(
            trackHeight: SDSpacingConstant.h4,
            activeTrackColor: color,
            inactiveTrackColor: theme.track,
            thumbColor: color,
            overlayColor: color.withValues(alpha: SDTheme.washOpacity),
            activeTickMarkColor: Colors.transparent,
            inactiveTickMarkColor: Colors.transparent,
            // Flat, like everything else: the thumb casts no shadow.
            thumbShape: RoundSliderThumbShape(enabledThumbRadius: SDSpacingConstant.r12, elevation: 0, pressedElevation: 0),
          ),
          child: Slider(
            value: value.clamp(min, max),
            min: min,
            max: max,
            divisions: divisions,
            semanticFormatterCallback: (double _) => readout,
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}
