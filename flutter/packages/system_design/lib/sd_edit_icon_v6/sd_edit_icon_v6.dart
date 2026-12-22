import 'package:material_ui/material_ui.dart';

import '../sd_glyph_v6/sd_glyph_v6.dart';
import '../sd_icon_v6/sd_icon_v6.dart';
import '../sd_theme_v6/sd_theme_v6.dart';

/// The pencil inside a card at the end of a typed field (text, amount); picked fields keep their chevron.
/// [active] while its editor is open. Read by its row, never on its own.
class SdEditIconV6 extends StatelessWidget {
  const SdEditIconV6({super.key, this.active = false});

  final bool active;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
        child: SdIconV6(SdGlyphV6.edit, size: SdIconSizeV6.small, color: active ? context.sdTheme6.primary : context.sdTheme6.muted),
      );
}
