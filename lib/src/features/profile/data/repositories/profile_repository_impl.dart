import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/error/task_runner.dart';
import 'package:restropulse/src/core/services/network/internet_connection_service.dart';
import 'package:restropulse/src/core/shared/helpers/image_optimizer.dart';
import 'package:restropulse/src/core/shared/helpers/photo_pair.dart';
import 'package:restropulse/src/features/profile/data/datasources/profile_remote_datasource.dart';
import 'package:restropulse/src/features/profile/data/models/profile_response_models.dart';
import 'package:restropulse/src/features/profile/domain/entities/profile_details.dart';
import 'package:restropulse/src/features/profile/domain/repositories/profile_repository.dart';

final class ProfileRepositoryImpl implements ProfileRepository {
  ProfileRepositoryImpl(this._remoteDatasource, this._connection);

  final ProfileRemoteDatasource _remoteDatasource;
  final InternetConnectionService _connection;

  @override
  Future<Either<Failure, RestaurantDetails>> getRestaurant() =>
      runTask(() async {
        final model = RestaurantDetailsResponseModel.fromJson(
          await _remoteDatasource.getRestaurant(),
        );
        final logo = model.logoPath;
        if (logo == null) return model.toEntity();
        final (full, thumb) = await (
          _remoteDatasource.signedUrl('restaurant-logos', logo),
          _remoteDatasource.signedUrl('restaurant-logos', _thumbOf(logo)),
        ).wait;
        return model.toEntity(logoUrl: full, logoThumbUrl: thumb);
      }, connection: _connection);

  @override
  Future<Either<Failure, Unit>> saveRestaurant({
    required String id,
    required String name,
    String? phone,
    String? address,
  }) => runTask(() async {
    await _remoteDatasource.updateRestaurant(id, {
      'name': name.trim(),
      'phone': _blankToNull(phone),
      'address': _blankToNull(address),
    });
    return unit;
  }, connection: _connection);

  @override
  Future<Either<Failure, Unit>> uploadRestaurantLogo({
    required String restaurantId,
    required PhotoPair photo,
  }) => runTask(() async {
    await _remoteDatasource.uploadLogo(restaurantId, photo);
    return unit;
  }, connection: _connection);

  @override
  Future<Either<Failure, AccountProfile>> getAccount() => runTask(() async {
    final model = AccountProfileResponseModel.fromJson(
      await _remoteDatasource.getProfile(),
    );
    final avatar = model.avatarPath;
    return model.toEntity(
      avatarUrl: avatar == null
          ? null
          : await _remoteDatasource.signedUrl('avatars', avatar),
    );
  }, connection: _connection);

  @override
  Future<Either<Failure, Unit>> saveAccount({
    String? fullName,
    String? phone,
  }) => runTask(() async {
    await _remoteDatasource.updateProfile({
      'full_name': _blankToNull(fullName),
      'phone': _blankToNull(phone),
    });
    return unit;
  }, connection: _connection);

  @override
  Future<Either<Failure, Unit>> sendProblemReport({
    required SupportArea area,
    required String subject,
    required String description,
  }) => runTask(() async {
    await _remoteDatasource.sendReport({
      // support_reports.category values match SupportArea names.
      'category': area.name,
      'subject': subject.trim(),
      'description': description.trim(),
    });
    return unit;
  }, connection: _connection);

  @override
  Future<Either<Failure, Unit>> uploadAvatar(PhotoPair photo) =>
      runTask(() async {
        await _remoteDatasource.uploadAvatar(photo);
        return unit;
      }, connection: _connection);

  @override
  Future<Either<Failure, Unit>> deleteAccount() => runTask(() async {
    await _remoteDatasource.deleteAccount();
    return unit;
  }, connection: _connection);

  /// Photos uploaded before thumbnails (`logo.png`, `avatar.jpg`) have
  /// none; new ones are `<name>_<time>.jpg` with `_thumb.jpg` beside them.
  static String _thumbOf(String path) =>
      RegExp(r'_\d+\.jpg$').hasMatch(path) ? thumbnailPathFor(path) : path;

  static String? _blankToNull(String? value) {
    final trimmed = value?.trim();
    return trimmed == null || trimmed.isEmpty ? null : trimmed;
  }
}
