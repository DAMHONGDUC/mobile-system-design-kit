import 'dart:math';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_design/system_design.dart';

import 'support/host.dart';

/// The box around what a logo really paints, on a square of [side] pixels.
Future<Rect> _painted(SDSocialProvider provider, {int side = 480}) async {
  final PictureInfo info = await vg.loadPicture(SvgAssetLoader(provider.logo), null);
  final ui.PictureRecorder recorder = ui.PictureRecorder();

  Canvas(recorder)
    ..scale(side / info.size.width)
    ..drawPicture(info.picture);
  final ui.Image image = await recorder.endRecording().toImage(side, side);
  final ByteData pixels = (await image.toByteData())!;
  int left = side, top = side, right = 0, bottom = 0;

  for (int y = 0; y < side; y++) {
    for (int x = 0; x < side; x++) {
      if (pixels.getUint8((y * side + x) * 4 + 3) < 128) continue;
      left = min(left, x);
      right = max(right, x + 1);
      top = min(top, y);
      bottom = max(bottom, y + 1);
    }
  }

  return Rect.fromLTRB(left.toDouble(), top.toDouble(), right.toDouble(), bottom.toDouble());
}

void main() {
  testWidgets('every logo is drawn equally wide, on the same edges and the same middle line', (WidgetTester tester) async {
    final List<Rect> drawn = (await tester.runAsync(() => Future.wait(SDSocialProvider.values.map(_painted))))!;

    // One pixel of the 480 drawn is 0.05 on screen.
    for (final Rect logo in drawn) {
      expect(logo.left, closeTo(drawn.first.left, 1), reason: '$drawn');
      expect(logo.right, closeTo(drawn.first.right, 1), reason: '$drawn');
      expect(logo.center.dy, closeTo(drawn.first.center.dy, 1), reason: '$drawn');
    }
  });

  testWidgets('stacked, the logos stand in one column and the labels are centred', (WidgetTester tester) async {
    await pumpHost(
      tester,
      Column(
        children: <Widget>[
          SDSocialButton(provider: SDSocialProvider.apple, label: 'Apple', onPressed: () {}),
          SDSocialButton(provider: SDSocialProvider.google, label: 'Continue with Google', onPressed: () {}),
        ],
      ),
    );
    final Finder logos = find.byType(SvgPicture);

    expect(logos, findsNWidgets(2));
    expect(tester.getRect(logos.first).left, tester.getRect(logos.last).left);
    expect(tester.getSize(logos.first), tester.getSize(logos.last));
    for (final String label in <String>['Apple', 'Continue with Google']) {
      expect(tester.getCenter(find.text(label)).dx, closeTo(tester.getCenter(find.byType(Column).first).dx, 0.5));
    }
  });

  testWidgets('it is read out as one button and reports a tap', (WidgetTester tester) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    int taps = 0;

    await pumpHost(tester, SDSocialButton(provider: SDSocialProvider.google, label: 'Continue with Google', onPressed: () => taps++));
    expect(tester.getSemantics(find.text('Continue with Google')), isSemantics(label: 'Continue with Google', isButton: true, isEnabled: true, hasTapAction: true));
    await tester.tap(find.byType(SDSocialButton));
    expect(taps, 1);
    semantics.dispose();
  });
}
