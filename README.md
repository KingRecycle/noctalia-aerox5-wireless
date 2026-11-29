# Aerox 5 Wireless for Noctalia

Shows your SteelSeries Aerox 5 Wireless battery in the [Noctalia](https://noctalia.dev) bar. Click it to change the mouse's settings.

Needs Noctalia 5.6 or newer. On Noctalia v4, use the `v1-qml` tag instead.

## What you get

The bar shows the battery percent. It changes color at 50% and again at 20%. While charging it shows a charging icon. A moon means the mouse is asleep, and `?` means the dongle isn't plugged in.

Click the widget to open a panel where you can change:

- DPI presets, or one fixed DPI
- Polling rate
- Sleep timer and LED dim timer
- Lighting: Off, Reactive only, Custom zones or Rainbow cycle
- Reactive, which flashes a color each time you click

Changes reach the mouse right away and stay after you turn it off.

## Requirements

- Noctalia 5.6 or newer
- Python 3
- [rivalcfg](https://github.com/flozz/rivalcfg), to change settings. The battery display works without it.
- Access to the mouse's dongle. rivalcfg's udev rules give your user access. Run `sudo rivalcfg --update-udev` once to install them.

## Install

1. Download the plugin:

   ```sh
   git clone https://github.com/KingRecycle/noctalia-aerox5-wireless.git ~/.config/noctalia/plugins/aerox5-wireless
   ```

2. Tell Noctalia where to find it:

   ```sh
   noctalia msg plugins source add local path ~/.config/noctalia/plugins
   ```

3. Turn it on:

   ```sh
   noctalia msg plugins enable kingrecycle/aerox5-wireless
   ```

4. Add the Aerox 5 Wireless widget to your bar in Noctalia's settings.

To update, run `git pull` in the plugin folder, then turn the plugin off and on again:

```sh
noctalia msg plugins disable kingrecycle/aerox5-wireless
noctalia msg plugins enable kingrecycle/aerox5-wireless
```

## Settings

Open them with the gear button in the panel.

| Setting | What it does | Default |
|---|---|---|
| Battery check interval | Seconds between battery checks, 30 to 300 | 120 |
| rivalcfg path | Where rivalcfg is. Use the full path, like `~/.local/bin/rivalcfg`, if Noctalia can't find it. | `rivalcfg` |

## Good to know

- The controls gray out while the mouse is asleep or the dongle is unplugged. Move the mouse and they come back within 10 seconds.
- The mouse can't report its settings, so the panel shows what the plugin last sent.
- DPI presets are grayed out while a fixed DPI is set.
- For a color, pick one from the list or type a name or hex code, like `red` or `#ff0000`, and press Enter. The list includes colors from your Noctalia theme. Those are copied when you pick them and don't change with your theme later.
- A game may hitch for a moment when you change a setting, because rivalcfg reconnects the dongle. Battery checks don't do this.

## Coming from the v4 plugin

The first time it runs, the plugin copies your old v4 settings. It doesn't send anything to the mouse, since the mouse already has them.

## Development

```sh
tests/check.sh    # unit tests, type check, manifest lint and the reader's doctests
```

## Compatibility

Tested only with the Aerox 5 Wireless on its 2.4 GHz dongle. Other mice rivalcfg supports might work in the panel, but the battery display looks for this mouse only.

## AI disclosure

This plugin was 100% generated using Claude Code. I personally had no desire to learn a plugin system for a one-off plugin, so I let AI do it for me. I respect the opinion of those who would rather not use AI-generated code, so I'm disclosing this upfront so you can make your own informed choice to use the plugin or not.

## How AI was used

Tools: Claude (Claude Code). From 2026-10-31 on, commits Claude wrote carry a `Co-Authored-By: Claude` line, so `git log` shows which ones.

Roughly how much of the code AI wrote: **all**

**Code**
- [x] Wrote new features
- [x] Wrote tests
- [ ] Found bugs or issues for me to look into
- [x] Fixed bugs
- [x] Refactored existing code
- [x] Reviewed code before merge
- [ ] Autocomplete only

**Design and planning**
- [x] Chose the architecture or tech stack
- [x] Turned my ideas into written specs and plans
- [x] Made product or UX decisions
- [x] Drew UI mockups

**Writing**
- [x] Drafted the README and docs
- [x] Wrote commit messages and PR descriptions
- [x] Wrote text users see in the app

**Assets**
- [ ] Made images, icons, or art
- [ ] Made audio or voice

**In the app itself**
- [ ] The app sends your data to an AI model while it runs

**My part**
- [x] I made the product and design decisions
- [x] I tested the app myself
- [ ] I reviewed every AI change before it merged

## License

MIT
