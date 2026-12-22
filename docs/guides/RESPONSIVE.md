# Tablet layout

**Every rule here changes nothing at phone width.** If a phone moves by a pixel, something is wrong.

| Your app | Then |
|---|---|
| Runs on iPad (`TARGETED_DEVICE_FAMILY` has `2`) or Android tablets | Read on |
| Phone only | Only step 1 matters, for wide phones |

## 1. Cap the scale

screenutil multiplies every size by window over design, without a limit: a phone design on an iPad is a phone screenshot, enlarged.

```dart
ScreenUtilInit(
  designSize: SDScreenScale.designSize(MediaQuery.sizeOf(context), design),
  splitScreenMode: true,
  builder: …,
)
```

| Rule | Why |
|---|---|
| Use `SDScreenScale`, never a width clamp of your own | `h` and `r` follow the height: in landscape, icons and tap targets shrink |
| Read `MediaQuery`, never `View` | Rotation and Split View must rebuild it |
| Scale fixed framework sizes too | `kToolbarHeight` does not grow with the rest |

## 2. Pages fill, panels stop

```text
iPad 820 wide, menu open
┌──────────┬───────────────────────────────┐
│ Home     │ gutter │ card, fills │ gutter │
│ Bills    │        │             │        │
└──────────┴───────────────────────────────┘
 820 / 5 = 164        820 - 164 = 656
```

| Kind | Rule | Component |
|---|---|---|
| Page | Fills its window, the same gutter as on a phone | `SDScaffold` |
| Page pushed over the tabs | Fills the whole window; no margin for the missing panel | `SDScaffold` |
| Panel: onboarding, paywall, one short form | Has a widest size, centred | `SDPageWidth` |

A widest size on ordinary pages leaves three different gaps, two of them by accident.

## 3. Tabs move to the side

| Window width | Tabs |
|---|---|
| Below `SDBreakpointConstant.compactMaxWidth` | `SDGlassTabBar` |
| From there up | `SDNavPanel` |

```dart
final bool wide = SDBreakpointConstant.of(MediaQuery.sizeOf(context).width).isWide;
```

| Rule | Why |
|---|---|
| Compare raw window points, never `.w` | A scaled limit moves with the design |
| Measure the window, never the device | Split View gives an iPad a phone's width |
| Same tabs, same order, one list of `SDGlassTab` | A tab only a tablet has is a bug |
| The shell holds `expanded` | Closing the menu keeps the tab and its screens |
| Closed, the panel draws nothing | A strip for the button pushes every screen down |
| A tab screen's header starts with `SDNavPanelToggle` | Otherwise a closed menu cannot be opened |
| Lists end with `SDDimension.navClearance` | It gives the bar's room back beside a panel |
| No swipe between tabs on a tablet | It steals drags from charts and rows |

## 4. Grids

Add a column only if its cell stays wider than on a phone, in both directions, with the menu open **and** closed.

## 5. Test it

| Size | Points |
|---|---|
| Phone | 393 × 852 |
| iPad upright | 820 × 1180 |
| iPad on its side | 1180 × 820 |

| Check | Catches |
|---|---|
| At 393, sizes equal the design's | Tablet rules leaking onto phones |
| At both iPad sizes, sizes equal design × `SDScreenScale.maxScale` | The scale cap lost on one axis |
| Open menu is a fifth of the window, closed is 0 | Wrong geometry |
| Content is wider than on a phone in every state | A bad trade for the menu |
| Each tab opens by its label through semantics | A menu VoiceOver cannot reach |
| Close and open again half way: no overflow | Content reflowing while it slides |
| Every tab screen, both iPad sizes, menu open and closed | Ordinary overflows |

## 6. Order of work

| Step | Do |
|---|---|
| 1 | Cap the scale; confirm the phone is identical |
| 2 | Sort every screen into page or panel |
| 3 | Switch bar and panel in the shell |
| 4 | Write the tests above |
| 5 | Look at the simulator, then decide the grids |
