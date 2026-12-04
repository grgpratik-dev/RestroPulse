import 'package:restropulse/src/core/services/supabase/supabase_rpc_extension.dart';
import 'package:restropulse/src/core/services/supabase/supabase_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract interface class MenuRemoteDatasource {
  Future<List<Map<String, dynamic>>> getCategories();
  Future<List<Map<String, dynamic>>> getItemsPerformance({
    required DateTime startDate,
    required DateTime endDate,
  });
  Future<Map<String, dynamic>> getSummary(DateTime start, DateTime end);
  Future<Map<String, dynamic>> getItemPerformance({
    required String id,
    required DateTime start,
    required DateTime end,
    required DateTime previousStart,
  });
  Future<void> saveItem(Map<String, dynamic> values);
  Future<void> deleteItem(String id);
  Future<void> saveCategory({String? id, required String name});
  Future<void> deleteCategory(String id);
}

final class MenuRemoteDatasourceImpl implements MenuRemoteDatasource {
  MenuRemoteDatasourceImpl(this._supabaseService);

  final SupabaseService _supabaseService;
  SupabaseClient get _client => _supabaseService.supabaseClient;

  @override
  Future<Map<String, dynamic>> getSummary(DateTime start, DateTime end) async {
    final rows = await _client.rpcRows(
      'get_menu_performance_summary',
      params: {'p_start_date': _date(start), 'p_end_date': _date(end)},
    );
    return rows.single;
  }

  @override
  Future<Map<String, dynamic>> getItemPerformance({
    required String id,
    required DateTime start,
    required DateTime end,
    required DateTime previousStart,
  }) async {
    final rows = await _client.rpcRows(
      'get_menu_item_performance_detail',
      params: {
        'p_item_id': id,
        'p_start_date': _date(start),
        'p_end_date': _date(end),
        'p_previous_start_date': _date(previousStart),
      },
    );
    return rows.single;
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
    return rows.cast<Map<String, dynamic>>();
  }

  @override
  Future<List<Map<String, dynamic>>> getItemsPerformance({
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    final performance = await _client.rpcRows(
      'get_menu_items_performance',
      params: {'p_start_date': _date(startDate), 'p_end_date': _date(endDate)},
    );
    final items = await _client
        .from('menu_items')
        .select(
          'id, name, description, selling_price, cost_price, image_path, category_id',
        )
        .eq('is_active', true);
    final byId = {
      for (final row in items.cast<Map<String, dynamic>>())
        row['id'] as String: row,
    };
    return performance.map((row) {
      final base = byId[row['item_id']] ?? const <String, dynamic>{};
      return {...base, ...row};
    }).toList();
  }

  @override
  Future<void> saveItem(Map<String, dynamic> values) async {
    final id = values.remove('id');
    if (id == null) {
      await _client.from('menu_items').insert({
        ...values,
        'restaurant_id': await _restaurantId(),
      });
    } else {
      await _client
          .from('menu_items')
          .update(values)
          .eq('id', id)
          .select('id')
          .single();
    }
  }

  @override
  Future<void> deleteItem(String id) => _client
      .from('menu_items')
      .update({'is_active': false})
      .eq('id', id)
      .select('id')
      .single();

  @override
  Future<void> saveCategory({String? id, required String name}) async {
    if (id == null) {
      await _client.from('menu_categories').insert({
        'name': name,
        'restaurant_id': await _restaurantId(),
      });
    } else {
      await _client
          .from('menu_categories')
          .update({'name': name})
          .eq('id', id)
          .select('id')
          .single();
    }
  }

  @override
  Future<void> deleteCategory(String id) => _client
      .from('menu_categories')
      .delete()
      .eq('id', id)
      .select('id')
      .single();

  String _date(DateTime value) =>
      '${value.year.toString().padLeft(4, '0')}-${value.month.toString().padLeft(2, '0')}-${value.day.toString().padLeft(2, '0')}';
}
