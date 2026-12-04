# Design system — restropulse

This file documents the design conventions in `lib/src/core/theme/`. Consult it before changing UI code. It follows the same layout as the saas `DESIGN.md`; the tokens themselves are restropulse's own.

---

## Theme overview

- **Material 3:** `AppTheme.light` in `lib/src/core/theme/app_theme.dart`, built with `ColorScheme.fromSeed(seedColor: AppColors.primary)` and component themes (buttons, inputs, cards, sheets) set once there.
- **Dark mode:** light only. Avoid scattering raw colours so a dark theme stays possible later.
- **Customization:** global `ThemeData` lives only in `app_theme.dart`. No one-off `ThemeData` overrides in feature widgets.
- **Brand colour:** `AppColors.primary` `#016C49` (deep green), with `primaryStrong` `#047857`.

---

## Color system

All colours are static constants on `AppColors` (`lib/src/core/theme/app_colors.dart`), grouped by meaning:

| Group | Tokens | Use |
|-------|--------|-----|
| Base | `background`, `surface`, `ink`, `primary`, `primaryStrong`, `secondary`, `accent`, `error`, `success` | App chrome and text |
| Mint | `mintSurface`, `mintSoft`, `mintChip`, `mintBright`, `successSurface`, `successStrong` | Positive states, highlights |
| Pulse | `pulseHealthy*`, `pulseModerate*`, `pulseLow*` | The restaurant "pulse" score only |
| Warning | `warning`, `warningStrong`, `warningSurface`, `warningChip`, `warningBorder`, `amber`… | Attention states |
| Money direction | `expenseSurface`, `expenseBorder`, `expenseForeground`, `expenseAccent`… | Expenses and losses |
| Info / channels | `info`, `infoStrong`, `infoSurface`, `danger`, `dangerSurface`, `mutedStatus` | Channels, charts, statuses |
| Neutral | `neutral950` … `neutral50`, `authBackground` | Text, borders, subdued UI |

- Use `AppColors.*` or `Theme.of(context).colorScheme` roles. **Do not** hardcode hex colours in widgets.
- `kNeutral*` are old aliases kept while older widgets migrate. Use `neutral*` in new code.

---

## Typography

- Use `AppTypography.*` or `Theme.of(context).textTheme`.
- Roles follow Material 3: `display*`, `headline*`, `title*`, `body*`, `label*`, plus app-specific `metricLarge` / `metricMedium` / `metricSmall` (numbers), `eyebrow` and `chartLabel`.
- Fonts are bundled: **Plus Jakarta Sans** for display styles, **Inter** for reading text (app default). Reference them through `FontFamily` from `lib/gen/` (flutter_gen), never a string.

---

## Spacing, radius

| Token class | Values | Purpose |
|-------------|--------|---------|
| `AppSpacing` | `space2xs` 4 · `spaceXs` 8 · `spaceSm` 12 · `spaceMd` 16 · `spaceLg` 24 · `spaceXl` 32 · `space2xl` 40 · `space3xl` 48 · `space4xl` 64 · `space5xl` 80 · `space6xl` 96 | Padding and gaps |
| `AppRadius` | `xxs` 4 · `xs` 8 · `sm` 12 · `md` 16 · `lg` 20 · `xl` 24 · `xxl` 32 · `full` 999 | Corner radii (buttons and dialogs use `md`, cards `xl`) |

**Rules**

- No magic numbers for padding or gaps: use `AppSpacing`.
- No `BorderRadius.circular(n)` with a literal: use `AppRadius`.
- Prefer Material 3 tonal elevation over custom shadows; the theme sets `elevation: 0` on the app bar.

---

## Responsive scaling

restropulse does **not** use ScreenUtil (saas does). Sizes are logical pixels from the tokens above. Do not add ScreenUtil to one screen.

---

## Icons

- Icons are SVG files in `assets/svg/`, named through `AppIcons` (`lib/src/core/shared/icons/app_icons.dart`) and drawn with `SvgPicture.asset(AppIcons.x, width:, height:)`.
- Add a new icon by dropping the SVG in `assets/svg/` and adding a constant to `AppIcons`. Do not reference asset paths as strings in widgets.

---

## Component conventions

- Reusable widgets live in `lib/src/core/shared/widgets/`: `AppButton`, `AppCard`, `AppTextFormField`, `AppDivider`, `AppSkeleton`, `AppStateMessage`, `AppSectionHeading`, `AppFeatureHeader`, `AppInfoRow`, `AppConfirmationDialog`, `AppImagePickerBottomSheet`, `AppBottomNavigationBar`, `AppAddFloatingActionButton`, `AppPaginationFooter`, `AppFooter`.
- Use these instead of raw Material equivalents when one exists (a form field is `AppTextFormField`, a divider is `AppDivider`, a confirm step is `AppConfirmationDialog`).
- Feature-only widgets stay in that feature's `presentation/widgets/`. Promote one to `core/shared/widgets/` only once unrelated features reuse it.
- Default style parameters to theme values, not hardcoded colours.
- Widget file names match the widget class (`app_card.dart` → `AppCard`).

---

## Toasts

- All feedback messages use `showToast(context, message:, type:)` from `lib/src/core/shared/helpers/show_toast.dart`. It is the same helper as saas, restyled with restropulse tokens.
- `ToastType` picks the colours and icon: `success` (mint, check), `error` (expense red, warning icon), `warning` (amber), `info` (blue). It shows at the top, for 2 seconds, and a new toast replaces any queued one.
- Failures from a cubit → `error`; saved/updated/deleted → `success`; "coming soon" or placeholders → `info`; a form step the user missed → `warning`.
- No `SnackBar`s: the app theme no longer styles them.

---

## Do / Don't

**Do**

- `AppColors` / `colorScheme` for colour
- `AppTypography` / `textTheme` for text
- `AppSpacing`, `AppRadius` for layout
- Shared `App*` widgets, `AppConfirmationDialog` and `showToast` for consistent UX

**Don't**

- Hardcode hex colours or font family strings in widgets
- Magic padding or radius numbers
- Duplicate theme definitions per screen
- Bypass the tokens for a one-off "quick" UI
- Use `SnackBar` / `ScaffoldMessenger` for feedback

For agent workflows and architecture boundaries, see **[AGENTS.md](AGENTS.md)**.
