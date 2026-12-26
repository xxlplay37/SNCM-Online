# Sonic Mania 3DS Online

[![Latest release](https://img.shields.io/github/v/release/xxlplay37/SNCM-Online?label=release&color=blue)](https://github.com/xxlplay37/SNCM-Online/releases/latest)
[![Downloads](https://img.shields.io/github/downloads/xxlplay37/SNCM-Online/total?color=brightgreen)](https://github.com/xxlplay37/SNCM-Online/releases)
[![Netplay tests](https://github.com/xxlplay37/SNCM-Online/actions/workflows/netplay-tests.yml/badge.svg?branch=main)](https://github.com/xxlplay37/SNCM-Online/actions/workflows/netplay-tests.yml)
[![Stars](https://img.shields.io/github/stars/xxlplay37/SNCM-Online?style=flat&color=yellow)](https://github.com/xxlplay37/SNCM-Online/stargazers)
[![Issues](https://img.shields.io/github/issues/xxlplay37/SNCM-Online)](https://github.com/xxlplay37/SNCM-Online/issues)
![Platform: Nintendo 3DS](https://img.shields.io/badge/platform-Nintendo%203DS-red)

A fork of [tinaut1986's Sonic Mania for 3DS and PS Vita](https://github.com/tinaut1986/RSDKv5-Decompilation) that adds
**two-player netplay on the Nintendo 3DS**: local wireless, the same Wi-Fi, or the internet. Everything else is that port, as
described below. The online mode is young: see [what has been tried](docs/netplay.md).

* **VERSUS**: a race to the signpost, each player on their own screen.
* **CO-OP**: the game together, the second player as the sidekick. The camera follows the host.

The new **ONLINE** tab of the bottom screen:

| | | |
|:---:|:---:|:---:|
| ![ONLINE tab: local wireless, same Wi-Fi or internet](docs/images/3ds-online-menu.png) | ![INTERNET: peer to peer or a dedicated server](docs/images/3ds-online-internet.png) | ![The host's room code](docs/images/3ds-online-code.png) |
| Pick how to connect | Internet: nothing to set up | The host gets a room code |
| ![Typing the room code](docs/images/3ds-online-join.png) | ![The lobby in VERSUS](docs/images/3ds-online-lobby.png) | ![The lobby in CO-OP](docs/images/3ds-online-lobby-coop.png) |
| The other player types it | VERSUS: a race | CO-OP: the game together |

<sub>Pictures drawn on a PC by the menu's own code, with example names and codes; the console's font differs slightly.</sub>

### Playing online

1. Both consoles need **the same version of this port and the same `Data.rsdk`**. An emulator can play with a console, not
   over local wireless.
2. On the bottom screen, open the **ONLINE** tab. One player picks **HOST**, the other **JOIN**, for the same way:
   LOCAL WIRELESS, SAME WI-FI (pick the game in the list) or INTERNET (type the host's room code).
3. The host picks the mode, the zone and the act, each player a character, and the host starts.

INTERNET > PLAY ONLINE offers two ways; both players choose the same one, then share a room code:

* **PEER TO PEER**: console to console, nothing to install and no router setting to change. It works between most homes. To find
  each other the consoles use public services (STUN servers, and an MQTT broker that gets the two addresses encrypted with the
  code), and they may ask the router for a port for two hours (UPnP or NAT-PMP). Each player can learn the other's IP address, so
  give the code only to who you play with. A strict router is crossed too, most of the time (below).
* **DEDICATED SERVER**: everything goes through a server you or a friend run ([`tools/server`](tools/server/server.py), a small Python
  program; `start-server.bat` on Windows), and no other service. Type its address in the ONLINE tab, or as the only line of
  `netplay-server.txt` in the game's folder on the SD card. When it does not answer, the consoles go peer to peer. Any router lets it through on the players' side; the server itself must
  be reachable: a small rented machine, or a PC whose router sends UDP port 35018 to it.

### When it does not connect

There is nothing to set up: when one of the two routers is a strict one (many mobile networks are), the consoles look for a way through
it by themselves, for up to 40 seconds. Only **two** strict connections face to face have no direct way (two phones sharing their mobile
connection, say). Use a home's Wi-Fi on one side, try again, or, if it has to work there too, give one console a relay account
(optional, free):

1. Make an account with a TURN provider that has a free plan, for example [ExpressTURN](https://www.expressturn.com/) or
   [Metered's Open Relay](https://www.metered.ca/tools/openrelay/). A match uses about 50 MB an hour. Note the server, the user name and the
   password (a permanent one, not a temporary one).
2. Write them on one line in `netplay-turn.txt`, in `sdmc:/3ds/Sonic Mania 3DS/`: `server:port user password`.

To make a build that has it for all its players, put the same line in `turn.txt` next to `compile-cia.bat` (git ignores it), or in the
repository's `NETPLAY_TURN` secret for the releases. Anyone can then dig the account out of the build: use one made for this only.

### Building it on Windows

Get the source with `git clone --recurse-submodules https://github.com/xxlplay37/SNCM-Online.git` (GitHub's ZIP lacks a part of it) and double-click **`compile-cia.bat`**. It says what is
missing (devkitPro), fetches the 3DS libraries and makes `SonicMania-online.cia`. `compile-cia.bat dev` makes the build with the
log and the FTP server.

---

# Sonic Mania for 3DS and PS Vita

Ports of *Sonic Mania* to the **Nintendo 3DS** and the **PS Vita**, built on the RSDKv5 decompilation. On both
consoles the game is drawn by the GPU instead of the CPU: on the 3DS it runs on the **Old 3DS and 2DS** as well as the
New 3DS, on the Vita at 60 fps, Special Stages included.

| | Nintendo 3DS | PS Vita |
|---|---|---|
| Package | CIA, installs as **Sonic Mania 3DS** | VPK, installs as **Sonic Mania** (`SMNA00001`) |
| Data and saves | `sdmc:/3ds/Sonic Mania 3DS/` | `ux0:data/SonicMania/` |
| Install with | FBI (or the release's QR code) | VitaShell |
| State | stable releases since v0.2 | stable releases since v0.5.5 (betas from `vita-v0.5.0`) |

Downloads are on this repository's [releases](../../releases). A release
holds the 3DS's files, the Vita's or both: its title says which.

No game data is distributed with this project. You need your own copy of Sonic Mania: its `Data.rsdk` file.

**Do not use this project to pirate Sonic Mania or any other Retro Engine game.** The Retro Engine and Sonic Mania
belong to their owners (the engine to [Evening Star](https://eveningstar.studio/), the game to SEGA); please support
their work.

## Origin

* [RSDKModding/RSDKv5-Decompilation](https://github.com/RSDKModding/RSDKv5-Decompilation): the decompilation of the
  Retro Engine v5 / v5U this repository is a fork of.
* [RSDKModding/Sonic-Mania-Decompilation](https://github.com/RSDKModding/Sonic-Mania-Decompilation): the game's code.
* [SaturnSH2x2/RSDKv5-Decompilation](https://github.com/SaturnSH2x2/RSDKv5-Decompilation/tree/3ds-main): the New 3DS
  port this one started from. It has since diverged: its own application, a GPU renderer, bottom screen and tools.
* SonicMastr's earlier PS Vita port, a useful reference when this one started. This one is not built on it: it is
  the 3DS port's engine, with the Vita's own GPU renderer.

## Features

On both consoles:

* **GPU renderer**: tile layers, sprites, the Special Stages' 3D scenes, rotozoom layers and the masked and tinted inks
  are drawn by the GPU; the original software renderer stays as reference and fallback (DEBUG > RENDERER in debug
  builds).
* **In-game updates** from this repository's releases, checked against a SHA-256 digest (see [Updates](#updates)).
* **Achievements**: the PC game's 18 achievements, kept with the saves: a list with each one's picture (the trophy icons
  of the PS4 version), description and unlock date, and the unlock notice with a sound.
* **Sonic Mania Plus** (Mighty, Ray, Encore mode), off by default (see below).
* Debug builds (the beta releases) add a DEBUG tab with frame timings, renderer statistics and switches.

### Nintendo 3DS

* GPU renderer on citro3d.
* **Stereoscopic 3D**: the layers are set in depth by their parallax, with the HUD in front; the Special Stages' models
  too. Lower the 3D slider for the flat picture.
* **Frame pacing** for the Old 3DS: AUTO skips a late picture, 30 FPS draws every other one, OFF draws them all (the
  game slows down instead).
* **Bottom screen**:
  * GAME: the stage, the mode, the characters; time, score, rings and lives with the game's own HUD art (the time at
    the game's rate); the save's chaos emeralds; a row with the item boxes picked up (a shield or a power stays as long
    as it lasts).
  * OPTIONS: frames (AUTO, 30 FPS, OFF), an FPS counter on the top screen, the game's HUD hidden while the GAME tab
    shows it, Sonic Mania Plus, and four themes: CLASSIC, with an ACCENT colour (Mania, Sonic, Knuckles, Super
    Sonic, Green Hill or grey), and OPTIONS, PAUSE and MAIN MENU, drawn like the game's own menus with its letters
    and art. LOADING: a box with a progress bar on the bottom screen, or only the game's own spinning ball in the top
    screen's bottom right corner, as the original.
  * A touch on the clock, Wi-Fi and battery opens a small menu with TURN SCREEN OFF: the bottom screen goes black (a
    faint bulb stays in its bottom right corner), and a touch on the bulb brings it back.
  * ACHIEVEMENTS, with the unlock notice on the top screen (the game's own) or the bottom one.
  * UPDATES: in-app updates with a STABLE and a + BETAS channel.
  * A loading box with the step, the file and a bar while the game loads.
* The bottom screen's text follows the language chosen in the game (English, French, Italian, German, Spanish,
  Japanese).
* The debug builds' FTP server with a remote control (scene jumps, screenshots, recorded runs).

Screenshots taken on an Old 2DS (the top screen at 400x240, the bottom one at 320x240), the game drawn by the GPU:

| | |
|---|---|
| ![Green Hill Zone, the bottom screen's GAME tab](docs/images/3ds-green-hill.png) | ![Chemical Plant Zone, the ACHIEVEMENTS tab](docs/images/3ds-chemical-plant.png) |
| ![Studiopolis Zone, the UPDATES tab](docs/images/3ds-studiopolis.png) | ![Special Stage 1, the OPTIONS tab in the CLASSIC theme](docs/images/3ds-special-stage.png) |

The bottom screen's themes (CLASSIC, OPTIONS, PAUSE, MAIN MENU) and the notice of a new version:

| | | |
|---|---|---|
| ![CLASSIC theme](docs/images/3ds-theme-classic.png) | ![OPTIONS theme](docs/images/3ds-theme-options.png) | ![PAUSE theme](docs/images/3ds-theme-pause.png) |
| ![MAIN MENU theme](docs/images/3ds-theme-main-menu.png) | ![A new version offered at start](docs/images/3ds-update-popup.png) | |

### PS Vita

* GPU renderer on SceGxm, with the CPU, bus and GPU clocks raised: 60 fps in the stages and the Special Stages.
* **Pause menu** on SELECT, over the game (the 3DS's bottom screen, on the Vita's screen), driven with the buttons or
  the touch screen:
  * GAME: the stage, the characters, time, score, rings and lives with the game's HUD art, the chaos emeralds and the
    item boxes picked up.
  * ACHIEVEMENTS.
  * OPTIONS: an FPS counter, the scaling, the camera, Sonic Mania Plus, the EXTRAS tab, the intro video, FRAME SKIP,
    the theme, the font, and the loading screen (LOADING: a box with a progress bar, or only the game's own spinning
    ball in the bottom right corner, as the original), and the accept button (AUTO follows the console's own; cross or
    circle swaps accept and back in the game's menus and this one).
  * UPDATES: version, update, betas, check at start, and the notes of what is new.
  * EXTRAS (when turned on): immortal, air jump (hold triangle), the character (Mania Mode: Sonic, Tails, Knuckles, and
    Mighty and Ray with Plus; it changes at once in a stage) and a stage select.
  * Four themes (OPTIONS > THEME): MAIN MENU, MANIA, PAUSE (the game's own menus, with its letters and art) and
    CLASSIC; the game's font or the system's (OPTIONS > FONT).
* **Scaling**: SHARP (even pixels with soft edges), SMOOTH, PIXEL, and two pixel-perfect ones, one game pixel to one
  screen pixel at 960x544 or two at 480x272 (x2), which fill the screen in the stages and show more around the player.
  Menus stay 424x240.
* **FRAME SKIP**: when a frame cannot be drawn in time the game keeps its full speed and skips drawing it (pixel
  perfect at 960x544 needs it).
* **Camera**: AHEAD moves the view ahead of the player at high speed; CLASSIC is the game's own.
* The game's own videos play as they are (decoded with the Vita's NEON): no conversion needed.
* **Trophies**: the achievements are Vita trophies too (18 and a platinum) with Rinnegatamante's
  [NoTrpDrm](https://github.com/Rinnegatamante/NoTrpDrm) plugin (firmware 3.60 to 3.68). The game carries it and
  offers once to install it (it goes to `ur0:tai/`, under `*main` in taiHEN's `config.txt`, keeping a copy of that
  file; then a restart). Achievements unlocked before it was installed become trophies at the next start. Without it
  nothing changes.
* PlayStation button prompts, and the console's user name in the main menu.

Screenshots taken on a PS Vita (PCH-1000), at the console's 960x544.

The scalings, on Green Hill Zone: SHARP (the game's 424x240 to the whole screen), PIXEL PERFECT (one game pixel to one
screen pixel: the whole stage around the player) and PIXEL PERFECT X2 (two screen pixels to a game pixel, 480x272):

| | |
|---|---|
| ![SHARP scaling](docs/images/vita-scale-sharp.png) | ![PIXEL PERFECT scaling](docs/images/vita-scale-pixel-perfect.png) |
| ![PIXEL PERFECT X2 scaling](docs/images/vita-scale-pixel-perfect-x2.png) | ![Chemical Plant Zone in PIXEL PERFECT](docs/images/vita-chemical-plant.png) |
| ![Studiopolis Zone in PIXEL PERFECT](docs/images/vita-studiopolis.png) | ![Special Stage 1](docs/images/vita-special-stage.png) |
| ![Special Stage 4](docs/images/vita-special-stage-4.png) | ![The title screen](docs/images/vita-title.png) |

The main menu, and the pause menu on SELECT (MAIN MENU theme):

| | |
|---|---|
| ![The main menu, with the console's user name](docs/images/vita-main-menu.png) | ![The pause menu's GAME tab](docs/images/vita-menu-game.png) |
| ![The pause menu's OPTIONS tab](docs/images/vita-menu-options.png) | ![The pause menu's ACHIEVEMENTS tab](docs/images/vita-menu-achievements.png) |
| ![The pause menu's UPDATES tab](docs/images/vita-menu-updates.png) | ![The pause menu's EXTRAS tab](docs/images/vita-menu-extras.png) |

The other themes: CLASSIC, MANIA and PAUSE:

| | | |
|---|---|---|
| ![CLASSIC theme](docs/images/vita-theme-classic.png) | ![MANIA theme](docs/images/vita-theme-mania.png) | ![PAUSE theme](docs/images/vita-theme-pause.png) |

## Installation

### Nintendo 3DS

1. Install the CIA from the latest release with FBI (or scan the QR code in the release). There is no 3DSX release:
   from the Homebrew Launcher the game does not get enough memory.
2. Copy `Data.rsdk` from your copy of Sonic Mania (on PC, the game's install folder) to:

```text
sdmc:/3ds/Sonic Mania 3DS/
```

If that folder has no `Data.rsdk`, the game reads the one of the original 3DS port's folder (`sdmc:/3ds/SonicMania/`)
in place, and at the first start it offers once to copy that folder's saves. Both applications can be installed side
by side.

The sound needs your console's DSP firmware (`sdmc:/3ds/dspfirm.cdc`, the file other homebrew uses too). If it is
missing or damaged the game says so and offers to extract it from the console itself (EXTRACT); without it the game
runs, silent. It is Nintendo's, so it is never part of a download.

**Videos** (the intro and the endings): the game's own are 1024x512, too heavy for an Old 3DS, which shows only a few
frames a second of them (the game says so under the picture: the game is not broken). Convert them once on a PC (about
a minute) with the converter: `sonic-mania-3ds-video-converter-vX.Y.Z.zip` on each 3DS release's page (or the `tools`
folder of this repository). Unzip it and double-click `convert-videos.bat` on Windows, or run `convert-videos.sh` on
Linux and macOS. A window opens (in the PC's language, or the one picked in it): choose your `Data.rsdk` (it finds
Steam's) and what to make, and follow the bar. The launchers check for Python 3 and ffmpeg and offer to install what is
missing (with winget on Windows, with the system's package manager on Linux and Homebrew on macOS).

It makes either a `Video` folder, to copy into `sdmc:/3ds/Sonic Mania 3DS/` (about 12 MB), or a copy of `Data.rsdk`
with the converted videos inside it (about 44 MB smaller), to put on the SD card in place of the original. In a
terminal it works too:

```text
python3 tools/convert-videos.py "path/to/Data.rsdk" Video
python3 tools/convert-videos.py "path/to/Data.rsdk" --pack Data-3ds.rsdk
```

OPTIONS > VIDEOS shows how many are converted. The Vita does not need them.

### PS Vita

Needs a Vita with HENkaku or Ensō and VitaShell.

1. Copy `sonic-mania-vita-vX.Y.Z.vpk` from the latest Vita release to the Vita and install it with VitaShell.
2. Copy `Data.rsdk` from your copy of Sonic Mania to:

```text
ux0:data/SonicMania/
```

The options are kept in `port-settings.ini` there, the game's own settings and saves next to it.

If that folder has no `Data.rsdk`, the game reads the one of SonicMastr's earlier Vita port (`ux0:data/Mania/`) in
place, and at the first start it offers once to copy that folder's saves. Both can be installed side by side.

### Sonic Mania Plus

**Sonic Mania Plus** (Mighty, Ray, Encore mode) is off by default, as the decompilation's license asks of every build
given to anyone. When the game data has the Plus content, the first start asks whether to turn it on; do so only if
you own Sonic Mania Plus. It can be changed later in OPTIONS (SONIC MANIA PLUS), from the next start.

## Updates

Both consoles update themselves from the releases (Wi-Fi required). Save your game first: the game starts again after
an update. The notes show every release between the installed version and the one offered.

* **3DS**: open the **UPDATES** tab on the bottom screen, pick the **STABLE** or **+ BETAS** channel and install. The
  CIA is checked against its SHA-256 digest before it replaces the installed one.
* **PS Vita**: SELECT > **UPDATES**. Cross on VERSION looks for a newer one, cross on UPDATE downloads and installs it
  (BETAS offers betas too; AUTO CHECK looks at every start and says so for a few seconds, nothing installs by itself).
  The VPK is checked against its SHA-256 digest, its files replace the installed ones and the game starts again.

Each console is offered only the releases made for it: a release for both, or one for that console alone.

## Building

### Nintendo 3DS

Requirements: devkitPro with devkitARM, libctru, citro2d, citro3d and the 3DS portlibs the updater needs (curl,
mbedTLS, jansson, zlib), plus `3ds-libtheora` (the build script can use an unpacked copy in `.deps/`).

```sh
./build_3ds.sh                      # bin/3DS/CTR/RSDKv5U.3dsx (with the dev tools)
./build_3ds.sh --cia                # also 3ds/out/SonicMania.cia
DEV_TOOLS=0 ./build_3ds.sh --cia    # without the dev tools
./build_3ds.sh --install <3ds-ip>   # build, upload and install over the running game (dev builds)
```

### PS Vita

Requirements: [VitaSDK](https://vitasdk.org) with its `sdl2`, `libogg`, `libvorbis`, `libtheora`, `curl`, `openssl`,
`zstd` and `zlib` packages. Two libraries are built from source into `.deps/vita` first:

```sh
bash tools/vita/build-jansson.sh    # required: VitaSDK's jansson is built with -fPIC, which the Vita's linker refuses
bash tools/vita/build-libtheora.sh  # optional: the video decoder with its NEON code
./build_vita.sh                     # build/vita/SonicMania.vpk (on Windows it runs itself in WSL)
```

### Releases

A tag builds and publishes a release (`.github/workflows/build-release.yml`): `vX.Y.Z` for both consoles,
`3ds-vX.Y.Z` for the 3DS only, `vita-vX.Y.Z` for the Vita only, all with one version counter
([docs/release-notes](docs/release-notes/README.md)). Contributor and workflow notes are in [CLAUDE.md](CLAUDE.md) and
[docs/PLAN.md](docs/PLAN.md), the renderers' in [docs/gpu-renderer.md](docs/gpu-renderer.md) and
[docs/vita.md](docs/vita.md).

## Credits

* [Evening Star](https://eveningstar.studio/): the Retro Engine (RSDK).
* Rubberduckycooly and chuliRMG ([RSDKModding](https://github.com/RSDKModding)): the decompilation of RSDKv5(U) and of
  Sonic Mania.
* [SaturnSH2x2](https://github.com/SaturnSH2x2): the original Nintendo 3DS port.
* SonicMastr: the earlier PS Vita port, a useful reference when this one started.
* [tinaut1986](https://github.com/tinaut1986/RSDKv5-Decompilation): the ports this fork is built on (GPU renderers, Old 3DS work, bottom screen, the Vita port,
  updaters).

## Star history

<a href="https://star-history.com/#xxlplay37/SNCM-Online&amp;Date">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://api.star-history.com/svg?repos=xxlplay37/SNCM-Online&amp;type=Date&amp;theme=dark">
    <img alt="Star history chart" src="https://api.star-history.com/svg?repos=xxlplay37/SNCM-Online&amp;type=Date" width="600">
  </picture>
</a>

## License

The code is covered by the **RSDKv5(U) Decompilation Source Code License**: see [LICENSE.md](LICENSE.md). In short:
no commercial use, the original developers and the decompilation's authors must be credited, no game assets may be
distributed, and every fork follows the same license.
