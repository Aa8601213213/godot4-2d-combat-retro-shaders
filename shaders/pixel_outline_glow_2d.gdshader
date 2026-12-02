shader_type canvas_item;
uniform vec4 outline_color : source_color = vec4(1.0, 0.85, 0.1, 1.0);
uniform float width : hint_range(0.0, 4.0) = 1.0;
void fragment() {
    vec2 px = TEXTURE_PIXEL_SIZE * width;
    vec4 col = texture(TEXTURE, UV);
    float a = texture(TEXTURE, UV + vec2(px.x, 0.0)).a + texture(TEXTURE, UV - vec2(px.x, 0.0)).a +
              texture(TEXTURE, UV + vec2(0.0, px.y)).a + texture(TEXTURE, UV - vec2(0.0, px.y)).a;
    COLOR = col.a > 0.1 ? col : (a > 0.0 ? outline_color : vec4(0.0));
}
