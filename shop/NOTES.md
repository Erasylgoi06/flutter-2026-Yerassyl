# Practice 9 — lifted state

Adding total to the badge changes two constructors: BooksScreen and CartBadge. Their files are lib/books_screen.dart and lib/cart_badge.dart. The caller in lib/main.dart changes too. Shell owns the list and passes values down and callbacks up. A small inherited revision signal ensures already-open Navigator routes rebuild; it holds no cart data.

Expected from one Add: 1 BooksScreen build + 6 row logs. Actual observed count: pending (run and count the logs yourself).
