# mobile-system-design-kit

The look every app of ours shares, one UI version per platform. An app adds it as a submodule and brings its own colours and font.

```text
app ──▶ system_design ──▶ system_design_theme ──▶ system_design_core
 ├────▶ system_design_charts ──▶ system_design_theme      (only with charts)
 └────▶ system_design_media ──▶ system_design             (only with videos)
```

| Folder | State |
|---|---|
| `flutter/packages/` | The one version: `SDButton`, `SDCard`, `SDSheet`, … |
| `flutter/legacy/` | `v2`, `v3`, `v5`, frozen; each goes when its app has moved |
| `jetpack_compose/`, `swiftui/`, `react_native/` | Not started; same component names |

## Flutter packages

| Package | Holds | Declared by |
|---|---|---|
| `system_design` | Every component; re-exports theme and core | Every app |
| `system_design_theme` | `SDTheme`, `SDTextStyle`, `SDDimension`, `SDMotion`, `SDLook` | Add-ons |
| `system_design_core` | `SDLogger`, `SDId`, `SDBootstrap`, `SDFreshInstall`: no look | Data code, through `common.dart` |
| `system_design_charts` | `SDBarChart`, `SDDonutChart` | An app with charts |
| `system_design_media` | `SDPreviewMedia`, `SDVideoPlaceholder` | An app with videos |
| `system_design_gallery` | An app that shows every component | Nobody |

## Add it to a Flutter app

| Step | Do |
|---|---|
| 1 | `git submodule add -b main <this repo> packages/mobile-system-design-kit` |
| 2 | Pin Flutter to the version in `flutter/.fvmrc` |
| 3 | Import `package:material_ui/material_ui.dart`, never `flutter/material.dart`: their themes do not mix |
| 4 | Register an `SDTheme` per brightness, and an `SDLook` |

```yaml
dependencies:
  system_design:
    path: packages/mobile-system-design-kit/flutter/packages/system_design
```

```dart
import 'package:system_design/system_design.dart';

ThemeData(extensions: <ThemeExtension<dynamic>>[
  myTheme,
  SDLook(SDLook.detect(isIos: Platform.isIOS, osVersion: Platform.operatingSystemVersion)),
]);
```

Set `ColorScheme.primary` and `onPrimary` too: platform controls read them.

## Commands

| Command | Does |
|---|---|
| `make test` | Analyze and test every package, check the docs |
| `make goldens` | Redraw the approved images in `system_design_gallery/test/goldens/` |
| `make gallery` | Run the gallery on a device |

## Read next

| Doc | When |
|---|---|
| [docs/rules/COMPONENTS.md](docs/rules/COMPONENTS.md) | Adding or changing a component |
| [docs/guides/RESPONSIVE.md](docs/guides/RESPONSIVE.md) | Making an app fit a tablet |

An app that has not moved follows the `legacy` branch, which keeps the old layout and docs.
