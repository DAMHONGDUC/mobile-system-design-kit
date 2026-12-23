import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

import '../../feedback/sd_loading/sd_loading.dart';
import '../../surfaces/sd_card/sd_card.dart';
import '../../surfaces/sd_glass/sd_glass.dart';

/// Holds a whole screen while something runs that must not be interrupted: no tap, typing or going back until [loading] ends.
/// Wrap the screen's scaffold, so its header is covered too; the caller bounds the wait, as the user cannot leave it.
class SDLoadingOverlay extends StatelessWidget {
  const SDLoadingOverlay({super.key, required this.loading, required this.message, required this.child});

  final bool loading;

  /// What is being waited for, shown under the ring and read out.
  final String message;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !loading,
      child: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          ExcludeSemantics(excluding: loading, child: ExcludeFocus(excluding: loading, child: child)),
          AnimatedSwitcher(
            duration: SDMotion.of(context, SDMotion.fast),
            child: loading ? _Veil(message: message) : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}

class _Veil extends StatelessWidget {
  const _Veil({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final Widget body = Padding(
      padding: EdgeInsets.all(SDSpacingConstant.w24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          SizedBox.square(dimension: SDSpacingConstant.r32, child: const SDLoading(page: true)),
          SizedBox(height: SDSpacingConstant.h12),
          Text(message, textAlign: TextAlign.center, style: SDTextStyle.bodyStrong(context.sdTheme)),
        ],
      ),
    );

    return Stack(
      fit: StackFit.expand,
      children: <Widget>[
        const ModalBarrier(dismissible: false, color: SDTheme.veil),
        Center(
          child: Padding(
            padding: EdgeInsets.all(SDDimension.gutter),
            child: Material(
              type: MaterialType.transparency,
              child: Semantics(
                liveRegion: true,
                child: context.sdLook.glass ? SDGlass(borderRadius: BorderRadius.circular(SDSpacingConstant.r24), child: body) : SDCard(child: body),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
