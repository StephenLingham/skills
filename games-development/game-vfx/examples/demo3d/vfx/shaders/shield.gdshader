shader_type spatial;
render_mode unshaded, blend_add, depth_draw_never, cull_disabled;

uniform vec4 spell_color : source_color = vec4(0.55, 0.30, 1.0, 1.0);
uniform float progress : hint_range(0.0, 1.0) = 0.0;
uniform float age = 0.0;
uniform float intensity : hint_range(0.0, 5.0) = 1.4;

void fragment() {
    vec2 p = UV * 2.0 - 1.0;
    float fade = max(0.0, 1.0-progress);
    float envelope = smoothstep(0.0, 0.09, progress)*(1.0-smoothstep(0.65, 1.0, progress));
    float rim=pow(1.0-abs(dot(normalize(NORMAL),normalize(VIEW))),2.5);
    vec2 cell=fract(UV*vec2(24.0,12.0))-0.5;
    float grid=1.0-smoothstep(0.01,0.06,abs(max(abs(cell.x),abs(cell.y))-0.44));
    float core=clamp(rim+0.3*grid,0.0,1.0); float a=(0.08+0.75*core)*envelope;
    ALBEDO = mix(spell_color.rgb, vec3(1.0), clamp(core*0.8,0.0,1.0));
    EMISSION = spell_color.rgb * intensity * clamp(core,0.0,1.0);
    ALPHA = clamp(a*spell_color.a,0.0,1.0);
}
