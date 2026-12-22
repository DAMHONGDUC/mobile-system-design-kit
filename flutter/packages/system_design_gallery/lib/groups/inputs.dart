import 'package:material_ui/material_ui.dart';
import 'package:system_design/system_design.dart';

import '../demo.dart';
import '../gallery_entry.dart';

const List<SDSegment<int>> _segments = <SDSegment<int>>[SDSegment<int>(0, 'Day'), SDSegment<int>(1, 'Week'), SDSegment<int>(2, 'Month')];

final GalleryGroup inputsGroup = GalleryGroup('Inputs', <GalleryEntry>[
  GalleryEntry(
    'SDTextField',
    (BuildContext _) {
      return Samples(<Widget>[
        DemoField((TextEditingController text, FocusNode focus) {
          return SDTextField(controller: text, focusNode: focus, hint: 'Title');
        }),
        DemoField(text: 'Coffee', (TextEditingController text, FocusNode focus) {
          return SDTextField(controller: text, focusNode: focus);
        }),
        DemoField(text: '0', (TextEditingController text, FocusNode focus) {
          return SDTextField(controller: text, focusNode: focus, errorText: 'Enter an amount');
        }),
        DemoField((TextEditingController text, FocusNode focus) {
          return SDTextField(controller: text, focusNode: focus, label: 'Price', isRequired: true, hint: '0.00', helper: 'What the buyer pays', prefixIcon: Icons.sell_outlined, suffix: const Padding(padding: EdgeInsets.all(12), child: SDText('USD', kind: SDTextKind.caption)));
        }),
        DemoField(text: 'Set by your plan', (TextEditingController text, FocusNode focus) {
          return SDTextField(controller: text, focusNode: focus, label: 'Off', enabled: false);
        }),
      ]);
    },
  ),
  GalleryEntry(
    'SDSearchField',
    (BuildContext _) {
      return Samples(<Widget>[
        for (final String query in <String>['', 'coffee'])
          DemoField(text: query, (TextEditingController text, FocusNode focus) {
            return SDSearchField(controller: text, focusNode: focus, hint: 'Search', clearLabel: 'Clear');
          }),
      ]);
    },
  ),
  GalleryEntry(
    'SDSwitch',
    (BuildContext _) {
      return SampleRow(<Widget>[
        for (final bool on in <bool>[true, false]) Demo<bool>(on, (bool value, ValueChanged<bool> set) {
          return SDSwitch(value: value, onChanged: set, semanticLabel: 'Reminders');
        }),
      ]);
    },
  ),
  GalleryEntry(
    'SDCheckbox',
    (BuildContext _) {
      return Samples(<Widget>[
        for (final bool on in <bool>[true, false]) Demo<bool>(on, (bool value, ValueChanged<bool> set) {
          return SDCheckbox(label: 'Include videos', value: value, onChanged: set);
        }),
      ]);
    },
  ),
  GalleryEntry(
    'SDSlider',
    (BuildContext _) {
      return Demo<double>(7, (double value, ValueChanged<double> set) {
      return SDSlider(label: 'Pain', readout: '${value.round()} of 10', value: value, max: 10, divisions: 10, onChanged: set);
    });
    },
  ),
  GalleryEntry(
    'SDSegmented',
    glass: true,
    (BuildContext _) {
      return Samples(<Widget>[
        Demo<int>(1, (int value, ValueChanged<int> set) {
          return SDSegmented<int>(segments: _segments, selected: value, onChanged: set);
        }),
        Align(alignment: Alignment.centerLeft, child: Demo<int>(0, (int value, ValueChanged<int> set) {
          return SDSegmented<int>(segments: _segments, selected: value, onChanged: set, shrinkWrap: true);
        })),
      ]);
    },
  ),
  GalleryEntry(
    'SDPinnedSwitch',
    height: 160,
    (BuildContext _) {
      return CustomScrollView(
        slivers: <Widget>[
          SDPinnedSwitch(child: Demo<int>(0, (int value, ValueChanged<int> set) {
            return SDSegmented<int>(segments: _segments, selected: value, onChanged: set);
          })),
          SliverList.builder(itemCount: 8, itemBuilder: (BuildContext _, int index) {
            return SDRow(label: 'Row ${index + 1}');
          }),
        ],
      );
    },
  ),
  GalleryEntry(
    'SDChoiceChip',
    (BuildContext _) {
      return SampleRow(<Widget>[
        for (final bool on in <bool>[true, false]) Demo<bool>(on, (bool value, ValueChanged<bool> set) {
          return SDChoiceChip(label: 'Food', selected: value, onTap: () => set(!value));
        }),
        for (final bool on in <bool>[true, false]) SDChoiceChip(label: 'Newest', selected: on, opensSheet: true, onTap: nothing),
      ]);
    },
  ),
  GalleryEntry(
    'SDChipStrip',
    (BuildContext _) {
      return Demo<int>(
        0,
        (int value, ValueChanged<int> set) {
          return SDChipStrip(
            children: <Widget>[
              for (final (int index, String label) in <String>['All', 'Food', 'Transport', 'Home', 'Health', 'Travel'].indexed) SDChoiceChip(label: label, selected: value == index, onTap: () => set(index)),
            ],
          );
        },
      );
    },
  ),
  GalleryEntry(
    'SDEditHighlight',
    (BuildContext _) {
      return SDCard(
        child: DemoField(
          text: 'Tap to edit',
          (TextEditingController text, FocusNode focus) {
            return SDEditHighlight(
              focusNode: focus,
              controller: text,
              child: Padding(padding: const EdgeInsets.all(16), child: SDTextField(controller: text, focusNode: focus, plain: true)),
            );
          },
        ),
      );
    },
  ),
]);
