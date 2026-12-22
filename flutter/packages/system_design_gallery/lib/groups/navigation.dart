import 'package:material_ui/material_ui.dart';
import 'package:system_design/system_design.dart';

import '../demo.dart';
import '../gallery_entry.dart';

const List<SDGlassTab> _tabs = <SDGlassTab>[
  SDGlassTab(icon: Icons.home_outlined, selectedIcon: Icons.home_rounded, label: 'Home'),
  SDGlassTab(icon: Icons.receipt_long_outlined, selectedIcon: Icons.receipt_long_rounded, label: 'Bills'),
  SDGlassTab(icon: Icons.pie_chart_outline_rounded, selectedIcon: Icons.pie_chart_rounded, label: 'Reports'),
  SDGlassTab(icon: Icons.settings_outlined, selectedIcon: Icons.settings_rounded, label: 'Settings'),
];

final GalleryGroup navigationGroup = GalleryGroup('Navigation', <GalleryEntry>[
  GalleryEntry(
    'SDHeaderBar',
    (BuildContext _) {
      return const Samples(<Widget>[
        SDHeaderBar(title: 'Coffee', leadingLabel: 'Back', onLeading: nothing),
        SDHeaderBar(title: 'Backup', subtitle: '128 photos', leadingLabel: 'Close', onLeading: nothing, close: true),
        SDHeaderBar(title: 'Settings', subtitle: 'Version 1.0', leadingLabel: 'Back', onLeading: nothing, large: true),
        SDHeaderBar(title: 'My shop', large: true, onTitle: nothing, actions: <Widget>[SDRoundButton(icon: SDGlyph.bellOn, label: 'News', onTap: nothing)]),
      ]);
    },
  ),
  GalleryEntry(
    'SDGlassTabBar',
    glass: true,
    (BuildContext _) {
      return Samples(<Widget>[
        Demo<int>(
          0,
          (int value, ValueChanged<int> set) {
              return SDGlassTabBar(tabs: _tabs, selected: value, onSelect: set, center: const SDGlassActionButton(icon: Icons.document_scanner_rounded, label: 'Scan', onTap: nothing));
            },
        ),
        Demo<int>(1, (int value, ValueChanged<int> set) {
          return SDGlassTabBar(tabs: <SDGlassTab>[..._tabs.sublist(0, 2), const SDGlassTab(icon: Icons.chat_bubble_outline_rounded, label: 'Chat', badge: 3)], selected: value, onSelect: set, showLabels: true);
        }),
      ]);
    },
  ),
  GalleryEntry(
    'SDNavPanel',
    height: 260,
    // It measures the window: a tablet's, whatever this one is.
    (BuildContext context) {
      return MediaQuery(
        data: MediaQuery.of(context).copyWith(size: const Size(820, 1180)),
        child: Demo<bool>(
        true,
        (bool open, ValueChanged<bool> setOpen) {
          return Demo<int>(
            0,
            (int value, ValueChanged<int> set) {
              return SDNavPanel(
                tabs: _tabs,
                selected: value,
                onSelect: set,
                expanded: open,
                onExpanded: setOpen,
                expandLabel: 'Open the menu',
                collapseLabel: 'Close the menu',
                body: const Align(alignment: Alignment.topLeft, child: SDNavPanelToggle()),
              );
            },
          );
        },
        ),
      );
    },
  ),
  GalleryEntry(
    'SDScaffold',
    height: 300,
    (BuildContext _) {
      return const SDScaffold(
        header: SDHeaderBar(title: 'A screen', leadingLabel: 'Back', onLeading: nothing),
        body: SDEmptyState(title: 'The body', kind: SDEmptyKind.page),
        bottom: SDBottomActions(actions: <Widget>[SDButton(label: 'Save', onPressed: nothing)]),
      );
    },
  ),
  GalleryEntry('SDPageWidth', (BuildContext _) {
    return const SDPageWidth(maxWidth: 200, child: SDCard(child: SDRow(label: 'Held narrow')));
  }),
  GalleryEntry(
    'SDBottomActions',
    (BuildContext _) {
      return const SDBottomActions(
        actions: <Widget>[SDButton(label: 'Cancel', variant: SDButtonVariant.secondary, onPressed: nothing), SDButton(label: 'Save', onPressed: nothing)],
        footer: 'Saved on this phone',
      );
    },
  ),
  GalleryEntry('SDSwitchViews', (BuildContext _) {
    return const SDSwitchViews<int>(selected: 0, views: <int, Widget>{0: SDText('As tall as the tallest view'), 1: SizedBox(height: 60)});
  }),
  GalleryEntry('SDSteps', (BuildContext _) {
    return const SDSteps(<String>['Open the Shortcuts app', 'Tap Automation', 'Pick your bank']);
  }),
]);
