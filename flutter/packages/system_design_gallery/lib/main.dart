import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_design/system_design.dart';

import 'gallery.dart';
import 'gallery_entry.dart';
import 'sample_frame.dart';
import 'sample_theme.dart';

void main() => runApp(const GalleryApp());

/// Every component under the palette, brightness and look picked at the top.
class GalleryApp extends StatefulWidget {
  const GalleryApp({super.key});

  @override
  State<GalleryApp> createState() => _GalleryAppState();
}

class _GalleryAppState extends State<GalleryApp> {
  SamplePalette _palette = SamplePalette.orange;
  Brightness _brightness = Brightness.light;
  SDStyle _style = SDStyle.glass;

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      builder: (BuildContext _, Widget? _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: sampleThemeData(_palette.theme(_brightness), _brightness, _style),
          home: Builder(
            builder: (BuildContext context) {
              return SDScaffold(
                body: SafeArea(
                  bottom: false,
                  child: ListView(
                    padding: EdgeInsets.all(SDDimension.gutter),
                    children: <Widget>[
                      const SDText('Gallery', kind: SDTextKind.display),
                      const SDVerticalSpacing(),
                      SDSegmented<SamplePalette>(
                        segments: <SDSegment<SamplePalette>>[for (final SamplePalette palette in SamplePalette.values) SDSegment<SamplePalette>(palette, palette.label)],
                        selected: _palette,
                        onChanged: (SamplePalette palette) => setState(() => _palette = palette),
                      ),
                      const SDVerticalSpacing(),
                      SDSegmented<Brightness>(
                        segments: <SDSegment<Brightness>>[for (final Brightness brightness in Brightness.values) SDSegment<Brightness>(brightness, brightness.name)],
                        selected: _brightness,
                        onChanged: (Brightness brightness) => setState(() => _brightness = brightness),
                      ),
                      const SDVerticalSpacing(),
                      SDSegmented<SDStyle>(
                        segments: <SDSegment<SDStyle>>[for (final SDStyle style in SDStyle.values) SDSegment<SDStyle>(style, style.name)],
                        selected: _style,
                        onChanged: (SDStyle style) => setState(() => _style = style),
                      ),
                      const SDVerticalSpacing(),
                      for (final GalleryGroup group in gallery)
                        Padding(
                          padding: EdgeInsets.only(bottom: SDSpacingConstant.h12),
                          child: SDCard(
                            child: SDRow(
                              label: group.title,
                              emphasized: true,
                              trailing: SDText('${group.entries.length}', color: context.sdTheme.muted),
                              onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (BuildContext _) {
                                return _GroupScreen(group: group);
                              })),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}

class _GroupScreen extends StatelessWidget {
  const _GroupScreen({required this.group});

  final GalleryGroup group;

  @override
  Widget build(BuildContext context) {
    return SDScaffold(
      header: SDHeaderBar(title: group.title, leadingLabel: 'Back', onLeading: () => Navigator.of(context).pop()),
      body: ListView.builder(
        itemCount: group.entries.length,
        itemBuilder: (BuildContext _, int index) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Padding(
                padding: EdgeInsets.fromLTRB(SDDimension.gutter, SDSpacingConstant.h24, SDDimension.gutter, 0),
                child: SDSectionHeader(group.entries[index].name),
              ),
              SampleFrame(entry: group.entries[index]),
            ],
          );
        },
      ),
    );
  }
}
