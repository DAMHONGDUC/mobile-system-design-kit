import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

import '../../surfaces/sd_glyph/sd_glyph.dart';
import '../../surfaces/sd_icon/sd_icon.dart';

/// What a status says, which sets its colour and icon (the icon says it too, not the colour alone).
enum SDStatusKind {
  /// Done: paid, received, ready.
  success,

  /// Needs the user now: overdue, failed.
  danger,

  /// Needs a look soon: low stock, ends today.
  warning,

  /// Under way, nothing to do: shipped, syncing.
  info,

  /// Not done yet, nothing wrong: unpaid before its due date.
  neutral,
}

/// One status ("Paid this period", "Overdue 05/01") as a small tinted pill with its icon.
class SDStatusPill extends StatelessWidget {
  const SDStatusPill({super.key, required this.label, required this.kind});

  final String label;
  final SDStatusKind kind;

  @override
  Widget build(BuildContext context) {
    final SDTheme theme = context.sdTheme;
    final (Color colour, Color fill, IconData icon) = switch (kind) {
      SDStatusKind.success => (theme.success, theme.successSoft, SDGlyph.check),
      SDStatusKind.danger => (theme.danger, theme.danger.withValues(alpha: SDTheme.washOpacity), SDGlyph.warning),
      SDStatusKind.warning => (theme.warning, theme.warning.withValues(alpha: SDTheme.washOpacity), SDGlyph.warning),
      SDStatusKind.info => (theme.primary, theme.accentSoft, SDGlyph.info),
      SDStatusKind.neutral => (theme.muted, theme.chip, SDGlyph.pending),
    };

    return DecoratedBox(
      decoration: BoxDecoration(color: fill, borderRadius: BorderRadius.circular(SDSpacingConstant.r999)),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: SDSpacingConstant.w8, vertical: SDSpacingConstant.h2),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            SDIcon(icon, size: SDIconSize.small, color: colour),
            SizedBox(width: SDSpacingConstant.w4),
            Flexible(child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis, style: SDTextStyle.captionStrong(theme).copyWith(color: colour))),
          ],
        ),
      ),
    );
  }
}
