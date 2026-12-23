import 'dart:ui' show SemanticsAction;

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

  testWidgets('a screen reader can activate every control that reads out its own label', (WidgetTester tester) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    final Map<String, Widget> controls = <String, Widget>{
      'Floating': SDFloatingButton(icon: Icons.add, label: 'Floating', onTap: () {}),
      'Glass': SDGlassActionButton(icon: Icons.add, label: 'Glass', onTap: () {}),
      'Round': SDRoundButton(icon: Icons.add, label: 'Round', onTap: () {}),
      'Pressable': SDPressableScale(label: 'Pressable', onTap: () {}, child: const Text('x')),
      'Tick': SDCheckbox(label: 'Tick', value: false, onChanged: (bool _) {}),
      'Chip': SDChoiceChip(label: 'Chip', selected: false, onTap: () {}),
      'Sort, Newest': SDOptionRow<int>(
        label: 'Sort',
        options: const <SDOption<int>>[SDOption<int>(1, 'Newest')],
        selected: 1,
        onChanged: (int _) {},
        closeLabel: 'Close',
      ),
    };

    for (final MapEntry<String, Widget> control in controls.entries) {
      await pumpHost(tester, control.value);
      expect(tester.getSemantics(find.bySemanticsLabel(control.key)).getSemanticsData().hasAction(SemanticsAction.tap), isTrue, reason: control.key);
    }
    semantics.dispose();
  });

  testWidgets('a button with an icon keeps its size while it waits', (WidgetTester tester) async {
    await pumpHost(tester, SDButton(label: 'Save', icon: Icons.check, onPressed: () {}));
    final Size idle = tester.getSize(find.byType(SDButton));

    await pumpHost(tester, SDButton(label: 'Save', icon: Icons.check, busy: true, onPressed: () {}));
    expect(tester.getSize(find.byType(SDButton)), idle);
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
