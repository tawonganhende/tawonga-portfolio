# Repository guidance

## TDS interface changes

- Before creating or modifying a Tawonga Digital Solutions-owned interface, read `design-system/README.md`, `design-system/brand-guidelines.md`, `design-system/component-guidelines.md` and the current `design-system/tokens.json`. Use the Flutter or Apps Script guide as applicable.
- Reuse approved semantic tokens and shared components; do not add hard-coded colors or duplicate component styles without a documented product-specific reason.
- Do not replace the corporate wordmark or monogram without approved replacement assets.
- Preserve each client-owned website's own corporate identity. TDS tokens do not authorize rebranding client work.
- Treat proposed tokens, dark palette, components and alpha package APIs as unapproved until the design-system approval process records sign-off.
- The v0.2.0 refinement implementation is authorized for central-repository validation only; it remains unreleased and must not be tagged, published, or migrated into consuming applications without final release approval.
- Propose token/component additions in `design-system/tokens.json` under `approval.proposed`, explain rationale/accessibility/product scope, run `tools/test-design-system.ps1`, and get design/platform owner approval before moving an entry to `approval.approved`.
- Generate `design-system/web/tds-tokens.css` and `design-system/flutter/lib/src/tds_tokens.g.dart` with `tools/generate-design-tokens.ps1`; never hand-edit generated outputs.
- Do not migrate or change existing production applications automatically. Keep public URLs, behavior, access control and production data unchanged unless the product owner explicitly scopes a separate migration.

## Validation

- Run `powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\tools\test-design-system.ps1` for token/contrast/generated-output checks.
- Run Flutter format, analyze and package tests for Dart changes where Flutter SDK is available.
- For interface changes, validate keyboard interaction, visible focus, semantics, reduced motion, responsive layout, light/dark contrast and relevant native platform conventions.
