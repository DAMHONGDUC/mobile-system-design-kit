part of 'sd_glass_tab_bar.dart';

/// Icon only (owner's call); the lens marks the selected tab besides its colour, and screen readers get the label.
class _GlassTabItem extends StatelessWidget {
  const _GlassTabItem({required this.tab, required this.selected, required this.onTap});

  final SDGlassTab tab;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final SDTheme theme = context.sdTheme;

    return Semantics(
      button: true,
      selected: selected,
      label: tab.label,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Center(child: SDIcon(tab.icon, color: selected ? theme.primary : theme.ink)),
      ),
    );
  }
}
