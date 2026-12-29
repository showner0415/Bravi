# 계획 G06h — 받아넘긴 순간의 움직임

- 계획 번호 **G06h** · 버전 **v1.1**(2026-12-29) · 개발 단계: 4단계(아트 교체)의 곁 갈래 — 쳐내진 팔(계획 G06 줄)의 덧계획. 다음 단계로 넘지 않는다.
- 고침 v1.1(메인이 직접 — 1회차 tech REVISE의 차단 둘 · design APPROVE): **T1** 작업 1b · 확인 절 C1b · 커밋 묶음 C1b에 `tests/run_feel_shots.ps1`(`$counts`의 `N = 6`)과 `is_g` 대기 분기를 넣음. **T2** 8485-2 · T878 (다)의 견줄 포즈를 `tell_pose`와 `OpponentMotion.hold_of` 둘 다로. 제안(차단 아님)에서 받은 것: 8486 "걸리면"에 흔들림만 남기는 칸(design), 넘김 장의 "0.20초 반격" 줄 · 위험 W8, C2 · 끝의 DIFF 기대 문장, T861 ⑥ · `parry_later`의 괄호, W2의 `hand-opponents` 줄(tech).
- 작업 폴더 `C:\godot\bravi-arttools` · 가지 `art-G06e`(끝 `a28c0fe5`)에서 잇는다. push 안 함. 모든 경로는 이 나무 기준이다.
- 번호: 결정 **8481~8489**(실행 중에 생기는 것은 8490부터), 테스트 **T876 · T878**(T877은 G06f에서 쓰고 8457이 뺀 번호라 다시 쓰지 않는다), 판 **G06h**(막지 않음), BACKLOG 머리 `G06h-n`, 임시 폴더 `%TEMP%\bravi-G06h\`, 차례 이름 `artG06e`.
- 새 그림 생성 **0장**.

## 근거

- **사용자 2026-12-24**: "움직임 계획을 먼저" — 끝 판 G06g의 물음 여섯(G06g-5~10)보다 앞에. 이 계획의 범위를 정한 말은 이것 하나다. 나머지 범위 · 값은 위임받은 것으로 보고, 눈으로 고를 것(느낌 · 세기)은 막지 않는 판 G06h에 기본값과 함께 둔다.
- **BACKLOG G06f-4 · 결정 8454**: S1~S5 · arm1 · arm2의 판정자 모두 ①(쳐내짐)을 "약함"으로 보고 까닭이 같았다 — "차분히 옆으로 내민 자세 · 튕겨 나간 기세 없음 · 몸의 흔들림 없음". 한 장의 꼴로는 "쳐내졌다"와 "옆으로 내밀었다"가 안 갈리니 움직임(되돌아오는 길 · 머무는 시간 · 몸의 흔들림 — 판 G06-1의 갈래)의 몫이다.
- **지금의 움직임**(코드에서 읽음, `scripts/duel/opponent_view.gd`):
  - `_arm_hit`(387~405행): 열린 패리(`PARRY_OPEN`) · 휩쓸기 · 뛰어들기를 읽어 연 끝이 모두 `parried_pose` 하나(팔 +28° · 칼 +50° · 기울기 +4°에 칼 쪽 부호와 세기 — 연 끝은 0.6)를 걸고 `_hit_return = parried_return`(0.45초).
  - `_hit_weight`(410~427행): w = (1 − k)², k = 흐른 시각 / 0.45(코어 시각과 `_clock` 가운데 더 흐른 쪽). 첫 갱신에 w = 1이고 멈칫 130ms 동안은 시각이 서서 그대로다. 그 뒤 곧장 거둬진다 — **넘어 나감도, 머묾도, 흔들림도 없다**(8454가 본 것). TELL이면 0이고 지운다(947-1). 판이 끝나면 ≥ `end_floor` 0.6이다.
  - 보이는 포즈(566행) = 상태 포즈 + 맞은 포즈 × w. 무장 해제(567~569행)가 그 위를 덮는다.
  - 쳐내진 팔 그림(결정 7372, `OpponentArt.arm_key_for_hit` — `HIT_ART_MIN_W` 0.25)은 w ≥ 0.25인 동안, 곧 0.225초 보인다. 그림 묶음은 `$Torso/Arm`의 자식이다(`_build_arm_groups` 936~956행). 그래서 **이 창 안에서 보이는 움직임은 몸 기울기 · 팔 각 · 어깨 · 고개뿐**이다. 칼 각(`sword_deg`)은 창 뒤의 보통 팔에서만 보인다.
  - 멈칫 동안의 떨림은 5px다(`hit_feel.gd` `SHAKE_PX`).
- **빈틈의 길이**(판정 — 읽기만 한다): 열린 패리 뒤의 회수는 뿌리의 `recovery_time` + `parried_recovery_bonus`이다(`scripts/ai/opponent_brain.gd` 185행). 열여덟 모두 보너스가 0.85이고 `recovery_time = 0.0`인 공격이 있어서, 가장 짧은 빈틈은 0.85초다. 밀친 패리(`shoved_off`)는 회수가 0이다(위험 W3).
- **규칙**(`docs/rules/duel.md` 78~87행): 판정은 그대로다(`duel_core.gd` · `scripts/ai/` · `scripts/commission/` diff 0, 이벤트 골든 · 봇 통계가 글자까지 같음). 예비 동작 중 포즈는 그대로이고, 읽기 층의 화면 자리는 움직이지 않는다. "무작위 화면 흔들림"은 해 보고 뺀 것이다(87행). 이 계획의 흔들림은 상대 몸에 정해진 곡선이라 화면 흔들림이 아니다.
- **계획 G06의 위험**: W2(원칙 4 — 쳐내진 팔이 큰 베기의 든 팔로 읽힘), W7(`day-bartolo-parry`는 열린 패리 뒤 0.3초 장이라 parried 곡선이 바뀌면 DIFF가 된다).
- **걸리는 시험 · 찍기**: T861 ⑥(`tests/hit_art_tests.gd` 287~295행 "0.3초 뒤 상태 팔"), 찍기 M의 `parry_later`(`tests/feel_shots.gd` 1720~1721 · 1750~1751행 — 0.3초 뒤 상태 팔). T215 `_check_parried_pose`(`tests/contact_tests.gd` 542~578행)는 첫 갱신의 값만 보므로 이 계획에서 안 바뀐다.
- **판 G06-1**(K1을 손으로 쳐 보기 · 그림의 길이 0.225초)은 열린 채다. 이 계획이 그 길이를 바꾼다(8484). 답이 오면 이 계획의 값과 함께 본다.

## 목표와 범위

1. 열린 패리 뒤 상대가 "칼이 쳐내졌다"로 읽히는 움직임이 선다: **튕김**(쳐내진 포즈를 조금 넘어 나감) → **머묾** → **흔들리며 돌아옴**. 열여덟 모두에 같은 틀 · 같은 값이 돌고, 값은 `data/hit_feel.tres`에 있다.
2. **새 칸이 비면 한 줄도 다르게 돌지 않는다**: C1 뒤 check DIFF 0, 찍기 M 79장이 G06g r3과 차이 0이다.
3. 판정 · 코어 · 뇌 0줄. 빈틈의 길이 · 회수 시간 · 내 공격이 닿는 창은 한 프레임도 달라지지 않는다. **멈칫 장(사건 뒤 첫 장)은 값이 있어도 지금과 같다** — 그래서 G06g의 주먹 판정 장(M `parry` · `parry-slash`)은 다시 보지 않아도 된다.
4. 원칙 4(8485): 움직임은 가장 짧은 빈틈보다 0.15초 먼저 끝나고, 예비 동작 중에는 0이다. 지금 길에 없던 팔의 각은 어느 예비 동작의 끝 포즈와도 20° 넘게 떨어진다. 읽기 층은 그대로다(T878).
5. 시범 셋(01 바르톨로 · 07 굴리엘모 · 09 멧돼지)의 띠 장 · 넘김 장(flipbook)과 눈 판정, 막지 않는 판 G06h.

범위 밖: 휩쓸기 · 뛰어들기를 읽어 연 끝(각도만 그대로 — 판의 물음 G06h-6), 스침 · 유효타의 맞은 포즈, 칼이 팔보다 늦게 따라오는 길(BACKLOG G06h-n), 상대별 값(8487), 새 그림, 소리, G06g-5의 칼 자리 · G06g-9의 소매 단추(8489).

## 설계 결정

- **8481 움직임의 꼴 — 세 토막 하나의 곡선.** t는 사건 뒤 흐른 시각(지금의 k와 같은 셈 — 코어 시각과 `_clock` 가운데 더 흐른 쪽, 멈칫 동안은 0에 선다)이다. kt = `parried_kick_time`, h = `parried_hold`, r = `parried_return`, 끝 T = kt + h + r이다.
  - **본 무게** w(t) = 1(t < kt + h), 그 뒤 (1 − clamp((t − kt − h) / r))². 쳐내진 포즈(`parried`)에 곱한다. kt = h = 0이면 지금 식과 **같은 식**이다(8482).
  - **튕김** b(t) = `ease_out(t / kt)`(t < kt), `1 − ease_in_out((t − kt) / h)`(kt ≤ t < kt + h), 그 뒤 0. 덧포즈 = `parried_kick` × b × 칼 쪽 부호 × 세기. 쳐내진 포즈를 조금 더 넘어 나갔다가, 머무는 동안 쳐내진 포즈로 가라앉는다.
  - **흔들림** s(t) = `parried_sway` × 칼 쪽 부호 × 세기 × sin(2π · `parried_sway_hz` · t) × (1 − clamp(t / T)). t = 0과 T에서 0이다. 고개 칸에 몸과 반대 부호를 주면 고개가 늦게 따라오는 꼴이 된다.
  - 보이는 포즈 = 상태 포즈 + `parried` × w + 튕김 + 흔들림. **쳐내진 팔 그림은 지금처럼 본 무게만으로 고른다**(w ≥ 0.25). 튕김 · 흔들림은 그림을 고르지 않는다.
  - 세기 = 1.0 × `scale_by_art`(지금 비어 1.0) — 쳐내진 포즈와 같은 세기다. 칼 쪽 부호는 `parried_pose`와 같은 `out`이다.
  - 까닭: 8454가 짚은 세 가지(튕겨 나간 기세 · 머묾 · 몸의 흔들림)를 하나씩 맡는 칸이다. 사건 뒤 첫 장은 w = 1 · b = 0 · s = 0이라 지금의 멈칫 장과 같다. 그래서 멈칫 동안 보이는 한 장(G06g까지 판정한 장)은 바뀌지 않고, 움직임은 멈칫이 풀린 뒤에만 생긴다.
  - "되돌아오는 길"은 이 계획에서 **흔들리며 돌아옴**으로 맡는다. 칼이 팔보다 늦게 따라오는 길(sword lag)은 쳐내진 팔 그림의 창 안에서 칼 각이 안 보여서(근거) 효과가 작다. 그래서 BACKLOG G06h-n으로 둔다.
- **8482 데이터 칸**(`scripts/duel/hit_feel_data.gd`, `parried_return` 아래. 칸이 비면 옛 동작):
  - `@export var parried_kick: PoseData`(null = 튕김 없음) · `@export var parried_kick_time := 0.0` · `@export var parried_hold := 0.0` · `@export var parried_sway: PoseData`(null = 흔들림 없음) · `@export var parried_sway_hz := 0.0`.
  - `func parried_end() -> float` = kt + h + r.
  - `func parried_weight(t: float) -> float`: kt = h = 0이면 **글자 그대로** `pow(1.0 - clampf((t - kt - h) / maxf(parried_return, 0.001), 0.0, 1.0), 2.0)`이다(t − 0.0 − 0.0 = t라 지금의 값과 비트까지 같다 — T876 (가)가 `==`로 잰다).
  - `func parried_moves() -> bool`: 튕김이 섬(`parried_kick != null` ∧ kt > 0 ∧ h > 0) 또는 흔들림이 섬(`parried_sway != null` ∧ hz > 0). 서지 않는 쪽은 비운 것으로 센다(값이 반만 찬 데이터가 튀지 않게). 실제 데이터의 짝은 T876 (다)가 막는다.
  - `func parried_extra(t: float, sword_side: int, strength: float) -> PoseData`: 튕김 + 흔들림. 서지 않는 쪽은 0이다.
  - `func knocked_art_end(min_w: float) -> float` = kt + h + r × (1 − sqrt(min_w)) — 쳐내진 팔 그림이 보이는 마지막 시각이다(시험 · 찍기가 쓴다).
  - `ease_out` · `ease_in_out`은 `OpponentMotion`의 것을 쓴다.
- **8483 보기 코드의 자리 — 가장 작게**(`opponent_view.gd`는 규칙 · 메인 스토리 갈래와 나중에 합쳐진다). 아래 세 곳뿐이고 다른 줄은 0이다. 이 파일의 `git diff --numstat`은 더한 줄 ≤ 8 · 지운 줄 ≤ 3이다.
  1. 176행(`_hit_moment`) 아래: `var _hit_t := 0.0`.
  2. `_hit_weight` 421~422행(`var k` · `var w`)을 넷으로 바꾼다: `_hit_t = maxf(display_time - _hit_core0, _clock - _hit_clock0)`, `var parried := _hit_moment == HitFeel.PARRY_OPEN`, `var k := _hit_t / maxf(_feel.parried_end() if parried else _hit_return, 0.001)`, `var w := _feel.parried_weight(_hit_t) if parried else pow(1.0 - clampf(k, 0.0, 1.0), 2.0)`. 425행의 `k >= 1.0`은 그대로 두어 끝 T에서 지운다.
  3. 566행(`var shown_pose`) 바로 아래, 무장 해제 블록(567행) 앞에 두 줄: `if _hit_moment == HitFeel.PARRY_OPEN and _hit_delta != null and _feel.parried_moves():`, `shown_pose = OpponentMotion.add(shown_pose, _feel.parried_extra(_hit_t, _sword_side, float(_feel.scale_by_art.get(_art_name, 1.0))), 1.0)`. 무장 해제 블록이 뒤에서 덮으므로, 빈손 포즈에는 흔들림이 얹히지 않는다.
  - `_hit_t`는 `setup`에서 지우지 않는다. 읽히는 곳이 `_hit_delta != null`일 때뿐이고, 그때는 같은 갱신의 `_hit_weight`가 먼저 채운다.
  - 주석은 2의 첫 줄 끝에 한 줄 `# 열린 패리의 튕김 · 머묾(G06h 8481) — 칸이 비면 지금 식`만 단다.
- **8484 기본값과 후보**(값은 전부 임시다. 각은 °, 칼 쪽 부호 앞의 값. 기본만 `data/hit_feel.tres`에 넣는다):

  | | 지금(칸 비움) | 약 | **기본** | 강 |
  |---|---|---|---|---|
  | 튕김 `parried_kick`(팔 · 칼 · 기울기) | — | 3 · 8 · 1 | **6 · 15 · 2** | 10 · 25 · 3 |
  | `parried_kick_time` | 0 | 0.05 | **0.06** | 0.07 |
  | `parried_hold` | 0 | 0.05 | **0.08** | 0.12 |
  | 흔들림 `parried_sway`(기울기 · 고개 · 칼) | — | 1.5 · −3 · 5 | **3 · −5 · 10** | 5 · −8 · 16 |
  | `parried_sway_hz` | 0 | 3.0 | **2.5** | 2.2 |
  | 끝 T(초) | 0.45 | 0.55 | **0.59** | 0.64 |
  | 쳐내진 팔 그림의 창(초) | 0.225 | 0.325 | **0.365** | 0.415 |

  - `parried_return` 0.45는 두지 않고 그대로 둔다. 휩쓸기 · 뛰어들기를 읽어 연 끝도 이 값을 쓰기 때문이다(8488).
  - 까닭: 튕김의 팔 6°는 쳐내진 포즈의 팔 28°의 약 1/5이다. 넘어 나감이 보이되 W2(든 팔)로 더 가지 않을 크기다. 칼 칸은 그림 창 안에서 안 보여서(근거), 쳐내진 팔 그림이 없는 09 멧돼지와 창 뒤에서만 보인다. 그 자리의 손맛을 위해 둔다. 머묾 0.08초는 그림 창을 0.225 → 0.365초로 늘린다. 판 G06-1의 길이 물음과 함께 판에 둔다. 셋 모두 끝 T ≤ 0.70(= 0.85 − 0.15)이다.
  - 되돌리기: `hit_feel.tres`의 새 칸을 지우면 지금 그대로다(코드는 남아도 옛 동작).
- **8485 원칙 4의 확인 — 세 겹**:
  1. **때**(구조): 예비 동작 중에는 `_hit_weight`가 0이고 지운다(947-1). 예비 동작의 포즈는 `_blend_from = _pose`(맞은 포즈를 뺀 포즈)에서 출발하므로, **예비 동작의 시작 포즈는 이 계획으로 한 화소도 바뀌지 않는다.** 이 계획이 바꾸는 장은 열린 패리 뒤의 회수 장뿐이다. 그 장에는 회수 색 · "빈틈" 글자 · 고리 없음이 그대로 선다. 움직임은 가장 짧은 빈틈(0.85초)보다 0.15초 먼저 끝나서, 회수 → 대기 → 예비 동작의 넘어감에 걸치지 않는다(T878 (가) · (나)).
  2. **꼴**(수): 지금 길(칸 비운 사본)이 보이는 화면 팔 각(기울기 + 팔)의 띠 안에 있는 새 각은 지금도 보이는 각이라 통과로 본다. 띠 밖으로 나간 새 각(튕김 · 흔들림이 만든 것)만 그 상대의 모든 예비 동작 포즈 — 공격 모음의 모든 공격 a의 `tell_pose`(예비 동작에 들어선 포즈, `attack_data.gd` 23행)와 `OpponentMotion.hold_of(a)`(예비 동작의 대부분 동안 머무는 포즈 — 팔만 `hold_arm_deg`, `opponent_motion.gd` 47~50행) **둘 다**의 화면 팔 각(기울기 + 팔) — 와 **20° 넘게** 떨어져야 한다(T878 (다)). `tell_pose`가 null인 공격은 견줌에서 뺀다(그 공격은 쉬는 포즈에서 바로 나가니 견줄 든 팔이 없다). 20°는 임시다: 쳐내진 포즈의 팔 28°보다 작고 강 후보의 튕김 10°의 두 배다. 상수 하나라 되돌리기 쉽다. 시간 제한(T113 — 타격 사이 · 패턴 길이 · 예비 동작 길이 · 타격 자리의 보임)은 공격 데이터와 TELL 국면의 것이라 이 계획(데이터 · TELL 0줄)이 닿지 않는다.
  3. **눈**(띠 장): 시범 셋의 띠 장에 그 상대의 예비 동작 줄을 함께 두고, 판정자에게 "예비 동작처럼 보이는 칸"을 묻는다(8486 ③).
- **8486 띠 장 · 넘김 장 · 눈 판정**:
  - 찍기 묶음 **N**(`tests/feel_shots.gd`, M처럼 `-Group N`으로만 돈다 — 기본 목록 그대로). 상대마다 두 항목이다. `N-<이름>-strip`은 줄 다섯 × 칸 열하나의 띠 장이다. 줄 넷은 지금 · 약 · 기본 · 강(사본 `HitFeelData`를 `view.set("_feel", …)`로 — `contact_tests.gd` 500행의 꼴)이고, 줄 다섯째는 예비 동작이다. 칸의 t는 0 · 0.03 · 0.06 · 0.10 · 0.14 · 0.20 · 0.28 · 0.36 · 0.45 · 0.59 · 0.70초다. 예비 동작 줄은 큰 베기(`_g_find(opp, "big")`, 없으면 첫 공격)의 p = 0 · 0.1 · … · 1.0이다. `N-<이름>-flip`은 같은 넷에 "기본 + 0.20초 반격" 줄(기본 값으로 가다가 t = 0.20초에 내 찌르기의 스침 사건을 M의 스침 장이 넣는 꼴 그대로 넣는다 — 위험 W8)을 더한 다섯의 1/60초 장(0~0.75초, 줄마다 46장, 자른 260px)과 넘김 HTML 하나다. HTML은 다섯을 나란히 1× · ¼×로 돌리고, 첫 장을 130ms 붙들어 멈칫을 흉내 낸다(떨림은 빠짐 — 판에 적는다).
  - 패리당한 공격은 찌르기(M `parry`와 같은 고름)다. 회수의 시작(진행 0)에서 사건을 넣고, 회수 길이 = `recovery_time` + `parried_recovery_bonus`로 둔다. 자르기 · 붙이기는 `_g_capture`(957행)의 자르기 부분과 `_g_compose`(983행)의 꼴을 쓴다(칸 표시 `_g_mark`는 빼고). 줄 이름 띠는 넣지 않는다. 줄의 차례는 판정자에게 섞어 보내고, 짝은 메인이 적어 둔다.
  - INFO 줄(판정에 안 씀): 줄마다 칼끝이 지나간 길이(`_m_tip_point` · `sword_tip_global`로 잰 화면 px의 합), 쳐내진 팔 그림이 보인 마지막 칸, T878 (다)의 가장 가까운 예비 동작까지의 각과 그것이 tell인지 hold인지.
  - **눈 판정**(시범 셋 각각 새 `sonnet`, 이름 가림): ① 줄마다 "칼이 쳐내져 튕겨 나갔다"가 칸의 차례로 읽히나(또렷 / 약함 / 없음) ② 줄마다 몸(몸통 · 고개)의 흔들림(있음 / 약 / 없음) ③ 줄마다 다섯째 줄(예비 동작)처럼 "공격하려고 팔을 들어 올리거나 당기는" 칸의 번호 ④ 줄마다 흠(팔 · 칼이 몸에서 떨어져 보임 · 갑자기 튐 · 찢김)이 있는 칸의 번호.
  - **통과 줄**: 셋 모두 기본 줄의 ③ · ④ 칸 수가 지금 줄보다 많지 않다. ① · ②는 판에 적기만 한다(막지 않음 — 손맛은 사용자).
  - **걸리면**: (i) 튕김의 팔 칸을 0으로(칼 · 기울기만) 다시 찍고 새 판정자에게 묻는다. (ii) 그래도 걸리면 튕김을 통째로 빼고(`parried_kick` 없음 · `parried_kick_time` 0 — 머묾 h는 그대로 둔다. kt를 남기면 쳐내진 무게 1이 kt + h 동안 머물러 끝과 그림 창이 그만큼 늦어진다) 흔들림만 남겨 다시 찍고 새 판정자에게 묻는다(1회차 design 제안 — 걸린 것이 튕김 탓이면 흔들림은 살린다). (iii) 그래도 걸리면 `hit_feel.tres`의 새 칸을 비운 채로 두고(= 지금, 틀만 남음) 판의 기본을 "지금"으로 적는다. 어느 쪽이든 계획은 멈추지 않는다.
- **8487 열여덟 같은 값 · 상대별 값 없음**: 쳐내짐은 "칼날을 맞부딪쳐 쳐낸" 한 가지 사건이고, 크기 차는 이미 `scale_by_art`가 맡는 자리다(새 칸도 같은 세기를 곱함). 무거운 상대는 덜 흔들린다 같은 성격의 값은 판의 물음 G06h-4로 두고, 답이 "예"면 G06h2에서 상대별 배율 칸을 따로 연다. `scale_by_art`는 맞은 포즈에도 곱하므로 그것으로 하지 않는다. 시범 셋의 고름: 01은 1일차부터 가장 자주 보고, 07은 G06f에서 팔이 호스처럼 휜 몸이고, 09는 쳐내진 팔 그림이 없어 칼 칸까지 보이는 몸이다.
- **8488 열린 패리만**: 쳐내진 팔 그림과 같은 순간(`PARRY_OPEN`)에만 건다. 휩쓸기 · 뛰어들기를 읽어 연 끝은 "막아서 연" 것이지 칼을 쳐낸 것이 아니고(7372와 같은 까닭), 지금 그대로다(T878 (바)). 바꾸려면 8483의 2 · 3에 있는 조건 한 줄이다(판의 물음 G06h-6).
- **8489 G06g-5 · G06g-9의 자리**: 두 물음 모두 답이 없어 이 계획에 넣지 않는다. 넣는다면 G06g-5("칼 자리는 G06h에서")는 쳐내진 팔 묶음의 칼 층(`*_art.tres`의 `layer_knocked_sword` 관절 · 자리)을 고치는 그림 덧계획 G06h2의 한 작업으로, G06g-9("단추 — G06h에서 함께")는 같은 G06h2에서 소매 층 `arm_knocked.png`의 단추만 고치는 작업으로 들어간다. 둘 다 이 계획의 코드 · 값과 겹치지 않는다(이 계획은 그림 파일 0개).

## 작업 목록

구현은 implementer(Sonnet)다. `opponent_view.gd` · `feel_shots.gd`는 30KB를 넘으니 아래의 함수 · 줄 범위만 읽게 한다. Godot를 쓰는 확인(check · 찍기)은 verifier가 하고, 눈 판정은 메인이 부르는 새 `sonnet`이 한다.

| # | 작업 | 대상 | 완료 확인 |
|---|---|---|---|
| 0a | 번호와 이름 | Grep: `^- 848[1-9]\.`(`docs/DECISIONS.md`, `C:\godot\*\docs\DECISIONS.md`) · `"T87[68]"`(`C:\godot\*\tests\`) · `parried_kick\|parried_hold\|parried_sway\|_want_n\|"group": "N"`(`scripts/` · `tests/`) · `bravi-G06h` · `판 G06h`(`docs/`에서 계획 밖) | 모두 0. 차 있으면 그 번호만 다음 빈 칸으로(결정 8490 뒤 · 테스트 T880부터) |
| V0 | 믿는 바탕 | 지금 돌고 있는 `-Full`(가지 끝 `a28c0fe5`)의 결과를 쓴다 | `CHECK: OK`(FAIL · DIFF 0)이고 키가 `a28c0fe5`의 트리다. OK가 아니면 그 줄을 먼저 메인에 올리고 C1으로 가지 않는다. G06g r3 찍기(`%TEMP%\bravi-G06g\shots\r3`)가 이 컴퓨터에 있음을 확인한다(없으면 C1 전에 `-Group M -Shots %TEMP%\bravi-G06h\shots\r3b`로 다시 찍어 바탕으로 쓴다) |
| 1 | **틀(C1)** — 새 칸 비움 | `scripts/duel/hit_feel_data.gd`(8482 — 칸 다섯 · 함수 다섯), `scripts/duel/opponent_view.gd`(8483 — 176행 · `_hit_weight` 410~427행 · `update_view` 566~567행만), `tests/hit_art_tests.gd`(T876 · T878 · T861 ⑥의 시각, `const FEEL_PATH := "res://data/hit_feel.tres"`), `tests/feel_shots.gd`(M `parry_later`의 시각 한 곳 — 1720~1721행, 머리 주석 7행 끝에 한 마디) | 확인 절 C1. `git diff --numstat a28c0fe5 -- scripts/duel/opponent_view.gd` ≤ 8 · ≤ 3 |
| 1b | **찍기 묶음 N(C1b)** | `tests/feel_shots.gd` — `_want_n()`(94행 `_want_m` 옆), `_build_plan`의 M 블록(173~204행) 뒤에 N 여섯 항목, `_next`/`_process`의 분기(222 · 369행 둘레 — `kind`가 `n_strip` · `n_flip`), 새 함수 `_pose_n`(맨 끝, 8486). 머리 주석에 묶음 N 한 줄. **`kind`가 `n_strip` · `n_flip`인 항목은 `_process`의 `is_g` 대기 분기(376~383행 — `done` · `image` · 30초 시한)를 `is_g`와 같이 탄다**(빼면 `_frames < 3` 뒤 첫 장에서 바로 찍힌다). 넘김은 상대 하나에 46 × 5 = 230장이고 장마다 `_g_capture`가 두 프레임을 기다려 약 8~11초 — 30초 시한 안이다. `tests/run_feel_shots.ps1` — 50행 `$counts`에 `N = 6`, 머리 주석(6~10행 꼴)에 N 한 줄(없으면 기대 장 수가 0이 되어 78 · 80행이 `RESULT: FAIL`을 낸다. 이 파일은 `tests/impact.psd1` 11행의 Ignore라 check의 고름은 안 바뀐다) | 확인 절 C1b |
| 2 | **값(C2)** | `data/hit_feel.tres` — 8484의 기본(하위 리소스 `parried_kick` · `parried_sway` 둘과 스칼라 셋, `load_steps` 14 → 16) | 확인 절 C2 |
| 3 | **시범 셋 찍기 · 눈 판정** | 창 찍기 `-Group N -Shots %TEMP%\bravi-G06h\shots\n1` → 띠 셋 · 넘김 셋. 판정 폴더 `%TEMP%\bravi-G06h\judge\`(띠 장 사본 · 줄 섞음 짝 `rows.md`) | 8486의 통과 줄. 걸리면 8486 (i) → (ii) → (iii)으로 가고 C2를 고쳐 다시 C2의 확인을 한다. 판정 표는 `judge\verdicts.md` |
| 4 | **끝 확인 · 판 · 문서(C3)** | `-Full`. 판 `%TEMP%\bravi-G06h\board-G06h.html`(넘김 셋을 1× · ¼×로 띄움 · 띠 셋 · 판정 표 · 물음 G06h-1~6). 문서: `docs/DECISIONS.md`(8481~8489 옮김 + 실행 8490~), `docs/BACKLOG.md`(G06f-4 → "G06h에서 움직임으로 — 판 G06h", 새 `G06h-1~` · `G06h-n`), `docs/HANDOFF_BOARDS.md`(판 G06h 엶 — G06g 판은 그대로 열림), `docs/rules/duel.md` 80행(열린 패리 줄에 "튕겨 나갔다 머문 뒤 흔들리며 돌아온다(값 `hit_feel.tres`)" 한 마디), `docs/PROGRESS.md`, 보고서 `docs/reports/G06h-parry-recoil-motion.md`, `docs/HANDOFF.md`(앞 문단은 `HANDOFF_HISTORY.md` 머리로) | 확인 절 끝. 판은 막지 않는다 |

### 시험의 줄(작업 1 — `tests/hit_art_tests.gd`의 `list`에 둘을 더한다)

- **T876 열린 패리의 움직임 값**(뷰 없이 `HitFeelData`만):
  - (가) 칸 비운 사본(실제 데이터를 `duplicate()`하고 새 칸을 null · 0으로): t = 0~0.5초를 1/120초 간격으로 `parried_weight(t) == pow(1.0 - clampf(t / maxf(parried_return, 0.001), 0.0, 1.0), 2.0)`(`==`), `parried_end() == parried_return`, `parried_moves() == false`, `parried_extra`의 다섯 칸 모두 0.
  - (나) 실제 데이터: w(0) = 1이고 extra(0)의 모든 칸이 0이다(멈칫 장이 같음). t ≥ T에서 w = 0이고 extra의 모든 칸이 ≤ 0.01°다. 토막 경계(kt · kt + h)의 양쪽 ±1e-4초에서 w · b의 차가 ≤ 0.02다(튐 없음). `knocked_art_end(0.25)`는 1/600초 간격으로 짚은 "w < 0.25의 첫 시각"과 1/300초 안이다.
  - (다) 실제 데이터의 짝: `parried_kick != null`이면 kt > 0 ∧ h > 0, `parried_sway != null`이면 hz > 0, 그리고 T ≤ 0.70.
  - (라) 반만 찬 사본(튕김만 있고 h = 0): `parried_moves() == false`이고 extra가 0이다.
- **T878 열린 패리의 움직임과 읽기**(원칙 4 — 8485):
  - (가) 열여덟 각각: 공격 모음(`feel_shots.gd` `_g_all` 767행의 꼴 — `attacks` · 버릇의 반응 · 단의 공격, 그리고 그들의 `chain` · `variants`) 가운데 가장 작은 `recovery_time` + `parried_recovery_bonus`가 `parried_end() + 0.15` 이상이다. INFO로 상대마다 그 값을 적는다.
  - (나) 바르톨로 뷰(실제 그림 · 실제 feel): 열린 패리 뒤 t = 0.05 · 0.12 · 0.30에 `TELL_START`와 TELL 상태를 넣는다. 그 첫 갱신의 포즈가 `OpponentMotion.tell_pose`와 0.02° 안이다(`contact_tests.gd` `_check_hit_pose_in_tell` 527행의 꼴).
  - (다) 열여덟 × 패리당한 공격 a(공격 모음 전부 — 회수 포즈는 `tell_pose`가 없어도 센다): 뷰 없이 지금 길(칸 비운 사본)과 새 길을 1/60초 간격으로 센다. 기반은 `OpponentMotion.recover_pose(a, q)`(q = t / 회수 길이)에 `parried_pose(칼 쪽, 1.0 × scale_by_art) × w`와 extra를 더한 것이다. 화면 팔 각은 기울기 + 팔이다. 지금 길의 띠 [min − 1°, max + 1°] 밖으로 나간 새 각은 그 상대의 공격 모음의 모든 공격 b의 `tell_pose`와 `OpponentMotion.hold_of(b)` 둘 다의 화면 팔 각(기울기 + 팔)과 > 20° 떨어져야 한다(`tell_pose`가 null인 b는 견줌에서 뺀다 — 8485-2). INFO로 상대마다 (지금 · 새)의 가장 가까운 각과 그것이 tell인지 hold인지를 적는다.
  - (라) 바르톨로 뷰: 8486의 칸 시각 열하나에서 `_label_points`가 사건 앞과 0.01 안이다. 상태 글자는 "빈틈"이고, 보이는 묶음은 t < `knocked_art_end(0.25)`에서 `[armKnocked]`, 그 뒤로는 사건 앞의 묶음이다.
  - (마) 무장 해제: 창 안(t = 0.10)에서 `start_disarm`을 한 뒤 보이는 포즈가, 칸 비운 사본으로 같은 일을 한 포즈와 0.02° 안이다.
  - (바) 휩쓸기를 읽어 연 끝 · 스침: 실제 feel과 칸 비운 사본에서 t = 0 · 0.10 · 0.30의 포즈가 0.02° 안에서 같다(8488).
- **T861 ⑥**: `view.update_view(core, t + 0.3, 0.0)` → `t + (feel.knocked_art_end(OpponentArt.HIT_ART_MIN_W) + 0.075)`(feel은 뷰의 `_feel`. **괄호를 친다** — 0.225 + 0.075는 정확히 0.3이지만 (t + 0.225) + 0.075는 t + 0.3과 1ulp 다를 수 있다). 칸이 비면 0.225 + 0.075 = 0.3이라 지금과 같은 장이다. 메시지의 "0.3초 뒤"는 "그림 창 뒤"로 바꾼다.
- **찍기 M `parry_later`**(1721행): 같은 식(괄호까지)으로 바꾼다. 장 이름 `…-parry-0.3s`는 그대로 둔다(`fistjudge-M.psd1` · `shotdiff`가 M 번호로 짝짓는다). 기본 값에서는 0.44초 장이 된다 — 머리 주석에 "0.3s = 그림 창 뒤 0.075초(칸이 비면 0.3)"라고 적는다.

## 확인

이 세션의 메인은 Fable이라 check와 찍기를 verifier에게 넘긴다. 이 절에는 명령과 기대 줄만 적는다. 이 컴퓨터는 메모리가 16GB라 예산을 300으로 둔다. `PARTIAL`이면 같은 명령을 다시 돌린다. 찍기(Godot 창)는 메인이 먼저 `tests\wait_turn.ps1 -Name artG06e -MaxWaitSec 0`을 백그라운드로 걸어 차례를 받아 넘기고, 끝나면(실패해도) `-Release`한다. `check.ps1`은 차례를 스스로 받는다.

- **V0**: 돌고 있는 `-Full`의 결과를 쓴다 — `CHECK: OK`, FAIL · DIFF 0.
- **C1(틀)**:
  - `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn artG06e -Budget 300` → `CHECK: OK`, FAIL 0, **DIFF 0**(새 칸이 비어 장이 모두 SAME), 요약의 tests 줄이 ALL PASS(`hit_art_tests`가 고른 묶음에 들어 T861 · T876 · T878이 돎 — 안 골렸으면 `-Full`로 다시).
  - 헤드리스 `powershell -ExecutionPolicy Bypass -File tests\run_feel_shots.ps1 -SkipImport -Group M` → `FEEL SHOTS OK 79`, `Parse Error` 0줄(`check.ps1`은 `feel_shots.gd`를 보지 않는다 — `tests/impact.psd1` 11행).
  - 창 `run_feel_shots.ps1 -SkipImport -Group M -Shots %TEMP%\bravi-G06h\shots\c1` → `FEEL SHOTS OK 79`. `docs\style\tools\shotdiff.ps1 -DirA %TEMP%\bravi-G06g\shots\r3 -DirB %TEMP%\bravi-G06h\shots\c1 -NoBox`(G06g r0b의 잡음 가림 `-Mask`를 같게) → 79장 모두 차이 0.
  - `git diff --stat a28c0fe5 -- scripts/ai scripts/commission scripts/duel/duel_core.gd scripts/duel/duel_record.gd scripts/duel/duel_rules.gd data/opponents data/attacks assets` → 빈 출력.
- **C1b(묶음 N)**: 헤드리스 `run_feel_shots.ps1 -SkipImport -Group N` → `FEEL SHOTS OK 6`, `Parse Error` 0줄. 기본 목록(묶음을 안 준 실행)의 장 수는 그대로다(N은 `-Group N`으로만 돈다). `FEEL SHOTS OK 6`은 `run_feel_shots.ps1`의 `$counts`에 `N = 6`이 있어야 선다(작업 1b).
- **C2(값)**:
  - `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn artG06e -Budget 300` → `CHECK: OK`, FAIL 0. **DIFF는 0을 기대한다**: check의 counter 걸음은 `counter,` · `overlap,` 글 줄만 견주고(그림은 `-Shots` 때만) 그 줄은 포즈와 무관하며, ui · opponent · pattern 찍기에는 열린 패리 순간이 없다(1회차 tech의 Grep). DIFF가 없다고 이상으로 보지 않는다. 그림으로 돌리면(`-Shots`) 바뀌는 장은 열린 패리 뒤 0.3초 장 둘이다 — `day-bartolo-parry`(G06 W7) · `day-agostino-parry`(`part_counter_shots.gd` 52행). 그 밖의 DIFF가 나오면 그 장을 찍는 자리를 읽어 열린 패리 뒤 0.59초 안인지 보고, 아니면 FAIL로 본다. 이벤트 골든 · 봇 통계 줄은 SAME이다.
  - 창 `-Group M -Shots %TEMP%\bravi-G06h\shots\c2` → `FEEL SHOTS OK 79`. `shotdiff` c1 ↔ c2: `parry` · `parry-slash` · `parry-cover` · `parry-shove` · `parry-disarm` · 스침 · 유효타 장은 차이 0(멈칫 장 같음 — 8481)이고, 차이는 `parry-0.3s` 열일곱뿐이다.
  - T876 (나) · (다), T878 (가) · (다)의 INFO 줄을 보고서에 옮긴다.
- **작업 3**: 창 `-Group N -Shots %TEMP%\bravi-G06h\shots\n1` → `FEEL SHOTS OK 6`, 띠 셋 · 넘김 셋(장 46 × 5 × 3과 HTML 셋). 눈 판정은 8486의 통과 줄.
- **끝**: `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn artG06e -Budget 300 -Full` → `CHECK: OK`, FAIL 0. DIFF는 C2의 줄과 같다(0을 기대 — 바탕 V0 대비). stats · storygold 줄은 SAME이다.
- 사용자가 창에서 볼 것(막지 않음 · 완료 기준이 아님): `play.ps1`로 1일차 바르톨로의 찌르기를 패리하고 → 반격. 판 G06h에 적는다.

## 커밋 묶음

| 묶음 | 고칠 파일 | 들어갈 때 |
|---|---|---|
| **C1** 틀 | `scripts/duel/hit_feel_data.gd` · `scripts/duel/opponent_view.gd` · `tests/hit_art_tests.gd` · `tests/feel_shots.gd`(M `parry_later` 시각 · 머리 주석) | 확인 절 C1을 넘은 뒤 |
| **C1b** 찍기 | `tests/feel_shots.gd`(묶음 N) · `tests/run_feel_shots.ps1`(`$counts`의 `N = 6` · 머리 주석) | 확인 절 C1b를 넘은 뒤 |
| **C2** 값 | `data/hit_feel.tres` | 확인 절 C2를 넘은 뒤. 8486 (i) · (ii) · (iii)으로 값을 바꾸면 같은 파일로 덧커밋 `C2b` |
| **C3** 문서 | `docs/DECISIONS.md` · `docs/BACKLOG.md` · `docs/HANDOFF_BOARDS.md` · `docs/rules/duel.md` · `docs/PROGRESS.md` · `docs/reports/G06h-parry-recoil-motion.md` · `docs/HANDOFF.md` · `docs/HANDOFF_HISTORY.md` | 끝 `-Full` 뒤. 계획 파일은 실행 중 바뀐 것이 있을 때만(버전을 올린다) |

그림 · `.import` · `*_art.tres` · MANIFEST · T185 해시는 어느 묶음에도 없다.

## 위험

- **W1 원칙 4 — 그림 창이 길어진다**: 기본 값에서 쳐내진 팔 그림이 0.225 → 0.365초 보인다. G06 W2(든 팔로 읽힘)에 더 오래 드러난다. 맞섬: 8485의 세 겹, 판의 물음 G06h-2(머묾을 줄이면 창이 함께 줄어든다).
- **W2 빈틈이 더 짧은 상대가 오면**: 지금은 가장 짧은 빈틈이 0.85초라 끝 T ≤ 0.70이다. 뒤에 `parried_recovery_bonus`가 작은 상대가 들어오면 T878 (가)가 FAIL로 알린다. 그때는 값을 줄이는 것이 먼저이고, 판정 값은 건드리지 않는다. 단 `hit_art_tests`는 `tests/impact.psd1`의 `hand-opponents` 규칙에 없어, 규칙 갈래가 `opponent_*.tres`의 `parried_recovery_bonus`만 바꾸면 T878 (가)는 `-Full`에서야 돈다 — "알릴 것"에 이 조건을 적는다(표는 이 계획에서 고치지 않는다 — 고치면 전부 돈다).
- **W3 밀친 패리(회수 0)**: `parry_shove`도 `PARRY_OPEN`이라 움직임이 걸린다(쳐내진 팔과 같음 — G06d 8396). 곧 대기 → 예비 동작이 오면 947-1이 움직임을 끊는다. 예비 동작의 장은 T878 (나)가 보듯 맞다. 끊긴 앞 장이 한 번 튀는 것은 지금(0.45초)도 있는 일이고, 그 창이 0.14초 길어진다. 판에 적는다.
- **W4 칼 칸이 거의 안 보인다**: 그림 창 안에서는 `sword_deg`가 안 보인다(근거). 튕김 · 흔들림의 칼 칸은 09와 창 뒤의 꼬리에만 보인다. 판정자가 "칼은 그대로"라 적어도 흠으로 보지 않는다.
- **W5 띠 장은 움직임이 아니다**: 눈 판정은 칸의 차례를 읽을 뿐이다. 넘김 장은 떨림 없이 첫 장을 130ms 붙들어 흉내 낸 것이다. 손맛은 사용자가 창에서 본다(막지 않음).
- **W6 합칠 때**: `opponent_view.gd`의 `_hit_weight` · 566행 둘레, `hit_feel.tres`, `day-bartolo-parry`의 기준 장(아래 "알릴 것").
- **W7 내 칼이 닿는 화면 자리**: 흔들림이 몸을 기울여 `contact_point`(손 · 부위 노드의 자리)가 몇 px 움직인다. 판정은 조준 칸이라 그대로이고, 내 칼이 그 자리를 쫓을 뿐이다. T213(판정 뒤 첫 장의 칼끝 ≤ 6px)은 C2의 check가 본다.
- **W8 곧바로 반격하면 쳐내진 꼴이 한 장 만에 끊긴다**(1회차 tech 제안): 찌르기 준비는 0.2초(`rapier.tres` 8행)이고 멈칫 중에 누르면 곧바로 나가서, t ≈ 0.2에 스침이 들어와 `_hit_delta`를 덮는 일이 흔하다. 쳐내진 포즈의 무게가 지금은 0.31에서, 기본 값에서는 0.75에서 한 장 만에 0으로 끊기고 쳐내진 팔 그림도 같은 장에서 사라진다. 맞섬: 넘김 장의 다섯째 줄 "기본 + 0.20초 반격"(8486)으로 판에서 사용자가 본다. 이 계획에서 이음매를 고치지는 않는다(맞은 포즈로의 넘어감을 바꾸면 G06의 판정한 장이 바뀐다) — 걸린다는 답이 오면 G06h2.

## 사용자 결정 필요

- **검토 전에 물을 것**: 없음.
- **막지 않는 판 G06h**(끝에 띄운다. 기본은 각 물음의 첫 갈래 = 넣은 그대로):
  - **G06h-1 세기** — 기본 / 약 / 강 / 지금(움직임 없음). 답이 후보 하나면 `hit_feel.tres`의 값만 바뀐다(8484 표 — 메인이 바로 고칠 수 있는 데이터 한 파일, check 한 번).
  - **G06h-2 머묾**(그림 창의 길이가 함께 움직인다) — 그대로 0.08 / 짧게 0.04(창 0.325초) / 길게 0.12(창 0.405초). 판 G06-1의 "길이 0.225초" 물음과 같이 본다.
  - **G06h-3 몸의 흔들림** — 있음 / 없음(`parried_sway`를 비움).
  - **G06h-4 상대별 값**(무거운 상대는 덜 흔들림 등) — 없음 / 있음 → G06h2(상대별 배율 칸 하나, 8487).
  - **G06h-5 09 멧돼지** — 같게 / 빼기 → G06h2(같은 칸으로 0).
  - **G06h-6 휩쓸기 · 뛰어들기를 읽어 연 끝에도** — 아니오 / 예 → 조건 한 줄(8488).
  - G06g-5 · G06g-9는 G06g 판에 그대로 열려 있다. "G06h에서"로 답이 오면 G06h2의 그림 작업으로 간다(8489).

## 뼈대 세션 · 규칙 갈래에 알릴 것

- `scripts/duel/opponent_view.gd`: 176행 아래 변수 하나, `_hit_weight`의 `k` · `w` 두 줄 → 네 줄, `update_view`의 `shown_pose` 아래 두 줄(+7 −2 안팎). 규칙 갈래가 `_hit_weight` · `update_view` 566행 둘레를 고쳤으면 합칠 때 이 자리를 본다.
- `scripts/duel/hit_feel_data.gd`: 칸 다섯 · 함수 다섯이 새로 생긴다. `data/hit_feel.tres`: 하위 리소스 둘 · 스칼라 셋, `load_steps` 16.
- 판정 · 뇌 · 코어 · 공격 데이터는 0줄이다. 이벤트 골든 · 봇 통계는 그대로다.
- 찍기의 기준 장: 열린 패리 뒤 0.59초 안의 장(`day-bartolo-parry` · `day-agostino-parry` — 둘 다 0.3초 장)의 **그림**이 이 가지에서 바뀐다. check는 그 걸음의 글 줄만 견주어 DIFF로 나오지 않는다 — `-Shots`로 찍은 그림을 견줄 때 달라 보이면 이 계획의 몫이다.
- 테스트 번호 T876 · T878(그림 갈래 몫 T862~T879 안), 찍기 묶음 이름 N(기본 목록 밖).
- 열린 패리 뒤의 움직임이 0.59초까지 이어진다(빈틈 0.85초 안). 규칙 갈래가 빈틈의 길이(`parried_recovery_bonus`)나 열린 패리의 순간(`HitFeel.moment_of`)을 바꾸면 T878 (가)가 알린다 — 단 `opponent_*.tres`만 바꾼 diff에서는 `hit_art_tests`가 골리지 않아(`tests/impact.psd1`의 `hand-opponents` 규칙에 없음) `-Full`에서야 돈다(위험 W2). 그 값을 줄이는 계획은 `-Tests hit_art_tests`를 한 번 더 돌린다.
