import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

import '../../surfaces/sd_icon/sd_icon.dart';

/// A question or a message in the middle of the screen; [actions] are SDButtons, stacked, the main one first.
/// For a plain yes or no before a delete, use SDConfirmDialog.
class SDDialog extends StatelessWidget {
  const SDDialog({super.key, required this.title, this.body, this.icon, this.content, this.actions = const <Widget>[]});

  final String title;
  final String? body;
  final IconData? icon;

  /// Anything under the text, such as a list of choices; it scrolls when it is too tall.
  final Widget? content;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final SDTheme theme = context.sdTheme;

    return Dialog(
      backgroundColor: theme.surface,
      constraints: BoxConstraints(maxWidth: SDSpacingConstant.w480),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(SDSpacingConstant.r24)),
      child: Padding(
        padding: EdgeInsets.all(SDSpacingConstant.w24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            if (icon case final IconData glyph) ...<Widget>[SDIcon(glyph, size: SDIconSize.large, color: theme.warning), SizedBox(height: SDSpacingConstant.h12)],
            Text(title, style: SDTextStyle.title(theme)),
            if (body case final String text) ...<Widget>[SizedBox(height: SDSpacingConstant.h8), Text(text, style: SDTextStyle.body(theme).copyWith(color: theme.muted))],
            if (content case final Widget below) ...<Widget>[SizedBox(height: SDSpacingConstant.h16), Flexible(child: SingleChildScrollView(child: below))],
            for (final (int index, Widget action) in actions.indexed) ...<Widget>[SizedBox(height: index == 0 ? SDSpacingConstant.h24 : SDDimension.actionGap), action],
          ],
        ),
      ),
    );
  }
}

extension SDDialogPresenter on SDDialog {
  Future<T?> show<T>(BuildContext context, {bool dismissible = true}) => showSDDialog<T>(context, dialog: this, dismissible: dismissible);
}

/// [dialog] is an [SDDialog], or an app's widget that builds one with its own strings.
Future<T?> showSDDialog<T>(BuildContext context, {required Widget dialog, bool dismissible = true}) =>
    showDialog<T>(context: context, useRootNavigator: true, barrierDismissible: dismissible, builder: (BuildContext _) {
      return dialog;
    });
