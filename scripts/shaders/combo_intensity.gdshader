shader_type canvas_item;

uniform sampler2D screen_texture : hint_screen_texture, filter_linear;
uniform float intensity : hint_range(0.0, 1.0) = 0.0;

void fragment() {
	vec2 uv = SCREEN_UV;
	// chromatic aberration: offset R and B channels horizontally
	float offset = intensity * 0.002;
	float r = texture(screen_texture, uv + vec2(offset, 0.0)).r;
	float g = texture(screen_texture, uv).g;
	float b = texture(screen_texture, uv - vec2(offset, 0.0)).b;
	vec3 col = vec3(r, g, b);
	// vignette: darken screen edges
	float vignette = length(uv - 0.5) * 2.0;
	vignette = smoothstep(0.5, 1.5, vignette);
	col *= 1.0 - vignette * intensity * 0.5;
	COLOR = vec4(col, 1.0);
}
