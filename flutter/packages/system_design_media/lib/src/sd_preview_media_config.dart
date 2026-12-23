import 'dart:io';

import 'package:flutter/painting.dart';

/// One photo or video: an asset of the app, or a file on the phone.
final class SDPreviewMediaConfig {
  const SDPreviewMediaConfig({required this.filePath, required this.isVideo, this.isAsset = false});

  factory SDPreviewMediaConfig.fromJson(Map<String, dynamic> json) => SDPreviewMediaConfig(
        filePath: json['filePath'] as String,
        isVideo: json['isVideo'] as bool,
        isAsset: json['isAsset'] as bool? ?? false,
      );

  final String filePath;
  final bool isVideo;
  final bool isAsset;

  ImageProvider get image => isAsset ? AssetImage(filePath) : FileImage(File(filePath));

  Map<String, dynamic> toJson() => <String, dynamic>{'filePath': filePath, 'isVideo': isVideo, 'isAsset': isAsset};
}
