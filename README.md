# Serenitty

Serenitty is a hardened Android browser built on
[Cromite](https://github.com/uazo/cromite). It ships with strict privacy
defaults.

- Ads and trackers are blocked by [adblock-rust](https://github.com/brave/adblock-rust)
  with the default lists of uBlock Origin and Brave, each downloaded from its
  publisher.
- No Google Play services.
- DNS lookups go to [Quad9](https://quad9.net) over HTTPS by default.

## Install

[<img src="docs/images/badge_obtainium.png" alt="Get it on Obtainium" height="48">](https://apps.obtainium.imranr.dev/redirect?r=obtainium://app/%7B%22id%22%3A%22xyz.serenitty.browser%22%2C%22url%22%3A%22https%3A%2F%2Fgithub.com%2Fhawkff%2Fserenitty%22%2C%22author%22%3A%22hawkff%22%2C%22name%22%3A%22Serenitty%22%7D)

Or download `arm64_ChromePublic.apk` from the
[latest release](https://github.com/hawkff/serenitty/releases/latest). It
runs on 64-bit ARM devices with Android 10 or later.

Verification info:
- Package name: `xyz.serenitty.browser`
- SHA-256 hash of the signing certificate:
  ```
  1E:6F:12:44:4E:F3:6C:9D:F8:E1:D9:08:2D:62:7C:C6:E4:9F:65:5A:FE:70:EC:48:35:9D:61:05:0A:4B:90:61
  ```

## Contents

- [Install](#install)
- [Features](#features)
  - [Ad blocking](#ad-blocking)
  - [Privacy](#privacy)
  - [Security](#security)
- [Privacy limits](#privacy-limits)
- [Documentation](#documentation)
- [Credits](#credits)
- [License](#license)

## Features

### Ad blocking

| Feature | What it does |
|---|---|
| adblock-rust engine | Blocks requests and hides page elements with the filter syntax of uBlock Origin and Adblock Plus lists, including procedural rules such as `:has-text()`. |
| Page scripts from the lists | Runs the uBlock Origin scriptlets that filter lists call to remove ads and pop-ups that blocking alone misses. The scriptlets are built into the browser; a list cannot add code. |
| Default lists | uBlock Origin's lists, EasyList, EasyPrivacy, URLhaus, Peter Lowe's list, cookie notice lists, Brave's lists, 1Hosts Lite, and the regional lists for your language. HaGeZi lists are available in settings. |
| Lists from their publishers | Downloads each filter list from the site that publishes it. |
| Tracking parameters | Removes the tracking parameters that filter lists name, such as `fbclid` and `gclid`, from the address of pages and frames you open. |
| Filter lists at startup | Holds the first page until the filter lists are loaded, so no ad slips through at launch. |
| Allowed sites | Lets ads through on sites you choose, from the Ads site setting. |
| "Site not working?" | Lists the protections that most often break a site, each with a switch for that site only. Opens from page info. |

### Privacy

| Feature | What it does |
|---|---|
| Approximate location | Moves a site allowed only approximate location to a point on a 2 km grid, with at most one new position every 15 minutes. Incognito sessions get their own offset. |
| No location in Google searches | Stops the address bar from sending your location to Google in a header. |
| Fingerprinting mitigations | Adds noise to or hides the values that sites use to identify a device. |
| Time zone per site | Shows sites the device time zone, a random one or one you choose. |
| Keyboard size protection | Hides the on-screen keyboard's size from pages. The focused field stays visible between the toolbar and the keyboard. |
| Clean shared links | Removes tracking parameters such as `utm_` tags and `fbclid` from links you copy or share. |
| One language for sites | Sends sites one language instead of your full list. |
| Global Privacy Control | Tells sites you do not want your data sold or shared. |
| Always-incognito mode | Opens every tab in incognito, including links from other apps. |

### Security

| Feature | What it does |
|---|---|
| JIT per site | Lets you turn off the JavaScript optimizing compiler for each site. |
| No executable memory without JIT | On Android 17 and later, ends a renderer for a JIT-off site if it asks for new executable memory. |
| WebAssembly without JIT | Runs WebAssembly in an interpreter on sites with JIT off. Behind a flag. |
| Process per origin | Gives each site origin its own process. |
| Plain HTTP in red | Shows "Not secure" in red for pages loaded without HTTPS. |

The full list of patches is in [docs/PATCHES.md](docs/PATCHES.md).

## Privacy limits

The fingerprinting mitigations don't cover every technique. If your safety
depends on staying anonymous, for example as a journalist or in a country that
restricts free speech, use [Tor Browser](https://www.torproject.org/download/).

Changing how a browser behaves can break sites. Report what you find in the
[issue tracker](https://github.com/hawkff/serenitty/issues).

## Documentation

- [How to build](docs/HOW_TO_BUILD.md)
- [Patch list](docs/PATCHES.md)
- [Ad blocking](docs/ADBLOCKING.md)
- [Keyboard size protection](docs/ANDROID_PROTECTED_KEYBOARD_GEOMETRY.md)
- [Privacy policy](docs/PRIVACY_POLICY.md)

## Credits

- [Chromium](https://www.chromium.org/Home) and its developers.
- [Cromite](https://github.com/uazo/cromite) by uazo, the base of Serenitty.
- [Bromite](https://github.com/bromite/bromite) by csagan5, the base of
  Cromite.
- [adblock-rust](https://github.com/brave/adblock-rust) by Brave, the ad
  blocking engine.
- [uBlock Origin](https://github.com/gorhill/uBlock) by Raymond Hill, for the
  scriptlets and replacement resources built into the browser.
- The authors of the filter lists: uBlock Origin, EasyList, Brave, Peter Lowe,
  Fanboy, 1Hosts, malware-filter, HaGeZi and the regional lists.
- Patches that came through Bromite and Cromite from
  [ungoogled-chromium](https://github.com/ungoogled-software/ungoogled-chromium),
  [Iridium](https://github.com/iridium-browser),
  [Inox](https://github.com/gcarq/inox-patchset),
  [GrapheneOS](https://github.com/GrapheneOS) and
  [Brave](https://github.com/brave/brave-core).
- GrapheneOS's Vanadium browser, for the hardening ideas Serenitty adapted to
  stock Android.

## License

Serenitty is published under the [GNU GPL v3](./LICENSE). Some patches carry
other compatible licenses.
