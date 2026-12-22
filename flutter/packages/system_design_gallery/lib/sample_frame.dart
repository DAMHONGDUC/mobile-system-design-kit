import 'package:material_ui/material_ui.dart';

import 'gallery_entry.dart';

/// One entry on the page, or over a coloured backdrop when it is about glass: on a plain page glass shows nothing.
class SampleFrame extends StatelessWidget {
  const SampleFrame({super.key, required this.entry});

  final GalleryEntry entry;

  static const List<Color> _backdrop = <Color>[Color(0xFF3E7CB1), Color(0xFFE8A87C), Color(0xFF6B8E5A)];

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(gradient: entry.glass ? const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: _backdrop) : null),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: SizedBox(height: entry.height, child: Builder(builder: entry.builder)),
      ),
    );
  }
}
