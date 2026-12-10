# AI prompt log

Tool: Claude (Anthropic). These are my main prompts, in order. I wrote them in Banglish; they are translated to English here.

## Planning

1. Read this brief and give me an overview. I know Provider but not Riverpod, and I haven't used Dio or a mock API before. I want to learn while building.
2. Keep the project structure and the brief's rules. Split the work into 3 phases: first main, routes, theme and plain UI; then model, repository and view model; then integration.

## Phase 1: main, routes, theme, UI

3. Set up a theme with an AppColor theme extension for light and dark mode, and put typography, padding and sizes in an AppSizes file.
4. Set up routing with go_router and a RoutesName class for route paths.
5. Build only the UI for now, no models yet.
6. Add simple toggle buttons in the app bar for dark/light mode and Bangla/English.

## Phase 2: model, repository, view model

7. Build a simple network layer (ApiException, NetworkApiServices, AppUrl) with Dio. Keep only what this task needs, with few comments.
8. Explain how the mock API works: if the data is mocked, how is the API actually called?
9. I've never used Riverpod. Write the view model in a ChangeNotifier-like style (loading, errorMessage, noticeList) so it's easy to read, and keep the repository and view model in one file each.
10. Check that the current code follows the brief.

## Phase 3: integration and polish

11. Start Phase 3: connect the screen to the view model.
12. Explain how the debug switch works, and add a reset so I can start again with all notices unread.
13. Save the light/dark choice across restarts.
14. Add the swipe-to-mark-read/unread bonus with Undo.
