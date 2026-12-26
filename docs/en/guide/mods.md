# Mod management

Close the game before installing, updating, deleting or switching mods.

## Choose a source

| Entry | Purpose |
| --- | --- |
| Browse Mods → Thunderstore | Default platform; browse packages, choose versions and install dependencies |
| Browse Mods → Nexus | Browse the community catalogue; download via browser or authorized API |
| Browse Mods → CUR | Browse official CUR and custom third-party CUR v3 repositories, or load a local declarative recipe |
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

CUR displays the official repository alongside any read-only third-party CUR v3 repositories you enable under **Settings → Services**, with filters by source and package kind (`mod`, `patch`, `fork`, `assets`, `localization`, `metapack`). Third-party packages are isolated under their own `cur:<repo>/` namespace and cannot impersonate official packages.

- **Cross-source dependencies & optional add-ons:** CUR v3 packages can declare dependencies, conflicts and replacements across CUR, Thunderstore and BepInEx, plus optional dependencies (`optdepends`) you can toggle in the Task Center before applying. The preview also highlights every target domain (`plugins`, `patchers`, `config`, `sprites`, `lang`).
- **External download host confirmation:** When a recipe downloads from a public HTTPS host outside the built-in Tier 1 allowlist (GitHub, GitLab, Codeberg, Thunderstore CDN, etc.), the Task Center highlights the host(s) and requires your explicit confirmation for that transaction.
- **Manual sources (`manual`):** For files distributed through Nexus Mods or other browser pages, the Task Center shows the official page link and expected filename hint. Download the file yourself and select it in the Task Center; Cuprum verifies its SHA-256 before assembling.
- **Load Local Recipe:** Click **Load Local Recipe** on the CUR page to preview and install a standalone `.toml` or `.json` CUR v3 recipe (`cur:local/<namespace>/<name>`) without publishing it to a remote repository.
- **Config preservation:** Config files marked `policy = "preserve"` keep your local edits across upgrades and save updated upstream defaults beside them as `.cur-new`.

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
