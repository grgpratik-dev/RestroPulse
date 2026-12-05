import 'package:restropulse/src/core/services/supabase/supabase_rpc_extension.dart';
import 'package:restropulse/src/core/services/supabase/supabase_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// The caller's raw access rows. At most one of them is set; both null means
/// the user has no restaurant and no pending request.
typedef RestaurantAccessRows = ({
  Map<String, dynamic>? membership,
  Map<String, dynamic>? pendingRequest,
});

abstract class RestaurantAccessRemoteDatasource {
  Future<RestaurantAccessRows> getCurrentRestaurantAccess();

  /// The single row from `get_restaurant_context()`.
  Future<Map<String, dynamic>> getRestaurantContext();
}

final class RestaurantAccessRemoteDatasourceImpl
    implements RestaurantAccessRemoteDatasource {
  RestaurantAccessRemoteDatasourceImpl(this._supabaseService);

  final SupabaseService _supabaseService;

  SupabaseClient get _client => _supabaseService.supabaseClient;

  @override
  Future<RestaurantAccessRows> getCurrentRestaurantAccess() async {
    final profileId = _supabaseService.currentUser?.id;
    if (profileId == null) {
      throw const AuthException(
        'User is not authenticated.',
        code: 'session_missing',
      );
    }

    // Membership is authoritative under RLS; a pending request only matters
    // when there is none.
    final membership = await _client
        .from('restaurant_memberships')
        .select('restaurant_id, role')
        .eq('profile_id', profileId)
        .maybeSingle();
    if (membership != null) {
      return (membership: membership, pendingRequest: null);
    }

    final pendingRequest = await _client
        .from('restaurant_join_requests')
        .select('id, restaurant_id, requester_profile_id, status, created_at')
        .eq('requester_profile_id', profileId)
        .eq('status', 'pending')
        .order('created_at', ascending: false)
        .limit(1)
        .maybeSingle();
    return (membership: null, pendingRequest: pendingRequest);
  }

  @override
  Future<Map<String, dynamic>> getRestaurantContext() async {
    final rows = await _client.rpcRows('get_restaurant_context');
    return rows.single;
  }
}
