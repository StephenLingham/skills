shader_type spatial;
render_mode unshaded, blend_add, cull_back, depth_draw_never, shadows_disabled;
uniform vec4 tint : source_color = vec4(0.18, 0.73, 1.0, 0.78);
uniform float gain : hint_range(0.0, 4.0) = 1.5;
uniform float rim_power : hint_range(0.5, 6.0) = 2.4;
uniform float phase = 0.0;
varying vec3 local_pos;

void vertex() {
    local_pos = VERTEX;
}

void fragment() {
    float edge = pow(1.0 - clamp(dot(normalize(NORMAL), normalize(VIEW)), 0.0, 1.0), rim_power);
    float ribbon = sin(10.0 * local_pos.y + phase * 2.5 + 1.6 * local_pos.x);
    float wave = smoothstep(0.78, 0.995, ribbon);
    ALBEDO = tint.rgb * gain;
    ALPHA = tint.a * clamp(0.055 + edge + 0.22 * wave, 0.0, 1.0);
}
