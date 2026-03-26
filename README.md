# HN Thread Explorer

Flutter app to open any Hacker News **story or comment** by id, load the discussion from the [Algolia HN API](https://hn.algolia.com/api/), and scroll through nested replies with collapse/expand and basic HTML rendering (links, emphasis, code).

## Features

- Load thread by id (`https://hn.algolia.com/api/v1/items/{id}`)
- Nested comments with clear parent/child context and depth
- Tap rows with replies to collapse or expand subtrees
- Renders common HN HTML tags; links open in the system browser
- Handles dead/deleted/empty comments with a short placeholder

## Run

```bash
flutter pub get
flutter run
```

Try ids like `32540883` (large story thread) or `166666` (comment-rooted thread). Use **Open thread** from the first screen; the back button returns to change the id.

## Architecture

Layers are split under `lib/`:

- **domain** — `CommentNode`, `LoadedThread`, `ThreadVisibleRow`, `flattenVisibleThread`, `ThreadRepository`, `LoadThreadUseCase`. No Flutter or JSON types here.
- **data** — `HnRemoteDataSource`, `HnItemDto`, mappers, `ThreadRepositoryImpl`.
- **presentation** — screens/widgets plus `ThreadExplorerBloc` (state/events) as the screen’s view model; `AppDependencyScope` wires repositories with `RepositoryProvider`.

Story roots show a title banner; only API items with `type: comment` become tree nodes. Comment roots use that item as the single root.

## Performance

Threads are kept as a tree in memory, then **flattened** for each build based on which nodes are collapsed. The list uses a **sliver builder** so rows are built lazily, **keep-alives disabled** for long threads, and a **repaint boundary** per row to limit repaint work while scrolling.

## API

- Items: `https://hn.algolia.com/api/v1/items/{id}`
- Docs: https://hn.algolia.com/api/

**Note:** The item URL must include the `items` path segment. Building the URI with `Uri.resolve` against `.../items` without a trailing slash can produce `.../v1/{id}` and a 404; this project uses an explicit `items/{id}` path.

## Platform

- Android: `INTERNET` in the manifest; `local.properties` is gitignored.
- macOS: outbound network client entitlement for sandboxed debug/release builds.
