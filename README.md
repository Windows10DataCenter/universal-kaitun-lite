# Kaitun Lite (Blox Fruits)

Early, slim kaitun: level farm + codes + abilities + fruits + webhook. Full version comes later.

## Layout
- `loader.lua`   what players run (config on top, loadstring below)
- `dist/kaitun.lua`  the bundled script (built from `src/` + `data/`)
- `data/*.json`  codes, fruits, quests, abilities, gates (fetched at runtime from `Source`)
- `build.py`     `python3 build.py` rebuilds `dist/kaitun.lua`
- `dump_lite.lua`  run once per sea, send back `kaitun_dump_sea*.json`

## Hosting
Push this folder to a GitHub repo, set `Source` and the loadstring URL in `loader.lua`.
To add a new code: edit `data/codes.json`, commit. Everyone picks it up on next run (GitHub raw can lag ~5 min).
Use a `stable` branch for partners and `main` for testing.

## Honest status
Nothing here has been run in the game. The first run prints `[KT] check:` lines; copy them all.
Needs verification (the script logs what it sees): EatRemote on the fruit tool, StoreFruit tool argument,
GetFruits `OnSale`, Sea 1 quest givers after Update 30, Sea 3 data past Lv 1899, whether the game's internal
fruit names still match display names (fill `internal` in fruits.json from the dump if not).
Stop: `getgenv().KT_RUNNING = false`.
