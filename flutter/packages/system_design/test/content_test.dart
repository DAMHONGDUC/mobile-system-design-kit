import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_design/system_design.dart';

import 'support/host.dart';

void main() {
  testWidgets('a swipe runs its action and the row stays', (WidgetTester tester) async {
    int deleted = 0;

    await pumpHost(
      tester,
      SDSwipeRow(
        rowKey: const Key('row'),
        end: SDSwipeAction(icon: Icons.delete_rounded, label: 'Delete', color: hostTheme.danger, onTriggered: () => deleted++),
        child: const SDRow(label: 'Coffee'),
      ),
    );
    await tester.fling(find.text('Coffee'), const Offset(-300, 0), 1000);
    await tester.pumpAndSettle();

    expect(deleted, 1);
    expect(find.text('Coffee'), findsOneWidget);
  });

  testWidgets('a figure that is not known yet is a dash, never a zero', (WidgetTester tester) async {
    await pumpHost(tester, SDStatTile(label: 'Saved', value: null, tone: hostTheme.danger));

    expect(tester.widget<Text>(find.text(SDStatTile.empty)).style?.color, hostTheme.faint);
  });

  testWidgets('a share over the whole fills the track and no more', (WidgetTester tester) async {
    await pumpHost(tester, const SDProgressRow(label: 'Food', value: '112%', fraction: 1.12));
    await tester.pumpAndSettle();

    expect(tester.widget<FractionallySizedBox>(find.byType(FractionallySizedBox)).widthFactor, 1);
  });

  testWidgets('a skeleton stands still under Reduce Motion', (WidgetTester tester) async {
    await pumpHost(tester, const MediaQuery(data: MediaQueryData(disableAnimations: true), child: SDSkeleton(height: 20)));
    await tester.pump();

    expect(tester.hasRunningAnimations, isFalse);
  });

  testWidgets('a picture that cannot be read leaves a tile, not an error', (WidgetTester tester) async {
    await pumpHost(tester, const SDImage(image: AssetImage('missing.png'), width: 80, height: 80));
    await tester.pumpAndSettle();

    expect(find.byIcon(SDGlyph.noImage), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
