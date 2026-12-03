# Getting started

Cuprum is an unofficial desktop mod manager and Steam launcher for **Casualties: Unknown**.

::: warning Alpha
Cuprum is in early development. This documentation describes the current development version; published builds may differ. Back up your saves and configuration before modifying an existing modded installation.
:::

## 1. Download and launch

Visit [GitHub Releases](https://github.com/Cuprum-Unknown/Cuprum/releases) and select a package for your operating system.

- **Windows:** Run the installer, or extract the ZIP and launch Cuprum.
- **Linux:** Extract the archive. GTK 4.14 or later is required. If necessary, grant execute permission from the extracted directory:

  ```sh
  chmod +x Cuprum
  ./Cuprum
  ```

macOS has not been validated on real hardware and is not currently a recommended platform.

## 2. Select your game folder

The first-run setup wizard guides you through the game folder, BepInEx status, downloads folder and appearance. You can reopen it from **Settings**.

Try automatic Steam game detection first. If it fails, right-click the game in your Steam library, choose Manage → Browse local files, and select that game folder in Cuprum.

## 3. Install BepInEx

BepInEx is the mod loader, not an ordinary mod. Close the game and open **Settings → BepInEx**.

1. Choose BepInEx 5 LTS for your first installation; 6 Mono is experimental.
2. Start installation and wait for the download and verification.
3. Open the Task Center on the right, review the destination, replacements and warnings, then apply.
4. If an existing installation is incomplete, use Repair. Review the backup location and replacement scope first.

Repair preserves the BepInEx plugins, config and patchers directories.

## 4. Install your first mod

Open **Mods → Browse Mods** and select Thunderstore or Nexus, or import a local file from **Installed**. See [Mod management](./mods) for details.

When finished, click **Launch Game** at the bottom of the sidebar. Cuprum launches through Steam rather than running the game's executable directly; Linux players continue to use their Steam Proton configuration.

## Next steps

- [Manage mod profiles](./profiles)
- [Host or join a multiplayer room](./multiplayer)
- [Troubleshoot common issues](../support/)
