shader_type canvas_item;
uniform float scanline_strength : hint_range(0.0, 1.0) = 0.25;
void fragment() {
    vec4 c = texture(TEXTURE, UV);
    float s = sin(UV.y * 480.0) * 0.5 + 0.5;
    COLOR = vec4(c.rgb * (1.0 - scanline_strength * s), c.a);
}
