shader_type spatial;
render_mode unshaded, blend_add, cull_disabled, depth_draw_never, shadows_disabled;
uniform sampler2D particle_texture : source_color, filter_linear;
uniform vec4 tint : source_color = vec4(1.0);
uniform float brightness : hint_range(0.0, 5.0) = 1.25;
void fragment() {
    vec4 tex = texture(particle_texture, UV) * tint * COLOR;
    ALBEDO = tex.rgb * brightness;
    ALPHA = tex.a;
}
