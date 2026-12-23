import 'dart:async';


import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_design/system_design.dart';

import 'support/host.dart';

void main() {
  testWidgets('a host palette that extends the theme is what the widgets read', (WidgetTester tester) async {
    late SDTheme read;

    await pumpHost(tester, Builder(builder: (BuildContext context) {
      read = context.sdTheme;

      return const SizedBox();
    }));

    expect(read, isA<HostTheme>());
  });

  testWidgets('a segmented control reports the segment tapped', (WidgetTester tester) async {
    int? picked;

    await pumpHost(tester, SDSegmented<int>(
      segments: const <SDSegment<int>>[SDSegment<int>(1, 'One'), SDSegment<int>(2, 'Two')],
      selected: 1,
      onChanged: (int value) => picked = value,
    ));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Two'));

    expect(picked, 2);
  });

  testWidgets('the header bar reads out the label it is given and leaves through the callback', (WidgetTester tester) async {
    int left = 0;

    await pumpHost(tester, SDHeaderBar(title: 'Wallets', leadingLabel: 'Back', onLeading: () => left++));
    await tester.tap(find.byType(SDRoundButton));

    expect(find.text('Wallets'), findsOneWidget);
    expect(find.bySemanticsLabel('Back'), findsOneWidget);
    expect(left, 1);
  });

  testWidgets('an option sheet closes with the picked value, or null from its close button', (WidgetTester tester) async {
    late BuildContext host;
    const SDOptionSheet<int> sheet = SDOptionSheet<int>(
      title: 'Repeat',
      options: <SDOption<int>>[SDOption<int>(1, 'Weekly'), SDOption<int>(2, 'Monthly')],
      selected: 1,
    );

    await pumpHost(tester, Builder(builder: (BuildContext context) {
      host = context;

      return const SizedBox();
    }));

    final Future<int?> picked = sheet.show(host, closeLabel: 'Close');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Monthly'));
    await tester.pumpAndSettle();
    expect(await picked, 2);

    final Future<int?> closed = sheet.show(host, closeLabel: 'Close');
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Close'));
    await tester.pumpAndSettle();
    expect(await closed, isNull);
  });

  testWidgets('a sheet with a body to drag stays when it is dragged, and still closes', (WidgetTester tester) async {
    late BuildContext host;

    await pumpHost(tester, Builder(builder: (BuildContext context) {
      host = context;

      return const SizedBox();
    }));

    unawaited(showSDSheet<void>(host, draggable: false, sheet: const SDSheet(closeLabel: 'Close', child: SizedBox(height: 200))));
    await tester.pumpAndSettle();
    await tester.drag(find.byType(SDSheet), const Offset(0, 400));
    await tester.pumpAndSettle();
    expect(find.byType(SDSheet), findsOneWidget);

    await tester.tap(find.byTooltip('Close'));
    await tester.pumpAndSettle();
    expect(find.byType(SDSheet), findsNothing);
  });

  testWidgets('the floating button is glass only in the glass look', (WidgetTester tester) async {
    final SDFloatingButton button = SDFloatingButton(icon: SDGlyph.add, label: 'Add', onTap: () {});

    await pumpHost(tester, button);
    expect(find.byType(SDGlassActionButton), findsNothing);

    await pumpHost(tester, button, style: SDStyle.glass);
    await tester.pumpAndSettle();
    expect(find.byType(SDGlassActionButton), findsOneWidget);
  });

  testWidgets('a button is read out as one, and as off when it is off', (WidgetTester tester) async {
    final SemanticsHandle semantics = tester.ensureSemantics();

    await pumpHost(tester, Column(children: <Widget>[SDButton(label: 'Save', onPressed: () {}), const SDButton(label: 'Skip', onPressed: null)]));

    expect(tester.getSemantics(find.text('Save')), isSemantics(label: 'Save', isButton: true, isEnabled: true, hasTapAction: true));
    expect(tester.getSemantics(find.text('Skip')), isSemantics(label: 'Skip', isButton: true, isEnabled: false));
    semantics.dispose();
  });
}
