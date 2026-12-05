import 'package:restropulse/src/core/services/supabase/dish_image_urls.dart';
import 'package:restropulse/src/core/services/supabase/supabase_rpc_extension.dart';
import 'package:restropulse/src/core/services/supabase/supabase_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Raw Supabase access for Sales. Dates are restaurant-local calendar dates
/// (`YYYY-MM-DD`); the database applies the restaurant's timezone.
abstract class SalesRemoteDatasource {
  Future<List<Map<String, dynamic>>> getSellableItems();

  Future<Map<String, dynamic>> getSummary({
    required String start,
    required String end,
    required String previousStart,
  });

  Future<List<Map<String, dynamic>>> getSalesByChannel({
    required String start,
    required String end,
  });

  Future<List<Map<String, dynamic>>> getTrend({
    required String start,
    required String end,
    required String groupBy,
  });

  Future<List<Map<String, dynamic>>> getOrdersPage({
    required String start,
    required String end,
    String? channel,
    required int limit,
    required int offset,
  });

  Future<List<Map<String, dynamic>>> getItemsPerformance({
    required String start,
    required String end,
  });

  Future<void> saveOrder(Map<String, dynamic> order);

  Future<void> saveBatch(List<Map<String, dynamic>> orders);

  /// `update_order`: same body as [saveOrder]. Dishes already on the order
  /// keep the price they were sold at.
  Future<void> updateOrder(String id, Map<String, dynamic> order);

  /// `delete_order`.
  Future<void> deleteOrder(String id);
}

class SalesRemoteDatasourceImpl implements SalesRemoteDatasource {
  SalesRemoteDatasourceImpl(this._supabaseService);

  final SupabaseService _supabaseService;

  SupabaseClient get _client => _supabaseService.supabaseClient;

  @override
  Future<List<Map<String, dynamic>>> getSellableItems() => _client
      .from('menu_items')
      .select('id, name, selling_price, cost_price, menu_categories(name)')
      .eq('is_active', true)
      .eq('is_available', true)
      .order('name');

  @override
  Future<Map<String, dynamic>> getSummary({
    required String start,
    required String end,
    required String previousStart,
  }) async {
    final rows = await _client.rpcRows(
      'get_sales_summary',
      params: {
        'p_start_date': start,
        'p_end_date': end,
        'p_previous_start_date': previousStart,
      },
    );
    return rows.single;
  }

  @override
  Future<List<Map<String, dynamic>>> getSalesByChannel({
    required String start,
    required String end,
  }) => _client.rpcRows(
    'get_sales_by_channel',
    params: {'p_start_date': start, 'p_end_date': end},
  );

  @override
  Future<List<Map<String, dynamic>>> getTrend({
    required String start,
    required String end,
    required String groupBy,
  }) => _client.rpcRows(
    'get_sales_trend',
    params: {'p_start_date': start, 'p_end_date': end, 'p_group_by': groupBy},
  );

  @override
  Future<List<Map<String, dynamic>>> getOrdersPage({
    required String start,
    required String end,
    String? channel,
    required int limit,
    required int offset,
  }) => _client.rpcRows(
    'get_orders_page',
    params: {
      'p_start_date': start,
      'p_end_date': end,
      'p_channel': channel,
      'p_limit': limit,
      'p_offset': offset,
    },
  );

  @override
  Future<List<Map<String, dynamic>>> getItemsPerformance({
    required String start,
    required String end,
  }) async {
    final rows = await _client.rpcRows(
      'get_menu_items_performance',
      params: {'p_start_date': start, 'p_end_date': end},
    );
    return [for (final row in rows) _client.withDishImageUrls(row)];
  }

  @override
  Future<void> saveOrder(Map<String, dynamic> order) => _client.rpcVoid(
    'create_order',
    params: {
      'p_channel': order['channel'],
      'p_items': order['items'],
      'p_discount_amount': order['discount_amount'],
      'p_notes': order['notes'],
    },
  );

  @override
  Future<void> saveBatch(List<Map<String, dynamic>> orders) =>
      _client.rpcVoid('create_orders_batch', params: {'p_orders': orders});

  @override
  Future<void> updateOrder(String id, Map<String, dynamic> order) =>
      _client.rpcVoid(
        'update_order',
        params: {
          'p_order_id': id,
          'p_channel': order['channel'],
          'p_items': order['items'],
          'p_discount_amount': order['discount_amount'],
          'p_notes': order['notes'],
        },
      );

  @override
  Future<void> deleteOrder(String id) =>
      _client.rpcVoid('delete_order', params: {'p_order_id': id});
}
