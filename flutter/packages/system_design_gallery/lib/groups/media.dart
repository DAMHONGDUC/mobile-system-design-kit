import 'package:material_ui/material_ui.dart';
import 'package:system_design_media/system_design_media.dart';

import '../demo.dart';
import '../gallery_entry.dart';

/// Nothing to read here, so each shows what a user sees when a picture is gone.
const SDPreviewMediaConfig _photo = SDPreviewMediaConfig(filePath: 'photo.png', isVideo: false, isAsset: true);
const SDPreviewMediaConfig _video = SDPreviewMediaConfig(filePath: 'video.mp4', isVideo: true, isAsset: true);

final GalleryGroup mediaGroup = GalleryGroup('Media (add-on)', <GalleryEntry>[
  GalleryEntry(
    'SDPreviewMedia',
    (BuildContext _) {
      return const SDPreviewMedia(items: <SDPreviewMediaConfig>[_photo, _photo], closeLabel: 'Close', playLabel: 'Play', pauseLabel: 'Pause');
    },
    height: 320,
  ),
  GalleryEntry('SDVideoPlaceholder', (BuildContext _) {
    return const SampleRow(<Widget>[SDVideoPlaceholder(config: _video, width: 80, height: 80), SDVideoPlaceholder(config: _video, width: 120, height: 80)]);
  }),
]);
