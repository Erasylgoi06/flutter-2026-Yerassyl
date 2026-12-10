// This console exercise requires printing the report.
// ignore_for_file: avoid_print

import 'catalogue.dart';
import 'data.dart';
import 'models.dart';
import 'shelf_state.dart';

void main() {
  final library = Library()..open();
  for (final raw in rawBooks) {
    library.add(Book.fromJson(raw));
  }

  print(library.report());
  print('Opened: ${library.openedAt}');
  print('Titles: ${library.titles}');
  print('After 2010: ${library.after2010}');
  print('Average pages: ${library.averagePages.toStringAsFixed(2)}');
  print('Books per author: ${library.booksByAuthor}');
  print('Authors: ${library.authorNames}');
  print('Genres: ${library.genres.map((genre) => genre.label).join(', ')}');
  print('Design Patterns country: ${library.countryOf('Design Patterns')}');
  print('Missing title: ${library.findByTitle('Missing')}');
  final (count: count, avgPages: avgPages) = statsOf(library.books);
  print('Stats: $count books, ${avgPages.toStringAsFixed(2)} pages');
  print(describe(const Empty()));
  print(describe(Ready(library.books)));
  print(describe(const Broken('Example failure')));

  final example = library.books.first;
  print(example.borrowLabel());
  print(example.copyWith(pages: 500).isLong);
  const magazine = Magazine(title: 'Dart Monthly', year: 2026, issue: 1);
  const ghost = Ghost(title: 'Lost book', year: 1990);
  print(magazine.describe());
  print(ghost.describe());
}
