# TDS Brand Guidelines

## Scope and evidence

This document records the current TDS portfolio/site identity found in `index.html`, `css/studio.css`, the Learning and Business Solutions pages, and the shared favicon. It does not treat the older Hesed/Church site or isolated demonstrations as TDS-wide standards. Values called **Existing** are present in source; **Proposed** items are recommendations for future products, not changes already made to the website.

The current site uses a deliberately light, editorial visual language: deep blue branding, pale blue-gray sections, Georgia-style display typography, restrained borders, pill actions and generously spaced layouts. There is no implemented light/dark theme switch or dark color scheme in the current TDS pages.

## Existing brand colors

| Role | HEX | Use observed in source |
|---|---|---|
| Primary blue | `#123F8C` | Main brand/action color, eyebrow labels, links, header metadata, primary button base |
| Deep blue | `#0D2F73` | Headings, high-emphasis text and primary-button hover |
| Blue accent | `#2F6FD3` | Emphasized/italic heading text and gradient highlight |
| Pale blue highlight | `#B7D0FF` | Light text accent on dark CTA/footer surfaces |
| Ink | `#172033` | Primary body and card text |
| Secondary text | `#667085` | Supporting copy |
| Supporting text | `#475467` | Hero and body copy |
| Navigation text | `#344054` | Navigation labels and form labels |
| Border | `#D9E2F2` | Dividers, card outlines and control borders |
| Paper | `#FFFFFF` | Main page and card background |
| Soft surface | `#EEF3FB` | Quiet panels and soft backgrounds |
| Section surface | `#FBFCFF` | Services section |
| Light section | `#F8FAFF` | Card and gradient endpoint |
| Light blue-gray | `#F5F8FE` | Engineering demo section |
| Deep surface | `#091F4B` | Hero decoration and dark gradient endpoint |
| Footer deep blue | `#071A40` | Footer gradient start |

Observed gradients include the primary gradient `#123F8C` → `#2F6FD3`, the soft gradient `#FFFFFF` → `#EEF4FF`, the page hero gradient `#FFFFFF` → `#EEF3FB` → `#E2EBFB`, and the dark gradient `#091F4B` → `#123F8C`. These are surface treatments, not additional independent brand colors.

The `studio.css` custom properties (`--blue`, `--blue-dark`, `--ink`, `--muted`, `--line`, `--paper`, `--soft`) are the closest thing to a current source token set. Several frequently used colors remain literal values in rules rather than aliases.

### Status colors found in applications

These are component-specific existing values, not a standardized TDS status palette:

| State | Existing color | Source context |
|---|---|---|
| Success | `#087443` | Assessment status, save indicator and submission confirmation |
| Error | `#B42318` | Assessment status and failed save indicator |
| Warning / alert | `#FB8B23` | Older dashboard/calendar highlights; no matching semantic warning token in the current TDS site |
| Error (legacy template) | `#DD4043` on `#FFD1D2` | Hesed style-guide alert component |
| Success (legacy template) | `#637533` on `#C8E675` | Hesed style-guide alert component |
| Info (legacy template) | `#387FB2` on `#D5EBFB` | Hesed style-guide alert component |
| Notice (legacy template) | `#827217` on `#FFF099` | Hesed style-guide alert component |

The older alert colors should not be read as the TDS product status standard. Establish one semantic palette and contrast-check it before reuse.

## Typography

**Existing current TDS site**

- Display/headings: `Georgia, "Times New Roman", serif`, regular weight (`400`), often with tight tracking and selective italic blue emphasis.
- UI/body: `Arial, sans-serif`; body baseline is `15px` with `1.6` line-height.
- Eyebrows and metadata: generally `10px`, bold (`700`), uppercase, letter-spaced (`.16em` to `.20em`).
- Navigation: `12px`; cards/supporting descriptions: commonly `12–14px`; hero lead: `16px`.
- Main hero heading: responsive `clamp(58px, 8vw, 112px)`, reduced to `54px` at the smallest breakpoint.
- Section headings: `clamp(42px, 5.5vw, 75px)`.
- Current portfolio headings use regular serif weight; body labels and actions use bold sans weights.
- No local font files were found. The current TDS stylesheet uses system font stacks and does not load a webfont.

**Legacy and isolated differences**

- `css/base.css` imports Montserrat, Open Sans and Lora for the older Hesed template.
- `css/storefront.css` declares Playfair Display and DM Sans in its separate storefront palette.
- The latter are not the current TDS typography standard; declarations alone do not establish that font files are bundled.

## Light and dark appearance

- **Existing:** Current TDS portfolio, Learning and Business Solutions pages are light-mode only. The site has no `prefers-color-scheme` or theme-switch implementation in those styles.
- **Existing dark surfaces:** Deep-blue CTA/footer regions are components inside the light theme, not a dark-mode scheme.
- **Proposed:** If products require dark mode, add a separate semantic dark palette (surface, elevated surface, text, muted text, border, primary and status roles), test both themes for contrast, and let the operating-system theme be the default where appropriate. Do not assume the dark blue footer colors are a complete dark palette.

## Buttons and interaction states

**Existing**

- Primary action: bold, compact sans label, `11px`, `48px` minimum height, `22px` horizontal padding, pill radius (`999px`), white label and blue gradient fill.
- Primary hover changes to a darker blue gradient (`#0D2F73` → `#245BB3`).
- Outline action: 1px primary-blue border and blue label on the current surface.
- Light action on the dark CTA: 1px `#B7D0FF` border and white text; hover inverts to white background and deep-blue text.
- Header CTA is generally a text action in blue rather than a filled button.
- Text links use blue text and a bottom border/underline treatment.
- Some product-specific controls add explicit `:focus-visible` states, but the main site’s primary/outline buttons do not define a consistent, explicit keyboard focus treatment.

**Proposed**

- Standardize enabled, hover, pressed, keyboard-focus, disabled and loading states across products. Preserve a clear focus indicator independent of color; never use hover as the only feedback.
- Use platform-appropriate feedback in native apps rather than copying web hover states literally.

## Cards, surfaces and shadows

**Existing**

- Service cards: 1px `#D9E2F2` border, pale/white gradient, `20px` radius.
- Featured service cards: stronger blue border (`#8EAFE7`), pale blue gradient and `0 14px 35px rgba(18,63,140,.08)` shadow.
- Profile panel: `20px` radius with `0 8px 25px rgba(18,63,140,.08)` shadow.
- Portfolio media: `20px` radius and `0 18px 45px rgba(18,63,140,.12)` shadow.
- Snapshot panel: soft surface and `20px` radius.
- Benefits cards: `18px` radius with a 3px blue top edge.
- Assessment/auth cards use smaller radii (typically `14px`); these are application-specific, not a single site-wide card rule.

**Proposed**

- Define a compact, role-based elevation scale and a small set of radii for mobile and web; reserve larger soft shadows for prominent media/overlays, not every data card.

## Layout and responsive behavior

**Existing**

- Main content widths cluster around `1050–1200px`; large sections use responsive horizontal padding such as `clamp(22px, 9vw, 135px)`.
- Common spacing is expressed as literal values and `clamp()` rather than a shared spacing scale: section vertical padding is commonly `120px`, reduced to `80px` at tablet sizes; service-grid gaps are `20px`.
- The sticky header is at least `82px` high; page scroll offset is `82px`.
- Main responsive breakpoints are `800px`, `600px` and `480px`. At narrower widths, multi-column sections collapse to two columns or one, navigation wraps/scrolls, and action buttons can become full-width.
- Product pages also use content max widths, clamped gutters and breakpoint-specific layouts, but not every CSS module has exactly the same breakpoints.

**Proposed**

- Name shared spacing and breakpoint tokens for future implementations. Treat the current pixel/clamp values as reference measurements rather than a prescribed scale.

## Inconsistencies and missing standards

1. The current TDS site has a small set of CSS variables, while many colors, radii, shadows and spacing values are hard-coded.
2. The same selectors and tokens are redefined across later portions of `studio.css`; its final rounded-card and gradient rules override earlier flat styles. Consolidation is a future maintenance task, not part of this documentation change.
3. Different products use different radii, input conventions and focus states; the current site has no shared component contract for them.
4. Status colors are local to apps and the old template, and there is no single warning token.
5. There is no TDS-wide dark mode, spacing scale, elevation scale, button-state matrix or explicit icon standard.
6. The current site’s wordmark is HTML text, while the repository also contains legacy logo files and multiple favicon sets. Their identities/usages are not interchangeable.
7. `site.webmanifest` uses white theme/background colors while current pages declare `#123F8C` as the browser theme color.
8. The older `css/main.css`/`css/base.css` Hesed template uses a different navy/orange palette and different font families. Keep it outside the current TDS system.
9. `css/storefront.css` contains a separate rose/gold palette and later blue overrides. It is an isolated product/demo stylesheet, not the current shared brand source.

## Recommended next standards (proposed)

- Use the extracted blue, paper, ink, muted and border roles as the cross-product starting point.
- Define semantic aliases (`primary`, `onPrimary`, `surface`, `onSurface`, `outline`, `success`, `warning`, `error`) instead of requiring product code to use raw hex values.
- Define font roles, spacing, radii, elevations, focus indicators, input states and status colors centrally before implementing the products.
- Keep each product recognizable as a TDS product through common brand color, typography roles and basic component geometry while allowing product-specific accent illustrations and workflows.
