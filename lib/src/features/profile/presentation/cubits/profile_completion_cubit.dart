import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restropulse/src/core/usecases/usecase.dart';
import 'package:restropulse/src/features/profile/domain/usecases/get_account_profile_usecase.dart';
import 'package:restropulse/src/features/profile/domain/usecases/save_account_profile_usecase.dart';

part 'profile_completion_cubit.freezed.dart';

enum ProfileCompletionSubmit { idle, saving, saved, failure }

@freezed
abstract class ProfileCompletionState with _$ProfileCompletionState {
  const factory ProfileCompletionState({
    /// True once checked and the signed-in person has no name yet.
    @Default(false) bool needsName,
    String? phone,
    @Default(ProfileCompletionSubmit.idle) ProfileCompletionSubmit submit,
    String? message,
  }) = _ProfileCompletionState;
}

/// Asks a signed-in person without a name for one (members see it in
/// Members & Access). A failed check stays quiet: it is a nudge, not a gate.
final class ProfileCompletionCubit extends Cubit<ProfileCompletionState> {
  ProfileCompletionCubit(this._getAccount, this._saveAccount)
    : super(const ProfileCompletionState());

  final GetAccountProfileUsecase _getAccount;
  final SaveAccountProfileUsecase _saveAccount;

  Future<void> check() async {
    final result = await _getAccount(NoParams());
    if (isClosed) return;
    result.fold((_) {}, (account) {
      final name = account.fullName?.trim() ?? '';
      emit(state.copyWith(needsName: name.isEmpty, phone: account.phone));
    });
  }

  Future<void> save({required String fullName, String? phone}) async {
    if (state.submit == ProfileCompletionSubmit.saving) return;
    emit(state.copyWith(submit: ProfileCompletionSubmit.saving, message: null));
    final result = await _saveAccount((fullName: fullName, phone: phone));
    if (isClosed) return;
    emit(
      result.fold(
        (failure) => state.copyWith(
          submit: ProfileCompletionSubmit.failure,
          message: failure.message,
        ),
        (_) => state.copyWith(
          submit: ProfileCompletionSubmit.saved,
          needsName: false,
        ),
      ),
    );
  }
}
