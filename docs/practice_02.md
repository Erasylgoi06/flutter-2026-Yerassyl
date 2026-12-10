# Practice 2 — Library Catalogue

Run from the repository root:

```sh
flutter pub get
dart format lib/week02
dart analyze lib/week02
dart run lib/week02/main.dart
```

## Defence notes

- A factory constructor transforms raw JSON into strongly typed objects, supplying defaults for missing pages and genre.
- extends inherits implementation; implements requires the entire interface; with adds the Borrowable mixin to Book.
- findByTitle returns a nullable Book; countryOf uses ?. and ??.
- fold starts with a known value even when the input is empty.
- A sealed state permits an exhaustive switch with no default.
- statsOf returns a named record. Unknown pages are represented as zero, included in the six-book average.
- The assignment does not define the age threshold for isOld; this solution chooses 20 calendar years.
- The starter data retains its required Map<String, dynamic> declaration. Elsewhere dynamic is used only in the factory parameter.
- The SDK has not been run in this editing session. Verify the commands above locally before submission.

Expected: 6 books, 2219 total pages, average approximately 369.83 pages; the incomplete records are supported without null assertions.
