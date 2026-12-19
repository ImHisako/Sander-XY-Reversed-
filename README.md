# SanderXY Reversed by Hisako

**Delux is unlocked for everyone in this build.** The original user ID check and the code that could freeze or crash the client have been removed.

## Quick start

Copy this loadstring into your **Executor** and run it. Choose **Run Delux** or **Run Free** when the launcher opens.

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/ImHisako/Sander-XY-Reversed-/main/SanderXY.lua"))()
```

Each run fetches the latest [SanderXY.lua](SanderXY.lua) from `main`. To use a fixed copy offline, save the file and open it directly in your Executor. It includes all eight modules.

Use **Settings → Go back to the menu.** to change editions. **Left Ctrl** or the button at the top reopens a hidden window.

| Edition | Controls |
| --- | --- |
| Free | Click Teleport, walk speed, jump power or height, gravity, multiple jumps and No Sit |
| Delux | All Free controls plus FreeCam, Telekinesis, Color Trail and Blue Flames |

Select a tool to add it to your backpack, then equip it. In FreeCam, use WASD to move, Q/E to descend or ascend, and the mouse wheel to zoom. Unequip to restore your camera. Telekinesis moves a local glowing orb.

## What changed in Delux

The original Delux startup script checked the player's Roblox user ID against an allowlist. For anyone outside the list, it started two endless loops. One repeatedly allocated large tables, and the other kept creating objects in the game world. Together they could exhaust client resources and freeze or crash the session.

Both **Run Delux** buttons now open the same local edition without checking the player's ID or requiring a purchase. The [old access-check file](Cracked%20Version/asdsadasdasdasd.lua) contains only `return true`. Neither entry point loads it. The unlock applies to the features listed above in this client-side reconstruction.

## Reverse-engineered architecture

The original launcher downloaded separate Free and Delux scripts. They duplicated most of the interface logic, and Delux depended on a missing file called `SanderXYdeluxui.lua`. The reconstruction shares one interface and one set of controls. Selecting Delux adds tools and effects to the same window.

Both entry points call `Main` with the same eight modules. [SanderXY.lua](SanderXY.lua) embeds them as Luau functions. [Loader.lua](Loader.lua) downloads, verifies and compiles each file before starting the launcher.

| Module | Reconstructed source | Role |
| --- | --- | --- |
| Main | [main.lua](Cracked%20Version/main.lua) | Runs the intro, shows the edition selector and opens the hub. |
| Intro | [SanderXYINTRO.lua](Cracked%20Version/SanderXYINTRO.lua) | Displays the loading animation and removes it when finished. |
| Hub | [etghrltiojktvipdasdfsdfsd.lua](Cracked%20Version/etghrltiojktvipdasdfsdfsd.lua) | Builds the shared controls, loads Delux when selected and cleans up when returning to the menu. |
| UI | [SanderXYUI.lua](Cracked%20Version/SanderXYUI.lua) | Provides windows, tabs, buttons, sliders and notifications for both editions. |
| ClickTeleport | [Click Teleport.lua](Cracked%20Version/Click%20Teleport.lua) | Creates the shared tool for moving to a selected point. |
| Delux | [main11.lua](Cracked%20Version/main11.lua) | Registers the two extra tools and restores enabled visual effects after respawn. |
| FreeCam | [FreeCamBySanderDev.lua](Cracked%20Version/FreeCamBySanderDev.lua) | Completes the unfinished camera controls and restores the previous view on unequip. |
| Telekinesis | [Telekinesis.lua](Cracked%20Version/Telekinesis.lua) | Creates a local orb, moves it while the player holds the control and removes it on unequip. |

The [archive](Cracked%20Version/Archive/) preserves earlier Free, Delux and Telekinesis sources as text for comparison. These files contain external code links. Do not execute them. Neither entry point runs the archive, the ScriptBlox analytics client or the original server actions against other players.

## Modular GitHub loader

To download and verify each module separately, open **[Loader.lua](Loader.lua)** in your Executor. Run only one entry point per session.

The loader requires HTTP access, Luau compilation and SHA-256 support in EncodingService. It stops before launching if a module is missing, has changed or fails to compile. If the repository is private or unavailable, use `SanderXY.lua`.

## Source and updates

Edit the modules under `Cracked Version`. From the repository root, run the following commands with Node.js. No npm dependencies are needed for the build.

```sh
node tools/build.mjs
node tools/build.mjs --check
```

The first command rebuilds the standalone script and refreshes the eight hashes in the loader. The second checks that the generated files match the source. Publish the modules, loader and standalone file together.

## Credits

- **Reverse engineered by [ImHisako](https://github.com/ImHisako)**
- **Original interface** by SanderDev
- **ScriptBlox analytics client** by depso (depthso). This build does not run it.
