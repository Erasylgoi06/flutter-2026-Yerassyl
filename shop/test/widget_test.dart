import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shop/main.dart';
import 'package:shop/models/book.dart';
import 'package:shop/models/cart.dart';

void main() {
  test('Cart rejects duplicate books and computes quantities', () {
    final cart = Cart();
    var notifications = 0;
    cart.addListener(() => notifications++);
    expect(cart.add(books.first), isTrue);
    expect(cart.add(books.first), isFalse);
    cart.increment(books.first);
    expect(cart.count, 1);
    expect(cart.total, 8400);
    expect(notifications, 2);
    expect(() => cart.items.clear(), throwsUnsupportedError);
    cart.remove(books.first);
    expect(cart.total, 0);
    cart.dispose();
  });
  testWidgets('Add, quantity and clear confirmation', (tester) async {
    final cart = Cart();
    await tester.pumpWidget(
      ChangeNotifierProvider.value(value: cart, child: const Shell()),
    );
    await tester.tap(find.text('Add').first);
    await tester.pumpAndSettle();
    expect(cart.count, 1);
    await tester.tap(find.byTooltip('Cart'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Increase quantity'));
    await tester.pumpAndSettle();
    expect(find.text('8400 ₸'), findsOneWidget);
    await tester.tap(find.text('Clear cart'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(cart.count, 1);
    await tester.tap(find.text('Clear cart'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Clear'));
    await tester.pumpAndSettle();
    expect(cart.count, 0);
    expect(find.text('Your cart is empty'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    cart.dispose();
  });
  testWidgets('Search filters by title', (tester) async {
    final cart = Cart();
    await tester.pumpWidget(
      ChangeNotifierProvider.value(value: cart, child: const Shell()),
    );
    await tester.enterText(find.byType(TextField), 'null safety');
    await tester.pumpAndSettle();
    expect(find.text('Null Safety for Humans'), findsOneWidget);
    expect(find.text('Widgets All the Way Down'), findsNothing);
    await tester.pumpWidget(const SizedBox());
    cart.dispose();
  });
}
