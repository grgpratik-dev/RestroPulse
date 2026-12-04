import 'package:restropulse/src/core/services/supabase/supabase_rpc_extension.dart';
import 'package:restropulse/src/core/services/supabase/supabase_service.dart';

final class SalesRemoteDatasource {
  SalesRemoteDatasource(this._supabase);

  final SupabaseService _supabase;

  Future<List<Map<String, dynamic>>> getSellableItems() => _supabase
      .supabaseClient
      .from('menu_items')
      .select('id,name,selling_price,cost_price,menu_categories(name)')
      .eq('is_active', true)
      .eq('is_available', true)
      .order('name');

  Future<List<Map<String, dynamic>>> getOrders(
    DateTime start,
    DateTime end,
  ) async {
    const pageSize = 200;
    final orders = <Map<String, dynamic>>[];
    for (var offset = 0; ; offset += pageSize) {
      final page = await _supabase.supabaseClient
          .from('orders')
          .select(
            'id,restaurant_id,order_number,ordered_at,channel,discount_amount,notes,'
            'order_items(id,menu_item_id,item_name,quantity,unit_price,unit_cost)',
          )
          .gte('ordered_at', start.toUtc().toIso8601String())
          .lt('ordered_at', end.toUtc().toIso8601String())
          .order('ordered_at', ascending: false)
          .order('id')
          .range(offset, offset + pageSize - 1);
      orders.addAll(page);
      if (page.length < pageSize) return orders;
    }
  }

  Future<void> saveOrder(Map<String, dynamic> order) =>
      _supabase.supabaseClient.rpcVoid(
        'create_order',
        params: {
          for (final entry in order.entries) 'p_${entry.key}': entry.value,
        },
      );

  Future<void> saveBatch(List<Map<String, dynamic>> orders) => _supabase
      .supabaseClient
      .rpcVoid('create_orders_batch', params: {'p_orders': orders});
}
