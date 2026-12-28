# Flutter Theme Specification

## Status

The values under **Existing website identity** are extracted from the current TDS site. The shared Material 3 implementation is a **v0.2.0 candidate**: it is implemented in `design-system/flutter/` for validation, but remains unreleased and must not be used to migrate consuming apps until final release approval.

## Existing website identity to carry forward

- Primary `#123F8C`, deep blue `#0D2F73`, accent `#2F6FD3`, pale highlight `#B7D0FF`.
- Main surface `#FFFFFF`, soft surface `#EEF3FB`, border `#D9E2F2`.
- Text `#172033`, supporting text `#667085` / `#475467`.
- Editorial display role: Georgia/Times-like serif; UI/body role: Arial-like sans serif.
- Pill actions and moderately rounded cards; light surfaces with restrained blue-tinted shadows.
- No existing website dark-mode palette. The deep blue CTA and footer do not define one.

Use the shared `design-tokens.json` as the extraction reference. Avoid implementing web-specific gradients, hover behavior or literal pixel dimensions as though they were Flutter requirements.

## Candidate Material 3 translation

Use Material 3 `ColorScheme` roles rather than sprinkling web HEX values across widgets. The candidate package implements these semantic mappings:

| Material role | Light | Dark | Guidance |
|---|---|---|---|
| `primary` | `#123F8C` | `#8FB7F7` | Main filled actions |
| `onPrimary` | `#FFFFFF` | `#0A2E66` | Content on primary |
| `primaryContainer` | `#EEF3FB` | `#1849A9` | Soft selected/brand surfaces |
| `onPrimaryContainer` | `#0D2F73` | `#EAF2FF` | Content on primary container |
| `secondary` | `#2F6FD3` | `#84ADFF` | Supporting brand emphasis |
| `onSecondary` | `#FFFFFF` | `#0A2E66` | Content on secondary |
| `tertiary` | `#2F6FD3` | `#B7D0FF` | Accent emphasis; not pale text on white |
| `surface` | `#FFFFFF` | `#101828` | App pages, sheets and cards |
| `onSurface` | `#172033` | `#F2F4F7` | Primary text |
| `onSurfaceVariant` | `#667085` | `#D0D5DD` | Secondary labels |
| `outline` | `#667085` | `#98A2B3` | Control outlines |
| `error` | `#B42318` | `#FDA29B` | Error feedback |
| `surfaceContainerLow` | `#F8FAFF` | `#1D2939` | Quiet card grouping |

The package explicitly configures TDS Material 3 roles rather than relying on generated seed tones. Contrast checks cover the actual semantic pairs.

The candidate defines explicit selected/unselected icon and label colors for both `NavigationBar` and `NavigationRail`. Selected icons are contrasted against the indicator; selected labels and both unselected states are contrasted against the navigation surface. Use the shared theme rather than setting navigation item colors locally.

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
- **Status:** use `TdsStatusColors` for semantic feedback; pair color with text and/or icon.

### Functional application typography

Use the public `TdsTextStyles` API for application page, section, card, metric-value and metric-label styles. Corporate editorial styles remain serif; the functional API intentionally leaves Flutter's platform font fallback intact and inherits system text scaling.

### Metric dashboards

The v0.2.0 candidate exposes `TdsMetricCard` and `TdsMetricGrid`. Cards use shared 20px padding, 14px radius, subtle border and zero elevation. Values receive the stronger hierarchy; labels and supporting information stay neutral unless the data carries real status meaning.

The grid calculates columns from the width actually passed by its parent, uses a 208 logical-pixel minimum card width, 16px gap and four-column maximum, and scales its minimum width using the system text scaler. It wraps long values rather than truncating them. Place it in the `Expanded` content area after any `NavigationRail` and page gutters; avoid product-local grid overrides.

### Charts

Use `TdsChartColors.singleSeries(context)` for one stable time series, `categorical(context)` for distinct categories, `sequential(context)` from low to high, and `semantic(context, kind)` only for genuinely meaningful status categories. `TdsChartColors.background(context)` gives the active chart surface. Include accessible descriptions, visible values and units, and non-color distinctions for series.

## Preserve native Android and iOS interactions

- Use Material defaults on Android and Cupertino conventions where the product/platform calls for them on iOS; do not emulate web pointer hover.
- Preserve native route transitions, iOS edge-swipe back, Android system back, system bars, safe areas, orientation behavior and platform dialogs.
- Keep scrollable content view-inset-aware so the last item remains reachable above bottom navigation and system gesture areas. Use `SafeArea` or equivalent layout, and consider `NavigationBar(maintainBottomViewPadding: true)` when preserving system bottom padding.
- Keep system keyboard, selection handles, text editing menus, autofill and input accessory behavior native. Avoid custom controls where a standard platform widget suffices.
- Respect system text scaling, reduced-motion settings, touch-target requirements, accessibility semantics and screen-reader ordering.
- Use platform-appropriate haptics only for meaningful actions and make them nonessential to understanding the result.
- Provide visible state for pressed, focused, disabled, loading, success and error conditions; do not make color the only status cue.

## Light/dark mode

There is no current website dark-mode implementation to reproduce. The v0.2.0 candidate provides a separately defined dark `ColorScheme` and semantic roles; it is not derived from the corporate footer gradient. Derive and test surface/text/on-color pairs for contrast; do not simply invert colors or reuse `#091F4B` as every dark surface. Follow system theme by default if the product supports both.

## Validation checklist for a Flutter implementation

1. Test the chosen `ColorScheme` and typography on representative Android and iOS devices.
2. Check contrast for small secondary labels, disabled controls and every status state.
3. Test large text, screen readers, keyboard navigation, focus visibility and minimum touch targets.
4. Verify native back gestures, keyboards, dialogs, safe areas and system theme behavior.
5. Keep product-specific screen styles in the app, while referencing shared token roles rather than copying CSS literal values.

Run `tools/test-design-system.ps1` from the repository root for token-level contrast and generated-file checks, and `flutter test` from `design-system/flutter` for resolved navigation styles and responsive metric widgets. These checks do not replace physical-device review, iOS validation, screen-reader checks or keyboard/focus testing.
