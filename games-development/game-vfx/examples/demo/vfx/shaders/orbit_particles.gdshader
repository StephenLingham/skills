shader_type particles;
render_mode disable_force, disable_velocity;
uniform float radius = 80.0;
uniform float angular_speed = 3.0;
void start() {
    float seed=float(INDEX)*2.399963;
    CUSTOM=vec4(seed,0.0,0.0,0.0);
    TRANSFORM[3].xy=vec2(cos(seed),sin(seed))*radius;
    VELOCITY=vec3(0.0);
    COLOR=vec4(0.8,0.45,1.0,1.0);
}
void process() {
    CUSTOM.x += DELTA*angular_speed;
    CUSTOM.y += DELTA/max(LIFETIME,0.001);
    float r=radius*mix(1.0,0.18,clamp(CUSTOM.y,0.0,1.0));
    TRANSFORM[3].xy=vec2(cos(CUSTOM.x),sin(CUSTOM.x))*r;
    COLOR.a=sin(clamp(CUSTOM.y,0.0,1.0)*3.14159265);
    if (CUSTOM.y >= 1.0) { ACTIVE=false; }
}
