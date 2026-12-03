# Mod profiles

A profile records the mods and versions you want deployed in the game. Cuprum keeps mod files in a central store and deploys them into the game's Plugins directory according to the active profile, allowing multiple profiles to reuse one version.

## Create and switch profiles

Open **Mods → Mod Profiles**.

1. Enter a name using letters, digits, dots, underscores or hyphens (not `.` or `..`).
2. Create from the current deployment or create an empty profile.
3. Close the game, apply the desired profile and review the operation count and conflicts before confirming.
4. Installing, updating or toggling managed mods updates the active profile.

Creating from the current deployment only records files already managed by Cuprum; it does not automatically take ownership of manually installed mods.

## Migrate existing mods

Scan loose mods in the library migration section. Review versions, suggested actions and reasons for skipped entries. The default action imports existing files; matching GitHub sources may also offer reinstallation. Confirm after checking the backup location and scope. Successfully migrated entries enter a new `adopt_*` profile.

## Important limitations

- Switching profiles manages Cuprum-owned deployments; it does not automatically clear all loose mods.
- Deleting a profile does not roll back deployed files or clear the central store.
- Profiles do not switch BepInEx itself, game saves or `BepInEx/config`.
- Modpack sharing, profile config override editing and store deletion UI are not connected yet.
