# FAQ

## The game folder cannot be detected.

Browse the game's local files in Steam, then manually select that directory in Settings. Select the actual game installation, not a shortcut or the Steam client directory.

## Why is installation unavailable?

Check the game folder and BepInEx status, close the game, and look for pending plans, dependency issues or failed tasks in the Task Center. Do not bypass conflict checks by manually overwriting files.

## Mods are installed but not loading.

Check that the mods are enabled and their dependencies and BepInEx versions are compatible. Start via Steam and inspect the BepInEx log (such as `BepInEx/LogOutput.log`) for loader and plugin status. Linux players should also verify BepInEx loads in their Proton environment.

## The host cannot be found.

Check that both players have the same room code, the room is still open, EasyTier is running and the actual game port is correct. On Windows, check administrator privileges; on Linux, check TUN permissions. If the address changes, rejoin and use the latest displayed address.

## Where is application data stored?

| Platform | Default path |
| --- | --- |
| Windows | `%LOCALAPPDATA%\\Cuprum` |
| Linux | `$XDG_DATA_HOME/Cuprum` (usually `~/.local/share/Cuprum`) |

This contains settings, the store, profiles, caches and logs. Do not edit deployment records while Cuprum is running, or delete the whole data directory as routine troubleshooting.

## How do I report a problem?

Copy a diagnostic report or open the logs folder from Settings. Failed Task Center cards also let you copy error summaries. Report issues on [GitHub Issues](https://github.com/Cuprum-Unknown/Cuprum/issues) with your Cuprum version, OS, reproduction steps, relevant errors and necessary logs. Remove sensitive information such as API keys, tokens, private paths and room codes before sharing.

Cuprum does not collect telemetry.
