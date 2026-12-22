# MapStack Lite

Pick a landscape, press Create, and a whole map appears in your Godot 3D view: terrain, ground, water, trees,
rocks, grass and daylight. MapStack Lite is the small installer for it. It adds one dock that installs MapStack Free
into your project, turns it on, and shows what MapStack Pro adds.

- Trailer: https://youtu.be/M5GOXx_ELGY
- Live demo: https://zlce.io/
- MapStack Free: https://thepixelgoblin.itch.io/mapstack
- MapStack Pro: https://thepixelgoblin.itch.io/mapstack-pro

## Use it

1. Install MapStack Lite from the Godot Asset Store (https://store.godotengine.org, or the Asset Store inside Godot
   4.7) and turn it on (Project > Project Settings > Plugins).
2. In the MapStack Lite dock, press **Install MapStack Free** (or **Get MapStack Free**, which opens its page).
3. Open the MapStack dock, pick a landscape and press **Create landscape**.

Needs Godot 4.7 or newer.

## Check it

- `sh tools/store_zip.sh` builds the Asset Store upload, `upload/mapstack-lite-<version>.zip`, holding only
  `addons/mapstack_lite/`.
- `sh tools/install_check.sh [godot]` installs that zip into a fresh project and presses Install, headless, until
  MapStack Free is on.

## License

MapStack Lite (the files in this repository) is MIT: see `LICENSE`.

MapStack itself (MapStack Free and MapStack Pro), which MapStack Lite can download and install for you, is a separate
product under its own license. You see that license before anything is installed, and it ships inside MapStack's
folder as `addons/mapstack/LICENSE.txt`. MapStack Free is free for personal, non-commercial projects, and a game you
sell needs MapStack Pro.
