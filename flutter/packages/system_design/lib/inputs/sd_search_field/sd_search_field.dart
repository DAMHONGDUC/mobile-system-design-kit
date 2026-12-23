import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

import '../../surfaces/sd_glyph/sd_glyph.dart';
import '../../surfaces/sd_icon/sd_icon.dart';

/// The search pill: a glass icon, the query, and a clear button once something is typed.
class SDSearchField extends StatelessWidget {
  const SDSearchField({super.key, required this.controller, required this.hint, required this.clearLabel, this.onChanged, this.onSubmitted, this.autofocus = false, this.focusNode});

  final TextEditingController controller;
  final String hint;

  /// Read out for the clear button.
  final String clearLabel;

  /// Called on typing and on clearing, with the new query.
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final bool autofocus;
  final FocusNode? focusNode;

  @override
  Widget build(BuildContext context) {
    final SDTheme theme = context.sdTheme;

    return Container(
      constraints: BoxConstraints(minHeight: SDDimension.touchTarget),
      padding: EdgeInsetsDirectional.only(start: SDSpacingConstant.w16),
      decoration: ShapeDecoration(color: theme.chip, shape: const StadiumBorder()),
      child: Row(
        children: <Widget>[
          SDIcon(SDGlyph.search, color: theme.faint),
          SizedBox(width: SDSpacingConstant.w8),
          Expanded(
            child: TextField(
              controller: controller,
              focusNode: focusNode,
              autofocus: autofocus,
              textInputAction: TextInputAction.search,
              onChanged: onChanged,
              onSubmitted: onSubmitted,
              cursorColor: theme.primary,
              style: SDTextStyle.body(theme),
              decoration: InputDecoration.collapsed(hintText: hint, hintStyle: SDTextStyle.body(theme).copyWith(color: theme.hint)),
            ),
          ),
          ValueListenableBuilder<TextEditingValue>(
            valueListenable: controller,
            builder: (BuildContext _, TextEditingValue query, Widget? _) {
                    return query.text.isEmpty
                  ? SizedBox(width: SDSpacingConstant.w16)
                  : IconButton(
                      tooltip: clearLabel,
                      onPressed: () {
                        controller.clear();
                        onChanged?.call('');
                      },
                      icon: SDIcon(SDGlyph.close, size: SDIconSize.small, color: theme.muted),
                    );
                  },
          ),
        ],
      ),
    );
  }
}
