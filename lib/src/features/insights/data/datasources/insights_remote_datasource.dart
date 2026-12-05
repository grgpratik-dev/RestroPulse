import 'package:restropulse/src/core/services/supabase/supabase_rpc_extension.dart';
import 'package:restropulse/src/core/services/supabase/supabase_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Raw Supabase access for Insights. Dates are restaurant-local calendar
/// dates (`YYYY-MM-DD`); the database applies the restaurant's timezone.
abstract class InsightsRemoteDatasource {
  Future<Map<String, dynamic>> getOverview({
    required String start,
    required String end,
    required String previousStart,
  });

  Future<Map<String, dynamic>?> getDrivers({
    required String start,
    required String end,
  });

  /// `get_dashboard_snapshot` parameters, `p_` prefixed.
  Future<Map<String, dynamic>> getPulse(Map<String, dynamic> params);
}

class InsightsRemoteDatasourceImpl implements InsightsRemoteDatasource {
  InsightsRemoteDatasourceImpl(this._supabaseService);

  final SupabaseService _supabaseService;

  SupabaseClient get _client => _supabaseService.supabaseClient;

  @override
  Future<Map<String, dynamic>> getOverview({
    required String start,
    required String end,
    required String previousStart,
  }) async {
    final rows = await _client.rpcRows(
      'get_report_overview',
      params: {
        'p_start_date': start,
        'p_end_date': end,
        'p_previous_start_date': previousStart,
      },
    );
    return rows.single;
  }

  @override
  Future<Map<String, dynamic>?> getDrivers({
    required String start,
    required String end,
  }) async {
    final rows = await _client.rpcRows(
      'get_report_drivers',
      params: {'p_start_date': start, 'p_end_date': end},
    );
    return rows.isEmpty ? null : rows.first;
  }

  @override
  Future<Map<String, dynamic>> getPulse(Map<String, dynamic> params) async {
    final rows = await _client.rpcRows(
      'get_dashboard_snapshot',
      params: params,
    );
    return rows.single;
  }
}
