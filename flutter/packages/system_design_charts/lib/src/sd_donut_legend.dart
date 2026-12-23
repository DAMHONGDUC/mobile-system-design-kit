import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

import 'sd_donut_chart.dart';

/// The names of a donut's slices, each beside its colour; empty slices are left out, as in the chart.
class SDDonutLegend extends StatelessWidget {
  const SDDonutLegend({super.key, required this.slices});

  final List<SDDonutSlice> slices;

  @override
  Widget build(BuildContext context) {
    final SDTheme theme = context.sdTheme;

    return Wrap(
      spacing: SDSpacingConstant.w16,
      runSpacing: SDSpacingConstant.h8,
      children: <Widget>[
        for (final SDDonutSlice slice in slices)
          if (slice.value > 0)
            Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Container(
                  width: SDSpacingConstant.r8,
                  height: SDSpacingConstant.r8,
                  decoration: BoxDecoration(color: slice.color, shape: BoxShape.circle),
                ),
                SizedBox(width: SDSpacingConstant.w6),
                Flexible(child: Text(slice.label, style: SDTextStyle.caption(theme))),
              ],
            ),
      ],
    );
  }
}
