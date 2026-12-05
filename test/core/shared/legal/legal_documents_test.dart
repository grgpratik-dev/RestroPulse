import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:restropulse/src/core/shared/legal/legal_document.dart';
import 'package:restropulse/src/core/shared/legal/legal_document_screen.dart';
import 'package:restropulse/src/core/shared/legal/privacy_policy.dart';
import 'package:restropulse/src/core/shared/legal/support_contact.dart';
import 'package:restropulse/src/core/shared/legal/terms_of_service.dart';
import 'package:restropulse/src/core/theme/app_theme.dart';

void main() {
  testWidgets('shows a document with its date, sections and bullets', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: const LegalDocumentScreen(document: privacyPolicy),
      ),
    );

    expect(find.text('Privacy policy'), findsOneWidget);
    expect(find.text('Last updated 5 December 2026'), findsOneWidget);
    expect(find.text('1. What we collect'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  test('both texts point people to the same support address', () {
    String all(LegalDocument document) => [
      document.intro,
      for (final section in document.sections) ...[
        ...section.paragraphs,
        ...section.bullets,
      ],
    ].join('\n');

    expect(all(termsOfService), contains(SupportContact.email));
    expect(all(privacyPolicy), contains(SupportContact.email));
  });

  test('both texts tell people where to delete their account', () {
    // Keep in step with the button in Personal information.
    const path = 'Profile > Personal information > Delete account';
    String all(LegalDocument document) => [
      for (final section in document.sections) ...section.paragraphs,
    ].join('\n');

    expect(all(termsOfService), contains(path));
    expect(all(privacyPolicy), contains(path));
  });
}
