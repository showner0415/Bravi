class_name FeelData
extends Resource
## 타격감의 값(계획 H01). 전부 임시이고 data/feel.tres 한 파일에서 고친다.
## 순간 키 -> 값 사전. 사전에 없는 칸은 ImpactFx.MOMENT_DEFAULTS 값이다.
##   no 순간 번호(위계 시험용), stop_msec 멈칫, shake_px·shake_sec 흔들림(내가 맞을 때만), shove_px 상대의 밀림(음수는 뒤로),
##   kick 내 칼 반동(px, +y가 아래), kick_rot 반동의 회전(rad), kick_heavy 무겁게 돌아옴, tremble 끌며 막을 때 떨림 px,
##   kick_cell 그 칸 쪽 움찔 px, windup_mult 당김 배율, spark 불꽃(0 없음 · 1 작은 · 2 큰), sound Beeper 키.
@export var moments := {}

@export_group("멈칫")
## 패턴 가운데의 접촉은 결과와 상관없이 이 값(모든 박이 같은 만큼 늘게. 상한 40).
@export var chain_stop_msec := 30
@export var stop_max_msec := 150

@export_group("흔들림과 용수철")
@export var shake_max_px := 10.0
@export var shake_freq_x := 23.0
@export var shake_freq_y := 31.0
@export var spring_hz := 7.0
@export var spring_damping := 0.45
@export var shove_in_sec := 0.04
@export var shove_legs_ratio := 0.4
@export var wobble_deg := 4.0
@export var wobble_hz := 1.5

@export_group("불꽃")
@export var spark_small_radius := 18.0
@export var spark_big_radius := 34.0
@export var spark_sec := 0.10

@export_group("내 칼")
@export var windup_pull_frac := 0.25
@export var windup_pull_px := 12.0
@export var windup_ease := 3.0
@export var recover_ease := 2.0
@export var parry_rot := 0.35
@export var parry_return_sec := 0.15
@export var heavy_return_sec := 0.3
