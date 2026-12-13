# Notice 101

A small notice board for students, built for the 10 Minute School Flutter assessment.
Students see notices, unread ones stand out, and tapping a notice opens it in place and marks it read straight away. A failed save rolls back kindly with a Retry option.

## How to run

```bash
flutter pub get
dart run build_runner build -d
flutter run
```

Built with the latest stable Flutter and Dart 3. All data is mock data, so no keys or server are needed.

## How to see every state

| State | How to see it |
|---|---|
| Loading | Start the app. The first load waits 5 seconds, so the skeleton stays visible. |
| Error | Turn on airplane mode and start the app (or pull to refresh). Or open the debug menu (bug icon) → **Fail next load**, then pull to refresh. **Retry** recovers. |
| Empty | In `lib/features/notices/data/mock/mock_notice_interceptor.dart`, comment out the `'notices': db.getNotices(...)` line and use the commented empty line below it. |
| Caught up | Select the **Unread** chip, then tap **Mark all read**. |
| Rollback | Debug menu → **Fail next save**, then tap an unread notice. It turns read, then back to unread with a snackbar and **Retry**. |
| Read state after restart | Read a few notices and restart the app. To start fresh, clear the app data or reinstall. |

The debug menu (bug icon) shows in every build, including the release APK.

## What the app does

- Notice list with **All / Unread / Exams / Classes / General** filter chips and an unread count badge
- Unread is clear without colour alone: bold title, "New" label, tinted border and a screen-reader label
- Tap a notice to expand it in place and mark it read at once; the badge counts down immediately
- **Mark all read**
- Optimistic saves with rollback and a Retry snackbar; double taps are ignored
- Read state survives an app restart (Hive)
- Pull to refresh, skeleton loading, error with Retry, empty and "You're all caught up" views
- Bangla and English (switch in the app bar), light and dark mode (follows the system)
- Attachment chip on notices that have a link

## Architecture

Feature-first clean architecture: `features/notices/{data,domain,presentation}`, with shared code in `core/`.

```
lib/
  core/            network (Dio, ApiClient), error (Failure, ErrorHandler),
                   theme, router, storage, debug switches
  features/notices/
    data/          model, mapper, remote + local data sources,
                   repository implementation, mock API (MockNoticeDb + interceptor)
    domain/        entity, repository contract, use cases
    presentation/  controllers, use case providers, screen, widgets, utils
```

**Data flow:** `NoticesScreen` → `NoticesController` (Riverpod) → use case → `NoticeRepository` → remote data source (Dio → mock interceptor) + local data source (Hive).

- Each Riverpod provider lives next to the class it creates. The repository provider is typed as the domain contract.
- Use case providers live in presentation, so the domain layer has no Riverpod or Flutter imports.
- Screens and widgets never import the data layer.

**Stack:** flutter_riverpod + riverpod_annotation (codegen), go_router, dio, freezed, easy_localization, hive_ce, fpdart.

## Key decisions

Full reasoning is in [`docs/decisions.md`](docs/decisions.md). In short:

- **Mock API through Dio.** `MockNoticeDb` acts as the server's database (loads the JSON once, keeps maps in memory) and `NoticesMockInterceptor` answers the endpoints with `handler.resolve`. The app code works the same way it would with a real server.
- **Hive stores only read IDs.** The repository merges them with the server's data, and writes them only after a save succeeds.
- **Optimistic update, targeted rollback.** On failure only the notices that action changed go back to unread, so other reads made meanwhile are kept.
- **Duplicate call guard.** A set of in-flight IDs for mark as read, a boolean for mark all read.
- **Delays.** The brief asks for both a 5 s load (to check the skeleton) and an API that answers in about half a second, so only the first load waits 5 s; refresh, retry and saves take 500 ms.
- **No automatic retry.** Riverpod 3 retries failed providers by default; it is turned off so a failed load shows the error view and the user decides when to retry.
- **Errors never reach the UI as text.** `Failure` is a sealed class with no user text; the UI maps its type to a translated message.
- **`context.tr()` everywhere,** so every widget updates as soon as the language changes.

## What I cut

- Swipe to mark read or unread with undo (bonus)
- Opening the attachment link (the chip shows, but opening it needs `url_launcher`)


## AI usage

I used AI as a pair programmer. Every prompt is listed one by one in [`docs/ai-log.md`](docs/ai-log.md).

## Screenshots

| Loading | Notices | Error | Debug menu |
|---|---|---|---|
| ![](docs/screenshots/shimmer.png) | ![](docs/screenshots/notices.png) | ![](docs/screenshots/failed-load.png) | ![](docs/screenshots/debug-menu.png) |

Screen recording: [`docs/screen_recording.mp4`](docs/screen_recording.mp4)
(The recording shows an earlier design of the debug menu; the behaviour is the same.)
