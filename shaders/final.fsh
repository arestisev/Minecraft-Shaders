#version 330 compatibility

// Iris exposes this value in Shader Pack Settings. Zero gives neutral colors.
#define WARMTH 0.50 // [0.00 0.25 0.50 0.75 1.00]

// The rendered scene is supplied by Iris as a texture.
uniform sampler2D colortex0;

// Receive the coordinates sent by final.vsh and interpolated by the GPU.
in vec2 texcoord;

// The final pass writes directly to the screen's backbuffer.
layout(location = 0) out vec4 fragColor;

void main() {
    vec4 scene = texture(colortex0, texcoord);

    // RGB multipliers: add some red, preserve green, and reduce blue.
    vec3 warmGain = vec3(1.08, 1.00, 0.92);
    vec3 gain = mix(vec3(1.0), warmGain, WARMTH);

    fragColor = vec4(clamp(scene.rgb * gain, 0.0, 1.0), scene.a);
}
