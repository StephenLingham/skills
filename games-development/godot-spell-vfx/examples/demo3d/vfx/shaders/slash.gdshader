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
    float r=length(p); float angle=atan(p.y,p.x); float head=mix(-2.6,2.6,progress);
    float arc=smoothstep(head-1.5,head-0.8,angle)*(1.0-smoothstep(head,head+0.10,angle));
    float core=exp(-pow(abs((r-0.75)*45.0),2.0))*arc; float a=(core+0.25*exp(-pow(abs((r-0.75)*12.0),2.0))*arc)*fade;
    ALBEDO = mix(spell_color.rgb, vec3(1.0), clamp(core*0.8,0.0,1.0));
    EMISSION = spell_color.rgb * intensity * clamp(core,0.0,1.0);
    ALPHA = clamp(a*spell_color.a,0.0,1.0);
}
