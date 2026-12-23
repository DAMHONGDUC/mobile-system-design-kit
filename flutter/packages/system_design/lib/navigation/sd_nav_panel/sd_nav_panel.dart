import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

import '../../buttons/sd_round_button/sd_round_button.dart';
import '../../surfaces/sd_glyph/sd_glyph.dart';
import '../../surfaces/sd_icon/sd_icon.dart';
import '../sd_glass_tab_bar/sd_glass_tab_bar.dart';

part 'sd_nav_panel_column.dart';
part 'sd_nav_panel_item.dart';

/// The tablet's place for the tabs: the same [SDGlassTab]s as the phone's bar, in the same order, down the side.
/// Closed, it takes no room; the body finds [SDNavPanelScope] and offers the button that opens it, [SDNavPanelToggle].
class SDNavPanel extends StatelessWidget {
  const SDNavPanel({
    super.key,
    required this.tabs,
    required this.selected,
    required this.onSelect,
    required this.expanded,
    required this.onExpanded,
    required this.expandLabel,
    required this.collapseLabel,
    required this.body,
  });

  final List<SDGlassTab> tabs;
  final int selected;
  final ValueChanged<int> onSelect;

  /// Held by the host, so closing the panel keeps the tab and its screens.
  final bool expanded;
  final ValueChanged<bool> onExpanded;
  final String expandLabel;
  final String collapseLabel;
  final Widget body;

  @override
  Widget build(BuildContext context) {
    final SDTheme theme = context.sdTheme;
    final double width = SDDimension.navPanelWidth(context);

    return Material(
      color: theme.background,
      child: TweenAnimationBuilder<double>(
        tween: Tween<double>(end: expanded ? width : 0),
        duration: SDMotion.of(context, SDMotion.base),
        curve: Curves.easeInOutCubic,
        builder: (BuildContext _, double shown, Widget? content) {
          return Stack(
            children: <Widget>[
              PositionedDirectional(start: shown, end: 0, top: 0, bottom: 0, child: content!),
              // After the body, never before it: a route's modal barrier hides from screen readers all that is painted under it.
              PositionedDirectional(
                start: 0,
                top: 0,
                bottom: 0,
                width: shown,
                child: _NavPanelColumn(
                  width: width,
                  expanded: expanded,
                  children: <Widget>[
                    Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: SDRoundButton(icon: SDGlyph.menu, label: collapseLabel, onTap: () => onExpanded(false)),
                    ),
                    SizedBox(height: SDSpacingConstant.h12),
                    for (final (int index, SDGlassTab tab) in tabs.indexed) _NavPanelItem(tab: tab, selected: index == selected, onTap: () => onSelect(index)),
                  ],
                ),
              ),
            ],
          );
        },
        child: SDNavPanelScope(isExpanded: expanded, onExpand: () => onExpanded(true), expandLabel: expandLabel, child: body),
      ),
    );
  }
}

/// Opens a closed [SDNavPanel]; draws nothing on a phone or while the panel is open. It goes first in a tab screen's header.
class SDNavPanelToggle extends StatelessWidget {
  const SDNavPanelToggle({super.key});

  @override
  Widget build(BuildContext context) {
    final SDNavPanelScope? scope = SDNavPanelScope.of(context);

    return scope == null || scope.isExpanded ? const SizedBox.shrink() : SDRoundButton(icon: SDGlyph.menu, label: scope.expandLabel, onTap: scope.onExpand);
  }
}
