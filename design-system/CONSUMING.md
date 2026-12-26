# Consuming the TDS Design System

This repository is the source of truth for TDS product interfaces.

Repository: `https://github.com/tawonganhende/tawonga-portfolio`
Current documented release: `0.1.0`

Before changing a TDS interface, read:

- `design-system/README.md`
- `design-system/brand-guidelines.md`
- `design-system/component-guidelines.md`
- `design-system/tokens.json`
- `AGENTS.md`

Use [the interactive portal](index.html) for examples and implementation guidance.

## Version pinning

Pin integrations to an immutable Git tag or commit. Do not resolve `main` or
`master` at runtime.

Before the first stable tagged release exists, record the exact commit SHA used
by the application. After publishing a release, replace the SHA with the
corresponding tag.

Release tags use semantic versioning, for example `v0.1.0`. The `0.x` release
line is alpha and may contain breaking changes.

## Flutter

Add this package to the app's `pubspec.yaml`:

```yaml
dependencies:
  tds_design_system:
    git:
      url: https://github.com/tawonganhende/tawonga-portfolio.git
      ref: v0.1.0
      path: design-system/flutter
```

For a temporary development checkout before a release tag exists, replace
`ref: v0.1.0` with the exact reviewed commit SHA.

Install and import:

```powershell
flutter pub get
```

```dart
import 'package:tds_design_system/tds_design_system.dart';

MaterialApp(
  theme: TdsTheme.light,
  darkTheme: TdsTheme.dark,
  themeMode: ThemeMode.system,
  home: const ProductHome(),
);
```

The package provides approved/practical light and dark `ThemeData`, status
colors, controls and shared widgets. Read
[the Flutter specification](flutter-theme-specification.md) before adding
product-specific UI. Keep native Android and iOS navigation, keyboard,
safe-area and platform behaviors.

Do not copy generated Dart values from
`design-system/flutter/lib/src/tds_tokens.g.dart` into the app. Import the
theme package instead.

## Web

Pin and copy the generated CSS or the complete web adapter into the application
release:

- `design-system/web/tds-tokens.css`
- `design-system/web/tds-components.css`
- `design-system/web/tds-components.js`
- `design-system/web/package.json`

Example:

```html
<link rel="stylesheet" href="/vendor/tds/tds-tokens.css">
<link rel="stylesheet" href="/vendor/tds/tds-components.css">
<script src="/vendor/tds/tds-components.js" defer></script>
```

Use the CSS classes and `window.TDSDesignSystem` helpers. The web library has no
React dependency and is compatible with plain HTML/CSS/JavaScript.

React applications may create thin React wrappers, but React must not become
part of the source design-system package or replace the shared CSS/JS contract.

Do not reference floating files from `main` in a deployed application. Vendor
the pinned files or add the repository through a release/subtree process owned
by the application team.

## Google Apps Script

For HTML Service applications, copy these pinned references into the Apps Script
project:

- `design-system/gas/index.html`
- `design-system/gas/Code.gs`
- `design-system/gas/README.md`
- The web token/component assets required by the HTML include

Keep server authorization, validation and data-access logic in the application.
Use `TDSDesignSystem.runAppsScript(...)` for the async bridge and
`TDSDesignSystem.setButtonLoading(...)` for server operations.

See [the Apps Script guide](gas/README.md).

## Agent and repository instructions

Add this instruction to the new application's `AGENTS.md` or equivalent coding
agent configuration:

```markdown
Before creating or modifying a Tawonga Digital Solutions-owned interface,
consult the TDS Design System repository at:

https://github.com/tawonganhende/tawonga-portfolio

Required files:
- design-system/README.md
- design-system/brand-guidelines.md
- design-system/component-guidelines.md
- design-system/tokens.json
- design-system/CONSUMING.md

Pin TDS assets or packages to an approved release/tag or commit SHA.
Do not invent colors, reuse duplicated component styles, or replace the
corporate wordmark/monogram. Preserve client-owned identities. Mark proposed
semantics and components as proposed until their approval process is recorded.
```

Coding agents should also point to this repository through a workspace
reference or pinned Git checkout when tools support local dependencies.

## Governance

- Brand primitives and existing wordmark/monogram: established standards.
- Semantic mappings, dark colors, status pairs and alpha component APIs:
  proposed until approved.
- Client-owned applications keep their own identities.
- Propose changes in the design-system repository, not independently in a
  product repository.
- Run `tools/test-design-system.ps1` after token source changes.
- Regenerate CSS/Dart outputs with
  `tools/generate-design-tokens.ps1`; do not hand-edit generated files.
- Product migration must be a separate reviewed change and must preserve
  public URLs, behavior, access control and data.
