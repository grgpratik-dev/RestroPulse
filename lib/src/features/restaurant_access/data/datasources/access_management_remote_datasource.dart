import 'package:restropulse/src/core/services/supabase/supabase_rpc_extension.dart';
import 'package:restropulse/src/core/services/supabase/supabase_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract class AccessManagementRemoteDatasource {
  /// The raw rows from `resolve_restaurant_join_code`: one row, or none when
  /// the code is unknown or disabled.
  Future<List<Map<String, dynamic>>> resolveCode(String code);

  /// The raw object from `get_restaurant_members_access`, with the
  /// restaurant's `currency_code` merged in.
  Future<Map<String, dynamic>> getMembersAccess();

  Future<void> requestJoin(String code);

  Future<void> generateCode();

  Future<void> disableCode();

  Future<void> approve(String requestId);

  Future<void> decline(String requestId);

  Future<void> removeViewer(String profileId);
}

class AccessManagementRemoteDatasourceImpl
    implements AccessManagementRemoteDatasource {
  AccessManagementRemoteDatasourceImpl(this._supabaseService);

  final SupabaseService _supabaseService;

  SupabaseClient get _client => _supabaseService.supabaseClient;

  @override
  Future<List<Map<String, dynamic>>> resolveCode(String code) {
    return _client.rpcRows(
      'resolve_restaurant_join_code',
      params: {'p_code': code},
    );
  }

  @override
  Future<Map<String, dynamic>> getMembersAccess() async {
    final access = await _client.rpcMap('get_restaurant_members_access');
    // Restaurant RLS limits this query to the caller's restaurant.
    final restaurant = await _client
        .from('restaurants')
        .select('currency_code')
        .single();
    return {...access, 'currency_code': restaurant['currency_code']};
  }

  @override
  Future<void> requestJoin(String code) {
    return _client.rpcVoid(
      'request_restaurant_join_by_code',
      params: {'p_code': code},
    );
  }

  @override
  Future<void> generateCode() =>
      _client.rpcVoid('generate_restaurant_join_code');

  @override
  Future<void> disableCode() => _client.rpcVoid('disable_restaurant_join_code');

  @override
  Future<void> approve(String requestId) {
    return _client.rpcVoid(
      'approve_join_request',
      params: {'p_request_id': requestId},
    );
  }

  @override
  Future<void> decline(String requestId) {
    return _client.rpcVoid(
      'decline_join_request',
      params: {'p_request_id': requestId},
    );
  }

  @override
  Future<void> removeViewer(String profileId) {
    return _client.rpcVoid(
      'remove_restaurant_viewer',
      params: {'p_viewer_profile_id': profileId},
    );
  }
}
