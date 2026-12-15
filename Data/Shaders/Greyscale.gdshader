shader_type canvas_item;

uniform bool grayscale_enabled = false;

void fragment() {
	vec4 color = texture(TEXTURE, UV);

	if (grayscale_enabled) {
		float gray = dot(color.rgb, vec3(0.1, 0.1, 0.1));
		color.rgb = vec3(gray);
	}

	COLOR = color;
}
