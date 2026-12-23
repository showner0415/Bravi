# 계획 120d2 — 페루초의 놀라움: `draper_gown`의 한 갈래 사본 `draper_gown_s1_paid`

- 계획 번호: 120d2(120d의 덧계획) · 버전 **v1** · 2026-12-23
- 개발 단계: 6단계 뒤 메인 스토리 묶음(진행 중 ①). 097 로드맵 안이라 단계를 넘지 않는다. 메인이 대신 고르는 묶음.
- 작업 폴더 **`C:\godot\bravi-story120d`**, 가지 `story-120d`, 끝 커밋 `51d7ee18`(120d C3), 작업 나무 깨끗. `C:\godot\bravi`가 아니다(Codex 계획 127이 판정 코드를 커밋 없이 고치는 중). 차례 이름 `story120d`. 믿는 바탕: `check -Long` `CHECK: OK` k1-a0cc054(C2 트리 — C3은 문서뿐). V0은 따로 재지 않는다.
- 번호: 결정 **3158~3164**, 새 테스트 ID 0(다음 빈 번호 **T479** 그대로 — T476~T478은 Codex 계획 125). 의뢰 트리 251 → **252**, T490 `ROW_COUNT` 404 → **406**, `R08F_SWAPPED` 17 → **18**. `ONE_OFFS` 52 · 상대 18 · UI 202 · 장 10 · 일정 `load_steps` 427 · 테스트 수(fast 473)는 그대로.
- 근거:
  - `docs/plans/120d-act2-late-tiers-b4.md` 3150(놀라움의 꼴 · 넘긴 범위 · 물음 둘) · 3146(12의 궤적 `widow_1` 185 → 7단 186일차) · W1 · W10 · 덧계획 줄. 보고서 `docs/reports/120d-act2-late-tiers-b4.md`(걷기 여섯 손 모두 185 `widow_1` → 187 `draper_gown`).
  - 노트 `docs/story/characters.md` 473행(ferruccio 놀라움 〔노트만 → 120d2〕), BACKLOG 096e2-2 · 120-1.
  - 코드에서 확인한 제약(아래 "물음의 답"의 출처): `scripts/economy/day_state.gd` 50 · 883행, `scripts/economy/tale_line.gd` `on_decline`(133행), `tests/character_tests.gd` `t426_recurring`(1114~) · `bundle_problems`(831) · `placement_problems`(894) · `flag_sources`(950) · `line_problems`(809) · `_condition_sig`(764), `tests/week2_frame_tests.gd` `_flag_sets`(720 · 776~791) · `_tail_breadth_errors`(1693 · 1741~1780) · `_step_start`(1820), `tests/chain_tests.gd` `_chain_errors` ②(730~734) · `_data_errors` ②(390~397), `tests/swap_tests.gd` T526 ①(107~116).

## 목표와 범위

185일차 과부의 판 첫째(`widow_1`)를 맡은 손이 `knot.town_gown`을 가졌으면, 187일차부터 꼬리의 `draper_gown` 자리에 **같은 판 사본 `draper_gown_s1_paid`**가 선다 — 첫 문단이 "학위 날을 기다리지 않고 남은 가운 값을 제 발로 치르고 갔소"(놀라움) · 7단 귀띔 · 버릇 귀띔, 차례(칼 든 팔 스침 → 칼 든 손 유효타) × 12 페루초는 S0과 같다. `widow_1`을 거절한 손 · `knot.town_gown`이 없는 손에게는 지금 그대로다.

확인할 결과: ① T426이 새 묶음(문 `chain.widow.1`)을 받아들이고 그 어김을 잡는다 ② 날 목록 검사(T409 · T456~T467 · T429)가 사본을 S0 자리의 같은 판으로 본다 ③ 사연이 T117/T349 · T572 · T514 · T526 · T601 · T609를 지난다 ④ 500일 걷기 골든이 187일차부터 판 이름 한 칸만 바뀐다 ⑤ `scripts/` · 상대 데이터 · 판정 값 0줄.

범위 밖: 소식 · 새 이야기 · 한 번뿐인 판 0, `usurer_exam`(13 쪽 W1)은 그대로, 봇 다시 재기 0(판정 · 상대 데이터가 안 바뀐다 — 사본은 `draper_gown`과 같은 판), 가지 합침(`story-120d` → `story-120`, 127 · 126과의 차례 — 사용자 결정, 아래 알림).

## 물음의 답(3150 ① ② — 코드에서 확인)

- **① `done_flag`가 연계 첫 판의 표시 `chain.widow.1`이어도 `RECURRING_STEPS` 검사가 서는가 — 선다. 다만 테스트의 틀 세 군데와 `widow_1` 한마디 둘이 걸린다(3160 · 3161).**
  - 서는 것: T426 `bundle_problems` 한 갈래 꼴(`failed ""` · done = kept_flag)은 표시의 이름을 가리지 않는다. S0의 문 `knot.town_gown`은 `NEW_FACES` opponent_12의 gate라 [①] 문 검사를 지난다. `flag_sources`는 `sets_flags`에 `chain.widow.1`이 있는 `widow_1`을 찾는다. [⑤ 다] `done_from_day`는 "그 표시를 남기는 이야기의 from_day" = `data/tales/widow_1.tres` from_day **185**와 같아야 한다. `chain_tests` `_same_duel_base`는 `same_duel_kept`로 사본을 S0과 한 단위로 묶고, `stage6_tests` T198은 같은 판 사본을 뺀다.
  - 걸리는 것(이대로 두면 FAIL):
    - (가) T426 ④ `same_problems`의 `_conditions_sig`가 조건의 칸을 `str()`로 찍어 `SequenceCondition.steps`(하위 자원 배열)가 인스턴스 번호(`<Resource#…>`)로 찍힌다 — 다른 파일의 같은 차례 조건이 늘 "다르다". 지금까지 되풀이 · 문 자리 사본에 차례 조건이 없어 드러나지 않았다.
    - (나) T426 ③이 표시를 남기는 판(`widow_1`)에 `line_problems`(정산 한마디 `SETTLE_MAX` 56)를 건다. 120d가 쓴 `widow_1` 해냄 65자 · 못 해냄 57자가 넘는다(120d 3156은 그 파일이 56 표에 없어 "그 파일의 가장 긴 한마디 이하"로 골랐다).
    - (다) T409 ⑤(`_tail_breadth_errors` 1766~1774)는 `RECURRING_STEPS`에 든 판을 `done_from_day`부터만 머리 날 목록에 기대한다. `draper_gown`은 지금 "일정 밖 판의 문 자리"로 문 날(55)부터 기대되는데, 표에 들면 185부터로 바뀌어 145~184일차 머리 날 파일 열둘(`draper_gown`이 든)이 깨진다.
  - 고르지 않은 갈래: `widow_1`에 새 표시를 더하기 — `chain_tests` `_chain_errors` ②가 연계 판의 `sets_flags`를 끝 표시 하나(`_only_flag`)로 묶고 T403 ②도 끝 표시를 하나로 센다. 한 번뿐인 판 + `excluded_flags` — 되풀이 판의 "셈을 미루오"와 어긋나는 3150의 까닭이 그대로 남는다.
- **② 그 표시는 받은 판에만 서는가 — 그렇다.** `sets_flags`는 맡아 정산할 때만 남는다(`day_state.gd` 883행 — 결과와 상관없이). 돌려보내면 `tale_line.gd` `on_decline`이 `tale_later.*` · `tale_closed.*`만 남긴다(연계 판은 `decline_returns 0` — `_chain_errors` ②). 거절한 손은 S0 그대로다(과부의 판을 함께 치른 손만 놀라움을 본다).
- **문 날**: 남긴 표시는 다음 날 아침부터 손님 목록을 거른다(`day_state.gd` 50행 — 결정 752). 그래서 사본은 빨라야 186일차에 설 수 있고, 186은 `tail_d4`라 `draper_gown`이 없다 — 실제 첫 자리는 **187**(`day_187` · `tail_d5`). 12의 7단은 186일차부터라 사본을 보는 모든 손에게 7단 귀띔이 참이다. 늦게 `widow_1`을 맡은 손(못 만나 다시 선 판)도 그 다음 날부터라 참. **문 날은 밀지 않는다** — 표의 `done_from_day` 185는 T426 ⑤ 다가 `widow_1`의 from_day와 묶는 값이다.

## 설계 결정

3158. **꼴 — 한 갈래 되풀이 사본, 문은 `chain.widow.1` 그대로**(대신 고름 — 3150을 잇는다): 위 "물음의 답". `tests/story_tables.gd` `RECURRING_STEPS` 끝(166행 `milliner_hold` 줄 뒤 · 167행 `]` 앞)에:
```
	{"base": "res://data/commissions/variants/draper_gown.tres", "kept": "res://data/commissions/variants/draper_gown_s1_paid.tres", "failed": "",
		"done_flag": "chain.widow.1", "kept_flag": "chain.widow.1", "same_duel_kept": true, "same_duel_failed": false, "done_from_day": 185, "decision": 3158},  # 120d2 — 문이 연계 첫 판의 표시(3150)
```
- 142행 주석 끝에 " 120d2(3158): done_flag는 연계 첫 판의 끝 표시여도 된다(그 판의 from_day가 done_from_day)."
- `data/commissions/variants/draper_gown.tres` 43행 `requires_flags` 뒤에 한 줄 `excluded_flags = PackedStringArray("chain.widow.1")`.
- 되돌리기: 쉽다 — 표 한 줄 · 사본 파일 · S0 한 줄 · 날 파일의 한 칸.

3159. **사본의 글**(정본 — 아라비아 숫자 · 큰따옴표 · 조건 이름 없음, 에밀리오 하오체):
- 사연(`dialogue`) — 둘째 문단은 S0의 것을 글자까지 그대로(T514 ③ · T572의 차례 낱말 "소매 · 손등 · 먼저 · 그다음"과 금하는 낱말, `PRESERVED` "얼굴은 두시오"가 거기 있다). 첫 문단만 새로:

| 문장 | 글 | `length()` 셈 |
|---|---|---|
| ① 놀라움 | 대학의 페루초가 학위 날을 기다리지 않고 남은 가운 값을 제 발로 치르고 갔소. | 44 |
| ② 판이 서는 까닭 | 결투장은 적힌 날대로 치르겠다오. | 18 |
| ③ 7단 귀띔 | 요즘은 칼도 처음 연 줄부터 닫는다 하오. | 23 |
| ④ 버릇 귀띔(S0 그대로) | 그 학생은 칼 든 손을 두 번 스치면 교본 첫 장으로 돌아가 허리께를 왼쪽 오른쪽으로 베오. | 51 |
| 첫 문단(사이 빈칸 셋) | | 139 |
| 둘째 문단(S0 그대로) | 먼저 가운 소매를 스쳐 두고, 그다음 학칙을 들이대며 내 장부에 서명한 그 손등에 한 줄이면 족하오. 소매보다 먼저 손등엔 칼끝도 대지 마시오. 그 학생이 휘청여 무너진 뒤에 그으시오. 다음 장날에도 가운 감을 사 갈 학생들이니 얼굴은 두시오. | 136 |
| 사연 전체(줄바꿈 하나) | | **276**(≤ 280 · 문단 둘 — T349) |

  - ③은 taddeo_tent의 "먼저 연 줄"을 **"처음 연 줄"**로 바꾼다 — 이 판은 차례라 "먼저"가 조건 낱말이고(119c R4 · 120c 3143의 규칙: 새 문장에 그 판의 조건 · 버릇 · 고유 검술 낱말을 쓰지 않는다), "처음 연 줄"이 송곳의 자리(3147)와도 맞는다. ①~③에 "손 · 팔 · 소매 · 손등 · 먼저 · 그다음 · 스치 · 교본 · 첫 장 · 송곳 · 가림 · 크게 휘두"가 없다. 버릇 귀띔 문장(④ — "첫 장")은 첫 문단 끝 그대로(T349 · T572의 귀띔 문장 빼기).
  - 되풀이 판이라 첫 문단은 지난 일("치르고 갔소")과 학생의 버릇 같은 다짐("적힌 날대로")으로 쓴다 — 같은 손에게 다시 서도 참이다. 놀라움(값을 먼저 치름)과 성격(적힌 날을 지킴)이 한 문단에서 맞선다.
- 한마디(모두 `SETTLE_MAX` 56 안 — 이 사본은 T426 ⑦이 잰다):

| 칸 | 글 | 셈 |
|---|---|---|
| `success_line` | 손등에 줄이 났다 하오. 학위 날 전에 다 받았으니 이 장부는 닫겠소. | 39 |
| `partial_line` | 손등에 긋긴 했는데 부탁한 대로는 아니었소. 장부는 닫혔어도 그만큼 깎겠소. | 42 |
| `fail_line` | 교본만 한 번 더 펴 보이고 갔소. 이래서는 보수가 없소. | 32 |
| `decline_line` | 그렇소? 값은 받았으니 결투장은 학생에게 돌려주리다. | 29 |

  - 흥정 대답은 S0처럼 비운다(`haggle_min_stars 3`은 S0과 같게 — T426 ④가 견준다).
- `PRESERVED`에 사본 줄: `"draper_gown_s1_paid": ["교본 첫 장", "얼굴은 두시오", "제 발로 치르고 갔소"]`(노트가 인용하는 글).
- 되돌리기: 쉽다.

3160. **`widow_1` 한마디 둘을 56자 안으로**(대신 고름 — 3161이 아니라 글을 고치는 까닭: T426 ③의 "표시를 남기는 판의 한마디는 56 안"은 다른 되풀이 묶음의 원천 판(`dojo_4` 등)이 다 지키는 규칙이다. 원천에서만 빼는 예외를 테스트에 두지 않는다):

| 칸 | 지금(120d) | 새 글 | 셈 |
|---|---|---|---|
| `success_line`(32행) | 판은 없던 걸로 적혔어요. 도제 손가락 열 개도, 문의 글도 그대로예요. 학생은 셈도 칼도 먼저 연 것부터 닫겠대요.(65) | 판은 없던 걸로, 도제 손가락도 문의 글도 그대로예요. 학생은 셈도 칼도 먼저 연 것부터 닫겠대요. | 55 |
| `fail_line`(34행) | 판이 섰고, 결투장은 장부에 남았대요. 그 학생은 셈도 칼도 먼저 연 것부터 닫겠대요. 값은 못 드려요.(57) | 판이 섰고 결투장도 장부에 남았대요. 학생은 셈도 칼도 먼저 연 것부터 닫겠대요. 값은 못 드려요. | 55 |

- `partial_line`(49자) · 사연 · 거절 · 흥정은 그대로. 7단의 까닭 구절 "셈도 칼도 먼저 연 것부터 닫겠대요"(120d 3149 · `HANDOFF_BOARDS` ④가 인용)와 "손가락"(120d v1.1 design 권고의 따뜻한 한 박)은 남는다. 빠지는 것은 "적혔어요"와 "열 개"뿐.
- 줄일 꼴(`length()`가 56을 넘으면): 해냄 "판은 없던 걸로 적혔고, 도제 손가락도 그대로예요. 학생은 셈도 칼도 먼저 연 것부터 닫겠대요."(53), 못 해냄 "결투장은 장부에 남았대요. 학생은 셈도 칼도 먼저 연 것부터 닫겠대요. 값은 못 드려요."(48).
- 인용 Grep(120d가 이미 함): 옛 구절 "손가락 열 개" · "장부에 남았대요" · "그 학생은 셈도"를 노트 · 다른 판 · 테스트가 이어받지 않는다(`docs/story/` · `tests/` · `data/`에서 widow_1 자신 밖 0). 구현자가 고친 뒤 한 번 더 Grep.
- 되돌리기: 쉽다 — 두 줄.

3161. **테스트의 틀 넷 — 되풀이 표에 든 문 자리 S0과 차례 조건 사본을 받는다**(대신 고름. 판정 · 데이터 규칙은 그대로, 검사가 새 꼴을 잘못 읽는 곳만):
- ⓐ `tests/character_tests.gd` `_condition_sig`(764~771행) — 칸 값을 `str()` 대신 새 함수 `_sig_value`로 찍는다(하위 자원은 제 칸으로 펼침). 바로 아래(772행 뒤)에:
```
## 칸 값의 서명: 하위 자원(차례의 단계 등)은 인스턴스 번호가 아니라 제 칸으로 펼친다(120d2 3161 — 다른 파일의 같은 판 사본이 같게).
func _sig_value(value: Variant) -> String:
	if value is Resource and (value as Resource).get_script() != null:
		return "{" + _condition_sig(value as Resource) + "}"
	if value is Array:
		var items := PackedStringArray()
		for item in value:
			items.append(_sig_value(item))
		return "[" + ", ".join(items) + "]"
	return str(value)
```
  770행의 `str(condition.get(String(prop["name"])))` → `_sig_value(condition.get(String(prop["name"])))`. 차례 조건이 없는 지금의 묶음은 서명이 같은 꼴로 견줘져 결과가 같다.
  - 어김 단언 하나(T426, 1253행 `# ⑧ 문 자리(결정 2271).` 바로 앞에). 불러온 자원은 고치지 않는다 — 메모리 조건을 새로 짓는다:
```
	# 어김(120d2 3161): 단계가 같은 새 차례 조건은 같다고 보고, 첫 단계 부위만 다르면 잡는다.
	for step: Dictionary in Tables.RECURRING_STEPS:
		var seq_base := load(String(step["base"])) as Commission
		if seq_base == null or not bool(step["same_duel_kept"]) or seq_base.conditions.size() != 1 or not (seq_base.conditions[0] is SequenceCondition):
			continue
		var bent := SequenceCondition.new()
		for src: SequenceStep in (seq_base.conditions[0] as SequenceCondition).steps:
			var made := SequenceStep.new()
			made.part = src.part
			made.need_hit = src.need_hit
			bent.steps.append(made)
		var bent_copy := (load(String(step["kept"])) as Commission).duplicate() as Commission
		var bent_conds: Array[CommissionCondition] = [bent]
		bent_copy.conditions = bent_conds
		_expect(errs, not _has(same_problems(seq_base, bent_copy, true, "표본"), "conditions"), "[어김 ④ 차례] 단계가 같은 새 조건을 다르다고 본다")
		bent.steps[0].part = bent.steps[bent.steps.size() - 1].part
		_expect(errs, _has(same_problems(seq_base, bent_copy, true, "표본"), "conditions"), "[어김 ④ 차례] 첫 단계 부위가 다른 사본을 못 잡는다")
		break
```
  (`_has(list, needle)`은 이 파일의 문자열 포함 도우미 — 구현자가 이름 · 꼴을 확인. `SequenceStep` · `SequenceCondition` · `CommissionCondition`은 class_name — 아니면 preload.)
- ⓑ `tests/week2_frame_tests.gd` T409 ⑤ — 1769행 `if step.is_empty() and not door_slot.is_empty():` → `if not door_slot.is_empty() and (step.is_empty() or c.resource_path == String(step["base"])):`, 1770행 주석 → `# 일정 밖 판(DOOR_SLOTS의 step_base, 결정 2560)과 되풀이 묶음에 든 문 자리 S0(120d2 3161)은 그 문을 남기는 이야기의 from_day + 1부터 선다.` S0은 문만 요구하니 문 날부터가 맞다. 사본(`kept`)은 `step["base"]`가 아니라 그대로 `done_from_day`부터.
- ⓒ 같은 파일 `_step_start`(1819~1822행 — T409 ④가 끝 단을 보기 시작하는 날)를:
```
## T409 ④가 끝 단을 보기 시작하는 날: 묶음에 든 판은 done_from_day(−1이면 15), 아니면 15. 문 자리 S0은 문이 서는 날부터(120d2 3161).
func _step_start(c: Commission) -> int:
	var step := _step_of(c)
	if step.is_empty():
		return 15
	var slot := _door_slot_of(c)
	if not slot.is_empty() and c.resource_path == String(step["base"]):
		return maxi(15, _door_day(String(slot["gate"])))
	return maxi(15, int(step["done_from_day"]))
```
  (안 고치면 `draper_gown`의 83~184일차 끝 단 검사가 조용히 빠진다.)
- ⓓ 같은 파일 `_flag_sets`(778행) — `if _is_recurring_base(String(slot["step_base"])):` → `if _recurring_stands(String(slot["step_base"]), day):`, 그리고 `_is_recurring_base`(821~825행) 뒤에:
```
## 문 자리의 step_base가 되풀이 묶음의 S0이고 그 묶음이 그날 서는가(120d2 3161 — 서기 전 날은 그 문을 일정 밖 판의 문으로 센다).
func _recurring_stands(path: String, day: int) -> bool:
	for step: Dictionary in Tables.RECURRING_STEPS:
		if String(step["base"]) == path:
			return _step_stands(step, day)
	return false
```
  (안 고치면 `knot.town_gown`만 선 손의 갈래가 55~184일차 창의 검사에서 빠진다. 185일차 뒤와 −1은 묶음 쪽 길이 문 갈래를 더한다. `_is_recurring_base`는 다른 곳이 안 쓰면 남겨 둔다.)
- clara_mask(문 자리 S0이면서 되풀이 묶음 — done_from_day 34, 문 `knot.carnival`의 날 31)에 닿는 몫: ⓑ ⓒ ⓓ가 31~33일차를 새로 볼 수 있으나, 그 날들은 `tail_3~5`라 clara_mask가 없고 `_flag_sets`를 31~33으로 부르는 검사도 없다 — 바뀜 0으로 본다. 새 실패가 clara에서 나오면 멈추고 보고.
- 되돌리기: 쉽다 — 네 군데.

3162. **놓임 — 꼬리 여섯 · 날 파일 아홉**(T426 ⑤ 가 · 나: 모든 꼬리 판과 `done_from_day` 이상의 머리 날에서 S0 바로 뒤에 사본):
- 꼬리(날 −1 — 넘김 120d 3150의 "tail_d2 · tail_d5"보다 넓다. ⑤ 가는 꼬리를 날과 상관없이 본다): `data/days/tail_b1.tres` · `tail_b6.tres` · `tail_c1.tres` · `tail_c6.tres` · `tail_d2.tres` · `tail_d5.tres`. b · c 창(79~138일차)에는 `chain.widow.1`이 있을 수 없어 사본이 서지 않는다(T409 ⑤의 머리 날 기대에서도 빠진다 — 머리 날 83 · 85 · 90 · 111 · 118 · 125 · 145~184는 **고치지 않는다**).
- 머리 날(185 이상 · `draper_gown`이 든 것): `data/days/day_187.tres` · `day_191` · `day_198` · `day_201` · `day_205` · `day_208` · `day_212` · `day_215` · `day_219`. (Grep 확인: `draper_gown.tres`가 든 날 파일 가운데 185 이상은 이 아홉뿐, `first_blood_pre_gown`도 같은 집합.)
- 파일마다 같은 세 군데: ① 머리 줄 `load_steps=N` → N+1 ② `draper_gown.tres`의 `[ext_resource …]` 줄 바로 뒤에 `[ext_resource type="Resource" path="res://data/commissions/variants/draper_gown_s1_paid.tres" id="gown_paid"]` ③ `commissions = …` 배열에서 draper_gown의 `ExtResource("…")`(id는 파일마다 `4_draper_gown` 또는 `97_draper_gown`) 바로 뒤에 `, ExtResource("gown_paid")`. 다른 칸 · 차례는 그대로.
- T409 ①(꼬리마다 접은 의뢰 6) · ②는 `_folded_copies`가 kept를 접어 그대로, T409 ⑤의 머리 날 187 등은 꼬리와 같은 차례로 사본이 들어 맞는다(의뢰인이 S0과 같아 의뢰인을 나누는 머리 날에서는 둘이 함께 빠진다). T429 앞 셋 · T409 ③ ⑥은 사본이 S0 뒤에 끼어 앞 셋에 새로 드는 상대가 12뿐이라 닿지 않는다.
- 되돌리기: 쉽다.

3163. **표 · 셈**(한 줄씩):
- `tests/swap_tests.gd`: `PLANNED_SWAPS`에 `"draper_gown_s1_paid": {"kind": "seq", "steps": [[PART.SWORD_ARM, false], [PART.SWORD_HAND, true]]},`(18행 draper_gown 줄 뒤), `R08F_SWAPPED`(37행) 끝에 `"draper_gown_s1_paid"`, `PRESERVED`(42행 뒤)에 3159의 줄, 36행 주석 끝에 " 120d2의 draper_gown_s1_paid(3158 — 같은 판 사본)가 열여덟." T526 ①(차례 조건이 든 판은 표에 있어야 함) 때문이다. T527은 판 하나를 더 띄운다.
- `tests/counter_art_tests.gd` 68행 끝에 `"draper_gown_s1_paid.tres": "emilio.png",  # 120d2(3158)`. `tests/stage_tests.gd` 77행 끝에 `"draper_gown_s1_paid.tres": "court.tres",  # 120d2(3158)`. `tests/second_opponent_tests.gd` 180행 목록 끝에 `"draper_gown_s1_paid.tres"`.
- `tests/score_script_tests.gd`: 19행 `ROW_COUNT := 404` → `406`, 543행(draper_gown "거꾸로" 줄) 뒤에 주석 `# 120d2의 같은 판 사본(3158): draper_gown_s1_paid는 draper_gown 두 줄의 사건 · 띠를 경로만 바꿔 쓴다.`과 540~543행 두 줄의 사본(경로만 `draper_gown_s1_paid.tres`).
- 의뢰 트리의 수 251 → 252: `tests/provoke_tests.gd` 330행 · `tests/sequence_tests.gd` 194행 · `tests/timed_tests.gd` 240행(숫자와 메시지의 "기대 251" 둘 다).
- 되돌리기: 쉽다.

3164. **골든 · 확인 · 문서 · 커밋**(120d 3153 · 3155의 꼴):
- 골든: `tests/golden/story_walk_500.txt` 하나만 다시 쓴다. 바뀔 줄의 예상 — 늘 해냄 손은 185 `widow_1`을 맡고 `knot.town_gown`이 있어(120d 보고서의 손 표), 187일차부터 `walk,` 줄의 판 칸 `draper_gown/opponent_12/7` → `draper_gown_s1_paid/opponent_12/7`(보수 · 팁 · 평판이 같아 돈 · 평판 · 싸운 수 · flags 칸은 그대로), 같은 날들의 `digest,` 줄. 186일차까지는 0줄. 100일 셋 · OLD14 셋 · 이벤트 골든은 그대로(사본은 186일차 앞에 설 수 없고, 이벤트 골든은 상대 · 판정만 본다). `walkratio2` · `walkgap2`(창별 늘 해냄 몫)는 그대로 — `story_walk.gd` 312행의 "made"는 이야기 판만 세고 사본은 이야기가 아니다.
- 확인은 메인이 verifier에게 한 명령씩 넘긴다(이 세션의 메인은 테스트를 돌리지 않는다). playtester 0. 봇 0.
- 커밋 셋: C1 데이터 · 테스트 · 노트 → C2 골든 → C3 문서. C3 앞에 `-Full -Long` OK. 그 뒤 HANDOFF 커밋과 `/clear`(다음 계획의 번호는 사용자 답에 따른다 — BACKLOG 120c-5).
- 되돌리기: 쉽다 — 커밋 셋.

## 작업 목록

### 작업 0 — 바탕(메인, Godot 없음)

- ⓐ `git -C C:\godot\bravi-story120d log -1 --format=%h` = `51d7ee1`, `git -C C:\godot\bravi-story120d status --short` 빔.
- ⓑ 겹침: `git -C C:\godot\bravi-story120d fetch` 뒤 `git -C C:\godot\bravi-story120d diff --stat HEAD...main -- data/commissions/variants/draper_gown.tres data/commissions/chains/widow_1.tres data/days tests/story_tables.gd tests/character_tests.gd tests/week2_frame_tests.gd tests/swap_tests.gd tests/score_script_tests.gd tests/provoke_tests.gd tests/sequence_tests.gd tests/timed_tests.gd tests/counter_art_tests.gd tests/stage_tests.gd tests/second_opponent_tests.gd`. 데이터 파일이 나오면 멈춘다. 테스트 파일만이면 줄 범위를 보고에 적고 잇는다(규칙 갈래 파일 — 아래 알림).
- ⓒ 골든 사본: `tests/golden/`의 `story_walk_100.txt` · `tale_walk_100.txt` · `tale_walk_100_nostory.txt` · `story_walk_500.txt` 넷을 스크래치패드의 새 폴더 `before\`로 복사(`golden_day_diff.ps1 -Before`는 넷이 다 있어야 한다).
- ⓓ "규칙 갈래에 알릴 파일"을 이 폴더 `docs/HANDOFF.md`의 규칙 갈래 알림 줄로(작업 전에).
- 완료 확인: ⓐ ⓑ 출력 한 줄씩이 보고에, `before\`에 파일 넷.

### C1 — 데이터 · 테스트 · 노트(구현자 — Sonnet. 고칠 파일 · 줄은 아래, Edit로 작게 나눠, 다른 줄은 건드리지 않음)

- C1a 노트 `docs/story/characters.md`(데이터보다 먼저. 백틱에는 있는 경로 · 플래그만 — 14행 꼴):
  - ferruccio 놀라움(473행) — 〔노트만 → 120d2〕와 그 뒤 꼬리글("096e2가 R08f 뒤로 미뤘다 … 짓기는 120d2(3150).")을 다음으로 바꾼다: `판은 `data/commissions/variants/draper_gown_s1_paid.tres`(꼬리에서 `draper_gown` 바로 뒤 — 문은 knot.town_gown과 과부의 판 첫째의 표시, 그 판을 맡은 손만, 실제 첫 자리 187일차): 첫 문단 "학위 날을 기다리지 않고 남은 가운 값을 제 발로 치르고 갔소" · "결투장은 적힌 날대로 치르겠다오", 해냄 한마디 "학위 날 전에 다 받았으니 이 장부는 닫겠소" — 결과와 상관없이 값은 이미 치렀다(120d2 3158). 학생의 다짐은 185일차 `data/commissions/chains/widow_1.tres` 정산 한마디 '셈도 칼도 먼저 연 것부터 닫겠다'가 먼저 비춘다. 〔판〕` (복선 문장은 그대로 앞에 둔다.)
  - ferruccio 나오는 판(475행) 끝에 ` · `data/commissions/variants/draper_gown_s1_paid.tres`(187일차부터 — 상대, 놀라움)`.
  - emilio S2(155행) 끝 "〔판〕" 앞에 ` 185일차 ㉧ 과부의 판 첫째를 맡은 손에게는 187일차부터 꼬리의 페루초 판 자리에 같은 판 사본 `data/commissions/variants/draper_gown_s1_paid.tres`가 선다 — 학생이 학위 날 전에 남은 가운 값을 치르고 갔고, 그는 그 장부를 닫는다(120d2 3158).`
  - emilio 나오는 판(159행) — `draper_gown.tres` 뒤에 ` · `data/commissions/variants/draper_gown_s1_paid.tres``.
- C1b 데이터:
  - ① 새 파일 `data/commissions/variants/draper_gown_s1_paid.tres` — `draper_gown.tres`(1~43행)의 사본에서 다른 것은 `dialogue`(3159 — 첫 문단과 둘째 문단 사이는 S0처럼 따옴표 안의 실제 줄바꿈 하나) · `success_line` · `decline_line` · `fail_line` · `partial_line`(3159 표)과 끝 줄 `requires_flags = PackedStringArray("chain.widow.1", "knot.town_gown")`뿐. `excluded_flags` · `sets_flags` · `success_flags` · 흥정 대답 없음. 머리 줄 `load_steps=11` · ext_resource 일곱(uid 둘 포함) · sub_resource 셋 · 의뢰인 · 그림 · 상대 · 무대 · 자세 7 · 3 · 보수 35 · 팁 15 · `reputation_effect` · `haggle_min_stars 3`은 글자까지 같게.
  - ② `data/commissions/variants/draper_gown.tres` — 3158의 한 줄.
  - ③ `data/commissions/chains/widow_1.tres` 32 · 34행 — 3160.
  - ④ 날 파일 열다섯 — 3162.
- C1c 테스트 — 3158(`story_tables.gd`) · 3161(`character_tests.gd` · `week2_frame_tests.gd`) · 3163(`swap_tests.gd` · `counter_art_tests.gd` · `stage_tests.gd` · `second_opponent_tests.gd` · `score_script_tests.gd` · `provoke_tests.gd` · `sequence_tests.gd` · `timed_tests.gd`). `scripts/` · `data/opponents/` 0줄.
- 구현자 보고: 사본 `dialogue.length()`(기대 276)와 첫 문단 길이(139), 한마디 넷과 `widow_1` 두 줄의 `length()`(기대 39 · 42 · 32 · 29 · 55 · 55 — 하나라도 56을 넘으면 줄일 꼴로 바꾸고 적는다), 날 파일 열다섯의 `load_steps` 전후, 고친 테스트 파일 · 줄, 3160의 인용 Grep 결과, `_has`의 실제 이름.
- 완료 확인(verifier — 메인이 한 명령으로): `cd /c/godot/bravi-story120d` 뒤 `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn story120d -Budget 300` → 기대 요약 `CHECK: OK`(tests ALL PASS — T426 · T409 · T456 · T460 · T466 · T467 · T429 · T428 · T404 · T198 · T490 · T526 · T527 · T514 · T572 · T349 · T601 · T609 · T117 · T422~T425 · 트리 수 셋 포함, 테스트 수 그대로 · UI 202 same). `PARTIAL`이면 같은 명령을 다시. `storygold500`은 `-Long`에서만 돌아 여기서는 다름이 안 보인다.
  - 실패가 clara_mask(3161 끝) · 연습 화면 UI 장(목록이 한 칸 밀림 — 위험 R3)이면 멈추고 메인이 고른다. 그 밖의 실패는 구현자에게 줄 번호와 함께 되돌려 한 번 고친다.
- 커밋 C1(`git add`는 이 계획이 고친 파일만).

### V1 — 골든 다시 쓰기와 긴 확인(verifier — 차례 하나로, 골든 도구를 check보다 먼저)

- 메인이 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-story120d\tests\wait_turn.ps1 -Name story120d -MaxWaitSec 0`을 백그라운드로 걸어 "TURN"을 받고 이름을 넘긴다(check가 끝에 차례를 놓는다 — 실패해도 메인이 `-Release`).
- ① `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-story120d\tests\run_story_walk.ps1 -Mode base -Long -Hands always -WriteGolden`(출력은 스크래치패드에 UTF-8로).
- ② `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-story120d\tests\golden_day_diff.ps1 -Before <스크래치패드>\before -After C:\godot\bravi-story120d\tests\golden -MinDay 187 -SkipFrame` → `RESULT: OK`, `story_walk_500.txt`의 first 187, 다른 골든 셋 keys 0(`EARLY`이거나 다른 골든이 다르면 골든을 git으로 되돌리고 멈춤).
- ③ 칸 견줌: 옛 `story_walk_500.txt`의 187일차 이상 `walk,` 줄에 `draper_gown/opponent_12/` → `draper_gown_s1_paid/opponent_12/` 바꿈만 넣은 것이 새 파일의 `walk,` 줄과 글자까지 같다. `digest,` 줄은 187일차 이상만 다를 수 있다. 바뀐 `walk,` 줄 수를 보고에.
- ④ `walkratio2,` · `walkgap2,` 줄: ①의 출력에서 뽑아 보고에(181-210 · 211-240 창 — 3164의 까닭으로 앞과 같다고 본다. 비교할 옛 출력이 없으니 수만 적는다).
- ⑤ `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-story120d\tests\run_event_digest.ps1 -SkipImport` → `EVENT DIGEST OK`(`-Write` 하지 않는다. 다르면 멈춤).
- ⑥ `cd /c/godot/bravi-story120d` 뒤 `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn story120d -Budget 300 -Long` → 기대 요약 `CHECK: OK`(storygold · storygold100 · storygold500 · storylong OK). `PARTIAL`이면 다시. `git status`에 100일 · OLD14 골든 없음.
- 커밋 C2(골든 하나).

### C3 — 문서(메인)

- `docs/DECISIONS.md` "계획 120d2" 절 — 3158~3164 한 줄씩 + 실행 줄(3156의 "widow_1 해냄 65자"는 3160이 55자로 바꿨다고 3160 줄에).
- `docs/story/characters-audit.md` 31행 ferruccio: 놀라움 칸 × → ○, 모자란 것 "S1 · 놀라움" → "S1", 고칠 계획 끝에 ` · **120d2 끝**(놀라움 〔판〕 — `draper_gown_s1_paid`, 문 chain.widow.1, 판 +1)`. 118행 120 배정 줄의 "(놀라움은 120d2 — 3150)" → "(놀라움은 **120d2 끝** — 3158)".
- `docs/BACKLOG.md`: 096e2-2 끝에 ` **120d2 끝(3158)** — 사본 `draper_gown_s1_paid`, 닫음.` · 120-1 끝에 ` 120d2: `widow_1`을 맡은 손은 187일차부터 사본(첫 문단이 7단 귀띔)을 만난다 — W1은 `widow_1`을 거절한 손에게만 남는다(그 손은 S0 그대로).`
- `docs/HANDOFF_BOARDS.md` 볼 거리 한 줄: 연습 화면의 「포목상 에밀리오」 사본(`draper_gown_s1_paid`) — ① 첫 문단이 놀라움으로 읽히는가(값을 먼저 치른 학생 · 그래도 적힌 날의 결투장) ② 같은 손에게 되풀이로 다시 서도 어색하지 않은가(어색하면 3막 S3 이전의 계획이 한 번뿐인 판으로 바꿀지 고른다).
- 로드맵 `docs/plans/097-act2-roadmap.md`: 185행 끝 ` 120d2 끝(3158).`, 315행 120 줄의 "**120d 끝 — 12 · 13**(놀라움은 120d2)" → "… · **120d2 끝 — 놀라움**", 354행 오른 칸 "120d2" → "120d2 끝".
- `docs/PROGRESS.md` 끝, 이 폴더 `CLAUDE.md` 9장 진행 줄의 한 구절("… 120d(…) 끝 · 120d2(페루초의 놀라움 — `draper_gown` 사본 · 문 chain.widow.1) 끝. 다음은 스토리 로드맵 11장(번호는 BACKLOG 120c-5의 사용자 답)"), 보고서 `docs/reports/120d2-ferruccio-surprise.md`(물음 ① ② 답 · 길이 표 · 골든 줄 수 · walkratio2 수 · 대신 고른 것), `docs/HANDOFF.md`(다음은 스토리 로드맵 11장 — 번호는 사용자 답에 따른다, 다음 빈 결정 3165 · 다음 빈 테스트 T479, 가지 합침 알림 한 줄).
- 완료 확인(verifier — 메인이 한 명령으로): `cd /c/godot/bravi-story120d` 뒤 `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn story120d -Budget 300 -Full -Long` → 기대 요약 `CHECK: OK`. `PARTIAL`이면 같은 명령을 다시(OK까지).
- 커밋 C3 → HANDOFF 1번 고침 커밋 → 멈추고 `/clear` 뒤 "계획 계속 진행해줘"를 청한다.

## 완료 기준

1. C1 check · V1 ⑥ check -Long · C3 check -Full -Long이 모두 `CHECK: OK`.
2. 사본 사연 276자 · 문단 둘, 한마디 여섯(사본 넷 · `widow_1` 둘)이 56 안 — 구현자 보고의 `length()`.
3. V1 ② `RESULT: OK` first 187, ③ 바꿈만 다름, ⑤ 이벤트 골든 OK, 100일 · OLD14 골든 그대로.
4. `git diff --stat 51d7ee1 -- scripts/ data/opponents/` 빔.
5. 노트 ferruccio 놀라움이 〔판〕, BACKLOG 096e2-2가 닫힘, HANDOFF 1번이 다음 계획을 가리킴.

## 위험

- **R1 서명 펼침(3161 ⓐ)의 가정** — Godot 4의 `str(Resource)`는 `<클래스#번호>`를 찍는다는 가정이다. 그렇지 않더라도 펼친 서명은 같은 값이면 같게 나와 해가 없다. 어김 단언 둘이 틀이 실제로 서는지 잰다.
- **R2 `widow_1` 글** — 120d가 막 쓴 한마디를 다시 줄인다. "손가락"과 까닭 구절은 남기고 "열 개" · "적혔어요"만 빠진다. design 검토가 다른 꼴을 원하면 3160의 표만 고친다.
- **R3 연습 화면** — `commission_select`가 의뢰 트리 전부를 싣는다. UI 장이 목록을 찍는 자리에 닿으면 한 칸 밀린 장이 다를 수 있다(119c는 여덟을 더하고도 UI 202 same). 다르면 그 장 이름만 보고, 메인이 그 장의 다시 쓰기를 고른다.
- **R4 갈래가 는다** — 185일차 뒤 창(176-210 · 211-240)의 `_flag_sets`에 이 묶음의 갈래 여섯이 더해져 T460 · T466 류가 더 오래 돈다. 새로 드러나는 실패는 데이터의 실제 문제로 보고 멈춘다.
- **R5 되풀이의 놀라움** — 놀라움(단 한 번)이 되풀이 판의 첫 문단에 실려 같은 손에게 여러 번 선다. 3150이 고른 값(소식이면 S0 "셈을 미루오"와 어긋남)이고, 첫 문단을 지난 일로 써서 다시 서도 참이게 했다(3159). 볼 거리 ②.
- **R6 `C:\godot\bravi`의 낡은 사본** — 그 폴더에는 120d C1의 열한 파일이 커밋 없이 남아 있다(120d 보고서 3번). 이 계획의 파일(특히 `tests/story_tables.gd` · `widow_1.tres`)도 합칠 때 겹친다 — 합침은 범위 밖, 알림.

## 규칙 갈래에 알릴 파일(작업 0ⓓ — HANDOFF의 알림 줄로)

- `data/commissions/variants/draper_gown.tres`(R08f 파일 · T526 묶음) — `excluded_flags ["chain.widow.1"]` 한 줄. 조건 · 글은 그대로. **같은 판 사본 `draper_gown_s1_paid.tres`가 생겼다** — 규칙 갈래가 `draper_gown`의 조건 · 보수 · 자세 칸을 바꾸면 사본도 같이 바꿔야 T426 ④가 지난다.
- `tests/swap_tests.gd` — `PLANNED_SWAPS` · `R08F_SWAPPED`(18) · `PRESERVED`에 사본 한 줄씩.
- `tests/character_tests.gd` — `_condition_sig`가 하위 자원을 펼친다(`_sig_value`) · T426 어김 단언 둘.
- `tests/week2_frame_tests.gd` — T409 ⑤ · `_step_start` · `_flag_sets`의 문 자리 S0(되풀이 표에 든 문 자리 S0을 문 날부터).
- 의뢰 트리의 수 252(`provoke_tests.gd` · `sequence_tests.gd` · `timed_tests.gd`), `score_script_tests.gd` `ROW_COUNT` 406.
- `data/commissions/chains/widow_1.tres` — 해냄 · 못 해냄 한마디(56 안으로).

## 사용자 결정 필요

- **없다(막는 것 0).**
- 알림(막지 않음): ① 가지 합침 — `story-120d`를 `story-120`에 언제, 127 · 126과 어떤 차례로 합칠지(120d 보고서 4번에서 이어짐 — 이 계획 뒤가 자연스럽다). 합칠 때 `tests/golden/event_digest.txt`와 이 계획의 표 파일이 겹친다. ② 다음 계획의 번호는 BACKLOG 120c-5(스토리 121 · 122와 Codex `121-part-strategy.md` · `122-commission-fun-review.md`의 겹침)의 사용자 답에 따른다.

## 대신 고른 것(보고서 4번의 알림)

- 3158 — 문을 `chain.widow.1` 그대로(새 표시 · 한 번뿐인 판 갈래를 고르지 않음), 문 날은 밀지 않음(실제 첫 자리 187, 7단 186).
- 3159 — 사본 글(7단 귀띔은 "처음 연 줄" — 조건 낱말 "먼저"를 피함).
- 3160 — `widow_1` 한마디 둘을 56 안으로(테스트 예외 대신 글).
- 3161 — 테스트의 틀 넷(서명 펼침 · T409 ⑤ · `_step_start` · `_flag_sets`).
- 3162 — 꼬리 여섯(넘긴 범위의 꼬리 둘보다 넓음 — T426 ⑤ 가).
