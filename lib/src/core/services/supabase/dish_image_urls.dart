import 'package:restropulse/src/core/shared/helpers/image_optimizer.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Public bucket holding dish photos (migration 20261209000000).
const dishImagesBucket = 'menu-images';

extension DishImageUrls on SupabaseClient {
  /// [row] with `image_url` and `image_thumb_url` added for its
  /// `image_path`: public URLs for a stored photo, or the asset path itself
  /// for bundled sample images. Building a public URL is local; nothing is
  /// fetched.
  Map<String, dynamic> withDishImageUrls(Map<String, dynamic> row) {
    final path = row['image_path'] as String?;
    if (path == null || path.isEmpty) return row;
    if (path.startsWith('assets/')) {
      return {...row, 'image_url': path, 'image_thumb_url': path};
    }
    final bucket = storage.from(dishImagesBucket);
    return {
      ...row,
      'image_url': bucket.getPublicUrl(path),
      'image_thumb_url': bucket.getPublicUrl(thumbnailPathFor(path)),
    };
  }
}
