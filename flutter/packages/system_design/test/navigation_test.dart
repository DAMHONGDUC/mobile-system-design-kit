import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_design/system_design.dart';

import 'support/host.dart';

const List<SDGlassTab> _tabs = <SDGlassTab>[
  SDGlassTab(icon: Icons.home_outlined, selectedIcon: Icons.home_rounded, label: 'Home'),
  SDGlassTab(icon: Icons.receipt_long_rounded, label: 'Bills'),
  SDGlassTab(icon: Icons.settings_rounded, label: 'Settings'),
];

Finder _button(String label) => find.byWidgetPredicate((Widget widget) => widget is SDRoundButton && widget.label == label);

void main() {
  testWidgets('a tab bar without a centre action opens each tab where it is drawn', (WidgetTester tester) async {
    final List<int> opened = <int>[];

    await pumpHost(tester, SDGlassTabBar(tabs: _tabs, selected: 0, onSelect: opened.add, showLabels: true));
    for (final SDGlassTab tab in _tabs) {
      await tester.tap(find.text(tab.label));
    }

    expect(opened, <int>[0, 1, 2]);
    expect(find.byIcon(Icons.home_rounded), findsOneWidget);
  });

  testWidgets('dragging to the last tab opens it, with and without a centre action', (WidgetTester tester) async {
    for (final Widget? center in <Widget?>[null, const SizedBox.square(dimension: 44)]) {
      int? opened;

      await pumpHost(tester, SDGlassTabBar(tabs: _tabs, selected: 0, onSelect: (int tab) => opened = tab, center: center));
      final Rect bar = tester.getRect(find.byType(SDGlassTabBar));
      await tester.dragFrom(bar.centerLeft + const Offset(20, 0), Offset(bar.width - 40, 0));
      await tester.pumpAndSettle();

      expect(opened, 2);
    }
  });

  testWidgets('a count on a tab is drawn, capped and read out', (WidgetTester tester) async {
    await pumpHost(
      tester,
      SDGlassTabBar(
        tabs: <SDGlassTab>[_tabs[0], const SDGlassTab(icon: Icons.chat_bubble_outline_rounded, label: 'Chat', badge: 12)],
        selected: 0,
        onSelect: (int _) {},
      ),
    );

    expect(find.text('9+'), findsOneWidget);
    expect(find.bySemanticsLabel('Chat, 12'), findsOneWidget);
  });

  testWidgets('labels stay off unless asked for', (WidgetTester tester) async {
    await pumpHost(tester, SDGlassTabBar(tabs: _tabs, selected: 0, onSelect: (int _) {}));

    expect(find.text('Home'), findsNothing);
  });

  testWidgets('a closed panel takes no room and offers the button that opens it', (WidgetTester tester) async {
    bool open = true;

    await pumpHost(
      tester,
      StatefulBuilder(
        builder: (BuildContext _, StateSetter set) {
          return SDNavPanel(
            tabs: _tabs,
            selected: 0,
            onSelect: (int _) {},
            expanded: open,
            onExpanded: (bool next) => set(() => open = next),
            expandLabel: 'Open the menu',
            collapseLabel: 'Close the menu',
            body: const Align(alignment: Alignment.topLeft, child: SDNavPanelToggle()),
          );
        },
      ),
    );
    expect(_button('Open the menu'), findsNothing);

    await tester.tap(_button('Close the menu'));
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(find.byType(SDNavPanelToggle)).dx, tester.getTopLeft(find.byType(SDNavPanel)).dx);

    await tester.tap(_button('Open the menu'));
    await tester.pumpAndSettle();
    expect(open, isTrue);
  });

  testWidgets('a panel is held narrow on a tablet and left alone on a phone', (WidgetTester tester) async {
    addTearDown(tester.view.reset);
    for (final (double window, double expected) in <(double, double)>[(390, 390), (1194, SDDimension.panelMaxWidth)]) {
      tester.view
        ..physicalSize = Size(window, 900)
        ..devicePixelRatio = 1;
      await pumpHost(tester, const SDPageWidth(child: SizedBox(key: Key('page'), width: double.infinity, height: 10)));

      expect(tester.getSize(find.byKey(const Key('page'))).width, expected);
    }
  });

  testWidgets('the panel is a fifth of the window, and a route beside it leaves its tabs readable', (WidgetTester tester) async {
    final SemanticsHandle semantics = tester.ensureSemantics();

    await pumpHost(
      tester,
      SDNavPanel(
        tabs: _tabs,
        selected: 0,
        onSelect: (int _) {},
        expanded: true,
        onExpanded: (bool _) {},
        expandLabel: 'Open the menu',
        collapseLabel: 'Close the menu',
        body: Navigator(key: const Key('body'), onGenerateRoute: (RouteSettings _) => MaterialPageRoute<void>(builder: (BuildContext _) {
          return const SDScaffold(body: SizedBox.expand());
        })),
      ),
    );

    expect(tester.getTopLeft(find.byKey(const Key('body'))).dx, 800 / SDDimension.navPanelShare);
    expect(find.semantics.byLabel('Bills'), findsOne);
    semantics.dispose();
  });
}
