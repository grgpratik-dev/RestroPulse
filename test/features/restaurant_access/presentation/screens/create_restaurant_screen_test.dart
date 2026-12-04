import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image_picker/image_picker.dart';
import 'package:restropulse/src/app/di/dependency_injection.dart';
import 'package:restropulse/src/core/services/media/image_picker_service.dart';
import 'package:restropulse/src/core/shared/blocs/image_picker/image_picker_bloc.dart';
import 'package:restropulse/src/core/shared/widgets/app_bottom_navigation_bar.dart';
import 'package:restropulse/src/core/theme/app_theme.dart';
import 'package:restropulse/src/features/restaurant_access/presentation/cubits/create_restaurant/create_restaurant_cubit.dart';
import 'package:restropulse/src/features/restaurant_access/presentation/screens/create_restaurant_screen.dart';

import '../../../../support/fake_create_restaurant_repositories.dart';

void main() {
  late FakeCreateRestaurantRepository repository;

  setUp(() {
    repository = FakeCreateRestaurantRepository();
    sl
      ..registerFactory<ImagePickerBloc>(
        () => ImagePickerBloc(ImagePickerService(ImagePicker())),
      )
      ..registerFactory<CreateRestaurantCubit>(
        () => CreateRestaurantCubit(repository, FakeCountryRepository()),
      );
  });

  tearDown(sl.reset);

  testWidgets('validates the owner setup and creates a restaurant', (
    tester,
  ) async {
    var created = false;
    tester.view
      ..physicalSize = const Size(390, 900)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: CreateRestaurantScreen(
          country: nepal,
          onCreated: () => created = true,
        ),
      ),
    );
    await tester.pump();

    expect(find.byType(AppBottomNavigationBar), findsNothing);
    expect(find.text('Owner setup'), findsOneWidget);
    expect(find.text('NPR'), findsOneWidget);
    expect(find.text('Asia/Kathmandu'), findsOneWidget);

    final createButton = find.byKey(const ValueKey('create-restaurant-button'));
    await tester.ensureVisible(createButton);
    await tester.tap(createButton);
    await tester.pump();
    expect(find.text('Enter your restaurant name'), findsOneWidget);
    expect(created, isFalse);

    await tester.enterText(
      find.byKey(const ValueKey('restaurant-name-field')),
      'Boys to Serve',
    );
    await tester.enterText(
      find.byKey(const ValueKey('restaurant-location-field')),
      'Pokhara, Nepal',
    );
    await tester.ensureVisible(createButton);
    await tester.tap(createButton);
    await tester.pump();

    expect(created, isTrue);
    expect(repository.created?.timezone, 'Asia/Kathmandu');
    expect(tester.takeException(), isNull);
  });
}
