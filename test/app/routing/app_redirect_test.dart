import 'package:flutter_test/flutter_test.dart';
import 'package:restropulse/src/app/routing/app_redirect.dart';
import 'package:restropulse/src/app/routing/app_route.dart';
import 'package:restropulse/src/core/shared/enums/enums.dart';

void main() {
  test('users without a restaurant can complete every setup step', () {
    for (final route in [
      AppRoute.restaurantAccess,
      AppRoute.chooseCountry,
      AppRoute.createRestaurant,
      AppRoute.joinRestaurant,
    ]) {
      expect(appRedirect(AppStatus.noRestaurantAccess, route.path), isNull);
    }
  });

  test(
    'country selection remains protected by authentication and access checks',
    () {
      final expected = {
        AppStatus.initializing: AppRoute.splash,
        AppStatus.onboarding: AppRoute.onboarding,
        AppStatus.unauthenticated: AppRoute.auth,
        AppStatus.hasRestaurantAccess: AppRoute.sales,
      };
      for (final entry in expected.entries) {
        expect(
          appRedirect(entry.key, AppRoute.chooseCountry.path),
          entry.value.path,
        );
      }
      // Setup stays open to anyone signed in without a restaurant: while
      // access is re-checked ("Check again" keeps the screen instead of
      // flashing the splash), while a join request waits (they may create
      // their own instead), or after the check failed.
      for (final status in [
        AppStatus.checkingRestaurantAccess,
        AppStatus.restaurantAccessPending,
        AppStatus.restaurantAccessFailure,
      ]) {
        expect(
          appRedirect(status, AppRoute.chooseCountry.path),
          isNull,
          reason: '$status',
        );
      }
    },
  );

  test(
    'users without restaurant access cannot bypass setup to the dashboard',
    () {
      expect(
        appRedirect(AppStatus.noRestaurantAccess, AppRoute.sales.path),
        AppRoute.restaurantAccess.path,
      );
    },
  );

  test('Terms and Privacy open signed in or out, but not during startup', () {
    for (final route in [AppRoute.terms, AppRoute.privacy]) {
      for (final status in [
        AppStatus.onboarding,
        AppStatus.unauthenticated,
        AppStatus.noRestaurantAccess,
        AppStatus.restaurantAccessPending,
        AppStatus.restaurantAccessFailure,
        AppStatus.hasRestaurantAccess,
      ]) {
        expect(appRedirect(status, route.path), isNull, reason: '$status');
      }
      expect(
        appRedirect(AppStatus.initializing, route.path),
        AppRoute.splash.path,
      );
    }
  });
}
