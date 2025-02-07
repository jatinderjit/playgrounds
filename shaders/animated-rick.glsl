// Ref: Learn Shader Programming with Rick and Morty
// https://danielchasehooper.com/posts/code-animated-rick/

vec4 color_for_pixel(vec2 pixel, float ar, float time) {
    float radius = 0.3;
    float distance = length(pixel - vec2(0.5, 0.5/ar))*2.;
    return vec4(vec3(distance > radius), 1.);
}

void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    float aspectRatio = iResolution.x / iResolution.y;
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.x;

    // Output to screen
    fragColor = color_for_pixel(uv, aspectRatio, iTime);
}
