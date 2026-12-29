# Window and tab tags

[Home](../README.md) · [API reference](../Documentation.md#tags) · [Demo](#working-example) · [Properties](#properties) · [Methods](#methods) · [Colors](#colors-and-themes) · [Small screens](#small-screens)

Tags are small status badges beside a window title or tab name. Each call returns a handle. Keep the handle to change the same badge later.

## Add tags to an existing script

After creating your window and tab, insert these lines before `OrionLib:Init()`. Replace `Window` and `Tab` with the handles from your script.

```luau
local Beta = Window:Tag({Title = "BETA", AccentColor = "Yellow", TitleColor = "Black"})
local Release = Window:Tag({Title = "VERSION 2.0", Icon = "box"})
local New = Tab:Tag({Title = "NEW"})
local Star = Tab:Tag({Icon = "lucide-star", IconColor = "Yellow"})
```

Use `New:Hide()` to clear a temporary indicator and `New:Show()` to bring it back. Use `New:Destroy()` when you are finished with it permanently. A tag has no action of its own. The tab still selects its page.

## Working example

This demo starts with **BETA** and **ONLINE** beside the window name. The Home tab has a **NEW** badge. Tools has a star and a version badge.

- If you [already load Orion](../Documentation.md#updating-an-existing-script), keep your existing loader line and start copying at `local Window`. Run the example in its own script.
- With the [ModuleScript setup](../Documentation.md#roblox-studio-quick-start), use the entire block.

```luau
local OrionLib = require(script.Parent:WaitForChild("Orion"))

local Window = OrionLib:MakeWindow({
    Name = "Orion",
    IntroEnabled = false,
    SaveConfig = false
})
local Home = Window:MakeTab({Name = "Home", Icon = "home"})
local Tools = Window:MakeTab({Name = "Tools", Icon = "settings"})

local Beta = Window:Tag({
    Title = "BETA", AccentColor = "Yellow", TitleColor = "Black",
    Radius = 5, LayoutOrder = 1
})
local Status = Window:Tag({
    Title = "ONLINE", Icon = "wifi", LayoutOrder = 2,
    AccentColor = Color3.fromRGB(23, 103, 76),
    TitleColor = "White", IconColor = "White"
})
local Unread = Home:Tag({Title = "NEW", AccentColor = "Blue", TitleColor = "Black"})
local Favorite = Tools:Tag({Icon = "lucide-star", IconColor = "Yellow", LayoutOrder = 1})
local Version = Tools:Tag({Title = "V2", LayoutOrder = 2})

Home:AddToggle({
    Name = "Online",
    Default = true,
    Callback = function(online)
        Status:SetTitle(online and "ONLINE" or "OFFLINE")
        Status:SetIcon(online and "wifi" or "wifi-off")
        Status:SetAccentColor(online and Color3.fromRGB(23, 103, 76) or Color3.fromRGB(145, 43, 55))
    end
})
Home:AddToggle({
    Name = "Show beta badge",
    Default = true,
    Callback = function(show)
        if show then Beta:Show() else Beta:Hide() end
    end
})
local Message = Home:AddLabel("One unread update")
Home:AddButton({
    Name = "Mark as read",
    Callback = function()
        Unread:Destroy()
        Message:Set("All caught up")
    end
})

Tools:AddToggle({
    Name = "Highlight version",
    Default = false,
    Callback = function(active)
        Version:SetTitle(active and "UPDATED" or "V2")
        Version:SetLayoutOrder(active and 0 or 2)
        Version:SetTitleColor(active and "Black" or nil)
        Version:SetAccentColor(active and "Yellow" or nil)
        Version:SetTransparency(active and 0 or 0.12)
        Version:SetTextSize(active and 12 or 11)
        Version:SetHeight(active and 20 or 18)
        Version:SetRadius(active and 10 or 5)
        Version:SetPadding(active and 7 or 6)
        Favorite:SetIconSize(active and 14 or 12)
        Favorite:SetIconColor(active and "Green" or "Yellow")
    end
})

OrionLib:Init()
```

1. On **Home**, turn **Online** off. The badge turns red, changes to **OFFLINE** and uses a disconnected Wi-Fi icon. This switch demonstrates a local status change.
2. Turn **Show beta badge** off and on. The adjacent badge slides into the freed space.
3. Tap **Mark as read** to remove **NEW**. The label changes to **All caught up**. Tapping again is safe.
4. Open **Tools** and turn on **Highlight version**. **UPDATED** takes the first position. If the tags do not fit, tap the count to see the rest.

## Properties

Both constructors accept the same table. All dimensions use pixels. The returned handle exposes the settings plus `TagFrame` (Frame), `TitleFrame` (TextLabel) and `IconFrame` (ImageLabel). Use the methods to change the layout and colors.

| Property | Default | Behavior |
| --- | --- | --- |
| `Title` | `"Tag"` | Plain text. When you supply only an icon, the title starts empty. |
| `Icon` | None | [Icon name](Icons.md), numeric asset ID, ID string or `rbxassetid://` URI. An unknown name leaves the text in place. |
| `IconSize` | 12 | Square icon size from 6 to 36. |
| `Radius` | 5 | Corner radius from 0 to 100. A large value produces a pill. |
| `Height` | 18 | Minimum height from 12 to 44. The badge grows to fit large text or icons. |
| `Padding` | 6 | Horizontal inset on each side from 0 to 32. Text and icon have a 4 px gap when both are present. |
| `TextSize` | 11 | Font size from 9 to 26. |
| `AccentColor` | Theme | Background. Accepts a color name or `Color3`. |
| `TitleColor` | Theme | Text color. Accepts a color name or `Color3`. |
| `IconColor` | Theme | Icon tint. Accepts a color name or `Color3`. |
| `Transparency` | 0 | Background only. 0 is solid and 1 is transparent. |
| `Visible` | `true` | Hidden and empty tags reserve no space. |
| `LayoutOrder` | 0 | Lower integer values come first. Equal values keep their creation order. |
| `AnimationEnabled` | `true` | Set to `false` for instant changes. Tags also honor `OrionLib.AnimationsEnabled = false`. |

## Methods

Setters, `Show()` and `Hide()` return the same handle. For example, `Release:SetTitle("UPDATED"):SetIcon("check-circle"):Show()` updates one existing badge.

| Change | Methods |
| --- | --- |
| Content | `SetTitle(text)`, `SetIcon(nameOrId)`, `SetIconSize(pixels)` |
| Appearance | `SetAccentColor(color)`, `SetTitleColor(color)`, `SetIconColor(color)`, `SetTransparency(value)` |
| Size and shape | `SetHeight(pixels)`, `SetTextSize(pixels)`, `SetPadding(pixels)`, `SetRadius(pixels)` |
| Position | `SetLayoutOrder(number)` |
| Lifecycle | `Show()`, `Hide()`, `Destroy()` |

Use `SetIcon(nil)` for text alone or `SetTitle("")` for an icon alone. Clearing both removes the empty space. Calling `Destroy()` twice is safe. Closing and reopening a window keeps its tags. Destroying the interface releases them.

## Colors and themes

Use an Orion theme key such as `"Text"` or `"Second"` to follow the current palette. You can also use `"Black"`, `"White"`, `"Yellow"`, `"Green"`, `"Red"`, `"Blue"`, `"Orange"` or `"Purple"`. A matching theme entry takes priority. A fixed `Color3` stays the same across theme changes. Passing `nil` to any color setter restores automatic styling.

A custom palette can define `TagAccent`, `TagTitle` and `TagIcon`. Orion checks automatic foreground colors against the badge background for contrast. For manually specified colors, choose a readable combination.

To try a light theme, insert this block before the demo’s `OrionLib:Init()` call.

```luau
OrionLib.Themes.Light = {
    Main = Color3.fromRGB(247, 248, 250),
    Second = Color3.fromRGB(232, 235, 241),
    Text = Color3.fromRGB(24, 30, 39),
    TextDark = Color3.fromRGB(77, 85, 98),
    Stroke = Color3.fromRGB(180, 188, 201),
    Divider = Color3.fromRGB(193, 200, 210),
    TagAccent = Color3.fromRGB(210, 227, 252),
    TagTitle = Color3.fromRGB(24, 53, 93),
    TagIcon = Color3.fromRGB(24, 53, 93)
}
Tools:AddToggle({
    Name = "Light theme",
    Default = false,
    Callback = function(light)
        OrionLib:SetTheme(light and "Light" or "Default")
    end
})
```

## Small screens

- Tags appear in order beside the title. On a touch device, a second line can fit below a tab name within the existing row height.
- Tap or click **+N** for the remaining tags. Very narrow headers use a tappable dot. Opening the list from a minimized window restores the window.
- A dot on a collapsed or narrow tab indicates hidden tags. Hold the tab for about half a second on touch. On desktop, hover to preview or right-click the tab to keep its list open.
- Long titles wrap in the list. Scroll for more tags and dismiss the list with **×**, **Esc** or a tap outside the panel.

[Back to the working example](#working-example) · [All controls](Controls.md)
