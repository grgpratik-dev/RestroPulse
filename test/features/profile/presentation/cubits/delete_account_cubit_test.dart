import 'package:flutter_test/flutter_test.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/features/profile/domain/usecases/delete_account_usecase.dart';
import 'package:restropulse/src/features/profile/presentation/cubits/delete_account_cubit.dart';

import '../../../../support/profile_fixtures.dart';

void main() {
  test('deletes once and reports success', () async {
    final repository = FakeProfileRepository();
    final cubit = DeleteAccountCubit(DeleteAccountUsecase(repository));
    addTearDown(cubit.close);

    // A second tap while the first is running is ignored.
    final first = cubit.delete();
    final second = cubit.delete();
    await Future.wait([first, second]);

    expect(repository.deleteCalls, 1);
    expect(cubit.state.status, DeleteAccountStatus.success);
  });

  test('a refusal keeps the reason to show in the sheet', () async {
    final repository = FakeProfileRepository()
      ..deleteFailure = const NetworkFailure('No internet connection.');
    final cubit = DeleteAccountCubit(DeleteAccountUsecase(repository));
    addTearDown(cubit.close);

    await cubit.delete();

    expect(cubit.state.status, DeleteAccountStatus.failure);
    expect(cubit.state.message, 'No internet connection.');
  });
}
