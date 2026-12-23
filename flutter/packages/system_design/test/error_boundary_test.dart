import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_design/system_design.dart';

import 'support/host.dart';

const String _title = 'This screen has a problem';

class _Fragile extends StatelessWidget {
  const _Fragile(this.broken);

  final ValueGetter<bool> broken;

  @override
  Widget build(BuildContext context) {
    if (broken()) throw StateError('broken');

    return const Text('Works');
  }
}

SDErrorBoundary _boundary({String title = _title, VoidCallback? onLeave, required Widget child}) {
  return SDErrorBoundary(title: title, retryLabel: 'Retry', leaveLabel: 'Back', onLeave: onLeave, child: child);
}

void main() {
  /// The test binding checks that the builder is back in place before the test ends, so a tear-down is too late.
  Future<void> installed(Future<void> Function() body) async {
    final ErrorWidgetBuilder before = ErrorWidget.builder;

    SDErrorBoundary.install();
    try {
      await body();
    } finally {
      ErrorWidget.builder = before;
    }
  }

  testWidgets('a failed build shows the error view in its place only, and a retry builds the child again', (WidgetTester tester) async {
    await installed(() async {
      bool broken = true;

      await pumpHost(
        tester,
        Column(children: <Widget>[const Text('Beside'), Expanded(child: _boundary(child: Center(child: _Fragile(() => broken))))]),
      );
      expect(tester.takeException(), isStateError);
      await tester.pump();
      expect(find.text(_title), findsOneWidget);
      expect(find.text('Beside'), findsOneWidget);
      expect(find.bySemanticsLabel('Back'), findsNothing);

      await tester.tap(find.text('Retry'));
      await tester.pump();
      expect(tester.takeException(), isStateError);
      await tester.pump();
      expect(find.text(_title), findsOneWidget);

      broken = false;
      await tester.tap(find.text('Retry'));
      await tester.pump();
      expect(find.text('Works'), findsOneWidget);
      expect(find.text(_title), findsNothing);
    });
  });

  testWidgets('the nearest boundary takes the error, and its back button leaves', (WidgetTester tester) async {
    await installed(() async {
      int left = 0;

      await pumpHost(tester, _boundary(title: 'Outer', child: _boundary(onLeave: () => left++, child: _Fragile(() => true))));
      expect(tester.takeException(), isStateError);
      await tester.pump();
      expect(find.text(_title), findsOneWidget);
      expect(find.text('Outer'), findsNothing);
      await tester.tap(find.byType(SDRoundButton));
      expect(left, 1);
    });
  });

  testWidgets("with no boundary above it, Flutter's own error widget shows", (WidgetTester tester) async {
    await installed(() async {
      await pumpHost(tester, _Fragile(() => true));
      expect(tester.takeException(), isStateError);
      await tester.pump();
      expect(find.byType(ErrorWidget), findsOneWidget);
    });
  });
}
