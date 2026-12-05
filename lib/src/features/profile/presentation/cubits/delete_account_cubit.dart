import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restropulse/src/core/usecases/usecase.dart';
import 'package:restropulse/src/features/profile/domain/usecases/delete_account_usecase.dart';

part 'delete_account_cubit.freezed.dart';

enum DeleteAccountStatus { initial, deleting, success, failure }

@freezed
abstract class DeleteAccountState with _$DeleteAccountState {
  const factory DeleteAccountState({
    @Default(DeleteAccountStatus.initial) DeleteAccountStatus status,

    /// Why the account could not be deleted.
    String? message,
  }) = _DeleteAccountState;
}

/// Deletes the signed-in person's account. Owned by the confirmation sheet,
/// which closes on success; the session is gone by then, so the router
/// takes the app back to sign-in.
final class DeleteAccountCubit extends Cubit<DeleteAccountState> {
  DeleteAccountCubit(this._deleteAccount) : super(const DeleteAccountState());

  final DeleteAccountUsecase _deleteAccount;

  Future<void> delete() async {
    if (state.status == DeleteAccountStatus.deleting) return;
    emit(const DeleteAccountState(status: DeleteAccountStatus.deleting));
    final result = await _deleteAccount(NoParams());
    if (isClosed) return;
    emit(
      result.fold(
        (failure) => DeleteAccountState(
          status: DeleteAccountStatus.failure,
          message: failure.message,
        ),
        (_) => const DeleteAccountState(status: DeleteAccountStatus.success),
      ),
    );
  }
}
