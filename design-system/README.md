# TDS Design System

Version **0.1.0**. Brand color primitives and existing wordmark/monogram retention are approved. Semantic mappings, dark appearance, component behavior and scales are implemented as **proposals / alpha** until design-owner review. The portal identifies this maturity and does not change any product page.

## Architecture

- [`tokens.json`](tokens.json) is the framework-independent source. `tokens.schema.json` describes the TDS JSON format. Values are platform-neutral (numbers and names); the generator adds CSS units and Dart types.
- [`web/tds-tokens.css`](web/tds-tokens.css) and [`flutter/lib/src/tds_tokens.g.dart`](flutter/lib/src/tds_tokens.g.dart) are generated; do not edit them directly.
- [`web/tds-components.css`](web/tds-components.css) and [`web/tds-components.js`](web/tds-components.js) provide framework-free browser controls and helpers. They have no package or runtime dependencies and can be embedded in HTML Service.
- [`flutter/`](flutter/) is an internal Flutter package with Material 3 themes and semantic status colors. It uses Flutter SDK APIs only.
- [`gas/`](gas/) contains a no-production-data HTML Service integration example.
- [`index.html`](index.html) is the responsive interactive documentation portal.
- The prior extraction remains preserved in [`design-tokens.json`](design-tokens.json), alongside the source audit docs. The production proposal is kept separately as [`tokens.json`](tokens.json).
- [`CONSUMING.md`](CONSUMING.md) gives another TDS repository version-pinned
  integration instructions for Flutter, web and Apps Script.

## Generate and validate

Requires Windows PowerShell 5.1+; there are no external generator dependencies.

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\tools\generate-design-tokens.ps1
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\tools\test-design-system.ps1
```

The test checks approved brand primitives, required light/dark semantic roles, WCAG 2.2 AA normal-text contrast (4.5:1), non-text control/chart contrast (3:1) and that checked-in generated files match the source. It does not replace full schema validation, Flutter compilation, browser/assistive-technology testing or manual visual review.

## Versioning and approval

Use semantic versioning for the token source, web library and Flutter package together while they share release cadence. `0.x` means breaking changes can happen before 1.0.0. Pin product integrations to an exact released tag/package version; do not float to `main`.

To propose a token/component:

1. Open a focused change describing need, product scope, accessibility and client-identity implications.
2. Add the proposed value and rationale under `approval.proposed`; do not overwrite approved brand primitives.
3. Check contrast and light/dark behavior, run generation/tests and review web, Flutter and Apps Script output.
4. Obtain design-owner and platform-owner approval; update `approval.approved`, maturity docs and version when accepted.
5. Publish a tagged release and migrate product pages only through a separate product change with owner approval.

Client-owned sites retain their own corporate identities. TDS components are not a license to recolor or rebrand a client product.

## Maturity

| Area | Maturity |
|---|---|
| Approved blue/ink/border/surface primitives | Approved by the Phase 2 request |
| Existing wordmark and T favicon retention | Approved; replacement is blocked pending approved assets |
| Semantic light/dark aliases and status pairs | Proposed, implemented in preview; needs contrast/product-owner sign-off |
| Web CSS component set | Implemented alpha; browser/assistive-technology review still required |
| Vanilla JS helpers and Apps Script Promise bridge | Implemented alpha; use only after app-level authorization/reliability review |
| Flutter theme package | Implemented alpha; Flutter SDK unavailable in this environment, so compilation is pending |
| Interactive portal | Implemented; verify in target hosting context |
| Existing product migration | Not started and not automatic |

## Icon recommendation

Use **Material Symbols** as the shared product UI icon vocabulary: Apache License 2.0, available as vector assets for web and as built-in Material `Icons` for Flutter. Pin a selected icon set/commit and keep redistributed license text. Product-specific Apple interaction icons may use Cupertino controls where native convention requires them; do not substitute a different icon style for brand/product actions. Do not copy the repository’s church social/podcast icon set into the product UI by default.

- Google Material Design Icons repository and license: <https://github.com/google/material-design-icons>
- Flutter Material icons API: <https://api.flutter.dev/flutter/material/Icons-class.html>

## Quality and accessibility

See [`component-guidelines.md`](component-guidelines.md), [`brand-guidelines.md`](brand-guidelines.md), and the portal's accessibility section. Key requirements: semantic labels, visible keyboard focus, non-color status cues, reduced-motion support, system text scaling, native keyboard/navigation behavior and contrast validation for charts, tables, disabled states and status messages.

## History

| Version | Status | Change |
|---|---|---|
| 0.1.0 | Alpha / proposed semantic system | Initial production token source, generated adapters, components, Flutter theme, Apps Script example and portal. Original extraction remains unchanged as historical evidence. |
