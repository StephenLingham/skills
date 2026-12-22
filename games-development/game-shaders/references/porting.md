shader_type canvas_item;
render_mode unshaded, blend_add;
uniform vec4 ink : source_color = vec4(0.35, 0.85, 1.0, 0.82);
uniform float phase = 0.0;
uniform float gain : hint_range(0.0, 4.0) = 1.0;

void fragment() {
    vec2 p = UV * 2.0 - 1.0;
    float r = length(p);
    float aa = max(fwidth(r), 0.001);
    vec2 direction = r > 0.00001 ? p : vec2(1.0, 0.0);
    float angle = atan(direction.y, direction.x);
    float sector = cos(24.0 * angle + sin(phase) * 2.0);
    float band = 1.0 - smoothstep(0.005, 0.005 + aa, abs(r - 0.84));
    float tick = (1.0 - smoothstep(0.036, 0.036 + aa, abs(r - 0.91))) * smoothstep(0.78, 0.97, sector);
    float glow = exp(-24.0 * abs(r - 0.84));
    COLOR = vec4(ink.rgb * gain, ink.a * clamp(band + tick + 0.32 * glow, 0.0, 1.0)) * COLOR;
}

## Gallery limits
The camera orbits the ward. The sigil is a fixed screen overlay and intentionally stays centred during orbit. The crystal retains original mesh normals through its small deformation for stylised colouring, so it cannot demonstrate accurate physical lighting. Additive rims and the sigil can vanish against a bright backdrop. Use B to inspect this and combine them with an alpha-blended backing or a dark contour if they carry essential information.
