import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

/// A screen on the app's background: [header], [body], [bottom]. It fills the window it is given, on a tablet too.
/// It adds no safe area: the header and SDBottomActions take their own.
class SDScaffold extends StatelessWidget {
  const SDScaffold({super.key, required this.body, this.header, this.bottom, this.floating, this.extendBody = false});

  final Widget body;

  /// Usually an SDHeaderBar.
  final PreferredSizeWidget? header;

  /// SDBottomActions, or a shell's SDGlassTabBar.
  final Widget? bottom;

  /// A button over the body, such as SDFloatingAdd.
  final Widget? floating;

  /// Lets the body scroll under [bottom], for a glass bar.
  final bool extendBody;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.sdTheme.background,
      appBar: header,
      bottomNavigationBar: bottom,
      floatingActionButton: floating,
      extendBody: extendBody,
      body: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: body,
      ),
    );
  }
}
