# ani-tui

A terminal UI for managing your anime watchlist, browsing metadata & covers, and streaming episodes via [`ani-cli`](https://github.com/pystardust/ani-cli) or [`toru`](https://github.com/sweetbbak/toru) + `mpv`.

## Features

- **Watchlist & Recent tabs** (`ALL` / `RECENT`) with live search/filtering (`/`)
- **AniList metadata & cover art** with scrollable synopsis (`J`/`K` or `PgUp`/`PgDn`)
- **High-res Kitty graphics** support (cover art, 2× titles via `OSC 66`, and in-terminal `mpv --vo=kitty` playback with a bottom progress bar)
- **Rich `fzf` previews** for anime and episode selection (cover art, episode overview, air date, rating, and synopsis)
- **Fallback support** on non-Kitty Linux/macOS terminals (`chafa --format=symbols` covers and `WINDOW` `mpv` playback)

## Requirements

The universal (non-kitty) path adds no extra dependencies: `chafa` from the
distro repos renders covers, everything else is Python standard library. On
kitty the original kitty-graphics path is used unchanged.


### System dependencies
- **Required**: `python3`, `ani-cli` (and/or `toru`), `mpv`, `fzf`
- **Recommended**: `kitty` (for high-res covers, 2× titles, and in-terminal video), `chafa`, `Pillow`

#### Arch Linux
```bash
sudo pacman -S python python-pillow mpv fzf chafa kitty
```
*(Install `ani-cli` and/or `toru` from the AUR.)*

#### Fedora
```bash
sudo dnf install python3 python3-pillow mpv fzf chafa kitty
```
*(Enable RPM Fusion if `mpv` is not in your default repos, and install `ani-cli` from Copr/source.)*

#### Ubuntu / Debian
```bash
sudo apt install python3 python3-pil mpv fzf chafa kitty
```
*(Install `ani-cli` from its GitHub repository.)*

#### macOS (Homebrew)
```bash
brew install python mpv fzf chafa ani-cli
brew install --cask kitty
pip3 install -r requirements.txt
```

## Installation

```bash
git clone https://github.com/Yonazahran-YMR/yons-ani-tui.git
cd yons-ani-tui
./install.sh
```

Or manually:
```bash
install -Dm755 ani-tui ~/.local/bin/ani-tui
```
Make sure `~/.local/bin` is in your `PATH`, then run:
```bash
ani-tui
```

## Keybindings

| Key | Action |
| :--- | :--- |
| `↑` / `↓` or `j` / `k` | Navigate watchlist |
| `J` / `K` or `PgUp` / `PgDn` | Scroll synopsis |
| `←` / `→` or `Tab` | Switch `ALL` / `RECENT` tab |
| `Enter` | Play selected anime (choose `SUB` / `DUB` / `TORRENT`, quality, and player mode) |
| `a` | Add anime to watchlist |
| `e` | Edit selected entry |
| `d` | Delete selected entry |
| `i` | Fetch/refresh AniList info |
| `/` | Filter watchlist |
| `s` | Open Settings (name, accent color, subtitles, covers). `n` works too |
| `q` | Quit |

## Configuration

Watchlist and settings are stored in `$XDG_CONFIG_HOME/ani-tui/watchlist.json` (defaults to `~/.config/ani-tui/watchlist.json`). Cached covers and episode metadata are stored in `$XDG_CACHE_HOME/ani-tui` (defaults to `~/.cache/ani-tui`).

Settings that can be changed in that file:

| Key | Default | Meaning |
| :--- | :--- | :--- |
| `app_name` | `SCHERMITZ` | Name in the top-left banner (`<NAME>'S ANI TUI`); max 14 chars, auto-truncated to avoid the status box. Edit in Settings |
| `accent` | `#FFFFFF` | Accent color for banner, selection and active highlights. Any `#RRGGBB`; pick from presets or type hex in Settings |
| `covers` | `true` | Show cover art in the details pane |
| `subtitle_lang` | `eng` | `eng` (embedded English), `ind` (Indonesian auto, mpv only), `off` |
| `sub_delay` | `0.0` | Default subtitle delay in seconds |
| `quality` | `best` | Last selected stream quality (set from the play dialog) |
| `player_mode` | `TERM` on kitty, `WINDOW` elsewhere | Last selected playback mode (set from the play dialog) |

Settings screen (`s`) edits name, accent, subtitles and covers without touching the JSON.
The accent picker is a Photoshop-style grid (12 hues x 5 shades plus grayscale)
with a custom `#RRGGBB` option. It uses the same dark theme; the accent only
recolors highlights, not the layout. Quality and player mode stay in the play
dialog so there is only one place to set them.

### Subtitles

Default is `eng`: the embedded English softsub from the stream, exactly like before.
Choosing `ind` makes ani-tui search Indonesian subtitles on OpenSubtitles, cache
them under `~/.cache/ani-tui/subs/<anime-id>/<episode>.id.srt`, and attach them to
mpv. If nothing matches, playback falls back to English. This works only with mpv
(WINDOW/TERM/FULL modes); VLC and flatpak-mpv are not hooked yet.

If the Indonesian subtitle is out of sync, press `z` / `Z` in mpv to adjust the
delay by 0.1s. The value is saved automatically per anime, so the next episode
starts with the same sync. The `Delay` setting is the global default for titles
that have no saved adjustment.

The lookup uses OpenSubtitles' legacy public endpoint (no API key, no account).
It is unofficial and can rate-limit or change; subtitles are fetched at runtime and
never bundled with the release.

On terminals without Kitty graphics, covers are rendered with `chafa` in 256 colors
(half-block symbols, full-color ANSI). If the terminal only has 8/16 colors, chafa
drops to that palette; the monochrome block fallback is still used when `chafa`
is missing.
