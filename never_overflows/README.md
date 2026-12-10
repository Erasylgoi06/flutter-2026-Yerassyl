# Practice 5 — A Screen That Never Overflows

Twenty contacts, a responsive card, lazy separated list, unread badges, and system light/dark themes. All app widgets are stateless.

## Run and verify

```sh
flutter pub get
dart format .
flutter analyze
flutter test
flutter run -d chrome
```

## Required evidence (capture from the real app)

- `screenshot_light.png`: normal app in light system mode.
- `screenshot_dark.png`: switch Windows or Android to dark system mode and capture the app.
- `stack_swapped.png`: stop the app, then run `flutter run -d chrome --dart-define=STACK_SWAPPED=true`; capture the badge behind the avatar. Stop and run normally to restore the default order.
- At a narrow device width, temporarily remove Expanded around the contact's Column. Read the actual RenderFlex overflow pixel count, record it in the comment in contact_card.dart, then restore Expanded.
- Temporarily remove Expanded around ListView.separated; observe the unbounded-height error and restore it. Do not submit the broken code.
- On Android check rotation and scrolling. Twenty entries have nineteen separators, none after the last.

## Defence

Constraints go down, sizes go up, parents set position. Expanded gives text a bounded width and the list a bounded height. ListView.separated lazily builds items. Stack list order controls painting depth; Positioned controls position. ThemeMode.system selects the system theme; the same seed generates light and dark color schemes.

Source prepared for local testing; no Flutter test run has been performed by the archive author.
