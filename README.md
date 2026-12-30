# Colony Alerts

A [Whiskerwood](https://store.steampowered.com/app/2489330/) mod that makes important events hard to miss.

| Event | Alert |
|---|---|
| Ship under attack | Foghorn, and a red banner until the attack is over or you open the navy view (5 seconds if you're already in it) |
| Ship ready to trade | Foghorn, and a red banner for 5 seconds |
| Low fuel | At dawn, a softer sound and a red banner for 10 seconds, such as "LOW FUEL: less than 2 days" |

The low fuel alert compares your fuel with the most your colony used in one of the last 3 days. By default it warns below
2 days of fuel; you can choose 1, 2, 3 or 5. In summer it waits until less than 1 day is left. A colony that hasn't used
any fuel gets no warning.

The banner hides while the pause, settings, save or load menu is open, and comes back afterwards if it still applies.

Each alert can be turned off under **Settings > Mods**. All are on by default.

Tested on game version 0.7.216.0. English only for now.

## Install

On Steam, subscribe on the [Workshop](https://steamcommunity.com/sharedfiles/filedetails/?id=3865176559).

### By hand

Copy `ColonyAlerts.pak` and `ColonyAlerts.uplugin` into `%localappdata%\Whiskerwood\Saved\mods\ColonyAlerts\`.
Don't combine this with a Steam Workshop subscription to the same mod.

## Build from source

1. Set up the [Whiskerwood modkit](https://github.com/Whiskerwood-Modding/Whiskerwood-Project).
2. Clone this repository to `Content/Mods/ColonyAlerts` inside it. The folder name matters.
3. The `.lm` files are the source, written for the modkit's Loom plugin. Build them into Blueprints with
   `UnrealEditor-Cmd Whiskerwood.uproject -run=LoomBuild -unattended -nullrhi`.
4. Right-click the mod folder in the editor and choose `Cook & Install`. The mod uses pak chunk 1; change it in
   `PAL_ColonyAlerts` if another of your mods uses the same one.

### Tests

`UE=/path/to/engine tests/run.sh` builds the Blueprints and runs the unit tests in `tests/` (Linux, about 30 seconds, no
game needed). Add `--no-build` if they are already built. Close the editor first. The tests cover when to alert, not how
the alerts look or sound.

## Reporting a problem

Include the lines starting with `ColonyAlerts:` from `%localappdata%\Whiskerwood\Saved\Logs\modlog.txt`.

## AI use

This mod's code and text were written with AI (Claude, by Anthropic). I decided what it should do and tested it in the game. It contains no AI-generated art or sound: the sounds are the game's own.

## Credits

Created using the Whiskerwood modkit https://github.com/Whiskerwood-Modding/Whiskerwood-Project

MIT license, see [LICENSE](LICENSE). Not affiliated with the makers of Whiskerwood.
