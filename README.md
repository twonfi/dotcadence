# DotCadence

![](screenshot/plasma.png)

> Screenshot by Cadence, [wallpaper](https://github.com/ublue-os/bazzite/blob/main/press_kit/art/Bazzite_Giants.jpg) © ~2025 Poulpi, [CC BY 4.0 International](https://github.com/ublue-os/bazzite/blob/main/press_kit/art/Bazzite_Giants.copying) (yes, it was originally from Bazzite, but it's cool and all that stuff, so I chose it as my wallpaper)

This is a set of dotfiles and configs for Debian, Hyprland (minimal), Zsh, MPD, etc.

It's by Cadence, so expect references to Pokémon, Rift of the NecroDancer, Cadence of Hyrule, and pixel art.

The directory structure is mostly flat, symlinked to `$DOTCADENCE/stow` for GNU Stow usage.

You can adapt them; however, don't use them directly as so many things (most notably Pokémon, and the number of files with `pokemon` somewhere) are hardcoded. That said, you can try to fit this to your liking if you like my configs.

## Usage
### Debian systems
DotCadence was written for Debian stable systems. It should also work great on Debian testing and sid systems, and (to a lesser degree) other Debian-based distros (like Ubuntu), although I mainly use Debian trixie.

The package lists are in the `debian/` directory. Many packages are backported, although I need to check that. (Don't worry about backports on testing or sid.)

### Other Linux distros
You might need to find equivalent packages for other Linux systems, although I do try to get this working on Arch too.

### Windows
A subset of shell enhancements is available for Windows, namely in the `powershell/` directory and the `cadence.omp.toml` Oh My Posh file. (They also work on Linux. `cmd.exe` is not supported.)

For the full Linux shell experience, you will need WSL (1 or 2).

### macOS
I don't own a Mac, so don't expect macOS support.

## Utils
The `update_dotcadence` file is a naïve script. All it does is it runs `git pull` in the DotCadence directory.

I plan to make Rift, or actual DotCadence utils, but I don't really want to write it right now.

## Wallpapers
My wallpaper selection changes frequently, but here are some of the best ones:

* Pokémon fan art
  * [Ensnared](https://ko-fi.com/s/a10ac851e5) by Guwel.art (Ko-fi, free as in price)
* A lot of the [Pepper&Carrot wallpapers](https://www.peppercarrot.com/en/wallpapers/index.html) by David Revoy (direct download, free as in freedom with no-AI clause)

## Specific modules
### rmpc
The rmpc config is designed to work with my own modifications (hosted on [github/twonfi/rmpc](https://github.com/twonfi/rmpc)). They will work with upstream rmpc, but some details may be missing.

### fastfetch
#### Pokémon sprites
The files are generated using a program called krabby, which has a lot of Pokémon sprites that can be displayed in the terminal.

krabby is not a dependency of DotCadence, as the files are stored in the `Pokémon/` directory. However, krabby can be used to auto-display missing sprites.

Also, the Debian (trixie) version of fastfetch cannot be used as it is too old to support the Pokémon feature. Either wait for forky to come out, use forky, or [build fastfetch yourself](https://github.com/fastfetch-cli/fastfetch/wiki/Building)

## FAQ
### When is Neovim config being added to DotCadence?
It's a mess bootstrapped by LazyVim. Because of that, I haven't figured out how to safely export it yet.

### When is KDE Plasma config being added to DotCadence?
While it's possible to use `konsave` to export the config, it might contain secrets and things that may have licensing issues, so I need to manually review the generated archive.

### What font do you use?
Source Sans 3, Departure Mono (used sparingly), and Cascadia Code.

### How do I load the shell environment?
Use zsh, clone the DotCadence repository as `$HOME/dotcadence/`, then run `source $HOME/dotcadence/zshenv` then `source $HOME/dotcadence/zshrc`. Then, stow it as described as follows.

### How do I stow this?
With the DotCadence `zshrc` loaded, use GNU `stow` in `$DOTCADENCE/stow/`. The `zsh` package is the most important.

### Why don't you put stowable files in `$DOTCADENCE`?
To make the files visible when browsing the repository and because that's how I did this before DotCadence.

### Why is your terminal so small?
So that it doesn't cover the wallpaper. Yes, Firefox covers most of the background, but when not using Firefox, I _do_ want most of my screen to be the wallpaper. I have a Hi-DPI screen ("Retina display", also referred to as a 125% screen),

### How do I regain Control of the "Copilot" key, now that I'm stuck with the so-called Copilot+ PC, even though the manufacturer pre-installed Ubuntu on my system?
Install `keyd`. (It's packaged in Debian.) Then, edit (`sudoedit`) `/etc/keyd/default.conf`:

```ini
[ids]
*

[main]
# Copilot key
leftshift+leftmeta+f23 = layer(control)
```

### What is CadenceNet? What's with the Pokémon references?
It's my personal network and infrastructure, hosted on cadencenet.com.

CadenceNet hostnames are named after Pokémon (filtered to `^[A-Za-z0-9]+$`, lowercased, like `ceruledge.cadencenet.com`). The reasons are:

- Fun
- Maps to IP addresses I can use the Pokédex to look up
  - Yes, there is `a.twonum-servers.net` which hosts the CadenceNet DNS (and itself), but in case that fails (and I no longer have `internal.twonum-servers.net`), the Pokédex is everywhere.
  - Just take the number (like `#0937`), divide it by 10 (`9.37`), then prepend `"10.100."`, so `10.100.9.37`.
- fastfetch logos
- Creates relations with evolutions/forms (VM on armarouge: charcadet)
- I don't know anyone else that names computers after Pokémon, so probably less conflicts

### But really, what's with the Pokémon references?
SssssSssSssHhHHHHhhHHhhHSshHH!!!!!!!

<details><summary>Do you really want to know?</summary>
1. Because I still like Pokémon.
2. Science isn't about "why." It's about "why not." &mdash;Cave Johnson
3. I was exposed to Pokémon sprite displayers like krabby.
4. Wallpapers. No, I do not have a good photograph to use as a wallpaper.
</details>

## License
```
Copyright (C) 2026 Cadence (twonum.org)

This file is part of DotCadence.

DotCadence is free software: you can redistribute it and/or modify
it under the terms of the GNU General Public License as published by
the Free Software Foundation, either version 3 of the License, or
(at your option) any later version.

DotCadence is distributed in the hope that it will be useful,
but WITHOUT ANY WARRANTY; without even the implied warranty of
MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
GNU General Public License for more details.

You should have received a copy of the GNU General Public License
along with DotCadence.  If not, see <https://www.gnu.org/licenses/>.

SPDX-License-Identifier: GPL-3.0-or-later
```

See the `COPYING` file for licensing. There are also supplementary files to the main file (`COPYING.*`). These do not apply to original DotCadence files themselves, but only external resources as mentioned.

