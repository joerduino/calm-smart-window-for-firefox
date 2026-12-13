# Calm Smart Window for Firefox

[![Checks](https://github.com/joerduino/calm-smart-window-for-firefox/actions/workflows/checks.yml/badge.svg)](https://github.com/joerduino/calm-smart-window-for-firefox/actions/workflows/checks.yml)

A calmer new tab for Firefox's **Smart Window**: the photo of the day or the background you choose, your clocks and weather, your shortcuts, a quiet news reader, and a few fixes, in one script.

![The Smart Window new tab with a photo of the Himalayas, a big clock with other cities top left, the weather top right and a bar of shortcuts under the box](docs/photo-view-dark.png)

| What | Details |
|---|---|
| **Photo of the day** | Bing's image of the day fills the new tab. Your first clock sits large in the top left with your other cities and their time difference below it, the weather in the top right, and the photo's story in the bottom left: click it for Bing's description and links. A new photo comes each day. |
| **Your background** | Right-click the empty page (the photo or the wallpaper) to choose: **Photo of the day (Bing)**, one of **Firefox's wallpapers** (the pictures Firefox's classic new tab offers, by group; the ones that come in a dark and a light version follow your system's appearance), a **Custom image…** of your own (it's copied into your Firefox profile, so it stays if you move or delete the original), or **Firefox's plain look**. The current one is marked. It changes only the background: the clocks, the weather, the box, the shortcut bars and the buttons stay where they are. Only the photo's story (bottom left) belongs to Bing's photo. |
| **Readable on any background** | The text on the background (the clocks and weather, the Firefox wordmark, History and Chats, the round button) stays white, with a thin halo around its letters that grows only where the image behind is light (no patch on the image); only where white has almost no contrast of its own does it turn near-black. It's measured on the image itself, and the clock card and the weather always share one tone. On Firefox's plain look it's measured on the page itself. |
| **News reader** | The round button in the bottom right opens your news feeds full screen. **Today** is a short edition that ends: up to six stories from different sources, then a few headlines from each source, then "You're all caught up". **This week** goes day by day. The switch at the top picks how: **Latest** shows everything new, with the stories you opened dimmed; **Unread** leaves out what you've opened, in every view and every tab, so the same unread list follows you, and **This week** becomes **All unread**: everything you haven't opened from the last 30 days, with **Mark all as read** at the end. The reader saves every story it gets for 30 days, so the backlog outlasts the two or three days a busy feed carries (it can only save what arrives while Firefox is open with a Smart Window tab: a feed has no history). Save a story with its bookmark to find it in **Saved**. Pick a source or one of the topics your feeds tag most; hide a topic you don't want with its **×**. Press Esc or the minimize button to close it. |
| **Your sources** | It starts with TechCrunch, The Verge, Firefox's own blog and Ars Technica. Each source shows its logo (or, for a site without one, its own favicon in grey). In the reader, **Add source** takes a feed's address or just a site's (like `engadget.com`: the reader finds the feed the site links to); the **×** next to a source removes it from your list, with **Undo** right there. Up to 12. |
| **Corner button** | Right-click the round button to make it **News** (the reader) or **Checklist** (your checklist in a panel above the button). Its icon and tooltip follow. |
| **Widgets** | World clocks and weather. Click or right-click the clocks or the weather to set them up (add, remove or reorder cities, 24h/12h, city or "where you are", °C/°F). The first city in your list is the big clock. A checklist and a news card can join them ([settings](#settings)). |
| **Shortcut bars** | Your sites under the Smart Window box: one bar, two bars side by side, or four bars in two rows of two, each with its own list of up to 8; each row of bars sits centred under the box. Drag a shortcut to move it within its bar or into another (a full bar won't take it; Esc cancels). They start empty: point at the space under the box and click **Add shortcuts**. The gear beside a bar edits it (add, change, remove, reorder, and the number of bars); right-click a bar for the same. With fewer bars, the hidden bars keep their shortcuts and bring them back when you add bars again. Firefox's own row of big site tiles is turned off ([how to bring it back](#settings)). |
| **Glass** | The Smart Window box and the shortcut bars are tinted glass that lets the background show through: light glass on a light part of the photo or wallpaper, dark glass on a dark part, measured like the text (in a conversation, and on Firefox's plain look, the box follows your system). The full-page chat gets matching colors and readable code blocks, quotes and links. |
| **No suggestion pills** | Firefox's row of suggestion pills under the Smart Window box ("Write a first draft", "Pick up …" from your browsing) is hidden, so the page stays quiet. |
| **Firefox heading** | Firefox's logo and wordmark instead of the "Smart Window" heading. |
| **Still placeholder** | The Smart Window box cycles its hints with an animation that keeps Firefox repainting about 200 times a second (up to ~40% CPU while the tab is open). The first hint now stays still. |
| **Cursor in the address bar** | A new tab puts the cursor in the address bar, not in the Smart Window box. |
| **Chat next to the page** | With the sidebar on the right, Firefox puts the Smart Window chat on the far left. It goes back next to the page. |
| **Unload idle tabs** | Tabs you haven't looked at for 10 minutes are unloaded to free memory, with Firefox's own rules: never the current tab, a pinned tab, or a tab playing sound or using the camera or microphone. They reload when you click them. |

The news reader:

![The news reader: Today with a large lead story and two more beside it, sources and topics in a sidebar](docs/news-reader-dark.png)

Right-click the background to change it. Only the background changes: the clocks, weather, box and shortcuts stay where they are.

![The background menu open over one of Firefox's winter wallpapers: Photo of the day (Bing), Firefox wallpapers with its groups (Firefox, Photographs, Abstract, Night sky), Custom image, Firefox's plain look](docs/background-menu-dark.jpg)

Right-click the round button in the corner to make it open your checklist instead of the news:

<img src="docs/checklist-dark.png" width="393" alt="The checklist panel above the round button: an Add an item field and one open item, with a count of items left">

Four shortcut bars, in two rows of two:

![Four glass shortcut bars under the box in two rows of two, each bar as wide as its icons](docs/shortcut-bars-dark.png)

The page also follows your system's light mode: on the photo the box and the shortcut bars turn light and the text on the photo stays white; on a light wallpaper or Firefox's plain look by day, the text on the background turns dark. Right after installing, before you set anything up, the page shows one clock and the weather for where you are (or the city of your time zone), and no shortcuts yet: **Add shortcuts** shows when you point under the box.

## Requirements

- Firefox with Smart Window turned on, on **macOS** or **Windows**. Tested with Firefox 162 on macOS. On every change, and every week, GitHub installs it on a Windows and a macOS machine, starts Firefox and checks that the script loads (the **Checks** badge above). If something doesn't work for you, please [open an issue](../../issues).
- Not for the Microsoft Store version of Firefox, which can't be changed. Get Firefox from [firefox.com](https://www.firefox.com).
- On Linux, see [Manual install](#manual-install) (untested).

## Install

Download this repository (**Code → Download ZIP**) and unzip it. Then:

**macOS.** In Terminal, run the installer from that folder:

```bash
sh install.sh
```

For a Firefox that isn't in `/Applications` (Nightly, Developer Edition), pass its path: `sh install.sh "/Applications/Firefox Nightly.app"`. If it says it has no permission, run `sudo sh install.sh`. Then quit Firefox completely (Cmd+Q) and open it again.

**Windows.** Double-click **`install-windows.cmd`**. It finds Firefox, asks for administrator permission (Firefox lives in Program Files) and copies two files. If Windows warns that the file comes from the internet, confirm that you want to run it. Then close every Firefox window and open it again. For a Firefox in another folder: `install-windows.cmd -FirefoxDir "D:\Apps\Mozilla Firefox"`.

To check that it worked, open `about:config` and search for `smartwindow.tweaks`. The settings listed below should appear.

**Firefox updates:** Firefox's own updates keep the script. Run the installer again only if you reinstall Firefox from a fresh download, or after editing the script.

**Updating.** Install the new version the same way, over the old one: your settings, shortcuts, sources, saved stories and checklist stay.

**Coming from Smart Window Tweaks?** This is its new version: install it the same way, over the old one. Your shortcuts (they become the first bar), clocks, weather city, wallpapers and checklist carry over. Three things change unless you set them yourself: the photo of the day is on, the clocks and weather sit in the top corners on every background, and the checklist is no longer a card under the box (its items are kept: right-click the round button and choose **Checklist**, or add `notes` to `widgets`).

## Settings

Everything is in `about:config`, under `smartwindow.tweaks.*`. Changes apply right away, except where noted. To go back to a default, click the reset arrow next to the setting.

| Setting | Default | What it does |
|---|---|---|
| `wallpaper.photo` | `bing` | `bing` = Bing's photo of the day as the background. Empty = the wallpaper below. Only the background changes. The background menu (right-click the page) sets this and the `wallpaper` settings for you. |
| `wallpaper.photo.market` | `en-US` | Bing's edition (like `en-GB`, `de-DE`, `ja-JP`): it picks the photo and the language of its story. Used at the next check (within 2 hours). |
| `wallpaper.photo.today` | empty | The current photo and its story, saved by the script. Leave it alone. |
| `widgets` | `clocks,weather` | Which widgets show, and in what order: `clocks`, `weather`, `notes` (a checklist), `news` (a news card under the others). Empty = none. |
| `widgets.shortcuts.layout` | `1` | How many shortcut bars: `1`, `2` (side by side) or `4` (two rows of two). Easier to change from a bar's gear or right-click. |
| `widgets.shortcuts` | `[]` | The first bar's shortcuts, as JSON `[{"name": "…", "url": "…"}]`, up to 8. Easier to edit from the page. |
| `widgets.shortcuts.2`, `.3`, `.4` | `[]` | The other bars' shortcuts, the same way. A bar the layout hides keeps its list. |
| `widgets.clocks` | empty | Your clocks (set from the page). Empty = the clocks of Firefox's classic new tab, or your own time zone. The first one is the big clock. |
| `widgets.clocks.hour12` | `false` | 12-hour clocks. |
| `widgets.weather.place` | empty | Weather city (set from the page). Empty = where you are. |
| `widgets.weather.units` | `c` | `c` or `f`. |
| `widgets.news` | TechCrunch, The Verge, Firefox, Ars Technica | Your news sources, as JSON `[{"name": "…", "url": "…"}]`, up to 12. Easier to change from the reader: **Add source** takes a feed's address or a site's, **×** removes one. If you change it, your list stays yours: new versions don't replace it. |
| `widgets.news.mode` | `latest` | The reader's switch: `latest` (everything new, read stories dimmed) or `unread` (only what you haven't opened). Easier to change at the top of the reader. |
| `widgets.news.topics.hidden` | `[]` | Topics you hid in the reader (lowercase). Remove one to see it again. |
| `widgets.news.source` | empty | The news card's source: one feed's address, or empty for all of them. Set from the card. |
| `widgets.news.saved`, `widgets.news.read`, `widgets.news.readBefore` | (created when used) | Stories you saved (newest 100), stories you opened (dimmed in the reader, left out in Unread mode; last 800), and the time of your last **Mark all as read** (everything published before it counts as read). |
| `widgets.notes`, `widgets.notes.completedOpen` | `[]`, `false` | The checklist itself (the widget's and the corner button's are the same list). |
| `cornerButton` | `news` | The round button in the bottom right: `news` opens the reader, `notes` the checklist. Right-click the button to switch. |
| `wallpaper` | `firefox-desert-dark` | The background when the photo of the day is off, in dark mode: the name of one of Firefox's own wallpapers, a path (`~/Pictures/sky.jpg`, `C:\Users\you\Pictures\sky.jpg`), a `file://` URL, or an `https://` image (downloaded once and kept in your profile). **Custom image…** in the background menu puts a copy of your image in the profile and its path here. Empty = Firefox's own look. |
| `wallpaper.position` / `.dim` / `.theme` | `center left` / `0.3` / `dark` | CSS position of the image, how much to darken it (0 to 1) so text stays readable, and the color scheme over it (the glass and the full-page chat): `dark` (for dark images) or `light`. The text on the page picks white or dark from the image itself. |
| `wallpaper.light` (+ `.position`, `.dim`, `.theme`) | `firefox-desert-light` (+ `center left`, `0`, `light`) | The same for light mode. Empty = use the dark-mode set all the time. |
| `hideSuggestions` | `true` | Hides the suggestion pills under the Smart Window box. `false` = Firefox's pills. |
| `firefoxHeading` | `true` | Firefox's logo instead of the Smart Window heading. |
| `focusAddressBar` | `true` | Cursor in the address bar on a new tab. Read when a tab opens. |
| `unloadTabsAfterMinutes` | `10` | Minutes before an idle tab is unloaded. `0` = never. |
| `debug` | `false` | Also writes `smartwindow-tweaks.log` in your profile folder. |

One Firefox setting also gets a new default: **`browser.newtabpage.activity-stream.feeds.topsites`** is `false`, which hides Firefox's own row of big site tiles (Wikipedia, YouTube…). Set it to `true` to see them again. It's only a default, so your choice wins, and it goes back to Firefox's default when you uninstall.

The still placeholder, the chat position, the glass and the chat's styling (readable code blocks, quotes and links, no blur strip under its buttons) have no setting: remove the script to undo them.

## What goes online

These requests go out from your browser. The photo, the feeds and the articles' preview images are fetched without cookies.

- **Bing** (`www.bing.com`), for the photo of the day: a small request (only the edition, like `en-US`, is sent) for today's photo and its story, when a new tab opens and at most every 2 hours, and the photo itself (about 3 MB) once a day. It uses the same endpoint bing.com's own home page reads, which **Microsoft doesn't document**: if it changes, the last photo stays and the rest keeps working until the script is updated. The photo is saved in a `smartwindow-tweaks-photo` folder in your Firefox profile (today's and the one before). Bing's caption and the photo's copyright line are shown on the page, and the story's links go to bing.com. Turn it off with `wallpaper.photo` empty.
- **Your news sources**, every 30 minutes while a Smart Window tab is open (every 10 minutes while the reader is open, and when you click refresh). By default: `techcrunch.com`, `www.theverge.com`, `www.firefox.com` and `arstechnica.com`; any source you add goes on that list. For a source with no logo in the script (The Verge, say), its site's favicon is fetched once, without cookies (`/favicon.ico`, or the icon the home page names), and kept in a `smartwindow-tweaks-icons` folder in your Firefox profile. When you add a site rather than a feed, its page is read once to find the feed it links to. For a story whose feed has no picture, the reader reads the article's page for its preview image, only for stories on screen. Pictures load from the news sites' own image servers through Firefox's built-in image loader. The stories the reader gets are kept for 30 days (text only: title, link, date, summary line, picture address; about half a kilobyte each, at most 3,000) in a `smartwindow-tweaks-news.json` file in your Firefox profile; nothing extra is downloaded for that.
- **Mozilla's wallpaper server**, for Firefox's own wallpapers (the ones you pick in the background menu, and the desert pair that is the wallpaper default) and the server of any `https://` wallpaper you set. They aren't included in this repository: each one is downloaded once, at startup or when first needed, checked against the fingerprint in Mozilla's wallpaper list, and kept in a `smartwindow-tweaks` folder in your Firefox profile. Until then, the page shows Firefox's normal look. The list of wallpapers comes from Firefox's own copy of Mozilla's list. A custom image never leaves your computer.
- **Mozilla's weather service** (AccuWeather), the same one Firefox's classic new tab uses. Every 30 minutes while a Smart Window tab is open.
- **[Open-Meteo](https://open-meteo.com)** for city search, for the weather when Mozilla's service has nothing for your city, and, when Mozilla can't tell where you are, once per session to find your time zone's city.
- **[OpenStreetMap Nominatim](https://nominatim.openstreetmap.org)**, once per city (the one you choose, or your time zone's city once per session), to get its region code.

"Where you are" comes from Mozilla's location service where Firefox has it on. Elsewhere it uses the city of your system's time zone, and you can pick another city from the weather panel. Nothing else leaves your computer: your shortcuts, sources, saved stories, checklist, custom image and settings live in your Firefox profile.

## Uninstall

On macOS run `sh uninstall.sh`; on Windows double-click **`uninstall-windows.cmd`**. Then restart Firefox. Firefox's row of site tiles comes back. Your `smartwindow.tweaks.*` settings stay in `about:config` but do nothing; reset them there if you like. The downloaded photos and wallpapers, and the copy of a custom image, stay in the `smartwindow-tweaks-photo`, `smartwindow-tweaks` and `smartwindow-tweaks-icons` (source favicons) folders and the `smartwindow-tweaks-news.json` file (saved stories) of your profile (`about:profiles` → Open Folder); delete them if you like.

## How it works, and the risks

It uses **AutoConfig**, a Firefox feature for administrators: at startup, Firefox runs a script from its own install folder with full browser privileges. The installer adds two files to Firefox's own folder (`Firefox.app/Contents/Resources` on macOS, `C:\Program Files\Mozilla Firefox` on Windows): `defaults/pref/autoconfig.js` (tells Firefox to load the script) and `smartwindow-tweaks.cfg` (the script).

- **Checked automatically.** Besides installing it on Windows and macOS, [the checks](.github/workflows/checks.yml) confirm the script contacts no server outside the list in [What goes online](#what-goes-online).
- **Read the script before you run it.** Anything installed this way can do anything Firefox can. It's one commented file: [`smartwindow-tweaks.cfg`](smartwindow-tweaks.cfg).
- **On macOS it changes Firefox's own folder,** so Firefox's code signature no longer matches (`codesign --verify` reports it; Firefox runs normally). If the installer says "Operation not permitted", allow your terminal app in System Settings → Privacy & Security → App Management and run it again.
- **Smart Window is new and changes often.** The script hooks into its internals. When a Firefox release changes one of them, that part stops working and the rest keeps going. Check this repository for updates.
- **Not affiliated with Mozilla or Microsoft.**

### Already using AutoConfig

Firefox loads only one AutoConfig script. If you already have one, the installer stops without changing anything. To use both, paste the contents of `smartwindow-tweaks.cfg` (everything after its first comment line) at the end of your own script.

### Manual install

Copy the files into Firefox's install folder: `autoconfig.js` to `defaults/pref/autoconfig.js` and `smartwindow-tweaks.cfg` next to the Firefox program. `autoconfig.js` must keep Unix line endings. On Linux the folder depends on how Firefox was installed (often `/usr/lib/firefox/`); Snap and Flatpak builds can't be changed this way. Untested.

## Credits and license

- The script is released under the [MIT License](LICENSE).
- The photo of the day, its caption and its story come from Bing; each photo belongs to its photographer or agency, as the credit line on the page says. Nothing of it is part of this repository.
- News headlines, summaries and pictures belong to their publishers. The reader shows what their feeds publish and opens the full story on their site.
- The desert wallpapers are Firefox's own new-tab wallpapers, © Mozilla. They are not part of this repository: the script downloads them from Mozilla's servers, where Firefox gets them too.
- Site and news source logos come from [Simple Icons](https://simpleicons.org) (CC0). The trademarks belong to their owners. A source without one shows its site's own favicon in grey, or its first letter when the site has none.
- Firefox and the Firefox logo are trademarks of the Mozilla Foundation. The heading uses the logo files already inside Firefox.
- The screenshots show a Bing photo of the day (Chopta, India, by anand purohit/Getty Images) and that day's news pictures, which belong to their owners.
