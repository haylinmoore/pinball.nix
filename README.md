# pinball.nix

Play real pinball machines on Linux with [Visual Pinball X](https://github.com/vpinball/vpinball). One command picks a table, downloads it and starts playing:

```sh
nix --extra-experimental-features 'nix-command flakes' run github:haylinmoore/pinball.nix
```

Name a table to skip the menu, e.g. `nix run github:haylinmoore/pinball.nix -- godzilla` or `nix run github:haylinmoore/pinball.nix#godzilla`. Tables open fullscreen; add `-DisableTrueFullscreen` after the table name to play in a window. The first run of a table downloads it, which can take a few minutes for big ones. Requires [Nix](https://nixos.org/download) on x86_64 Linux.

## Controls

| Action | Key |
| --- | --- |
| Insert coin | 5 |
| Start game | 1 |
| Launch ball | Enter |
| Left and right flippers | Left and Right Shift |
| Pause menu | Esc |

## Tables

| Launcher | Table | Author | Source |
| --- | --- | --- | --- |
| `attack-from-mars` | Attack from Mars | g5k 1.3.11 | [Batocera 43.1](https://archive.org/details/batocera-43.1-vpinball-roms) |
| `medieval-madness` | Medieval Madness | VPW 1.0.1 | [Batocera 43.1](https://archive.org/details/batocera-43.1-vpinball-roms) |
| `godzilla` | Godzilla | Marty02 2.6 | [Batocera 43.1](https://archive.org/details/batocera-43.1-vpinball-roms) |
| `cactus-canyon` | Cactus Canyon | VPW 1.1 | [Batocera 43.1](https://archive.org/details/batocera-43.1-vpinball-roms) |
| `monster-bash` | Monster Bash | Bigus 2.0 | [Batocera 43.1](https://archive.org/details/batocera-43.1-vpinball-roms) |
| `star-trek` | Star Trek | TastyWasps 1.09 | [Batocera 43.1](https://archive.org/details/batocera-43.1-vpinball-roms) |
| `white-water` | White Water | Flupper 1.2 | [Batocera 43.1](https://archive.org/details/batocera-43.1-vpinball-roms) |
| `eight-ball-deluxe` | Eight Ball Deluxe | bord 2.0 | [Batocera 43.1](https://archive.org/details/batocera-43.1-vpinball-roms) |
| `addams-family` | The Addams Family | g5k 2.4.41 | [Batocera 43.1](https://archive.org/details/batocera-43.1-vpinball-roms) |
| `black-knight-sword-of-rage` | Black Knight Sword of Rage | Vinch52 3.8.5 | [Batocera 43.1](https://archive.org/details/batocera-43.1-vpinball-roms) |
| `black-knight` | Black Knight | bord 3.0 | [Batocera 43.1](https://archive.org/details/batocera-43.1-vpinball-roms) |
| `black-knight-2000` | Black Knight 2000 | UnclePaulie 2.0.2 | [Batocera 43.1](https://archive.org/details/batocera-43.1-vpinball-roms) |
| `x-men` | X-Men | VPW 1.0 | [Batocera 43.1](https://archive.org/details/batocera-43.1-vpinball-roms) |
| `dragonfist` | Dragonfist | UnclePaulie 2.0.5 | [Batocera 42](https://archive.org/details/24-stern-2009) |
| `mata-hari` | Mata Hari | UnclePaulie 2.0.0 | [Batocera 42](https://archive.org/details/24-stern-2009) |
| `fathom` | Fathom | UnclePaulie 2.0.1 | [Batocera 42](https://archive.org/details/24-stern-2009) |
| `harlem-globetrotters` | Harlem Globetrotters On Tour | VPW 1.0 | [Batocera 42](https://archive.org/details/24-stern-2009) |
| `stars` | Stars | 1.2 | [Visual Pinball part 2](https://archive.org/details/visual-pinball-part-2-of-3-solid-state-table) |
| `surf-champ` | Surf Champ | EMUnderdogs 2.0.1 | [Batocera 42](https://archive.org/details/24-stern-2009) |
| `who-dunnit` | WHO dunnit | ninuzzu 1.0 | [Visual Pinball part 2](https://archive.org/details/visual-pinball-part-2-of-3-solid-state-table) |
| `hot-doggin` | Hot Doggin' | Bigus 2.0 | [Visual Pinball part 2](https://archive.org/details/visual-pinball-part-2-of-3-solid-state-table) |
| `full-house` | Full House | Drinkcristal 1.1.0 | [Visual Pinball part 1](https://archive.org/details/visual-pinball-part-1of-3-electro-mechanical-table) |
| `incredible-hulk` | The Incredible Hulk | Styx 1.34 | [Visual Pinball part 2](https://archive.org/details/visual-pinball-part-2-of-3-solid-state-table) |
| `space-cadet` | Space Cadet | JPSalas 4.3 | [VPX 10.7.3 with Space Cadet](https://archive.org/details/vpinball-x-73-space-cadet) |
| `embryon` | Embryon | UnclePaulie 2.0.2 | [Batocera 42](https://archive.org/details/24-stern-2009) |
| `paragon` | Paragon | bord 2.37 | [Batocera 42](https://archive.org/details/24-stern-2009) |

## Other ways to play

`nix run .#visual-pinball-x -- -EnableTrueFullscreen -Play "/path/to/My Table.vpx"` plays any VPX table file. `nix run .#elasticity-test`, `.#nudge-test` and `.#screen-calibration` play the test tables bundled with VPX.

## How it works

The flake packages the upstream VPX Standalone Linux build (`pkgs/visual-pinball-x.nix`), pins its hash, and patches the executable and libraries for NixOS.

Each table is a directory under `tables/`, named after its launcher. Its `default.nix` calls `buildVpxTable` with the table's title, author, version and source, plus any script patches it needs under VPX Standalone. `nix build .#<launcher>.table` builds the table alone.

```nix
{ buildVpxTable, fetchFromArchiveOrg }:

buildVpxTable {
  pname = "godzilla";
  version = "2.6";
  title = "Godzilla";
  author = "Marty02";
  src = fetchFromArchiveOrg {
    item = "batocera-43.1-vpinball-roms";
    file = "Godzilla (Stern 2021).zip";
    hash = "sha256-…";
  };
}
```

`src` can be anything Nix can fetch: a zip, a directory, or a bare `.vpx`. The builder finds the one `.vpx` in it and installs the script, backglass and settings with the same basename and the `pinmame/`, `roms/`, `nvram/` and `pupvideos/` directories beside it. Sources without PinMAME ROMs can list them in `roms`. For archive.org, `fetchFromArchiveOrg` fetches one file of an item, including a file inside one of its zips, and `fetchArchiveOrgDir` assembles a table from several such files. Table sources are never substituted from a binary cache.

VPX writes PinMAME NVRAM, high scores and table settings next to the table file, so each launcher keeps a state directory at `$XDG_DATA_HOME/pinball/<launcher>` (default `~/.local/share/pinball/<launcher>`; set `PINBALL_STATE_DIR` to move the parent). It holds a copy of the `.vpx` (VPX resolves symlinks to it), writable copies of the settings and `pinmame/`, and symlinks into the store for everything else.
