shader_type fog;
uniform vec4 fog_color : source_color = vec4(0.4,0.8,0.85,1.0);
uniform float age = 0.0;
uniform float strength = 0.6;
void fog() {
    vec3 p = UVW*2.0-1.0;
    float edge = 1.0-smoothstep(0.25,1.0,length(p));
    float pattern = 0.5+0.5*sin(p.x*8.0+p.y*5.0+sin(p.z*6.0-age)*2.5+age);
    DENSITY = strength*edge*(0.25+0.75*pattern);
    ALBEDO = fog_color.rgb;
    EMISSION = fog_color.rgb*0.15*edge;
}
