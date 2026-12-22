import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_design/system_design.dart';

import 'support/host.dart';

Future<void> _show(WidgetTester tester, List<String> messages, {VoidCallback? onUnder}) async {
  late BuildContext page;

  await pumpHost(
    tester,
    Builder(
      builder: (BuildContext context) {
        page = context;

        return GestureDetector(behavior: HitTestBehavior.opaque, onTap: onUnder, child: const SizedBox.expand());
      },
    ),
  );
  for (final String message in messages) {
    SDNotice(message: message).show(page);
  }
  await tester.pump();
}

void main() {
  testWidgets('a notice leaves on its own', (WidgetTester tester) async {
    await _show(tester, <String>['Saved']);
    expect(find.text('Saved'), findsOneWidget);

    await tester.pump(SDNotice.visibleFor);
    await tester.pump();
    expect(find.text('Saved'), findsNothing);
  });

  testWidgets('a new notice takes the place of the one before', (WidgetTester tester) async {
    await _show(tester, <String>['One', 'Two']);

    expect(find.text('One'), findsNothing);
    expect(find.text('Two'), findsOneWidget);
    await tester.pump(SDNotice.visibleFor);
  });

  testWidgets('dismiss takes it away at once', (WidgetTester tester) async {
    await _show(tester, <String>['Saved']);
    SDNotice.dismiss();
    await tester.pump();

    expect(find.text('Saved'), findsNothing);
  });

  testWidgets('a tap on a notice reaches what is under it', (WidgetTester tester) async {
    int taps = 0;

    await _show(tester, <String>['Saved'], onUnder: () => taps++);
    await tester.tapAt(tester.getCenter(find.text('Saved')));

    expect(taps, 1);
    await tester.pump(SDNotice.visibleFor);
  });

  testWidgets('a swipe up or sideways throws it away, a swipe down does not', (WidgetTester tester) async {
    for (final (Offset swipe, bool stays) in <(Offset, bool)>[(const Offset(0, -80), false), (const Offset(120, 0), false), (const Offset(0, 120), true)]) {
      await _show(tester, <String>['Saved']);
      await tester.dragFrom(tester.getCenter(find.text('Saved')), swipe);
      await tester.pump();

      expect(find.text('Saved'), stays ? findsOneWidget : findsNothing);
      await tester.pump(SDNotice.visibleFor);
      await tester.pump();
    }
  });

  testWidgets('an action runs once, takes the notice away, and stays up longer', (WidgetTester tester) async {
    int undone = 0;
    late BuildContext page;

    await pumpHost(tester, Builder(builder: (BuildContext context) {
      page = context;

      return const SizedBox.expand();
    }));
    SDNotice(message: 'Removed', actionLabel: 'Undo', onAction: () => undone++).show(page);
    await tester.pump();
    await tester.pump(SDNotice.visibleFor);
    await tester.tap(find.text('Undo'));
    await tester.pump();

    expect(undone, 1);
    expect(find.text('Removed'), findsNothing);
  });
}
