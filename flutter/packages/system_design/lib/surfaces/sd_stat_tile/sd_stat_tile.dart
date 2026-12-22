import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

import '../sd_card/sd_card.dart';
import '../sd_icon/sd_icon.dart';

/// One figure in a card: what it is, the figure, an optional note under it.
class SDStatTile extends StatelessWidget {
  const SDStatTile({super.key, required this.label, required this.value, this.caption, this.icon, this.tone, this.onTap});

  /// Drawn, muted, when there is no figure yet.
  static const String empty = '—';

  final String label;

  /// Already formatted; null draws [empty], never a zero.
  final String? value;
  final String? caption;
  final IconData? icon;

  /// The figure's colour, such as red for money out; null is the ink.
  final Color? tone;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final SDTheme theme = context.sdTheme;
    final String? figure = value;

    return MergeSemantics(
      child: SDCard(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.all(SDSpacingConstant.w16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Row(
                children: <Widget>[
                  if (icon case final IconData glyph) ...<Widget>[SDIcon(glyph, size: SDIconSize.small, color: theme.muted), SizedBox(width: SDSpacingConstant.w6)],
                  Expanded(child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis, style: SDTextStyle.caption(theme))),
                ],
              ),
              SizedBox(height: SDSpacingConstant.h8),
              // A long figure shrinks: cut digits would read as another amount.
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  figure ?? empty,
                  maxLines: 1,
                  style: SDTextStyle.title(theme).copyWith(color: figure == null ? theme.faint : tone, fontFeatures: SDTextStyle.tabular),
                ),
              ),
              if (caption case final String note) ...<Widget>[
                SizedBox(height: SDSpacingConstant.h4),
                Text(note, maxLines: 1, overflow: TextOverflow.ellipsis, style: SDTextStyle.caption(theme)),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
