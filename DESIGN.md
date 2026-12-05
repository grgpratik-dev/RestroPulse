# Design system — restropulse

This file documents the design language in `lib/src/core/theme/` and the shared widgets that use it. Consult it before changing UI code. It follows the same layout as the saas `DESIGN.md`; the tokens are restropulse's own.

The approved mockups (round 3, 2026-12-04) are on the canvas "RestroPulse visual directions", page **Round 3 · from scratch**, including a **Design language** board. Product rules for the screens are in [RESTROPULSE_PRODUCT_SPEC.md](RESTROPULSE_PRODUCT_SPEC.md) §51.

---

## The idea

An analytics app with a kitchen's warmth. Numbers come first, but the app should feel alive and appetising, never like a spreadsheet.

1. **One question per card.** Every card answers one question and taps through to the screen that explains it.
2. **Colour has meaning.** Green = money in / going well. Chilli = money out. Saffron = "look here" (today, the Record action, things to watch). Never use them decoratively.
3. **Food is the subject, not the decoration.** Dish photos appear where a dish is the subject (top dishes, menu, orders), never as backgrounds behind numbers.
4. **Say it in words.** Insights are short sentences ("Momos made 46% of your sales."), with the number in bold.
5. **Motion explains.** Screens slide in, charts grow from zero, rings fill, numbers count up. All motion is skipped when the system's Reduce Motion is on.

**Screens not redesigned:** Auth and Onboarding keep their current look (spec §50 #13). Everything else follows this file.

---

## Theme overview

- **Material 3:** `AppTheme.light` in `lib/src/core/theme/app_theme.dart`, seeded from `AppColors.brand`, with component themes (buttons, inputs, cards, sheets) set once there.
- **Light only.** Dark mode is out (spec §51). Still never hardcode colours, so it stays possible.
- **One font:** Plus Jakarta Sans for everything (see Typography).
- **Customization:** global `ThemeData` lives only in `app_theme.dart`. No one-off `ThemeData` overrides in feature widgets.

---

## Color system

All colours are static constants on `AppColors` (`lib/src/core/theme/app_colors.dart`).

| Group | Token | Hex | Use |
|-------|-------|-----|-----|
| Brand | `brand` | `#016C49` | Primary buttons, positive numbers, selected chart bars, links |
| | `brandDeep` | `#01563A` | Hero card, splash background |
| | `brandSoft` | `#E3F1EA` | Positive chips, avatar fill, good-state tiles |
| | `brandLight` | `#7CCBA2` | Second chart series, past bars on light ground |
| | `onBrandMuted` | `#A8DCC1` | Secondary text on `brandDeep` |
| Saffron | `saffron` | `#F2A93B` | Highlight: Record on the hero, today's bar, rank 1, "watch" signals |
| | `saffronSoft` | `#FDF1DC` | Watch chips and tiles |
| | `saffronInk` | `#7A4A00` | Text on `saffronSoft` |
| | `onSaffron` | `#2A1A00` | Text on `saffron` |
| Chilli | `chilli` | `#D9643F` | Money out: costs, food cost bars, losses |
| | `chilliSoft` | `#FBE7E1` | Cost chips and tiles |
| | `chilliInk` | `#A2341E` | Text on `chilliSoft`, negative amounts |
| Neutral | `page` | `#F4F5F1` | Scaffold background (also the floating-bar fade colour) |
| | `surface` | `#FFFFFF` | Cards, sheets, the floating bar |
| | `surfaceMuted` | `#EEF1EC` | Selected nav pill, tracks, inner tiles |
| | `border` | `#E6E9E3` | Hairlines, outlined chips, the floating bar's edge |
| | `ink` | `#12201A` | Main text, selected period chip |
| | `inkSecondary` | `#3D4842` | Secondary text in cards |
| | `inkMuted` | `#5D6862` | Captions, inactive nav labels, axis labels |
| | `chartNeutral` | `#C9CEC8` | "Other" segments |

- Every text colour above passes WCAG AA (4.5:1) on `surface` and `page`.
- Use `AppColors.*` or `Theme.of(context).colorScheme`. **Do not** hardcode hex colours in widgets.
- The "Auth & Onboarding only" block at the end of `app_colors.dart` keeps the original colours of the sign-in, onboarding and restaurant setup screens, which are kept as designed. Nothing else uses it; delete it when those screens are restyled.

---

## Typography

**Plus Jakarta Sans** is the only font in the app (weights 400, 500, 600, 700, 800). It is friendly without being childish, strong in bold for hero numbers, readable at 11–13 px, and has tabular figures so amounts line up. Reference it through `FontFamily` from `lib/gen/` (flutter_gen), never a string.

Use `AppTypography.*` or `Theme.of(context).textTheme`:

| Role | Style | Use |
|------|-------|-----|
| `displayLarge` | 40 / 800, −0.8 | Hero number (today's sales) |
| `displayMedium` | 34 / 800, −0.6 | Period totals on Sales, Costs, Insights |
| `headlineLarge` | 28 / 800, −0.5 | Screen titles |
| `titleLarge` | 18 / 800 | Section headings ("Top dishes today") |
| `titleMedium` | 16 / 700 | Card titles |
| `titleSmall` | 14 / 700 | List item titles |
| `bodyLarge` | 15 / 400 | Inputs, longer copy |
| `bodyMedium` | 14 / 400 | Default text |
| `bodySmall` | 13 / 400 | Secondary lines in lists and cards |
| `labelLarge` | 14 / 700 | Buttons |
| `labelMedium` | 12 / 600 | Chips, small labels |
| `labelSmall` | 11 / 600 | Nav labels, chart axis |
| `metricLarge` / `metricMedium` / `metricSmall` | 40 / 28 / 17, 800, tabular | Numbers |

- **All numbers use tabular figures** (`metric*` styles already do; add `FontFeature.tabularFigures()` if you style a number another way).
- Money is always written through `context.money(...)` (restaurant currency), never a hard-coded "Rs".

---

## Spacing, radius, elevation

| Token class | Values | Purpose |
|-------------|--------|---------|
| `AppSpacing` | `space2xs` 4 · `spaceXs` 8 · `spaceSm` 12 · `spaceMd` 16 · `spaceMdLg` 20 · `spaceLg` 24 · `spaceXl` 32 · `space2xl` 40 · `space3xl` 48 · `space4xl` 64 | Padding and gaps (4-pt grid) |
| `AppRadius` | `xs` 8 · `sm` 12 · `md` 16 · `lg` 20 · `xl` 24 · `hero` 28 · `full` 999 | Corner radii |

**Layout rules**

| Thing | Value |
|-------|-------|
| Cards from the screen edge | `spaceMd` 16 |
| Headers and section titles from the screen edge | `spaceMdLg` 20 (lines text up with card content) |
| Inside a card | `spaceMd` 16 (hero: 18 → use `spaceMd` + content gap) |
| Between sections | `spaceMd` 16 |
| Inside a card, between rows | `spaceSm` 12 |
| Card radius | `xl` 24; hero card `hero` 28 |
| Thumbnails, inner tiles | `md` 16; icon tiles `sm` 12 |
| Header actions, chips, period control, nav | `full` (pill) |
| Form buttons and fields (theme defaults, also Auth/Onboarding) | `md` 16 |
| Minimum touch target | 44 × 44 |
| Bottom space under scrolling content | `AppBottomNavBar.totalHeight` + `spaceMd` |

- No shadows on cards: white cards on the `page` colour are enough. Only floating things (the bottom bar, sheets, the Record pill on photos) get a shadow.
- No magic numbers: use `AppSpacing` / `AppRadius`. The floating bar's own sizes are the one documented exception (see below).

---

## Motion

| What | How |
|------|-----|
| Screen enter | Children slide up 14 px and fade in, 550 ms, ease-out, staggered ~70 ms |
| Bars | Grow from zero height, 800 ms, start after 300 ms |
| Rings and donuts | Sweep in, 1000–1200 ms |
| Numbers | Count up to the value on first load |
| Bottom bar | Selected pill slides 240 ms, `Curves.easeOutCubic` |

Check `MediaQuery.disableAnimations` and show the end state immediately when it is on.

---

## Responsive scaling

restropulse does **not** use ScreenUtil (saas does). Sizes are logical pixels from the tokens above.

---

## Icons

- Icons come from the `hugeicons` package, named through `AppIcons` (`lib/src/core/shared/icons/app_icons.dart`) and always drawn with `AppIcon(AppIcons.x, size:)`, never `HugeIcon` directly.
- Bottom-bar icons have an outline (resting) and a filled (selected) version from the same set.

---

## Component conventions

Shared widgets live in `lib/src/core/shared/widgets/`. New-design pieces:

| Widget | What it is |
|--------|-----------|
| `AppBottomNavBar` | Floating white pill bar, same as saas: 68 high, 20 from the sides, 28 from the bottom, hairline `border`, two soft shadows, a `surfaceMuted` pill that slides to the selected tab, outline → filled icon, and a 40 px fade from `page` behind it. The shell uses `extendBody: true`, so content scrolls under it. |
| `AppPeriodControl` | The one period selector: Today · 7D · 1M · 3M · 1Y · custom (calendar icon). White track, selected = `ink` pill with white text. Ranges end on the restaurant's date (`RestaurantContextCubit`). |
| `AppScreenHeader` | Screen title (`headlineLarge`) left; optional primary action pill right. No avatar (Profile is a tab) and no logo. Pinned: it sits above the tab's scroll view (a `Column` with the list in `Expanded`), so only the content scrolls and pull-to-refresh starts below it. |
| `ProfileAvatar` | Restaurant logos and profile photos are always circles (initials on `brandSoft` when there is no photo). Dish photos stay rounded squares. |
| `AppConfirmationDialog` | Confirm before acting: 56 px soft icon tile (brandSoft, or chilliSoft when destructive), `titleLarge` w800 question, one muted line, then a full-width 52 px pill for the action (brand, or `chilliInk` when destructive) with a text "Cancel" under it. Radius `hero`; barrier is ink at 45%. |
| `AppSelectField` + `showAppOptionSheet` | Use instead of dropdown menus. The field looks like a text field with a chevron; it opens a bottom sheet of 52 px rows, the selected row brandSoft with a check, and an optional "+ New …" action row after a hairline. |
| ⋯ menus (`appPopupMenuItem`) | White card, radius `lg`, soft shadow, opens under the button. Each item has a 20 px icon; destructive items are `chilliInk`. |
| `AppSurfaceCard` | White card, radius `xl`, padding `spaceMd`, optional `onTap` (whole card is the target). |
| `AppStatChip` | Small rounded chip for changes and states: `positive` (brand), `negative` (chilli), `watch` (saffron), `neutral`. |
| `AppSectionHeader` | Section title (`titleLarge`) with an optional trailing link ("See all"). |

- Use these instead of raw Material equivalents when one exists (a form field is `AppTextFormField`, a confirm step is `AppConfirmationDialog`).
- Feature-only widgets stay in that feature's `presentation/widgets/`. Promote one to `core/shared/widgets/` only once unrelated features reuse it.
- Widget file names match the widget class (`app_surface_card.dart` → `AppSurfaceCard`).

---

## Toasts

- All feedback messages use `showToast(context, message:, type:)` from `lib/src/core/shared/helpers/show_toast.dart`.
- `ToastType`: `success`, `error`, `warning`, `info`. Failures from a cubit → `error`; saved/updated/deleted → `success`; placeholders → `info`; a missed form step → `warning`.
- No `SnackBar`s.

---

## Do / Don't

**Do**

- `AppColors` / `colorScheme` for colour, with the meaning above
- `AppTypography` / `textTheme` for text; tabular figures for numbers
- `AppSpacing`, `AppRadius` for layout
- Shared `App*` widgets, `AppConfirmationDialog` and `showToast`

**Don't**

- Hardcode hex colours, font names, "Rs", padding or radius numbers
- Use green, chilli or saffron decoratively
- Put a photo behind a number
- Add shadows to ordinary cards
- Use `SnackBar` / `ScaffoldMessenger`

For coding rules and architecture boundaries, see **[CLAUDE.md](CLAUDE.md)**.
