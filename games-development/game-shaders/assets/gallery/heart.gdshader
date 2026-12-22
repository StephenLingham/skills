shader_type spatial;
render_mode unshaded;
uniform vec4 deep : source_color = vec4(0.10, 0.16, 0.57, 1.0);
uniform vec4 bright : source_color = vec4(0.73, 0.99, 1.0, 1.0);
uniform float phase = 0.0;
varying vec3 pos;
void vertex() {
    pos = VERTEX;
    VERTEX.xz *= 1.0 + 0.065 * sin(phase * 2.0 + 3.0 * pos.y);
}
void fragment() {
    float level = clamp(0.45 + dot(NORMAL, vec3(-0.32, 0.56, 0.19)), 0.0, 1.0);
    float pulse = pow(0.5 + 0.5 * sin(phase * 3.0 - 7.0 * pos.y), 9.0);
    ALBEDO = mix(deep.rgb, bright.rgb, clamp(level + 0.38 * pulse, 0.0, 1.0));
}
