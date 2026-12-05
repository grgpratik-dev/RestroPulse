import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restropulse/src/core/shared/helpers/picked_image.dart';
import 'package:restropulse/src/core/usecases/usecase.dart';
import 'package:restropulse/src/features/costs/domain/entities/expense.dart';
import 'package:restropulse/src/features/costs/domain/usecases/get_expense_categories_usecase.dart';
import 'package:restropulse/src/features/costs/domain/usecases/save_expense_category_usecase.dart';
import 'package:restropulse/src/features/costs/domain/usecases/get_receipt_url_usecase.dart';
import 'package:restropulse/src/features/costs/domain/usecases/remove_expense_receipt_usecase.dart';
import 'package:restropulse/src/features/costs/domain/usecases/save_expense_usecase.dart';
import 'package:restropulse/src/features/costs/domain/usecases/upload_expense_receipt_usecase.dart';

part 'expense_form_cubit.freezed.dart';

enum ExpenseFormCategories { loading, loaded, failure }

/// [savedWithoutReceipt]: the expense saved but its receipt did not
/// upload; the owner can add it again from the expense.
enum ExpenseFormSubmit { idle, saving, saved, savedWithoutReceipt, failure }

@freezed
abstract class ExpenseFormState with _$ExpenseFormState {
  const factory ExpenseFormState({
    @Default(ExpenseFormCategories.loading)
    ExpenseFormCategories categoriesStatus,
    @Default(<ExpenseCategory>[]) List<ExpenseCategory> categories,
    @Default(ExpenseFormSubmit.idle) ExpenseFormSubmit submit,

    /// Set when a category was just added, so the form can select it.
    String? addedCategoryId,

    /// A link to the receipt already stored, when editing one.
    String? receiptUrl,
    String? message,
  }) = _ExpenseFormState;
}

/// Add or edit one expense: the category list, adding a category on the
/// spot, and the save.
final class ExpenseFormCubit extends Cubit<ExpenseFormState> {
  ExpenseFormCubit(
    this._getCategories,
    this._saveCategory,
    this._save,
    this._uploadReceipt,
    this._removeReceipt,
    this._receiptUrl,
  ) : super(const ExpenseFormState());

  final GetExpenseCategoriesUsecase _getCategories;
  final SaveExpenseCategoryUsecase _saveCategory;
  final SaveExpenseUsecase _save;
  final UploadExpenseReceiptUsecase _uploadReceipt;
  final RemoveExpenseReceiptUsecase _removeReceipt;
  final GetReceiptUrlUsecase _receiptUrl;

  /// Shows the receipt an edited expense already has.
  Future<void> loadReceipt(String path) async {
    final result = await _receiptUrl(path);
    if (isClosed) return;
    result.fold((_) {}, (url) => emit(state.copyWith(receiptUrl: url)));
  }

  Future<void> loadCategories() async {
    emit(state.copyWith(categoriesStatus: ExpenseFormCategories.loading));
    final result = await _getCategories(NoParams());
    if (isClosed) return;
    emit(
      result.fold(
        (failure) => state.copyWith(
          categoriesStatus: ExpenseFormCategories.failure,
          message: failure.message,
        ),
        (categories) => state.copyWith(
          categoriesStatus: ExpenseFormCategories.loaded,
          categories: categories,
        ),
      ),
    );
  }

  Future<void> addCategory(String name, ExpenseType type) async {
    emit(state.copyWith(addedCategoryId: null, message: null));
    final result = await _saveCategory((id: null, name: name, type: type));
    if (isClosed) return;
    await result.fold(
      (failure) async => emit(
        state.copyWith(
          submit: ExpenseFormSubmit.failure,
          message: failure.message,
        ),
      ),
      (id) async {
        await loadCategories();
        if (!isClosed) emit(state.copyWith(addedCategoryId: id));
      },
    );
  }

  /// Saves the expense, then adds [receipt] or removes the receipt at
  /// [removeReceiptPath].
  Future<void> save(
    ExpenseDraft draft, {
    PickedImage? receipt,
    String? removeReceiptPath,
  }) async {
    if (state.submit == ExpenseFormSubmit.saving) return;
    emit(state.copyWith(submit: ExpenseFormSubmit.saving, message: null));
    final saved = await _save(draft);
    if (isClosed) return;
    final id = saved.getRight().toNullable();
    if (id == null) {
      emit(
        state.copyWith(
          submit: ExpenseFormSubmit.failure,
          message: saved.getLeft().toNullable()?.message,
        ),
      );
      return;
    }
    final photo = receipt == null
        ? removeReceiptPath == null
              ? null
              : await _removeReceipt((expenseId: id, path: removeReceiptPath))
        : await _uploadReceipt((
            expenseId: id,
            bytes: receipt.bytes,
            contentType: receipt.contentType,
          ));
    if (isClosed) return;
    final photoFailure = photo?.getLeft().toNullable();
    emit(
      state.copyWith(
        submit: photoFailure == null
            ? ExpenseFormSubmit.saved
            : ExpenseFormSubmit.savedWithoutReceipt,
        message: photoFailure?.message,
      ),
    );
  }
}
