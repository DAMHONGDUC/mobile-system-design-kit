import 'dart:math' as math;
import 'dart:ui' show lerpDouble;

import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

import '../../surfaces/sd_glass/sd_glass.dart';

part 'sd_segmented_pill.dart';
part 'sd_segmented_state.dart';

/// One option of an [SDSegmented]: a short label, no icon, so every segmented control reads the same.
final class SDSegment<T> {
  const SDSegment(this.value, this.label);

  final T value;
  final String label;
}

/// The one segmented control: the same track, pill size, text and feedback everywhere.
/// Tap a segment or slide along the track; the thumb follows the finger and settles on release, like a switch.
class SDSegmented<T> extends StatefulWidget {
  const SDSegmented({super.key, required this.segments, required this.selected, required this.onChanged, this.shrinkWrap = false});

  final List<SDSegment<T>> segments;
  final T selected;
  final ValueChanged<T> onChanged;

  /// As wide as its labels, for a control in a header or at the end of a row; otherwise the segments share the full width.
  final bool shrinkWrap;

  @override
  State<SDSegmented<T>> createState() => _SDSegmentedState<T>();
}
