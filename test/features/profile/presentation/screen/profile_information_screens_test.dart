import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:restropulse/src/app/di/dependency_injection.dart';
import 'package:restropulse/src/core/services/media/image_picker_service.dart';
import 'package:restropulse/src/core/shared/blocs/image_picker/image_picker_bloc.dart';
import 'package:restropulse/src/core/theme/app_theme.dart';
import 'package:restropulse/src/features/profile/domain/entities/profile_details.dart';
import 'package:restropulse/src/features/profile/domain/usecases/get_account_profile_usecase.dart';
import 'package:restropulse/src/features/profile/domain/usecases/get_restaurant_details_usecase.dart';
import 'package:restropulse/src/features/profile/domain/usecases/save_account_profile_usecase.dart';
import 'package:restropulse/src/features/profile/domain/usecases/save_restaurant_details_usecase.dart';
import 'package:restropulse/src/features/profile/domain/usecases/send_problem_report_usecase.dart';
import 'package:restropulse/src/features/profile/domain/usecases/upload_avatar_usecase.dart';
import 'package:restropulse/src/features/profile/domain/usecases/upload_restaurant_logo_usecase.dart';
import 'package:restropulse/src/features/profile/presentation/cubits/edit_restaurant_cubit.dart';
import 'package:restropulse/src/features/profile/presentation/cubits/personal_info_cubit.dart';
import 'package:restropulse/src/features/profile/presentation/cubits/report_problem_cubit.dart';
import 'package:restropulse/src/features/profile/presentation/screen/edit_restaurant/edit_restaurant_screen.dart';
import 'package:restropulse/src/features/profile/presentation/screen/help_and_support/report_problem_screen.dart';
import 'package:restropulse/src/features/profile/presentation/screen/personal_informatin/personal_information_screen.dart';

import '../../../../support/profile_fixtures.dart';
import '../../../../support/restaurant_context_fakes.dart';
import '../../../../support/toast_test_helpers.dart';

void main() {
  setUp(
    () => sl.registerFactory<ImagePickerBloc>(
      () => ImagePickerBloc(ImagePickerService(ImagePicker())),
    ),
  );
  tearDown(() => sl.reset());

  /// Pushes [screen] over a home page so it can pop, with go_router like
  /// the app.
  Future<void> pumpPushed(WidgetTester tester, Widget screen) async {
    final restaurant = await loadedRestaurantContext();
    addTearDown(restaurant.close);
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (context, _) => TextButton(
            onPressed: () => context.push('/screen'),
            child: const Text('open'),
          ),
        ),
        GoRoute(path: '/screen', builder: (_, _) => screen),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      MaterialApp.router(
        theme: AppTheme.light,
        routerConfig: router,
        builder: (context, child) => withRestaurantContext(restaurant, child!),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  testWidgets('edits and saves the real restaurant details', (tester) async {
    final repository = FakeProfileRepository();
    await pumpPushed(
      tester,
      BlocProvider(
        create: (_) => EditRestaurantCubit(
          GetRestaurantDetailsUsecase(repository),
          SaveRestaurantDetailsUsecase(repository),
          UploadRestaurantLogoUsecase(repository),
        )..load(),
        child: const EditRestaurantScreen(),
      ),
    );

    expect(find.text('Sim Caf'), findsOneWidget);
    await tester.enterText(
      find.byKey(const ValueKey('edit-restaurant-name-field')),
      'Sim Café',
    );
    await tester.tap(find.byKey(const ValueKey('profile-save-button')));
    await tester.pumpAndSettle();

    expect(repository.restaurant.name, 'Sim Café');
    expect(find.text('open'), findsOneWidget);
    await letToastsExpire(tester);
  });

  testWidgets('saves your own name; the email cannot be edited', (
    tester,
  ) async {
    final repository = FakeProfileRepository();
    await pumpPushed(
      tester,
      BlocProvider(
        create: (_) => PersonalInfoCubit(
          GetAccountProfileUsecase(repository),
          SaveAccountProfileUsecase(repository),
          UploadAvatarUsecase(repository),
        )..load(),
        child: const PersonalInformationScreen(),
      ),
    );

    expect(find.text('Asha Rai'), findsOneWidget);
    expect(find.text('owner@example.com'), findsOneWidget);
    await tester.enterText(
      find.byKey(const ValueKey('personal-name-field')),
      'Asha K. Rai',
    );
    await tester.tap(find.byKey(const ValueKey('profile-save-button')));
    await tester.pumpAndSettle();

    expect(repository.account.fullName, 'Asha K. Rai');
    expect(repository.account.email, 'owner@example.com');
    await letToastsExpire(tester);
  });

  testWidgets('sends a problem report', (tester) async {
    final repository = FakeProfileRepository();
    await pumpPushed(
      tester,
      BlocProvider(
        create: (_) => ReportProblemCubit(SendProblemReportUsecase(repository)),
        child: const ReportProblemScreen(),
      ),
    );

    await tester.tap(find.byKey(const ValueKey('profile-save-button')));
    await tester.pumpAndSettle();
    expect(find.text('Choose an area'), findsOneWidget);
    expect(repository.reports, isEmpty);

    await tester.tap(find.byKey(const ValueKey('support-area-costs')));
    await tester.enterText(
      find.byKey(const ValueKey('report-subject-field')),
      'Expense missing',
    );
    await tester.enterText(
      find.byKey(const ValueKey('report-description-field')),
      'I added rent but it does not show on Costs.',
    );
    await tester.tap(find.byKey(const ValueKey('profile-save-button')));
    await tester.pumpAndSettle();

    expect(repository.reports.single.area, SupportArea.costs);
    expect(find.text('Report sent'), findsOneWidget);
  });
}
