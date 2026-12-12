shader_type canvas_item;
// G08 7407: 숨. 가린 줄 아래는 그대로, 머리는 통째로 오르고, 그 사이 가슴 띠가 늘어난다. 시계는 밖에서 lift로만 받는다.

uniform float lift = 0.0;
uniform float axis_y = 0.93;
uniform float chest_top_y = 0.32;

varying vec4 tint;

void vertex() {
	tint = COLOR; // 짝의 흐린 색(부모 modulate)이 남게 받아 둔다.
}

void fragment() {
	float w = 1.0 - smoothstep(chest_top_y, axis_y, UV.y);
	COLOR = texture(TEXTURE, vec2(UV.x, UV.y + lift * w)) * tint;
}
