# Practice 4 — A Screen That Reacts

Flutter / Mobile Development — Yerasyl Amanbek.

Run from this directory:

```sh
flutter pub get
dart format .
flutter analyze
flutter test
flutter run -d chrome
```

Three independent stateful widgets: TapCard, TwoWayCounter, StopwatchCard. HomeScreen is stateless. The scroll view keeps the three cards accessible on smaller screens. Timer is cancelled in dispose; async callbacks check mounted before changing state. Save is a simulated two-second action, not persistent storage.

## Defence checklist (manual)

- Tap ten times; long-press and cancel, then reset.
- Rotate Android device and check count persists.
- At zero, minus is disabled; increment and decrement.
- Tap Save twice; verify one SnackBar and disabled button during progress.
- Start stopwatch; temporarily replace StopwatchCard() in main.dart with SizedBox(), hot reload and check console. Restore the widget. To demonstrate the defect in a temporary local copy, repeat with cancellation and callback mounted guard removed; restore both afterward.
- Capture screenshot.png with a nonzero count and running stopwatch.

## Questions

- Why StatefulWidget? The configuration remains immutable; changing values are held in State.
- Why setState? It schedules a rebuild after a synchronous state change.
- Why mounted? The widget may have been removed while awaiting a future.
- Why dispose? Cancelling the periodic timer prevents callbacks after the widget is removed.
- Why onPressed null? Material buttons become disabled by framework convention.

The three widget tests exercise the dialog, save/counter and timer. They must be executed locally; no SDK was available when preparing the source archive.
