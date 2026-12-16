# Sanar Style

> [!NOTE]
> **Repository Mirrors**
>
> - **git.nuros.org** ([sanarde/style](https://git.nuros.org/sanarde/style)): primary, self-hosted Forgejo instance, accounts restricted to the core team.
> - **GitHub** ([sanarde/style](https://github.com/sanarde/style)): mirror for external contributors. Issues and Pull Requests opened here are welcome and are reviewed and processed by the core team.

## About

Shared Material You theme, icon font and base QML components for SanarDE applications.

## Dependencies

- Qt 6.8 or newer (Core, Gui, Quick, DBus)
- CMake 3.21 or newer
- A C++20 compiler

Optional at run time:

- Sanar Seurat (`seuratd`), for system colors

## Build

```
cmake -S . -B build -G Ninja
cmake --build build
cmake --install build --prefix <prefix>
```

The install step puts the library in `<prefix>/lib`, the headers in `<prefix>/include/sanar-style`, the CMake package in `<prefix>/lib/cmake/SanarStyle` and the QML module in `<prefix>/lib/qt6/qml/Sanar/Style`. Use `-DSANAR_STYLE_QMLDIR=<path>`, relative to the prefix, to change the QML module location. When the prefix is not a system one, set `QML_IMPORT_PATH=<prefix>/lib/qt6/qml` when running applications that use the module.

## Usage

In CMake:

```
find_package(SanarStyle REQUIRED)
target_link_libraries(app PRIVATE SanarStyle::sanar-style)
```

In the application entry point, after creating the `QGuiApplication`:

```
#include <Style.h>

SanarStyle::init();
```

`SanarStyle::init()` loads the bundled fonts and sets the application font. In QML:

```
import Sanar.Style
```

The module provides the `Theme`, `Icons` and `Type` (typography tokens) singletons and the `Icon`, `IconButton`, `Button`, `ConnectedButtonGroup`, `GroupedList`, `GroupedListRow`, `CompactNavigationBar`, `FabMenu`, `WavyProgress`, `LargeTopAppBar`, `Avatar`, `WindowControls` and `EmptyState` components. Interactive components share `Pressable`, which morphs the corner radii to 12 and scales the item to 0.95 while pressed, using spring animations.

## Colors

When `seuratd` is running on the session bus (`org.nuros.sanar.seurat`), `Theme` uses its color scheme and follows changes without a restart. Without the daemon, `Theme` uses a palette in the light or dark variant that matches the system.

## Palettes

Built-in palettes are in `resources/palettes`. Additional palettes are read from `$XDG_DATA_HOME/sanar/palettes/*.json` (usually `~/.local/share/sanar/palettes`). A file with the id of a built-in palette replaces it. Files with a missing or invalid color are ignored.

A palette file has an `id`, a `name` (a string or an object keyed by language code with an `en` fallback) and two color tables, `light` and `dark`. Each table must contain all keys listed in `resources/palettes/10-teal.json`, with colors written as `#RRGGBB`. The keys `secondary`, `onSecondary` and `onTertiary` are optional; when missing they default to `onSecondaryContainer`, `secondaryContainer` and `tertiaryContainer`.

## Acknowledgments

- [Roboto Flex](https://github.com/TypeNetwork/Roboto-Flex), SIL Open Font License 1.1
- [Material Symbols](https://github.com/google/material-design-icons), Apache License 2.0

Font files and license texts are in `resources/fonts`. The icon font is a subset; to change the icon set, edit `tools/icon-names.txt` and run `tools/subset-icons.sh` with the full font and codepoints file.

## Links

- [CONTRIBUTING.md](CONTRIBUTING.md)

## License

GNU General Public License v3.0. See [LICENSE](LICENSE).
