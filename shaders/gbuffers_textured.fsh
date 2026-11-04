#version 330 compatibility

uniform sampler2D gtexture;
uniform float alphaTestRef = 0.1;

in vec2 texcoord;
in vec4 vertexColor;

/* RENDERTARGETS: 0 */
layout(location = 0) out vec4 fragColor;

void main() {
    vec4 surface = texture(gtexture, texcoord) * vertexColor;
    if (surface.a < alphaTestRef) {
        discard;
    }
    fragColor = surface;
}
