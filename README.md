# Koolfs Show ID

A lightweight, standalone **FiveM** resource for displaying player server IDs and names overhead in 3D space, with automatic voice-activity color highlighting.

---

## Features

- **Overhead 3D Player Labels** — Displays `<serverId> | <playerName>` above nearby active players using distance-scaled 3D text.
- **Voice Activity Highlighting** — Automatically switches label color when a player is speaking (`NetworkIsPlayerTalking`, compatible with voice resources such as `pma-voice`).
- **Keybind & Command Toggle** — Toggle visibility with a configurable keybind (default: `F5`) or chat command (`/ids`). Players can also rebind the key directly in FiveM keybind settings via `RegisterKeyMapping`.
- **Configurable Distance & Colors** — Adjust draw distance, default state, keybind, command name, and RGB colors in a single `config.lua` file.
- **Lightweight Loop** — Sleeps at `500 ms` when hidden and runs frame-accurate rendering only when toggled on.
- **Standalone** — Uses native FiveM APIs with no external framework dependency required.

---

## Installation

1. Download or clone this repository into your FiveM server's `resources` directory:
   ```bash
   git clone https://github.com/koo1F/Koolfs-showID.git resources/[local]/koolfs-showid
   ```
2. Add the resource to your `server.cfg`:
   ```cfg
   ensure koolfs-showid
   ```
3. Restart your server (or run `refresh` and `ensure koolfs-showid` in the server console).

---

## Configuration

Edit [`config.lua`](config.lua) to customize behavior:

```lua
Config = {}

Config.showIds = false                 -- Initial visibility state
Config.globalToggle = false            -- false = per-player toggle, true = server-wide toggle
Config.displayDistance = 20.0          -- Maximum display distance in meters
Config.toggleKey = "F5"                -- Default keybind (rebindable via FiveM settings)
Config.commands = "ids"                -- Chat command name (without leading slash)
Config.talkingColor = {0, 255, 136}    -- RGB color while speaking
Config.normalColor = {255, 255, 255}   -- RGB color while idle
```

| Option | Type | Default | Description |
| --- | --- | --- | --- |
| `Config.showIds` | `boolean` | `false` | Whether overhead IDs are shown by default |
| `Config.globalToggle` | `boolean` | `false` | When `false`, each player toggles IDs only for themselves; when `true`, toggling broadcasts server-wide |
| `Config.displayDistance` | `number` | `20.0` | Maximum distance (meters) to render other players' IDs |
| `Config.toggleKey` | `string` | `"F5"` | Default keyboard binding for toggling display |
| `Config.commands` | `string` | `"ids"` | Chat command registered to toggle visibility |
| `Config.talkingColor` | `{r, g, b}` | `{0, 255, 136}` | RGB color applied when a player is talking |
| `Config.normalColor` | `{r, g, b}` | `{255, 255, 255}` | RGB color applied when a player is not talking |

---

## Usage

- Press **`F5`** (or your configured keybind) to toggle overhead IDs.
- Type **`/ids`** in chat (or your configured `Config.commands` value).

> **Tip:** By default (`Config.globalToggle = false`), each player controls their own overhead ID visibility independently. Set `Config.globalToggle = true` if you want toggling to broadcast to all connected clients.

---

## Project Structure

```text
Koolfs-showID/
├── fxmanifest.lua   # FiveM resource manifest (cerulean / gta5)
├── config.lua       # User-configurable settings
├── client.lua       # 3D text rendering, key mapping, and voice highlight
├── server.lua       # Toggle command and state broadcast event
└── LICENSE
```

---

## License

See [`LICENSE`](LICENSE) for details.
