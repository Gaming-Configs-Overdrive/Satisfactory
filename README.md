# Satisfactory Building QoL

[Deutsch](README.de.md)

Three building mods for the Windows Steam installation of Satisfactory (`526870`).
The [manifest](game.yml) pins the Windows archives for game version `1.2.6`,
changelist `520140`. The [SML 3.12.1 release](https://github.com/satisfactorymodding/SatisfactoryModLoader/releases/tag/v3.12.1)
uses the same changelist and labels it `1.2.5.1`.

| Mod                                                                        | Version  | What it adds                                                                                |
| -------------------------------------------------------------------------- | -------- | ------------------------------------------------------------------------------------------- |
| [Satisfactory Mod Loader](https://ficsit.app/mod/SML)                      | `3.12.1` | Loads all three mods.                                                                       |
| [Infinite Nudge](https://ficsit.app/mod/InfiniteNudge)                     | `3.1.0`  | Finer positioning, pivot rotation and per-axis scaling.                                     |
| [Infinite Zoop](https://ficsit.app/mod/InfiniteZoop)                       | `1.11.3` | Two-dimensional foundation and wall construction and further upgrades through MAM research. |
| [Construction Preferences](https://ficsit.app/mod/ConstructionPreferences) | `2.1.1`  | Default supports and adjustable build dimensions.                                           |

## Install on Windows

Close the game. In PowerShell 7, run these commands from the extracted
`fullrelease.zip` folder. Use a `gco-install.exe` build that supports
`--mod-payloads`, alongside `game.yml`.

1. Download and verify the pinned Windows archives from FICSIT, then extract
   them into a separate folder.

   ```powershell
   $payloads = Join-Path $env:TEMP "satisfactory-qol-$([guid]::NewGuid())"
   & ./docs/stage-qol-mods.ps1 -Destination $payloads
   ```

2. Preview the installation. Check that the plan finds the Steam installation
   and lists payloads under `FactoryGame/Mods`.

   ```powershell
   ./gco-install.exe install --mod-payloads $payloads --dry-run
   ```

3. Apply the plan. Keep Satisfactory Mod Manager closed while applying this
   pack. Use `./gco-install.exe restore` to undo the last installer run.

   ```powershell
   ./gco-install.exe install --mod-payloads $payloads
   ```

4. Try the build tools in a fresh world or a copy of a save. Keep Infinite
   Zoop's Cheater Mode off to use its MAM progression. For co-op, use matching
   mod versions on host and clients. Dedicated server archives are separate.

The pinned downloads and installer paths have been checked. A gameplay test on
CL520140 remains open. The third-party binaries are downloaded directly from
FICSIT and the source repositories list GPL-3.0 for the loader and the three
mods. [SML source](https://github.com/satisfactorymodding/SatisfactoryModLoader) ·
[Mod source](https://github.com/mklierman/SatisfactoryMods) ·
[Upstream Windows mod layout](https://docs.ficsit.app/satisfactory-modding/latest/ManualInstallDirections.html)

## Build the release files

Run these commands with Node.js 24.

```sh
npm ci
npm run validate
npm test
npm run format:check
npm run build
```

The build writes `dist/MODS.md` and packages the manifest and staging script in
`dist/fullrelease.zip`. The release workflow adds the installer binary.
