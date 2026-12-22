# Godot Asset Store submission sheet

What to fill in at https://store.godotengine.org/asset/new/ (Godot 4.7 lists assets from the Asset Store; the old
Asset Library goes read-only). Checked against https://store.godotengine.org/guidelines/ and /help/ on 2026-12-22;
the form itself sits behind the Godot account sign-in, so the field names below come from those pages and from a live
listing's page (Type, License, Source, tags, Version, Minimum Godot Version). Signing in, accepting the store's
terms and submitting are Zach's steps.

## Upload file

`upload/mapstack-lite-1.1.0.zip` (built by `sh tools/store_zip.sh` from the committed files). Its root holds only
`addons/mapstack_lite/` (7 files, no outer folder, no `.gitignore`, `.gitattributes`, `.github`, `.DS_Store` or
`__MACOSX`), as the guidelines ask ("Plug-in assets must follow the addons/asset_name/ folder structure").

## Fields

| Field | Value |
|---|---|
| Name | MapStack Lite |
| Type | Addon |
| Version | 1.1.0 (matches `addons/mapstack_lite/plugin.cfg`) |
| Minimum Godot version | 4.7 (MapStack Free 1.3.1 needs it; the dock says so and hides Install on an older editor) |
| License | MIT (`LICENSE` and `addons/mapstack_lite/LICENSE`: MIT text, copyright 2026, holder named) |
| Source | https://github.com/P51moustache/mapstack-lite |
| Tags | 3D, Terrain, Landscape, Procedural Generation, Level Editor, Environment, Open World (none is the asset's name; no singular and plural of the same tag) |
| Thumbnail (16:9) | `previews/01-forest-meadow.jpg`, 1920x1080, rendered by MapStack in Godot (a real render, no text on it) |
| More pictures | `previews/02-forest-edge.jpg`, 1920x1080 |
| Video | https://youtu.be/M5GOXx_ELGY (the trailer; the store takes YouTube or PeerTube links) |
| Donate button | none |

**Summary** (one line under the name):

> One dock that installs MapStack Free: pick a landscape, press Create, and a whole 3D map appears in your scene.

**Description** (English, full sentences; not just a link):

> Pick a landscape, press Create, and a whole map appears in your Godot 3D view: terrain, ground, water, trees,
> rocks, grass and daylight. Then you shape it from there.
>
> MapStack Lite adds one dock to the editor. Press Install MapStack Free and it downloads MapStack Free, checks the
> download, puts it in addons/mapstack and turns it on. You see MapStack Free's license before anything is
> installed. The dock also links to the trailer and shows what MapStack Pro adds.
>
> Needs Godot 4.7 or newer. MapStack Lite itself is MIT. MapStack Free is a separate download under its own license:
> free for personal, non-commercial projects (learning, prototypes, game jams, hobby projects and free games). A game
> you sell needs MapStack Pro.

**AI disclosure** (the store asks what was made with AI when submitting; the same words as the MapStack Free itch
page's "AI Disclosure", which reads "AI Assisted, Code, Graphics, Text"):

> Some bundled textures were generated and edited for MapStack. AI assistance was also used for code and included
> written guidance. Landscapes and screenshots are rendered by the plugin in Godot.

## Checks (2026-12-22)

- [x] `links.json` `free_zip`: the release asset `free-1.3.1/mapstack-1.3.1-free-addon.zip` (601,774,475 bytes,
      SHA-256 `5f9efe29…a117ad`) is itch's live `free-addon` build 1.3.1 (#2728123, fetched with butler, 1496 files)
      zipped with `addons/` at its root. The URL answers 200.
- [x] `sh tools/install_check.sh` on the official Godot 4.7.2: a fresh, empty project with the upload zip unzipped
      into it; Lite on, its dock showed Install MapStack Free, the driver pressed it and the license OK; MapStack
      Free 1.3.1 downloaded, matched its SHA-256, unpacked and turned on 117 s after the editor opened, no script
      errors in the log.
- [x] `tests/test_free_installer.gd` passes on 4.7.2 (safe paths, zip refusals, hash, `godot_meets`).
- [x] Upload zip: only `addons/mapstack_lite/`, the same files as the commit (`tools/store_zip.sh` refuses otherwise).
- [x] Thumbnail and picture are 16:9 (1920x1080); icon 256x256 stays in the repo for GitHub.

## Note for review

The guidelines say nothing about plugins that download a separate product. MapStack Lite is MIT and works on its
own (the dock and installer); MapStack Free shows its own license before it installs.

## For the next MapStack Free release

Put the new Free zip on a `free-<version>` release here, point `links.json` at it (url, sha256, version), raise
`plugin.cfg`'s version, commit, run `sh tools/store_zip.sh` and `sh tools/install_check.sh`, then upload the new zip
as a new version on the store.
