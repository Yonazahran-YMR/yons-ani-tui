# AUR package

`PKGBUILD` for `ani-tui-git`. It tracks the `universal` branch, so the package follows the same code as the release archives.

Build and install locally:

```bash
sudo pacman -S --needed base-devel git
cd packaging/aur
makepkg -si
```

`ani-cli` and `toru` are optional dependencies. Install them from the AUR if you use those stream sources:

```bash
yay -S ani-cli toru
```

The package installs `/usr/bin/ani-tui`. Watchlist and settings stay in `~/.config/ani-tui`, independent of the package.
