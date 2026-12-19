# Original Source Code

This folder is a partial snapshot for source comparison. The [standalone build](../SanderXY.lua) and [GitHub loader](../Loader.lua) use the reconstructed modules in [Cracked Version](../Cracked%20Version/). Neither loads files from this directory.

Ten files are preserved byte for byte, including the original interface, intro, tools and supporting libraries. The original FreeCam file ends mid-function. The analytics client can contact an external service. Treat these files as references.

[main.lua.txt](main.lua.txt) preserves the launcher interface with the remote analytics call and the two remote launch handlers removed. The public snapshot omits the original executable launcher, the Free and Delux scripts with actions targeting other players, and the user ID check that could freeze the client.
