# FitMasry

Egyptian fitness app: calorie tracking, diet plans, workouts, human coaching and an AI diet assistant, in English and Arabic (RTL). Built in Flutter from the FitMasry Figma file.

## Run it

```
flutter pub get
flutter run
```

## Where things are

- `lib/core/theme.dart`: colors and Cairo text styles from the Figma variables
- `lib/core/app_icons.dart`: the 44 line icons from the Figma file (`AppIcon('dumbbell')`)
- `lib/core/widgets.dart`: shared buttons, chips, cards, inputs and headers
- `lib/core/app_state.dart`: language (EN/AR, saved on device) and user choices
- `lib/l10n/ar.dart`: every Arabic string, keyed by the English text (`'Get started'.tr(context)`)
- `lib/routes.dart`: one route per Figma screen (01 to 52)
- `lib/screens/`: screens grouped like the Figma sections (core, setup, diet, workout, coaching, progress, additions)
- `lib/services/ai_assistant.dart`: the diet assistant. It answers on the device for now. To use a real AI model, implement `DietAssistant` with a call to your own backend (never put an AI API key in the app).

## Adding a string

Write the English text in the widget with `.tr(context)`, then add the same English text and its Arabic translation to `lib/l10n/ar.dart`.

## Tests

`flutter test` opens every screen in English and Arabic on a 390x844 phone and fails on any overflow or error.
