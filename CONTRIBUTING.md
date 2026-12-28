# Contributing to Orion Classic Mobile

[Home](README.md) · [Setup](README.md#quick-start) · [Controls](docs/Controls.md) · [API reference](Documentation.md)

## Make a change

1. Start a working branch from `classic-mobile`. Select `classic-mobile` as the base when opening your pull request.
2. Keep the [source](source) path stable. Existing projects load that file directly. Use the [quick start](README.md#quick-start) with your edited copy to check the result.
3. Update [Documentation.md](Documentation.md) when a public method, default or callback changes. Update the [controls guide](docs/Controls.md) for gesture changes and the [icon list](docs/Icons.md) for catalog changes.

## Check the affected features

Try the relevant rows on a phone or tablet and a computer. For a layout change, include both portrait and landscape. If you used a simulator, mention it in the test notes.

| Try this | Expected result |
| --- | --- |
| Run the quick start and tap **Alerts** twice. | The label changes to **Alerts on**, then back to **Alerts off**. |
| Find the toggle with the magnifying glass or **Ctrl + K**. Select it with a tap or **Enter**. | Orion reveals the toggle and keeps its value. |
| Scroll a long page, collapse the sidebar and open the profile twice. | The original tab, selection and scroll position return. |
| [Create two windows](Documentation.md#multiple-windows). Move, resize, minimize and restore one of them. | The other window keeps its position and settings. |
| Rotate a model, pinch or scroll to zoom, then enter and exit fullscreen. | Only the chosen view moves. Swiping outside the preview scrolls the page again. |
| Close a window, restore it and then call `OrionLib:Destroy()`. | Closing preserves its controls. Destroying removes the entire interface. |

## Describe the result

Include the steps to reproduce the original problem, what changed, which devices or simulators you tested and anything still unverified. For layout changes, a cropped screenshot can help. Hide usernames, user IDs and server details before sharing.
