# Satisfactory

[English](README.md)

Das [Spielmanifest](game.yml) erkennt die lokale Steam-Installation von
Satisfactory unter Windows (`526870`). Die installierte EXE meldet Version
`1.2.6` (CL `520140`). Bei der Bestandsaufnahme am 26. November 2026 fanden
sich an den Standardpfaden weder `FactoryGame/Mods` noch ein Profil des
Satisfactory Mod Managers oder ein Spielprotokoll. Die Header aller 14 lokalen
Spielstände, zuletzt gespeichert am 10. Oktober 2026, enthielten keine
Mod-Metadaten. Das Manifest startet mit null Mods und null Konfigurationsänderungen.

## Ein Mod-Profil zum Teilen erstellen

1. [Satisfactory Mod Manager](https://smm.ficsit.app/) öffnen, die
   Steam-Installation auswählen und ein separates Profil für Bau-Mods anlegen.
2. Optional [Infinite Nudge von SirDigby](https://ficsit.app/mod/InfiniteNudge)
   für präziseres Platzieren ausprobieren. Die Kompatibilitätsangaben des Autors
   für den eigenen Spielzweig prüfen. Der Mod Manager installiert die
   Abhängigkeiten einschließlich Satisfactory Mod Loader. Der lokale
   Spieltest für Infinite Nudge steht noch aus.
3. Den Mod in einer neuen Welt oder auf einer Spielstandkopie testen. Für
   Koop die Kompatibilität auf Host und Client prüfen.
4. Sobald das Profil funktioniert, im Satisfactory Mod Manager exportieren.
   Andere können die exportierte Datei im Mod Manager importieren.

Die [Anleitung zum Satisfactory Mod Manager](https://docs.ficsit.app/satisfactory-modding/latest/ForUsers/SatisfactoryModManager.html)
erklärt die Profilverwaltung und das Teilen von Profilen.

## Mod-Liste bauen

Die Befehle laufen mit Node.js 24.

```sh
npm ci
npm run validate
npm test
npm run build
```

Der Build schreibt die Mod-Liste nach `dist/MODS.md` und packt das Manifest in
`dist/fullrelease.zip`. Der Satisfactory Mod Manager lädt die Mods herunter
und installiert sie.
