shader_type canvas_item;

uniform float intensity : hint_range(0.0, 1.0) = 0.5;
uniform vec4 color : source_color = vec4(1.0, 0.0, 0.0, 1.0);

void fragment() {
    float distance = distance(UV, vec2(0.5));
    COLOR = vec4(color.rgb, smoothstep(0.4, 0.8, distance) * intensity);
}