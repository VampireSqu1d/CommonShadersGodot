shader_type canvas_item;


void fragment() {
	
	
	vec4 original_color = texture(TEXTURE, UV);
	float grayscale = (original_color.r + original_color.g + original_color.b) / 3.0;
	
	//COLOR = mix(original_color, vec4(1.0), 1);
	COLOR = vec4(vec3(grayscale), original_color.a);
	//COLOR.a = original_color.a;
	
}

