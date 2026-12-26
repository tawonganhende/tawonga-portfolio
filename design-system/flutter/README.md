# TDS Flutter Design System

This package provides the alpha Flutter implementation of the Tawonga Digital
Solutions design system.

## Import

Pin the package to a Git tag or commit SHA from the design-system repository:

```yaml
dependencies:
  tds_design_system:
    git:
      url: https://github.com/tawonganhende/tawonga-portfolio.git
      ref: v0.1.0
      path: design-system/flutter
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

## Includes

- Light and dark Material 3 `ThemeData`
- Text, button, input, card, navigation and dialog themes
- Semantic status colors through `ThemeExtension`
- Shared spacing, radius and elevation constants
- Loading button, status banner and empty-state widgets

See [the Flutter theme specification](../flutter-theme-specification.md) and
[cross-repository integration instructions](../CONSUMING.md).

## Requirements

- Dart `>=3.9.0 <4.0.0`
- Flutter `>=3.38.0`

The package has no third-party runtime dependency. Product code remains
responsible for native navigation, safe areas, text scaling, keyboard behavior
and platform-specific interaction conventions.

Semantic mappings and component APIs are proposed alpha APIs until their
approval is recorded in the design-system repository.
