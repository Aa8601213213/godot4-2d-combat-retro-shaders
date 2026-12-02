shader_type canvas_item;
uniform sampler2D SCREEN_TEXTURE : hint_screen_texture, filter_linear_mipmap;
uniform vec2 center = vec2(0.5, 0.5);
uniform float radius : hint_range(0.0, 1.0) = 0.25;
uniform float force : hint_range(0.0, 0.15) = 0.04;
void fragment() {
    float d = distance(SCREEN_UV, center);
    float mask = smoothstep(radius - 0.05, radius, d) * (1.0 - smoothstep(radius, radius + 0.05, d));
    vec2 dir = normalize(SCREEN_UV - center + vec2(0.0001));
    COLOR = texture(SCREEN_TEXTURE, SCREEN_UV - dir * mask * force);
}
