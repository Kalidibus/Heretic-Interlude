shader_type spatial;

uniform vec4 glow_color : source_color = vec4(0.1, 0.8, 1.0, 1.0);
uniform float glow_strength : hint_range(0.0, 10.0) = 1.0;
uniform float shimmer_amount : hint_range(0.0, 1.0) = 0.6;
uniform float shimmer_speed : hint_range(0.0, 10.0) = 2.0;
uniform float shimmer_frequency : hint_range(0.0, 50.0) = 12.0;

void fragment() {
	ALBEDO = glow_color.rgb;

	float shimmer = 1.0 + shimmer_amount
		* sin(TIME * shimmer_speed + UV.x * shimmer_frequency);

	EMISSION = glow_color.rgb * glow_strength * shimmer;
}
