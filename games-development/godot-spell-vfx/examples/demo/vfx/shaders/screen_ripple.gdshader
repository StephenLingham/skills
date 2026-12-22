shader_type canvas_item;
render_mode unshaded;
uniform sampler2D screen_tex : hint_screen_texture, repeat_disable, filter_linear;
uniform float progress : hint_range(0.0,1.0) = 0.0;
uniform float strength : hint_range(0.0,0.04) = 0.008;
void fragment() {
    vec2 p=UV*2.0-1.0;
    float r=length(p);
    float d=r-mix(0.08,0.83,progress);
    float envelope=exp(-d*d*150.0)*(1.0-progress)*(1.0-smoothstep(0.85,1.0,r));
    vec2 offset=p/max(r,0.001)*sin(d*55.0)*envelope*strength;
    vec3 scene=texture(screen_tex,clamp(SCREEN_UV+offset,vec2(0.0),vec2(1.0))).rgb;
    COLOR=vec4(scene,clamp(envelope*2.0,0.0,1.0));
}
