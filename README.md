<h1 align="center">Brume for Mailspring</h1>

<p align="center">
  Two light, minimal, pastel themes for <a href="https://getmailspring.com">Mailspring</a>, designed around Apple's Liquid Glass language (macOS 26).
</p>

<p align="center">
  <a href="https://github.com/AlexandreAgrn/mailspring-theme-brume/releases/latest"><img alt="Latest release" src="https://img.shields.io/github/v/release/AlexandreAgrn/mailspring-theme-brume?color=5558c8&label=release"></a>
  <img alt="Ready for Mailspring 2" src="https://img.shields.io/badge/Mailspring-2.0%20ready-f0937a">
  <a href="LICENSE.md"><img alt="MIT license" src="https://img.shields.io/badge/license-MIT-2e7a55"></a>
</p>

<p align="center">
  <img src="screenshots/brume.png" alt="Brume: Mail with the navigation rail, the thread list and a conversation" width="49%">
  <img src="screenshots/brume-ardoise.png" alt="Brume Ardoise: the same window with a slate sidebar and a coral accent" width="49%">
</p>

- 🪻 **Brume**: soft lavender chrome, periwinkle accent.
- 🪨 **Brume Ardoise**: the same theme with a slate sidebar and a coral accent, a nod to the built-in Darkside theme.

Both themes share the exact same rules. Brume Ardoise only redefines color tokens, so layout, spacing, radii and behavior are identical in both.

## ✨ Ready for Mailspring 2

Version 3.0 covers everything Mailspring 2 added, in the same quiet style as Mail:

- **One toolbar for the whole window**: the sidebar's color runs across the top in every section (Mail, Calendar, Contacts, Activity, Views, Preferences), with glass capsules and search fields on it, and content meets it with no frame.
- **Navigation rail**: Mail, Calendar, Contacts, Activity and Views share the sidebar's surface, with the same selection pill.
- **Calendar**: a mini month that belongs to the sidebar (the week on view as a selection pill, today as an accent disc), calendars aligned with the folder rows, and an agenda of small event cards.
- **Contacts**: softer, pastel monograms with ink initials; real photos are untouched.
- **Side panels**: participants, agenda and event details sit on the reading background with their content in cards, and the back link reads as a quiet breadcrumb under the panel title.
- **Toolbar controls**: New Message, New Event and New Contact share one tinted capsule; the activity bell and the panel toggles take the theme's colors.
- **Preferences**: single-chevron menus in the settings pages.

<p align="center">
  <img src="screenshots/calendar.png" alt="Calendar in Brume Ardoise: mini month in the sidebar, week view and agenda" width="49%">
  <img src="screenshots/contacts.png" alt="Contacts in Brume: address books, contact list and a contact card" width="49%">
</p>

## 📦 Install

1. Download `brume.zip` or `brume-ardoise.zip` (or both) from the [latest release](https://github.com/AlexandreAgrn/mailspring-theme-brume/releases/latest) and unzip it, or clone this repository.
2. In Mailspring: **Mailspring > Install Theme...**, then select the `brume` or `brume-ardoise` folder. Both can be installed side by side.
3. Pick the theme in **Preferences > Appearance** (or **Mailspring > Change Theme...**). With "Switch themes with the system", set it as the light theme.
4. **Quit Mailspring completely (Cmd+Q) and relaunch it.** Mailspring keeps a preloaded composer window that only sees themes installed before it opened, and reads sidebar widths and row heights at startup.

To update, repeat steps 2 and 4: installing a new version replaces the previous one.

To remove a theme, pick another one in Preferences > Appearance, quit Mailspring, then delete the theme's folder from Mailspring's `packages` folder:

| System | Folder |
| --- | --- |
| macOS | `~/Library/Application Support/Mailspring/packages` |
| Windows | `%APPDATA%\Mailspring\packages` |
| Linux | `~/.config/Mailspring/packages` |

Built and tested on Mailspring 2.0.3. Mailspring 2.0.3 needs Brume 3.1 or later: with Brume 2.4.0 to 3.0 active, it does not start. If you are locked out, quit Mailspring, replace the `brume` or `brume-ardoise` folder in the folder above with the one from the latest release, then relaunch.

Mailspring 1.26 is no longer tested: use [Brume 2.4.1](https://github.com/AlexandreAgrn/mailspring-theme-brume/tree/v2.4.1) there.

## What's inside

<p align="center">
  <img src="screenshots/message-details.png" alt="Message header with the details sheet open and the Unsubscribe capsule">
</p>

### Look

- **Glass only where it belongs**: popovers, menus, search suggestions and dropdowns are frosted glass; content (message list, messages) stays opaque.
- **Concentric radii** on a single scale (6, 8, 10, 14, 20pt and capsules).
- **Light motion**: folder icons make a small gesture when you open them (mail drops into the inbox, the Sent plane takes off, the trash wobbles), capsules give slightly under the click, the star pops when you follow a thread, the activity bell rings, hover actions slide in, folders welcome dragged messages, and conversations, replies and empty folders rise gently into place. CSS only, 120 to 620ms, and off when Reduce motion is on.
- **Thin-line icons**: about seventy of Mailspring's icons are redrawn in one consistent thin-stroke style (sidebar, reply, forward, spam, read state, print, attachments, search, empty folders and more), sized and centered on a single grid.

### Mail

- **Sidebar**: resizable from 200 to 420pt (instead of 165 to 250pt), 32pt rows, right-aligned counters, traffic lights centered on the toolbar axis. Account sections collapse with a click on their title, and their collapse and add-folder buttons stay in view.
- **Message list**: rounded selection pills, subtle inset separators, visible checkboxes aligned with the unread dot, a gray star on hover to follow a thread.
- **Search fields**: one clean field in Mail, Calendar and Contacts, aligned with the list's selection pills, with an accent ring when focused and search operators (`is:`, `in:`...) in the accent color. Clicking anywhere in the toolbar closes the suggestions. The Unread view's options gear is hidden: its setting lives in Preferences > Mail.
- **Reading pane**: messages as cards, the reply area attached to the last card. Sender, date, reply and Unsubscribe on a single line; a chevron opens a clean details sheet (recipients, subject, folders). The Participants panel switcher is a quiet title with a menu chevron.
- **Message features**: read receipts as a capsule ("2 opens") with a clean "Opened by" list, calendar invitation cards in the theme's soft tint, and palette-matched phishing, reminder and translation banners. Find in thread (Cmd+F) becomes a capsule search field.
- **Attachments**: one card per file with a hairline border, the thumbnail clipped to the card, and round preview, download and remove buttons.
- **Sync activity**: "Checking for mail" becomes a card with a thin spinner at the bottom of the sidebar.

### Composer

<p align="center">
  <img src="screenshots/composer.png" alt="New Message window with the formatting bar under the subject and the capsule action bar" width="60%">
</p>

Every line of the header starts on the same edge: recipients, sender, subject, then the formatting bar, which stays in view while you scroll, without jumping. The actions sit in a floating capsule with round icon buttons; in a narrow reading pane, Send becomes an icon so the inline reply keeps its actions on one line. Quoted text in a calm gray with a soft accent bar; the From, signature and Send menus open cleanly above everything.

### A few touches that need code

- **Click to deselect**: clicking an empty background (under the list, under the folders or around the message) closes the open message; under the list, it also clears the checked threads. The message stays open while text is selected or a reply is in progress. Clicking anywhere else removes the keyboard cursor frame.
- **Sync button**: a "Sync New Mail Now" capsule at the top right of the window, same as F5.
- **Sender address in Spam**: in the Spam (Junk) folder only, the sender's address appears under their name, local part muted and domain in full weight. When an address is too long, the start fades out and the end of the domain stays visible; the full address is in the tooltip.

These three are the only parts that need code (a small `lib/main.js`, loaded with the theme and removed when you switch themes).

### Accessibility

Respects Reduce transparency, Reduce motion and Increase contrast. Text colors meet WCAG AA.

## 🎨 Customize

Everything is driven by tokens in `styles/ui-variables.less`:

- accent: `@brume-accent`;
- sidebar width bounds: `@brume-sidebar-min-width`, `@brume-sidebar-max-width`;
- list row heights: `@brume-thread-row-wide`, `@brume-thread-row-narrow`;
- follow the macOS accent color (Brume only): see the comment in `styles/index.less`.

Mailspring reads the widths and row heights at startup: relaunch it after changing them.

To make your own color variant, copy `brume-ardoise`, rename it in `package.json` (`name` and `displayName`), and change the color tokens in the "Ardoise" block at the end of `styles/ui-variables.less`. Each theme folder has its own README with the palette, the design principles and the token reference.

## Known limitations

- Mailspring's window is opaque, so the desktop does not show through the sidebar as in native apps.
- Designed and tested on macOS. It works on Windows and Linux too, but the toolbar capsules only appear on macOS.
- Buttons that a plugin adds to the toolbar take the toolbar's color. If a plugin sets its own text color, they can be hard to read on Brume Ardoise's dark toolbar: [open an issue](https://github.com/AlexandreAgrn/mailspring-theme-brume/issues) with its name.
- Spam addresses show in the wide list layout only (list mode, or a message list wider than 540pt). Mailspring's narrow layout has no room for them.
- Email bodies keep their own formatting: Mailspring renders them in an isolated frame that themes cannot reach.
- The account setup window always uses Mailspring's default look: Mailspring disables themes there on purpose.

Screenshots show fictional demo accounts and messages.

## 🧩 Companion plugins

Four plugins made to sit naturally in Brume and Brume Ardoise: they take the theme's accent color. They work with any other theme too. Everything happens on your computer, and none of them makes network requests.

<table>
  <tr>
    <td width="50%" valign="top">
      <a href="https://github.com/AlexandreAgrn/mailspring-sign-in-codes"><img src="https://raw.githubusercontent.com/AlexandreAgrn/mailspring-sign-in-codes/main/docs/preview.png" alt="Sign-in Codes: code pill in the thread list, Copy button in the message header and on the notification"></a>
      <p><b><a href="https://github.com/AlexandreAgrn/mailspring-sign-in-codes">Sign-in Codes</a></b><br>Spots one-time codes in incoming mail and puts them one click away: before the subject, in the message header and on the notification. A copied code leaves the clipboard after 90 seconds.</p>
      <p><a href="https://github.com/AlexandreAgrn/mailspring-sign-in-codes/releases/latest">Get Sign-in Codes</a></p>
    </td>
    <td width="50%" valign="top">
      <a href="https://github.com/AlexandreAgrn/mailspring-tracker-blocker"><img src="https://raw.githubusercontent.com/AlexandreAgrn/mailspring-tracker-blocker/main/docs/message.png" alt="Tracker Blocker: a line above the message names the trackers that were blocked"></a>
      <p><b><a href="https://github.com/AlexandreAgrn/mailspring-tracker-blocker">Tracker Blocker</a></b><br>Blocks tracking pixels in the mail you receive and names who was tracking you. Other images keep loading, and links lose their tracking parameters.</p>
      <p><a href="https://github.com/AlexandreAgrn/mailspring-tracker-blocker/releases/latest">Get Tracker Blocker</a></p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <a href="https://github.com/AlexandreAgrn/mailspring-winmail-reader"><img src="https://raw.githubusercontent.com/AlexandreAgrn/mailspring-winmail-reader/main/docs/files.png" alt="Winmail Reader: the files found inside winmail.dat"></a>
      <p><b><a href="https://github.com/AlexandreAgrn/mailspring-winmail-reader">Winmail Reader</a></b><br>Opens the winmail.dat attachments sent by Outlook: the real files, meeting invitations and text hidden inside.</p>
      <p><a href="https://github.com/AlexandreAgrn/mailspring-winmail-reader/releases/latest">Get Winmail Reader</a></p>
    </td>
    <td width="50%" valign="top">
      <a href="https://github.com/AlexandreAgrn/mailspring-send-check"><img src="https://raw.githubusercontent.com/AlexandreAgrn/mailspring-send-check/main/docs/settings.png" alt="Send Check: the list of checks in the preferences"></a>
      <p><b><a href="https://github.com/AlexandreAgrn/mailspring-send-check">Send Check</a></b><br>A last look before a message leaves: missing attachment in nine languages, look-alike address, unusual account, too many visible recipients.</p>
      <p><a href="https://github.com/AlexandreAgrn/mailspring-send-check/releases/latest">Get Send Check</a></p>
    </td>
  </tr>
</table>

## 🛠️ Contributing

Edit Brume's rules in `brume/styles/partials/`, then run:

```sh
scripts/check.sh --sync
```

It copies Brume's partials and `lib/main.js` into Brume Ardoise, then checks that both themes share the same rules, tokens and version. With `MAILSPRING_SRC` pointing to a checkout of Mailspring's sources at the targeted version, it also compiles both themes (see the comments at the top of the script). Theme-specific colors go in the "Ardoise" block of `brume-ardoise/styles/ui-variables.less` only.

To try a change, install the theme folder (see Install), or edit the installed copy in Mailspring's `packages` folder and use **Developer > Reload**.

## 💬 Feedback

Spotted something off, or a Mailspring screen the theme misses? [Open an issue](https://github.com/AlexandreAgrn/mailspring-theme-brume/issues) with a screenshot. And if Brume makes your inbox a calmer place, a ⭐ on the repo helps other Mailspring users find it.

## Credits

Brume Ardoise's slate and coral palette is inspired by Darkside by Jamie Wilson, one of Mailspring's built-in themes (MIT). Built on the [Mailspring Theme Starter](https://github.com/Foundry376/Mailspring-Theme-Starter).

## License

MIT
