import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reactive_screen/main.dart';
import 'package:reactive_screen/stopwatch_card.dart';

void main() {
  testWidgets('Tap card increments, cancel preserves, reset clears', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    final card = find.text('Tap this card');
    final count = find.byKey(const Key('tap-count'));
    await tester.tap(card);
    await tester.pump();
    expect(tester.widget<Text>(count).data, '1');
    await tester.longPress(card);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(tester.widget<Text>(count).data, '1');
    await tester.longPress(card);
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(TextButton, 'Reset').last);
    await tester.pumpAndSettle();
    expect(tester.widget<Text>(count).data, '0');
  });

  testWidgets('Counter cannot go below zero and save is disabled in flight', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    final minus = find.widgetWithText(OutlinedButton, '−');
    final save = find.byKey(const Key('save-button'));
    expect(tester.widget<OutlinedButton>(minus).onPressed, isNull);
    await tester.tap(find.text('+'));
    await tester.pump();
    expect(tester.widget<OutlinedButton>(minus).onPressed, isNotNull);
    await tester.tap(minus);
    await tester.pump();
    expect(tester.widget<OutlinedButton>(minus).onPressed, isNull);
    await tester.tap(save);
    await tester.pump();
    expect(tester.widget<FilledButton>(save).onPressed, isNull);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    await tester.pump(const Duration(seconds: 2));
    await tester.pump();
    expect(find.text('Saved'), findsOneWidget);
    expect(tester.widget<FilledButton>(save).onPressed, isNotNull);
  });

  testWidgets('Stopwatch starts, stops, resets and disposes safely', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: StopwatchCard())),
    );
    await tester.tap(find.text('Start'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 3));
    expect(find.text('00:03'), findsOneWidget);
    await tester.tap(find.text('Stop'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 2));
    expect(find.text('00:03'), findsOneWidget);
    await tester.tap(find.text('Reset'));
    await tester.pump();
    expect(find.text('00:00'), findsOneWidget);
    await tester.tap(find.text('Start'));
    await tester.pump();
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 2));
    expect(tester.takeException(), isNull);
  });
}
