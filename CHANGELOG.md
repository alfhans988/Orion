# Classic Mobile change history

[Home](README.md) · [API reference](Documentation.md) · [Controls](docs/Controls.md) · [Commit history](https://github.com/alfhans988/Orion/commits/classic-mobile/)

These milestones are listed newest first. If you keep a local copy of Orion, [update the library](Documentation.md#booting-the-library) to pick up these features.

## Window and tab tags

- **[Status badges](docs/Tags.md)** — Add a badge with `Window:Tag()` or `Tab:Tag()`. Update its text, icon and colors while the window is open. Tap **+N** to read additional tags on a narrow screen. [`ba79260`](https://github.com/alfhans988/Orion/commit/ba79260f4c33914ea2fb08572d3606ca5ae2c8ac)

## Icons and 3D previews

- **[Icon names](docs/Icons.md)** — Use short names such as `home` or full names such as `lucide-home`. Orion resolves the catalog before creating the interface and bundles 818 icons for native clients. [`29a2268`](https://github.com/alfhans988/Orion/commit/29a226899427ddda091e51b717100683f631ed20)
- **[Profile avatar](Documentation.md#profile-avatar)** — Open your profile to rotate and zoom your 3D character. The preview refreshes after respawns and in-game appearance changes. [`72ed726`](https://github.com/alfhans988/Orion/commit/72ed726a8b45c45b1c0041bf0c4112477d2e09ea)
- **[Viewports](Documentation.md#3d-viewports)** — Add an interactive 3D preview with `Tab:Viewport()` or `Section:Viewport()`. Each preview has its own camera, controls and fullscreen mode. [`209b20d`](https://github.com/alfhans988/Orion/commit/209b20d67613d173c01358ab4f03cd68a7742fbc)

## Windows and navigation

- **[Multiple windows](Documentation.md#multiple-windows)** — Create independent windows and switch between them using the overlapping squares. Collapse the [sidebar](Documentation.md#collapsible-sidebar) to make room for content. [`3dcedfa`](https://github.com/alfhans988/Orion/commit/3dcedfab55fd2df280bfc26e015e6a9e048d5f4c)
- **[Scrolling](Documentation.md#smooth-scrolling)** — Mouse-wheel scrolling slows to a stop. List edges fade where more content is available. [`eb23337`](https://github.com/alfhans988/Orion/commit/eb23337c4a68cba15dec03372affdfb46d9ec416)
- **[Search](Documentation.md#universal-search)** — Find a control by name, keyword or location. Selecting a match expands its sections and highlights it without changing its value. [`4780192`](https://github.com/alfhans988/Orion/commit/47801927fa962654f42703de495931058e3f79a7)
- **[Tab transitions](Documentation.md#creating-a-tab)** — Tabs animate between pages. The active page indicator follows the profile and returns to the previous tab when you leave. [`00c1253`](https://github.com/alfhans988/Orion/commit/00c1253b17754a363b269a1564cc97447619ea6c)
- **[Profile details](Documentation.md#profile-avatar)** — Tap the bottom-left picture to see account, game, server and character details. [`9b39f0a`](https://github.com/alfhans988/Orion/commit/9b39f0a4f0864b56b33558128f8869533b923ff7)

## Mobile support

- **[Setup guide](Documentation.md#booting-the-library)** — Added setup instructions and touch gestures for this branch. [`20459e8`](https://github.com/alfhans988/Orion/commit/20459e8eb383545d6c6cfea547e42ee504c88b32)
- **[Touch controls](Documentation.md#mobile-controls)** — Adapted the original Orion layout to phone screens and added touch support for dragging, scrolling and editing controls. [`207f15f`](https://github.com/alfhans988/Orion/commit/207f15fe699c2d24354f298ed60ac09640b9b2b8)
