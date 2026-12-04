# Handoff — restropulse

Shared notes between Claude Code and Codex. **Read this first; update it at
every milestone** (not only at the end of a session). Agents never commit;
the owner does. Keep it
short: what is true now, not a diary. History belongs in `git log`.

**Last updated:** 2026-12-04 by Claude Code

---

## Current task

**Connect the Menu module to the backend.** In progress (2026-12-04):
repository/RPC and RLS contracts mapped; implementation is next. Plan:

- Reference implementation: `lib/src/features/restaurant_access` (raw-data
  datasource → repository with `runTask(connection:)` → Freezed response
  models → entities → use cases → Cubit with Freezed state). Rules in
  `AGENTS.md`.
- Today Menu is mock: `lib/src/features/menu/domain/models/menu_item.dart`
  holds the fake items; `data/` is empty; the bloc is a generated stub.
- Backend to use (see `supabase/RestroPulse_RPC_Reference.md`):
  `get_menu_performance_summary`, `get_menu_items_performance`,
  `get_menu_item_performance_detail` for the Menu Performance screen;
  `menu_items` / `menu_categories` tables (RLS: owner writes, viewer reads)
  for add/edit/delete and categories. Menu items are soft-deleted
  (`is_active = false`); names are unique per restaurant.
- Product rules: spec §20–25. Decision §50 #1: deleting a category leaves
  its items uncategorized, so the Menu screen needs an "Uncategorized"
  group.
- Do Menu first because Sales' New Order needs the real menu items.
- Check in the simulator against local Supabase (see Gotchas); sign in with
  a local test account, codes appear in Mailpit.

Milestone: the backend contract is confirmed from the migrations and RPC
reference. No schema change is needed for Menu.

## Ready for the owner to commit

- **Quick fixes from the walkthrough** (2026-12-04, checked in the
  simulator):
  - Form fields show their labels/hints again (23 fields). Root cause was in
    `AppTextFormField`: an empty prefix `Container` expanded and hid the
    hint and text; icons are now only wrapped when present and capped at 24.
  - Restaurant Access screen has a "Sign out" button (`onSignOut`, wired in
    the router to `SignOutCubit`).
  - New `AppSvgIcon` (`core/shared/widgets/app_svg_icon.dart`) takes colour
    and size from the button's `IconTheme`; 17 button icons use it, so icons
    match button text instead of staying dark.
  - "1 member" / "1 Viewer" plurals.
  - `AppAddFloatingActionButton.scrollClearance` so the last item on Sales,
    Expenses, Menu and both category screens scrolls clear of the + button.
  - New Order search uses `AppTextFormField`; date-field calendar icons
    padded (no more oversized icons).

- **CocoaPods → Swift Package Manager** (2026-12-04): Flutter upgraded to
  3.47.7 (same as saas) so `fluttertoast` 10 (SPM) can be used; Podfiles,
  `Podfile.lock`, `ios/Pods` and all Pods references removed from the iOS
  and macOS projects; Flutter's SPM integration added. Flutter also raised
  the iOS minimum to **15.0** and migrated to the UIScene lifecycle
  (`AppDelegate.swift`, `Info.plist`). Commit the new
  `ios/Runner.xcodeproj/project.xcworkspace/xcshareddata/swiftpm/` and
  `macos/...swiftpm/` folders too (they pin package versions).
  Verified: `flutter build ios --simulator --debug` and
  `flutter build macos --debug` succeed; analyzer clean; tests unchanged.
- `AppCard` now wraps its child in a transparent `Material`: Flutter 3.47
  asserts when a `ListTile` sits on a coloured box without one.

## App status (simulator walkthrough, 2026-12-04)

Walked through the app on the iOS Simulator against the local Supabase,
signed in as the local test account `test@gmail.com`.

**Works end to end (real backend):** splash, onboarding, sign-in session,
restaurant access screen, choose country, create restaurant (currency and
timezone pickers, saved correctly), Members & Access (members, join code
generate/copy/regenerate/disable, pending requests), Profile's member count
and currency.

**UI finished, data fake:** Dashboard, Sales (+ new order, batch entry,
history), Expenses (+ add, categories, history), Menu Performance, Wastage,
Reports, Profile header, Edit Restaurant, Personal Information, Help &
Support. Their `data/` folders are **empty** and their blocs are generated
stubs; Wastage has no state layer at all. Backend functions for all of them
already exist (spec §47).

**Bugs and gaps seen:**

1. "Order saved" / "Expense added" toasts appear but **nothing is saved**
   (verified: 0 orders in the database); totals never change.
2. A brand-new restaurant shows Rs 28,450 revenue, 142 orders, Pulse 84,
   menu items, "Boys to Serve" logo and header, and "Pratik Gurung" as owner,
   for **every** user (hard-coded in `profile_header_card.dart`,
   `edit_restaurant_screen.dart`, `personal_information_screen.dart`).
3. Mock numbers disagree between screens: orders 142 (Dashboard) vs 42
   (Sales); expenses +9.8% (Expenses) vs +18.6% (Reports).
4. Dates are frozen: "Today · Aug 16", "August 2026", expense date default
   Aug 16 2026.
5. ~~Form fields lost their labels~~ fixed.
6. ~~No sign-out on Restaurant Access~~ fixed.
7. Nothing asks for the user's name, so members show as "Unnamed member".
8. ~~Plural, + button overlap, dark button icons, oversized icons~~ fixed.
   Still open: Terms/Privacy are "coming soon" placeholders (message reads
   "…settings are coming soon"); version "1.0.0" hard-coded; Reports
   "Export" is a placeholder.
9. Expense History shows Rs 0 / 0 transactions for the month the Expenses
   tab shows Rs 478,300 (two different mock sources).

Test data left in the local DB: restaurant "Sim Caf" owned by
`test@gmail.com`, join code `RP-C00487`. Local only; `just reset` clears it.

## Next step

The owner has not picked the next task yet. Suggested order:

1. Apply the new migration (`supabase migration up` locally; `just push` to
   the linked remote).
2. Wire the operational modules to the backend one at a time, following
   `features/restaurant_access`: **Menu first** (Sales needs real menu items),
   then Sales (fixes bug 1), Expenses, Wastage, Dashboard, Reports, Profile
   header. Each one removes its share of bugs 2–4.
3. A name step after sign-in (bug 7), and the 6 old failing tests.

## Done recently (2026-12-04)

- Aligned the codebase with saas conventions: package imports, sealed
  `Failure` + `runTask`, raw-data datasources, `AppLogger`,
  `architecture_test`, `showToast` instead of SnackBars, Dio removed.
- One product spec: `RESTROPULSE_PRODUCT_SPEC.md` (old spec files deleted).
- Product decisions recorded in spec §50 and built:
  - per-expense fixed/variable type and 14 system expense categories
    (migration `20261204000000_…`, tested on a scratch database);
  - currency and timezone pickers on Create Restaurant, locked afterwards;
  - email/city removed from Edit Restaurant;
  - Change Password screen removed.
- `AGENTS.md` is the single rules file; `CLAUDE.md` only imports it.

## Open decisions

None. Add any new product question to spec §50 when it is decided.

## Gotchas

- Run Flutter through FVM: `fvm flutter …`, `fvm dart …` (3.47.7).
- iOS/macOS are SPM only: never `pod install` (see AGENTS.md).
- Not checked on a device yet after the SPM/UIScene change: Google sign-in
  (its URL scheme is unchanged in Info.plist), image picker, deep links.
- 6 tests fail and **already failed before** 2026-12-04; they test UI that
  changed after they were written. Do not chase them unless that is the task:
  `app_redirect_test` (country selection), `choose_country_screen_test`,
  `profile_screen_test` (2), `widget_test.dart` splash (2).
- Screen tests that trigger a toast must end with
  `await letToastsExpire(tester);` (`test/support/toast_test_helpers.dart`).
- After changing Freezed/JSON classes run
  `fvm dart run build_runner build --delete-conflicting-outputs`.
- The new migration `20261204000000_…` is **not applied** to any database
  yet (local has every earlier one).
- A local Supabase stack named `saas` may be running on the default ports;
  restropulse's stack uses the same ports, so stop one before starting the
  other.
- Simulator check: `fvm flutter build ios --simulator --debug`, then launch
  `build/ios/iphonesimulator/Runner.app`. The local mail catcher (Mailpit,
  `http://127.0.0.1:54324`) shows sign-in codes for local test accounts.
