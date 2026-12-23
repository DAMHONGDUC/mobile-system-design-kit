import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

import '../../surfaces/sd_icon/sd_icon.dart';
import '../sd_first_letter_formatter/sd_first_letter_formatter.dart';

/// The one text input: every field in the app is this, so they share fill, focus ring and the light [SDTheme.hint] placeholder.
/// The error line is text, never colour alone.
class SDTextField extends StatelessWidget {
  const SDTextField({
    super.key,
    required this.controller,
    this.hint,
    this.errorText,
    this.keyboardType,
    this.obscureText = false,
    this.autofocus = false,
    this.inputFormatters,
    this.style,
    this.textInputAction,
    this.onSubmitted,
    this.onChanged,
    this.textAlign = TextAlign.start,
    this.plain = false,
    this.focusNode,
    this.minLines,
    this.maxLines = 1,
    this.capitalize = false,
    this.label,
    this.isRequired = false,
    this.helper,
    this.prefixIcon,
    this.suffix,
    this.enabled = true,
    this.autofillHints,
    this.onEditingComplete,
  });

  final TextEditingController controller;
  final String? hint;
  final String? errorText;
  final TextInputType? keyboardType;
  final bool obscureText;
  final bool autofocus;
  final List<TextInputFormatter>? inputFormatters;
  final TextStyle? style;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onSubmitted;
  final ValueChanged<String>? onChanged;
  final TextAlign textAlign;

  /// No fill and no border: the field sits inside a row or under a big amount.
  final bool plain;

  /// Lets a larger area around the field (a label, a currency suffix) give it focus.
  final FocusNode? focusNode;

  /// Height in lines; a note box opens at three, the text wraps and scrolls inside it past [maxLines].
  final int? minLines;
  final int? maxLines;

  /// A title or description: each sentence starts with a capital, the first letter always.
  final bool capitalize;

  /// Names the field above it, in a form; a field alone in its card is named by the card.
  final String? label;

  /// Marks [label] with a star.
  final bool isRequired;

  /// A line under the field; the error takes its place.
  final String? helper;
  final IconData? prefixIcon;

  /// At the field's end, such as a unit or a scan button.
  final Widget? suffix;
  final bool enabled;
  final List<String>? autofillHints;
  final VoidCallback? onEditingComplete;

  @override
  Widget build(BuildContext context) {
    final SDTheme theme = context.sdTheme;
    final OutlineInputBorder border = OutlineInputBorder(borderRadius: BorderRadius.circular(SDSpacingConstant.r12), borderSide: BorderSide.none);

    final Widget field = TextField(
      enabled: enabled,
      autofillHints: autofillHints,
      onEditingComplete: onEditingComplete,
      controller: controller,
      focusNode: focusNode,
      minLines: minLines,
      maxLines: maxLines,
      keyboardType: keyboardType,
      obscureText: obscureText,
      autofocus: autofocus,
      inputFormatters: capitalize ? <TextInputFormatter>[...?inputFormatters, const SDFirstLetterFormatter()] : inputFormatters,
      textCapitalization: capitalize ? TextCapitalization.sentences : TextCapitalization.none,
      textInputAction: textInputAction,
      onSubmitted: onSubmitted,
      onChanged: onChanged,
      textAlign: textAlign,
      cursorColor: theme.primary,
      style: style ?? SDTextStyle.body(theme),
      decoration: InputDecoration(
        hintText: hint,
        // Same metrics as the text, so a large amount hint sits on the cursor's baseline.
        hintStyle: (style ?? SDTextStyle.body(theme)).copyWith(color: theme.hint),
        helperText: helper,
        helperMaxLines: 3,
        helperStyle: SDTextStyle.caption(theme),
        errorMaxLines: 3,
        prefixIcon: switch (prefixIcon) {
          final IconData glyph => Center(widthFactor: 1, heightFactor: 1, child: Padding(padding: EdgeInsetsDirectional.only(start: SDSpacingConstant.w16, end: SDSpacingConstant.w8), child: SDIcon(glyph, color: theme.faint))),
          null => null,
        },
        prefixIconConstraints: const BoxConstraints(),
        suffixIcon: suffix,
        suffixIconConstraints: BoxConstraints(minHeight: SDDimension.touchTarget),
        disabledBorder: border,
        errorText: errorText,
        errorStyle: SDTextStyle.caption(theme).copyWith(color: theme.danger),
        filled: !plain,
        fillColor: theme.chip,
        isDense: plain,
        contentPadding: plain ? EdgeInsets.zero : EdgeInsets.symmetric(horizontal: SDSpacingConstant.w16, vertical: SDSpacingConstant.h12),
        border: border,
        enabledBorder: border,
        focusedBorder: plain ? border : border.copyWith(borderSide: BorderSide(color: theme.primary)),
        errorBorder: border.copyWith(borderSide: BorderSide(color: theme.danger)),
        focusedErrorBorder: border.copyWith(borderSide: BorderSide(color: theme.danger)),
      ),
    );
    final Widget shown = enabled ? field : Opacity(opacity: SDTheme.disabledOpacity, child: field);

    return switch (label) {
      final String name => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Padding(
            padding: EdgeInsets.symmetric(horizontal: SDSpacingConstant.w4),
            child: Text.rich(
              TextSpan(text: name, children: <InlineSpan>[if (isRequired) TextSpan(text: ' *', style: TextStyle(color: theme.danger))]),
              style: SDTextStyle.overline(theme),
            ),
          ),
          SizedBox(height: SDSpacingConstant.h6),
          shown,
        ],
      ),
      null => shown,
    };
  }
}
