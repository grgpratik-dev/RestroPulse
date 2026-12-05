import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restropulse/src/core/shared/helpers/photo_pair.dart';
import 'package:restropulse/src/core/usecases/usecase.dart';
import 'package:restropulse/src/features/profile/domain/entities/profile_details.dart';
import 'package:restropulse/src/features/profile/domain/usecases/get_account_profile_usecase.dart';
import 'package:restropulse/src/features/profile/domain/usecases/save_account_profile_usecase.dart';
import 'package:restropulse/src/features/profile/domain/usecases/upload_avatar_usecase.dart';
import 'package:restropulse/src/features/profile/presentation/cubits/edit_restaurant_cubit.dart';

part 'personal_info_cubit.freezed.dart';

@freezed
abstract class PersonalInfoState with _$PersonalInfoState {
  const factory PersonalInfoState({
    @Default(ProfileFormLoad.loading) ProfileFormLoad load,
    AccountProfile? account,
    @Default(ProfileFormAction.idle) ProfileFormAction action,
    String? message,
  }) = _PersonalInfoState;
}

/// Personal Information: the signed-in person's name, phone and photo.
final class PersonalInfoCubit extends Cubit<PersonalInfoState> {
  PersonalInfoCubit(this._get, this._save, this._uploadAvatar)
    : super(const PersonalInfoState());

  final GetAccountProfileUsecase _get;
  final SaveAccountProfileUsecase _save;
  final UploadAvatarUsecase _uploadAvatar;

  Future<void> load() async {
    final result = await _get(NoParams());
    if (isClosed) return;
    emit(
      result.fold(
        (failure) => state.copyWith(
          load: state.account == null
              ? ProfileFormLoad.failure
              : ProfileFormLoad.loaded,
          message: failure.message,
        ),
        (account) =>
            state.copyWith(load: ProfileFormLoad.loaded, account: account),
      ),
    );
  }

  Future<void> save({String? fullName, String? phone}) async {
    if (state.action == ProfileFormAction.saving) return;
    emit(state.copyWith(action: ProfileFormAction.saving, message: null));
    final result = await _save((fullName: fullName, phone: phone));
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

  Future<void> uploadAvatar(PhotoPair photo) async {
    emit(state.copyWith(action: ProfileFormAction.uploading, message: null));
    final result = await _uploadAvatar(photo);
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
