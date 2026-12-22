part of 'sd_glass_tab_bar_v6.dart';

/// Icon only (owner's call); the lens marks the selected tab besides its colour, and screen readers get the label.
class _GlassTabItem extends StatelessWidget {
  const _GlassTabItem({required this.tab, required this.selected, required this.onTap});

  final SdGlassTabV6 tab;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final SdThemeV6 theme = context.sdTheme6;

    return Semantics(
      button: true,
      selected: selected,
      label: tab.label,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Center(child: SdIconV6(tab.icon, color: selected ? theme.primary : theme.ink)),
      ),
    );
  }
}
