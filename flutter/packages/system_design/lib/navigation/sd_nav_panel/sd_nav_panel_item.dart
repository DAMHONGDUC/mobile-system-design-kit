part of 'sd_nav_panel.dart';

/// One tab as a row: the selected one sits on a tint, besides its colour.
class _NavPanelItem extends StatelessWidget {
  const _NavPanelItem({required this.tab, required this.selected, required this.onTap});

  final SDGlassTab tab;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final SDTheme theme = context.sdTheme;
    final BorderRadius corners = BorderRadius.circular(SDSpacingConstant.r12);
    final Color color = selected ? theme.primary : theme.ink;

    return Semantics(
      button: true,
      selected: selected,
      label: tab.label,
      excludeSemantics: true,
      onTap: onTap,
      child: Material(
        color: selected ? theme.accentSoft : Colors.transparent,
        borderRadius: corners,
        child: InkWell(
          borderRadius: corners,
          onTap: onTap,
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: SDDimension.buttonHeight),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: SDSpacingConstant.w12),
              child: Row(
                children: <Widget>[
                  SDIcon(tab.icon, color: color),
                  SizedBox(width: SDSpacingConstant.w12),
                  Expanded(child: Text(tab.label, maxLines: 1, overflow: TextOverflow.ellipsis, style: SDTextStyle.bodyStrong(theme).copyWith(color: color))),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
