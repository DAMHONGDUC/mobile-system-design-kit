import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

import 'sd_chart_style.dart';

/// One bar; a null [label] leaves its place on the axis blank.
final class SDBar {
  const SDBar({required this.value, this.label});

  final double value;
  final String? label;
}

/// Counts side by side in one colour, whole numbers on the axis.
class SDBarChart extends StatelessWidget {
  const SDBarChart({super.key, required this.bars, required this.tooltip, this.color});

  /// Room over the tallest bar, in its own unit.
  static const double headroom = 0.5;

  /// About how many lines the grid has.
  static const int targetTicks = 4;

  final List<SDBar> bars;

  /// What a touched bar says, already localized ("3 days").
  final String Function(double value) tooltip;

  /// Null is the primary colour.
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final SDTheme theme = context.sdTheme;
    final double top = bars.fold(0, (double most, SDBar bar) => math.max(most, bar.value));
    final double interval = math.max(1, (top / targetTicks).ceilToDouble());

    return BarChart(
      duration: SDMotion.of(context, SDMotion.base),
      BarChartData(
        maxY: math.max(top, 1) + headroom,
        alignment: BarChartAlignment.spaceAround,
        gridData: SDChartStyle.grid(theme, interval: interval),
        borderData: FlBorderData(show: false),
        titlesData: SDChartStyle.titles(
          theme,
          interval: interval,
          value: (double value) => '${value.toInt()}',
          label: (int index) => index < 0 || index >= bars.length ? null : bars[index].label,
        ),
        barTouchData: BarTouchData(
          touchTooltipData: BarTouchTooltipData(
            getTooltipColor: (BarChartGroupData _) => theme.chip,
            getTooltipItem: (BarChartGroupData _, int _, BarChartRodData rod, int _) => BarTooltipItem(tooltip(rod.toY), SDChartStyle.tooltipLabel(theme)),
          ),
        ),
        barGroups: <BarChartGroupData>[
          for (final (int index, SDBar bar) in bars.indexed)
            BarChartGroupData(
              x: index,
              barRods: <BarChartRodData>[
                BarChartRodData(
                  toY: bar.value,
                  width: SDSpacingConstant.w14,
                  color: color ?? theme.primary,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(SDSpacingConstant.r4)),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
