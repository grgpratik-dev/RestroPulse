import 'package:restropulse/src/core/services/supabase/dish_image_urls.dart';
import 'package:restropulse/src/core/services/supabase/photo_storage_extension.dart';
import 'package:restropulse/src/core/services/supabase/supabase_rpc_extension.dart';
import 'package:restropulse/src/core/services/supabase/supabase_service.dart';
import 'package:restropulse/src/core/shared/helpers/photo_pair.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Raw Supabase access for Menu. Dates are restaurant-local `YYYY-MM-DD`.
abstract interface class MenuRemoteDatasource {
  Future<List<Map<String, dynamic>>> getCategories();
  Future<List<Map<String, dynamic>>> getItemsPerformance({
    required String start,
    required String end,
  });
  Future<Map<String, dynamic>> getSummary({
    required String start,
    required String end,
  });
  Future<Map<String, dynamic>> getItemPerformance({
    required String id,
    required String start,
    required String end,
    required String previousStart,
  });

  /// Inserts when [id] is null, otherwise updates. Returns the item id.
  Future<String> saveItem({String? id, required Map<String, dynamic> values});

  /// Uploads the full photo and its thumbnail to
  /// `menu-images/<restaurant>/<item>/<time>.jpg` (+ `_thumb`), points
  /// `menu_items.image_path` at it, then deletes the photo it replaced
  /// (read from the row, not from the screen, so it is never stale).
  Future<void> uploadItemPhoto({
    required String itemId,
    required PhotoPair photo,
  });

  /// Clears `menu_items.image_path`, then deletes that photo's files.
  Future<void> removeItemPhoto(String itemId);

  /// Hides the dish (past orders still refer to it) and deletes its photo,
  /// which nothing shows any more.
  Future<void> deleteItem(String id);

  /// Returns the category's id.
  Future<String> saveCategory({String? id, required String name});
  Future<void> deleteCategory(String id);
}

final class MenuRemoteDatasourceImpl implements MenuRemoteDatasource {
  MenuRemoteDatasourceImpl(this._supabaseService);

  final SupabaseService _supabaseService;
  SupabaseClient get _client => _supabaseService.supabaseClient;

  @override
  Future<Map<String, dynamic>> getSummary({
    required String start,
    required String end,
  }) async {
    final rows = await _client.rpcRows(
      'get_menu_performance_summary',
      params: {'p_start_date': start, 'p_end_date': end},
    );
    return rows.single;
  }

  @override
  Future<Map<String, dynamic>> getItemPerformance({
    required String id,
    required String start,
    required String end,
    required String previousStart,
  }) async {
    final rows = await _client.rpcRows(
      'get_menu_item_performance_detail',
      params: {
        'p_item_id': id,
        'p_start_date': start,
        'p_end_date': end,
        'p_previous_start_date': previousStart,
      },
    );
    return _client.withDishImageUrls(rows.single);
  }

  Future<String> _restaurantId() async {
    final user = _supabaseService.currentUser;
    if (user == null) {
      throw const AuthException(
        'Sign in to manage your menu.',
        code: 'session_missing',
      );
    }
    final membership = await _client
        .from('restaurant_memberships')
        .select('restaurant_id')
        .eq('profile_id', user.id)
        .single();
    return membership['restaurant_id'] as String;
  }

  @override
  Future<List<Map<String, dynamic>>> getCategories() async {
    final rows = await _client
        .from('menu_categories')
        .select('id, name, sort_order')
        .eq('is_active', true)
        .order('sort_order')
        .order('name');
    // Item counts: one small column from the active items, counted here.
    final items = await _client
        .from('menu_items')
        .select('category_id')
        .eq('is_active', true);
    final counts = <String, int>{};
    for (final item in items) {
      final id = item['category_id'] as String?;
      if (id != null) counts[id] = (counts[id] ?? 0) + 1;
    }
    return [
      for (final row in rows) {...row, 'item_count': counts[row['id']] ?? 0},
    ];
  }

  @override
  Future<List<Map<String, dynamic>>> getItemsPerformance({
    required String start,
    required String end,
  }) async {
    final performance = await _client.rpcRows(
      'get_menu_items_performance',
      params: {'p_start_date': start, 'p_end_date': end},
    );
    final items = await _client
        .from('menu_items')
        .select('id, cost_price, description')
        .eq('is_active', true);
    final byId = {
      for (final row in items.cast<Map<String, dynamic>>())
        row['id'] as String: row,
    };
    return performance.map((row) {
      final base = byId[row['item_id']] ?? const <String, dynamic>{};
      return _client.withDishImageUrls({...base, ...row});
    }).toList();
  }

  @override
  Future<String> saveItem({
    String? id,
    required Map<String, dynamic> values,
  }) async {
    final row = id == null
        ? await _client
              .from('menu_items')
              .insert({...values, 'restaurant_id': await _restaurantId()})
              .select('id')
              .single()
        : await _client
              .from('menu_items')
              .update(values)
              .eq('id', id)
              .select('id')
              .single();
    return row['id'] as String;
  }

  @override
  Future<void> uploadItemPhoto({
    required String itemId,
    required PhotoPair photo,
  }) async {
    await _client.replacePhotoPair(
      bucket: dishImagesBucket,
      folder: '${await _restaurantId()}/$itemId',
      photo: photo,
      previousPath: _storedPath(await _imagePath(itemId)),
      pointTo: (path) => _setImagePath(itemId, path),
    );
  }

  @override
  Future<void> removeItemPhoto(String itemId) async {
    final path = _storedPath(await _imagePath(itemId));
    await _setImagePath(itemId, null);
    if (path != null) await _client.removePhotoPair(dishImagesBucket, path);
  }

  Future<String?> _imagePath(String itemId) async {
    final row = await _client
        .from('menu_items')
        .select('image_path')
        .eq('id', itemId)
        .single();
    return row['image_path'] as String?;
  }

  Future<void> _setImagePath(String itemId, String? path) => _client
      .from('menu_items')
      .update({'image_path': path})
      .eq('id', itemId)
      .select('id')
      .single();

  /// Seeded demo dishes point at app assets, not Storage: nothing to delete.
  static String? _storedPath(String? path) =>
      path == null || path.startsWith('assets/') ? null : path;

  @override
  Future<void> deleteItem(String id) async {
    final path = _storedPath(await _imagePath(id));
    await _client
        .from('menu_items')
        .update({'is_active': false, 'image_path': null})
        .eq('id', id)
        .select('id')
        .single();
    if (path != null) await _client.removePhotoPair(dishImagesBucket, path);
  }

  @override
  Future<String> saveCategory({String? id, required String name}) async {
    final row = id == null
        ? await _client
              .from('menu_categories')
              .insert({'name': name, 'restaurant_id': await _restaurantId()})
              .select('id')
              .single()
        : await _client
              .from('menu_categories')
              .update({'name': name})
              .eq('id', id)
              .select('id')
              .single();
    return row['id'] as String;
  }

  @override
  Future<void> deleteCategory(String id) => _client
      .from('menu_categories')
      .delete()
      .eq('id', id)
      .select('id')
      .single();
}
