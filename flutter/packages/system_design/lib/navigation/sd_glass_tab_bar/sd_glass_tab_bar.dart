import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

import '../../surfaces/sd_glass/sd_glass.dart';
import '../../surfaces/sd_icon/sd_icon.dart';

part 'sd_glass_tab_bar_item.dart';
part 'sd_glass_tab_bar_state.dart';

/// One tab of [SDGlassTabBar].
final class SDGlassTab {
  const SDGlassTab({required this.icon, required this.label});

  final IconData icon;
  final String label;
}

/// The iOS 26 tab bar: a glass capsule with a lens over the selected tab; dragging carries the lens, lifting opens that tab.
/// [center] (the scan button) sits in the middle slot; the lens passes over it and never stops there.
class SDGlassTabBar extends StatefulWidget {
  const SDGlassTabBar({super.key, required this.tabs, required this.selected, required this.onSelect, required this.center});

  /// The lens grows a little while a finger carries it, as on iOS.
  static const double carriedScale = 1.08;

  final List<SDGlassTab> tabs;
  final int selected;
  final ValueChanged<int> onSelect;
  final Widget center;

  /// The middle slot, between the first and second half of [tabs].
  int get centerSlot => tabs.length ~/ 2;

  int slotOf(int tab) => tab < centerSlot ? tab : tab + 1;

  @override
  State<SDGlassTabBar> createState() => _SDGlassTabBarState();
}
