shader_type canvas_item;

uniform sampler2D noise_tex;
uniform float disoolve_ptc: hint_range(0.0, 1.0) = 0.0;

void fragment() {
	vec4 original_color = texture(TEXTURE, UV);
	vec4 final_color = original_color;
	vec4 noise = texture(noise_tex, UV);
	
	if(disoolve_ptc >= noise.r) {
		final_color.a = 0.0;
	}
	
	COLOR = final_color;
	
}
