# ani-tui

A curses terminal UI for anime: keep a watchlist, browse AniList metadata and covers, then stream episodes through [`ani-cli`](https://github.com/pystardust/ani-cli) or [`toru`](https://github.com/sweetbbak/toru) with `mpv`.

It runs in kitty with high-resolution covers and in-terminal video, and in ordinary 256-color terminals with ANSI covers and a normal mpv window.

## Features

- Watchlist and Recent tabs with live filtering (`/`)
- AniList metadata, score, genres and a scrollable synopsis (`J` / `K` or `PgUp` / `PgDn`)
- Cover art through kitty graphics, or 256-color ANSI art on other terminals
- fzf previews for anime and episode pickers, with cover, episode info, rating and synopsis
- Settings for banner name, accent color, subtitle language and cover display (`s`)
- Optional Indonesian subtitles, English by default, with per-anime delay memory
- Episode history and resume from the upstream project
- Player modes: TERM, FULL and WINDOW

## Requirements

ani-tui is one Python script. It uses the standard library and these programs:

| Program | Purpose |
| :--- | :--- |
| `python3` 3.8+ | Runs the app |
| `mpv` | Playback |
| `fzf` | Menus and previews |
| `ani-cli` and/or `toru` | Stream sources |
| `kitty` | Optional. High-resolution covers and in-terminal video |
| `chafa` | Optional. ANSI covers on terminals without kitty graphics |
| `Pillow` | Optional. 2x titles in kitty fzf previews |

No `pip install` is required for the app itself. `requirements.txt` only lists Pillow for the optional kitty title rendering.

### Arch Linux

```bash
sudo pacman -S python mpv fzf chafa kitty
```

Install `ani-cli` and/or `toru` from the AUR.

A `PKGBUILD` for `ani-tui-git` is in [`packaging/aur`](packaging/aur).

### Fedora

```bash
sudo dnf install python3 mpv fzf chafa kitty
```

Enable RPM Fusion if `mpv` is missing, then install `ani-cli` from Copr or source.

### Ubuntu / Debian

```bash
sudo apt install python3 mpv fzf chafa kitty
```

Install `ani-cli` from its GitHub repository.

### macOS

```bash
brew install python mpv fzf chafa ani-cli
brew install --cask kitty
```

## Install

```bash
git clone https://github.com/Yonazahran-YMR/yons-ani-tui.git
cd yons-ani-tui
./install.sh
```

Or copy the script yourself:

```bash
install -Dm755 ani-tui ~/.local/bin/ani-tui
```

Make sure `~/.local/bin` is in `PATH`, then run:

```bash
ani-tui
```

Release archives are available on the [Releases](https://github.com/Yonazahran-YMR/yons-ani-tui/releases) page.

## Keys

| Key | Action |
| :--- | :--- |
| `↑` / `↓` or `j` / `k` | Move through the watchlist |
| `J` / `K` or `PgUp` / `PgDn` | Scroll the synopsis |
| `←` / `→` or `Tab` | Switch between ALL and RECENT |
| `Enter` | Play the selected anime |
| `a` | Add an anime |
| `e` | Edit the selected entry |
| `d` | Delete the selected entry |
| `i` | Fetch or refresh AniList info |
| `/` | Filter the watchlist |
| `s` | Open Settings (`n` also works) |
| `q` | Quit |

On the play screen, choose SUB, DUB or TORRENT, then pick quality and player mode.

## Settings

Press `s` to open Settings. It edits the same values as `watchlist.json`, without hand-editing the file.

A fresh install starts with the banner name `SCHERMITZ`. Each user can change it in Settings.

| Setting | What it does |
| :--- | :--- |
| Name | Banner text in the top-left. Up to 14 characters, shortened automatically so it does not hit the status box |
| Accent | Color for the banner, selection and active highlights. Pick from a 12 x 6 color grid or type a `#RRGGBB` value |
| Language | Subtitle language: English, Indonesian or Off |
| Delay | Default subtitle delay |
| Covers | Show or hide cover art |

Quality and player mode stay in the play dialog, so there is only one place to set them.

## Configuration

Watchlist and settings live in `$XDG_CONFIG_HOME/ani-tui/watchlist.json`, which defaults to `~/.config/ani-tui/watchlist.json`. Covers, metadata and subtitle caches go under `$XDG_CACHE_HOME/ani-tui`, defaulting to `~/.cache/ani-tui`.

| Key | Default | Meaning |
| :--- | :--- | :--- |
| `app_name` | `SCHERMITZ` | Banner name, up to 14 characters |
| `accent` | `#FFFFFF` | Highlight color as a hex value |
| `covers` | `true` | Show cover art in the details pane |
| `subtitle_lang` | `eng` | `eng`, `ind` or `off` |
| `sub_delay` | `0.0` | Default subtitle delay in seconds |
| `quality` | `best` | Last selected stream quality |
| `player_mode` | `TERM` on kitty, `WINDOW` elsewhere | Last selected player mode |

## Subtitles

English is the default. ani-tui uses the English softsub that comes with the stream, so playback behaves the same as before.

Choose `ind` in Settings to search for Indonesian subtitles on OpenSubtitles. ani-tui matches the title and episode, downloads the subtitle, caches it in `~/.cache/ani-tui/subs/<anime-id>/<episode>.id.srt`, and attaches it to mpv. If no match is found, playback falls back to English.

Indonesian subtitles are attached only in mpv playback (TERM, FULL and WINDOW). VLC, flatpak mpv and the toru mode are not wired yet.

If the subtitle runs late or early, press `z` or `Z` in mpv. Each press moves the delay by 0.1 seconds, and the value is saved per anime. The next episode starts with the same offset. The Delay setting is the global default for titles without a saved value.

The lookup uses OpenSubtitles' legacy public endpoint. It needs no API key and no account, but it is unofficial and may rate-limit or change. Subtitles are downloaded at runtime and are not bundled with ani-tui.

## Notes

- On terminals without kitty graphics, covers need `chafa`. Without it, the details pane shows a placeholder.
- Not every title has an Indonesian subtitle. The fallback is the embedded English subtitle.
- The Indonesian subtitle search sends the anime title and episode number to OpenSubtitles.
- kitty and non-kitty terminals share the same watchlist and settings.

## License

MIT. See [LICENSE](LICENSE).

ani-tui builds on [ani-cli](https://github.com/pystardust/ani-cli), [toru](https://github.com/sweetbbak/toru), [AniList](https://anilist.co) and [OpenSubtitles](https://www.opensubtitles.org).
