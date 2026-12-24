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

Document default, hover, pressed, keyboard-focus, disabled and loading states for each button kind. Use a visible focus ring, preserve label clarity, and avoid using color changes alone to signal state. Platform adapters should express the same state through native interaction feedback.

## Cards and panels

### Observed

- Main service card: 1px border, white/pale-blue gradient, `20px` radius; featured card adds a stronger blue border and subtle blue shadow.
- Portfolio media uses a blue-tinted shadow and scales very slightly on hover.
- Benefits cards use `18px` radius and a blue top border.
- Assessment cards use `14px` radius; the assessment login card uses `18px`.
- Learning/demo frame borders use `8px` radius (reduced to `4px` on compact screens).

### Proposed

Use semantic card variants (standard, emphasized, interactive, data/metric, warning) with documented radius, padding, border and elevation. Keep elevation restrained and ensure interactive cards also expose focus/pressed states.

## Form controls

### Observed

- The marketing home page does not define a reusable form-control theme.
- Assessment forms set controls to `44px` minimum height, `8px 10px` padding, 1px `#CBD5E1` border, `8px` radius, white background and inherited typography. Labels are typically `12px`, bold, with a `6px` grid gap.
- Assessment textareas use `10px` padding; question textareas have a `100px` minimum height.
- The old Hesed base stylesheet styles legacy text inputs/textarea with Open Sans and a bottom-border treatment.
- Product CSS differs; these examples are not yet one common system.

### Proposed

Standardize text, email, password, numeric, date, select, checkbox, radio and multiline controls. Specify label/hint/help/error text, focus, invalid, disabled, read-only and required states. Keep visible labels (not placeholder-only labels), associate errors accessibly, and make error text explain a correction. Choose platform-native form widgets in mobile products.

## Loading and transitions

### Observed

- Learning, SurveyPro, assessment workspace and embedded demo areas use a 24–26px circular spinner with a 3px border; the top border is blue; rotation is `0.8s linear infinite`.
- Several app styles disable spinner animation for `prefers-reduced-motion: reduce`.
- Portfolio imagery uses a `0.4s` transform/filter transition. Some links and controls transition over approximately `0.2s`.
- The older Hesed template includes a three-dot jumping preloader (`1.2s`) and fade-related animations; this is legacy, not the current TDS loader.

### Proposed

Use a shared indeterminate-progress pattern only when completion time is unknown; show determinate progress when it can be measured. Keep loading text/status exposed to assistive technology, prevent duplicate submissions, provide a recovery path for failed loads, and respect reduced motion.

## Success, warning and error

### Observed

- Assessment success uses `#087443`; assessment error uses `#B42318`.
- Assessment UI uses both text status and save/submission feedback.
- The older Hesed template has separate error, success, info and notice alert classes with legacy colors.
- `#FB8B23` appears in the older event dashboard as an alert/calendar highlight, but no current shared warning state token was found.

### Proposed

Define semantic `success`, `warning`, `error` and `info` foreground/container pairs after contrast testing. Pair each state with a clear label or icon, identify the affected control, and keep messages persistent long enough to act. Do not treat legacy template colors as approved TDS status colors.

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

## Missing system decisions

- Shared spacing, typography-role, elevation and semantic color tokens.
- Approved dark theme.
- Cross-product component state matrix and keyboard focus standard.
- Unified form-control contract.
- Standard icon family and sizing rules.
- A documented warning color and consistent success/error containers.
- A clear boundary between current TDS styles and legacy/one-off product skins.
