import 'package:flutter/material.dart';
import 'models/book.dart';
import 'widgets/book_tile.dart';
import 'detail_screen.dart';
import 'add_book_screen.dart';

enum Filter { all, unread, read }

class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key});
  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  // Copy objects too: Book.read is mutable, so a shallow list copy aliases seed.
  final List<Book> _books = [for (final book in seed) book.copy()];
  Filter _filter = Filter.all;

  List<Book> get _visible => switch (_filter) {
        Filter.all => _books,
        Filter.unread => unread(_books),
        Filter.read => _books.where((book) => book.read).toList(),
      };

  void _toggle(Book book) => setState(() => book.read = book.read == false);

  Future<void> _open(Book book) async {
    final action = await Navigator.of(context).push<BookAction>(
      MaterialPageRoute(builder: (_) => DetailScreen(book: book)),
    );
    if (mounted == false) return;
    switch (action) {
      case null:
        return;
      case BookAction.toggleRead:
        _toggle(book);
      case BookAction.delete:
        setState(() => _books.remove(book));
    }
  }

  Future<void> _add() async {
    final book = await Navigator.of(context).push<Book>(
      MaterialPageRoute(builder: (_) => const AddBookScreen()),
    );
    if (book == null || mounted == false) return;
    setState(() => _books.add(book));
  }

  Widget _stat(String label, int value) {
    final style = Theme.of(context).textTheme;
    return Expanded(
        child: Column(children: [
      Text('$value', style: style.headlineSmall),
      Text(label, style: style.bodySmall)
    ]));
  }

  Widget _header() => Card(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(children: [
            _stat('Books', _books.length),
            _stat('Pages', totalPages(_books)),
            _stat('Unread', unread(_books).length)
          ]),
        ),
      );

  String _label(Filter filter) => switch (filter) {
        Filter.all => 'All',
        Filter.unread => 'Unread',
        Filter.read => 'Read',
      };

  @override
  Widget build(BuildContext context) {
    final visible = _visible;
    return Scaffold(
      appBar: AppBar(title: Text('Reading list (${visible.length})')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              _header(),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(children: [
                  for (final f in Filter.values)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: ChoiceChip(
                          label: Text(_label(f)),
                          selected: _filter == f,
                          onSelected: (_) => setState(() => _filter = f)),
                    ),
                ]),
              ),
              Expanded(
                child: visible.isEmpty
                    ? const Center(child: Text('No books in this filter'))
                    : ListView.builder(
                        padding: const EdgeInsets.only(bottom: 80),
                        itemCount: visible.length,
                        itemBuilder: (_, i) => BookTile(
                            book: visible[i],
                            onToggle: () => _toggle(visible[i]),
                            onOpen: () => _open(visible[i])),
                      ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
          onPressed: _add, tooltip: 'Add book', child: const Icon(Icons.add)),
    );
  }
}
