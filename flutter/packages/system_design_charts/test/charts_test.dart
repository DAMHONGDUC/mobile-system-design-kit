import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_design_charts/system_design_charts.dart';
import 'package:system_design_theme/system_design_theme.dart';

const Color _ink = Color(0xFF101010);
const Color _paper = Color(0xFFFFFFFF);

const SDTheme _theme = SDTheme(
  background: _paper, surface: _paper, ink: _ink, muted: _ink, faint: _ink, hint: _ink, line: _ink, track: _ink, segment: _ink, segmentOn: _paper, //
  chip: _paper, primary: Color(0xFF0044CC), onPrimary: _paper, accentSoft: _paper, success: _ink, successSoft: _paper, warning: _ink, danger: _ink, glassLight: _paper,
);

Future<void> _pump(WidgetTester tester, Widget child) => tester.pumpWidget(
  ScreenUtilInit(
    designSize: const Size(390, 844),
    builder: (BuildContext _, Widget? _) {
      return MaterialApp(
        theme: ThemeData(extensions: const <ThemeExtension<dynamic>>[_theme]),
        home: Scaffold(body: Center(child: child)),
      );
    },
  ),
);

void main() {
  testWidgets('a chart is read out as its summary alone', (WidgetTester tester) async {
    final SemanticsHandle semantics = tester.ensureSemantics();

    await _pump(tester, SDChartFrame(summary: 'Most in March', child: SDBarChart(tooltip: (double value) => '$value', bars: const <SDBar>[SDBar(value: 2, label: 'Mar')])));

    expect(find.bySemanticsLabel('Most in March'), findsOneWidget);
    expect(find.bySemanticsLabel('Mar'), findsNothing);
    semantics.dispose();
  });

  testWidgets('a chart with no bars still has an axis to stand on', (WidgetTester tester) async {
    await _pump(tester, SizedBox(height: 160, child: SDBarChart(tooltip: (double value) => '$value', bars: const <SDBar>[])));

    expect(tester.widget<BarChart>(find.byType(BarChart)).data.maxY, 1 + SDBarChart.headroom);
  });

  testWidgets('an empty slice is in neither the donut nor its legend', (WidgetTester tester) async {
    const List<SDDonutSlice> slices = <SDDonutSlice>[SDDonutSlice(value: 1, color: _ink, label: 'Food'), SDDonutSlice(value: 0, color: _ink, label: 'Home')];

    await _pump(tester, const Column(children: <Widget>[SizedBox(height: 200, child: SDDonutChart(slices: slices)), SDDonutLegend(slices: slices)]));

    expect(tester.widget<PieChart>(find.byType(PieChart)).data.sections, hasLength(1));
    expect(find.text('Home'), findsNothing);
  });
}
