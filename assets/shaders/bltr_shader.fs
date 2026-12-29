#if defined(VERTEX) || __VERSION__ > 100 || defined(GL_FRAGMENT_PRECISION_HIGH)
    #define MY_HIGHP_OR_MEDIUMP highp
#else
    #define MY_HIGHP_OR_MEDIUMP mediump
#endif

extern MY_HIGHP_OR_MEDIUMP vec2 bltr_shader;
extern MY_HIGHP_OR_MEDIUMP vec4 uie_details;
extern MY_HIGHP_OR_MEDIUMP float uie_scale;
extern MY_HIGHP_OR_MEDIUMP float uie_rot;
extern MY_HIGHP_OR_MEDIUMP float time;
extern MY_HIGHP_OR_MEDIUMP vec4 colour_1;
extern MY_HIGHP_OR_MEDIUMP vec4 colour_2;
extern MY_HIGHP_OR_MEDIUMP vec4 colour_3;

#define SPIN_EASE 1.0
#define CONTRAST 3.5
#define SPIN_AMOUNT 0.0
#define PIXEL_FILTER 120.0
#define LIGHTING 0.4

vec4 effect(vec4 colour, Image texture, vec2 texture_coords, vec2 screen_coords) {
    vec4 tex = Texel(texture, texture_coords);

    // Use screen_coords because UIElements have (0,0) texture_coords
    vec2 center = uie_details.xy + 0.5 * uie_details.zw;
    float scale_ref = max(length(uie_details.zw), 40.0);
    vec2 uv = (screen_coords - center) / scale_ref;
    uv += bltr_shader * 0.0001 + vec2((uie_rot + uie_scale) * 0.0001) + texture_coords * 0.0001;

    // Pixelation filter scaled for the badge
    float pixel_size = 1.0 / PIXEL_FILTER;
    uv = floor(uv / pixel_size) * pixel_size;

    // Main menu wave distortion
    uv *= 12.0;
    float speed = time * 2.0;
    vec2 uv2 = vec2(uv.x + uv.y);

    for (int i = 0; i < 5; i++) {
        uv2 += sin(max(uv.x, uv.y)) + uv;
        uv += 0.5 * vec2(
            cos(5.1123314 + 0.353 * uv2.y + speed * 0.131121),
            sin(uv2.x - 0.113 * speed)
        );
        uv -= 1.0 * cos(uv.x + uv.y) - 1.0 * sin(uv.x * 0.711 - uv.y);
    }

    // Color mixing
    float contrast_mod = (0.25 * CONTRAST + 0.5 * SPIN_AMOUNT + 1.2);
    float paint_res = min(2.0, max(0.0, length(uv) * 0.035 * contrast_mod));
    float c1p = max(0.0, 1.0 - contrast_mod * abs(1.0 - paint_res));
    float c2p = max(0.0, 1.0 - contrast_mod * abs(paint_res));
    float c3p = 1.0 - min(1.0, c1p + c2p);
    float light = (LIGHTING - 0.2) * max(c1p * 5.0 - 4.0, 0.0) + LIGHTING * max(c2p * 5.0 - 4.0, 0.0);

    vec4 ret_col = (0.3 / CONTRAST) * colour_1 + (1.0 - 0.3 / CONTRAST) * (
        colour_1 * c1p + colour_2 * c2p + vec4(c3p * colour_3.rgb, c3p * colour_1.a)
    ) + light;

    return ret_col * tex * colour;
}
