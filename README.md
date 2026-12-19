# SanderXY Reversed by Hisako

**Delux is unlocked for everyone in this build.** The original user ID check and the code that could freeze or crash the client have been removed.

## Quick start

Copy this loadstring into your **Executor** and run it. Choose **Run Delux** or **Run Free** when the launcher opens.

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/ImHisako/Sander-XY-Reversed-/main/SanderXY.lua"))()
```

Each run fetches [SanderXY.lua](SanderXY.lua) from `main`. To use a fixed copy, save the file and open it directly in your Executor. It includes all ten modules.

Use **Settings → Go back to the menu.** to change editions. **Left Ctrl** or the button at the top reopens a hidden window. To update an open session, return to the menu and run the loadstring again before choosing an edition.

## Edition controls

**Run Free** and **Run Delux** open separate editions. The title bar shows which one is active. Both include **Settings** for Click Teleport and returning to the launcher, and **PG** for walk speed, jump power or height, gravity, multiple jumps and No Sit.

| Edition | Tab | Controls |
| --- | --- | --- |
| Free | You | Local roleplay name, bio, name presets and RGB text |
| Free | Skin | Body colors, Rainbow Skin, accessory visibility and reset |
| Free | Fun | Smoke, glow, fire colors, cycling fire and three trails |
| Free | Tools | FreeCam and Telekinesis |
| Free | People | Local spectator view, field of view and camera reset |
| Free | Radio | 62 playlist entries, custom audio ID, playback, loop and volume |
| Delux | Information | Edition, original creator profile and group |
| Delux | You | Roleplay card, name presets, RGB text, fire, smoke, glow and trails |
| Delux | Fun | Color Trail, Blue Flames, local tool inventory, Spin and Illusion V1 avatar poses |
| Delux | Car/Boat/Bike | Radio playlists, audio ID, playback, loop and volume on this device |
| Delux | Toggle Core | RGB preview for 15 named items while equipped |
| Delux | People | FreeCam, Telekinesis, spectator by username or display name, field of view and reset |
| Delux | Skin | Body colors, Rainbow Skin and accessory visibility |

Select a tool to add it to your backpack, then equip it. In FreeCam, use WASD to move, Q/E to descend or ascend, and the mouse wheel to zoom. Unequip to restore your camera. Telekinesis moves a local glowing orb.

In Free, **You**, **Skin** and **Fun** preview changes on your own client. In **Radio**, pick a track or enter an ID and press **Play**. Playback is local and depends on audio permissions in the experience. Returning to the menu stops the radio, restores your view and removes the previews.

## What changed in Delux

The original Delux startup script checked the player's Roblox user ID against an allowlist. For anyone outside the list, it started two endless loops. One repeatedly allocated large tables, and the other kept creating objects in the game world. Together they could exhaust client resources and freeze or crash the session.

Both **Run Delux** buttons now open the same local edition without checking the player's ID or requiring a purchase. The [old access-check file](Cracked%20Version/asdsadasdasdasd.lua) contains only `return true`. Neither entry point loads it. The unlock applies to the features listed above in this client-side reconstruction.

## Reverse-engineered architecture

The original Delux script references an external UI library. The local build applies its cyan text and white borders to the bundled UI. Delux groups the local controls into the corresponding original tabs and uses the existing Settings and PG pages for navigation and movement. [Original Delux theme](https://raw.githubusercontent.com/kigredns/testUIDK/refs/heads/main/SanderXYdeluxui.lua)

Both entry points call `Main` with the same ten modules. [SanderXY.lua](SanderXY.lua) embeds them as Luau functions. [Loader.lua](Loader.lua) downloads, verifies and compiles each file before starting the launcher.

| Module | Reconstructed source | Role |
| --- | --- | --- |
| Main | [main.lua](Cracked%20Version/main.lua) | Runs the intro, shows the edition selector and opens the hub. |
| Intro | [SanderXYINTRO.lua](Cracked%20Version/SanderXYINTRO.lua) | Displays the loading animation and removes it when finished. |
| Hub | [Hub.lua](Cracked%20Version/Hub.lua) | Builds Settings and PG, starts the selected edition and cleans up on return to the menu. |
| Free | [etghrltiojktvipdasdfsdfsd.lua](Cracked%20Version/etghrltiojktvipdasdfsdfsd.lua) | Builds the Free tabs and supplies shared local controls to the Delux sections. |
| FreeRadio | [FreeRadio.lua](Cracked%20Version/FreeRadio.lua) | Stores the three original playlists and controls local audio playback. |
| UI | [SanderXYUI.lua](Cracked%20Version/SanderXYUI.lua) | Provides windows, tabs, buttons, sliders and notifications for both editions. |
| ClickTeleport | [Click Teleport.lua](Cracked%20Version/Click%20Teleport.lua) | Creates the shared tool for moving to a selected point. |
| Delux | [main11.lua](Cracked%20Version/main11.lua) | Registers the Delux sections, local inventory controls, poses and color previews. |
| FreeCam | [FreeCamBySanderDev.lua](Cracked%20Version/FreeCamBySanderDev.lua) | Completes the unfinished camera controls and restores the previous view on unequip. |
| Telekinesis | [Telekinesis.lua](Cracked%20Version/Telekinesis.lua) | Creates a local orb, moves it while the player holds the control and removes it on unequip. |

This build reconstructs the local features listed above. The [source listings](Original%20Source%20Code/) and [archive](Cracked%20Version/Archive/) are for comparison only. Neither entry point runs those files, the ScriptBlox analytics client, third-party script downloads or the original server actions against other players.

## Modular GitHub loader

To download and verify each module separately, open **[Loader.lua](Loader.lua)** in your Executor. Run only one entry point per session.

The loader requires HTTP access, Luau compilation and SHA-256 support in EncodingService. It stops before launching if a module is missing, has changed or fails to compile. If the repository is private or unavailable, use `SanderXY.lua`.

## Source and updates

Edit the modules under `Cracked Version`. From the repository root, run the following commands with Node.js. No npm dependencies are needed for the build.

```sh
node tools/build.mjs
node tools/build.mjs --check
```

The first command rebuilds the standalone script and refreshes the module hashes in the loader. The second checks that the generated files match the source. Publish the modules, loader and standalone file together.

## Credits

- **Reverse engineered by [ImHisako](https://github.com/ImHisako)**
- **Original interface** by SanderDev
- **ScriptBlox analytics client** by depso (depthso). This build does not run it.
