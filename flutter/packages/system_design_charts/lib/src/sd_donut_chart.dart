import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

/// One part of the whole; [label] is what the legend calls it.
final class SDDonutSlice {
  const SDDonutSlice({required this.value, required this.color, required this.label});

  final double value;
  final Color color;
  final String label;
}

/// Shares of a whole, with room in the middle for the total. Pair it with an SDDonutLegend: colour alone names nothing.
class SDDonutChart extends StatelessWidget {
  const SDDonutChart({super.key, required this.slices, this.center});

  final List<SDDonutSlice> slices;

  /// Drawn in the hole, such as the total.
  final Widget? center;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: <Widget>[
        PieChart(
          duration: SDMotion.of(context, SDMotion.base),
          PieChartData(
            startDegreeOffset: -90,
            sectionsSpace: SDSpacingConstant.w2,
            centerSpaceRadius: SDSpacingConstant.r48,
            sections: <PieChartSectionData>[
              for (final SDDonutSlice slice in slices)
                if (slice.value > 0) PieChartSectionData(value: slice.value, color: slice.color, radius: SDSpacingConstant.r24, showTitle: false),
            ],
          ),
        ),
        ?center,
      ],
    );
  }
}
