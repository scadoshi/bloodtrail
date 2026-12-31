<img src="docs/icon.png" width="128" alt="Bloodtrail's icon">

# Bloodtrail

A Path of Exile 2 companion for Mac and Windows. It reads the game's log to work out which campaign zone you're in, then shows what to pick up there and where to go next.

![Campaign screen](docs/campaign.png)

## Install

**Windows 10 or 11:** download [Bloodtrail-Setup.exe](https://github.com/scadoshi/bloodtrail/releases/latest/download/Bloodtrail-Setup.exe) and open it. Windows will probably show a blue box that says "Windows protected your PC". Click More info, then Run anyway.

**Mac, macOS 15 or later:** download [Bloodtrail.dmg](https://github.com/scadoshi/bloodtrail/releases/latest/download/Bloodtrail.dmg), open it and drag Bloodtrail onto Applications. The first time you open it, macOS will say it couldn't verify that Bloodtrail is free of malware. Click Done, then go to System Settings, Privacy & Security, scroll down and click Open Anyway.

You get those because the downloads aren't signed with a developer certificate yet.

From 0.2.0 on, Bloodtrail tells you in the sidebar when there's a new version. Click it and it downloads, installs and opens again. To look for one yourself, click Check for updates. Older versions need the new one installed over them once.

The Windows version is new. It passes its tests on GitHub's Windows machines with a made-up game log, and it has been installed on one real PC so far. The Mac download is built for Apple silicon and Intel, but nobody has tried it on an Intel Mac.

## About it

This is a port of [P4wny PoE2 Companion](https://github.com/P4wnyhof/p4wny-poe2-companion), an Electron app by P4wnyhof. The features, the search text rules and most of the data come from there. I ported it with Claude to [Blood](https://github.com/anomalyco/blood), a faster, compiled language, and gave it a cleaner UI. The downloads are under 10 MB.

Each act is laid out as a route with everything worth getting in each zone, permanent buffs in gold. Skill points tick themselves off when the game's log mentions them. It doesn't mention boss kills or items, so you click those yourself.

Besides the campaign route there's a run timer with act splits, which stays in reach at the bottom of the other screens while a run is going. There's also a chart of how much XP you're getting for your level, and a builder for the text you paste into vendor and stash search boxes. Prices come from poe.ninja.

![Prices screen](docs/prices.png)

The Character screen shows how a character has been played: hours, deaths, the zones that killed you most, time per level and the passives you've taken. All of that comes from the game's log, which doesn't say how much damage you did or which skill got a kill, so neither does Bloodtrail. The rare monster count is a minimum, because the game only logs some of them.

![Character screen](docs/character.png)

Appearance, at the bottom of the sidebar, has three themes (dark, light and blood), eight accent colors and, on a Mac, a glass window with a slider for how much shows through.

![Light and blood themes](docs/themes.png)

The log also records your party's level-ups. Bloodtrail works out which character is yours, so a friend hitting 40 doesn't change your level.

Ctrl+Shift+Space shows or hides the window.

## Building it yourself

Install Blood (I used 0.0.28; it changes quickly, so other versions may not build this), then:

```bash
./make-app.sh
open out/Bloodtrail.app
```

`packaging/make-dmg.sh` makes the Mac download.

On Windows, run `packaging/windows.ps1` instead. It needs LLVM and the Visual Studio Build Tools, and makes `out/Bloodtrail-Setup.exe`.

I left out the original's price check, compact overlay and wiki pictures.

Bloodtrail looks for the log where the game normally puts it, including other Steam libraries on Windows. If it can't find it, it asks you to choose `Client.txt` yourself.

Your progress stays on your computer. The app goes online for two things: prices, while that screen is open, and asking GitHub whether there's a new version, when it opens and every six hours after.

## License

MIT, like the original. The route data is adapted from ExileXP and the zone levels from GuyThatDies' campaign XP guide. Details are in [THIRD_PARTY_NOTICES.txt](THIRD_PARTY_NOTICES.txt). Grinding Gear Games, who make Path of Exile 2, have nothing to do with this.
