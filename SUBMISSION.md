# Godot Asset Library submission sheet

What to type into https://godotengine.org/asset-library/asset/submit. Checked against the Asset Library rules
(docs.godotengine.org, "Submitting to the Asset Library") on 2026-11-30. Submitting is Zach's step.

| Field | Value |
|---|---|
| Asset name | MapStack Lite |
| Category | Addons > 3D Tools |
| Godot version | 4.7 (MapStack Free 1.3.0 needs it; resubmit once per newer engine version) |
| Version | 1.0.0 (matches `addons/mapstack_lite/plugin.cfg`) |
| Repository host | GitHub, https://github.com/P51moustache/mapstack-lite |
| Issues URL | https://github.com/P51moustache/mapstack-lite/issues |
| Download commit | `860dd3f43476fb370e4c0a96021694fe5a74098b` (main with MapStack Free 1.3.0 in `links.json` and the Godot 4.7 guard; never a tag. A later change to `addons/` needs a newer SHA) |
| License | MIT (`LICENSE`, copyright 2026, matches the repo) |
| Icon URL | https://raw.githubusercontent.com/P51moustache/mapstack-lite/main/icon.png (256x256 PNG, square) |
| Preview 1 (video) | https://youtu.be/M5GOXx_ELGY |
| Preview 2 (image) | https://raw.githubusercontent.com/P51moustache/mapstack-lite/main/previews/01-forest-meadow.jpg (1920x1080) |
| Preview 3 (image) | https://raw.githubusercontent.com/P51moustache/mapstack-lite/main/previews/02-forest-edge.jpg (1920x1080) |

Description (English, full sentences):

> Pick a landscape, press Create, and a whole map appears in your Godot 3D view: terrain, ground, water, trees,
> rocks, grass and daylight. MapStack Lite adds one dock that installs MapStack Free into your project, turns it on,
> and shows what MapStack Pro adds. Needs Godot 4.7 or newer. MapStack Free is free for personal, non-commercial
> projects; a game you sell needs MapStack Pro.

## Checks (2026-11-30)

- [x] Icon: square PNG, 256x256 (minimum 128x128), raw URL answers 200.
- [x] Previews: both raw URLs answer 200; the trailer is a YouTube link.
- [x] `LICENSE` holds the MIT text with year and holder; `addons/mapstack_lite/LICENSE` is the same.
- [x] `.gitignore` for Godot 4 (required by the rules).
- [x] `.gitattributes` export-ignores everything but `addons/`, so the download is the plugin alone.
- [x] No submodules.
- [x] `links.json` `free_zip`: the release asset `free-1.3.0/mapstack-1.3.0-free-addon.zip` (itch's 1.3.0 build
      2531120, 602 MB) downloads and its SHA-256 matches (`c586ff64…6a6f`). Lite's installer unpacks it headless
      (Godot 4.7.2): 1494 files, `plugin.cfg` version 1.3.0, Free license.
- [x] Opened the download commit's ZIP (`git archive`, same export rules as GitHub's; only `addons/mapstack_lite/`)
      in a fresh Godot 4.7.2 project (2026-11-30): Lite turned on, its dock's Install button and the license OK
      pressed, MapStack Free 1.3.0 downloaded, checked, unpacked (1494 files) and turned on in 117 s, no errors.
- [x] Godot older than 4.7: Free 1.3.0 does not compile there (4.4.1: 77 parse errors, 4.5.1: 14, 4.6: `plugin.gd`),
      so the dock reads `min_godot` from `links.json`, names the versions and hides Install instead.

## Note for review

The rules say nothing about plugins that download a separate product. MapStack Lite is MIT and works on its own
(the dock and installer); MapStack Free shows its own license before it installs.
