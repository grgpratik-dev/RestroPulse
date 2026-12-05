import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/features/profile/domain/usecases/delete_account_usecase.dart';
import 'package:restropulse/src/features/profile/presentation/cubits/delete_account_cubit.dart';
import 'package:restropulse/src/features/profile/presentation/widgets/delete_account_sheet.dart';

import '../../../../support/profile_fixtures.dart';

void main() {
  Future<void> pump(
    WidgetTester tester,
    FakeProfileRepository repository, {
    required bool isOwner,
  }) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: BlocProvider(
            create: (_) => DeleteAccountCubit(DeleteAccountUsecase(repository)),
            child: DeleteAccountSheet(isOwner: isOwner),
          ),
        ),
      ),
    );
  }

  FilledButton confirmButton(WidgetTester tester) =>
      tester.widget(find.byKey(const ValueKey('delete-account-confirm')));

  testWidgets('the button works only after typing DELETE', (tester) async {
    final repository = FakeProfileRepository();
    await pump(tester, repository, isOwner: false);

    expect(confirmButton(tester).onPressed, isNull);
    await tester.enterText(
      find.byKey(const ValueKey('delete-account-confirm-field')),
      'delet',
    );
    await tester.pump();
    expect(confirmButton(tester).onPressed, isNull);

    // Case and spaces do not matter.
    await tester.enterText(
      find.byKey(const ValueKey('delete-account-confirm-field')),
      ' delete ',
    );
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('delete-account-confirm')));
    await tester.pump();

    expect(repository.deleteCalls, 1);
  });

  testWidgets('owners are told the restaurant goes too', (tester) async {
    await pump(tester, FakeProfileRepository(), isOwner: true);

    expect(find.textContaining('Your restaurant is deleted'), findsOneWidget);
    expect(find.text('Delete account and restaurant'), findsOneWidget);
  });

  testWidgets('a failure stays in the sheet with its reason', (tester) async {
    final repository = FakeProfileRepository()
      ..deleteFailure = const NetworkFailure('No internet connection.');
    await pump(tester, repository, isOwner: false);

    await tester.enterText(
      find.byKey(const ValueKey('delete-account-confirm-field')),
      'DELETE',
    );
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('delete-account-confirm')));
    await tester.pump();

    expect(find.text('No internet connection.'), findsOneWidget);
    expect(find.text('Keep my account'), findsOneWidget);
  });
}
