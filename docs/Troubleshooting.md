# Troubleshooting Orion Classic Mobile

[Home](../README.md) · [Quick start](../README.md#quick-start) · [Controls](Controls.md) · [API reference](../Documentation.md)

## The interface does not appear

1. Check that the file you loaded is [`classic-mobile/source`](../source). The root file named `test` is unrelated to setup.
2. In Studio, use a **LocalScript** beside a **ModuleScript** named exactly `Orion` in **StarterPlayer → StarterPlayerScripts**. Press **Play**. If the script waits at `WaitForChild("Orion")`, check the module name and parent.
3. Try the [quick start](../README.md#quick-start) on its own. You should see **Home**, **Alerts off** and the **Alerts** toggle. If that works, add the other controls back one group at a time.
4. If the window appeared and vanished, try **Right Shift** on desktop or the **Open** button on touch. A call to `OrionLib:Destroy()` removes all windows and ends the interface.

## A method is missing

Check the source path first, especially for `:Viewport()`, `:SetSidebarCollapsed()` or `:Focus()`. A pasted ModuleScript is a local copy. Replace its contents with the [current source](https://raw.githubusercontent.com/alfhans988/Orion/classic-mobile/source) and start a new client session to pick up updates.

| If the call is… | Use it on… |
| --- | --- |
| `:MakeWindow()`, `:MakeNotification()`, `:Init()` | The library handle returned when you load Orion |
| `:MakeTab()`, `:Focus()`, `:SetSidebarCollapsed()` | A window returned by `:MakeWindow()` |
| `:AddSection()`, `:AddButton()`, `:Viewport()` | A tab or section |
| `:SetObject()`, `:Focus()`, `:EnterFullscreen()` | A viewport returned by `:Viewport()` |

`Window:Focus()` brings a window forward. `Preview:Focus()` frames the 3D scene.

## I cannot find the second window

Load the library once. Call `OrionLib:MakeWindow()` again with a different `Name` or `Id`. Reusing the same identity focuses the existing window. The overlapping squares button appears after you create the second window. It lists windows you already created.

If two windows overlap on a phone, select one from that list. Move its title bar or collapse the sidebar to make space. [See the two-window setup](../Documentation.md#multiple-windows).

## Search did not change the toggle

Search opens the location and highlights the control. Tap the highlighted toggle to change its value. If the search result is missing, focus the window that owns the control and search again. For custom search terms, add `Keywords` to the component configuration.

## An icon is blank

- Check the [icon list](Icons.md). Try `Icon = "home"` or `Icon = "lucide-home"`.
- For a window title, set `ShowIcon = true`. For the opening logo, use `IntroIcon` and enable the intro.
- A collapsed tab with an empty icon shows its initial.
- The first window waits for the [full catalog](../Documentation.md#icons) to reach **100%**, even if downloads take longer than 15 seconds. A slow image can hold the count at the same number until Roblox finishes the request. Custom images outside the catalog load when first used.
- **100%** means Orion finished processing the image requests. If the notification reports unavailable icons, check your connection and whether your experience can use the affected images.
- The HTTP-enabled loader falls back to the bundled list after three seconds. Native clients use the bundled list directly.

## The avatar or model is missing

**Profile avatar** — Wait for your in-game character to spawn. A change made in the Roblox avatar editor appears once the experience updates your character. Equipped tools stay out of the profile preview.

**Custom viewport** — Supply a local Part, MeshPart, Model, Accessory or Tool with visible geometry. Try the [blue block example](../Documentation.md#3d-viewports) first. For a model you changed after creating the preview, call `preview:Refresh()`. Keep cloning enabled for live characters.

**Camera** — Double-tap or double-click the model to reset. From code, call `preview:Focus(true)` to fit all displayed objects. If swiping rotates the model when you want to scroll the page, start the swipe outside the model area.

## A setting resets or changes twice

- Toggle, slider and color picker defaults can run their callbacks as the control is created. Use the value passed to the callback. Avoid reading a handle that has yet to be assigned.
- Give controls unique flags within each window. When two windows share a flag name, read `Window.Flags[flag].Value` from the intended window.
- Keep `SaveConfig = false` in a standard LocalScript. Flags hold session values. The legacy file-based store needs separate runtime support.
- Add all controls before calling `OrionLib:Init()` once. [Read about saving settings](../Documentation.md#saving-settings).

For a repeatable problem, record the smallest sequence that triggers it, the screen orientation, input type and the first relevant error. Leave personal identifiers out of screenshots and logs.
