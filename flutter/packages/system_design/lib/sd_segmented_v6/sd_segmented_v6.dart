import 'dart:math' as math;
import 'dart:ui' show lerpDouble;

import 'package:material_ui/material_ui.dart';
import 'package:system_design_core/core.dart';

import '../sd_dimension_v6/sd_dimension_v6.dart';
import '../sd_glass_v6/sd_glass_v6.dart';
import '../sd_look_v6/sd_look_v6.dart';
import '../sd_motion_v6/sd_motion_v6.dart';
import '../sd_text_style_v6/sd_text_style_v6.dart';
import '../sd_theme_v6/sd_theme_v6.dart';

part 'sd_segmented_v6_pill.dart';
part 'sd_segmented_v6_state.dart';

/// One option of an [SdSegmentedV6]: a short label, no icon, so every segmented control reads the same.
final class SdSegmentV6<T> {
  const SdSegmentV6(this.value, this.label);

  final T value;
  final String label;
}

/// The one segmented control: the same track, pill size, text and feedback everywhere.
/// Tap a segment or slide along the track; the thumb follows the finger and settles on release, like a switch.
class SdSegmentedV6<T> extends StatefulWidget {
  const SdSegmentedV6({super.key, required this.segments, required this.selected, required this.onChanged, this.shrinkWrap = false});

  final List<SdSegmentV6<T>> segments;
  final T selected;
  final ValueChanged<T> onChanged;

  /// As wide as its labels, for a control in a header or at the end of a row; otherwise the segments share the full width.
  final bool shrinkWrap;

  @override
  State<SdSegmentedV6<T>> createState() => _SdSegmentedV6State<T>();
}
