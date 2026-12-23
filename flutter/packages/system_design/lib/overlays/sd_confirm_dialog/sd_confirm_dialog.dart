import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

import '../../buttons/sd_button/sd_button.dart';

/// Yes / no question before something that cannot be undone.
class SDConfirmDialog extends StatelessWidget {
  const SDConfirmDialog({super.key, required this.title, required this.body, required this.confirmLabel, required this.cancelLabel});

  final String title;
  final String body;
  final String confirmLabel;
  final String cancelLabel;

  @override
  Widget build(BuildContext context) {
    final SDTheme theme = context.sdTheme;

    return Dialog(
      backgroundColor: theme.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(SDSpacingConstant.r24)),
      child: Padding(
        padding: EdgeInsets.all(SDSpacingConstant.w24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Text(title, style: SDTextStyle.title(theme)),
            SizedBox(height: SDSpacingConstant.h8),
            Text(body, style: SDTextStyle.body(theme).copyWith(color: theme.muted)),
            SizedBox(height: SDSpacingConstant.h24),
            SDButton(label: confirmLabel, variant: SDButtonVariant.danger, onPressed: () => Navigator.of(context).pop(true)),
            SizedBox(height: SDDimension.actionGap),
            SDButton(label: cancelLabel, variant: SDButtonVariant.secondary, onPressed: () => Navigator.of(context).pop(false)),
          ],
        ),
      ),
    );
  }
}

extension SDConfirmDialogPresenter on SDConfirmDialog {
  Future<bool> show(BuildContext context) async {
    final bool? confirmed = await showDialog<bool>(context: context, useRootNavigator: true, builder: (BuildContext _) {
      return this;
    });

    return confirmed ?? false;
  }
}
