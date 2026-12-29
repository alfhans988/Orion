# Dynamic Island

[Home](../README.md) · [API reference](../Documentation.md) · [Demo script](../examples/Island.luau) · [Controls](Controls.md#dynamic-island) · [Icon names](Icons.md)

Orion draws one pill in the top center of its safe area. A second activity can appear as a bubble to its right. Tap the bubble to rotate through the queue. Hold the pill to see its expanded controls. Your existing windows keep their layout until you opt in.

## Run the demo

Use a fresh session for the [example script](../examples/Island.luau). It creates one **Island demo** window. Select a numbered button in **Examples** to start a demo. **Next activity** cycles the queue. **Reset examples** removes the sample activities, stops live updates and keeps the window.

**Using your existing loader** — In a client that already supports Orion’s legacy loader, these lines run the complete demo from this branch. Only run code you have reviewed and trust. If you already loaded Orion, keep that handle and use only the last line. Loading Orion twice replaces the first interface.

```lua
local base = "https://raw.githubusercontent.com/alfhans988/Orion/classic-mobile/"
local OrionLib = loadstring(game:HttpGet(base .. "source"))()
loadstring(game:HttpGet(base .. "examples/Island.luau"))(OrionLib)
```

**Using a Roblox client LocalScript** — Put [source](../source) in a ModuleScript named `Orion`. Put the [example](../examples/Island.luau) in a LocalScript beside it. Both belong in StarterPlayerScripts. The example requires the local module when no Orion handle is supplied.

| Button | What to try |
| --- | --- |
| 1. Saved badge | Hold to read the details or tap to dismiss. |
| 2. Window controls | Minimize the window. Tap its pill to restore the same window. |
| 3. Start a countdown | Pause, resume or cancel a 60-second timer. The clock uses elapsed time. |
| 4. Animate loading | Watch a simulated job advance. Feed actual work into `SetProgress` in your own script. |
| 5. Show a notification | A priority message appears for three seconds, then the previous activity returns. |
| 6. Interactive actions | Mute and unmute the demo alert. The button changes its own label and icon. |
| 7. Multiple activities | Tap the bubble to switch between the files, connection and window activities. |
| 8. Live FPS and ping | The client samples twice per second. Tap the pill, then **Stop** to release the frame listener. |
| 9. Custom layout | Tap **Add** to update a custom TextLabel in the right column and the compact count. |
| 10. Change service status | Press repeatedly to change one activity’s text, icon and colors. |

## Add it to your window

The following snippets assume you already have `OrionLib`. Add them before your usual `OrionLib:Init()`. For the smallest change, put `Island = true` inside your existing `MakeWindow` configuration. To attach it after creation, use the window handle.

```luau
local WindowActivity = Window:SetIsland({
    ID = "tools-window",
    Description = "Quick access to tools and settings",
    ShowTab = true,
    SmallIconColor = "Blue",
    HoldDuration = 0.4
})
```

- A normal tap on the compact pill closes an open window or restores a hidden or minimized one. Orion’s **Close** hides the window. **Open** restores its existing position, size, snapped layout, selected tab, scroll position and controls.
- Hold to see the window name, description, icon, status, selected page and **Open**, **Minimize** and **Close** actions. Each window uses its own handle. Destroying the window removes its activity.
- `Window:GetIsland()` returns the current activity or nil. `Window:SetIsland(false)` removes just this link. Use `Window:SetIsland(true)` to create it again. `DynamicIsland` is also accepted as a window configuration key.
- Choose `ShowTab = true` or `ShowStatus = true` for live text at the right. The tab takes precedence. The activity exposes `TabName` and `WindowStatus`.
- Supply any activity options below. A custom `OnClick` replaces the window tap action. Supplying a region replaces its default contents, so leave `BigFooter` unset to keep the window buttons.

## Make a live activity

An independent activity works without a window. This example opens a progress panel with a button that returns to compact mode.

```luau
local Island = OrionLib.Island
local T = Island.Templates
local sync = Island:Activity({
    ID = "sync",
    SmallLeftIcon = "download",
    SmallLeftIconColor = Color3.fromRGB(140, 192, 255),
    SmallTitle = "Sync",
    SmallTitleWeight = "Bold",
    SmallRightTitleColor = "Green",
    Progress = 0,
    BigSize = Vector2.new(340, 164),
    BigLeft = {T:Title({Title = "Sync files", Content = "Keep this running"})},
    BigRight = {T:Image({Image = "cloud", Size = 32, Alignment = "Right"})},
    BigFooter = {
        T:Progress({Title = "Completed", Color = "Green", Min = 0, Max = 100}),
        T:Buttons({Actions = {
            {Title = "Collapse", Icon = "chevron-up", OnClick = function(_, activity)
                activity:HideBig()
            end}
        }})
    },
    OnClick = function(self) self:ShowAsBig() end
})

sync:SetProgress(75)
sync:Update({SmallTitle = "Syncing", Priority = 2})
sync:ShowAsBig()
```

For a temporary message, create another activity. After three seconds the previous activity returns in compact form. Call `saved:Show()` to display it again.

```luau
local saved = OrionLib.Island:Activity({
    ID = "saved", SmallIcon = "check", SmallTitle = "Saved",
    SmallIconColor = "Green", Priority = 10, AutoHide = true, Duration = 3
})
```

## Activity options

Use the same keys in `Island:Activity(options)` and `activity:Update(changes)`. Updates preserve omitted values. Clear a compact item with an empty string. Clear a custom region with an empty table. An empty header uses the default title and description.

| Option | Behavior |
| --- | --- |
| `ID`, `Visible` | Omit ID to generate a unique one. Supplying an existing ID updates that handle. ID stays fixed. Visibility defaults to true. Window links generate a unique suffix on collision. |
| `Priority` | Higher numbers go first. Defaults to 0. Newer activities win ties. Manual selection puts your choice first. |
| `AutoHide`, `Duration` | Defaults to false and 5 seconds. Timing begins on creation or `Show()`, including time in the queue. Updating a title or progress preserves the deadline. Expiry hides the activity. |
| `SmallLeftIcon`, `SmallIcon`, `SmallRightIcon` | An Orion icon name, a numeric asset ID or a Roblox asset URI. Each key also takes the suffixes `Size` and `Color`, such as `SmallRightIconSize = 18`. Default size is 20. |
| `SmallLeftTitle`, `SmallTitle`, `SmallRightTitle` | Text or numbers. Append `Size`, `Color` or `Weight` to any of these keys. For example, `SmallLeftTitleWeight = "Bold"`. Defaults to 14 and Semibold. Long values truncate to fit. |
| `TextSize`, `FontWeight`, `TextColor`, `IconColor` | Compact defaults. Individual element options take precedence. Use Regular, Medium, Semibold, Bold, Heavy, a Roblox font enum or a corresponding font weight. |
| `Height`, `Padding`, `Spacing` | Compact height starts at 44 pixels on touch devices or 38 on desktop. Content can increase it. Side padding defaults to 14 and the gap between groups to 12. |
| `BackgroundColor`, `BackgroundTransparency` | Default to `"Main"` and 0.04. Transparency ranges from 0 to 1. |
| `ShowStroke`, `StrokeColor`, `StrokeThickness`, `StrokeTransparency` | Thin outline enabled by default, using the theme’s Stroke color, thickness 1 and transparency 0.18. |
| `Shadow`, `ShadowOpacity` | Subtle shadow enabled by default with opacity 0.13. |
| `BubbleIcon`, `BubbleTitle`, `BubbleColor` | Override the secondary icon or the initial shown when no icon is available. |
| `BigSize`, `BigPadding`, `Split`, `Radius` | Expanded size in pixels as a Vector2. Omit it for width 340 and automatic height. Padding defaults to 12, left column share to 0.55 and expanded corner radius to 20. Narrow layouts stack columns. Overflow scrolls inside the panel. |
| `BigTitle`, `Description`, `BigLeft`, `BigRight`, `BigFooter` | Default header text and custom regions. Each region accepts a GuiObject or an ordered list of GuiObjects. |
| `Progress`, `ShowProgress`, `Min`, `Max`, `ProgressColor` | Numeric value. Creates a footer bar if none exists. The automatic bar uses 0–100 by default. An explicit right title overrides the automatic percentage. Use `ShowProgress = false` to hide the compact percentage. |
| `OpenBigOnHold`, `HoldDuration`, `HoldMovementThreshold` | Holding opens details by default after 0.4 seconds. Movement beyond 14 pixels on touch or 9 with a mouse cancels the press. |
| `OpenBigOnClick`, `CloseOnOutsideClick` | A standalone pill expands on tap by default if no callback is supplied. Set `OpenBigOnClick = true` to expand after your callback. Outside dismissal defaults to true. The arrow and Escape can always collapse the panel. |
| `AnimationsEnabled`, `AnimationSpeed` | Enabled at normal speed by default. A multiplier of 2 plays twice as fast. Set `Island.AnimationSpeed` or `Island.AnimationsEnabled` for the whole system. |
| `OnClick`, `OnExpand`, `OnCollapse`, `OnClose`, `OnDestroyed` | Each receives the activity. A completed hold consumes the tap. Close fires on hiding or removal of an active activity. Destruction fires once. Callback errors are reported through warnings. |

Colors accept a Color3, a theme key such as `"Main"`, `"Second"`, `"Text"`, `"TextDark"`, `"Stroke"` or `"Divider"`, or a named swatch such as `"Blue"` or `"Green"`. Theme keys follow `OrionLib:SetTheme(name)`. Explicit Color3 values stay fixed.

## Expanded templates

Use `local T = OrionLib.Island.Templates`. Each builder returns a GuiObject. Pass `OnFrame = function(frame) ... end` to keep a reference. Templates and custom controls passed to a region belong to that activity. Use a fresh object for each activity. Replacing a region destroys removed rows. Keep the same rows in your new list if they should survive.

| Builder | Options |
| --- | --- |
| `T:Title(options)` | `Title`, `Content` or `Description`, `Icon`, `IconSize`, `IconColor`, `TitleColor`, `TitleSize`, `TitleWeight`, `ContentColor`, `ContentSize`, `ContentWeight`, `Padding`, `TitlePaddingX`, `TitlePaddingY`, `HorizontalAlignment`, `VerticalAlignment`. Set `TitleDirection = "Horizontal"` to put the text on one line. Vertical is the default. Edit `frame.Title.Title.Text`, `frame.Title.Content.Text` or `frame.Icon.Image` for live values. |
| `T:Buttons(options)` | Provide an `Actions` array. Set `Alignment`, `VerticalAlignment`, `Spacing`, `Padding`, `Height`, `ButtonSize`, `Radius`, `Filled` and `AccentColor`. Actions wrap when necessary. |
| Each action | `Title`, `Icon`, `IconSize`, `IconColor`, `TitleColor`, `TextSize`, `TitleWeight`, `AccentColor`, `Filled`, `Transparency`, `Size`, `Width`, `Height`, `Radius` and `OnClick(button, activity)`. Use `button:SetIcon(name)` and `button:SetTitle(text)`. The handle exposes `Button`, `Frame`, `Icon` and `Title`. |
| `T:Progress(options)` | `Title`, `TitleColor`, `Value`, `Min`, `Max`, `Color`, `TrackColor`, `Thickness`, `TextSize`, `TextColor`, `ShowPercentage` and `Animated`. Each bar clamps to its own limits. |
| `T:Image(options)` | `Image`, `Size`, `ImageColor`, `Transparency`, `Radius`, `Crop`, `Alignment` and `VerticalAlignment`. Use a number for square images or Vector2 for a rectangle. |

For a custom row, set its size before passing it in. For example, `UDim2.new(1, 0, 0, 48)` fills the available width at a height of 48 pixels. Use Left, Center or Right for horizontal alignment and Top, Center or Bottom for vertical alignment. See [example 9](../examples/Island.luau) for a custom live counter.

## Methods

| Activity methods | Effect |
| --- | --- |
| `Show()`, `Hide()` | Return to the queue or leave it with content preserved. Show restarts auto-hide. |
| `ShowAsBig()`, `HideBig()`, `ToggleBig()` | Bring this activity to the front and expand it, collapse it or toggle the panel. Only one panel opens at a time. |
| `Update(changes)` | Change the specified settings in place, including colors, icons, callbacks and expanded regions. |
| `SetTitle(text)`, `SetIcon(icon)`, `SetLeftTitle(text)`, `SetRightTitle(text)` | Update compact content. |
| `SetProgress(value)`, `SetColor(color)`, `SetBigSize(vector)`, `SetPriority(number)` | Update all progress bars, the background, expanded dimensions or queue priority. The first progress bar supplies the compact percentage. |
| `IsVisible()`, `IsExpanded()` | Test whether the activity is in either visible slot or owns the expanded panel. A queued activity can have `Hidden == false` and still be offscreen. |
| `Every(seconds, callback)` | Schedule a cancellable update with the activity as the argument. Return false from the callback to stop, or call the returned stop function. Updates pause while hidden or disabled. Queued timers still run. |
| `Track(resource)` | Register a connection or cleanup function to release on destruction. Returns the supplied resource. |
| `Destroy()` | Remove the activity, stop its jobs and dispose of its controls after the exit transition. Safe to repeat. |

| Island methods | Effect |
| --- | --- |
| `GetActivity(id)`, `GetActivities()` | Find one handle or get a copy of all handles in creation order, including hidden entries. |
| `GetPrimary()`, `GetSecondary()` | Read the visible handles. The bubble disappears during expansion or when space is limited. |
| `Select(id)`, `Next()` | Promote an active item by ID or cycle the queue. These also work on screens too narrow for the bubble. |
| `ShowAll()`, `HideAll()` | Show every activity in priority order or hide every activity without losing content. |
| `SetEnabled(boolean)` | Suspend or restore the Island without changing individual visibility choices. Timed dismissals keep their deadlines. |
| `Clear()` | Destroy all activities and the host. The next activity creates a new host. Reattach any desired window links with `Window:SetIsland(true)`. |

Use `OrionLib:Destroy()` to dispose of Orion and every Island resource together. The Island has no permanent frame loop. The FPS example adds one listener while its meter exists.

The [WindUI V2 Island guide](https://obranchy.github.io/docs/windui-v2/island/) informed the compact and expanded layout. The implementation uses Orion’s own theme, icons and Roblox instances.
