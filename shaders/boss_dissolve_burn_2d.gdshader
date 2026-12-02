shader_type canvas_item;
uniform float dissolve : hint_range(0.0, 1.0) = 0.35;
uniform vec4 burn_color : source_color = vec4(1.0, 0.35, 0.05, 1.0);
float hash(vec2 p){ return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453); }
void fragment() {
    vec4 tex = texture(TEXTURE, UV);
    float n = hash(floor(UV * 64.0));
    if (n < dissolve) discard;
    COLOR = (n < dissolve + 0.08) ? vec4(burn_color.rgb, tex.a) : tex;
}
