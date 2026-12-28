shader_type canvas_item;

uniform vec4 outline_color : source_color = vec4(0, 0, 0, 0);
uniform int outline_size : hint_range(1, 20) = 8;

void fragment() {
	vec4 sprite = texture(TEXTURE, UV);
	float neighbor_alpha = 0.0;

	for (int x = -outline_size; x <= outline_size; x++) {
		for (int y = -outline_size; y <= outline_size; y++) {
			if (x == 0 && y == 0) {
				continue;
			}

			vec2 offset = vec2(float(x), float(y)) * TEXTURE_PIXEL_SIZE;
			neighbor_alpha = max(neighbor_alpha, texture(TEXTURE, UV + offset).a);
		}
	}

	if (sprite.a > 0.0) {
		COLOR = sprite;
	} else {
		COLOR = outline_color * neighbor_alpha;
	}
}
