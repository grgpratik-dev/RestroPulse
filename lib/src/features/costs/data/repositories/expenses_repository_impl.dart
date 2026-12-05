import 'dart:typed_data';

import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/error/task_runner.dart';
import 'package:restropulse/src/core/services/network/internet_connection_service.dart';
import 'package:restropulse/src/features/costs/data/datasources/expenses_remote_datasource.dart';
import 'package:restropulse/src/features/costs/data/models/costs_dates.dart';
import 'package:restropulse/src/features/costs/data/models/expense_request_model.dart';
import 'package:restropulse/src/features/costs/data/models/expense_response_models.dart';
import 'package:restropulse/src/features/costs/domain/entities/expense.dart';
import 'package:restropulse/src/features/costs/domain/repositories/expenses_repository.dart';

final class ExpensesRepositoryImpl implements ExpensesRepository {
  ExpensesRepositoryImpl(this._remoteDatasource, this._connection);

  final ExpensesRemoteDatasource _remoteDatasource;
  final InternetConnectionService _connection;

  @override
  Future<Either<Failure, ExpenseSummary>> getSummary({
    required DateTime start,
    required DateTime end,
    required DateTime previousStart,
  }) => runTask(() async {
    final row = await _remoteDatasource.getSummary(
      start: dbDate(start),
      end: dbDate(end),
      previousStart: dbDate(previousStart),
    );
    return ExpenseSummaryResponseModel.fromJson(row).toEntity();
  }, connection: _connection);

  @override
  Future<Either<Failure, List<ExpenseCategoryTotal>>> getByCategory({
    required DateTime start,
    required DateTime end,
  }) => runTask(() async {
    final rows = await _remoteDatasource.getByCategory(
      start: dbDate(start),
      end: dbDate(end),
    );
    return [
      for (final row in rows)
        ExpenseCategoryTotalResponseModel.fromJson(row).toEntity(),
    ];
  }, connection: _connection);

  @override
  Future<Either<Failure, List<Expense>>> getPage({
    required DateTime start,
    required DateTime end,
    required int limit,
    required int offset,
  }) => runTask(() async {
    final rows = await _remoteDatasource.getPage(
      start: dbDate(start),
      end: dbDate(end),
      limit: limit,
      offset: offset,
    );
    return [
      for (final row in rows) ExpenseResponseModel.fromJson(row).toEntity(),
    ];
  }, connection: _connection);

  @override
  Future<Either<Failure, List<ExpenseCategory>>> getCategories() =>
      runTask(() async {
        final rows = await _remoteDatasource.getCategories();
        return [
          for (final row in rows)
            ExpenseCategoryResponseModel.fromJson(row).toEntity(),
        ];
      }, connection: _connection);

  @override
  Future<Either<Failure, String>> save(ExpenseDraft draft) => runTask(
    () => _remoteDatasource.save(ExpenseRequestModel.fromDraft(draft).toJson()),
    connection: _connection,
  );

  @override
  Future<Either<Failure, Unit>> uploadReceipt({
    required String expenseId,
    required Uint8List bytes,
    required String contentType,
  }) => runTask(() async {
    await _remoteDatasource.uploadReceipt(expenseId, bytes, contentType);
    return unit;
  }, connection: _connection);

  @override
  Future<Either<Failure, Unit>> removeReceipt({
    required String expenseId,
    required String path,
  }) => runTask(() async {
    await _remoteDatasource.removeReceipt(expenseId, path);
    return unit;
  }, connection: _connection);

  @override
  Future<Either<Failure, String>> receiptUrl(String path) => runTask(
    () => _remoteDatasource.receiptUrl(path),
    connection: _connection,
  );

  @override
  Future<Either<Failure, Unit>> delete(String id) => runTask(() async {
    await _remoteDatasource.delete(id);
    return unit;
  }, connection: _connection);

  @override
  Future<Either<Failure, String>> saveCategory({
    String? id,
    required String name,
    required ExpenseType type,
  }) => runTask(
    () => _remoteDatasource.saveCategory(
      id: id,
      values: {'name': name.trim(), 'expense_type': type.name},
    ),
    connection: _connection,
  );

  @override
  Future<Either<Failure, Unit>> deleteCategory(String id) => runTask(() async {
    await _remoteDatasource.deleteCategory(id);
    return unit;
  }, connection: _connection);
}
