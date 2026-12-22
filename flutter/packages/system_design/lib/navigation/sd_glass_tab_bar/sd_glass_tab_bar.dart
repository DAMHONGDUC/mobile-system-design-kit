import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

import '../../feedback/sd_count_badge/sd_count_badge.dart';
import '../../surfaces/sd_glass/sd_glass.dart';
import '../../surfaces/sd_icon/sd_icon.dart';

part 'sd_glass_tab_bar_item.dart';
part 'sd_glass_tab_bar_state.dart';

/// One tab of [SDGlassTabBar].
final class SDGlassTab {
  const SDGlassTab({required this.icon, required this.label, this.selectedIcon, this.badge = 0});

  final IconData icon;

  /// Drawn while the tab is selected, such as the filled glyph; null keeps [icon].
  final IconData? selectedIcon;
  final String label;

  /// A count on the icon, such as unread messages; 0 shows none. Screen readers hear it after [label].
  final int badge;
}

/// The iOS 26 tab bar: a glass capsule with a lens over the selected tab; dragging carries the lens, lifting opens that tab.
/// [center], when given, sits in the middle slot; the lens passes over it and never stops there.
class SDGlassTabBar extends StatefulWidget {
  const SDGlassTabBar({super.key, required this.tabs, required this.selected, required this.onSelect, this.center, this.showLabels = false});

  /// The lens grows a little while a finger carries it, as on iOS.
  static const double carriedScale = 1.08;

  final List<SDGlassTab> tabs;
  final int selected;
  final ValueChanged<int> onSelect;
  final Widget? center;

  /// Each tab's name under its icon; off, the bar is icons only and screen readers still get the name.
  final bool showLabels;

  /// The middle slot, between the first and second half of [tabs].
  int get centerSlot => tabs.length ~/ 2;

  int get slots => tabs.length + (center == null ? 0 : 1);

  int slotOf(int tab) => center == null || tab < centerSlot ? tab : tab + 1;

  @override
  State<SDGlassTabBar> createState() => _SDGlassTabBarState();
}
