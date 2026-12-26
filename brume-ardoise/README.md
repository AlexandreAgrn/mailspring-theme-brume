# Brume Ardoise

A color variant of Brume for Mailspring: the slate sidebar and coral accent of Darkside. Its rules are exactly Brume's; only color tokens change.

## Install

1. **Mailspring > Install Theme...**, then select the `brume-ardoise` folder.
2. **Preferences > Appearance** (or **Mailspring > Change Theme...**), then "Brume Ardoise".
3. **Quit Mailspring completely (Cmd+Q) and relaunch it**, or the first "New Message" window keeps the default theme.

Built and tested on Mailspring 2.0.3. Mailspring 2.0.3 needs Brume 3.1 or later: with Brume 2.4.0 to 3.0 active, it does not start. On Mailspring 1.26, keep version 2.4.1.

Brume and Brume Ardoise can be installed side by side: switch from one to the other with Change Theme....

## What differs from Brume

Colors only, all redefined in the "Ardoise" block at the end of `styles/ui-variables.less`:

- sidebar, navigation rail and toolbar (full width) in Darkside's slate `#2f2e42`, light text, white selection on a translucent pill, selected icon and counters in coral (the selected row's counter in white);
- toolbar capsules and search fields in dark glass, with search operators and the focused magnifier in a lighter coral (4.9:1 on the field);
- the create button (New Message, New Event, New Contact) as a coral-tinted capsule with a coral icon and a white label;
- coral accent: pastel for fills, deep for text on light backgrounds;
- reading pane and side panels tinted with slate (`#f5f5f7`);
- menus: selection as a soft coral fill with ink text (pastel coral cannot carry white text).

Geometry, typography, margins, radii, shadows and behavior are identical to Brume, element by element.

## Palette

| Role | Color | Contrast |
|---|---|---|
| Sidebar | `#2f2e42` | |
| Sidebar text | `#b9b8cc` | 6.8:1 on the sidebar |
| Sidebar headings | `#b9b8cc` at 78% | 4.5:1 on the sidebar |
| Selection | white | 13.2:1 |
| Pastel coral (fills, accents on slate) | `#f0937a` | 5.8:1 with slate text on it, 5.8:1 on the sidebar |
| Deep coral (text on light) | `#b24e37` | 5.2:1 on white |
| Reading | `#f5f5f7` | |

Pastel coral never carries white text (2.3:1, unreadable): the Send button, filled counters and menus use slate text. Deep coral is never used on the slate (2.5:1).

## Customize

- **Sidebar width**: `@brume-sidebar-min-width` and `@brume-sidebar-max-width` (200 to 420pt, instead of 165 to 250pt). **Row height** of the list: `@brume-thread-row-wide` and `@brume-thread-row-narrow`. Mailspring reads these values at startup: relaunch it after changing them.
- **Colors**: the "Ardoise" block at the end of `styles/ui-variables.less`. The other tokens (geometry, radii, shadows) are documented in Brume's README.

Behavior (click to deselect, sync button, sender address in Spam, `lib/main.js`) is the same as in Brume.

## Known limitations

- Does not follow the macOS accent color.
- Brume's limitations apply (opaque window, no refraction).
