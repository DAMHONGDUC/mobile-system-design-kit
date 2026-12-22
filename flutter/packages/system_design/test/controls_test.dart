import 'package:flutter/gestures.dart' show kPressTimeout;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_design/system_design.dart';

import 'support/host.dart';

void main() {
  testWidgets('the whole checkbox row toggles it', (WidgetTester tester) async {
    bool? value;

    await pumpHost(tester, SDCheckbox(label: 'Videos', value: false, onChanged: (bool next) => value = next));
    await tester.tap(find.text('Videos'));

    expect(value, isTrue);
    expect(tester.getSize(find.byType(SDCheckbox)).height, greaterThanOrEqualTo(SDDimension.touchTarget));
  });

  testWidgets('clearing a search empties the field and reports it', (WidgetTester tester) async {
    final TextEditingController text = TextEditingController();
    final List<String> queries = <String>[];
    addTearDown(text.dispose);

    await pumpHost(tester, SDSearchField(controller: text, hint: 'Search', clearLabel: 'Clear', onChanged: queries.add));
    expect(find.byTooltip('Clear'), findsNothing);

    await tester.enterText(find.byType(TextField), 'tea');
    await tester.pump();
    await tester.tap(find.byTooltip('Clear'));

    expect(text.text, isEmpty);
    expect(queries, <String>['tea', '']);
  });

  testWidgets('a slider holds a value outside its range at the nearest end', (WidgetTester tester) async {
    await pumpHost(tester, SDSlider(label: 'Pain', readout: '10 of 10', value: 14, max: 10, onChanged: (double _) {}));

    expect(tester.widget<Slider>(find.byType(Slider)).value, 10);
  });

  testWidgets('a pressed child shrinks, and stays still under Reduce Motion', (WidgetTester tester) async {
    for (final bool reduced in <bool>[false, true]) {
      await pumpHost(
        tester,
        MediaQuery(
          data: MediaQueryData(disableAnimations: reduced),
          child: SDPressableScale(label: 'Open', onTap: () {}, child: const SizedBox.square(dimension: 80)),
        ),
      );
      final TestGesture finger = await tester.startGesture(tester.getCenter(find.byType(SDPressableScale)));
      await tester.pump(kPressTimeout);

      expect(tester.widget<AnimatedScale>(find.byType(AnimatedScale)).scale, reduced ? 1 : SDPressableScale.pressedScale);
      await finger.up();
      await tester.pumpAndSettle();
    }
  });

  testWidgets('the segmented control is as tall as SDDimension says', (WidgetTester tester) async {
    await pumpHost(tester, Center(child: SDSegmented<int>(segments: const <SDSegment<int>>[SDSegment<int>(0, 'One'), SDSegment<int>(1, 'Two')], selected: 0, onChanged: (int _) {})));

    expect(tester.getSize(find.byType(SDSegmented<int>)).height, closeTo(SDDimension.segmentedHeight, 0.01));
  });
}
