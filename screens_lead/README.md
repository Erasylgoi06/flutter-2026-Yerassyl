# Practice 6 — Screens That Lead to Screens

A student directory with named routes and an edit screen that returns a typed result.

## Run

```sh
flutter pub get
dart format .
flutter analyze
flutter test
flutter run -d chrome
```

## Navigation

Students → Detail → Edit. `pushNamed<String>` returns a nullable name; Save uses `pop(name)`. A back action returns null. The detail checks both null and mounted before changing its state. Route names and argument dispatch live in `routes.dart`. An AppBar supplies the back arrow automatically. The dirty flag is derived from the draft and the original name. `PopScope` intercepts attempted back navigation; confirmed discard pops without a result. Editing is local to the detail route, as in the assignment.

## Verify before submitting

- Scroll to the last student, open it and return; the list should retain its position.
- Edit and Save; the app bar should update. Capture `screenshot_detail.png`.
- Change the draft again and press Back. Capture `screenshot_dialog.png` with the confirmation open. Verify both choices.
- Open a clean form and go back; no dialog should appear.
- Test the Android system back gesture on a device. In the staged exercises, temporarily reproduce the manual back arrow, null assertion and route typo errors; restore the final correct code afterwards.
- The code and four widget tests are supplied but have not been run in the archive creation environment.
