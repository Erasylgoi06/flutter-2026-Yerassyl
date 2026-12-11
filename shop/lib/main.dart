import 'package:flutter/material.dart';

import 'books_screen.dart';
import 'cart_screen.dart';
import 'models/book.dart';

void main() => runApp(const Shell());

class Shell extends StatefulWidget {
  const Shell({super.key});
  @override
  State<Shell> createState() => _ShellState();
}

class _ShellState extends State<Shell> {
  final List<Book> _cart = [];
  int _revision = 0;
  void _add(Book b) => setState(() {
    _cart.add(b);
    _revision++;
  });
  void _remove(Book b) => setState(() {
    _cart.remove(b);
    _revision++;
  });
  int get _total => _cart.fold(0, (sum, b) => sum + b.price);

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
    ),
    builder: (context, child) =>
        _Revision(value: _revision, child: child ?? const SizedBox()),
    routes: {
      '/': (_) => Builder(
        builder: (context) {
          context.dependOnInheritedWidgetOfExactType<_Revision>();
          return BooksScreen(cart: _cart, total: _total, onAdd: _add);
        },
      ),
      '/cart': (_) => Builder(
        builder: (context) {
          context.dependOnInheritedWidgetOfExactType<_Revision>();
          return CartScreen(items: _cart, onRemove: _remove);
        },
      ),
    },
  );
}

// Keeps existing Navigator routes in sync with the lifted owner.
class _Revision extends InheritedWidget {
  const _Revision({required this.value, required super.child});
  final int value;
  @override
  bool updateShouldNotify(_Revision oldWidget) => value != oldWidget.value;
}
