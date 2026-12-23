import 'package:material_ui/material_ui.dart';
import 'package:system_design/system_design.dart';
import 'package:system_design_charts/system_design_charts.dart';

import '../demo.dart';
import '../gallery_entry.dart';

List<SDDonutSlice> _slices(SDTheme theme) => <SDDonutSlice>[
  SDDonutSlice(value: 5, color: theme.primary, label: 'Food'),
  SDDonutSlice(value: 3, color: theme.success, label: 'Transport'),
  SDDonutSlice(value: 2, color: theme.warning, label: 'Home'),
  SDDonutSlice(value: 0, color: theme.danger, label: 'Never drawn'),
];

final GalleryGroup chartsGroup = GalleryGroup('Charts (add-on)', <GalleryEntry>[
  GalleryEntry(
    'SDBarChart',
    (BuildContext _) {
      return SDCardSection(
        title: 'Days with an attack',
        child: SDChartFrame(
          summary: 'Seven in March, the most of four months',
          child: SDBarChart(
            tooltip: (double value) => '${value.toInt()} days',
            bars: const <SDBar>[SDBar(value: 3, label: 'Jan'), SDBar(value: 5, label: 'Feb'), SDBar(value: 7, label: 'Mar'), SDBar(value: 2, label: 'Apr')],
          ),
        ),
      );
    },
  ),
  GalleryEntry(
    'SDDonutChart',
    (BuildContext context) {
      return SDCard(
        child: SDChartFrame(
          summary: 'Food is half of all spending',
          child: SDDonutChart(slices: _slices(context.sdTheme), center: const SDText('10', kind: SDTextKind.title)),
        ),
      );
    },
  ),
  GalleryEntry('SDDonutLegend', (BuildContext context) {
    return Samples(<Widget>[SDDonutLegend(slices: _slices(context.sdTheme))]);
  }),
]);
