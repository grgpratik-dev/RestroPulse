import 'dart:isolate';
import 'dart:typed_data';

import 'package:image/image.dart' as img;
import 'package:image_picker/image_picker.dart';
import 'package:restropulse/src/core/shared/helpers/photo_pair.dart';
import 'package:restropulse/src/core/shared/helpers/picked_image.dart';

/// How big a stored photo may be: its longest side and JPEG quality.
typedef PhotoSize = ({int maxSide, int quality});

/// Sizes used across the app. Full photos are what a detail screen shows;
/// thumbnails are what lists and cards load, so a list never downloads a
/// full photo.
abstract final class PhotoSizes {
  // Dish photos are never shown wider than a Menu highlight card (~190 pt,
  // so ~570 px on a 3x phone); the thumbnail covers the 64 pt badges.
  static const PhotoSize dishFull = (maxSide: 720, quality: 78);
  static const PhotoSize dishThumb = (maxSide: 240, quality: 72);
  // Avatars and logos: full for the 96 pt photo editor, thumb for the
  // 64 pt badges and member lists.
  static const PhotoSize avatar = (maxSide: 384, quality: 82);
  static const PhotoSize avatarThumb = (maxSide: 192, quality: 78);
  static const PhotoSize logo = (maxSide: 384, quality: 85);
  static const PhotoSize logoThumb = (maxSide: 192, quality: 80);
  static const PhotoSize receipt = (maxSide: 1600, quality: 72);
}

/// [bytes] (any format the camera or gallery gives) re-encoded as JPEG,
/// turned upright from its EXIF orientation and shrunk so its longest side
/// is at most [size].maxSide. Runs off the main thread. Throws
/// [FormatException] when the bytes are not an image.
Future<PickedImage> optimizePhoto(Uint8List bytes, PhotoSize size) =>
    Isolate.run(() => _optimize(bytes, size));

/// Several sizes of one photo from a single decode (full + thumbnail).
Future<List<PickedImage>> optimizePhotoSizes(
  Uint8List bytes,
  List<PhotoSize> sizes,
) => Isolate.run(() {
  final decoded = _decode(bytes);
  return [for (final size in sizes) _encode(decoded, size)];
});

/// A picked photo made ready to upload at [size], or null when the file is
/// not an image the app can read.
Future<PickedImage?> optimizePickedPhoto(XFile file, PhotoSize size) async {
  try {
    return await optimizePhoto(await file.readAsBytes(), size);
  } on FormatException {
    return null;
  }
}

/// A picked photo as a full size and a thumbnail (one decode), or null
/// when the file is not an image the app can read.
Future<PhotoPair?> optimizePickedPhotoPair(
  XFile file, {
  required PhotoSize full,
  required PhotoSize thumb,
}) async {
  try {
    final sizes = await optimizePhotoSizes(await file.readAsBytes(), [
      full,
      thumb,
    ]);
    return (full: sizes[0].bytes, thumb: sizes[1].bytes);
  } on FormatException {
    return null;
  }
}

PickedImage _optimize(Uint8List bytes, PhotoSize size) =>
    _encode(_decode(bytes), size);

img.Image _decode(Uint8List bytes) {
  img.Image? decoded;
  try {
    decoded = img.decodeImage(bytes);
  } on Object {
    // Corrupt or unknown files make decoders throw (RangeError and the
    // like); to the caller that is all "not an image".
    decoded = null;
  }
  if (decoded == null) throw const FormatException('Not an image');
  return img.bakeOrientation(decoded);
}

PickedImage _encode(img.Image source, PhotoSize size) {
  final longest = source.width > source.height ? source.width : source.height;
  final resized = longest <= size.maxSide
      ? source
      : source.width >= source.height
      ? img.copyResize(
          source,
          width: size.maxSide,
          interpolation: img.Interpolation.average,
        )
      : img.copyResize(
          source,
          height: size.maxSide,
          interpolation: img.Interpolation.average,
        );
  return (
    bytes: img.encodeJpg(resized, quality: size.quality),
    contentType: 'image/jpeg',
  );
}

/// The thumbnail stored next to a full photo: `a/b/123.jpg` →
/// `a/b/123_thumb.jpg`.
String thumbnailPathFor(String fullPath) {
  final dot = fullPath.lastIndexOf('.');
  return dot < 0
      ? '${fullPath}_thumb'
      : '${fullPath.substring(0, dot)}_thumb${fullPath.substring(dot)}';
}
