import 'dart:async';

import 'package:flutter/semantics.dart' show CustomSemanticsAction;
import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

import '../sd_icon/sd_icon.dart';

/// What a swipe does: the panel it uncovers names the action before the finger lifts.
final class SDSwipeAction {
  const SDSwipeAction({required this.icon, required this.label, required this.color, required this.onTriggered});

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTriggered;
}

/// A list row with an action behind either side. The row slides back; the owner of the list removes it.
/// Swiping is a shortcut: the same action must be reachable by a tap, and screen readers get it as a custom action.
class SDSwipeRow extends StatelessWidget {
  const SDSwipeRow({super.key, required this.rowKey, required this.child, this.start, this.end});

  final Key rowKey;
  final Widget child;
  final SDSwipeAction? start;
  final SDSwipeAction? end;

  @override
  Widget build(BuildContext context) {
    final SDSwipeAction? first = start;
    final SDSwipeAction? last = end;

    if (first == null && last == null) return child;

    return Semantics(
      customSemanticsActions: <CustomSemanticsAction, VoidCallback>{
        for (final SDSwipeAction action in <SDSwipeAction>[?first, ?last]) CustomSemanticsAction(label: action.label): action.onTriggered,
      },
      child: Dismissible(
        key: rowKey,
        direction: switch ((first, last)) {
          (null, _) => DismissDirection.endToStart,
          (_, null) => DismissDirection.startToEnd,
          _ => DismissDirection.horizontal,
        },
        background: first == null ? const SizedBox.shrink() : _SwipePanel(action: first, alignment: AlignmentDirectional.centerStart),
        secondaryBackground: last == null ? null : _SwipePanel(action: last, alignment: AlignmentDirectional.centerEnd),
        confirmDismiss: (DismissDirection direction) async {
          unawaited(SDMotion.hold());
          (direction == DismissDirection.startToEnd ? first : last)?.onTriggered();

          return false;
        },
        child: child,
      ),
    );
  }
}

class _SwipePanel extends StatelessWidget {
  const _SwipePanel({required this.action, required this.alignment});

  final SDSwipeAction action;
  final AlignmentDirectional alignment;

  @override
  Widget build(BuildContext context) {
    final SDTheme theme = context.sdTheme;

    return Container(
      color: action.color,
      alignment: alignment,
      padding: EdgeInsets.symmetric(horizontal: SDSpacingConstant.w20),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          SDIcon(action.icon, color: theme.onPrimary),
          SizedBox(width: SDSpacingConstant.w8),
          Flexible(child: Text(action.label, maxLines: 1, overflow: TextOverflow.ellipsis, style: SDTextStyle.bodyStrong(theme).copyWith(color: theme.onPrimary))),
        ],
      ),
    );
  }
}
