# Learning log

## 2026-11-04 - Repository and development environment

### Goal

Learn GLSL by developing a Minecraft shader pack using the default textures. Target a GTX 1650 at 1920 x 1080 and 60 FPS, subject to in-game measurements.

### Completed

- Created the project README and published it on GitHub.
- Installed Fabric Loader 0.20.1 for Minecraft 26.3.
- Installed Iris 1.11.7 and its required Sodium 0.9.2 release.
- Added the dedicated **Shader Development - Iris 26.3** launcher profile.
- Verified the download checksums, installed mod checksums, and launcher profile configuration.

### What the components do

- Fabric Loader loads the client mods.
- Sodium provides the renderer used by this Iris release.
- Iris loads shader packs written in GLSL.
- Shader packs contain GPU programs; the project's own shader code has not been written yet.

### Pending verification

The Store launcher did not expose a controllable window during automated launch attempts. The in-game startup test and Shader Packs menu check are still pending. No FPS result has been measured.

### Next milestone

Confirm Iris starts successfully, then create and test a minimal shader pack with a visible color adjustment. Document the vertex and fragment stages before implementing lighting and shadows.
