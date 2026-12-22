import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

/// A wait whose result has no known shape; where the shape is known, use SDSkeleton.
class SDLoading extends StatelessWidget {
  const SDLoading({super.key, this.page = false, this.color, this.semanticLabel});

  /// Larger and centred, for a whole body; otherwise the size of an icon, for a row or a button.
  final bool page;
  final Color? color;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final double side = page ? SDSpacingConstant.r32 : SDSpacingConstant.r16;
    final Widget ring = SizedBox.square(
      dimension: side,
      child: CircularProgressIndicator(strokeWidth: SDSpacingConstant.w2, color: color ?? context.sdTheme.primary, semanticsLabel: semanticLabel),
    );

    return page ? Center(child: ring) : ring;
  }
}
