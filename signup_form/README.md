# Practice 7 — A Form That Validates Itself

Run `flutter pub get`, `dart format .`, `flutter analyze`, `flutter test`, `flutter run -d chrome`.

The final implementation has field validators, focus management, a date picker, group dropdown, checkbox and responsive summary. Registration is local only; no credentials are sent to a server. Demo group values are practice times; only 16:00–16:50 is confirmed as the author's slot. The remaining slots are examples, not an official schedule.

Defence: controllers and FocusNode are created once in State and disposed; validators return null or a message; mounted protects asynchronous date selection; LayoutBuilder uses local width. The submit handler uses a null-safe call instead of a null assertion. The initial if-chain is superseded by Form validation.

Still required: run tests locally, test the Android keyboard and cancel date picker, capture keyboard_open.png and tablet.png; practice the intentional error experiments from the assignment.
