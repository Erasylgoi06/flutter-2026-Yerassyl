import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:screens_lead/main.dart';

Future<void> openEdit(WidgetTester tester) async {
  await tester.pumpWidget(const MyApp());
  await tester.tap(find.text('Aida Akhmetova'));
  await tester.pumpAndSettle();
  await tester.tap(find.byTooltip('Edit'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('Detail and automatic back arrow', (tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.byTooltip('Back'), findsNothing);
    await tester.tap(find.text('Aida Akhmetova'));
    await tester.pumpAndSettle();
    expect(find.text('aida@kbtu.kz'), findsOneWidget);
    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();
    expect(find.text('Students'), findsOneWidget);
  });

  testWidgets('Save returns name without discard dialog', (tester) async {
    await openEdit(tester);
    await tester.enterText(find.byType(TextField), 'Aida Updated');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('Aida Updated'), findsOneWidget);
    expect(find.text('Discard changes?'), findsNothing);
  });

  testWidgets('Clean form exits without confirmation', (tester) async {
    await openEdit(tester);
    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();
    expect(find.text('Aida Akhmetova'), findsOneWidget);
    expect(find.text('Discard changes?'), findsNothing);
  });

  testWidgets('Dirty form can keep editing or discard', (tester) async {
    await openEdit(tester);
    await tester.enterText(find.byType(TextField), 'Unsaved name');
    // Rebuild PopScope with the updated dirty flag before attempting Back.
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();
    expect(find.text('Discard changes?'), findsOneWidget);
    await tester.tap(find.text('Keep editing'));
    await tester.pumpAndSettle();
    expect(find.text('Unsaved name'), findsOneWidget);
    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Discard'));
    await tester.pumpAndSettle();
    expect(find.text('Aida Akhmetova'), findsOneWidget);
    expect(find.text('Unsaved name'), findsNothing);
  });
}
