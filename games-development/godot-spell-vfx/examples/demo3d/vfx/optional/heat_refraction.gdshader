// Optional screen-reading surface for a quad near a spell. Transparent pass ordering matters.
shader_type spatial;
render_mode unshaded, cull_disabled, depth_draw_never;
uniform sampler2D screen_tex : hint_screen_texture, repeat_disable, filter_linear;
uniform float progress : hint_range(0.0,1.0) = 0.0;
uniform float age = 0.0;
uniform float strength = 0.012;
void fragment() {
    vec2 p=UV*2.0-1.0;
    float mask=(1.0-smoothstep(0.25,1.0,length(p)))*sin(PI*progress);
    vec2 offset=vec2(sin(p.y*12.0-age*8.0),cos(p.x*10.0+age*6.0))*strength*mask;
    ALBEDO=texture(screen_tex,clamp(SCREEN_UV+offset,vec2(0.001),vec2(0.999))).rgb;
    ALPHA=mask;
}
