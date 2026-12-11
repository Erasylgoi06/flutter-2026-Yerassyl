# Practice 8 — A Little of Everything

Reading list with five starter books, filters, summary totals, typed navigation results, delete confirmation and a validated add-book form. State belongs to LibraryScreen and is in memory only (persistence is covered later).

## Run

```sh
flutter pub get
dart format .
flutter analyze
flutter test
flutter run -d chrome
```

## Defence

- Book.fromMap accepts an absent year and defaults a missing read flag to false. The model imports no Flutter libraries.
- totalPages uses fold, unread uses where, authors uses map/toSet. The startup report is 1220 pages, 4 unread.
- The screen copies the individual mutable Book objects as well as the list; changing a read flag cannot mutate the starter data.
- ChoiceChip selects a Filter; an exhaustive switch derives the visible list. State changes use setState.
- Expanded constrains the title and shares header width; Stack/Positioned draw the unread dot.
- DetailScreen returns a BookAction, not a list mutation; the caller owns the data and checks mounted after await.
- The form has four validators. Empty year is null; valid pages can safely be parsed after validation.

## Submission checks (run locally)

- Resize to a narrow portrait window: the long title wraps with ellipsis and no overflow. Test landscape too.
- Select Unread, toggle a book, check the count and switch filters.
- Open a detail, mark as read/unread, test Cancel and Delete, and back without changes.
- On Add book, tap Save empty, then enter a valid book without a year. Check Year unknown in detail.
- Save real screenshots as `screenshot_list.png` (Unread and long title wrapped) and `screenshot_form.png` (three validation errors).
- Verify analyzer and all tests on the installed Flutter SDK; not executed in the packaging environment.
