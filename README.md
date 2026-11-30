# DotCadence

![](screenshot/desktop.png)

> Screenshot by Cadence, [wallpaper](https://www.peppercarrot.com/0_sources/0ther/wallpapers/hi-res/2021-12-15_Episode-36-The-temple-of-Ah_by-David-Revoy.jpg) © 2021 David Revoy, [CC BY 4.0 International](https://www.peppercarrot.com/en/about/index.html#license)

This is a set of dotfiles and configs for Debian, KDE Plasma, Hyprland (minimal), Zsh, MPD, etc. It's by Cadence, so expect references to Pokémon, Pepper&Carrot, Rift of the NecroDancer, and pixel art.

The directory structure is mostly flat, symlinked to `$DOTCADENCE/stow` for GNU Stow usage.

You can adapt them; however, don't use them directly as so many things (most notably Pokémon, and the number of files with `pokemon` somewhere) are hardcoded. That said, you can try to fit this to your liking if you like my configs.

## Utils
The `update_dotcadence` file is a naïve script. All it does is it runs `git pull` in the DotCadence directory.

I plan to make Rift, or actual DotCadence utils, but I don't really want to write it right now.

## Wallpapers
My wallpaper selection changes frequently, but here are some of the best ones:

* Pokémon fan art
  * [Ensnared](https://ko-fi.com/s/a10ac851e5) by Guwel.art (Ko-fi, free as in price)
* A lot of the [Pepper&Carrot wallpapers](https://www.peppercarrot.com/en/wallpapers/index.html) by David Revoy (direct download, free as in freedom with no-AI clause)

## What is CadenceNet? What's with the Pokémon references?
It's my personal network and infrastructure, hosted on cadencenet.com.

Most CadenceNet servers follow an arbitrary naming scheme, but new ones (after mid-2026) use Pokémon names:

- Fun
- Maps to IP addresses I can use the Pokédex to look up
- Fastfetch logos
- Creates relations with evolutions/forms (VM on armarouge: charcadet)
- I don't know anyone else that names computers after Pokémon, so probably less conflicts

## cadefetch Pokémon implementation details
The files are generated using a program called krabby, which has a lot of Pokémon sprites that can be displayed in the terminal.

krabby is not a dependency of DotCadence, as the files are stored in the `Pokémon/` directory.

## License
See the `COPYING` file for licensing. There are also supplementary files to the main file (`COPYING.*`).

