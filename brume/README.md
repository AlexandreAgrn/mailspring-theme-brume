# Brume

A light theme for Mailspring: minimal, pastel, designed around the Liquid Glass language of macOS 26.

## Install

1. **Mailspring > Install Theme...**, then select the `brume` folder (Mailspring copies it into its packages).
2. **Preferences > Appearance** (or **Mailspring > Change Theme...**), then "Brume". With "Switch themes with the system", set it as the light theme.
3. **Quit Mailspring completely (Cmd+Q) and relaunch it.** Mailspring keeps a preloaded composer window that only sees the themes present when it opened: without a restart, the first "New Message" window shows the default theme.

Built and tested on Mailspring 2.0.3. Mailspring 2.0.3 needs Brume 3.1 or later: with Brume 2.4.0 to 3.0 active, it does not start. On Mailspring 1.26, keep version 2.4.1.

To iterate on the theme: edit the installed copy in `~/Library/Application Support/Mailspring/packages/brume/styles`, then **Developer > Reload**.

## Principles

| Liquid Glass principle | In Brume |
|---|---|
| Glass is for floating layers only | Popovers, menus, search suggestions: frosted light glass. Content (list, messages) stays opaque. |
| No glass on glass | Inner backgrounds of menus are cleared inside glass layers. |
| Concentric radii | A single scale, 6 / 8 / 10 / 14 / 20pt plus capsules; inner radius = outer radius - inset (layer 14, inset 6, pill 8). |
| Content to the edge, no hard separators | Content meets the toolbar with no frame or line; in the side panels, inset dividers inside cards. |
| Capsule controls | Buttons, search, tokens, Send button, composer sender, switches, Undo toast. |
| Calm toolbars | Composer: the formatting bar is a line of the header, under the subject, and stays in view while scrolling (without jumping); the actions sit in a capsule at the bottom. |
| Centered window buttons | Centered on the toolbar axis, left margin equal to the vertical margin (16pt). |
| Rare accent | Periwinkle, kept for selection, the primary button, links and search operators. |
| One surface for the chrome | Mailspring 2: navigation rail, sidebars and toolbar on the sidebar's tint, across the full width and in every section; capsules and search fields in the bar's glass (`@brume-chrome-*`). |
| Restrained motion | Short responses to gestures (press, star, drop, opening a thread, empty page), CSS only, opacity and transform only; nothing while scrolling. |
| System accessibility settings come first | Reduce transparency, Reduce motion, Increase contrast. |

## Palette

| Role | Color | Contrast |
|---|---|---|
| Text | `#1f2230` | 15.8:1 on white |
| Secondary text | ink at 72% | 5.9:1 |
| Tertiary text, icons | ink at 64% | 4.5:1 on every light surface |
| Accent (ink) | `#5558c8` | 5.8:1 on white |
| Chrome surface | `#f2f1f8` | |
| Content | `#ffffff` | |
| Reading | `#f7f7fb` | |
| Sage, peach, rose, sky | `#2e7a55`, `#a2561f`, `#b13a4e`, `#2d6c9c` | AA on white |
| Dark sage and peach | `@brume-sage-strong`, `@brume-peach-strong` | AA on their pastel fills |

Pastel fills (selection, hover) are computed from the accent with `color-mix()`: changing the accent recolors everything.

## Customize

- **Sidebar width**: `@brume-sidebar-min-width` and `@brume-sidebar-max-width` (200 to 420pt, instead of 165 to 250pt). **Row height** of the list: `@brume-thread-row-wide` and `@brume-thread-row-narrow`. Mailspring reads these values at startup: relaunch it after changing them.
- **Accent**: `@brume-accent` in `styles/ui-variables.less`.
- **Follow the macOS accent color**: in `styles/index.less`, replace `--brume-accent: @brume-accent;` with `--brume-accent: var(--system-accent, @{brume-accent});`. Fills, the primary button and focus rings will follow.
- **Glass opacity**: `@brume-glass-fill` (72% by default) and `@brume-glass-fill-dense` (92%, search suggestions).

## Design system

Every rule (`styles/partials/`) uses only tokens defined in `styles/ui-variables.less`. A color variant only redefines tokens: that is how Brume Ardoise is built, and its rules are exactly Brume's.

| Family | Tokens |
|---|---|
| Palette | `@brume-ink`, `@brume-canvas`, `@brume-paper`, `@brume-mist`, `@brume-accent`, `@brume-accent-ink`, `@brume-on-accent`, pastel inks (`@brume-sage`, `@brume-rose`...) |
| Neutrals | `@brume-fill-subtle` (4%), `@brume-fill` (6%), `@brume-fill-opaque`, `-opaque-strong`, `-opaque-pressed`, `@brume-hairline` (8%), `@brume-hairline-strong` (14%), `@brume-icon` (64%), `@brume-control-border` (30%), `@brume-scroll` |
| Derived accent | `@brume-accent-soft`, `@brume-accent-softer`, `@brume-accent-sidebar`, `@brume-accent-ring` (computed at runtime from `--brume-accent`), `@brume-search-focus-ring` |
| Radii | `@brume-radius-xs` 6, `-s` 8, `-m` 10, `-l` 14, `-xl` 20, `@brume-capsule` |
| Glyphs | `@brume-glyph-*`: 1.2pt thin stroke at display size, 24 grid, used as masks (the color comes from the element's background) |
| Shadows | `@brume-ring`, `@brume-card-shadow`, `@brume-card-shadow-down`, `@brume-capsule-edge`, `@brume-glass-*` |
| Sidebar and chrome | `@brume-sidebar-*` (background, text, icons, counters, hover, selection, drag and drop, activity card, spinner, offline badge), `@brume-toolbar-bg` (detached windows), `@brume-compose-*` (create button), `@brume-chrome-*` (capsules, search fields, operators and clear button on the rail-colored toolbar) |
| Menus | `@brume-menu-selected-bg`, `-text`, `-secondary` |
| Dimensions | `@brume-sidebar-gutter` 16, `-pill-inset` 8, `-row-height` 32, width bounds, list row heights |

## Structure

```
lib/
  main.js                  click to deselect, sync button, sender address in Spam
styles/
  ui-variables.less        tokens only (imported by all of Mailspring)
  theme-colors.less        colors of the preview in the theme picker
  index.less               entry point
  partials/
    glass.less             floating layers, menus
    surfaces.less          dimensions, column tints, the main window's toolbar
                           (.brume-on-chrome()), scrolling
    toolbar.less           toolbar, window buttons, create button, activity bell
    sidebar.less           sidebar, rail, collapsible section titles, account switcher
    thread-list.less       pills, separators, checkboxes, unread dot, swipe
    message-list.less      message cards, reply area, side panels
    controls.less          buttons, fields, focus, search
    composer.less          "New Message" window and inline replies
    components.less        suggestions, tokens, attachments, toasts, banners,
                           snooze, switches, preferences, mini month
    glyphs.less            thin-stroke glyphs (generated, one variable per size)
    icons.less             Mailspring's icons replaced by these glyphs
    features.less          Mailspring features: invitations, banners, find in
                           thread, spell check, send later, empty folders
    preferences.less       Preferences lists and panels, theme picker, Pro
                           windows, tutorial
    motion.less            motion: capsule press, star, drop, entrances
    accessibility.less     system settings
```

## Behavior

A click in the empty area of the list closes the open message and clears the checked threads. A click on the empty background of the sidebar or of the reading pane closes the open message only, unless text is selected, the click leaves a text field, or a reply is in progress. A click elsewhere in the window removes the keyboard cursor frame. In the list layout, an open message stays open. Mailspring does not handle these clicks.

A "Sync New Mail Now" button is added at the top right of the window (at the end of the search ribbon in list layout): it sends the same command as F5.

In Spam (Junk), and only there, the sender's address shows under their name: local part muted, domain in bold. When it is too long, the address fades out from its start and the end of the domain stays readable; the full address is in the tooltip. Wide layout only (list mode, or a list wider than 540pt): Mailspring's narrow layout has no room for it.

These three behaviors are the only ones that need code (`lib/main.js`, loaded when the theme is activated and removed when you switch themes).

## Known limitations

- Mailspring's window is opaque: the desktop does not show through the sidebar, unlike native apps. A theme cannot turn on Electron's vibrancy.
- No refraction ("lens" effect): CSS can only blur, which stays more readable anyway.
- Email bodies are untouched: Mailspring shows them in an isolated frame that themes cannot reach.
- Account setup window: Mailspring turns themes off there on purpose.
- Designed for macOS. On Windows and Linux it works, but the toolbar capsules are macOS only.
