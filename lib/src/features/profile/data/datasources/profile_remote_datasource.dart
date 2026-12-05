import 'package:restropulse/src/core/logging/app_logger.dart';
import 'package:restropulse/src/core/services/google/google_service.dart';
import 'package:restropulse/src/core/services/supabase/dish_image_urls.dart';
import 'package:restropulse/src/core/services/supabase/photo_storage_extension.dart';
import 'package:restropulse/src/core/services/supabase/supabase_rpc_extension.dart';
import 'package:restropulse/src/core/services/supabase/supabase_service.dart';
import 'package:restropulse/src/core/shared/helpers/photo_pair.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Raw Supabase access for Profile: the restaurant row, the signed-in
/// person's profile row, and their private images in Storage.
abstract class ProfileRemoteDatasource {
  /// `id, name, phone, address, logo_path` of the member's restaurant.
  Future<Map<String, dynamic>> getRestaurant();

  Future<void> updateRestaurant(String id, Map<String, dynamic> values);

  /// Uploads to `restaurant-logos/<id>/logo_<time>.jpg` (+ `_thumb.jpg`),
  /// points `restaurants.logo_path` at it and deletes the old files.
  Future<void> uploadLogo(String restaurantId, PhotoPair photo);

  /// `full_name, phone, avatar_path` plus the auth `email`.
  Future<Map<String, dynamic>> getProfile();

  Future<void> updateProfile(Map<String, dynamic> values);

  /// Uploads to `avatars/<user id>/avatar_<time>.jpg` (+ `_thumb.jpg`),
  /// points `profiles.avatar_path` at it and deletes the old files.
  Future<void> uploadAvatar(PhotoPair photo);

  /// A link valid for an hour, for a private bucket object.
  Future<String> signedUrl(String bucket, String path);

  /// Inserts into `support_reports`; the database fills in who and where.
  Future<void> sendReport(Map<String, dynamic> values);

  /// Deletes the account for good (`delete_my_account`), and for an owner
  /// the restaurant with all its data. Its files go first, then the
  /// account, then the session on this phone.
  Future<void> deleteAccount();
}

class ProfileRemoteDatasourceImpl implements ProfileRemoteDatasource {
  ProfileRemoteDatasourceImpl(this._supabaseService, this._googleService);

  final SupabaseService _supabaseService;
  final GoogleService _googleService;

  SupabaseClient get _client => _supabaseService.supabaseClient;

  User get _user {
    final user = _supabaseService.currentUser;
    if (user == null) {
      throw const AuthException(
        'Sign in to see your profile.',
        code: 'session_missing',
      );
    }
    return user;
  }

  @override
  Future<Map<String, dynamic>> getRestaurant() async {
    final membership = await _client
        .from('restaurant_memberships')
        .select('restaurants(id, name, phone, address, logo_path)')
        .eq('profile_id', _user.id)
        .single();
    return membership['restaurants'] as Map<String, dynamic>;
  }

  @override
  Future<void> updateRestaurant(String id, Map<String, dynamic> values) =>
      _client
          .from('restaurants')
          .update(values)
          .eq('id', id)
          .select('id')
          .single();

  @override
  Future<void> uploadLogo(String restaurantId, PhotoPair photo) async {
    final previous = await _client
        .from('restaurants')
        .select('logo_path')
        .eq('id', restaurantId)
        .single();
    await _client.replacePhotoPair(
      bucket: _logosBucket,
      folder: restaurantId,
      prefix: 'logo_',
      photo: photo,
      previousPath: previous['logo_path'] as String?,
      pointTo: (path) => updateRestaurant(restaurantId, {'logo_path': path}),
    );
  }

  @override
  Future<Map<String, dynamic>> getProfile() async {
    final user = _user;
    final row = await _client
        .from('profiles')
        .select('full_name, phone, avatar_path')
        .eq('id', user.id)
        .single();
    return {...row, 'email': user.email};
  }

  @override
  Future<void> updateProfile(Map<String, dynamic> values) => _client
      .from('profiles')
      .update(values)
      .eq('id', _user.id)
      .select('id')
      .single();

  @override
  Future<void> uploadAvatar(PhotoPair photo) async {
    final userId = _user.id;
    final previous = await _client
        .from('profiles')
        .select('avatar_path')
        .eq('id', userId)
        .single();
    await _client.replacePhotoPair(
      bucket: _avatarsBucket,
      folder: userId,
      prefix: 'avatar_',
      photo: photo,
      previousPath: previous['avatar_path'] as String?,
      pointTo: (path) => updateProfile({'avatar_path': path}),
    );
  }

  @override
  Future<String> signedUrl(String bucket, String path) =>
      _client.storage.from(bucket).createSignedUrl(path, 3600);

  @override
  Future<void> sendReport(Map<String, dynamic> values) =>
      _client.from('support_reports').insert(values);

  @override
  Future<void> deleteAccount() async {
    final userId = _user.id;
    final membership = await _client
        .from('restaurant_memberships')
        .select('restaurant_id, role')
        .eq('profile_id', userId)
        .maybeSingle();
    final restaurantId = membership?['restaurant_id'] as String?;
    final isOwner = membership?['role'] == 'owner';

    // Files first: Storage can only be emptied through its API, and only
    // while this person still has access to the restaurant's folders. Best
    // effort, because the deletion itself must not hinge on clean-up.
    await _removeFolder(_avatarsBucket, userId);
    if (isOwner && restaurantId != null) {
      for (final bucket in [dishImagesBucket, _logosBucket, _receiptsBucket]) {
        await _removeFolder(bucket, restaurantId);
      }
    }

    // One transaction on the server: everything goes, or nothing does.
    await _client.rpcVoid('delete_my_account');

    // The account no longer exists; clear the session on this phone. The
    // SDK ignores the "user not found" the server answers with.
    try {
      await Future.wait([_supabaseService.signOut(), _googleService.signOut()]);
    } on Object catch (error, stackTrace) {
      AppLogger.warning(
        'Sign-out after deleting an account',
        error,
        stackTrace,
      );
    }
  }

  Future<void> _removeFolder(String bucket, String folder) async {
    try {
      await _client.removeFolder(bucket, folder);
    } on StorageException catch (error, stackTrace) {
      AppLogger.warning('Could not empty $bucket on delete', error, stackTrace);
    }
  }

  static const _logosBucket = 'restaurant-logos';
  static const _receiptsBucket = 'receipts';
  static const _avatarsBucket = 'avatars';
}
