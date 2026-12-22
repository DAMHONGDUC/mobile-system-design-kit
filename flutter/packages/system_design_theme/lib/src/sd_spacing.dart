import 'package:material_ui/material_ui.dart';
import 'package:system_design_core/core.dart';

/// Room between two widgets in a column; 12 unless [height] says otherwise.
class SDVerticalSpacing extends StatelessWidget {
  const SDVerticalSpacing({super.key, this.height});

  final double? height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(height: height ?? SDSpacingConstant.h12);
  }
}

/// Room between two widgets in a row; 12 unless [width] says otherwise.
class SDHorizontalSpacing extends StatelessWidget {
  const SDHorizontalSpacing({super.key, this.width});

  final double? width;

  @override
  Widget build(BuildContext context) {
    return SizedBox(width: width ?? SDSpacingConstant.w12);
  }
}
