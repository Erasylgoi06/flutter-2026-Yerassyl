import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reading_list/main.dart';
import 'package:reading_list/models/book.dart';

void main() {
  test('seed totals and nullable year', () {
    expect(totalPages(seed), 1220);
    expect(unread(seed).length, 4);
    expect(authors(seed).length, 5);
    final book = Book.fromMap({'title': 'X', 'author': 'Y', 'pages': 10});
    expect(book.year, isNull);
    expect(book.read, false);
    expect(book.toString(), 'X — Y, 10 pp.');
  });

  testWidgets('filter and toggle update count', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.widgetWithText(ChoiceChip, 'Unread'));
    await tester.pumpAndSettle();
    expect(find.text('Reading list (4)'), findsOneWidget);
    await tester.tap(find.byType(Checkbox).first);
    await tester.pumpAndSettle();
    expect(find.text('Reading list (3)'), findsOneWidget);
    expect(unread(seed).length, 4);
  });

  testWidgets('empty form shows three errors', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.byTooltip('Add book'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('Title is too short'), findsOneWidget);
    expect(find.text('Enter an author'), findsOneWidget);
    expect(find.text('A whole number above 0'), findsOneWidget);
  });

  testWidgets('add book without year', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.byTooltip('Add book'));
    await tester.pumpAndSettle();
    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'Dart Study');
    await tester.enterText(fields.at(1), 'Demo Author');
    await tester.enterText(fields.at(2), '100');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('Reading list (6)'), findsOneWidget);
    expect(find.text('1320'), findsOneWidget);
  });

  testWidgets(
      'delete cancellation preserves detail and confirmation removes book',
      (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Widgets All the Way Down'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.text('Book details'), findsOneWidget);
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(TextButton, 'Delete'));
    await tester.pumpAndSettle();
    expect(find.text('Reading list (4)'), findsOneWidget);
  });
}
