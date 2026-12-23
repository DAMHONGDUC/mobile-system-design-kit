import 'package:material_ui/material_ui.dart';
import 'package:system_design/system_design.dart';

import '../demo.dart';
import '../gallery_entry.dart';

final GalleryGroup surfacesGroup = GalleryGroup('Surfaces', <GalleryEntry>[
  GalleryEntry(
    'SDCard',
    (BuildContext context) {
      return Samples(<Widget>[
        const SDCard(child: SDRow(label: 'Plain')),
        const SDCard(padding: EdgeInsets.all(20), child: SDText('Free content, padded')),
        const SDCard(onTap: nothing, child: SDRow(label: 'Can be pressed', emphasized: true)),
        SDCard(outline: context.sdTheme.danger, color: context.sdTheme.toneWash(context.sdTheme.danger), child: const SDRow(label: 'Marked with a tone')),
      ]);
    },
  ),
  GalleryEntry('SDCardSection', (BuildContext _) {
    return const SDCardSection(title: 'Security', caption: 'Asked for each time the app opens', child: SDRow(label: 'Face ID', emphasized: true));
  }),
  GalleryEntry(
    'SDRow',
    (BuildContext _) {
      return const SDCard(
        child: Samples(<Widget>[
          SDRow(label: 'Date', trailing: SDText('22 Dec')),
          SDRow(label: 'Export', subtitle: 'A file you can open anywhere', emphasized: true, onTap: nothing, trailing: SDIcon(SDGlyph.chevron)),
          SDRow(label: 'Last backup', subtitle: '128 photos', emphasized: true, leading: SDRoundIcon(Icons.cloud_done_rounded)),
        ]),
      );
    },
  ),
  GalleryEntry(
    'SDSwipeRow',
    (BuildContext context) {
      return SDCard(
        child: SDSwipeRow(
          rowKey: const ValueKey<String>('row'),
          end: SDSwipeAction(icon: Icons.delete_outline_rounded, label: 'Delete', color: context.sdTheme.danger, onTriggered: nothing),
          child: const SDRow(label: 'Swipe me left', emphasized: true),
        ),
      );
    },
  ),
  GalleryEntry(
    'SDSectionHeader',
    (BuildContext _) {
      return const Samples(<Widget>[
        SDSectionHeader('This month', action: SDText('Edit', kind: SDTextKind.captionStrong)),
        SDSectionHeader('To ship', caption: '3 orders, the oldest from Monday'),
      ]);
    },
  ),
  GalleryEntry('SDDivider', (BuildContext _) {
    return const Samples(<Widget>[SDText('Above'), SDDivider(), SDText('Below')]);
  }),
  GalleryEntry('SDGlass', glass: true, (BuildContext _) {
    return SDGlass(borderRadius: BorderRadius.circular(24), child: const Padding(padding: EdgeInsets.all(24), child: SDText('Glass')));
  }),
  GalleryEntry(
    'SDStatTile',
    (BuildContext context) {
      return Row(
        spacing: 12,
        children: <Widget>[
          Expanded(child: SDStatTile(label: 'Spent', value: '1,250,000', caption: '12 this week', icon: Icons.south_west_rounded, tone: context.sdTheme.danger)),
          const Expanded(child: SDStatTile(label: 'Saved', value: null, caption: 'Nothing yet')),
        ],
      );
    },
  ),
  GalleryEntry('SDImage', (BuildContext _) {
    return const SampleRow(<Widget>[SDImage(image: AssetImage('missing.png'), width: 120, height: 80, semanticLabel: 'A picture that cannot be read')]);
  }),
  GalleryEntry('SDIcon', (BuildContext _) {
    return SampleRow(<Widget>[for (final SDIconSize size in SDIconSize.values) SDIcon(Icons.savings_rounded, size: size)]);
  }),
  GalleryEntry('SDRoundIcon', (BuildContext _) {
    return const SampleRow(<Widget>[SDRoundIcon(Icons.savings_rounded), SDRoundIcon(Icons.savings_rounded, color: Color(0xFF8E3BC0)), SDRoundIcon(Icons.savings_rounded, size: SDIconSize.hero)]);
  }),
  GalleryEntry('SDEditIcon', (BuildContext _) {
    return const SampleRow(<Widget>[SDEditIcon(), SDEditIcon(active: true)]);
  }),
]);
