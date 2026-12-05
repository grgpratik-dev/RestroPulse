# Project guide — restropulse

The rules file for Claude Code on this project. Read it alongside
**[DESIGN.md](DESIGN.md)** (UI tokens) and
**[RESTROPULSE_PRODUCT_SPEC.md](RESTROPULSE_PRODUCT_SPEC.md)** (product rules).

It follows the same structure and conventions as the `saas` app
(`~/Projects/saas`), so both codebases read the same way. Where restropulse
deliberately differs, the section says so.

---

## Working rules

- **Never commit, push, create branches or open PRs.** The owner does all
  git writes. Leave changes in the working tree.
- **Knowledge goes in the repo.** Product rules and decisions go in
  `RESTROPULSE_PRODUCT_SPEC.md` (§50 is the decision log); engineering rules
  go here; UI rules in `DESIGN.md`. Do not create a second spec, rules or
  notes file next to these; update the existing one.

### Standing rules from the owner

- restropulse and saas must share one coding style and flow. When a
  convention changes in one (error flow, naming, folder layout, docs), apply
  or at least flag the same change in the other.
- **iOS and macOS use Swift Package Manager only.** Never run `pod install`
  or add a Podfile. Before adding a plugin with native code, check it ships a
  `Package.swift` (in the pub cache: `ios/<plugin>/Package.swift` or
  `darwin/<plugin>/Package.swift`); if not, find an SPM alternative or ask.
  Verify with `fvm flutter build ios --simulator --debug --config-only`: no
  `Podfile` may come back. Same rule as saas.
- Keep the Flutter version in `.fvmrc` equal to saas's.
- Database changes go in **new** migration files under `supabase/migrations/`
  (a production project is configured in the `justfile`, so applied
  migrations must not be edited).

## Project

**RestroPulse**: restaurant performance and decision-support app for owners
(sales, expenses, menu cost, wastage, reports, owner/viewer access). See
[RESTROPULSE_PRODUCT_SPEC.md](RESTROPULSE_PRODUCT_SPEC.md), the single
product and application spec: roles, business rules, entities, what is built,
which backend function each screen uses, and open decisions. Keep it current
when a rule or the build changes; do not start a second spec file.

### Stack

| Area             | Choice                                                    |
| ---------------- | --------------------------------------------------------- |
| Architecture     | `clean` (feature-first)                                   |
| State management | `flutter_bloc` (Cubit by default, Bloc when events race)  |
| Navigation       | `go_router`                                               |
| Backend          | `supabase` (migrations in `supabase/`, run with `just`)   |
| Local storage    | SharedPreferences, Secure storage                         |
| Models / states  | Freezed + `json_serializable` (differs from saas)         |
| Theme            | static tokens in `core/theme/` (`AppColors`, `AppSpacing`…) |
| Dark mode        | light only                                                |
| ScreenUtil       | no                                                        |
| Localization     | disabled                                                  |
| Dotenv           | enabled                                                   |
| Flutter version  | 3.47.7 via FVM (`.fvmrc`), same as saas; run `fvm flutter …` |
| iOS / macOS deps | Swift Package Manager only (no CocoaPods)                 |

### What is real and what is mock

**Auth** (email OTP, Google), **restaurant access** (create, join, members
and join codes), **Menu**, **Sales** and **Costs** (expenses and
wastage), **Insights** and **Profile** (restaurant details, personal
information, logo/photo/receipt uploads, problem reports) talk to Supabase.
Private images are shown through signed links from the feature's
datasource. When you wire one of them to the backend,
follow `restaurant_access` (data layer) and the Sales/Menu/Costs cubits
(presentation),
and take "today" and the currency from `RestaurantContextCubit` /
`context.money(...)`, never the phone's clock or a hard-coded "Rs".

---

## Architecture (`clean`)

```text
lib/
├── main.dart               # calls bootstrap()
└── src/
    ├── app/                    # composition: how the app is wired together
    │   ├── bootstrap.dart      #   dotenv, Supabase, log level, DI, runApp
    │   ├── app.dart            #   root widget, MaterialApp.router
    │   ├── di/                 #   what gets registered in the locator (sl)
    │   ├── routing/            #   AppRoute enum, router, redirect guard
    │   ├── session/            #   AppSessionController (app-wide session)
    │   └── cubits/             #   state shared by several features
    ├── core/                   # infrastructure, reusable by any feature
    │   ├── config/             #   RegexConfig
    │   ├── error/              #   Failure, AppErrorHandler, mappers, runTask
    │   ├── logging/            #   AppLogger facade
    │   ├── services/           #   supabase/, google/, network/, storage/, media/
    │   ├── shared/             #   widgets, enums, icons, blocs
    │   ├── theme/              #   AppTheme + tokens
    │   ├── usecases/           #   UseCase base contract, NoParams
    │   └── utils/              #   debouncer, validation, keyboard
    └── features/<feature>/
        ├── data/               #   datasources, models, repository impls
        ├── domain/             #   entities, repo contracts, use cases
        └── presentation/       #   screens, widgets, cubits/blocs
```

**Dependency direction**, enforced by `test/architecture_test.dart`:

```text
features/  ->  app/, core/
app/       ->  core/ (and features, to wire them)
core/      ->  nothing above it
```

- `core/` must never import `app/` or `features/`. If core code needs
  something from above, the shared piece moves down into `core/`, or the
  importing file moves up into `app/`.
- Features must not import each other. State shared by several features
  belongs in `app/` (`app/cubits/sign_out/` and `app/cubits/members_access/`
  exist for exactly this: the profile screen needs both).
- Use `package:restropulse/...` imports, never relative ones.
  `always_use_package_imports` is on in `analysis_options.yaml`. Test helpers
  under `test/support/` are the one exception (they are outside `lib/`).

**Rules**

- `domain/` is pure Dart: no Flutter imports, no imports from `data/`.
- `data/` implements contracts from `domain/`, never the reverse.
- Entities are not models: no `fromJson`/`toJson` on domain entities.
- Use cases expose a single responsibility (one public `call()`).
- `presentation/` talks to use cases or repositories, never datasources.

---

## State management (bloc)

- Prefer **Cubit**: load, refresh, submit, toggle, controlled pagination.
- Use **Bloc** only when event handling itself matters: debounce, throttle,
  restartable/droppable work, search-as-you-type, racing refresh/filter
  events (`bloc_concurrency` is available).
- States are Freezed. Prefer one state class with status/data fields; use a
  Freezed union only when the states are truly mutually exclusive.
- `BlocBuilder`/`BlocSelector` for rendering; `BlocListener` for side
  effects; `BlocConsumer` only when both are needed.
- Keep handlers thin: delegate to use cases or repositories.
- One cubit per feature flow; do not share cubits across unrelated features
  (shared ones live in `app/cubits/`).
- The page (or a deliberate parent) owns the cubit through
  `BlocProvider(create: ...)`. Children read the existing instance. Never
  call `close()` on a provider-created cubit.

---

## Navigation

- All routes are in `lib/src/app/routing/app_router.dart`; route names and
  paths come from the `AppRoute` enum in `app_route.dart`. Don't scatter
  route tables elsewhere. (restropulse has one mode, so there is no
  client/business split like saas.)
- Navigate by name: `context.goNamed(AppRoute.x.name)` /
  `context.pushNamed(...)`. No hard-coded path strings in widgets.
- `go` replaces the stack; `push` pushes on top.
- Redirects and guards live in `app_redirect.dart`, driven by
  `AppSessionController`, never inside screens.

---

## Backend (supabase)

- All Supabase calls go through a feature datasource, never from UI.
- Row Level Security is on for every table; never bypass it in the client.
- Session persistence is handled by the SDK; no manual token caching.
- `.env` holds `SUPABASE_URL`/`SUPABASE_PUBLISHABLE_KEY` and their `_DEV_`
  variants; `isForDevelopment` in `bootstrap.dart` picks one. Google sign-in
  reads `GOOGLE_WEB_CLIENT_ID` and `GOOGLE_IOS_CLIENT_ID`.
- Schema lives in `supabase/migrations/`; use the `justfile`
  (`just start`, `just reset`, `just migration <name>`, `just push`).
  Backend functions are documented in
  [supabase/RestroPulse_RPC_Reference.md](supabase/RestroPulse_RPC_Reference.md).

---

## Networking

The app talks only to Supabase. There is **no HTTP client dependency**. Dio
was removed because nothing called it, and `supabase_flutter` brings its own
transport.

- All backend access goes through a feature's datasource
  (`data/datasources/`).
- Datasources call backend functions through the `SupabaseRpc` extension
  (`core/services/supabase/supabase_rpc_extension.dart`): `rpcMap`,
  `rpcRows`, `rpcInt`, `rpcVoid`. The cast lives there once.
- When a custom backend arrives: add the HTTP client back to `pubspec.yaml`
  and add a mapping branch to `AppErrorHandler`. Do not interpret status
  codes at call sites.

---

## Errors and failures

The exception/`Either` boundary is the **repository**:

```text
datasource  throws (Supabase exceptions, like the SDK it wraps)
repository  runTask(connection:) -> AppErrorHandler.toFailure() -> Either<Failure, T>
use case    Either<Failure, T>
cubit       folds into state: status + message/Failure
screen      BlocListener presents it
```

- Datasources **throw** and return **raw data** (`Map<String, dynamic>`,
  a list of maps, a record of rows). They never call `fromJson`. No
  `try`/`catch` unless the `catch` does something real.
- Repositories take the datasource and `InternetConnectionService` by
  constructor, and wrap every method in
  `runTask(() async { ... }, connection: _connection)`. Offline answers
  `NetworkFailure` without sending anything. The repository is where raw
  data becomes a model and then an entity. No hand-written
  `try`/`catch` → `Failure` in repositories. (Sign-out skips the
  connection check on purpose: it must work offline.)
- A repository that needs its own message for a local problem may `throw` a
  `Failure` inside `runTask`; `AppErrorHandler` passes it through unchanged
  (see `CountryRepositoryImpl`).
- Everything error-related lives in `core/error/`: the `Failure` hierarchy,
  `AppErrorHandler`, `supabase_failure_mapper.dart`,
  `google_sign_in_failure_mapper.dart` and `runTask()`.
- `AppErrorHandler.toFailure()` is the single entry point. Add new mappings
  in the mappers, never at a call site.
- Supabase errors are mapped by **error code**, not message text. The one
  exception is `P0001`: our own database functions `raise exception '...'`
  with the default code, so the known messages are listed in
  `_raisedMessages` in the mapper. Add a line there when a new backend
  function raises something the user can act on; anything unlisted gets the
  generic message.
- `Failure` is **sealed**: switch over it exhaustively. Subtypes:
  `NetworkFailure`, `TimeoutFailure`, `ServerFailure`, `AuthFailure`,
  `NotFoundFailure`, `ValidationFailure` (carries `fieldErrors`),
  `RateLimitFailure`, `CacheFailure`, `UnknownFailure`, and
  `AuthCancelledFailure` (user closed the Google sheet; stay quiet).
- `Failure.message` is user-facing; `Failure.cause` is the original error and
  is for logs only. Never render it, and never show a raw backend message.
- `runTask()` reports but does **not** present: no toasts, no navigation.
- Cubits put the failure message in their state. Toasts, dialogs and
  navigation happen in a `BlocListener`, never inside a cubit, and never by
  passing `BuildContext` into one.

---

## Services & shared conventions

- Services are plain classes registered as lazy singletons in
  `serviceDependencies()` (`app/di/dependency_injection.dart`) and resolved
  with `sl<ClassName>()`, never a `static instance`.
- Depend on collaborators by constructor injection. Only the DI file and a
  page's `BlocProvider(create:)` resolve from `sl`; never resolve it inside
  a repository, use case or cubit.
- Feature-specific backend code is a **datasource** in that feature's
  `data/datasources/`, not a service in `core/services/`. `core/services/`
  is for app-wide infrastructure (Supabase client, Google, connectivity,
  storage, media).
- Datasources are an abstract class plus `...Impl`, named
  `<Thing>RemoteDatasource`.
- Data models are named by role: a request body is `..._request_model.dart`
  (`XRequestModel`); something parsed from the server or an asset is
  `..._response_model.dart` (`XResponseModel`). They are Freezed +
  `json_serializable` and expose `toEntity()`.
- Never pass `BuildContext` into services or cubits.
- Notifications: one system only, `showToast(context, message:, type:)`
  (`core/shared/helpers/show_toast.dart`), typed by `ToastType`
  (`info`, `success`, `warning`, `error`). Built on `FToast` (Flutter
  overlay). Do not use `Fluttertoast.showToast`: that is the native path and
  Android 11+ ignores every styling property. Do not reintroduce `SnackBar`
  or `ScaffoldMessenger`. Show the toast before popping a screen, since it
  needs a mounted context. Confirmations go through `AppConfirmationDialog`.
- Logging: `AppLogger` (`core/logging/app_logger.dart`), never `print()` and
  never the `logger` package directly. Levels `debug` / `info` / `warning` /
  `error`, filtered by `AppLogger.minimumLevel`, which `bootstrap()` sets
  (warnings and up in release). Attach a crash reporter to
  `AppLogger.onRecord`.
- Never log PII: emails, tokens, user content.
- No barrel files. Import the file that defines the symbol, by its full
  `package:restropulse/...` path. `test/architecture_test.dart` fails if a
  barrel appears.
- File names `snake_case.dart`; classes `PascalCase`; private members
  `_camelCase`.
- Prefer `const` constructors; avoid `dynamic` without justification.
- No empty `catch` blocks: log, map to a failure, or rethrow.
- Do not add packages that duplicate existing stack choices.
- Never edit generated files (`*.freezed.dart`, `*.g.dart`,
  `lib/gen/`). Change the source and run build_runner.

### Dart / Flutter anti-patterns

- No business logic in widget `build()` methods.
- No direct backend or network calls from presentation widgets.
- No heavy logic inside cubit/bloc handlers; delegate outward.
- Keep a feature's screen simple. Flutter is composed of widget blocks, so
  lean on that. Extract a section into its own widget under that feature's
  `presentation/widgets/` only when it earns it (real layout, its own state,
  or reuse). Don't extract a section that is already small.
- Local first, shared when proven: a widget moves to `core/shared/widgets/`
  only once unrelated features really reuse it.

---

## Key packages

- `go_router`: declarative routing
- `flutter_bloc`, `bloc_concurrency`: state management
- `fpdart`: `Either<Failure, T>` at the repository boundary
- `freezed`, `json_serializable`: states and models
- `supabase_flutter`, `google_sign_in`
- `internet_connection_checker_plus`: offline check in `runTask`
- `get_it`: service locator (`sl`)
- `shared_preferences`, `flutter_secure_storage`
- `image_picker`, `flutter_timezone`
- `image` (pure Dart): shrink and re-encode photos before upload, always
  through `core/shared/helpers/image_optimizer.dart` (`PhotoSizes`)
- `fluttertoast` (`FToast` only, through `showToast`)
- `hugeicons` (always through `AppIcon`), `fl_chart`, `lottie`
- `flutter_dotenv`, `flutter_gen` (assets and fonts)

---

## How to add a new feature

1. Create the domain entity and repository contract under
   `lib/src/features/<feature>/domain/`.
2. Add use case(s) in `domain/usecases/`, each extending
   `UseCase<T, Params>` with one `call()`. Use `NoParams` when the operation
   takes nothing.
3. Add the datasource (abstract + `Impl`, returns raw data), Freezed
   response/request models, and the repository implementation (wraps every
   call in `runTask(connection:)`) under `data/`.
4. Register datasource, repository and use cases in
   `lib/src/app/di/dependency_injection.dart` as `registerLazySingleton`,
   cubits as `registerFactory`. Nothing resolves from `sl` unless it is
   registered here.
5. Add the cubit (Freezed state) under `presentation/cubits/`, taking its
   dependencies through the constructor so tests can fake them.
6. Build screens and widgets under `presentation/`.
7. Add the route to `AppRoute` and `app_router.dart`.
8. Run build_runner, then import new symbols directly; do not add a barrel.

---

## Safe to modify

| Path                             | Guidance                                                |
| -------------------------------- | ------------------------------------------------------- |
| `lib/src/features/**`            | Feature screens, widgets, domain/data/presentation code |
| `lib/src/core/shared/widgets/**` | Reusable UI components                                  |
| `test/**`                        | Unit and widget tests                                   |
| `README.md`                      | Project documentation                                   |

## Modify with caution

| Path                                    | Why                                                       |
| --------------------------------------- | --------------------------------------------------------- |
| `lib/src/app/routing/**`                | Central navigation and guards; breaks deep links if wrong |
| `lib/src/app/bootstrap.dart`            | Initialization order (dotenv, Supabase, DI)               |
| `lib/src/app/session/**`                | Drives every redirect                                     |
| `lib/src/core/error/**`                 | Every failure the user sees passes through here           |
| `lib/src/core/theme/**`                 | Global visual system                                      |
| `supabase/migrations/**`                | Database schema and RLS                                   |
| `pubspec.yaml`                          | Dependency graph for the whole app                        |
| `.env`                                  | Secrets; never commit real values                         |

## Do not touch

| Path                                        | Why                          |
| ------------------------------------------- | ---------------------------- |
| `android/`, `ios/`, `web/`, desktop folders | Native project configuration |
| `.env` with real secrets                    | Security                     |
| `*.freezed.dart`, `*.g.dart`, `lib/gen/`    | Generated                    |

---

## Verification after changes

```bash
fvm flutter pub get
fvm dart run build_runner build --delete-conflicting-outputs
fvm dart format .
fvm flutter analyze
fvm flutter test
```

### What to test

Test things that can silently break and that reading the code will not tell
you: mapping tables, guards, wiring, layering rules, cubits with real
branching. Do not test that a one-line delegation delegates. Widget tests
only for complex or regression-prone interaction.

Current suite, and why each part exists:

| Area                              | Why it is worth a test                                            |
| --------------------------------- | ----------------------------------------------------------------- |
| `core/error/` mappers             | Big switch over SDK error codes; a wrong branch is invisible       |
| `architecture_test`               | Layering rules the compiler cannot enforce                         |
| `restaurant_access` repositories  | Raw rows → entity, exception → `Failure`, offline short-circuit    |
| `internet_connection_service`     | The cached "yes" that keeps `runTask` from probing every call      |
| `app_logger`                      | Level filter and the crash-reporter hook                           |
| `app_redirect_test`               | Auth and restaurant-access redirect guards                         |
| `app_session_controller_test`    | The launch splash hold (status held, then released once)           |
| Screen tests that save or delete  | Call `letToastsExpire(tester)` (`test/support/`) before ending: a toast's timer outlives the test otherwise |
| Cubit tests (auth, access)        | State transitions the screens depend on                            |

The whole suite passes. Screens that read an app-wide cubit (for example
`ChooseCountryCubit`, provided in `app.dart`) need it provided in the test.

---

## Hard limits

- Do not disable `flutter_lints` rules without an explanatory comment.
- Do not call backend or networking code directly from widgets.
- Do not commit `.env` files containing production secrets.
- Do not introduce a second state-management, routing, DI or result-wrapper
  library (`Either<Failure, T>` from `fpdart` is the only one).
- For UI tokens and spacing, use **[DESIGN.md](DESIGN.md)**.

---

## Gotchas

- Run Flutter through FVM: `fvm flutter …`, `fvm dart …`.
- Android builds: Flutter picks Android Studio's bundled JDK 25, which the
  project's Gradle 8.14 rejects. Until Gradle is upgraded, build with JDK 21
  (`JAVA_HOME=/Library/Java/JavaVirtualMachines/jdk-21.jdk/Contents/Home
  ./gradlew …` in `android/`, or `fvm flutter config --jdk-dir=…`).
- Native launch screens are plain deep green (`#01563A`, `AppColors.brandDeep`)
  to hand over to the Flutter splash; change both if that colour changes.
- Not checked on a device yet after the SPM/UIScene change: Google sign-in,
  image picker, deep links.
- Main-tab routes read the restaurant date with
  `context.read<RestaurantContextCubit>().state.localDate`; it throws if
  read before `RestaurantContextGate` has loaded it.
- A local Supabase stack for `saas` uses the same ports; stop one before
  starting the other.
- Simulator check: `fvm flutter build ios --simulator --debug`, then launch
  `build/ios/iphonesimulator/Runner.app`. Local sign-in codes appear in
  Mailpit (`http://127.0.0.1:54324`). Local test account `test@gmail.com`
  owns restaurant "Sim Caf"; `just reset` clears it.
