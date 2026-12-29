# Interactive components

[Home](../README.md) · [API reference](../Documentation.md) · [Window previews and snapping](../Documentation.md#window-previews-and-snapping) · [Touch controls](Controls.md)

## Working example

Start a fresh script with your [Orion loader](../Documentation.md#updating-an-existing-script). Paste this code immediately below it. It creates two windows and uses all six controls.

```luau
local Tracker = OrionLib:MakeWindow({Name = "Tracker", IntroEnabled = false, SaveConfig = false})
local Dashboard = Tracker:MakeTab({Name = "Dashboard", Icon = "activity"})
local Filters = Dashboard:AddSection({Name = "Filters", Collapsible = true})
local Status = Dashboard:AddLabel("Selected groups   East, West")

local Groups = Filters:AddMultiDropdown({
    Name = "Groups",
    Options = {"East", "West", "North", "South"},
    Default = {"East", "West"},
    Callback = function(values)
        Status:Set("Selected groups   " .. (#values > 0 and table.concat(values, ", ") or "None"))
    end
})

local Goal = Dashboard:AddCircularProgress({
    Name = "Upper target", Default = 75, Color = Color3.fromRGB(9, 149, 98)
})
local Bounds = Filters:AddRangeSlider({
    Name = "Target range", Min = 0, Max = 100, Increment = 5,
    Default = {20, 75}, ValueName = "%",
    Callback = function(low, high)
        Goal:Set(high)
    end
})

local Trend = Dashboard:AddGraph({
    Name = "Target history", Min = 0, Max = 100, Unit = "%",
    Data = {35, 55, 45, 75}, MaxPoints = 20,
    Callback = function(index, value, label)
        print(label, value)
    end
})
Dashboard:AddButton({
    Name = "Record target",
    Callback = function()
        Trend:AddPoint(Bounds:Get()[2])
    end
})
Dashboard:AddDialog({
    Name = "Reset dashboard",
    Title = "Reset the dashboard?",
    Content = "Restore the original groups, range and history.",
    ConfirmText = "Reset",
    OnConfirm = function()
        Groups:Set({"East", "West"})
        Bounds:Set(20, 75)
        Trend:Set({35, 55, 45, 75})
    end
})

local Gallery = OrionLib:MakeWindow({Name = "Gallery", IntroEnabled = false, SaveConfig = false})
local Images = Gallery:MakeTab({Name = "Images", Icon = "image"})
local Slides = Images:AddCarousel({
    Name = "Icon gallery", Height = 124,
    Images = {
        {Image = "home", Caption = "Home"},
        {Image = "camera", Caption = "Camera"},
        {Image = "star", Caption = "Favorite"}
    },
    Callback = function(index, image, caption)
        print(index, caption)
    end
})

Tracker:Snap("Top")
Gallery:Snap("Bottom")
OrionLib:Init()
```

Move the upper slider handle and watch **Upper target** change. Tap **Record target** to append the current value. Drag across the graph to inspect a point. Try **Reset dashboard** and cancel once before confirming. In **Gallery**, swipe across the image or press an arrow.

Tap the overlapping squares to see both windows. Drag a title away from the edge to release it. For a side-by-side layout on a wide screen, use `Tracker:Snap("Left")` and `Gallery:Snap("Right")`.

## Shared behavior

Each constructor works on a tab or a section, including nested sections. Supply `Name` for the displayed title and optional `Keywords` for search. Selecting a search result reveals the control without changing its value or opening a prompt.

All six handles support `:SetTitle(text)` and `:Destroy()`. Data controls support `:Get()`. List values are returned as copies. Use `Flag` and optional `Save = true` on a multi-select, range, progress ring or carousel to use [window settings](../Documentation.md#how-flags-work). The carousel stores its one-based index. Graph data and prompts stay outside saved settings.

## Multi-select dropdown

Use `:AddMultiDropdown({Name = "Groups", Options = {"East", "West"}, Default = {"West"}})`. You can also use `:AddDropdown()` with `Multi = true`. Regular dropdowns keep their single-selection behavior.

- Pass a list of option names. Duplicate names appear once. `MaxSelected` limits the number of selections. Zero or an omitted limit allows all options.
- `Placeholder` changes the empty selection text. `Color` sets the selected row color.
- `:Get()` returns selected names in option order. `:Set({"East", "West"})`, `:Toggle("East")` and `:Clear()` change the selection.
- `:Refresh(options)` keeps still-valid choices. Pass `true` as the second argument to clear them. Use `:Open()` or `:Close()` to control the list.
- `Callback(values)` receives a fresh array when the selection changes.

## Dual-handle range slider

Use `:AddRangeSlider({Name = "Range", Min = 0, Max = 100, Increment = 5, Default = {20, 80}})`.

- Drag either handle or tap the track to move the nearest one. If both handles meet, drag left to lower the minimum or right to raise the maximum.
- `ValueName` supplies a unit. `Color` styles the selected interval.
- `:Set(low, high)` and `:Set({low, high})` clamp, order and round the values. `:Get()` returns `{low, high}`.
- `Callback(low, high)` receives two numbers.

## Interactive graph

Use `:AddGraph({Name = "Samples", Data = {10, 12, 8, 15}})`. Hover, tap or drag across the graph to inspect the closest point.

- Supply numbers or entries such as `{Label = "Mon", Value = 42}`. You can also pass a parallel `Labels` array.
- `Style = "Bar"` renders bars. The default is a line. Set `Color`, `Unit`, `Height` and optional `Min` and `Max` axis limits.
- `MaxPoints` defaults to 60 and accepts 2–120. Appending beyond the limit drops the oldest point. The graph only updates when data, selection or layout changes.
- `:Set(data)`, `:AddPoint(value, label)` and `:Clear()` manage the series. `:Get()` returns numeric values. `:Select(index)` selects a sample.
- `Callback(index, value, label)` runs when a different point is selected.

## Circular progress

Use `:AddCircularProgress({Name = "Transfer", Min = 0, Max = 200, Default = 50})` to display **25%**.

- `Size` sets the diameter in pixels. `Thickness` sets the ring width. `Color` sets the fill.
- `:Get()` returns the underlying value. `:Set(100)` animates to **50%** in this example. Use `:Set(100, true)` for an instant update or `Animated = false` to disable animation.
- `Callback(value)` receives the clamped number.

## Confirmation dialogs

Use `:AddDialog()` to place a trigger in a tab or section. Use `Window:Dialog({Title = "Continue?", Content = "Apply the changes?"})` to open a prompt directly.

- `Name` labels the trigger. `Title`, `Content`, `ConfirmText`, `CancelText` and `Color` customize the prompt.
- `OnConfirm()` runs on confirmation. `OnCancel()` runs on cancellation, including a tap outside the panel or **Esc**. `Callback(confirmed)` receives the result as a boolean.
- Use `:Open()`, `:IsOpen()`, `:Confirm()`, `:Cancel()` or `:Destroy()`. One prompt can be active at a time. A fullscreen viewport must be closed before opening a prompt.
- Hiding or minimizing its window dismisses a prompt without confirming it.

## Image carousel

Use `:AddCarousel({Name = "Gallery", Images = {"home", "camera", "star"}})`. Each item may be an icon name, a numeric Roblox asset ID, an image URI, or a table such as `{Image = "star", Caption = "Favorite"}`.

- `Default` sets the initial one-based index. `Height` controls the image area. `Crop = true` fills it. Images fit inside it by default.
- `Loop = false` stops at the ends. `Animated = false` turns off sliding transitions.
- Use `:Next()`, `:Previous()`, `:Set(index)`, `:Get()` or `:Refresh(images, index)`. An empty carousel returns index zero.
- `Callback(index, image, caption)` receives the selected index, resolved image URI and caption after navigation.
