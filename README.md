# Notice 101

A single-screen student notice board built with Flutter, Riverpod (`riverpod_annotation` codegen), `freezed`, `go_router`, `dio` (mock interceptor), and `easy_localization` (English & Bangla), supporting both Light and Dark mode.

## How to Run

1. **Install dependencies** (uses FVM Flutter `3.38.9` / Dart `3.10.8`):
   ```bash
   fvm flutter pub get
   ```
2. **Run code generation** (`freezed`, `json_serializable`, `riverpod_generator`):
   ```bash
   fvm dart run build_runner build --force-jit
   ```
3. **Run the app**:
   ```bash
   fvm flutter run
   ```
4. **Run tests & static analysis**:
   ```bash
   fvm flutter test
   fvm flutter analyze
   ```

## Features Implemented

- **Mock API via Dio Interceptor** (`assets/data/notices.json`, 12 bilingual notices):
  - `GET /notices` and `GET /notices?filter=unread`
  - `POST /notices/{id}/read`, `POST /notices/{id}/unread`, and `POST /notices/read-all`
  - Configurable 500ms default delay or 5-second delay (for skeleton verification)
  - Read/unread state persisted across app restarts via `SharedPreferences`
- **Single-Screen Notice Board**:
  - **Unread clarity without colour alone**: Bold title, `"New"` label, unread dot indicator, and tinted category icon container; read notices fade back smoothly.
  - **In-place expansion**: Tapping a notice expands it inline with `AnimatedSize` and marks it read optimistically, updating the unread count badge immediately.
  - **Double-tap protection & kind rollback**: In-flight saves are guarded by `pendingIds` / `isMarkingAll`. On save failure, state rolls back to unread and shows a friendly snackbar with a **RETRY** action (no raw errors).
  - **States**: Skeleton loading (`Skeletonizer`), Empty state (`"No notices yet"` and `"You're all caught up"` for Unread filter), and Error state (`"Couldn't load notices"` with **Retry**).
  - **Bonus**: Category filter chips (`All`, `Unread`, `Exams`, `Classes`, `General`), swipe-to-toggle read/unread with **UNDO** snackbar, and clickable attachment chips on notices with links.
  - **Debug & Demo Controls** (tune icon in the header):
    - Fail next load once
    - Fail next save once
    - Simulate empty response
    - 5s loading delay (skeleton check)
    - Dark mode toggle
    - English / বাংলা language toggle
    - Reset local read state

## Key Decisions

- **Strict Feature Layering**: `lib/features/notices/{data,domain,presentation}`. `noticesRepositoryProvider` is declared in `domain/` and overridden in `main_app_entry.dart`, so `presentation/` (including screens and controllers) never imports `data/`.
- **Dio Mock Interceptor**: Implementing the mock API as a `Dio` `Interceptor` keeps the repository code identical to a real HTTP integration while serving local JSON and `SharedPreferences` overrides deterministically.
- **Deterministic Debug Switches**: Instead of random failures, explicit one-shot failure flags (`failNextLoadOnce`, `failNextSaveOnce`) make error and rollback states reproducible on demand.
- **ThemeExtension Tokens**: `NoticeThemeTokens` extends `ThemeData` for both light and dark modes using the suggested palette (`#0891B2`, `#E6F6FA`, `#0F2530`, `#E5484D`).

## What Was Cut / Future Improvements

- **Cut**: Removed the template's unused auth/splash redirect flow from `go_router` so `/` opens the single-screen notice board directly without blocking offline/mock error demos.
- **With More Time**:
  - Add widget & golden tests for every state (Loading, Empty, Error, Expanded, Rollback, Dark/Bangla).
  - Add search bar, date grouping headers, and FCM push notification deep-linking.
  - Add an interactive screen-recording / screenshot script for CI.

## AI Usage Log

1. **Prompt 1**: *"desing it and every single point, read every screenshot carefully, data deya asay model create koro full project complete koro"* — Analyzed all 8 specification/wireframe screenshots, configured `pubspec.yaml` dependencies, created 12 bilingual notices in `assets/data/notices.json` and `en.json`/`bn.json` translations, built `features/notices/{data,domain,presentation}` with Freezed models, Dio mock interceptor, Riverpod codegen controller, light/dark `NoticeThemeTokens`, debug controls, unit/controller tests, and `README.md`.
