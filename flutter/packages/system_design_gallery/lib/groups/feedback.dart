import 'package:material_ui/material_ui.dart';
import 'package:system_design/system_design.dart';

import '../demo.dart';
import '../gallery_entry.dart';

final GalleryGroup feedbackGroup = GalleryGroup('Feedback', <GalleryEntry>[
  GalleryEntry(
    'SDEmptyState',
    (BuildContext _) {
      return const Samples(<Widget>[
        SDEmptyState(icon: Icons.search_off_rounded, title: 'Nothing found', body: 'Try another word.', actionLabel: 'Clear the filter', onAction: nothing),
        SDCard(child: SDEmptyState(title: 'No reminders yet', kind: SDEmptyKind.inline)),
      ]);
    },
  ),
  GalleryEntry(
    'SDErrorBoundary',
    height: 360,
    (BuildContext _) {
      return const SDErrorView(title: 'This screen has a problem', body: 'Try again, or go back.', retryLabel: 'Try again', onRetry: nothing, leaveLabel: 'Back', onLeave: nothing);
    },
  ),
  GalleryEntry('SDStatusPill', (BuildContext _) {
    return SampleRow(<Widget>[for (final SDStatusKind kind in SDStatusKind.values) SDStatusPill(label: kind.name, kind: kind)]);
  }),
  GalleryEntry(
    'SDTagPill',
    (BuildContext _) {
      return const SampleRow(<Widget>[
        SDTagPill(label: 'Default'),
        SDTagPill(label: 'Its own colour', color: Color(0xFF8E3BC0)),
        ColoredBox(color: Color(0xFF6B8E5A), child: Padding(padding: EdgeInsets.all(12), child: SDTagPill(label: 'Album', icon: SDGlyph.add, onMedia: true))),
      ]);
    },
  ),
  GalleryEntry(
    'SDNotifyBadge',
    (BuildContext _) {
      return const SampleRow(<Widget>[
        SDNotifyBadge(on: true, label: 'Notifications on', child: SDRoundIcon(Icons.home_rounded)),
        SDNotifyBadge(on: false, label: 'Notifications off', child: SDRoundIcon(Icons.home_rounded)),
      ]);
    },
  ),
  GalleryEntry(
    'SDCountBadge',
    (BuildContext _) {
      return const SampleRow(<Widget>[SDCountBadge(count: 1), SDCountBadge(count: 12)]);
    },
  ),
  GalleryEntry(
    'SDBanner',
    (BuildContext _) {
      return const Samples(<Widget>[
        SDBanner(message: 'Backups run on Wi-Fi only.'),
        SDBanner(message: 'Photos can no longer be read.', kind: SDBannerKind.warning, action: SDButton(label: 'Open Settings', variant: SDButtonVariant.secondary, onPressed: nothing)),
      ]);
    },
  ),
  GalleryEntry(
    'SDSkeleton',
    (BuildContext _) {
      return const Samples(<Widget>[SDSkeleton(height: 80, radius: 24), SDSkeleton(height: 14), SDSkeleton(height: 14, width: 160)]);
    },
  ),
  GalleryEntry('SDLoading', (BuildContext _) {
    return const SampleRow(<Widget>[SDLoading(), SizedBox(width: 80, child: SDLoading(page: true))]);
  }),
  GalleryEntry(
    'SDRefreshIndicator',
    height: 120,
    (BuildContext _) {
      return SDRefreshIndicator(
        onRefresh: () => Future<void>.delayed(const Duration(seconds: 1)),
        child: ListView(physics: const AlwaysScrollableScrollPhysics(), children: const <Widget>[SDRow(label: 'Pull me down')]),
      );
    },
  ),
  GalleryEntry(
    'SDProgressRow',
    (BuildContext context) {
      return Samples(<Widget>[
        const SDProgressRow(label: 'Backed up', value: '48 of 128', fraction: 0.375),
        SDProgressRow(label: 'Food', value: 'Over by 12%', fraction: 1.12, tone: context.sdTheme.danger),
      ]);
    },
  ),
  GalleryEntry('SDDimmed', (BuildContext _) {
    return const SDDimmed(enabled: false, child: SDCard(child: SDRow(label: 'Not available')));
  }),
]);
