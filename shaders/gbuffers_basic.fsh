#version 330 compatibility

in vec4 vertexColor;

// Write the geometry's color into the scene texture read by final.fsh.
/* RENDERTARGETS: 0 */
layout(location = 0) out vec4 fragColor;

void main() {
    fragColor = vertexColor;
}
