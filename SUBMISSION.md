# Godot Asset Library submission sheet

What to type into https://godotengine.org/asset-library/asset/submit. Checked against the Asset Library rules
(docs.godotengine.org, "Submitting to the Asset Library") on 2026-11-30. Submitting is Zach's step.

| Field | Value |
|---|---|
| Asset name | MapStack Lite |
| Category | Addons > 3D Tools |
| Godot version | 4.4 (resubmit once per newer engine version) |
| Version | 1.0.0 (matches `addons/mapstack_lite/plugin.cfg`) |
| Repository host | GitHub, https://github.com/P51moustache/mapstack-lite |
| Issues URL | https://github.com/P51moustache/mapstack-lite/issues |
| Download commit | the full 40-character SHA of `main` after this change lands (`git rev-parse origin/main`), never a tag |
| License | MIT (`LICENSE`, copyright 2026, matches the repo) |
| Icon URL | https://raw.githubusercontent.com/P51moustache/mapstack-lite/main/icon.png (256x256 PNG, square) |
| Preview 1 (video) | https://youtu.be/M5GOXx_ELGY |
| Preview 2 (image) | https://raw.githubusercontent.com/P51moustache/mapstack-lite/main/previews/01-forest-meadow.jpg (1920x1080) |
| Preview 3 (image) | https://raw.githubusercontent.com/P51moustache/mapstack-lite/main/previews/02-forest-edge.jpg (1920x1080) |

Description (English, full sentences):

> Pick a landscape, press Create, and a whole map appears in your Godot 3D view: terrain, ground, water, trees,
> rocks, grass and daylight. MapStack Lite adds one dock that installs MapStack Free into your project, turns it on,
> and shows what MapStack Pro adds. Needs Godot 4.4 or newer. MapStack Free is free for personal, non-commercial
> projects; a game you sell needs MapStack Pro.

## Checks (2026-11-30)

- [x] Icon: square PNG, 256x256 (minimum 128x128), raw URL answers 200.
- [x] Previews: both raw URLs answer 200; the trailer is a YouTube link.
- [x] `LICENSE` holds the MIT text with year and holder; `addons/mapstack_lite/LICENSE` is the same.
- [x] `.gitignore` for Godot 4 (required by the rules).
- [x] `.gitattributes` export-ignores everything but `addons/`, so the download is the plugin alone.
- [x] No submodules.
- [x] `links.json` `free_zip`: the release asset `free-1.2.2/mapstack-1.2.2-free-addon.zip` downloads and its
      SHA-256 matches (`d19bb050…d930`).
- [ ] Open the downloaded ZIP in a fresh Godot 4.4 project, turn the plugin on and press Install once, before
      submitting (the rules reject assets that do not work in the stated version).

## Note for review

The rules say nothing about plugins that download a separate product. MapStack Lite is MIT and works on its own
(the dock and installer); MapStack Free shows its own license before it installs.
