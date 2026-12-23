import 'package:material_ui/material_ui.dart';
import 'package:system_design/system_design.dart';

import '../demo.dart';
import '../gallery_entry.dart';

const List<SDOption<int>> _options = <SDOption<int>>[SDOption<int>(0, 'Never', icon: Icons.block_rounded), SDOption<int>(1, 'Every week', icon: Icons.event_repeat_rounded), SDOption<int>(2, 'Every month')];

/// A sheet's body on the surface the sheet has, so its image needs no open route.
Widget _sheet(Widget child) {
  return Builder(
    builder: (BuildContext context) {
      return Material(color: context.sdTheme.surface, borderRadius: const BorderRadius.vertical(top: Radius.circular(24)), child: SDSheet(closeLabel: 'Close', child: child));
    },
  );
}

final GalleryGroup overlaysGroup = GalleryGroup('Overlays', <GalleryEntry>[
  GalleryEntry(
    'SDSheet',
    (BuildContext context) {
      return Samples(<Widget>[
        _sheet(const SDText('A sheet', kind: SDTextKind.title)),
        Builder(builder: (BuildContext context) {
          return Material(color: context.sdTheme.surface, child: const SDSheet(closeLabel: 'Close', title: 'With its title', child: SDText('The body')));
        }),
        SDButton(
          label: 'Open one',
          variant: SDButtonVariant.secondary,
          onPressed: () => showSDSheet<void>(context, sheet: const SDSheet(closeLabel: 'Close', child: SDText('A sheet', kind: SDTextKind.title))),
        ),
      ]);
    },
  ),
  GalleryEntry('SDOptionSheet', (BuildContext _) {
    return _sheet(const SDOptionSheet<int>(title: 'Repeat', options: _options, selected: 1));
  }),
  GalleryEntry('SDExplainSheet', (BuildContext _) {
    return _sheet(const SDExplainSheet(title: 'Sync', message: 'Your data is copied to your account, so a new phone has it too.'));
  }),
  GalleryEntry(
    'SDOptionRow',
    (BuildContext _) {
      return SDCard(
        child: Demo<int>(1, (int value, ValueChanged<int> set) {
          return SDOptionRow<int>(label: 'Repeat', options: _options, selected: value, onChanged: set, closeLabel: 'Close');
        }),
      );
    },
  ),
  GalleryEntry(
    'SDDialog',
    (BuildContext _) {
      return const SDDialog(
        title: 'Keep this photo?',
        body: 'It is only on this phone.',
        icon: SDGlyph.warning,
        actions: <Widget>[SDButton(label: 'Keep', onPressed: nothing), SDButton(label: 'Later', variant: SDButtonVariant.secondary, onPressed: nothing)],
      );
    },
  ),
  GalleryEntry('SDConfirmDialog', (BuildContext _) {
    return const SDConfirmDialog(title: 'Delete account?', body: 'This cannot be undone.', confirmLabel: 'Delete', cancelLabel: 'Keep it');
  }),
  GalleryEntry(
    'SDLoadingOverlay',
    glass: true,
    height: 240,
    (BuildContext _) {
      return const SDLoadingOverlay(
        loading: true,
        message: 'Signing in…',
        child: Samples(<Widget>[
          SDButton(label: 'Under it', onPressed: nothing),
          SDButton(label: 'Not tappable', variant: SDButtonVariant.secondary, onPressed: nothing),
        ]),
      );
    },
  ),
  GalleryEntry(
    'SDNotice',
    glass: true,
    (BuildContext _) {
      return SampleRow(<Widget>[
        for (final SDNoticeKind kind in SDNoticeKind.values) SDNotice(message: 'A ${kind.name} notice', kind: kind),
        const SDNotice(message: 'Item removed', actionLabel: 'Undo', onAction: nothing),
      ]);
    },
  ),
]);
