import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restropulse/src/features/costs/domain/entities/wastage.dart';
import 'package:restropulse/src/features/costs/domain/usecases/save_wastage_usecase.dart';

part 'wastage_form_cubit.freezed.dart';

enum WastageFormSubmit { idle, saving, saved, failure }

@freezed
abstract class WastageFormState with _$WastageFormState {
  const factory WastageFormState({
    @Default(WastageFormSubmit.idle) WastageFormSubmit submit,
    String? message,
  }) = _WastageFormState;
}

/// Record or edit one wastage entry.
final class WastageFormCubit extends Cubit<WastageFormState> {
  WastageFormCubit(this._save) : super(const WastageFormState());

  final SaveWastageUsecase _save;

  Future<void> save(WastageDraft draft) async {
    if (state.submit == WastageFormSubmit.saving) return;
    emit(state.copyWith(submit: WastageFormSubmit.saving, message: null));
    final result = await _save(draft);
    if (isClosed) return;
    emit(
      result.fold(
        (failure) => state.copyWith(
          submit: WastageFormSubmit.failure,
          message: failure.message,
        ),
        (_) => state.copyWith(submit: WastageFormSubmit.saved),
      ),
    );
  }
}
