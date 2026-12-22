import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

import '../sd_page_width/sd_page_width.dart';

/// A screen on the app's background: [header], then [body] at a readable width, then [bottom].
/// It adds no safe area: the header and SDBottomActions take their own.
class SDScaffold extends StatelessWidget {
  const SDScaffold({super.key, required this.body, this.header, this.bottom, this.floating, this.extendBody = false, this.fullWidth = false});

  final Widget body;

  /// Usually an SDHeaderBar.
  final PreferredSizeWidget? header;

  /// SDBottomActions, or a shell's SDGlassTabBar.
  final Widget? bottom;

  /// A button over the body, such as SDFloatingAdd.
  final Widget? floating;

  /// Lets the body scroll under [bottom], for a glass bar.
  final bool extendBody;

  /// The body fills a wide window, for a grid or a split view that lays itself out.
  final bool fullWidth;

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: context.sdTheme.background,
    appBar: header,
    bottomNavigationBar: bottom,
    floatingActionButton: floating,
    extendBody: extendBody,
    body: GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: fullWidth ? body : SDPageWidth(child: body),
    ),
  );
}
