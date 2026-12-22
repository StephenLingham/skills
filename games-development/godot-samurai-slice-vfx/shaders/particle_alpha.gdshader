shader_type spatial;
render_mode unshaded, blend_mix, cull_disabled, depth_draw_never;
uniform sampler2D particle_texture : source_color, filter_linear, repeat_disable;
uniform vec4 tint : source_color = vec4(1.0);
uniform float opacity : hint_range(0.0, 1.0) = 1.0;
varying vec4 particle_color;
void vertex() {
    particle_color = COLOR;
}
void fragment() {
    vec4 tex = texture(particle_texture, UV);
    ALBEDO = tex.rgb * tint.rgb * particle_color.rgb;
    ALPHA = tex.a * tint.a * particle_color.a * opacity;
}
