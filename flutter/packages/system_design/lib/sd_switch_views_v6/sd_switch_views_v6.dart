import 'package:material_ui/material_ui.dart';

/// The views a switch (an [SdSegmentedV6] in a sheet) moves between, always as tall as the tallest of them,
/// so the sheet keeps one height while the user switches. Only [selected]'s view is shown and can be tapped.
class SdSwitchViewsV6<T> extends StatelessWidget {
  const SdSwitchViewsV6({super.key, required this.selected, required this.views});

  final T selected;

  /// Every view, keyed by the switch value that shows it; all are laid out to find the tallest.
  final Map<T, Widget> views;

  @override
  Widget build(BuildContext context) {
    final List<T> keys = views.keys.toList();

    return IndexedStack(
      alignment: AlignmentDirectional.topStart,
      sizing: StackFit.passthrough,
      index: keys.indexOf(selected).clamp(0, keys.length - 1),
      children: <Widget>[for (final T key in keys) views[key]!],
    );
  }
}
