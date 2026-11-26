# Satisfactory

[Deutsch](README.de.md)

The [game manifest](game.yml) identifies the local Windows Steam installation
of Satisfactory (`526870`). The installed executable reports version `1.2.6`
(CL `520140`). The inventory on 26 November 2026 found no `FactoryGame/Mods`
directory, Satisfactory Mod Manager profile or game log at the standard paths.
The 14 local save headers, including the most recent saves from 10 October 2026,
contained no mod metadata. The manifest starts with zero mods and zero config
changes.

## Build a shareable mod profile

1. Open [Satisfactory Mod Manager](https://smm.ficsit.app/), select the Steam
   installation and create a separate profile for building mods.
2. Optionally try [Infinite Nudge by SirDigby](https://ficsit.app/mod/InfiniteNudge)
   for finer placement. Check the author's compatibility information for your
   game branch. The manager resolves dependencies, including Satisfactory Mod
   Loader. Infinite Nudge still needs a local play test.
3. Test the mod in a new world or on a copy of a save. For co-op, check
   compatibility on the host and client.
4. Once the profile works, export it from Satisfactory Mod Manager. Share the
   exported file for others to import in the manager.

See the [Satisfactory Mod Manager guide](https://docs.ficsit.app/satisfactory-modding/latest/ForUsers/SatisfactoryModManager.html)
for profile management and sharing.

## Build the mod list

Run these commands with Node.js 24.

```sh
npm ci
npm run validate
npm test
npm run build
```

The build writes the inventory to `dist/MODS.md` and includes the manifest in
`dist/fullrelease.zip`. Satisfactory Mod Manager handles mod downloads and
installation.
