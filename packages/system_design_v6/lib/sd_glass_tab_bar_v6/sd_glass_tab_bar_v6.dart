import 'package:material_ui/material_ui.dart';
import 'package:system_design_core/core.dart';

import '../sd_dimension_v6/sd_dimension_v6.dart';
import '../sd_glass_v6/sd_glass_v6.dart';
import '../sd_icon_v6/sd_icon_v6.dart';
import '../sd_motion_v6/sd_motion_v6.dart';
import '../sd_theme_v6/sd_theme_v6.dart';

part 'sd_glass_tab_bar_v6_item.dart';
part 'sd_glass_tab_bar_v6_state.dart';

/// One tab of [SdGlassTabBarV6].
final class SdGlassTabV6 {
  const SdGlassTabV6({required this.icon, required this.label});

  final IconData icon;
  final String label;
}

/// The iOS 26 tab bar: a glass capsule with a lens over the selected tab; dragging carries the lens, lifting opens that tab.
/// [center] (the scan button) sits in the middle slot; the lens passes over it and never stops there.
class SdGlassTabBarV6 extends StatefulWidget {
  const SdGlassTabBarV6({super.key, required this.tabs, required this.selected, required this.onSelect, required this.center});

  /// The lens grows a little while a finger carries it, as on iOS.
  static const double carriedScale = 1.08;

  final List<SdGlassTabV6> tabs;
  final int selected;
  final ValueChanged<int> onSelect;
  final Widget center;

  /// The middle slot, between the first and second half of [tabs].
  int get centerSlot => tabs.length ~/ 2;

  int slotOf(int tab) => tab < centerSlot ? tab : tab + 1;

  @override
  State<SdGlassTabBarV6> createState() => _SdGlassTabBarV6State();
}
