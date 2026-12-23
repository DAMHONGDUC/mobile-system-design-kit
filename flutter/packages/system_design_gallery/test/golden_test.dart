import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_design/system_design.dart';
import 'package:system_design_gallery/gallery.dart';
import 'package:system_design_gallery/gallery_entry.dart';
import 'package:system_design_gallery/sample_frame.dart';
import 'package:system_design_gallery/sample_theme.dart';

const double _width = 390;

/// The share of pixels that may differ: another macOS smooths the edges of letters a little differently.
const double _tolerance = 0.005;

final class _TolerantComparator extends LocalFileComparator {
  _TolerantComparator(super.testFile);

  @override
  Future<bool> compare(Uint8List imageBytes, Uri golden) async {
    final ComparisonResult result = await GoldenFileComparator.compareLists(imageBytes, await getGoldenBytes(golden));

    if (result.passed || result.diffPercent <= _tolerance) return true;

    throw FlutterError(await generateFailureOutput(result, golden, basedir));
  }
}

/// The fonts that ship with Flutter, so text reads as text in the images instead of boxes.
Future<void> _loadFonts() async {
  final String folder = '${Platform.environment['FLUTTER_ROOT']}/bin/cache/artifacts/material_fonts';
  final Map<String, List<String>> fonts = <String, List<String>>{
    'Roboto': <String>['Roboto-Regular.ttf', 'Roboto-Medium.ttf', 'Roboto-Bold.ttf'],
    'MaterialIcons': <String>['MaterialIcons-Regular.otf'],
  };

  for (final MapEntry<String, List<String>> font in fonts.entries) {
    final FontLoader loader = FontLoader(font.key);

    for (final String file in font.value) {
      loader.addFont(File('$folder/$file').readAsBytes().then((Uint8List bytes) => ByteData.sublistView(bytes)));
    }
    await loader.load();
  }
}

/// One entry in light and dark side by side; a glass one in both looks, classic on top.
Widget _sheet(GalleryEntry entry) {
  return MediaQuery(
    data: const MediaQueryData(size: Size(_width, 844), disableAnimations: true),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        for (final SDStyle style in entry.glass ? SDStyle.values : <SDStyle>[SDStyle.classic])
          Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[for (final Brightness brightness in <Brightness>[Brightness.light, Brightness.dark]) _panel(entry, style, brightness)],
          ),
      ],
    ),
  );
}

Widget _panel(GalleryEntry entry, SDStyle style, Brightness brightness) {
  final SDTheme theme = SamplePalette.orange.theme(brightness, fontFamily: 'Roboto');

  return Theme(
    data: sampleThemeData(theme, brightness, style),
    child: Material(color: theme.background, child: SizedBox(width: _width, child: SampleFrame(entry: entry))),
  );
}

void main() {
  final LocalFileComparator local = goldenFileComparator as LocalFileComparator;

  goldenFileComparator = _TolerantComparator(local.basedir.resolve('golden_test.dart'));
  setUpAll(_loadFonts);

  for (final GalleryGroup group in gallery) {
    for (final GalleryEntry entry in group.entries) {
      testWidgets('${entry.name} looks as approved', (WidgetTester tester) async {
        tester.view
          ..physicalSize = const Size(_width * 2, 1600)
          ..devicePixelRatio = 1;
        addTearDown(tester.view.reset);

        await tester.pumpWidget(
          ScreenUtilInit(
            designSize: const Size(_width * 2, 1600),
            builder: (BuildContext _, Widget? _) {
              return MaterialApp(
                debugShowCheckedModeBanner: false,
                home: Align(alignment: Alignment.topLeft, child: RepaintBoundary(key: const Key('sheet'), child: _sheet(entry))),
              );
            },
          ),
        );
        // An SVG is read on a real thread, which the test clock does not wait for.
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
        await tester.pump(const Duration(seconds: 1));

        await expectLater(find.byKey(const Key('sheet')), matchesGoldenFile('goldens/${entry.name}.png'));
      });
    }
  }
}
