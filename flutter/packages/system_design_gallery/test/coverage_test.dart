import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:system_design_gallery/gallery.dart';
import 'package:system_design_gallery/gallery_entry.dart';

/// Files with nothing to look at.
const Set<String> _unseen = <String>{'sd_first_letter_formatter', 'sd_glyph', 'sd_keyboard_dismiss'};

void main() {
  test('every component of the kit is in the gallery', () {
    final Set<String> shown = <String>{for (final GalleryGroup group in gallery) for (final GalleryEntry entry in group.entries) entry.name.toLowerCase()};
    final Iterable<String> exported = RegExp(r"'\w+/(sd_\w+)/").allMatches(File('../system_design/lib/system_design.dart').readAsStringSync()).map((RegExpMatch match) => match.group(1)!);

    expect(exported.where((String file) => !_unseen.contains(file) && !shown.contains(file.replaceAll('_', ''))), isEmpty);
  });
}
