// Original procedural mask; see advanced_effect_3d.gd for geometry and local timing.
shader_type spatial;
render_mode unshaded, blend_add, depth_draw_never, cull_disabled;
uniform vec4 spell_color : source_color = vec4(0.65, 0.9, 1.0, 1.0);
uniform float progress : hint_range(0.0,1.0) = 0.0;
uniform float age = 0.0;
uniform float intensity = 1.5;
float hash2(vec2 p) { return fract(sin(dot(p, vec2(127.1,311.7)))*43758.5453); }
float noise2(vec2 p) {
    vec2 i=floor(p), f=fract(p); f=f*f*(3.0-2.0*f);
    return mix(mix(hash2(i),hash2(i+vec2(1,0)),f.x),mix(hash2(i+vec2(0,1)),hash2(i+vec2(1,1)),f.x),f.y);
}
void fragment() {
    vec2 uv=UV; vec2 p=uv*2.0-1.0; float r=length(p); float a=atan(p.y,p.x);
    float edge=1.0-smoothstep(0.05,0.5,abs(uv.y-0.5));
    float mask=clamp(clamp(pow(1.0-abs(dot(normalize(NORMAL),normalize(VIEW))),3.0)+0.35*pow(abs(sin(uv.x*38.0)*sin(uv.y*30.0+sin(uv.x*38.0))),12.0),0.0,1.0),0.0,1.0);
    float envelope=smoothstep(0.0,0.06,progress)*(1.0-smoothstep(0.76,1.0,progress));
    ALBEDO=mix(spell_color.rgb,vec3(1.0),mask*0.35);
    EMISSION=spell_color.rgb*intensity*mask;
    ALPHA=mask*envelope*spell_color.a;
}
