shader_type canvas_item;

uniform bool grayout_enabled = false;

uniform vec4 silhouette_color : source_color = vec4(0.2, 0.2, 0.2, 1.0);

void fragment() {
	if (grayout_enabled) {
		float texture_alpha = texture(TEXTURE, UV).a;
		COLOR = vec4(silhouette_color.rgb, texture_alpha * COLOR.a * silhouette_color.a);
	}
}
