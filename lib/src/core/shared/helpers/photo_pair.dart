import 'dart:typed_data';

/// One photo stored in two sizes, both JPEG: [full] for the screen that
/// shows it large, [thumb] for lists and small badges. Made by
/// `optimizePickedPhotoPair`; the thumbnail is saved next to the full photo
/// at `thumbnailPathFor(fullPath)`.
typedef PhotoPair = ({Uint8List full, Uint8List thumb});
