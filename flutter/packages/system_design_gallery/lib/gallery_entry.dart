import 'package:material_ui/material_ui.dart';

/// One component as the gallery shows it, and as its golden image is taken.
final class GalleryEntry {
  const GalleryEntry(this.name, this.builder, {this.glass = false, this.height});

  /// The component's class name; the coverage test looks for it.
  final String name;
  final WidgetBuilder builder;

  /// Drawn over a coloured backdrop, and in the glass look too.
  final bool glass;

  /// For a component that fills the height it is given, such as a scaffold.
  final double? height;
}

/// A folder of `system_design`, or an add-on.
final class GalleryGroup {
  const GalleryGroup(this.title, this.entries);

  final String title;
  final List<GalleryEntry> entries;
}
