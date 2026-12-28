shader_type canvas_item;

uniform float speed : hint_range(0.0, 10.0) = 2.5;
uniform float breath_amount : hint_range(0.0, 0.2) = 0.08;
uniform float sway_amount : hint_range(0.0, 20.0) = 10.0;
uniform float phase = 0.0;

uniform vec4 outline_color : source_color = vec4(0, 0, 0, 0);
uniform int outline_size : hint_range(1, 20) = 8;

void vertex() {
	// Anchor the effect to the bottom of the sprite (UV.y = 1.0) so feet stay planted
	float anchor = 1.0 - UV.y;
	float t = TIME + phase;

	// Calculate breathing wave
	float breath = sin(t * speed);

	// Squash and stretch vertically, expanding horizontally as it squashes
	VERTEX.y += breath * breath_amount * 100.0 * anchor;
	VERTEX.x += (UV.x - 0.5) * -breath * breath_amount * 100.0 * anchor;

	// Add a slight top-heavy wobble/sway
	VERTEX.x += cos(t * speed * 0.5) * sway_amount * anchor;
}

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
