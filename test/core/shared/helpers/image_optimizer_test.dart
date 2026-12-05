import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:restropulse/src/core/shared/helpers/image_optimizer.dart';

void main() {
  test('shrinks to the longest side and re-encodes as JPEG', () async {
    final source = img.encodePng(img.Image(width: 3000, height: 2000));

    final sizes = await optimizePhotoSizes(source, [
      PhotoSizes.dishFull,
      PhotoSizes.dishThumb,
    ]);

    final full = img.decodeJpg(sizes[0].bytes)!;
    final thumb = img.decodeJpg(sizes[1].bytes)!;
    expect((full.width, full.height), (720, 480));
    expect((thumb.width, thumb.height), (240, 160));
    expect(sizes.every((s) => s.contentType == 'image/jpeg'), isTrue);
    expect(sizes[1].bytes.length, lessThan(sizes[0].bytes.length));
  });

  test(
    'never enlarges a small photo; portrait keeps its height limit',
    () async {
      final small = await optimizePhoto(
        img.encodePng(img.Image(width: 200, height: 100)),
        PhotoSizes.dishFull,
      );
      expect(img.decodeJpg(small.bytes)!.width, 200);

      final portrait = await optimizePhoto(
        img.encodePng(img.Image(width: 1000, height: 2000)),
        PhotoSizes.avatar,
      );
      final decoded = img.decodeJpg(portrait.bytes)!;
      expect((decoded.width, decoded.height), (192, 384));
    },
  );

  test('rejects files that are not images', () async {
    await expectLater(
      optimizePhoto(Uint8List.fromList([1, 2, 3, 4]), PhotoSizes.logo),
      throwsA(isA<FormatException>()),
    );
  });

  test('the thumbnail sits next to the full photo', () {
    expect(thumbnailPathFor('r1/i1/170.jpg'), 'r1/i1/170_thumb.jpg');
  });
}
