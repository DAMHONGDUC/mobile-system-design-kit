import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

/// The small red count on a button, a tab or a row; above 9 it reads "9+". The host's label says the number.
class SDCountBadge extends StatelessWidget {
  const SDCountBadge({super.key, required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    final SDTheme theme = context.sdTheme;
    final double size = SDSpacingConstant.w16;

    return Container(
      constraints: BoxConstraints(minWidth: size, minHeight: size),
      padding: EdgeInsets.symmetric(horizontal: SDSpacingConstant.w4),
      decoration: BoxDecoration(color: theme.danger, borderRadius: BorderRadius.circular(SDSpacingConstant.r999), border: Border.all(color: theme.background, width: SDSpacingConstant.h2 / 2)),
      // As small as the count: in a loose parent an alignment here would fill it.
      child: Center(
        widthFactor: 1,
        heightFactor: 1,
        child: Text(count > 9 ? '9+' : '$count', style: SDTextStyle.captionStrong(theme).copyWith(color: theme.onPrimary, fontSize: SDSpacingConstant.sp10, height: 1)),
      ),
    );
  }
}
