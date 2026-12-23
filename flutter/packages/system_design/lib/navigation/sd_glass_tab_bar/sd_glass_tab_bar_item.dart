part of 'sd_glass_tab_bar.dart';

/// Icon only unless [showLabel]; the lens marks the selected tab besides its colour, and screen readers get the label.
class _GlassTabItem extends StatelessWidget {
  const _GlassTabItem({required this.tab, required this.selected, required this.showLabel, required this.onTap});

  /// The label stops growing early, as in the system's own tab bar: the bar keeps its height.
  static const double maxTextScale = 1.2;

  final SDGlassTab tab;
  final bool selected;
  final bool showLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final SDTheme theme = context.sdTheme;
    final Color color = selected ? theme.primary : theme.ink;
    final Widget glyph = SDIcon(selected ? tab.selectedIcon ?? tab.icon : tab.icon, color: color);
    final Widget icon = tab.badge == 0
        ? glyph
        : Stack(
            clipBehavior: Clip.none,
            children: <Widget>[
              glyph,
              PositionedDirectional(top: -SDSpacingConstant.h6, start: SDSpacingConstant.w12, child: SDCountBadge(count: tab.badge)),
            ],
          );

    return Semantics(
      button: true,
      selected: selected,
      label: tab.badge == 0 ? tab.label : '${tab.label}, ${tab.badge}',
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Center(
          child: showLabel
              ? MediaQuery.withClampedTextScaling(
                  maxScaleFactor: maxTextScale,
                  // A short bar (a phone on its side) shrinks the pair instead of cutting the label.
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        icon,
                        Text(tab.label, maxLines: 1, overflow: TextOverflow.ellipsis, style: SDTextStyle.note(theme).copyWith(color: color, fontWeight: SDTextStyle.semibold)),
                      ],
                    ),
                  ),
                )
              : icon,
        ),
      ),
    );
  }
}
