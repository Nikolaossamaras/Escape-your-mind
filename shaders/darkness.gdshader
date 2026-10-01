shader_type canvas_item;

uniform vec2 light_pos = vec2(0.0);
uniform float light_radius = 90.0;
uniform float softness : hint_range(0.0, 1.0) = 0.7;
uniform float darkness : hint_range(0.0, 1.0) = 0.97;
uniform float strength : hint_range(0.0, 1.0) = 0.0;

varying vec2 world_pos;

void vertex() {
	world_pos = (MODEL_MATRIX * vec4(VERTEX, 0.0, 1.0)).xy;
}

void fragment() {
	float d = distance(world_pos, light_pos);
	float inner = light_radius * (1.0 - softness);
	float lit = 1.0 - smoothstep(inner, light_radius, d);
	COLOR = vec4(0.0, 0.0, 0.0, darkness * strength * (1.0 - lit));
}