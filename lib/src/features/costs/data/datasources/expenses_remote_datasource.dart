import 'dart:typed_data';

import 'package:restropulse/src/core/services/supabase/supabase_rpc_extension.dart';
import 'package:restropulse/src/core/services/supabase/supabase_service.dart';
import 'package:restropulse/src/core/shared/helpers/picked_image.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Raw Supabase access for expenses. Dates are restaurant-local calendar
/// dates (`YYYY-MM-DD`); the database applies the restaurant's timezone.
abstract class ExpensesRemoteDatasource {
  Future<Map<String, dynamic>> getSummary({
    required String start,
    required String end,
    required String previousStart,
  });

  Future<List<Map<String, dynamic>>> getByCategory({
    required String start,
    required String end,
  });

  Future<List<Map<String, dynamic>>> getPage({
    required String start,
    required String end,
    required int limit,
    required int offset,
  });

  Future<List<Map<String, dynamic>>> getCategories();

  /// `save_expense` parameters, `p_` prefixed. Returns the expense id.
  Future<String> save(Map<String, dynamic> params);

  /// Uploads to `receipts/<restaurant id>/<expense id>.<ext>` (the folder
  /// the storage rules require) and points `expenses.receipt_path` at it.
  Future<void> uploadReceipt(String expenseId, Uint8List bytes, String type);

  /// Clears `expenses.receipt_path`, then deletes the file.
  Future<void> removeReceipt(String expenseId, String path);

  /// A link valid for an hour.
  Future<String> receiptUrl(String path);

  Future<void> delete(String id);

  Future<String> saveCategory({
    String? id,
    required Map<String, dynamic> values,
  });

  Future<void> deleteCategory(String id);
}

class ExpensesRemoteDatasourceImpl implements ExpensesRemoteDatasource {
  ExpensesRemoteDatasourceImpl(this._supabaseService);

  final SupabaseService _supabaseService;

  SupabaseClient get _client => _supabaseService.supabaseClient;

  @override
  Future<Map<String, dynamic>> getSummary({
    required String start,
    required String end,
    required String previousStart,
  }) async {
    final rows = await _client.rpcRows(
      'get_expense_summary',
      params: {
        'p_start_date': start,
        'p_end_date': end,
        'p_previous_start_date': previousStart,
      },
    );
    return rows.single;
  }

  @override
  Future<List<Map<String, dynamic>>> getByCategory({
    required String start,
    required String end,
  }) => _client.rpcRows(
    'get_expenses_by_category',
    params: {'p_start_date': start, 'p_end_date': end},
  );

  @override
  Future<List<Map<String, dynamic>>> getPage({
    required String start,
    required String end,
    required int limit,
    required int offset,
  }) => _client.rpcRows(
    'get_expenses_page',
    params: {
      'p_start_date': start,
      'p_end_date': end,
      'p_limit': limit,
      'p_offset': offset,
    },
  );

  @override
  Future<List<Map<String, dynamic>>> getCategories() => _client
      .from('expense_categories')
      .select('id, name, expense_type, is_system, expenses(count)')
      .eq('is_active', true)
      .order('name');

  @override
  Future<String> save(Map<String, dynamic> params) async =>
      await _client.rpc<dynamic>('save_expense', params: params) as String;

  @override
  Future<void> uploadReceipt(
    String expenseId,
    Uint8List bytes,
    String type,
  ) async {
    final path = '${await _restaurantId()}/$expenseId.${imageExtension(type)}';
    await _client.storage
        .from('receipts')
        .uploadBinary(
          path,
          bytes,
          fileOptions: FileOptions(upsert: true, contentType: type),
        );
    await _client
        .from('expenses')
        .update({'receipt_path': path})
        .eq('id', expenseId)
        .select('id')
        .single();
  }

  @override
  Future<void> removeReceipt(String expenseId, String path) async {
    await _client.rpcVoid(
      'clear_expense_receipt_path',
      params: {'p_expense_id': expenseId},
    );
    await _client.storage.from('receipts').remove([path]);
  }

  @override
  Future<String> receiptUrl(String path) =>
      _client.storage.from('receipts').createSignedUrl(path, 3600);

  @override
  Future<void> delete(String id) =>
      _client.from('expenses').delete().eq('id', id).select('id').single();

  @override
  Future<String> saveCategory({
    String? id,
    required Map<String, dynamic> values,
  }) async {
    final row = id == null
        ? await _client
              .from('expense_categories')
              .insert({...values, 'restaurant_id': await _restaurantId()})
              .select('id')
              .single()
        : await _client
              .from('expense_categories')
              .update(values)
              .eq('id', id)
              .select('id')
              .single();
    return row['id'] as String;
  }

  @override
  Future<void> deleteCategory(String id) => _client
      .from('expense_categories')
      .delete()
      .eq('id', id)
      .select('id')
      .single();

  Future<String> _restaurantId() async {
    final user = _supabaseService.currentUser;
    if (user == null) {
      throw const AuthException(
        'Sign in to manage your costs.',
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
