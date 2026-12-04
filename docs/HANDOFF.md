# Handoff — restropulse

Shared notes between Claude Code and Codex. **Read this first; update it at
every milestone** (not only at the end of a session). Agents never commit;
the owner does. Keep it
short: what is true now, not a diary. History belongs in `git log`.

**Last updated:** 2026-12-04 by Codex

---

## Current task

**Menu performance RPCs wired.** The Menu screen reads best seller and
historical margin from the summary RPC. Item details use the selected
period to load current pricing, sales, historical cost and contribution,
and previous-period units. A rollback-only local Supabase check passed
for historical margin, a restaurant-local date boundary, previous
period comparison, zero sales, and unknown costs. Flutter analysis and six
focused tests passed, including a late-response regression test. The iOS
simulator verified the no-sales state, summary margin, missing-cost detail,
and historical contribution against local orders. Range selection retains
the existing device-calendar month presets. Supabase interprets the date
boundaries in the restaurant's timezone.

**Menu item navigation fixed and verified on iOS.** The router now
serializes the Menu detail payload and the item passed to the Edit form.
Details keep the selected performance period. The simulator walkthrough
passed with local Supabase: the owner opened details and the prefilled
Edit form, and the viewer opened details without Edit or Delete controls.
Flutter analysis and five focused Menu and architecture tests passed.

**Menu and Sales backend milestone.** Menu writes now supply
the current restaurant ID, a successful add refreshes the list, category
deletion uses the existing foreign key to uncategorize items, and Menu
management controls are owner-only. A rollback-only local Supabase smoke
test passed for owner writes, viewer reads and write denial, uncategorizing
items, soft deletion, and historical sales preservation.

Sales now reads sellable Menu items and loads real orders for Today and
Sales History. New Order and Finish Batch use the existing Supabase RPCs.
Saved-order details are read-only until edit and delete are implemented.
The same smoke test confirmed single and batch persistence, decimal totals,
and viewer order reads. Flutter analysis and 19 focused tests passed.
The device time zone currently determines Sales date grouping.
The iOS simulator walkthrough used a temporary integration harness with a
separate test app and local OTP accounts. The owner saved an item, recorded
a single order for Rs 12.34, and saw it in Today's Sales and Sales
History. The viewer saw the same Menu item and order in Sales History,
with Add, Item actions, and Record sales hidden. These walkthrough checks
passed on the iPhone 18 Pro simulator. The walkthrough accounts and data
are local test fixtures.
Opening the viewer's item details originally triggered a
`JsonUnsupportedObjectError` for `MenuItemDetailsData`. The route codec
fix above resolved it. A rapid scripted account switch also
triggered a duplicate navigation key in debug. Waiting for sign-out to
settle before signing in as the viewer let the walkthrough continue.

**Replace the app's SVG icon catalog with HugeIcons.** Implementation complete
in the working tree (2026-12-04): the app now renders the shared icon registry
through `hugeicons`/`AppIcon`; the old SVG catalog and direct render calls are
removed.

Milestone: `flutter analyze` is clean; focused HugeIcons, navigation, and Menu
tests pass. The profile test still has the pre-existing provider/currency-sheet
failures documented below; it is unrelated to the icon renderer.

**Connect the Menu module to the backend.** Implementation complete in the
working tree (2026-12-04). The Menu route now loads real data through the
repository/Cubit path; no schema change was needed.

- Reference implementation: `lib/src/features/restaurant_access` (raw-data
  datasource → repository with `runTask(connection:)` → Freezed response
  models → entities → use cases → Cubit with Freezed state). Rules in
  `AGENTS.md`.
- The backend path is implemented under `lib/src/features/menu/data/` and
  `domain/`, with `MenuCubit` loading active items/categories and period
  performance data. The old fixture path remains available to standalone
  widget tests only.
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

Milestone: repository, datasource, DI, Cubit, Menu item CRUD, category CRUD,
soft-delete, and live period labels are wired. `flutter analyze` is clean;
focused Menu screen/category tests pass.

## Ready for the owner to commit

- **HugeIcons migration** (2026-12-04): added `hugeicons`, replaced the
  central `AppIcons` registry with HugeIcons data, migrated all app icon
  rendering to `AppIcon`, updated icon tests, removed `assets/svg/`, removed
  the direct `flutter_svg` dependency, and regenerated the asset registry.
  No commit was made by Codex.

- **Menu backend wiring** (2026-12-04): current working tree includes live
  period labels and preserves the fixture-only preview behavior used by the
  existing widget tests. The repository/Cubit/CRUD implementation is present
  in the current `feat: menu module work` tree. Analyzer and focused Menu
  tests pass. No commit was made by Codex.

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

**UI finished, data fake:** Dashboard, Expenses (+ add, categories, history), Wastage,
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

Menu management and Sales entry and history are connected to the backend.

1. Connect Menu photo uploads to Supabase Storage.
2. Finish Sales restaurant-timezone grouping. Saved-order editing and
   deleting are pending.
3. Wire Expenses, Wastage, Dashboard, Reports, and Profile header.
4. Add a name step after sign-in (bug 7), and address the 6 old failing tests.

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
