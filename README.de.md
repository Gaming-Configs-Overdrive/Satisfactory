# Satisfactory Building QoL

[English](README.md)

Drei Bau-Mods für die Windows-Steam-Installation von Satisfactory (`526870`).
Das [Manifest](game.yml) legt die Windows-Archive für Spielversion `1.2.6` mit
Changelist `520140` fest. Die [Versionshinweise zu SML 3.12.1](https://github.com/satisfactorymodding/SatisfactoryModLoader/releases/tag/v3.12.1)
verwenden dieselbe Changelist und nennen sie `1.2.5.1`.

| Mod                                                                        | Version  | Funktion                                                                        |
| -------------------------------------------------------------------------- | -------- | ------------------------------------------------------------------------------- |
| [Satisfactory Mod Loader](https://ficsit.app/mod/SML)                      | `3.12.1` | Lädt alle drei Mods.                                                            |
| [Infinite Nudge](https://ficsit.app/mod/InfiniteNudge)                     | `3.1.0`  | Präziseres Platzieren, Drehen um einen Fixpunkt und Skalieren je Achse.         |
| [Infinite Zoop](https://ficsit.app/mod/InfiniteZoop)                       | `1.11.3` | Fundamente und Wände zweidimensional bauen und höhere Limits im MAM erforschen. |
| [Construction Preferences](https://ficsit.app/mod/ConstructionPreferences) | `2.1.1`  | Standardstützen und Baumaße anpassen.                                           |

## Unter Windows installieren

Schließe das Spiel. Führe die Befehle mit PowerShell 7 im entpackten Ordner von
`fullrelease.zip` aus. Lege einen Build von `gco-install.exe` mit Unterstützung
für `--mod-payloads` neben `game.yml`.

1. Lade die festgelegten Windows-Archive direkt bei FICSIT herunter, prüfe sie
   und entpacke sie in einen separaten Ordner.

   ```powershell
   $payloads = Join-Path $env:TEMP "satisfactory-qol-$([guid]::NewGuid())"
   & ./docs/stage-qol-mods.ps1 -Destination $payloads
   ```

2. Prüfe den Installationsplan. Er soll die Steam-Installation finden und die
   Dateien unter `FactoryGame/Mods` aufführen.

   ```powershell
   ./gco-install.exe install --mod-payloads $payloads --dry-run
   ```

3. Wende den Plan an. Lass den Satisfactory Mod Manager dabei geschlossen.
   `./gco-install.exe restore` macht den letzten Installationslauf rückgängig.

   ```powershell
   ./gco-install.exe install --mod-payloads $payloads
   ```

4. Probiere die Bauwerkzeuge in einer neuen Welt oder einer Spielstandkopie
   aus. Lass den Cheater Mode bei Infinite Zoop aus, um die höheren Limits im
   MAM zu erforschen. Verwende im Koop dieselben Mod-Versionen auf Host und
   Clients. Dedizierte Server verwenden eigene Archive.

Die festgelegten Downloads und die Installationspfade sind geprüft. Der
Spieltest auf CL520140 steht aus. Die Binärdateien werden direkt von FICSIT
geladen. Die Quell-Repos geben GPL-3.0 für den Loader und die drei Mods an.
[SML-Quellcode](https://github.com/satisfactorymodding/SatisfactoryModLoader) ·
[Mod-Quellcode](https://github.com/mklierman/SatisfactoryMods) ·
[Windows-Mod-Pfade laut Modding-Doku](https://docs.ficsit.app/satisfactory-modding/latest/ManualInstallDirections.html)

## Release-Dateien bauen

Führe diese Befehle mit Node.js 24 aus.

```sh
npm ci
npm run validate
npm test
npm run format:check
npm run build
```

Der Build schreibt `dist/MODS.md` und packt Manifest und Download-Skript in
`dist/fullrelease.zip`. Der Release-Workflow ergänzt den Installer.
