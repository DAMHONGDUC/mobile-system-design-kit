import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_design/system_design.dart';

import 'support/host.dart';

void main() {
  testWidgets('while loading nothing under it can be tapped or read out, and afterwards it can', (WidgetTester tester) async {
    int taps = 0;

    Future<void> pump({required bool loading}) async {
      await pumpHost(tester, SDLoadingOverlay(loading: loading, message: 'Signing in', child: Center(child: SDButton(label: 'Save', onPressed: () => taps++))));
      await tester.pump(const Duration(seconds: 1));
    }

    final SemanticsHandle semantics = tester.ensureSemantics();

    await pump(loading: false);
    expect(find.text('Signing in'), findsNothing);
    expect(find.semantics.byLabel('Save'), findsOne);

    await pump(loading: true);
    expect(find.text('Signing in'), findsOneWidget);
    expect(find.semantics.byLabel('Save'), findsNothing);
    expect(find.semantics.byLabel('Signing in'), findsOne);
    await tester.tapAt(tester.getCenter(find.text('Save')));
    await tester.tapAt(const Offset(5, 5));
    expect(taps, 0);

    await pump(loading: false);
    expect(find.text('Signing in'), findsNothing);
    await tester.tap(find.text('Save'));
    expect(taps, 1);
    semantics.dispose();
  });

  testWidgets('going back waits until it is done, and a field under it loses the keyboard', (WidgetTester tester) async {
    final ValueNotifier<bool> loading = ValueNotifier<bool>(false);
    addTearDown(loading.dispose);

    await pumpHost(tester, const Text('First'));
    final NavigatorState navigator = tester.state(find.byType(Navigator));

    navigator.push(
      MaterialPageRoute<void>(
        builder: (BuildContext _) {
          return ValueListenableBuilder<bool>(
            valueListenable: loading,
            builder: (BuildContext _, bool value, Widget? _) {
              return SDLoadingOverlay(loading: value, message: 'Saving', child: const Scaffold(body: TextField()));
            },
          );
        },
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byType(TextField));
    await tester.pump();
    expect(tester.testTextInput.isVisible, isTrue);

    loading.value = true;
    await tester.pump(const Duration(seconds: 1));
    expect(tester.testTextInput.isVisible, isFalse);
    await navigator.maybePop();
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(TextField), findsOneWidget);

    loading.value = false;
    await tester.pumpAndSettle();
    await navigator.maybePop();
    await tester.pumpAndSettle();
    expect(find.byType(TextField), findsNothing);
  });
}
