import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_design/system_design.dart';
import 'package:system_design_media/system_design_media.dart';

const SDTheme _theme = SDTheme(
  background: Color(0xFFFFFFFF),
  surface: Color(0xFFFFFFFF),
  ink: Color(0xFF101010),
  muted: Color(0xFF606060),
  faint: Color(0xFF808080),
  hint: Color(0xFFA0A0A0),
  line: Color(0xFFE0E0E0),
  track: Color(0xFFD8D8D8),
  segment: Color(0xFFD0D0D0),
  segmentOn: Color(0xFFFFFFFF),
  chip: Color(0xFFE8E8E8),
  primary: Color(0xFF0044CC),
  onPrimary: Color(0xFFFFFFFF),
  accentSoft: Color(0xFFDDE6FF),
  success: Color(0xFF008844),
  successSoft: Color(0xFFDDF5E8),
  warning: Color(0xFFAA6600),
  danger: Color(0xFFBB2211),
  glassLight: Color(0xFFFFFFFF),
);

const SDPreviewMediaConfig _photo = SDPreviewMediaConfig(filePath: 'missing.png', isVideo: false, isAsset: true);
const SDPreviewMediaConfig _video = SDPreviewMediaConfig(filePath: 'missing.mp4', isVideo: true, isAsset: true);

Future<void> _pump(WidgetTester tester, Widget child) {
  return tester.pumpWidget(
    ScreenUtilInit(
      designSize: const Size(390, 844),
      builder: (BuildContext _, Widget? _) {
        return MaterialApp(theme: ThemeData(extensions: const <ThemeExtension<dynamic>>[_theme]), home: Scaffold(body: child));
      },
    ),
  );
}

void main() {
  test('a photo or video keeps its place through JSON', () {
    expect(SDPreviewMediaConfig.fromJson(_video.toJson()).toJson(), _video.toJson());
    expect(SDPreviewMediaConfig.fromJson(<String, dynamic>{'filePath': 'a', 'isVideo': false}).isAsset, isFalse);
  });

  testWidgets('it opens at the one tapped, counts the pages and closes', (WidgetTester tester) async {
    await _pump(
      tester,
      Builder(
        builder: (BuildContext context) {
          return SDButton(
            label: 'Open',
            onPressed: () => const SDPreviewMedia(items: <SDPreviewMediaConfig>[_photo, _photo, _photo], initialIndex: 1, closeLabel: 'Close', playLabel: 'Play', pauseLabel: 'Pause').show(context),
          );
        },
      ),
    );

    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
    expect(find.text('2/3'), findsOneWidget);

    await tester.fling(find.byType(PageView), const Offset(-300, 0), 1000);
    await tester.pumpAndSettle();
    expect(find.text('3/3'), findsOneWidget);

    await tester.tap(find.byTooltip('Close'));
    await tester.pumpAndSettle();
    expect(find.byType(SDPreviewMedia), findsNothing);
  });

  testWidgets('a video the phone cannot read leaves a tile, not an error', (WidgetTester tester) async {
    await _pump(tester, const Center(child: SDVideoPlaceholder(config: _video, width: 80, height: 100)));
    await tester.pump(const Duration(seconds: 1));

    expect(tester.takeException(), isNull);
    expect(tester.getSize(find.byType(SDVideoPlaceholder)), const Size(80, 100));
    expect(find.byIcon(Icons.videocam_rounded), findsOneWidget);
  });
}
