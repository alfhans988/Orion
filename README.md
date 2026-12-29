# Orion Classic Mobile

The original dark-gray Orion interface for Roblox, with touch and mouse controls, independent windows, a collapsible sidebar and interactive 3D previews.

[**Raw source**](https://raw.githubusercontent.com/alfhans988/Orion/classic-mobile/source) · [Quick start](#quick-start) · [Controls](docs/Controls.md) · [API reference](Documentation.md) · [Icon list](docs/Icons.md) · [Troubleshooting](docs/Troubleshooting.md)

## Quick start

**Already using Orion?** Point your [existing loader](Documentation.md#updating-an-existing-script) to the source URL ending in `/classic-mobile/source`. To try the example, start a fresh script with your loader line. Copy the code below from `local Window` through `OrionLib:Init()`.

**Starting in Studio?** Create a **ModuleScript** named `Orion` in **StarterPlayer → StarterPlayerScripts**. Paste the [raw source](https://raw.githubusercontent.com/alfhans988/Orion/classic-mobile/source) into it. Add a **LocalScript** beside it and paste this code.

```luau
local OrionLib = require(script.Parent:WaitForChild("Orion"))

local Window = OrionLib:MakeWindow({
    Name = "Orion",
    IntroEnabled = false,
    SaveConfig = false
})

local Tab = Window:MakeTab({Name = "Home", Icon = "lucide-home"})
local Status = Tab:AddLabel("Alerts off")
Tab:AddToggle({
    Name = "Alerts",
    Default = false,
    Callback = function(enabled)
        Status:Set(enabled and "Alerts on" or "Alerts off")
    end
})

OrionLib:Init()
```

Run the client script. In Studio, press **Play**. Tap **Alerts** on the Home tab. The label should change from **Alerts off** to **Alerts on**.

## Try these next

| To do this | Start here |
| --- | --- |
| Try the Dynamic Island | Run the [ten examples](examples/Island.luau) with the [setup instructions](docs/Island.md#run-the-demo). Tap the pill for an action, hold for controls or tap the bubble to switch activities. |
| Try six interactive controls | Run the [Tracker and Gallery example](docs/Components.md#working-example). Select groups, set a range, update a progress ring, plot values, confirm a reset and swipe through images. |
| Arrange two windows | Drag a title to an edge to [snap the window](Documentation.md#window-previews-and-snapping). Tap the overlapping squares to see previews. |
| Add a status badge | Try the [window and tab tags demo](docs/Tags.md#working-example). Tap **+N** to see tags that do not fit. |
| See your 3D avatar | Tap the [profile picture](Documentation.md#profile-avatar) in the bottom-left corner. Drag to rotate, then pinch or scroll to zoom. |
| Find a control | Open [search](Documentation.md#universal-search) with the magnifying glass or **Ctrl + K**. Search for `Alerts` and select the toggle result to locate it without changing it. |
| Make more room | Tap the [sidebar button](Documentation.md#collapsible-sidebar) in the top-left corner. Hold or hover over an icon to read its name. |
| Open another window | Add a [second window](Documentation.md#multiple-windows) with a different name. The overlapping squares appear beside search once you have two windows. Tap them to switch windows. |
| Preview a model | Start with a [3D viewport](Documentation.md#3d-viewports) on a tab or inside a section. |
| Choose an icon | Browse the [818 bundled icon names](docs/Icons.md). Both `home` and `lucide-home` work. |

## Repository guide

| File | Purpose |
| --- | --- |
| [source](source) | The library. Load it once per client and keep the returned handle. |
| [Documentation.md](Documentation.md) | Setup, component examples, options, methods and callbacks. |
| [Dynamic Island](docs/Island.md) | Window controls, live activities, timers, progress, custom panels and the [demo script](examples/Island.luau). |
| [Interactive components](docs/Components.md) | Multi-select dropdowns, range sliders, graphs, circular progress, dialogs and image carousels. |
| [Tags](docs/Tags.md) | Status badges, icons, live updates and theme colors. |
| [Controls](docs/Controls.md) | Phone, tablet, mouse and keyboard instructions. |
| [Icon list](docs/Icons.md) | All 818 names, grouped alphabetically for quick lookup. |
| [Troubleshooting](docs/Troubleshooting.md) | Fix startup, navigation, saving and preview problems. |
| [Change history](CHANGELOG.md) | Feature changes with links to the commits that introduced them. |
| [Contributing](CONTRIBUTING.md) | Branch selection and a checklist for testing changes. |

The root file named `test` is a separate legacy script. You only need `source` to use the library.

## Runtime notes

Keep `SaveConfig = false` in a standard LocalScript. [Flags](Documentation.md#how-flags-work) still work in memory. The [HTTP-enabled loader](Documentation.md#updating-an-existing-script) can fetch the latest icon list and load [optional analytics](Documentation.md#usage-analytics). Native clients have a bundled icon list.

Orion [preloads](Documentation.md#icons) the full [Fluent icon catalog](https://github.com/dawid-scripts/Fluent/blob/master/src/Icons.lua) and built-in images once per library load, including unused icons. The **Loading icons** notification shows how many requests have finished. The first window waits for **100%**, which can take longer on a slow connection.

## Contributors

[@jensonhirst](https://github.com/jensonhirst) contributed fixes for profile pictures, sliders, dropdowns and window minimization in [upstream Orion](https://github.com/jensonhirst/Orion).

[View @jensonhirst’s commits](https://github.com/alfhans988/Orion/commits/classic-mobile/?author=jensonhirst) · [All contributors](https://github.com/alfhans988/Orion/graphs/contributors)
