# HN Thread Explorer

Production-style Flutter client for **Hacker News** threads: fetch any **story or comment** by id from the Algolia HN JSON API, render **deep nesting**, **collapse/expand** subtrees, and show **rich HTML** (links, emphasis, code) with sensible handling of **dead/deleted** rows.

## Screenshots

Android builds; **Material 3** layout with the **language** control (globe) in the app bar.

| Enter story or comment id | Thread view (story banner, nested cards, depth accents) |
| :--: | :--: |
| ![HN Thread Explorer — id prompt](docs/screenshots/01-id-prompt.png) | ![HN Thread Explorer — nested comments](docs/screenshots/02-thread-explorer.png) |

---

## Features

| Area | What you get |
|------|----------------|
| **Thread load** | Single-item fetch drives the whole tree (`children` recursion on the API model). |
| **Navigation** | Id prompt → thread screen; back to change id. Pull-to-refresh reloads data. |
| **Hierarchy** | Stair-step indent, depth accent, “reply to parent” line, depth badge, comment ids. |
| **Interaction** | Tap rows **with replies** to collapse/expand; tooltips on expand control. |
| **Content** | `flutter_html` for body markup; links open via `url_launcher`. |
| **Resilience** | Dead/deleted flags and empty author/body → visible placeholder. |
| **Configuration** | Host, paths, HTTP codes, defaults, and URI builders live under `lib/core/` (single place to change integration). |
| **Localization** | **English, Spanish, Hindi** via Flutter `gen-l10n` (ARB). In-app language menu; `timeago` wired to the active locale. |

---

## Internationalization (i18n)

- **Source of truth:** `lib/l10n/app_*.arb` — add a key in `app_en.arb`, mirror it in `app_es.arb` / `app_hi.arb`, then `flutter gen-l10n` (runs on `flutter pub get` / build).
- **Runtime API:** `AppLocalizations.of(context)!` for all user-visible strings in presentation widgets.
- **Locale control:** `LocaleScope` + `LanguageMenuButton` (app bar). `MaterialApp.locale` updates and rebuilds localized widgets.
- **Relative time:** `registerTimeagoLocales()` registers `es` / `hi` messages at startup; comment tiles use `Localizations.localeOf(context).languageCode`.

---

## Architecture

The codebase follows **layered Clean Architecture** with a thin **shared core** and **MVVM-style presentation** (UI observes a **BLoC** as the view-model).

| Layer | Responsibility | Depends on |
|--------|----------------|------------|
| **core** | Cross-cutting **constants**, **URI construction**, **HTTP primitives**, **small pure utils**, **supported locales**. User-facing copy lives in **l10n**, not hardcoded in widgets. | Dart only in `utils` / `constants` / `network` (no Flutter). |
| **domain** | Entities (`CommentNode`, `LoadedThread`), `flattenVisibleThread`, `ThreadRepository` contract, `LoadThreadUseCase`. | Nothing below `core` for types; **no** `dynamic` in domain. |
| **data** | DTOs, JSON parsing, `HnRemoteDataSource`, mappers, `ThreadRepositoryImpl`. | domain, core |
| **presentation** | Widgets, navigation, `ThreadExplorerBloc` + states/events. | domain (use cases), Flutter, `flutter_bloc` |
| **app** | `AppDependencyScope` — composes data sources → repository → use case via `RepositoryProvider`. | data, domain, `flutter_bloc` |

**Why BLoC here:** Thread screen state is **async load + deterministic UI states** (loading / success / failure) plus **synchronous collapse set**. BLoC keeps that out of widgets, stays testable, and scales if you add search, caching, or analytics later without rewriting the tree.

**State management (explicit):**

- **Global / cross-route:** `LoadThreadUseCase` and `ThreadRepository` from `RepositoryProvider` (composition root).
- **Per-thread screen:** `ThreadExplorerBloc` created when you push `ThreadExplorerScreen` (family-by-route pattern without `bloc`’s `family` API — one bloc instance per navigation).

---

## Trade-offs

| Decision | Upside | Cost |
|----------|--------|------|
| **Tree in memory + flatten for list** | Simple mental model; collapse is a pure projection over a `Set<int>`. | Re-flatten is **O(n)** per collapse change; acceptable for typical HN threads vs building a giant recursive widget tree. |
| **Sliver list, no keep-alives** | Lower memory on 1k+ rows; smoother on mid-range devices. | Scrolling back may **rebuild** rows (CPU, not state loss). |
| **RepaintBoundary per row** | Limits repaint propagation while scrolling. | Slight extra layer per cell — net positive on long lists. |
| **Algolia HN API vs Firebase** | Matches common HN integration docs; stable JSON shape. | Another network hop vs official Firebase HN; rate limits / availability are Algolia’s. |
| **`flutter_html`** | Fast support for real HN HTML. | Heavier than `Text.rich` only; you accept package maintenance and HTML surface area. |
| **core layer** | Reviewers see **one place** for URLs and magic numbers. | Another folder to navigate; keep it **thin** so it does not become a “god module”. |
| **ARB + codegen** | Real multi-locale workflow; translators can own `.arb` files. | Extra build step; every new string needs entries in **all** locale files. |

---

## Performance strategy

1. **Model:** Keep **one** domain tree per load; do not duplicate comment nodes per frame.
2. **Projection:** `flattenVisibleThread` produces a **linear** list for the viewport; collapsed ids **prune** descendants without mutating the tree.
3. **Rendering:** `SliverChildBuilderDelegate` builds **only visible** (plus cache) rows; `addAutomaticKeepAlives: false` avoids holding off-screen element trees.
4. **Paint:** `RepaintBoundary` + `ValueKey` on list children stabilizes element ↔ comment identity while scrolling.
5. **Layout:** Comment tiles use `MainAxisSize.min` columns so sliver children do not fight **unbounded** height constraints.

---

## 🌐 API

| Item | Detail |
|------|--------|
| **Endpoint** | `GET https://hn.algolia.com/api/v1/items/{id}` |
| **Docs** | [hn.algolia.com/api](https://hn.algolia.com/api/) |
| **Client code** | `HnApiEndpoints.item(id)` in `lib/core/network/hn_api_endpoints.dart` |
| **Gotcha** | Building `Uri` with `resolve` on `…/items` **without** a trailing slash turns `…/items` + `id` into `…/v1/{id}` → **404**. This project uses an explicit path builder. |

---

## 📱 Platform notes

| Platform | Note |
|----------|------|
| **Android** | `INTERNET` in the manifest; `VIEW` intents for `http`/`https` in `<queries>` for package visibility. `local.properties` is **gitignored**. |
| **macOS** | Sandbox includes **`com.apple.security.network.client`** for outbound HTTP(S). |
| **iOS / Web / Linux / Windows** | Standard Flutter embedding; no extra app code required for the current feature set. |

---

## Project directory structure

```text
lib/
├── l10n/
│   ├── app_en.arb                     # Template strings (English)
│   ├── app_es.arb
│   ├── app_hi.arb
│   └── app_localizations*.dart        # Generated — do not hand-edit
├── app/
│   ├── dependency_injection.dart      # RepositoryProvider chain (composition root)
│   └── locale_scope.dart              # Active locale + callback (above MaterialApp)
├── core/
│   ├── constants/
│   │   ├── app_constants.dart         # Demo ids (not user-facing copy)
│   │   ├── http_constants.dart        # e.g. HTTP 200
│   │   ├── locale_constants.dart      # Supported Locale list
│   │   ├── network_constants.dart     # Host, API path segments, docs link
│   │   └── ui_layout_constants.dart   # Shared layout tokens (e.g. thread indent)
│   ├── network/
│   │   ├── hn_api_endpoints.dart      # Canonical URI builders
│   │   └── hn_api_exception.dart      # Typed API failure
│   └── utils/
│       ├── string_validators.dart     # Pure validation helpers
│       └── timeago_locale_setup.dart  # Registers timeago languages
├── data/
│   ├── datasources/
│   ├── dtos/
│   ├── mappers/
│   └── repositories/
├── domain/
│   ├── entities/
│   ├── repositories/
│   └── usecases/
├── main.dart
└── presentation/
    ├── screens/
    ├── thread_explorer/
    │   ├── bloc/
    │   └── view/
    └── widgets/
        └── language_menu_button.dart  # Locale switcher
```

---

## Run

```bash
flutter pub get
flutter run
```

Defaults and copy on the first screen come from `AppConstants` in `lib/core/constants/app_constants.dart`.

---

## License

Add a `LICENSE` file if you open-source the project.
