import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

import '../sd_card/sd_card.dart';
import '../sd_section_header/sd_section_header.dart';

/// The one card of a detail screen: its title above it, outside the card, then an [SDCard] holding [child].
/// A typed field shows an [SDEditIcon] inside the card, never next to this title; a picked field keeps its chevron.
class SDCardSection extends StatelessWidget {
  const SDCardSection({super.key, required this.title, required this.child, this.onTap, this.caption, this.info, this.tone});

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
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Semantics(header: true, child: SDSectionHeader(title, info: info)),
        // The caption on a line of its own under the title, still above the card, inset as the title is.
        if (caption case final String text) ...<Widget>[
          SizedBox(height: SDSpacingConstant.h2),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: SDSpacingConstant.w4),
            child: Text(
              text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: SDTextStyle.note(context.sdTheme).copyWith(color: context.sdTheme.muted),
            ),
          ),
        ],
        SizedBox(height: SDSpacingConstant.h8),
        SDCard(onTap: onTap, outline: tone, color: tone == null ? null : context.sdTheme.toneWash(tone!), child: child),
      ],
    );
  }
}
