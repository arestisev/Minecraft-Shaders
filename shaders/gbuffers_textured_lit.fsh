#version 330 compatibility

uniform sampler2D gtexture;
uniform sampler2D lightmap;
uniform float alphaTestRef = 0.1;

in vec2 texcoord;
in vec2 lightcoord;
in vec4 vertexColor;

/* RENDERTARGETS: 0 */
layout(location = 0) out vec4 fragColor;

void main() {
    // Keep Minecraft's texture, biome tint, and vertex shading.
    vec4 surface = texture(gtexture, texcoord) * vertexColor;
    if (surface.a < alphaTestRef) {
        discard;
    }

    // Use Minecraft's existing sky/block light values for this first example.
    vec3 light = texture(lightmap, lightcoord).rgb;
    fragColor = vec4(surface.rgb * light, surface.a);
}
