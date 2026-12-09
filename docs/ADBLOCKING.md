# Ad blocking

## Engine

Ad blocking runs on [adblock-rust](https://github.com/brave/adblock-rust),
the filter engine of the Brave browser. It reads the filter syntax of uBlock
Origin and Adblock Plus lists and supports:
- network rules, including `$redirect` to built-in replacement resources;
- element hiding, generic and per site, and procedural element hiding;
- scriptlets: small scripts that filter lists run on a page to remove ads and
  pop-ups that blocking alone misses.

The scriptlets and replacement resources are built into the browser, taken
from uBlock Origin. A filter list can only call them; it cannot add code of
its own. uBlock Origin's trusted scriptlets, which can set cookies and
storage or rewrite responses, run only from uBlock Origin's own lists. The
setting "Let filter lists fix pages with
scripts" turns all scriptlets off.

The engine is kept on disk and rebuilt when a list changes or the browser is
updated.

Some filter options are not supported:
- `$header` and `$sitekey`;
- Adblock Plus snippets (`#$#` rules).

The browser also checks the canonical name (CNAME) of a host against the
lists, and filters WebSocket and WebTransport connections and requests made by
service workers.

## Default lists

A new profile starts with these lists, each downloaded from its publisher:
- uBlock filters, with Badware risks, Privacy, Unbreak, Quick fixes, Resource
  abuse, Link shorteners and Cookie Notices;
- EasyList and EasyPrivacy;
- Online Malicious URL Blocklist (URLhaus);
- Peter Lowe's Ad and tracking server list;
- EasyList Cookie Notices and Fanboy's Mobile Notifications List;
- Brave First Party Filters, Brave First Party Regional Filters and Brave's
  cookie notice lists;
- 1Hosts Lite;
- the regional lists for the device language.

More lists, including the HaGeZi lists, are available in Settings > Ad
blocking > Filter lists. You can add your own lists by address and write your
own rules: http URL redirection is not allowed.

## Updates

The browser downloads the lists after the first start and checks for updates
about every 12 hours. It downloads a list again when the list's own expiry
time has passed, which each list sets between one hour and 14 days. The
requests carry no cookies. Turning off "Block ads" in the settings stops them.

Each request goes to the list's publisher, which receives the IP address and
the request headers, including the user agent:
- GitHub (`ublockorigin.github.io`, `raw.githubusercontent.com`), with
  `ublockorigin.pages.dev` as uBlock Origin's second address;
- `easylist.to`;
- GitLab Pages (`malware-filter.gitlab.io`);
- `pgl.yoyo.org`;
- `secure.fanboy.co.nz`;
- for some regional lists, their publisher's own site or eyeo's
  `easylist-downloads.adblockplus.org`.

When the first download of a list cannot reach its publisher, some lists have
a second address from the same publisher or a mirror it names:
- uBlock Origin's lists: `ublockorigin.pages.dev`;
- the Online Malicious URL Blocklist: `curbengh.github.io`;
- EasyList Cookie Notices: uBlock Origin's copy on `ublockorigin.github.io`;
- the HaGeZi lists: `cdn.jsdelivr.net`.

Other lists have no second address: a failed first download is tried again
with growing delays, up to an hour apart, and a failed update at the next
update check. The project serves no copies of filter lists. See the
[GitHub Privacy Statement](https://docs.github.com/en/site-policy/privacy-policies/github-general-privacy-statement).
