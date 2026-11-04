# Development environment setup

## Installed versions

| Component | Version |
| --- | --- |
| Minecraft Java | 26.3 |
| Java runtime | Microsoft OpenJDK 25.0.1, bundled with Minecraft Launcher |
| Fabric Loader | 0.20.1 |
| Fabric Installer | 1.1.2 |
| Iris | 1.11.7+26.3-fabric |
| Sodium | mc26.3-0.9.2-fabric |

Sodium is the exact required dependency listed by this Iris release. No additional mods were added.

## Launcher profile

- Name: **Shader Development - Iris 26.3**
- Version ID: `fabric-loader-0.20.1-26.3`
- Window resolution: 1920 x 1080
- Game directory: `%APPDATA%\.minecraft\shader-dev-26.3`
- Mods directory: `%APPDATA%\.minecraft\shader-dev-26.3\mods`
- Shader pack directory: `%APPDATA%\.minecraft\shader-dev-26.3\shaderpacks`

The development profile uses its own game directory, with separate saves and settings. Minecraft's default textures are used. The 60 FPS target has not been benchmarked.

## Installation method

Minecraft 26.3 was already installed. Fabric was installed using its documented command-line installer and Minecraft's bundled Java runtime:

```powershell
& $javaPath '-Djava.awt.headless=true' -jar $installerPath client -dir $minecraftRoot -mcversion 26.3 -loader 0.20.1 -noprofile
```

The variables in this example refer to the existing Java executable, downloaded Fabric installer, and Minecraft installation directory. The command is recorded for reference, rather than as a standalone script.

The launcher profile was then added to `launcher_profiles.json`, and the Iris and Sodium JAR files were copied into the development profile's mods directory. A backup of the original launcher profile configuration was saved locally before editing.

## Verification

- The Fabric installer matched its published SHA-1 checksum.
- Both downloaded mod files and their installed copies matched Modrinth's SHA-512 checksums.
- Fabric's version metadata inherits from Minecraft 26.3.
- The launcher profile JSON parses and references the installed Fabric version.
- Minecraft 26.3 starts successfully with Fabric Loader 0.20.1, Iris 1.11.7, and Sodium 0.9.2.
- The startup log identifies the NVIDIA GeForce GTX 1650 and the OpenGL backend.
- The Iris Shader Packs menu opens, and the custom **Minecraft-Shaders** pack loads in the test world.
- The startup log records pipeline creation without shader compilation errors in the inspected reload entries; the user confirmed the world is visible after adding geometry passes.
- Performance has **not yet been benchmarked**. The Warmth control still needs a visual comparison.

## Opening the shader menu

1. Open Minecraft Launcher.
2. Select **Shader Development - Iris 26.3**. If needed, find it under Installations and enable the Modded filter.
3. Click Play and allow the launcher to download any remaining game dependencies.
4. Open Options, then Video Settings, and locate Shader Packs.
5. Confirm that the Shader Packs folder is the development profile's directory listed above.

This startup and menu check was completed on 2026-11-04. The Store launcher initially needed to be opened manually; desktop control could then select the profile, start Minecraft, and open the shader menu.

## Sources

- [Fabric installation instructions, including CLI options](https://wiki.fabricmc.net/install)
- [Fabric loader metadata for Minecraft 26.3](https://meta.fabricmc.net/v2/versions/loader/26.3)
- [Iris release for Fabric 26.3](https://modrinth.com/mod/iris/version/1.11.7%2B26.3-fabric)
- [Iris version metadata and its required Sodium dependency](https://api.modrinth.com/v2/version/vTN4NRGW)
- [Sodium dependency metadata](https://api.modrinth.com/v2/version/bAZQdGpg)
