import 'dart:typed_data';

import 'package:restropulse/src/core/services/supabase/supabase_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract class CreateRestaurantRemoteDatasource {
  /// Creates the restaurant and returns its id.
  Future<String> create({
    required String name,
    required String countryCode,
    required String currencyCode,
    required String timezone,
    required String address,
    required String phone,
  });

  /// Uploads the logo and points `restaurants.logo_path` at it.
  Future<void> uploadLogo(String restaurantId, Uint8List bytes);
}

class CreateRestaurantRemoteDatasourceImpl
    implements CreateRestaurantRemoteDatasource {
  CreateRestaurantRemoteDatasourceImpl(this._supabaseService);

  final SupabaseService _supabaseService;

  SupabaseClient get _client => _supabaseService.supabaseClient;

  @override
  Future<String> create({
    required String name,
    required String countryCode,
    required String currencyCode,
    required String timezone,
    required String address,
    required String phone,
  }) async {
    final id = await _client.rpc<dynamic>(
      'create_restaurant',
      params: {
        'p_name': name.trim(),
        'p_country_code': countryCode,
        'p_currency_code': currencyCode,
        'p_timezone': timezone,
        'p_address': address.trim(),
        'p_phone': phone.trim().isEmpty ? null : phone.trim(),
      },
    );
    return id as String;
  }

  @override
  Future<void> uploadLogo(String restaurantId, Uint8List bytes) async {
    final path = '$restaurantId/logo.png';
    await _client.storage
        .from('restaurant-logos')
        .uploadBinary(
          path,
          bytes,
          fileOptions: const FileOptions(
            upsert: true,
            contentType: 'image/png',
          ),
        );
    await _client
        .from('restaurants')
        .update({'logo_path': path})
        .eq('id', restaurantId);
  }
}
