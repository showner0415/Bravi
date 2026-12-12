shader_type canvas_item;
// G08b 7420: 방의 빛 웅덩이와 먼지. 시계는 t_now uniform뿐이고 t_now = 0이면 알파 0이다(7389).

uniform float t_now = 0.0;
uniform vec2 box_size = vec2(480.0, 480.0);
uniform vec2 light_center = vec2(240.0, 240.0);
uniform float light_radius = 240.0;
uniform vec3 light_color = vec3(1.0, 0.82, 0.55);
uniform float amp = 0.03;
uniform float hz_a = 0.7;
uniform float hz_b = 1.7;
uniform float light_mix = 0.6;
uniform vec2 dust_seeds[40];
uniform int dust_n = 0;
uniform vec3 dust_color = vec3(0.42, 0.31, 0.2);
uniform float dust_alpha = 0.25;
uniform float dust_size = 2.0;
uniform float dust_rise = 6.0;
uniform float dust_sway = 10.0;
uniform float dust_sway_hz = 0.15;
uniform float dust_fade = 1.5;

void fragment() {
	vec2 p = UV * box_size;
	float pool = 1.0 - smoothstep(0.35, 1.0, length(p - light_center) / light_radius);
	float w = light_mix * sin(TAU * hz_a * t_now) + (1.0 - light_mix) * sin(TAU * hz_b * t_now);
	float a_l = pool * amp * abs(w);
	vec3 base = w >= 0.0 ? light_color : vec3(0.0);
	float dots = 0.0;
	for (int i = 0; i < 40; i++) {
		if (i >= dust_n) {
			break;
		}
		vec2 pos = dust_seeds[i] * box_size + vec2(dust_sway * sin(TAU * dust_sway_hz * t_now + float(i)), -dust_rise * t_now);
		pos = mod(pos, box_size);
		float edge = clamp(min(min(pos.x, box_size.x - pos.x), min(pos.y, box_size.y - pos.y)) / 24.0, 0.0, 1.0);
		dots = max(dots, (1.0 - smoothstep(dust_size * 0.5, dust_size, length(p - pos))) * edge);
	}
	float a_d = dust_alpha * dots * pool * smoothstep(0.0, dust_fade, t_now);
	float a = a_l + a_d * (1.0 - a_l);
	vec3 rgb = (base * a_l + dust_color * a_d * (1.0 - a_l)) / max(a, 0.00001);
	COLOR = vec4(rgb, a);
}
