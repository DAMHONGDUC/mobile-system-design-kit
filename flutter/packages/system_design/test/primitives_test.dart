import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_design/system_design.dart';

const SDTheme _theme = _HostTheme();

/// A host app's palette: it extends the kit's theme to add colours of its own.
final class _HostTheme extends SDTheme {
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

Future<void> _pump(WidgetTester tester, Widget child, {SDStyle style = SDStyle.classic}) => tester.pumpWidget(
  ScreenUtilInit(
    designSize: const Size(390, 844),
    builder: (BuildContext context, Widget? _) => MaterialApp(
      theme: ThemeData(extensions: <ThemeExtension<dynamic>>[_theme, SDLook(style)]),
      home: Scaffold(body: Center(child: child)),
    ),
  ),
);

void main() {
  testWidgets('a host palette that extends the theme is what the widgets read', (WidgetTester tester) async {
    late SDTheme read;

    await _pump(tester, Builder(builder: (BuildContext context) {
      read = context.sdTheme;

      return const SizedBox();
    }));

    expect(read, isA<_HostTheme>());
  });

  testWidgets('a segmented control reports the segment tapped', (WidgetTester tester) async {
    int? picked;

    await _pump(tester, SDSegmented<int>(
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

    await _pump(tester, SDHeaderBar(title: 'Wallets', leadingLabel: 'Back', onLeading: () => left++));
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
    final SDFloatingButton button = SDFloatingButton(icon: SDGlyph.add, label: 'Add', onTap: () {});

    await _pump(tester, button);
    expect(find.byType(SDGlassActionButton), findsNothing);

    await _pump(tester, button, style: SDStyle.glass);
    await tester.pumpAndSettle();
    expect(find.byType(SDGlassActionButton), findsOneWidget);
  });
}
