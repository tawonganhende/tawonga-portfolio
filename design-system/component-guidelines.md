# Component Guidelines

## Reading this document

**Observed** describes current repository source. **Proposed** describes a reusable design-system standard for TDS Business, SurveyPro, TDS Learning, TDS AI Core and future products; these recommendations do not imply that the website has already implemented them.

## Buttons and links

### Observed

- Main-site button base: inline-flex centered layout, `48px` minimum height, `22px` horizontal padding, `11px` bold sans label and pill radius.
- Primary buttons use the primary blue gradient and darker blue hover gradient.
- Outline buttons use a 1px blue border and blue text.
- Light-on-dark buttons use a pale-blue border and white text.
- Text links use blue text with an underline/bottom-border cue. Navigation and link hover generally shifts toward brand blue.
- Some app controls provide `:focus-visible`; the main site's shared primary/outline actions do not have a consistent explicit focus rule.

### Proposed

**Status: v0.2.0 implementation candidate; unreleased and not approved for product migration.**

| Variant | Web | Flutter | State guidance |
|---|---|---|---|
| Primary | `.tds-button--primary` | `FilledButton` in `TdsTheme` | Brand fill; use for the main action only |
| Secondary | `.tds-button--secondary` | `TdsButtonStyles.secondary` | Distinct secondary emphasis |
| Outline | `.tds-button--outline` | `OutlinedButton` in `TdsTheme` | Alternative action |
| Text | `.tds-button--text` | `TextButton` in `TdsTheme` | Low-emphasis action with a clear label |
| Destructive | `.tds-button--destructive` | `TdsButtonStyles.destructive(context)` | Error color plus explicit confirmation for irreversible actions |

All variants need default, hover (pointer), pressed, visible focus, disabled and loading states. Web buttons and Flutter theme buttons provide a minimum 48px/logical-pixel target. Flutter preserves platform-native pressed/focus feedback. Disabled text uses an explicit contrast-checked semantic color rather than lowering opacity. `TdsLoadingButton` disables repeat activation and exposes loading state. Do not silently swallow callback errors; render an error message/toast and recovery action.

## Cards and panels

### Observed

- Main service card: 1px border, white/pale-blue gradient, `20px` radius; featured card adds a stronger blue border and subtle blue shadow.
- Portfolio media uses a blue-tinted shadow and scales very slightly on hover.
- Benefits cards use `18px` radius and a blue top border.
- Assessment cards use `14px` radius; the assessment login card uses `18px`.
- Learning/demo frame borders use `8px` radius (reduced to `4px` on compact screens).

### Proposed

Use semantic card variants (standard, emphasized, interactive, data/metric, warning) with documented radius, padding, border and elevation. Keep elevation restrained and ensure interactive cards also expose focus/pressed states.

### Dashboard metric cards

The v0.2.0 candidate provides web `.tds-metric-grid-frame`, `.tds-metric-grid`, `.tds-metric`, `.tds-metric-label` and `.tds-metric-value` styles, plus Flutter `TdsMetricCard` and `TdsMetricGrid`. The Flutter grid uses its actual parent constraints (so a `NavigationRail` and page gutters reduce available width), a 208 logical-pixel minimum card width, 16px gap and four-column cap. It expands that minimum with the system text scaler, wraps long values and reflows instead of clipping. Web container thresholds use rem units so enlarged root text changes the column breakpoints; place the grid in a width-constrained container.

Use primary text color and the dedicated 32px bold metric value role for figures, secondary text for labels, and neutral supporting colors unless a real status meaning is conveyed. Metric cards use a white/dark raised surface, subtle border, 14px radius and no elevation. Use semantic labels and include units for quantities.

### Functional application typography

The candidate exposes `TdsTextStyles.applicationPageTitle(context)`, `applicationSectionTitle(context)`, `applicationCardTitle(context)`, `metricValue(context)` and `metricLabel(context)`. These styles use the shared roles and active theme foreground while retaining native Flutter font fallback and text scaling. Use serif display roles for corporate editorial content only; use these explicit sans roles for application workflows. Web roles are generated from the same token source and use rem sizing.

## Form controls

### Observed

- The marketing home page does not define a reusable form-control theme.
- Assessment forms set controls to `44px` minimum height, `8px 10px` padding, 1px `#CBD5E1` border, `8px` radius, white background and inherited typography. Labels are typically `12px`, bold, with a `6px` grid gap.
- Assessment textareas use `10px` padding; question textareas have a `100px` minimum height.
- The old Hesed base stylesheet styles legacy text inputs/textarea with Open Sans and a bottom-border treatment.
- Product CSS differs; these examples are not yet one common system.

### Proposed

**Status: native HTML controls/CSS and Material theme defaults are implemented in the v0.2.0 candidate; release approval is pending.** Text, search, select, date, checkbox and radio samples are in the portal. Do not replace native date pickers, keyboard types, selection or autofill with imitations.

Specify default, hover, focus, invalid, disabled and read-only states. Keep a visible label (not placeholder-only), associate help and error IDs with `aria-describedby`, mark invalid controls, and state how to correct the error. Do not make required/invalid state color-only. `setFieldError` and `clearFieldError` maintain the error relationship in web.

## Loading and transitions

### Observed

- Learning, SurveyPro, assessment workspace and embedded demo areas use a 24–26px circular spinner with a 3px border; the top border is blue; rotation is `0.8s linear infinite`.
- Several app styles disable spinner animation for `prefers-reduced-motion: reduce`.
- Portfolio imagery uses a `0.4s` transform/filter transition. Some links and controls transition over approximately `0.2s`.
- The older Hesed template includes a three-dot jumping preloader (`1.2s`) and fade-related animations; this is legacy, not the current TDS loader.

### Proposed

**Status: web spinner/skeleton/progress styles and Flutter loading button are implemented in the v0.2.0 candidate; product-specific async orchestration remains application-owned.** Use indeterminate progress only when duration is unknown; show determinate progress when measurable. Announce loading, prevent duplicate submissions, provide a recovery path and respect reduced motion.

## Success, warning and error

### Observed

- Assessment success uses `#087443`; assessment error uses `#B42318`.
- Assessment UI uses both text status and save/submission feedback.
- The older Hesed template has separate error, success, info and notice alert classes with legacy colors.
- `#FB8B23` appears in the older event dashboard as an alert/calendar highlight, but no current shared warning state token was found.

### Proposed

**Status: semantic foreground/container pairs and web/Flutter status presentation are implemented in alpha; semantic colors are proposed pending approval.** Pair each state with a text label/icon and action where needed. Field errors persist until corrected; important operational failures use persistent notices; routine success may use a dismissible, time-limited toast. Do not treat legacy template colors as approved TDS status colors.

## Charts and quantitative data

Chart palette APIs are generated from `tokens.json`; do not define app-local palettes:

- **Single series:** `TdsChartColors.singleSeries(context)` / `--tds-chart-single-series`. Keep one color stable for a single metric over time.
- **Categorical:** `TdsChartColors.categorical(context)` / `--tds-chart-categorical-1` through `-5` for distinct unrelated categories.
- **Sequential:** `TdsChartColors.sequential(context)` / `--tds-chart-sequential-1` through `-5` in low-to-high order for magnitude.
- **Semantic:** `TdsChartColors.semantic(context, TdsChartSemanticKind...)` / `--tds-chart-semantic-*` only when values genuinely represent success, warning, error, information or neutral data. Do not color neutral support green.

The old `chartSeries1..5` public aliases remain generated for compatibility but now resolve to categorical colors; use the palette matching data meaning. Chart marks require at least 3:1 contrast against the chart surface, text/labels 4.5:1, and an accessible chart description, visible units and values. Distinguish series with labels, line styles, shapes or patterns in addition to color.

## Tables, search and pagination

**Status: web examples are implemented in the v0.2.0 candidate.** Use real `<table>`, caption, scoped headers, sortable buttons and an `aria-sort` value. Search announces the matching row count; pagination exposes current page and disables unavailable directions. Use a mobile overflow container rather than hiding essential columns. Preserve sort/filter state when practical and provide an explicit no-results state. Native data grids or Flutter table components should use equivalent accessible semantics.

## Tabs and navigation

**Status: web tabs are implemented in the v0.2.0 candidate; product navigation remains app-owned.** Tabs expose tablist/tab/tabpanel, selected state, keyboard arrow/Home/End movement and panel visibility. Use route/navigation controls for destinations; tabs switch related content within the same context. Mobile and iOS navigation should follow platform conventions rather than copying a desktop web header.

## Dialogs, confirmations and notifications

**Status: web native `<dialog>`, confirmation helper, dismissible toast and persistent notice implemented; Flutter theme and semantic status banner implemented.** Dialogs require a title, sensible initial focus, Escape/cancel behavior, explicit confirmation for destructive actions, and focus restoration. Prefer native Flutter/platform dialog behavior. Toasts are for brief non-critical feedback; provide a dismiss button and do not put the only copy of important information in an auto-dismissed message. Persistent notices remain until resolved or dismissed.

## Empty, error and recovery states

**Status: web examples and Flutter empty/status widgets are implemented in the v0.2.0 candidate.** State what happened in plain language, whether user data changed, and provide a retry/next step when safe. Never present a failed network operation as success, return mock data in product code, or hide server errors. An empty state should distinguish “no records yet” from “no search matches.”

## File upload

**Status: styled native file control and validation helper implemented; transfer workflow is intentionally not implemented.** Validate file type and size client-side for feedback and repeat validation server-side for security. State allowed types/limits before selection, expose selected file/removal/error state, show upload progress when measurable, and provide recovery. Do not upload files in the documentation portal.

## Guided onboarding and demos

**Status: optional two-step portal demonstration implemented; production product tour API is proposed.** Make tours skippable, keyboard-operable, dismissible, reversible and safe under zoom/small screens. Do not block normal controls or imply that demo data was saved to a production service.

## Save and synchronization

**Status: visual states and demo simulation implemented; backend synchronization remains product-specific.** Distinguish saving, saved with a timestamp, offline/pending and failed. Announce updates to assistive technology, keep retries idempotent where possible, and never announce “saved” until the server confirms persistence.

## v0.2.0 validation status

Token scripts calculate and print contrast for light/dark text, status, metric, chart, and selected/unselected navigation pairs. Focused Flutter tests independently resolve both `NavigationBar` and `NavigationRail` icon/label styles and assert their foreground/background combinations. This does not replace physical-device, screen-reader, keyboard, enlarged-text, or browser checks.

## Icons

**Proposed recommendation:** Material Symbols for web and Flutter UI icons; use Flutter's built-in Material icons where practical and pin the SVG/font asset release for web. The upstream icon repository is Apache-2.0; include its license text if redistributing icon assets. Verify browser and OS availability, avoid runtime CDN/font dependencies, and use Cupertino controls/icons where the iOS convention is meaningful. This is a recommendation, not an approved asset migration.

## Icons and imagery

### Observed

- The current TDS home page uses text arrows and one inline SVG WhatsApp mark; the brand mark in the header is a styled text wordmark.
- No shared third-party icon library is declared in the current TDS pages.
- Repository SVG sets include church/template social, podcast and utility icons; they are legacy content, not a complete TDS product icon system.

### Proposed

Use one consistent icon source per product family, standardize stroke/fill and optical size, and use icons alongside text for important actions/states. Keep decorative icons hidden from assistive technology and provide accessible names for icon-only controls.

## Responsive layout

### Observed

- Main breakpoints: `800px`, `600px` and `480px`.
- Content widths commonly range `1050–1200px`; gutters and headings use `clamp()`.
- Grids reflow from three/six-column desktop arrangements to two columns and then one column.
- CTA groups stack and become full-width on narrow screens in selected sections.

### Proposed

Use content-driven breakpoints rather than copying them uncritically into every app. Set mobile constraints around readable line lengths, data tables, keyboard visibility and touch targets; verify overflow and enlarged text.

## Remaining governance decisions

- Final design/platform-owner approval of candidate dark semantics, status pairs and component APIs before publishing.
- Standard icon family and sizing rules.
- Candidate component adoption and scoped migration plans for each individual product.
- A clear boundary between current TDS styles and legacy/one-off product skins.
