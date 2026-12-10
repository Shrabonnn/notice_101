# Notice 101

A small notice board on one screen. Students see notices, unread ones stand out, and tapping a notice opens it in place and marks it read straight away. A failed save rolls back and offers Retry.

Built with Flutter, Riverpod (codegen), go_router, Dio, freezed and easy_localization (English and Bangla).

## How to run

Requirements: latest stable Flutter (Dart 3).

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run
```

Checks:

```bash
flutter analyze
flutter test
```

No API keys are needed. All data comes from a local mock.

### How to see each state

| State | How |
|---|---|
| Loading | Every load waits 5 seconds, so the skeleton is visible. |
| Empty | In `mock_api_interceptor.dart`, return `'notices': []` for `GET /notices`. |
| Error | Turn off Wi-Fi and mobile data, then open the app. Turn it back on and tap Retry. |
| Save failed (rollback) | Debug menu (bug icon) > Fail next save, then tap an unread notice. |
| Refresh failed | Debug menu > Fail next load, then pull to refresh. |
| All caught up | Pick the Unread filter after reading everything (or Mark all read). |
| Start over | Debug menu > Reset all to unread. |

The debug menu only shows in debug builds. Each fail switch fails once and then turns itself off, so Retry works.

## Features

**Must have**
- Notices come through a repository from a mock API (local JSON answered by a Dio interceptor after 5 seconds).
- All / Unread filter chips with an unread count badge. Pull to refresh.
- Tap a notice: it expands in place and is marked read at once. The badge counts down at once.
- Optimistic mark as read and Mark all read. If the save fails, the change rolls back and a snackbar offers Retry. No raw error text.
- Double-tap protection (a notice that is already saving is ignored).
- Read state survives an app restart (SharedPreferences).
- Loading skeleton, empty view, error view with Retry, and a "You're all caught up" view for the Unread filter.
- English and Bangla, light and dark mode. No hard-coded user text; colours and spacing come from the theme.

**Bonus**
- Category filter chips (Exams, Classes, General).
- Swipe a card either way to mark it read or unread, with Undo.
- Theme choice is also saved across restarts.

## Project structure

```
lib/
  main.dart
  routes/                    go_router setup and route names
  core/
    network/                 Dio service, mock API interceptor, URLs, ApiException
    theme/                   AppColor (ThemeExtension), light/dark theme, theme mode
    utils/                   AppSizes (spacing, font sizes), time format
    widgets/                 Language and theme toggle buttons
  features/notices/
    domain/                  Notice model (freezed + json)
    data/repository/         NoticeRepository: API calls + saved read ids
    presentation/
      viewmodels/            NoticeState + NoticeViewModel (Riverpod Notifier)
      screens/               NoticesScreen
      widgets/               Card, filter bar, skeleton, state views, debug menu
      models/                NoticeFilter enum
```

Flow: `NoticesScreen` → `NoticeViewModel` → `NoticeRepository` → `NetworkApiServices` (Dio) → `MockApiInterceptor`.

The screen only talks to the view model. It never imports the data layer.

## Key decisions

- **Mock API as a Dio interceptor.** The app makes real Dio requests (`GET /notices`, `POST /notices/{id}/read`, `POST /notices/read-all`). The interceptor answers them from `assets/mock/notices.json` and keeps read flags in memory, so the next GET returns the new state. Swapping to a real server only means removing the interceptor and changing the base URL.
- **View model like a ChangeNotifier.** `NoticeViewModel` is a Riverpod `Notifier` that holds one `NoticeState` (loading, errorMessage, noticeList, filter, expandedId). Each change is `state = state.copyWith(...)`. This keeps the code close to the familiar Provider/ChangeNotifier pattern while using Riverpod codegen.
- **Repository through a provider.** `noticeRepositoryProvider` lets tests swap in a repository with a faster mock.
- **Optimistic updates.** The UI changes first, then the API is called. On `ApiException` the change is undone and the screen shows a snackbar with Retry. Methods return `bool` so the screen decides what to show.
- **Read state saved twice.** In memory inside the mock (as the brief asks) and as a list of ids in SharedPreferences, so it survives a restart. Ids are saved only after the save succeeds.
- **Filters on the client.** The mock supports `GET /notices?filter=unread`, but the app filters the loaded list locally so switching chips is instant and the unread badge always has the full count.
- **Refresh keeps old data.** If a refresh fails while notices are on screen, the list stays and a snackbar offers Retry. The full error view only shows when there is nothing to show.
- **Unread without colour alone.** Unread cards have a "New" label and a bold title; read cards fade back.
- **Time display.** `published_at` is "HH:mm:ss", shown as "9:45 AM", with Bangla digits in Bangla.

## What I cut

- **Attachment chip** for notices with a link (bonus). The mock data has no links yet.
- An extra `POST /notices/{id}/unread` call was added to the mock for swipe-to-unread. It is not in the brief's API table.
- No pagination, search or notice detail screen (the brief asks for in-place expand only).

## With more time

- Attachment chip and opening links.
- Relative times ("2 h ago") using `server_time`.
- More widget tests (empty and error views, language switch) and golden tests for light/dark.
- Group notices by day and add a small "new since last visit" divider.
- Replace the mock with a real API and add offline caching of the last list.

## Screenshots

All taken on one phone (1080 × 2400).

| Loading | Notice list | Notice opened |
|---|---|---|
| ![](docs/screenshots/Loading.png) | ![](docs/screenshots/Notice_list.png) | ![](docs/screenshots/Notice_opened.png) |

| Filter | Pull to refresh | Swipe |
|---|---|---|
| ![](docs/screenshots/Filter.png) | ![](docs/screenshots/Pull_to_refresh.png) | ![](docs/screenshots/Swipe.png) |

| Save failed | Refresh failed | All caught up |
|---|---|---|
| ![](docs/screenshots/Save_failed.png) | ![](docs/screenshots/Refresh_failed.png) | ![](docs/screenshots/All_caught_up.png) |

| Empty | Error | Dark mode |
|---|---|---|
| ![](docs/screenshots/Empty_state.png) | ![](docs/screenshots/Error_state.png) | ![](docs/screenshots/Dark_mode.png) |

## Screen recording

A 1min walkthrough: loading, opening a notice, filters, swipe with undo, save failed with rollback, and dark mode.

https://github.com/user-attachments/assets/145b8824-a467-4f4e-8604-3be5021843c8


## AI usage

I used Claude (Anthropic) as a pair programmer: planning the three phases, writing first drafts of the code, explaining Riverpod in terms of Provider, and fixing build errors. I reviewed, ran and adjusted every file.

All prompts, one by one, are in [AI_PROMPTS.md](AI_PROMPTS.md).
