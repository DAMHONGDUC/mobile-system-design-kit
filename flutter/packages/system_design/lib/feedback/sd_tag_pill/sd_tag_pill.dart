import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

/// A short highlighted tag beside a value (suggested, default), in the accent tint.
class SDTagPill extends StatelessWidget {
  const SDTagPill({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final SDTheme theme = context.sdTheme;

    return DecoratedBox(
      decoration: BoxDecoration(color: theme.accentSoft, borderRadius: BorderRadius.circular(SDSpacingConstant.r999)),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: SDSpacingConstant.w8, vertical: SDSpacingConstant.h2),
        child: Text(label, maxLines: 1, style: SDTextStyle.captionStrong(theme).copyWith(color: theme.primary)),
      ),
    );
  }
}
