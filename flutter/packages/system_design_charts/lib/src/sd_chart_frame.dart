import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

import 'sd_chart_style.dart';

/// The plot's area, read out as one sentence: a screen reader gets [summary], never a pile of axis numbers.
/// The title belongs to the card around it (SDCardSection).
class SDChartFrame extends StatelessWidget {
  const SDChartFrame({super.key, required this.summary, required this.child, this.height});

  /// What the chart says, in words ("12 attacks in May, most on Mondays").
  final String summary;
  final Widget child;

  /// [SDChartStyle.plotHeight] unless given, so every chart is as tall as the next.
  final double? height;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: summary,
      container: true,
      child: ExcludeSemantics(
        child: Padding(
          padding: EdgeInsets.all(SDSpacingConstant.w16),
          child: SizedBox(height: height ?? SDChartStyle.plotHeight, child: child),
        ),
      ),
    );
  }
}
