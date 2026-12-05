import 'package:flutter_test/flutter_test.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/services/network/internet_connection_service.dart';
import 'package:restropulse/src/features/costs/data/datasources/expenses_remote_datasource.dart';
import 'package:restropulse/src/features/costs/data/models/expense_request_model.dart';
import 'package:restropulse/src/features/costs/data/models/wastage_request_model.dart';
import 'package:restropulse/src/features/costs/data/models/wastage_response_models.dart';
import 'package:restropulse/src/features/costs/data/repositories/expenses_repository_impl.dart';
import 'package:restropulse/src/features/costs/domain/entities/expense.dart';
import 'package:restropulse/src/features/costs/domain/entities/wastage.dart';

void main() {
  final online = InternetConnectionService(probe: () async => true);

  test('expense rows keep the restaurant-local time', () async {
    final repository = ExpensesRepositoryImpl(_Datasource(), online);
    final page = (await repository.getPage(
      start: DateTime(2026, 8),
      end: DateTime(2026, 9),
      limit: 30,
      offset: 0,
    )).getOrElse((_) => fail('expected expenses'));

    expect(page.single.expenseAt, DateTime(2026, 8, 16, 9, 30));
    expect(page.single.type, ExpenseType.fixed);
    expect(page.single.categoryName, 'Rent');
  });

  test('categories read the embedded expense count', () async {
    final repository = ExpensesRepositoryImpl(_Datasource(), online);
    final categories = (await repository.getCategories()).getOrElse(
      (_) => fail('expected categories'),
    );

    expect(categories.first.expenseCount, 3);
    expect(categories.first.isSystem, isFalse);
    expect(categories.last.expenseCount, 0);
  });

  test(
    'offline answers a NetworkFailure without calling the database',
    () async {
      final datasource = _Datasource();
      final repository = ExpensesRepositoryImpl(
        datasource,
        InternetConnectionService(probe: () async => false),
      );
      final result = await repository.getCategories();

      expect(result.getLeft().toNullable(), isA<NetworkFailure>());
      expect(datasource.calls, 0);
    },
  );

  test('save_expense parameters carry the local date and type', () {
    final json = ExpenseRequestModel.fromDraft((
      id: null,
      categoryId: 'cat-gas',
      amount: 1700,
      description: '  Gas cylinder ',
      type: ExpenseType.variable,
      date: DateTime(2026, 8, 3, 18, 45),
      notes: null,
    )).toJson();

    expect(json['p_expense_date'], '2026-08-03');
    expect(json['p_expense_type'], 'variable');
    expect(json['p_description'], 'Gas cylinder');
    expect(json['p_category_id'], 'cat-gas');
  });

  test('wastage quantity and unit are sent together or not at all', () {
    WastageDraft draft({num? quantity, WastageUnit? unit}) => (
      id: null,
      itemName: 'Rice',
      loss: 200,
      reason: WastageReason.preparationMistake,
      date: DateTime(2026, 8, 3),
      quantity: quantity,
      unit: unit,
      notes: null,
    );

    final both = WastageRequestModel.fromDraft(
      draft(quantity: 2, unit: WastageUnit.kg),
    ).toJson();
    expect(both['quantity'], 2);
    expect(both['unit'], 'kg');
    expect(both['reason'], 'preparation_mistake');

    final unitOnly = WastageRequestModel.fromDraft(
      draft(unit: WastageUnit.kg),
    ).toJson();
    expect(unitOnly['quantity'], isNull);
    expect(unitOnly['unit'], isNull);
  });

  test('every wastage reason maps to and from the database', () {
    for (final reason in WastageReason.values) {
      expect(wastageReasonFromDb(wastageReasonToDb(reason)), reason);
    }
  });
}

class _Datasource implements ExpensesRemoteDatasource {
  int calls = 0;

  @override
  Future<List<Map<String, dynamic>>> getPage({
    required String start,
    required String end,
    required int limit,
    required int offset,
  }) async {
    calls++;
    return [
      {
        'id': 'rent',
        'amount': 25000,
        'description': 'Rent',
        'notes': null,
        'receipt_path': null,
        'expense_type': 'fixed',
        'category_id': 'cat-rent',
        'category_name': 'Rent',
        'expense_at': '2026-08-16T03:45:00+00:00',
        'local_expense_at': '2026-08-16T09:30:00',
      },
    ];
  }

  @override
  Future<List<Map<String, dynamic>>> getCategories() async {
    calls++;
    return [
      {
        'id': 'mine',
        'name': 'Laundry',
        'expense_type': 'variable',
        'is_system': false,
        'expenses': [
          {'count': 3},
        ],
      },
      {
        'id': 'gas',
        'name': 'Gas',
        'expense_type': 'variable',
        'is_system': true,
        'expenses': [
          {'count': 0},
        ],
      },
    ];
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
