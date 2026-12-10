# Static files

The browser downloads its fonts pack from https://hawkff.github.io/serenitty/.
GitHub Pages publishes that site from the `pages` branch of this repository.
Filter lists are not served here: the browser downloads each list from its
publisher.

## Contents

- `components/query4_0.json`: the component manifest. Its `url` field points
  at the fonts pack below.
- `components/fonts_component.zip`: the fonts pack, a copy of
  `build/components/fonts_component.zip`.
- `.nojekyll`: an empty file that stops GitHub Pages from running Jekyll.

## Refresh by hand

Refresh when `build/components/` changes. Run it on Linux: `refresh.sh` uses
GNU `stat` and `sha256sum`.

1. Copy into a `pages` worktree:
   ```
   git worktree add ../cromite-pages pages
   tools/static-files/refresh.sh ../cromite-pages
   ```
2. Look over the result and publish:
   ```
   git -C ../cromite-pages diff --stat
   git -C ../cromite-pages add -A
   git -C ../cromite-pages commit -m 'Update static files'
   git -C ../cromite-pages push origin pages
   git worktree remove ../cromite-pages
   ```

`refresh.sh` copies the fonts pack from this checkout and writes the component
manifest with the fonts download address set to
`<BASE>components/fonts_component.zip`. Only after every check passes does it
replace the contents of the site directory, removing files the site no longer
serves. It never commits or pushes.

Environment variables:
- `BASE`: the site address, default `https://hawkff.github.io/serenitty/`.
- `FONTS_URL`: the fonts download address written into the manifest.
- `REPO`: the repository checkout, default the one this directory belongs to.

`test-refresh.sh` runs `refresh.sh` offline against a fake repository.

## What the checks refuse

The script stops and leaves the site directory unchanged when:
- the SHA-256 or the size of `fonts_component.zip` differs from the values in
  `build/components/query4_0.json`;
- it cannot set the fonts download address in the manifest.
