import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_design/system_design.dart';

import 'support/host.dart';

void main() {
  testWidgets('a busy button shows its ring and ignores a second tap', (WidgetTester tester) async {
    int taps = 0;

    await pumpHost(tester, SDButton(label: 'Save', busy: true, onPressed: () => taps++));
    await tester.tap(find.byType(SDButton));

    expect(find.byType(SDLoading), findsOneWidget);
    expect(taps, 0);
  });

  testWidgets('a labelled field is named above, starred when required, and off when disabled', (WidgetTester tester) async {
    final TextEditingController price = TextEditingController();
    addTearDown(price.dispose);

    await pumpHost(tester, SDTextField(controller: price, label: 'Price', isRequired: true, enabled: false));

    expect(find.textContaining('Price *', findRichText: true), findsOneWidget);
    expect(tester.widget<TextField>(find.byType(TextField)).enabled, isFalse);
  });

  testWidgets('a header without a way back has no round button, and its title can open something', (WidgetTester tester) async {
    int opened = 0;

    await pumpHost(tester, SDHeaderBar(title: 'My shop', large: true, onTitle: () => opened++));
    await tester.tap(find.text('My shop'));

    expect(find.byType(SDRoundButton), findsNothing);
    expect(opened, 1);
  });

  testWidgets('a header counts the control under its title in its height', (WidgetTester tester) async {
    const SDHeaderBar plain = SDHeaderBar(title: 'Photos');
    const SDHeaderBar tall = SDHeaderBar(title: 'Photos', bottom: PreferredSize(preferredSize: Size.fromHeight(40), child: Text('All')));

    await pumpHost(tester, tall);

    expect(tall.preferredSize.height - plain.preferredSize.height, 40);
    expect(find.text('All'), findsOneWidget);
  });

  testWidgets('a sheet with no close label stays up on a tap outside', (WidgetTester tester) async {
    late BuildContext host;

    await pumpHost(tester, Builder(builder: (BuildContext context) {
      host = context;

      return const SizedBox();
    }));
    const SDSheet(closeLabel: null, title: 'Update the app', child: Text('Body')).show<void>(host).ignore();
    await tester.pumpAndSettle();
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();

    expect(find.text('Update the app'), findsOneWidget);
    expect(find.byType(IconButton), findsNothing);
  });

  testWidgets('a dialog gives back what its button returns', (WidgetTester tester) async {
    late BuildContext host;

    await pumpHost(tester, Builder(builder: (BuildContext context) {
      host = context;

      return const SizedBox();
    }));
    final Future<int?> answer = SDDialog(
      title: 'Which?',
      actions: <Widget>[Builder(builder: (BuildContext context) {
        return SDButton(label: 'Seven', onPressed: () => Navigator.of(context).pop(7));
      })],
    ).show<int>(host);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Seven'));
    await tester.pumpAndSettle();

    expect(await answer, 7);
  });

  testWidgets('a card that opens something is read out as a button, by its own name', (WidgetTester tester) async {
    await pumpHost(tester, SDCard(semanticLabel: 'To ship: 3', onTap: () {}, child: const Text('3')));

    expect(tester.getSemantics(find.byType(SDCard)), isSemantics(isButton: true, label: 'To ship: 3\n3'));
  });

  testWidgets('a round button with nothing to do takes no tap', (WidgetTester tester) async {
    await pumpHost(tester, const SDRoundButton(icon: SDGlyph.close, label: 'Close', onTap: null));

    expect(tester.getSemantics(find.byType(SDRoundButton)), isSemantics(isButton: true, isEnabled: false, label: 'Close'));
  });

  testWidgets('a tab header beside a closed panel opens it, and a header with a way back does not', (WidgetTester tester) async {
    int opened = 0;
    Widget beside(Widget header) {
      return SDNavPanelScope(isExpanded: false, onExpand: () => opened++, expandLabel: 'Open the menu', child: header);
    }

    await pumpHost(tester, beside(const SDHeaderBar(title: 'Home', large: true)));
    await tester.tap(find.byType(SDRoundButton));
    expect(opened, 1);

    await pumpHost(tester, beside(SDHeaderBar(title: 'Order', leadingLabel: 'Back', onLeading: () {})));
    expect(find.byType(SDNavPanelToggle), findsNothing);
  });
}
