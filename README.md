# Waystone

A Path of Exile 2 companion for the Mac. It reads the game's log file to follow you through the campaign, and it looks and behaves like a normal Mac app.

![Campaign screen](docs/campaign.png)

## Where it came from

Waystone is a port of [P4wny PoE2 Companion](https://github.com/P4wnyhof/p4wny-poe2-companion) by P4wnyhof, which is an Electron app. The features, the search text rules and most of the data are from that project, so credit for the idea goes there.

I ported it with Claude to [Blood](https://github.com/anomalyco/blood), a faster, compiled language, and gave it a cleaner UI. The finished app is about 5 MB. Waystone isn't affiliated with P4wnyhof.

## What it does

- Campaign shows the zone you're in, what to pick up there and where to go next, for all six acts.
- Experience shows how much XP you're getting at your level in the current area.
- Timer times a campaign run and splits it by act.
- Item Search builds the text you paste into a vendor, stash or relic search box.
- Prices lists poe.ninja values with 7-day trends.

If you play in a party, it works out which character is yours, so someone else's level-up doesn't replace your level.

![Prices screen](docs/prices.png)

Ctrl+Shift+Space shows or hides the window. "Keep on top" in the sidebar is meant to float it over the game.

## Building it

There's no download yet. Install [Blood](https://github.com/anomalyco/blood) (I used 0.0.28, and it's early enough that other versions may not work), then:

```bash
./make-app.sh
open out/Waystone.app
```

`blood test` runs the tests.

## What's missing

The original's price check, compact overlay and wiki pictures aren't here, and there's no settings screen. It only looks for the log where the Mac version of the game writes it: `~/Library/Application Support/Path of Exile 2/Cache/Logs/Client.txt`.

## Privacy

It reads the game's log and nothing else from the game. Your progress is saved on your Mac in `~/Library/Application Support/Waystone`. The only site it fetches from is poe.ninja, and only while Prices is open.

## License

MIT, same as the original. See [LICENSE](LICENSE). The route data comes from ExileXP and the zone levels from GuyThatDies' campaign XP guide; both are credited in [THIRD_PARTY_NOTICES.txt](THIRD_PARTY_NOTICES.txt).

Path of Exile 2 belongs to Grinding Gear Games, who have nothing to do with this project.
