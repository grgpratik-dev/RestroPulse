import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:restropulse/gen/assets.gen.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/features/splash/presentation/screens/splash_screen.dart';
import 'package:restropulse/src/features/splash/presentation/widgets/splash_pulse_painter.dart';

void main() {
  double beatScale(WidgetTester tester) => tester
      .widget<Transform>(find.byKey(const ValueKey('splash-logo-beat')))
      .transform
      .getMaxScaleOnAxis();

  testWidgets('splash shows the logo, wordmark and a beating pulse', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: SplashScreen()));

    final scaffold = tester.widget<Scaffold>(find.byType(Scaffold));
    final logo = tester.widget<Image>(
      find.byKey(const ValueKey('splash-logo')),
    );
    expect(scaffold.backgroundColor, AppColors.brandDeep);
    expect((logo.image as AssetImage).assetName, Assets.logo.applogo.path);
    expect(find.byKey(const ValueKey('splash-pulse')), findsOneWidget);
    expect(find.text('RestroPulse'), findsOneWidget);
    expect(beatScale(tester), 1);

    // The logo beats when the pulse passes behind it.
    await tester.pump(
      const Duration(milliseconds: 2400) * (splashBeatAt + 0.05),
    );
    expect(beatScale(tester), greaterThan(1));

    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('splash stays still when animations are disabled', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: MediaQuery(
          data: MediaQueryData(disableAnimations: true),
          child: SplashScreen(),
        ),
      ),
    );

    expect(find.text('RestroPulse'), findsOneWidget);
    expect(beatScale(tester), 1);
    await tester.pump(const Duration(milliseconds: 1000));
    expect(beatScale(tester), 1);
    expect(tester.hasRunningAnimations, isFalse);
  });
}
