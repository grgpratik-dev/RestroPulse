import 'package:supabase_flutter/supabase_flutter.dart';

/// The three shapes a backend function answers in, so a datasource names the
/// function and its parameters and nothing else.
///
/// The cast lives here once: if a function ever answers in another shape the
/// failure is a single, recognisable place instead of a scattered `as`.
extension SupabaseRpc on SupabaseClient {
  /// A function that answers with one JSON object.
  Future<Map<String, dynamic>> rpcMap(
    String function, {
    Map<String, dynamic>? params,
  }) async {
    final result = await rpc<dynamic>(function, params: params);
    return result as Map<String, dynamic>;
  }

  /// A function that answers with a list of JSON objects.
  Future<List<Map<String, dynamic>>> rpcRows(
    String function, {
    Map<String, dynamic>? params,
  }) async {
    final result = await rpc<dynamic>(function, params: params);
    return (result as List).cast<Map<String, dynamic>>();
  }

  /// A function that answers with one whole number (a count).
  Future<int> rpcInt(String function, {Map<String, dynamic>? params}) async {
    final result = await rpc<dynamic>(function, params: params);
    return result as int;
  }

  /// A function whose answer is not used: it either works or throws.
  Future<void> rpcVoid(String function, {Map<String, dynamic>? params}) async {
    await rpc<dynamic>(function, params: params);
  }
}
