// Ref: Learn Shader Programming with Rick and Morty
// https://danielchasehooper.com/posts/code-animated-rick/

vec4 color_for_pixel(vec2 pixel, float time) {
    float radius = 1.;
    float distance = length(pixel);
    return vec4(vec3(distance > radius), 1.);
}

void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 aspectRatio = vec2(iResolution.x / iResolution.y, 1.);
    // Normalized pixel coordinates
    // x, y are now square coordinates, origin at the center
    // Range: y: [-1, 1], x: [-1*ar, ar]
    vec2 uv = (fragCoord/iResolution.xy - .5) * aspectRatio * 2.;

    // Output to screen
    fragColor = color_for_pixel(uv, iTime);
}
