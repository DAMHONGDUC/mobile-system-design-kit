import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

/// Axes, grid and tooltip every chart shares; an app's own fl_chart plot takes them from here too.
final class SDChartStyle {
  static double get plotHeight => SDSpacingConstant.h160;
  static double get leftAxisWidth => SDSpacingConstant.w28;
  static double get bottomAxisHeight => SDSpacingConstant.h24;

  static TextStyle axisLabel(SDTheme theme) => SDTextStyle.note(theme).copyWith(fontFeatures: SDTextStyle.tabular);

  static TextStyle tooltipLabel(SDTheme theme) => SDTextStyle.captionStrong(theme).copyWith(color: theme.ink);

  /// Faint lines across, none down: the eye follows the values, not a cage.
  static FlGridData grid(SDTheme theme, {double? interval}) => FlGridData(
    drawVerticalLine: false,
    horizontalInterval: interval,
    getDrawingHorizontalLine: (double _) => FlLine(color: theme.line, strokeWidth: SDDimension.hairline),
  );

  /// Values up the left, a name under each point; [label] returns null where none fits.
  static FlTitlesData titles(SDTheme theme, {required String Function(double value) value, required String? Function(int index) label, double? interval}) => FlTitlesData(
    topTitles: const AxisTitles(),
    rightTitles: const AxisTitles(),
    leftTitles: AxisTitles(
      sideTitles: SideTitles(
        showTitles: true,
        interval: interval,
        reservedSize: leftAxisWidth,
        // The top of the axis is headroom, not a value.
        getTitlesWidget: (double at, TitleMeta meta) {
          return at == meta.max ? const SizedBox.shrink() : Text(value(at), style: axisLabel(theme));
        },
      ),
    ),
    bottomTitles: AxisTitles(
      sideTitles: SideTitles(
        showTitles: true,
        reservedSize: bottomAxisHeight,
        getTitlesWidget: (double at, TitleMeta _) {
          return Padding(
            padding: EdgeInsets.only(top: SDSpacingConstant.h6),
            child: Text(label(at.toInt()) ?? '', style: axisLabel(theme)),
          );
        },
      ),
    ),
  );
}
