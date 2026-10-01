shader_type canvas_item;

uniform vec2 light_pos = vec2(0.0);
uniform float reveal_radius = 110.0;
uniform float curve : hint_range(0.5, 4.0) = 1.5;
uniform float strength : hint_range(0.0, 1.0) = 0.0;

varying vec2 world_pos;

void vertex() {
	world_pos = (MODEL_MATRIX * vec4(VERTEX, 0.0, 1.0)).xy;
}

void fragment() {
	float d = distance(world_pos, light_pos);
	float reveal = 1.0 - smoothstep(0.0, reveal_radius, d);
	reveal = pow(reveal, curve);
	COLOR.a *= reveal * strength;
}