shader_type spatial;
render_mode unshaded, blend_mix, cull_disabled, depth_draw_never, shadows_disabled;
uniform sampler2D smoke_mask : source_color, filter_linear;
uniform vec4 tint : source_color = vec4(0.584, 0.4, 0.741, 0.28);
void fragment() {
    vec4 tex = texture(smoke_mask, UV);
    ALBEDO = tint.rgb * COLOR.rgb;
    ALPHA = tex.a * tint.a * COLOR.a;
}
