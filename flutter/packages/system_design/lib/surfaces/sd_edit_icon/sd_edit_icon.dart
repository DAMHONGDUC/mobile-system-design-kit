import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

import '../sd_glyph/sd_glyph.dart';
import '../sd_icon/sd_icon.dart';

/// The pencil inside a card at the end of a typed field (text, amount); picked fields keep their chevron.
/// [active] while its editor is open. Read by its row, never on its own.
class SDEditIcon extends StatelessWidget {
  const SDEditIcon({super.key, this.active = false});

  final bool active;

  @override
  Widget build(BuildContext context) {
        return ExcludeSemantics(
          child: SDIcon(SDGlyph.edit, size: SDIconSize.small, color: active ? context.sdTheme.primary : context.sdTheme.muted),
        );
      }
}
