# Changelog

## 0.2.0 — released

### Added

- Explicit selected and unselected `NavigationBar` and `NavigationRail` icon/label colors.
- Public `TdsTextStyles` functional application and metric typography roles.
- Flutter `TdsMetricCard` and `TdsMetricGrid` APIs with text-scale-aware column sizing and long-value wrapping.
- Separate single-series, categorical, sequential, and semantic chart color APIs.
- Web metric-grid and chart-preview styles generated from the shared token source.
- Programmatic light/dark contrast reporting for navigation, status, metric, control, and chart pairs.

### Changed

- Shared interaction target minimum and button minimum height increase from 44 to 48 logical pixels.
- Dark status-container surfaces are less saturated; status foregrounds remain unchanged.
- Legacy generated `chartSeries1..5` aliases remain available but now map to categorical chart colors. Use semantic chart colors only for genuinely meaningful status categories.
- Web typography token sizes are emitted in `rem` so browser root-font enlargement affects text and metric-grid breakpoints.

### Release scope

This release covers the central design-system repository only. It does not publish separate packages or migrate consuming applications. The approved corporate brand primitives, wordmark, and monogram are unchanged.

### Known limitations

Manual accessibility and platform validation remains outstanding, including screen-reader and keyboard/focus checks, enlarged system text, Android device review, and iOS interaction/visual testing. Complete these checks before migrating consuming applications.
