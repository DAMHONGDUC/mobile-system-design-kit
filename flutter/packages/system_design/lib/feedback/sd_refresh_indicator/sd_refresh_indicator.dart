import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

/// Pull to refresh, the same ring on every list. [child] needs [AlwaysScrollableScrollPhysics] so a short list still pulls.
class SDRefreshIndicator extends StatelessWidget {
  const SDRefreshIndicator({super.key, required this.onRefresh, required this.child, this.edgeOffset = 0});

  final RefreshCallback onRefresh;
  final Widget child;

  /// Where the ring drops in from, for a list that scrolls under a floating header.
  final double edgeOffset;

  @override
  Widget build(BuildContext context) {
    final SDTheme theme = context.sdTheme;

    return RefreshIndicator(
      onRefresh: onRefresh,
      color: theme.primary,
      backgroundColor: theme.surface,
      elevation: 0,
      edgeOffset: edgeOffset,
      child: child,
    );
  }
}
