# Bloodtrail

A Path of Exile 2 companion for Mac and Windows. It reads the game's log to work out which campaign zone you're in, then shows what to pick up there and where to go next.

![Campaign screen](docs/campaign.png)

This is a port of [P4wny PoE2 Companion](https://github.com/P4wnyhof/p4wny-poe2-companion), an Electron app by P4wnyhof. The features, the search text rules and most of the data come from there. I ported it with Claude to [Blood](https://github.com/anomalyco/blood), a faster, compiled language, and gave it a cleaner UI. The app comes out at about 5 MB.

Each act is laid out as a route with everything worth getting in each zone, permanent buffs in gold. Skill points tick themselves off when the game's log mentions them. It doesn't mention boss kills or items, so you click those yourself.

Besides the campaign route there's a run timer with act splits, a chart of how much XP you're getting for your level, and a builder for the text you paste into vendor and stash search boxes. Prices come from poe.ninja.

![Prices screen](docs/prices.png)

The Character screen shows how a character has been played: hours, deaths, the zones that killed you most, time per level and the passives you've taken. All of that comes from the game's log, which doesn't say how much damage you did or which skill got a kill, so neither does Bloodtrail. The rare monster count is a minimum, because the game only logs some of them.

![Character screen](docs/character.png)

Appearance, at the bottom of the sidebar, has three themes (dark, light and blood), eight accent colors and a switch for the glass window.

The log also records your party's level-ups. Bloodtrail works out which character is yours, so a friend hitting 40 doesn't change your level.

## Building it

Install Blood (I used 0.0.28; it changes quickly, so other versions may not build this), then:

```bash
./make-app.sh
open out/Bloodtrail.app
```

On Windows, run `packaging/windows.ps1` instead. It needs LLVM and the Visual Studio Build Tools, and makes `out/Bloodtrail-Setup.exe`. The Windows version is new and has only been run on GitHub's build machines so far.

Ctrl+Shift+Space shows or hides the window.

I left out the original's price check, compact overlay and wiki pictures.

Bloodtrail looks for the log where the game normally puts it, including other Steam libraries on Windows. If it can't find it, it asks you to choose `Client.txt` yourself.

Your progress stays on your computer. The app only goes online to get prices, and only while that screen is open.

## License

MIT, like the original. The route data is adapted from ExileXP and the zone levels from GuyThatDies' campaign XP guide. Details are in [THIRD_PARTY_NOTICES.txt](THIRD_PARTY_NOTICES.txt). Grinding Gear Games, who make Path of Exile 2, have nothing to do with this.
