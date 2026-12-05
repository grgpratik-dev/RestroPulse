import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restropulse/src/core/shared/helpers/photo_pair.dart';
import 'package:restropulse/src/core/usecases/usecase.dart';
import 'package:restropulse/src/features/profile/domain/entities/profile_details.dart';
import 'package:restropulse/src/features/profile/domain/usecases/get_restaurant_details_usecase.dart';
import 'package:restropulse/src/features/profile/domain/usecases/save_restaurant_details_usecase.dart';
import 'package:restropulse/src/features/profile/domain/usecases/upload_restaurant_logo_usecase.dart';

part 'edit_restaurant_cubit.freezed.dart';

enum ProfileFormLoad { loading, loaded, failure }

/// What the last save or upload did; the screen shows it.
enum ProfileFormAction { idle, saving, saved, uploading, uploaded, failure }

@freezed
abstract class EditRestaurantState with _$EditRestaurantState {
  const factory EditRestaurantState({
    @Default(ProfileFormLoad.loading) ProfileFormLoad load,
    RestaurantDetails? details,
    @Default(ProfileFormAction.idle) ProfileFormAction action,
    String? message,
  }) = _EditRestaurantState;
}

/// Edit Restaurant: name, phone, address and logo. Owners only (RLS).
final class EditRestaurantCubit extends Cubit<EditRestaurantState> {
  EditRestaurantCubit(this._get, this._save, this._uploadLogo)
    : super(const EditRestaurantState());

  final GetRestaurantDetailsUsecase _get;
  final SaveRestaurantDetailsUsecase _save;
  final UploadRestaurantLogoUsecase _uploadLogo;

  Future<void> load() async {
    final result = await _get(NoParams());
    if (isClosed) return;
    emit(
      result.fold(
        (failure) => state.copyWith(
          load: state.details == null
              ? ProfileFormLoad.failure
              : ProfileFormLoad.loaded,
          message: failure.message,
        ),
        (details) =>
            state.copyWith(load: ProfileFormLoad.loaded, details: details),
      ),
    );
  }

  Future<void> save({
    required String name,
    String? phone,
    String? address,
  }) async {
    final details = state.details;
    if (details == null || state.action == ProfileFormAction.saving) return;
    emit(state.copyWith(action: ProfileFormAction.saving, message: null));
    final result = await _save((
      id: details.id,
      name: name,
      phone: phone,
      address: address,
    ));
    if (isClosed) return;
    emit(
      result.fold(
        (failure) => state.copyWith(
          action: ProfileFormAction.failure,
          message: failure.message,
        ),
        (_) => state.copyWith(action: ProfileFormAction.saved),
      ),
    );
  }

  Future<void> uploadLogo(PhotoPair photo) async {
    final details = state.details;
    if (details == null) return;
    emit(state.copyWith(action: ProfileFormAction.uploading, message: null));
    final result = await _uploadLogo((restaurantId: details.id, photo: photo));
    if (isClosed) return;
    await result.fold(
      (failure) async => emit(
        state.copyWith(
          action: ProfileFormAction.failure,
          message: failure.message,
        ),
      ),
      (_) async {
        await load();
        if (!isClosed) {
          emit(state.copyWith(action: ProfileFormAction.uploaded));
        }
      },
    );
  }
}
