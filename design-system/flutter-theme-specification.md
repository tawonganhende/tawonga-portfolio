# Flutter Theme Specification

## Status

The values under **Existing website identity** are extracted from the current TDS site. The Material 3 mapping and native-app interaction guidance below are **proposed** implementation guidance; no Flutter app or Flutter theme is defined in this repository.

## Existing website identity to carry forward

- Primary `#123F8C`, deep blue `#0D2F73`, accent `#2F6FD3`, pale highlight `#B7D0FF`.
- Main surface `#FFFFFF`, soft surface `#EEF3FB`, border `#D9E2F2`.
- Text `#172033`, supporting text `#667085` / `#475467`.
- Editorial display role: Georgia/Times-like serif; UI/body role: Arial-like sans serif.
- Pill actions and moderately rounded cards; light surfaces with restrained blue-tinted shadows.
- No existing website dark-mode palette. The deep blue CTA and footer do not define one.

Use the shared `design-tokens.json` as the extraction reference. Avoid implementing web-specific gradients, hover behavior or literal pixel dimensions as though they were Flutter requirements.

## Proposed Material 3 translation

Use Material 3 `ColorScheme` roles rather than sprinkling web hex values across widgets. The following mapping is a starting point, not an already existing Flutter contract:

| Material role | Proposed TDS mapping | Guidance |
|---|---|---|
| `primary` | `#123F8C` | Main filled actions and selected navigation |
| `onPrimary` | `#FFFFFF` | Content on primary |
| `primaryContainer` | `#EEF3FB` | Soft selected/brand surfaces |
| `onPrimaryContainer` | `#0D2F73` | Content on primary container |
| `secondary` | `#2F6FD3` | Supporting brand emphasis |
| `onSecondary` | `#FFFFFF` | Verify contrast for actual use |
| `tertiary` | `#B7D0FF` | Use sparingly on dark surfaces; not a general text color on white |
| `surface` | `#FFFFFF` | App pages, sheets and cards |
| `onSurface` | `#172033` | Primary text |
| `onSurfaceVariant` | `#667085` | Secondary labels; verify contrast at small sizes |
| `outline` | `#D9E2F2` | Dividers and control outlines |
| `error` | `#B42318` | Existing assessment application error |
| `surfaceContainerLow` | `#F8FAFF` | Optional quiet card grouping |

Material 3 generates related roles (including containers and inverse roles) from a seed. Review and override generated tones where needed so the final theme retains TDS identity and passes contrast checks. In particular, do not use low-contrast pale blue as small text on white.

### Typography roles

- Define a readable sans `TextTheme` for app navigation, forms, lists, tables and body content. On native platforms, use a platform-supported system sans fallback rather than assuming Arial is installed.
- Use a serif display face only where the editorial brand treatment is appropriate (marketing, onboarding, empty-state headings). Android/iOS font fallback differs from desktop Georgia; verify actual rendering on both.
- Do not force serif typography into dense business workflows, data tables or small controls. Maintain platform-native text scaling and support large accessibility text.
- Translate the web’s heading size clamps into responsive Flutter text styles and constraints; the CSS `clamp()` values are not fixed mobile point sizes.

## Proposed component mapping

- **Primary action:** Material 3 filled button with TDS primary color, clear label, accessible minimum tap target and native pressed/focus feedback. Rounded shape may echo the website pill, but maintain platform-consistent insets and heights.
- **Secondary action:** outlined or text button; do not rely on border color alone to convey its state.
- **Cards:** Material 3 surface/container with subtle outline. Keep the 14–20px website radius as visual reference; choose a small documented radius set that works with Material components.
- **Forms:** use Material `InputDecorationTheme` for label, hint, filled surface, border, error text and focus state. Use platform keyboard types, autofill, capitalization, secure entry and validation behavior.
- **Navigation:** use Material navigation components when they fit the information architecture; do not force a website header or sticky desktop navigation into native screens.
- **Status:** map validation messages to semantic error/success feedback; add warning/info roles only after defining approved tokens. Pair color with text and/or icon.

## Preserve native Android and iOS interactions

- Use Material defaults on Android and Cupertino conventions where the product/platform calls for them on iOS; do not emulate web pointer hover.
- Preserve native route transitions, iOS edge-swipe back, Android system back, system bars, safe areas, orientation behavior and platform dialogs.
- Keep system keyboard, selection handles, text editing menus, autofill and input accessory behavior native. Avoid custom controls where a standard platform widget suffices.
- Respect system text scaling, reduced-motion settings, touch-target requirements, accessibility semantics and screen-reader ordering.
- Use platform-appropriate haptics only for meaningful actions and make them nonessential to understanding the result.
- Provide visible state for pressed, focused, disabled, loading, success and error conditions; do not make color the only status cue.

## Light/dark mode

There is no current website dark-mode implementation to reproduce. **Proposed:** establish a separately reviewed dark `ColorScheme` before shipping a dark Flutter theme. Derive and test surface/text/on-color pairs for contrast; do not simply invert colors or reuse `#091F4B` as every dark surface. Follow system theme by default if the product supports both.

## Validation checklist for a Flutter implementation

1. Test the chosen `ColorScheme` and typography on representative Android and iOS devices.
2. Check contrast for small secondary labels, disabled controls and every status state.
3. Test large text, screen readers, keyboard navigation, focus visibility and minimum touch targets.
4. Verify native back gestures, keyboards, dialogs, safe areas and system theme behavior.
5. Keep product-specific screen styles in the app, while referencing shared token roles rather than copying CSS literal values.
