# First shader: a warm final pass

## What it does

This example renders Minecraft's existing textures using basic geometry programs and the game's lightmap, then applies an adjustable warm tint to the scene image. Iris routes specialized geometry through these programs using its fallback chain. It does not introduce custom lighting, shadows, or reflections.

```text
Minecraft world geometry and textures
                |
    gbuffers geometry programs
                |
    colortex0: scene color texture
                |
    final.vsh -> rasterization -> final.fsh
                |
        backbuffer -> screen
```

## Files

| File | Responsibility |
| --- | --- |
| [final.vsh](../shaders/final.vsh) | Position the fullscreen geometry and output texture coordinates. |
| [final.fsh](../shaders/final.fsh) | Read the scene color, apply the tint, and output the final color. |
| [gbuffers_basic.vsh](../shaders/gbuffers_basic.vsh), [gbuffers_basic.fsh](../shaders/gbuffers_basic.fsh) | Render geometry using its vertex colors. |
| [gbuffers_textured.vsh](../shaders/gbuffers_textured.vsh), [gbuffers_textured.fsh](../shaders/gbuffers_textured.fsh) | Render textures multiplied by vertex colors. |
| [gbuffers_textured_lit.vsh](../shaders/gbuffers_textured_lit.vsh), [gbuffers_textured_lit.fsh](../shaders/gbuffers_textured_lit.fsh) | Also apply Minecraft's existing lightmap; terrain and other lit geometry use this through Iris's fallback chain. |
| [shaders.properties](../shaders/shaders.properties) | Tell Iris to show Warmth as a slider. |
| [en_us.lang](../shaders/lang/en_us.lang) | Give that option its English name and description. |

## Geometry programs

These vertex shaders process the world's mesh vertices. They supply position, texture coordinates, and vertex colors; the lit program also supplies lightmap coordinates. Their fragment shaders write the scene color into `colortex0`, selected by `/* RENDERTARGETS: 0 */`.

`gtexture` supplies the current Minecraft texture, `gl_Color` supplies vertex coloring, and `lightmap` supplies the game's sky/block light response. The alpha test discards transparent texels so cutout textures can retain their gaps.

The first draft contained only the final pass. The pack loaded, but world surfaces were invisible in this setup. Adding explicit geometry programs restored visible textured world rendering. A shader compiling successfully does not establish that the complete pipeline works.

## Final vertex shader

`#version 330 compatibility` selects GLSL 3.30 and the compatibility profile. Iris patches the compatibility inputs for its renderer.

`out vec2 texcoord` declares a pair of numbers passed from the vertex shader to the fragment shader.

`gl_Position = ftransform()` transforms each vertex into clip space. Iris supplies the fullscreen quad; this code does not create world blocks or move the camera.

`texcoord = (gl_TextureMatrix[0] * gl_MultiTexCoord0).xy` transforms the supplied texture coordinates and keeps their x and y components. The GPU interpolates these coordinates across the geometry during rasterization.

## Final fragment shader

`uniform sampler2D colortex0` declares a texture supplied by Iris. In this example it contains the scene image.

`in vec2 texcoord` receives the coordinates from the vertex shader. The matching names and types connect the stages.

`layout(location = 0) out vec4 fragColor` declares the output color, with red, green, blue, and alpha components. The final pass writes to the screen's backbuffer.

`texture(colortex0, texcoord)` samples the scene at the current coordinates.

`vec3(1.08, 1.00, 0.92)` specifies the maximum red, green, and blue multipliers. Increasing red and decreasing blue gives the warmer appearance.

`mix(vec3(1.0), warmGain, WARMTH)` interpolates between neutral multipliers and the warm multipliers:

| Warmth | Red multiplier | Green multiplier | Blue multiplier |
| --- | --- | --- | --- |
| 0.00 | 1.00 | 1.00 | 1.00 |
| 0.50, the default | 1.04 | 1.00 | 0.96 |
| 1.00 | 1.08 | 1.00 | 0.92 |

`scene.rgb * gain` multiplies each color component by its corresponding multiplier. `clamp(..., 0.0, 1.0)` keeps the display output in range, and `scene.a` preserves the sampled alpha.

This is a simple adjustment of the scene's display colors. Physically based lighting and exposure will need a different treatment of color space later.

## Installation and controls

The installed test copy is at `%APPDATA%\.minecraft\shader-dev-26.3\shaderpacks\Minecraft-Shaders`.

Its structure is:

```text
Minecraft-Shaders/
  shaders/
    final.vsh
    final.fsh
    gbuffers_basic.vsh
    gbuffers_basic.fsh
    gbuffers_textured.vsh
    gbuffers_textured.fsh
    gbuffers_textured_lit.vsh
    gbuffers_textured_lit.fsh
    shaders.properties
    lang/
      en_us.lang
```

The GitHub checkout is the source of truth. After editing, copy its `shaders` directory into that pack directory, preserving the structure above. Do not put the GLSL files directly in the `shaderpacks` directory.

In the development profile, open Options, Video Settings, then Shader Packs. Select **Minecraft-Shaders**, enable shaders, and apply. Open Shader Pack Settings to change Warmth. A world must be loaded to see the effect.

## Verification

- Installed files were checked against the workspace source files using SHA-256 hashes.
- The inspected game-log reload entries identify **Minecraft-Shaders** and show pipeline creation without a shader compilation error.
- The user confirmed that the world is visible after reloading the pack with the geometry programs.
- A controlled neutral-versus-warm visual comparison, the slider's interaction, and performance measurements are still pending. Do not treat this as verification of the planned lighting or shadow features.

## References

- [Iris final pass reference](https://shaders.properties/current/reference/programs/final/)
- [Iris geometry programs and fallback chain](https://shaders.properties/current/reference/programs/gbuffers/)
- [Iris first shader effect tutorial](https://shaders.properties/current/guides/your-first-shaderpack/1_composite/)
