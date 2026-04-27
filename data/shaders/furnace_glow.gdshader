shader_type canvas_item;

// Definição das 4 cores e suas intensidades
uniform vec4 color_1 : source_color;
uniform float intensity_1 : hint_range(1.0, 10.0) = 2.0;

uniform vec4 color_2 : source_color;
uniform float intensity_2 : hint_range(1.0, 10.0) = 2.0;

uniform vec4 color_3 : source_color;
uniform float intensity_3 : hint_range(1.0, 10.0) = 2.0;

uniform vec4 color_4 : source_color;
uniform float intensity_4 : hint_range(1.0, 10.0) = 2.0;

uniform float tolerance : hint_range(0.0, 1.0) = 0.1;

void fragment() {
    vec4 tex_color = texture(TEXTURE, UV);
    vec3 target_rgb = tex_color.rgb;
    float current_intensity = 1.0;

    // Verifica a proximidade com cada uma das 4 cores
    if (distance(tex_color.rgb, color_1.rgb) < tolerance) {
        current_intensity = intensity_1;
    } 
    else if (distance(tex_color.rgb, color_2.rgb) < tolerance) {
        current_intensity = intensity_2;
    } 
    else if (distance(tex_color.rgb, color_3.rgb) < tolerance) {
        current_intensity = intensity_3;
    } 
    else if (distance(tex_color.rgb, color_4.rgb) < tolerance) {
        current_intensity = intensity_4;
    }

    // Aplica o brilho apenas se uma cor alvo foi detectada
    COLOR = vec4(tex_color.rgb * current_intensity, tex_color.a);
}