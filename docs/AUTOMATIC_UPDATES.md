Serenitty update notifications are disabled by default.

## How to enable or disable
You can enable or disable update notifications with "Allow checking for updates" in Settings -> About Serenitty. The first-run screen offers the same setting.

When this setting is enabled, Serenitty checks the [releases of this repository](https://github.com/hawkff/serenitty/releases) at most once a day, or again after an hour when a check fails. It sends one HEAD request for the latest release file and reads the version from the redirect. The request follows the browser's proxy settings. When a newer version exists, the menu offers the update, and Serenitty downloads it only when you tap it.

No cookies are used when interacting with the releases page, please refer to the [GitHub Privacy Statement](https://docs.github.com/en/github/site-policy/github-privacy-statement)
