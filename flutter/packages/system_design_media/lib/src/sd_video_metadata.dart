import 'dart:io';

import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:system_design/system_design.dart';
import 'package:video_player/video_player.dart';
import 'package:video_thumbnail/video_thumbnail.dart';

import 'sd_preview_media_config.dart';

/// What a video's tile shows before it is played; either half is null when the phone cannot read it.
typedef SDVideoMetadata = ({String? thumbnail, Duration? duration});

Future<SDVideoMetadata> readVideoMetadata(SDPreviewMediaConfig config) async {
  try {
    final String folder = (await getTemporaryDirectory()).path;
    final File file = config.isAsset ? await _unpack(config.filePath, folder) : File(config.filePath);

    return (thumbnail: await _thumbnail(file, folder), duration: await _duration(file));
  } catch (error, stackTrace) {
    _report('Video not read', error, stackTrace, config.filePath);

    return (thumbnail: null, duration: null);
  }
}

/// The thumbnail plugin reads files alone, so an asset is copied out once.
Future<File> _unpack(String asset, String folder) async {
  final File file = File('$folder/$asset');

  if (file.existsSync()) return file;

  final ByteData bytes = await rootBundle.load(asset);
  await file.create(recursive: true);

  return file.writeAsBytes(bytes.buffer.asUint8List(bytes.offsetInBytes, bytes.lengthInBytes));
}

Future<String?> _thumbnail(File file, String folder) async {
  try {
    return await VideoThumbnail.thumbnailFile(video: file.path, thumbnailPath: folder, imageFormat: ImageFormat.PNG, quality: 50);
  } catch (error, stackTrace) {
    _report('Video thumbnail not made', error, stackTrace, file.path);

    return null;
  }
}

Future<Duration?> _duration(File file) async {
  final VideoPlayerController controller = VideoPlayerController.file(file);

  try {
    await controller.initialize();

    return controller.value.duration;
  } catch (error, stackTrace) {
    _report('Video length not read', error, stackTrace, file.path);

    return null;
  } finally {
    await controller.dispose();
  }
}

void _report(String message, Object error, StackTrace stackTrace, String path) =>
    SDLogger.error('Media', message, error: error, stackTrace: stackTrace, data: <String, Object?>{'path': path});
