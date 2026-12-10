import 'models.dart';

class Library {
  final List<LibraryItem> items = [];
  late final DateTime openedAt;
  String? _cachedReport;

  void open() => openedAt = DateTime.now();

  void add(LibraryItem item) {
    items.add(item);
    _cachedReport = null;
  }

  List<Book> get books => items.whereType<Book>().toList();

  Book? findByTitle(String title) {
    for (final book in books) {
      if (book.title == title) return book;
    }
    return null;
  }

  String countryOf(String title) =>
      findByTitle(title)?.author.country ?? 'unknown';

  List<String> get titles => items.map((item) => item.title).toList();

  List<Book> get after2010 => books.where((book) => book.year > 2010).toList();

  // fold has an initial value, unlike reduce, so an empty list is safe.
  double get averagePages => books.isEmpty
      ? 0.0
      : books.fold<int>(0, (sum, book) => sum + book.pages) / books.length;

  Map<String, int> get booksByAuthor => books.fold<Map<String, int>>(
    {},
    (counts, book) =>
        counts
          ..update(book.author.name, (count) => count + 1, ifAbsent: () => 1),
  );

  Set<String> get authorNames => books.map((book) => book.author.name).toSet();

  Set<Genre> get genres => books.map((book) => book.genre).toSet();

  List<String> get displayLines => [
    'CATALOGUE',
    for (final book in books) '${book.title} (${book.year})',
    ...authorNames,
    if (books.any((book) => book.pages == 0)) '(incomplete data)',
  ];

  String report() => _cachedReport ??= displayLines.join('\n');
}
