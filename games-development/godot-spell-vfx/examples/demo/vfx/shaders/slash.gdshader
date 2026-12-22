shader_type canvas_item;
render_mode unshaded, blend_add;
uniform vec4 spell_color : source_color = vec4(0.65, 0.3, 1.0, 1.0);
uniform float progress : hint_range(0.0, 1.0) = 0.0;
uniform float age = 0.0;
uniform float intensity = 1.0;
uniform float phase_alpha : hint_range(0.0, 1.0) = 1.0;
float hash21(vec2 p) { return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453); }
float noise2(vec2 p) {
    vec2 i=floor(p), f=fract(p); f=f*f*(3.0-2.0*f);
    return mix(mix(hash21(i),hash21(i+vec2(1.0,0.0)),f.x),mix(hash21(i+vec2(0.0,1.0)),hash21(i+vec2(1.0,1.0)),f.x),f.y);
}
float fbm(vec2 p) { return noise2(p)*0.57 + noise2(p*2.03+vec2(17.0))*0.28 + noise2(p*4.1-vec2(9.0))*0.15; }
float band(float d, float w) { return 1.0-smoothstep(w*0.25,w,abs(d)); }
vec4 emit_color(float core,float halo) {
    float a=clamp(max(core,halo*0.6)*phase_alpha*spell_color.a,0.0,1.0);
    return vec4(mix(spell_color.rgb,vec3(1.0),clamp(core*0.72,0.0,1.0))*intensity,a);
}

void fragment() {
    vec2 p=UV*2.0-1.0;
    float r=length(p);
    float a=atan(p.y,p.x);
    float head=mix(-2.6,2.6,progress);
    float delta=mod(head-a+3.14159,6.28318)-3.14159;
    float arc=smoothstep(-0.14,0.05,delta)*(1.0-smoothstep(1.3,2.2,delta));
    float d=abs(r-(0.62+0.12*sin(delta)));
    float c=band(d,0.055)*arc;
    float h=exp(-d*14.0)*arc;
    COLOR=emit_color(c,h);
}
