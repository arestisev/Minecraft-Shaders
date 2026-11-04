# Sources

References consulted while building this shader pack, plus resources for its planned lighting and shadows. The project's runnable GLSL files are in [shaders](../shaders/).

## Minecraft and Iris

| Source | What to use it for |
| --- | --- |
| [Iris: An Introduction to Shaders](https://shaders.properties/current/guides/your-first-shaderpack/0_intro/) | Development setup, GLSL, and the roles of vertex and fragment stages. Start here. |
| [Iris: Your First Shader Effect](https://shaders.properties/current/guides/your-first-shaderpack/1_composite/) | Fullscreen passes, texture coordinates, and reading scene colors. The tutorial uses a composite pass; our color adjustment is in the final pass. |
| [Iris: gbuffers programs](https://shaders.properties/current/reference/programs/gbuffers/) | Which programs render terrain, entities, water, and other geometry, and how the fallback chain works. Relevant to our three gbuffers program pairs. |
| [Iris: final program](https://shaders.properties/current/reference/programs/final/) | The fullscreen pass that sends the finished image to the screen. Relevant to `final.vsh` and `final.fsh`. |
| [shaderLABS: Getting Started](https://shaderlabs.org/wiki/Getting_Started) | An overview of the math, GLSL, and Minecraft rendering-pipeline knowledge needed for shader development. |

## GLSL fundamentals

| Source | What to use it for |
| --- | --- |
| [LearnOpenGL: Shaders](https://learnopengl.com/Getting-started/Shaders) | A practical introduction to GLSL inputs, outputs, uniforms, and shader programs. Its OpenGL application setup is separate from Minecraft's Iris pipeline. |
| [Khronos: GLSL 3.30 specification, PDF](https://registry.khronos.org/OpenGL/specs/gl/GLSLangSpec.3.30.pdf) | The language specification matching our `#version 330` shaders. Consult it for precise syntax, types, interpolation, and built-in functions. |

## Lighting and shadows to study next

These are references for planned features; those features are not implemented in this pack yet.

| Source | What to use it for |
| --- | --- |
| [Iris: Deferred Lighting](https://shaders.properties/current/guides/your-first-shaderpack/3_deferred_lighting/) | Surface normals, lightmaps, directional sunlight, and performing lighting calculations in linear color space. |
| [Iris: Shadows](https://shaders.properties/current/guides/your-first-shaderpack/4_shadows/) | Rendering and sampling a shadow map, coordinate transformations, and shadow filtering. |

## Example code reference

[shaderLABS Base-330, by Balint](https://github.com/shaderLABS/Base-330) was consulted for basic geometry-program structure, texture/lightmap sampling, and alpha testing. Its upstream repository includes the example code and its license. This project keeps its own shader implementation in `shaders/`.

Links reviewed on 2026-11-04. Iris pages under `current` can change as its documentation evolves.
