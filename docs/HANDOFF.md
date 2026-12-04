# Handoff — restropulse

Shared notes between Claude Code and Codex. **Read this first; update it at
every milestone** (not only at the end of a session). Agents never commit;
the owner does. Keep it
short: what is true now, not a diary. History belongs in `git log`.

**Last updated:** 2026-12-04 by Claude Code

---

## Current task

None in progress.

## Ready for the owner to commit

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

## Next step

The owner has not picked the next task yet. Likely candidates:

1. Apply the new migration (`just reset` locally, `just push` to the linked
   remote), then wire the **Expenses** module to the backend, following
   `features/restaurant_access` as the reference. Expenses is first because
   its schema just changed (per-expense type, system categories).
2. Fix the 6 old failing tests (see Gotchas).
3. Wire Menu, Sales, Wastage, Dashboard, Reports in turn
   (spec §47 maps each screen to its backend functions).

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
- The new migration is **not applied** to any database yet.
- A local Supabase stack named `saas` may be running on the default ports;
  restropulse's stack uses the same ports, so stop one before starting the
  other.
