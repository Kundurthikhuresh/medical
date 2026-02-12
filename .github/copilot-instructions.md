# Copilot / AI contributor instructions for the `medical` app ✅

Purpose
- Short, actionable guidance to make AI agents productive in this Flutter repo. Focus on discovered patterns, exact commands, and concrete code examples from the codebase.

Quick summary (big picture) 🔎
- Flutter mobile + desktop app. Entry point: `lib/main.dart` (uses `MaterialApp`, theme in `main.dart`).
- UI-first structure: most app code lives under `lib/screens/` (e.g. `dashboard_screen.dart`, `home_screen.dart`, `doctor_details_screen.dart`).
- No external state-management or codegen packages present (pubspec has only `flutter` + `cupertino_icons`). State is passed via constructors (e.g. `DashboardScreen({ required UserModel user })`).

What an agent should know first (high-value facts) 💡
- Entry point: `lib/main.dart` — small, global theme; avoid changing app-level routing without team approval.
- UI + data pattern: widgets are mostly Stateless; models are passed by constructor (see `lib/screens/user_model.dart`).
- Navigation: app uses immediate `MaterialPageRoute` calls (no named routes). Example:

```dart
Navigator.pushReplacement(
  context,
  MaterialPageRoute(builder: (_) => ProfileScreen(user: user)),
);
```

- Linting & style: `analysis_options.yaml` includes `package:flutter_lints/flutter.yaml`. Preserve lint rules; prefer local `// ignore:` for exceptions.
- Assets: none declared in `pubspec.yaml` — add assets in `flutter:` → `assets:` and run `flutter pub get` if you add files.

Essential files to inspect (fast path) 📁
- `lib/main.dart` — app bootstrap and theme
- `lib/screens/*` — primary UI and navigation patterns (models often colocated)
- `lib/screens/user_model.dart` — canonical model example (fields: `firstName`, `lastName`, `age`, `phone`)
- `analysis_options.yaml` — project lints
- `test/widget_test.dart` — where to add widget tests

Build / run / test (exact commands) 🔧
- Install deps: `flutter pub get`
- Static analysis: `flutter analyze`
- Format check: `dart format --set-exit-if-changed .`
- Run app (desktop): `flutter run -d windows` (fast for iterative UI work)
- Run on Android emulator/device: `flutter run -d <device-id>` or `flutter run` with emulator running
- Build artifacts:
  - Android APK: `flutter build apk`
  - iOS (requires mac): `flutter build ios`
  - Web: `flutter build web`
  - Windows: `flutter build windows`
- Tests: `flutter test` (unit & widget tests live under `test/`)

Project-specific conventions (do / don't) ✅ / ❌
- DO: pass data via constructors and keep widgets small and stateless when possible (project follows constructor-injection pattern).
- DO: follow existing navigation pattern (use `MaterialPageRoute`) unless adding an app-wide router with team agreement.
- DO: preserve `ThemeData` in `lib/main.dart` for consistent look-and-feel.
- DO NOT: add heavy codegen or state-management libraries without a clear migration plan (no build_runner/json_serializable or provider/bloc present).
- DO NOT: move models blindly out of `lib/screens/` — if you refactor, update all imports and add a short PR description explaining the motivation.

Common changes an agent might be asked to implement (examples) ✏️
- Add a new screen that receives a `UserModel` via constructor — match the pattern in `DashboardScreen`.
- Add navigation: use `MaterialPageRoute(builder: (_) => NewScreen(...))` (keep routes local).
- Add an asset: update `pubspec.yaml` → `flutter:` → `assets:` and run `flutter pub get`.

Debugging tips & quick checks 🐞
- Hot reload is effective: use `r` in `flutter run` for UI tweaks; use hot restart for global state changes.
- For platform-specific issues inspect `android/` or `ios/Runner/` directories (native changes live there).
- If adding native dependencies, update platform projects and test on that platform (desktop folders are present: `linux/`, `macos/`, `windows/`).

What *not* to change without approval (safety guardrails) ⚠️
- Global routing & app bootstrap in `lib/main.dart` (affects all flows).
- Lint configuration in `analysis_options.yaml` (replace only after team review).
- Adding major dependencies (state-management, codegen, large UI kits) — open an issue/PR first.

Where to add tests (practical guidance) 🧪
- Unit-test pure model logic under `test/`.
- Add widget tests for screen UIs using `WidgetTester` (see `test/widget_test.dart`).

When you open a PR — checklist for the reviewer 🗂️
- Include changed screenshots or a short video for UI changes.
- Run: `flutter analyze && dart format --set-exit-if-changed . && flutter test` and include results in PR description.
- Mention platform(s) tested (mobile / web / desktop).

If something is missing or unclear — ask these exact questions first 🔎
1. Should I introduce app-wide named routes or keep `MaterialPageRoute` usage? 
2. Are we allowed to add a state-management library (provider/bloc) for this feature? 
3. Which platforms must be supported for this change (android/ios/web/desktop)?

---
Feedback requested: Is any area vague or missing examples (routing, testing, or native integration)? Reply with a single sentence and I will iterate. 👇