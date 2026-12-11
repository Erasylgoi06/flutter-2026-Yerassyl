# Practice 9 — Put It High, Subscribe Low

## Level 1: lifted state
Two constructors needed total: BooksScreen and CartBadge (books_screen.dart and cart_badge.dart). Shell in main.dart also passes the value. Expected log per Add: one BooksScreen build + six rows. Actual count: record after running lifted commit.

## Level 3: provider failure experiments
Expected error when watch is used inside a button callback: "Tried to listen to a value exposed with provider, from outside of the widget tree". With read in badge build: no exception; the badge does not subscribe and remains stale. Run both experiments, record actual output, and restore the correct code.

## Level 4: rebuild measurements
Use `flutter run -d chrome --dart-define=BADGE_WATCH=true` for the watch version; add two books, open Cart, and press + three times (separately). Count `badge build` after the initial navigation. Then repeat with `flutter run -d chrome` for the select version. Expected watch: 3; expected select: 0 (count unchanged). Actual observed watch: pending; actual observed select: pending. Do not report expected values as measured values.

## Where does it live?
- Cart: provided, shared by multiple routes.
- Search text: ephemeral, local to BooksScreen.
- Expanded/collapsed total (hypothetical): ephemeral, local to CartScreen.
- Theme mode (hypothetical): lifted to Shell above MaterialApp, because it affects every route; provide it if many descendants need to read or change it.

## Submission
Run dart format ., flutter analyze and flutter test. Commit screenshot_books.png showing two added books and badge 2; screenshot_cart.png showing quantity 2 and total. Restore the normal select version (the default). Android execution and measurements still need to be performed.
