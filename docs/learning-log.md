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

### Runtime verification

- After the launcher was opened manually, the development profile launched successfully.
- The startup log confirms Minecraft 26.3, Fabric Loader 0.20.1, Iris 1.11.7, and Sodium 0.9.2.
- The renderer identifies the NVIDIA GeForce GTX 1650 and uses the OpenGL backend.
- Video Settings displays Sodium 0.9.2 and Iris 1.11.7.
- Iris's Shader Packs menu opens successfully and reports that no packs are present.
- No test world has been loaded and no FPS result has been measured.

### Next milestone

Create and test a minimal shader pack with a visible color adjustment. Document the vertex and fragment stages before implementing lighting and shadows.

## 2026-11-04 - First shader pack

### Implemented

- Added the final vertex and fragment programs for a fullscreen warm tint.
- Added an adjustable Warmth option, its menu configuration, and its English label.
- Added basic, textured, and textured-lit geometry programs. These render the scene texture consumed by the final pass.
- Installed the pack into the dedicated development profile and verified its source/install file hashes.
- Added a walkthrough explaining the GPU pipeline, each program's role, texture sampling, the lightmap, and the tint calculation.

### Rendering issue and correction

The first draft had only the final pass. The pack loaded, but world surfaces were invisible. Explicit geometry passes were needed to draw the textured world in this setup. After they were added and the pack reloaded, the user confirmed the world was visible.

### Verification and remaining work

- Inspected game-log entries show the pack being loaded and the world pipeline created without a shader compilation error.
- World visibility was confirmed by the user.
- The Warmth slider, a controlled comparison of its settings, and FPS performance still need verification.
- Custom lighting, shadows, and reflections have not been implemented.
