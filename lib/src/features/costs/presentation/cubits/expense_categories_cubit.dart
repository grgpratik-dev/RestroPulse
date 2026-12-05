import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restropulse/src/core/usecases/usecase.dart';
import 'package:restropulse/src/features/costs/domain/entities/expense.dart';
import 'package:restropulse/src/features/costs/domain/usecases/delete_expense_category_usecase.dart';
import 'package:restropulse/src/features/costs/domain/usecases/get_expense_categories_usecase.dart';
import 'package:restropulse/src/features/costs/domain/usecases/save_expense_category_usecase.dart';

part 'expense_categories_cubit.freezed.dart';

enum ExpenseCategoriesStatus { loading, loaded, failure }

/// The result of the last add/rename/delete; the screen shows it.
enum ExpenseCategoryAction { idle, saving, saved, deleted, failure }

@freezed
abstract class ExpenseCategoriesState with _$ExpenseCategoriesState {
  const ExpenseCategoriesState._();

  const factory ExpenseCategoriesState({
    @Default(ExpenseCategoriesStatus.loading) ExpenseCategoriesStatus status,
    @Default(<ExpenseCategory>[]) List<ExpenseCategory> categories,
    @Default(ExpenseCategoryAction.idle) ExpenseCategoryAction action,
    String? message,
  }) = _ExpenseCategoriesState;

  List<ExpenseCategory> get custom =>
      categories.where((category) => !category.isSystem).toList();

  List<ExpenseCategory> get system =>
      categories.where((category) => category.isSystem).toList();
}

/// Expense categories: the shared system ones (read only) and the
/// restaurant's own, which the owner adds, renames and deletes.
final class ExpenseCategoriesCubit extends Cubit<ExpenseCategoriesState> {
  ExpenseCategoriesCubit(this._getCategories, this._save, this._delete)
    : super(const ExpenseCategoriesState());

  final GetExpenseCategoriesUsecase _getCategories;
  final SaveExpenseCategoryUsecase _save;
  final DeleteExpenseCategoryUsecase _delete;

  Future<void> load() async {
    final result = await _getCategories(NoParams());
    if (isClosed) return;
    emit(
      result.fold(
        (failure) => state.copyWith(
          status: state.categories.isEmpty
              ? ExpenseCategoriesStatus.failure
              : ExpenseCategoriesStatus.loaded,
          message: failure.message,
        ),
        (categories) => state.copyWith(
          status: ExpenseCategoriesStatus.loaded,
          categories: categories,
        ),
      ),
    );
  }

  Future<void> save({
    String? id,
    required String name,
    required ExpenseType type,
  }) async {
    emit(state.copyWith(action: ExpenseCategoryAction.saving, message: null));
    final result = await _save((id: id, name: name, type: type));
    if (isClosed) return;
    await result.fold(
      (failure) async => emit(
        state.copyWith(
          action: ExpenseCategoryAction.failure,
          message: failure.message,
        ),
      ),
      (_) async {
        await load();
        if (!isClosed) {
          emit(state.copyWith(action: ExpenseCategoryAction.saved));
        }
      },
    );
  }

  Future<void> delete(String id) async {
    emit(state.copyWith(action: ExpenseCategoryAction.saving, message: null));
    final result = await _delete(id);
    if (isClosed) return;
    await result.fold(
      (failure) async => emit(
        state.copyWith(
          action: ExpenseCategoryAction.failure,
          message: failure.message,
        ),
      ),
      (_) async {
        await load();
        if (!isClosed) {
          emit(state.copyWith(action: ExpenseCategoryAction.deleted));
        }
      },
    );
  }
}
