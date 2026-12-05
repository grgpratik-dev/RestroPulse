import 'package:flutter_test/flutter_test.dart';
import 'package:restropulse/src/features/profile/domain/entities/profile_details.dart';
import 'package:restropulse/src/features/profile/domain/usecases/get_account_profile_usecase.dart';
import 'package:restropulse/src/features/profile/domain/usecases/save_account_profile_usecase.dart';
import 'package:restropulse/src/features/profile/presentation/cubits/profile_completion_cubit.dart';

import '../../../../support/profile_fixtures.dart';

void main() {
  ProfileCompletionCubit cubitFor(FakeProfileRepository repository) =>
      ProfileCompletionCubit(
        GetAccountProfileUsecase(repository),
        SaveAccountProfileUsecase(repository),
      );

  test('asks for a name only when there is none', () async {
    final named = cubitFor(FakeProfileRepository());
    addTearDown(named.close);
    await named.check();
    expect(named.state.needsName, isFalse);

    final repository = FakeProfileRepository()
      ..account = const AccountProfile(email: 'new@example.com', fullName: ' ');
    final unnamed = cubitFor(repository);
    addTearDown(unnamed.close);
    await unnamed.check();
    expect(unnamed.state.needsName, isTrue);

    await unnamed.save(fullName: 'Asha Rai', phone: '');
    expect(repository.account.fullName, 'Asha Rai');
    expect(unnamed.state.needsName, isFalse);
    expect(unnamed.state.submit, ProfileCompletionSubmit.saved);
  });
}
