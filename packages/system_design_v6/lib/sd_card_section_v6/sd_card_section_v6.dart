import 'package:material_ui/material_ui.dart';
import 'package:system_design_core/core.dart';

import '../sd_card_v6/sd_card_v6.dart';
import '../sd_section_header_v6/sd_section_header_v6.dart';
import '../sd_text_style_v6/sd_text_style_v6.dart';
import '../sd_theme_v6/sd_theme_v6.dart';

/// The one card of a detail screen: its title above it, outside the card, then an [SdCardV6] holding [child].
/// A typed field shows an [SdEditIconV6] inside the card, never next to this title; a picked field keeps its chevron.
class SdCardSectionV6 extends StatelessWidget {
  const SdCardSectionV6({super.key, required this.title, required this.child, this.onTap, this.caption, this.info, this.tone});

  final String title;
  final Widget child;
  final VoidCallback? onTap;

  /// A short muted note on its own line under the title, outside the card.
  final String? caption;

  /// The section's explanation, behind an info icon beside the title.
  final Widget? info;

  /// An amount input's colour: a stroke around the card and a faint wash inside it. Null keeps the plain card.
  final Color? tone;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: <Widget>[
      Semantics(header: true, child: SdSectionHeaderV6(title, info: info)),
      // The caption on a line of its own under the title, still above the card, inset as the title is.
      if (caption case final String text) ...<Widget>[
        SizedBox(height: SdSpacingConstant.h2),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: SdSpacingConstant.w4),
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: SdTextStyleV6.note(context.sdTheme6).copyWith(color: context.sdTheme6.muted),
          ),
        ),
      ],
      SizedBox(height: SdSpacingConstant.h8),
      SdCardV6(onTap: onTap, outline: tone, color: tone == null ? null : context.sdTheme6.toneWash(tone!), child: child),
    ],
  );
}
