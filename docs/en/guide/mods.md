# Mod management

Close the game before installing, updating, deleting or switching mods.

## Choose a source

| Entry | Purpose |
| --- | --- |
| Browse Mods → Thunderstore | Default platform; browse packages, choose versions and install dependencies |
| Browse Mods → Nexus | Browse the community catalogue; download via browser or authorized API |
| CUR | Browse mods in the GitHub source manifest |
| Installed → Import mod | Import a local ZIP, 7z, RAR or DLL |

### Thunderstore

1. Search for a mod, open its details and choose a version.
2. Start installation and open the Task Center to review dependencies. Cuprum resolves exact-version dependencies recursively and distinguishes satisfied, pending and blocked entries.
3. Review the results and apply when there are no conflicts. Required new packages can be installed with one confirmation.
4. Check the resulting state in Installed.

If interrupted, the Task Center may offer to resume installation. Resolve version conflicts, missing catalogue entries or disabled dependencies before proceeding. Ordinary Thunderstore packages containing loaders, patchers or config files may be rejected.

### Nexus

Regular users can open the Nexus Files page, download in the browser, then import the file manually. Premium users with the appropriate download permission can save a personal Nexus API key in Settings to use authorized direct downloads. No API key is needed just to browse the catalogue.

### CUR

CUR separately lists mods from the GitHub source manifest. You can inspect sources, check versions and prepare installs or updates. Not every GitHub mod is listed; unlisted mods can be imported locally.

## Import a local file

1. Open **Mods → Installed → Import mod**.
2. Select one ZIP, 7z, RAR or DLL.
3. Review versions, targets, dependencies and warnings in the Task Center on the right.
4. Apply. On success, the mod is stored in the library and deployed to the active profile.

Unsupported layouts or existing file conflicts block imports. Cancelling the plan does not install the mod. Automatic download-inbox importing is not connected yet.

## Manage installed mods

- **Enable / Disable:** Change whether a mod is loaded, without deleting it.
- **Update:** Check the version and source, resolve dependencies, then confirm the install plan.
- **Delete:** Review the confirmation scope carefully. Loose mods may have their original files deleted; profile-managed mods are removed from the profile and deployment but retained in the store.
- **Refresh:** Rescan files and installation status.

For multiple loadouts, see [Mod profiles](./profiles).
