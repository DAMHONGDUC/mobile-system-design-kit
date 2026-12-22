# Component rules

They hold on every platform; paths and names below are Flutter's.

## Does it belong here?

| Question | If not |
|---|---|
| Does every word it shows or reads out come in as a parameter? | Keep it in the app |
| Does it import nothing from an app: no repository, router, domain type? | Keep it in the app, pass a value type here |
| Is there no component that already does this? | Extend that one |
| Does it need no heavy library? | Make it an add-on package |

## One version

| Rule | Detail |
|---|---|
| One look per pattern | Never a second button, card or sheet for one app |
| Apps differ by `SDTheme` alone | Colours and font; no flag named after an app |
| A new option defaults to today's look | Other apps must not change |
| Additive only | Renaming or removing a public name moves every app in the same change |
| History is in git tags | `flutter-1.0.0`, never in a name |

## Names and places

| Thing | Rule | Example |
|---|---|---|
| Component, enum, value type | `SD` + name | `SDButton`, `SDButtonVariant` |
| Function that opens something | `showSD` + name | `showSDSheet` |
| File and folder | Snake case of the class | `buttons/sd_button/sd_button.dart` |
| Export | One line in `system_design.dart` | |

| Folder | Holds |
|---|---|
| `text/` `buttons/` `inputs/` | What is read, pressed, filled in |
| `surfaces/` | What content sits on or beside: cards, rows, icons |
| `navigation/` | The frame of a screen and moving between screens |
| `overlays/` | What opens over a screen |
| `feedback/` | What tells a state: empty, loading, done, failed |

## Values

| Need | Source |
|---|---|
| Colour | `context.sdTheme` |
| Text style | `SDText`, or `SDTextStyle` |
| Named measure | `SDDimension` |
| Raw step | `SDSpacingConstant`: `w` across, `h` down, `r` square, `sp` font |
| Duration, curve, haptic | `SDMotion` |
| Glass or classic | `context.sdLook` |

No component writes a colour, size, font or duration of its own.

## Look and behaviour

| Rule | Detail |
|---|---|
| Flat | No shadow, no elevation; a hairline sets a surface apart |
| The whole cell is the tap target | At least `SDDimension.touchTarget`; an inset is paint only |
| Colour is never the only signal | An icon, a word or a shape says it too |
| Calm motion | Fade, scale or slide; nothing flashes. `SDSkeleton` is the only loop |
| Reduce Motion wins | Durations go through `SDMotion.of` |
| Text from outside has a limit | `maxLines` and an ellipsis; a figure shrinks instead |
| Every control has a label | An icon alone takes one for screen readers |
| Charts read out a summary | `SDChartFrame` hides the marks |

## Core

| Rule | Why |
|---|---|
| `common.dart` stays pure Dart | A `domain/` layer imports it |
| No vendor SDK; an interface instead | An app without that vendor pays nothing |
| Every id comes from `SDId` | A derived id once clashed between users |
| `SDLogger.fatal` is for `SDBootstrap` alone | A caught failure is `error` |

## Code

| Rule | Detail |
|---|---|
| Two looks are one enum | Never two booleans, never a named constructor |
| No `_buildX()` method | Extract a widget; past 80 lines, a `part` file |
| No `=>` for a widget | Pass the widget itself, or write a body with `return`: builders, `build`, getters. `flutter/tool/widget_bodies.sh <folder>` finds them, in an app too |
| Comments | Two lines at most: why, not what |

## Done when

| Check | Where |
|---|---|
| An entry in the gallery, in every state | `system_design_gallery/lib/groups/` |
| A golden image the owner has seen | `make goldens` |
| A test for what it does | `test/` of its package |
| `make test` passes | Repo root |
