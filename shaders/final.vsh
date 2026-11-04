#version 330 compatibility

// Send image coordinates to the fragment shader.
out vec2 texcoord;

void main() {
    // Iris supplies the geometry for a rectangle covering the screen.
    gl_Position = ftransform();

    // Convert the supplied texture coordinates into image coordinates.
    texcoord = (gl_TextureMatrix[0] * gl_MultiTexCoord0).xy;
}
