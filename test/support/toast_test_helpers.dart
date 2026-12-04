import 'package:flutter_test/flutter_test.dart';

/// Lets any toast from `showToast` run its course.
///
/// A toast keeps a timer for its display time, and unlike a SnackBar it is
/// not torn down with the Scaffold, so a test that triggers one must wait it
/// out before the test ends or the framework reports a pending timer.
Future<void> letToastsExpire(WidgetTester tester) async {
  await tester.pump(const Duration(seconds: 3));
  await tester.pump(const Duration(milliseconds: 500));
}
