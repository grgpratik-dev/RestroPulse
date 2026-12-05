import 'package:flutter_test/flutter_test.dart';
import 'package:restropulse/src/app/session/app_session_controller.dart';
import 'package:restropulse/src/core/services/supabase/supabase_service.dart';
import 'package:restropulse/src/core/shared/enums/enums.dart';
import 'package:restropulse/src/features/onboarding/data/datasources/onboarding_local_datasource.dart';
import 'package:restropulse/src/features/restaurant_access/domain/repositories/restaurant_access_repository.dart';
import 'package:restropulse/src/features/restaurant_access/domain/usecases/get_current_restaurant_access_usecase.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() {
  AppSessionController controllerWith(Duration minimumSplash) =>
      AppSessionController(
        supabaseService: _SignedOutSupabase(),
        onboardingLocalDataSource: _FirstRun(),
        getCurrentRestaurantAccess: GetCurrentRestaurantAccessUsecase(
          _UnusedRepository(),
        ),
        minimumSplash: minimumSplash,
      );

  testWidgets('holds the splash for the minimum time, then moves on', (
    tester,
  ) async {
    final controller = controllerWith(const Duration(milliseconds: 1200));
    addTearDown(controller.dispose);
    var notified = 0;
    controller.addListener(() => notified++);

    await controller.initialize();
    expect(controller.status, AppStatus.initializing);

    await tester.pump(const Duration(milliseconds: 1100));
    expect(controller.status, AppStatus.initializing);
    expect(notified, 0);

    await tester.pump(const Duration(milliseconds: 100));
    expect(controller.status, AppStatus.onboarding);
    expect(notified, 1);
  });

  testWidgets('with no minimum the status changes at once', (tester) async {
    final controller = controllerWith(Duration.zero);
    addTearDown(controller.dispose);

    await controller.initialize();
    expect(controller.status, AppStatus.onboarding);
  });
}

class _FirstRun implements OnboardingLocalDataSource {
  @override
  Future<bool> hasCompletedOnboarding() async => false;

  @override
  Future<void> completeOnboarding() async {}
}

class _SignedOutSupabase implements SupabaseService {
  @override
  Stream<AuthState> get authStateChanges => const Stream.empty();

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _UnusedRepository implements RestaurantAccessRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
