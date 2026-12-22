import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_design_v6/v6.dart';

const SdThemeV6 _theme = _HostTheme();

/// A host app's palette: it extends the kit's theme to add colours of its own.
final class _HostTheme extends SdThemeV6 {
  const _HostTheme()
    : super(
        background: const Color(0xFFFFFFFF),
        surface: const Color(0xFFFFFFFF),
        ink: const Color(0xFF101010),
        muted: const Color(0xFF606060),
        faint: const Color(0xFF808080),
        hint: const Color(0xFFA0A0A0),
        line: const Color(0xFFE0E0E0),
        track: const Color(0xFFD8D8D8),
        segment: const Color(0xFFD0D0D0),
        segmentOn: const Color(0xFFFFFFFF),
        chip: const Color(0xFFE8E8E8),
        primary: const Color(0xFF0044CC),
        onPrimary: const Color(0xFFFFFFFF),
        accentSoft: const Color(0xFFDDE6FF),
        success: const Color(0xFF008844),
        successSoft: const Color(0xFFDDF5E8),
        warning: const Color(0xFFAA6600),
        danger: const Color(0xFFBB2211),
        glassLight: const Color(0xFFFFFFFF),
      );
}

Future<void> _pump(WidgetTester tester, Widget child, {SdStyleV6 style = SdStyleV6.classic}) => tester.pumpWidget(
  ScreenUtilInit(
    designSize: const Size(390, 844),
    builder: (BuildContext context, Widget? _) => MaterialApp(
      theme: ThemeData(extensions: <ThemeExtension<dynamic>>[_theme, SdLookV6(style)]),
      home: Scaffold(body: Center(child: child)),
    ),
  ),
);

void main() {
  testWidgets('a host palette that extends the theme is what the widgets read', (WidgetTester tester) async {
    late SdThemeV6 read;

    await _pump(tester, Builder(builder: (BuildContext context) {
      read = context.sdTheme6;

      return const SizedBox();
    }));

    expect(read, isA<_HostTheme>());
  });

  testWidgets('a segmented control reports the segment tapped', (WidgetTester tester) async {
    int? picked;

    await _pump(tester, SdSegmentedV6<int>(
      segments: const <SdSegmentV6<int>>[SdSegmentV6<int>(1, 'One'), SdSegmentV6<int>(2, 'Two')],
      selected: 1,
      onChanged: (int value) => picked = value,
    ));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Two'));

    expect(picked, 2);
  });

  testWidgets('the header bar reads out the label it is given and leaves through the callback', (WidgetTester tester) async {
    int left = 0;

    await _pump(tester, SdHeaderBarV6(title: 'Wallets', leadingLabel: 'Back', onLeading: () => left++));
    await tester.tap(find.byType(SdRoundButtonV6));

    expect(find.text('Wallets'), findsOneWidget);
    expect(find.bySemanticsLabel('Back'), findsOneWidget);
    expect(left, 1);
  });

  testWidgets('an option sheet closes with the picked value, or null from its close button', (WidgetTester tester) async {
    late BuildContext host;
    const SdOptionSheetV6<int> sheet = SdOptionSheetV6<int>(
      title: 'Repeat',
      options: <SdOptionV6<int>>[SdOptionV6<int>(1, 'Weekly'), SdOptionV6<int>(2, 'Monthly')],
      selected: 1,
    );

    await _pump(tester, Builder(builder: (BuildContext context) {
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

  testWidgets('the floating button is glass only in the glass look', (WidgetTester tester) async {
    final SdFloatingButtonV6 button = SdFloatingButtonV6(icon: SdGlyphV6.add, label: 'Add', onTap: () {});

    await _pump(tester, button);
    expect(find.byType(SdGlassActionButtonV6), findsNothing);

    await _pump(tester, button, style: SdStyleV6.glass);
    await tester.pumpAndSettle();
    expect(find.byType(SdGlassActionButtonV6), findsOneWidget);
  });
}
