import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:signup_form/main.dart';
import 'package:signup_form/summary_card.dart';

void main() {
  testWidgets('Agreement enables signup and blank fields are rejected', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    final button = find.widgetWithText(FilledButton, 'Sign up');
    expect(tester.widget<FilledButton>(button).onPressed, isNull);
    await tester.ensureVisible(find.byType(CheckboxListTile));
    await tester.tap(find.byType(CheckboxListTile));
    await tester.pumpAndSettle();
    await tester.ensureVisible(button);
    await tester.tap(button);
    await tester.pumpAndSettle();
    expect(find.text('Name is too short'), findsOneWidget);
    expect(find.text('Email looks wrong'), findsOneWidget);
    expect(find.text('Choose a group'), findsOneWidget);
    expect(find.text('Choose a date'), findsOneWidget);
  });

  testWidgets('Password mismatch is shown beside confirm', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.enterText(find.byKey(const Key('password')), 'password123');
    await tester.enterText(find.byKey(const Key('confirm')), 'different');
    await tester.pumpAndSettle();
    expect(find.text('Passwords do not match'), findsOneWidget);
  });

  testWidgets('Summary changes layout with available width', (tester) async {
    Widget app(double width) => MaterialApp(
      home: Scaffold(
        body: Align(
          alignment: Alignment.topCenter,
          child: SizedBox(
            width: width,
            child: const SummaryCard(
              name: 'Demo Student',
              email: 'demo@example.com',
              group: '16:00–16:50',
              birthDate: '01.01.2005',
            ),
          ),
        ),
      ),
    );
    await tester.pumpWidget(app(400));
    expect(find.byType(GridView), findsNothing);
    await tester.pumpWidget(app(750));
    await tester.pumpAndSettle();
    expect(find.byType(GridView), findsOneWidget);
    expect(find.text('Demo Student'), findsOneWidget);
  });
}
