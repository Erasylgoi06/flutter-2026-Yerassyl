# Practice 3 — My Profile Screen

A static Flutter profile screen demonstrating reusable StatelessWidgets, named required parameters, const constructors, a list of Dart records, collection-for, theme colours and bundled assets.

## Run

The supplied photo is already at assets/images/profile.jpg. The practice slot is Thursday 16:00–16:50. Obtain ABeeZee-Regular.ttf plus OFL.txt from the Google Fonts ABeeZee directory. Then:

```sh
flutter pub get
dart format .
flutter analyze
flutter test
flutter run -d chrome
```

The font is distributed under the SIL Open Font License 1.1; keep the OFL.txt alongside it. Take a real screenshot of the final screen and save it as screenshot.png in this project folder. Do not publish personal photographs or group information unless you are comfortable making them public.

## Defence notes

- StatelessWidget describes UI without mutable local state; widgets receive final inputs.
- A const constructor allows constant widget instances to be reused when arguments are constants.
- ProfileHeader is responsible for the photo and identity; InfoRow is reused by collection-for.
- pubspec.yaml declares assets and custom font family. A full restart loads newly declared assets.
- Theme.of(context).colorScheme supplies semantic colours.

Local verification is required; this source package includes the supplied photo but does not include a font binary or a screenshot.
