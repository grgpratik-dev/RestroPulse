import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:restropulse/src/core/shared/widgets/app_option_sheet.dart';
import 'package:restropulse/src/core/shared/widgets/app_select_field.dart';
import 'package:restropulse/src/core/theme/app_theme.dart';

void main() {
  testWidgets('picks from the sheet, runs the action, validates', (
    tester,
  ) async {
    String? value;
    var actions = 0;
    final formKey = GlobalKey<FormState>();
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: Scaffold(
          body: StatefulBuilder(
            builder: (context, setState) => Form(
              key: formKey,
              child: AppSelectField<String>(
                label: 'Category',
                value: value,
                options: const [
                  AppSelectOption(value: 'momo', label: 'Momo'),
                  AppSelectOption(value: 'drinks', label: 'Drinks'),
                ],
                validator: (v) => v == null ? 'Choose a category' : null,
                actionLabel: 'New category',
                onAction: () => actions++,
                onChanged: (v) => setState(() => value = v),
              ),
            ),
          ),
        ),
      ),
    );

    expect(formKey.currentState!.validate(), isFalse);
    await tester.pump();
    expect(find.text('Choose a category'), findsOneWidget);

    await tester.tap(find.byType(AppSelectField<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Drinks'));
    await tester.pumpAndSettle();
    expect(value, 'drinks');
    expect(find.text('Drinks'), findsOneWidget);
    expect(formKey.currentState!.validate(), isTrue);

    await tester.tap(find.byType(AppSelectField<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('app-option-sheet-action')));
    await tester.pumpAndSettle();
    expect(actions, 1);
    expect(value, 'drinks');
  });
}
