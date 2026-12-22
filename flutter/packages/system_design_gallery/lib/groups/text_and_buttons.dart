import 'package:material_ui/material_ui.dart';
import 'package:system_design/system_design.dart';

import '../demo.dart';
import '../gallery_entry.dart';

final GalleryGroup textGroup = GalleryGroup('Text', <GalleryEntry>[
  GalleryEntry('SDText', (BuildContext _) {
    return Samples(<Widget>[for (final SDTextKind kind in SDTextKind.values) SDText('${kind.name} 1,250', kind: kind)]);
  }),
  GalleryEntry('SDErrorLine', (BuildContext _) {
    return const SDErrorLine(text: 'Enter an amount');
  }),
]);

final GalleryGroup buttonsGroup = GalleryGroup('Buttons', <GalleryEntry>[
  GalleryEntry(
    'SDButton',
    glass: true,
    (BuildContext _) {
      return Samples(<Widget>[
        for (final SDButtonVariant variant in SDButtonVariant.values) SDButton(label: variant.name, variant: variant, onPressed: nothing),
        const SDButton(label: 'With an icon', icon: Icons.photo_camera_rounded, onPressed: nothing),
        const SDButton(label: 'Disabled', onPressed: null),
        const SDButton(label: 'Working', busy: true, onPressed: nothing),
        const Row(spacing: 8, children: <Widget>[SDButton(label: 'Small', size: SDButtonSize.small, onPressed: nothing), SDButton(label: 'Small', icon: SDGlyph.add, size: SDButtonSize.small, variant: SDButtonVariant.secondary, onPressed: nothing)]),
      ]);
    },
  ),
  GalleryEntry(
    'SDSocialButton',
    glass: true,
    (BuildContext _) {
      return const Samples(<Widget>[
        SDSocialButton(provider: SDSocialProvider.apple, label: 'Continue with Apple', variant: SDButtonVariant.primary, onPressed: nothing),
        SDSocialButton(provider: SDSocialProvider.google, label: 'Continue with Google', onPressed: nothing),
        SDSocialButton(provider: SDSocialProvider.apple, label: 'Continue with Apple', onPressed: nothing),
        SDSocialButton(provider: SDSocialProvider.google, label: 'Signing in…', onPressed: null),
      ]);
    },
  ),
  GalleryEntry(
    'SDRoundButton',
    glass: true,
    (BuildContext context) {
      return SampleRow(<Widget>[
        const SDRoundButton(icon: SDGlyph.back, label: 'Back', onTap: nothing),
        const SDRoundButton(icon: Icons.receipt_long_rounded, label: 'Bills', onTap: nothing, badge: 3),
        const SDRoundButton(icon: Icons.receipt_long_rounded, label: 'Bills', onTap: nothing, badge: 12),
        SDRoundButton(icon: Icons.delete_outline_rounded, label: 'Delete', onTap: nothing, iconColor: context.sdTheme.danger),
      ]);
    },
  ),
  GalleryEntry('SDFloatingButton', glass: true, (BuildContext _) {
    return const SampleRow(<Widget>[SDFloatingButton(icon: SDGlyph.add, label: 'Add', onTap: nothing)]);
  }),
  GalleryEntry('SDFloatingAdd', height: 160, (BuildContext _) {
    return const SDFloatingAdd(label: 'Add', onAdd: nothing, child: SDEmptyState(title: 'A list', kind: SDEmptyKind.page));
  }),
  GalleryEntry('SDGlassActionButton', glass: true, (BuildContext _) {
    return const SampleRow(<Widget>[SDGlassActionButton(icon: Icons.document_scanner_rounded, label: 'Scan', onTap: nothing)]);
  }),
  GalleryEntry('SDInfoButton', (BuildContext _) {
    return const SampleRow(<Widget>[SDInfoButton(title: 'Sync', message: 'Your data is copied to your account.', tooltip: 'About sync', closeLabel: 'Close')]);
  }),
  GalleryEntry('SDPressableScale', (BuildContext _) {
    return const SDPressableScale(label: 'Open', onTap: nothing, child: SDCard(child: SDRow(label: 'Press and hold me')));
  }),
]);
