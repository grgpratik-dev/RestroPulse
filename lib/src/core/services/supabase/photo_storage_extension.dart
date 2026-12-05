import 'package:restropulse/src/core/logging/app_logger.dart';
import 'package:restropulse/src/core/shared/helpers/image_optimizer.dart';
import 'package:restropulse/src/core/shared/helpers/photo_pair.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// How every photo the app stores is saved: a full JPEG at
/// `<folder>/<prefix><time>.jpg` and its thumbnail beside it at
/// `thumbnailPathFor(path)`. A new name per upload keeps a cached old photo
/// from showing; the replaced files are deleted, so each dish, logo and
/// profile has one photo pair in Storage at most.
extension PhotoStorage on SupabaseClient {
  /// Swaps a stored photo for [photo]: uploads both sizes, lets [pointTo]
  /// save the new path on its row, then deletes [previousPath] and its
  /// thumbnail so replaced photos never stay in Storage.
  ///
  /// If anything fails before the row points at the new photo, the files
  /// already uploaded are removed again and the error is rethrown, so a
  /// failed change leaves neither orphans nor a broken link.
  Future<String> replacePhotoPair({
    required String bucket,
    required String folder,
    required PhotoPair photo,
    required Future<void> Function(String path) pointTo,
    String? previousPath,
    String prefix = '',
  }) async {
    final path = '$folder/$prefix${DateTime.now().millisecondsSinceEpoch}.jpg';
    final storage = this.storage.from(bucket);
    const options = FileOptions(contentType: 'image/jpeg');
    await storage.uploadBinary(path, photo.full, fileOptions: options);
    try {
      await storage.uploadBinary(
        thumbnailPathFor(path),
        photo.thumb,
        fileOptions: options,
      );
      await pointTo(path);
    } catch (_) {
      await removePhotoPair(bucket, path);
      rethrow;
    }
    if (previousPath != null && previousPath != path) {
      await removePhotoPair(bucket, previousPath);
    }
    return path;
  }

  /// Deletes a photo and its thumbnail. Only clean-up (the row already
  /// points elsewhere), so a failure is logged, not thrown. Older
  /// single-file photos have no thumbnail; removing a missing file is fine.
  Future<void> removePhotoPair(String bucket, String? path) async {
    if (path == null) return;
    try {
      await storage.from(bucket).remove([path, thumbnailPathFor(path)]);
    } on StorageException catch (error, stackTrace) {
      AppLogger.warning('Could not delete an old photo', error, stackTrace);
    }
  }

  /// Deletes every file under [folder] in [bucket], including subfolders.
  /// Used when an account (and, for an owner, its restaurant) is deleted.
  /// Throws if listing or removing fails, so the caller decides whether that
  /// may stop it.
  Future<void> removeFolder(String bucket, String folder) async {
    final storage = this.storage.from(bucket);
    final paths = <String>[];
    Future<void> collect(String prefix) async {
      const pageSize = 100;
      for (var offset = 0; ; offset += pageSize) {
        final entries = await storage.list(
          path: prefix,
          searchOptions: SearchOptions(limit: pageSize, offset: offset),
        );
        for (final entry in entries) {
          final path = '$prefix/${entry.name}';
          // Folders come back without an id.
          entry.id == null ? await collect(path) : paths.add(path);
        }
        if (entries.length < pageSize) return;
      }
    }

    await collect(folder);
    for (var i = 0; i < paths.length; i += 100) {
      await storage.remove(
        paths.sublist(i, i + 100 > paths.length ? paths.length : i + 100),
      );
    }
  }
}
