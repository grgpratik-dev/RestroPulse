import 'dart:typed_data';

import 'package:image_picker/image_picker.dart';

/// A picked photo ready to upload.
typedef PickedImage = ({Uint8List bytes, String contentType});

/// Reads [file] and works out its type (the storage buckets accept JPEG,
/// PNG and WebP). Size it when picking (`maxWidth`, `imageQuality`) so it
/// fits the bucket's limit.
Future<PickedImage> readPickedImage(XFile file) async {
  final bytes = await file.readAsBytes();
  final name = file.name.toLowerCase();
  final contentType =
      file.mimeType ??
      (name.endsWith('.png')
          ? 'image/png'
          : name.endsWith('.webp')
          ? 'image/webp'
          : 'image/jpeg');
  return (bytes: bytes, contentType: contentType);
}

/// File extension for a storage object of [contentType].
String imageExtension(String contentType) => switch (contentType) {
  'image/png' => 'png',
  'image/webp' => 'webp',
  _ => 'jpg',
};
