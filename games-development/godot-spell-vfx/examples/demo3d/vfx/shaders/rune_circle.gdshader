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
    float r = length(p); float angle = atan(p.y,p.x)+age*0.6;
    float rings = exp(-pow(abs((r-0.78)*80.0),2.0))+exp(-pow(abs((r-0.60)*80.0),2.0));
    float ticks = pow(abs(sin(angle*12.0)),12.0)*smoothstep(0.62,0.66,r)*(1.0-smoothstep(0.72,0.75,r));
    float sigil = exp(-abs(r-(0.36+0.11*cos(angle*6.0)))*65.0);
    float core = clamp(rings+ticks+sigil,0.0,1.0); float a = core*envelope;
    ALBEDO = mix(spell_color.rgb, vec3(1.0), clamp(core*0.8,0.0,1.0));
    EMISSION = spell_color.rgb * intensity * clamp(core,0.0,1.0);
    ALPHA = clamp(a*spell_color.a,0.0,1.0);
}
