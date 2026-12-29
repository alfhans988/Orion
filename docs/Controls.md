# Using Orion Classic Mobile

[Home](../README.md) · [API reference](../Documentation.md) · [Troubleshooting](Troubleshooting.md)

Tap or click the window you want to use. Search and keyboard shortcuts follow the focused window. Each window remembers its own tab, scroll position and controls.

## Windows and sidebar

| Action | Touch | Mouse and keyboard |
| --- | --- | --- |
| Move a window | Drag the title area. | Drag the title area with the left button. |
| Snap a window | Drag its title to an edge and release when the outline appears. | Drag the title to an edge and release over the target. |
| Move a snapped window | Drag the title toward the center and release when the outline disappears. The window keeps its size. | Drag the title the same way. Use the bottom-right grip to resize. |
| Resize | Drag the diagonal grip at the bottom right. | Drag the same grip. |
| Switch windows | Tap the overlapping squares beside search and select a window. | Click a window or pick it from the overlapping squares menu. |
| Minimize or restore | Tap the minus button or the restore icon in its place. | Click the same button. |
| Close | Tap **×**. | Click **×**. |
| Reopen | Pick a closed window from the switcher. If all are hidden, tap the button at the top labeled **Open** with the last window’s name. | Press **Right Shift** to reopen the last closed window, or use the switcher. |
| Collapse or expand the sidebar | Tap the panel icon at the top left. | Click the panel icon. |
| Read a collapsed tab name | Press and hold its icon. | Hover over its icon. |
| Inspect [tags](Tags.md#small-screens) | Tap **+N** or the dot beside a window title. Hold a tab with hidden tags. | Click **+N**. Hover over a collapsed tab or right-click it to keep the list open. |
| Open or leave the profile | Tap the picture at the bottom left. | Click the picture. |

The switcher appears when the script has created at least two windows. Tap a [preview](../Documentation.md#window-previews-and-snapping) to return to that window. Snap to the top and bottom on a tall phone or the left and right on a wide screen. A window fills the available area when a half would be too small.

## Dynamic Island

When a script enables the [Island](Island.md), its pill appears at the top center. Tap or click the pill to run its action. On a window pill, this hides an open window or restores a hidden or minimized one.

- **Hold for controls.** Keep your finger or left mouse button still for 0.4 seconds by default. Slide away before the hold completes to cancel.
- **Switch activities.** Tap the smaller bubble on the right. Repeated taps cycle through the queue.
- **Collapse the panel.** Use the up arrow, tap outside if enabled or press **Esc**. Scroll inside a tall panel to reach additional actions.

Scripts can customize these gestures. Try them in the [ten examples](Island.md#run-the-demo).

## Find a control

1. Tap the magnifying glass or press **Ctrl + K**.
2. Type a name or combine a tab, section and control type. Try `character health` to find **Profile → Character → Health**.
3. Tap a result, or use **↑** and **↓** followed by **Enter**. Orion opens the right page, expands its sections and briefly highlights the match.
4. Interact with the highlighted control when you want to change it. Selecting the search result leaves its value alone.

Use **×** to clear the query. To leave search, tap the magnifying glass again, tap **×** with an empty field or press **Esc**.

## Edit a setting

- **Slider** — Tap the track for a quick adjustment or drag sideways for finer control. Start a vertical swipe to scroll the page.
- **Dropdown** — Open the row, scroll the choices and select one.
- **Color picker** — Expand the row. Use the hue strip, then drag inside the color square.
- **Text field** — Enter text and finish editing to submit it.
- **Keybind** — On touch, tap the row to run the action or keep it pressed for a hold action. On a computer, click the row and press the new key to rebind it.

## Interactive components

Try the [Tracker and Gallery example](Components.md#working-example). Start with a vertical swipe over the slider, graph or image to scroll the page.

| Control | How to use it |
| --- | --- |
| Multi-select dropdown | Open the list and tap each choice to select or clear it. Tap the heading to close the list. |
| Range slider | Drag either handle sideways. Tap the track to move the nearest handle. |
| Graph | Hover, tap or drag across the plot to see a point’s label and value. |
| Circular progress | Read the percentage in the center. The ring follows the value set by the script. |
| Confirmation dialog | Review the message and choose an action. Choose **Cancel**, tap outside the panel or press **Esc**. |
| Image carousel | Swipe sideways, drag with a mouse or use the arrows. The counter shows your position. |

## Avatar and 3D previews

Open the profile to inspect your in-game avatar. The same gestures work on [3D viewports](../Documentation.md#3d-viewports) with default controls.

| Action | Touch | Mouse and keyboard |
| --- | --- | --- |
| Rotate | Drag one finger. The model follows your finger up and down. | Hold the left button and drag. The model follows the pointer up and down. |
| Zoom | Pinch or spread two fingers. | Scroll the wheel over the model. |
| Pan | Move two fingers together. | Drag with the right or middle button. |
| Reset | Double-tap. | Double-click. |
| Enter fullscreen | Tap the four corners icon. | Click the four corners icon. |
| Exit fullscreen | Tap **×**. | Click **×** or press **Esc**. |
| Scroll the page | Swipe from the heading or outside the preview. | Use the wheel outside the preview. |

Changes to clothing and accessories appear after the experience applies them to your character. Moving around the game leaves the preview facing the same direction. [Learn how the profile updates](../Documentation.md#profile-avatar).
