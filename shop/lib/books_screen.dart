import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'cart_badge.dart';
import 'models/book.dart';
import 'models/cart.dart';

class BooksScreen extends StatefulWidget {
  const BooksScreen({super.key});
  @override
  State<BooksScreen> createState() => _BooksScreenState();
}

class _BooksScreenState extends State<BooksScreen> {
  String _search = '';
  @override
  Widget build(BuildContext context) {
    final visible = books
        .where(
          (b) => '${b.title} ${b.author}'.toLowerCase().contains(
            _search.toLowerCase(),
          ),
        )
        .toList();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Books'),
        actions: const [CartBadge()],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(62),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
            child: TextField(
              onChanged: (value) => setState(() => _search = value),
              decoration: const InputDecoration(
                hintText: 'Search books',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),
          ),
        ),
      ),
      body: visible.isEmpty
          ? const Center(child: Text('No books found'))
          : ListView.separated(
              padding: const EdgeInsets.all(12),
              itemCount: visible.length,
              separatorBuilder: (_, _) => const SizedBox(height: 6),
              itemBuilder: (_, i) => _BookRow(book: visible[i]),
            ),
    );
  }
}

class _BookRow extends StatelessWidget {
  const _BookRow({required this.book});
  final Book book;
  @override
  Widget build(BuildContext context) {
    final added = context.select<Cart, bool>((cart) => cart.qtyOf(book) > 0);
    debugPrint('row ${book.title}');
    return Card(
      child: ListTile(
        leading: const Icon(Icons.menu_book),
        title: Text(book.title),
        subtitle: Text('${book.author} · ${book.price} ₸'),
        trailing: added
            ? const Text('Added')
            : OutlinedButton(
                onPressed: () {
                  final ok = context.read<Cart>().add(book);
                  if (ok) {
                    ScaffoldMessenger.of(context)
                        .showSnackBar(const SnackBar(content: Text('Added')));
                  }
                },
                child: const Text('Add'),
              ),
      ),
    );
  }
}
