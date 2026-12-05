import 'package:restropulse/src/core/services/supabase/supabase_rpc_extension.dart';
import 'package:restropulse/src/core/services/supabase/supabase_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Raw Supabase access for wastage. `wastage_date` is a plain date column,
/// so the list reads the table directly; RLS keeps it to this restaurant.
abstract class WastageRemoteDatasource {
  Future<Map<String, dynamic>> getSummary({
    required String start,
    required String end,
    required String previousStart,
  });

  Future<List<Map<String, dynamic>>> getByReason({
    required String start,
    required String end,
  });

  Future<List<Map<String, dynamic>>> getPage({
    required String start,
    required String end,
    required int limit,
    required int offset,
  });

  Future<void> save({String? id, required Map<String, dynamic> values});

  Future<void> delete(String id);
}

class WastageRemoteDatasourceImpl implements WastageRemoteDatasource {
  WastageRemoteDatasourceImpl(this._supabaseService);

  final SupabaseService _supabaseService;

  SupabaseClient get _client => _supabaseService.supabaseClient;

  @override
  Future<Map<String, dynamic>> getSummary({
    required String start,
    required String end,
    required String previousStart,
  }) async {
    final rows = await _client.rpcRows(
      'get_wastage_summary',
      params: {
        'p_start_date': start,
        'p_end_date': end,
        'p_previous_start_date': previousStart,
      },
    );
    return rows.single;
  }

  @override
  Future<List<Map<String, dynamic>>> getByReason({
    required String start,
    required String end,
  }) => _client.rpcRows(
    'get_wastage_by_reason',
    params: {'p_start_date': start, 'p_end_date': end},
  );

  @override
  Future<List<Map<String, dynamic>>> getPage({
    required String start,
    required String end,
    required int limit,
    required int offset,
  }) => _client
      .from('wastage_entries')
      .select(
        'id, item_name, estimated_loss, reason, quantity, unit, '
        'wastage_date, notes',
      )
      .gte('wastage_date', start)
      .lt('wastage_date', end)
      .order('wastage_date', ascending: false)
      .order('created_at', ascending: false)
      .range(offset, offset + limit - 1);

  @override
  Future<void> save({String? id, required Map<String, dynamic> values}) async {
    if (id == null) {
      await _client.from('wastage_entries').insert({
        ...values,
        'restaurant_id': await _restaurantId(),
      });
    } else {
      await _client
          .from('wastage_entries')
          .update(values)
          .eq('id', id)
          .select('id')
          .single();
    }
  }

  @override
  Future<void> delete(String id) => _client
      .from('wastage_entries')
      .delete()
      .eq('id', id)
      .select('id')
      .single();

  Future<String> _restaurantId() async {
    final user = _supabaseService.currentUser;
    if (user == null) {
      throw const AuthException(
        'Sign in to record wastage.',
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
}
