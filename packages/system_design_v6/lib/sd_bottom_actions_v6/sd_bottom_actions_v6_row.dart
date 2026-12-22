part of 'sd_bottom_actions_v6.dart';

class _ActionRow extends StatelessWidget {
  const _ActionRow({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Row(
        children: <Widget>[
          for (final (int index, Widget child) in children.indexed) ...<Widget>[
            if (index > 0) SizedBox(width: SdDimensionV6.actionGap),
            Expanded(child: child),
          ],
        ],
      );
}
