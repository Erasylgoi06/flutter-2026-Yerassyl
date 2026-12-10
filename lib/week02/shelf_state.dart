import 'models.dart';

sealed class ShelfState {
  const ShelfState();
}

class Empty extends ShelfState {
  const Empty();
}

class Ready extends ShelfState {
  Ready(List<Book> books) : books = List.unmodifiable(books);

  final List<Book> books;
}

class Broken extends ShelfState {
  const Broken(this.message);

  final String message;
}

String describe(ShelfState state) => switch (state) {
  Empty() => 'Shelf is empty',
  Ready(:final books) => 'Ready: ${books.length} books',
  Broken(:final message) => 'Broken: $message',
};

({int count, double avgPages}) statsOf(List<Book> books) => (
  count: books.length,
  avgPages: books.isEmpty
      ? 0.0
      : books.fold<int>(0, (sum, book) => sum + book.pages) / books.length,
);
