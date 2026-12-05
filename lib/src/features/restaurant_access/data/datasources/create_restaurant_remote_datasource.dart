import 'package:restropulse/src/core/services/supabase/photo_storage_extension.dart';
import 'package:restropulse/src/core/services/supabase/supabase_service.dart';
import 'package:restropulse/src/core/shared/helpers/photo_pair.dart';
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

  /// Uploads the logo (full + thumbnail) and points `restaurants.logo_path`
  /// at it, removing a logo from an earlier attempt.
  Future<void> uploadLogo(String restaurantId, PhotoPair photo);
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
  Future<void> uploadLogo(String restaurantId, PhotoPair photo) async {
    final previous = await _client
        .from('restaurants')
        .select('logo_path')
        .eq('id', restaurantId)
        .single();
    await _client.replacePhotoPair(
      bucket: 'restaurant-logos',
      folder: restaurantId,
      prefix: 'logo_',
      photo: photo,
      previousPath: previous['logo_path'] as String?,
      pointTo: (path) => _client
          .from('restaurants')
          .update({'logo_path': path})
          .eq('id', restaurantId)
          .select('id')
          .single(),
    );
  }
}
