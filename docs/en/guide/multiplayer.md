# Multiplayer

Cuprum creates a virtual LAN using EasyTier for Casualties Together. It does not replace the game's multiplayer mod or provide a Steam multiplayer service.

::: warning Experimental
Full two-machine play and in-game Bridge integration still need real-world validation. Use the manual connection workflow if automatic integration fails.
:::

## Preparation

- Every player needs compatible versions of Casualties Together and its dependencies.
- Open **Multiplayer** and follow the prompts to download EasyTier or select an existing EasyTier directory.
- On Windows, restart Cuprum as administrator. On Linux, EasyTier needs permission to create a TUN interface; running the entire app as root is not the default approach.

## Host a room

1. Create a room in Multiplayer. The default port is **7790**.
2. Copy the generated room code and share it privately with friends.
3. Host through Casualties Together inside the game, ensuring its actual listening port matches Cuprum.

## Join a room

1. Paste the room code and join. Leave the host port blank to let Cuprum discover it.
2. Wait for the connection and the displayed game connection address.
3. Enter the address shown by Cuprum in the game's connection interface, not the room code.
4. If the host changes ports or the displayed address changes, follow the prompt to rejoin and connect to the new address in-game.

## Optional: Cuprum Bridge

Bridge is an additional BepInEx plugin providing game status and experimental automatic hosting and joining. Install or reinstall it from the multiplayer component card on the Installed page, then enable in-game control in Multiplayer if desired.

Automatic control is disabled by default. Bridge failures do not prevent manual multiplayer.
