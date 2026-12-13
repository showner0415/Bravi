shader_type canvas_item;
// G11 7453: 무대의 빛 · 먼지 · 물결 반짝임 · 안개. 시계는 t_now uniform뿐이고 t_now = 0이면 알파 0이다(7388).

uniform float t_now = 0.0;
uniform float fade_in = 1.5;
uniform sampler2D mask : filter_linear;
uniform vec3 light_color = vec3(1.0, 0.82, 0.55);
uniform float light_amp = 0.0;
uniform float light_hz_a = 0.4;
uniform float light_hz_b = 1.1;
uniform float light_mix = 0.6;
uniform vec2 dust_seeds[40];
uniform int dust_n = 0;
uniform vec4 dust_box = vec4(0.0);
uniform float dust_alpha = 0.0;
uniform float dust_size = 2.0;
uniform float dust_rise = 6.0;
uniform float dust_sway = 10.0;
uniform float dust_sway_hz = 0.15;
uniform vec3 dust_color = vec3(0.42, 0.31, 0.2);
uniform vec2 glint_seeds[40];
uniform float glint_phase[40];
uniform int glint_n = 0;
uniform vec4 glint_box = vec4(0.0);
uniform float glint_alpha = 0.0;
uniform float glint_len = 12.0;
uniform float glint_hz = 0.5;
uniform vec3 glint_color = vec3(0.85, 0.85, 0.8);
uniform float mist_alpha = 0.0;
uniform vec3 mist_color = vec3(0.29, 0.33, 0.38);
uniform float mist_wave = 320.0;
uniform float mist_drift = 20.0;

vec4 over(vec4 top, vec4 bottom) {
	// 둘 다 알파를 곱해 둔 색(rgb는 곱해진 값).
	return vec4(top.rgb + bottom.rgb * (1.0 - top.a), top.a + bottom.a * (1.0 - top.a));
}

void fragment() {
	vec2 p = UV * vec2(1280.0, 720.0);
	vec3 m = texture(mask, UV).rgb;
	float f = smoothstep(0.0, fade_in, t_now);

	float w = light_mix * sin(TAU * light_hz_a * t_now) + (1.0 - light_mix) * sin(TAU * light_hz_b * t_now);
	float a_l = m.r * light_amp * abs(w) * f;
	vec3 base = w >= 0.0 ? light_color : vec3(0.0);
	vec4 acc = vec4(base * a_l, a_l);

	float dots = 0.0;
	for (int i = 0; i < 40; i++) {
		if (i >= dust_n) {
			break;
		}
		vec2 local = dust_seeds[i] * dust_box.zw + vec2(dust_sway * sin(TAU * dust_sway_hz * t_now + float(i)), -dust_rise * t_now);
		local = mod(local, dust_box.zw);
		float edge = clamp(min(min(local.x, dust_box.z - local.x), min(local.y, dust_box.w - local.y)) / 24.0, 0.0, 1.0);
		dots = max(dots, (1.0 - smoothstep(dust_size * 0.5, dust_size, length(p - (dust_box.xy + local)))) * edge);
	}
	float a_d = dust_alpha * dots * m.r * f;
	acc = over(vec4(dust_color * a_d, a_d), acc);

	float gl = 0.0;
	for (int i = 0; i < 40; i++) {
		if (i >= glint_n) {
			break;
		}
		vec2 pos = glint_box.xy + glint_seeds[i] * glint_box.zw;
		float s = max(0.0, sin(TAU * glint_hz * t_now + glint_phase[i]));
		vec2 d = abs(p - pos);
		float shape = (1.0 - smoothstep(glint_len * 0.5 - 1.0, glint_len * 0.5, d.x)) * (1.0 - smoothstep(0.75, 1.5, d.y));
		gl = max(gl, shape * s * s);
	}
	float a_g = glint_alpha * gl * m.g * f;
	acc = over(vec4(glint_color * a_g, a_g), acc);

	float band = 0.5 + 0.5 * sin(TAU * (p.x + mist_drift * t_now) / mist_wave);
	float a_m = mist_alpha * f * m.b * band;
	acc = over(vec4(mist_color * a_m, a_m), acc);

	COLOR = vec4(acc.rgb / max(acc.a, 0.00001), acc.a);
}
