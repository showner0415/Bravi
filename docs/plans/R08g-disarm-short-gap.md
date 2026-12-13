# 계획 R08g — 무장 해제의 짧은 틈에 대가를 (덧계획)

- 계획 번호: R08g · 버전: v1.1 (2026-12-11)
- 고침 v1 → v1.1(메인, 결정 7110 — tech 1회 REVISE): **T1** `CommissionSelect` → preload한 `SelectScript`(결정 5079 · T530 ④) · **T2** 조건 글의 정하는 한도는 결투 HUD의 T75(310px · 16pt · 74px) — 결정 5079에 세 꼴(긴 · 짧은 · 마지막 대안)과 C2의 재는 걸음, W3 · V1 · "창에서 볼 것". 권고 반영: V4에 `-Budget 450` · T528 상수는 손으로 쓰고 메인이 check로 맞춤 + `graze_penalty = 10` 기록 · V3 ①의 앞 확인 · 목표의 `-Miss` 말은 V3에서 안 봄 · 결정 5081에 HIT 겹침 한 줄 · V4의 걷기 근거 · T531의 `OUT_SHORT` 단언 · W4의 `ROW_COUNT`. design 권고: R08g-1 물음에 한 구절.
- 개발 단계: 규칙 갈래 · 퀘스트 다양화(9장 단계와 별개 — 1~6단계 끝 뒤의 규칙 고침). 다음 단계로 넘어가지 않는다.
- 작업 나무: `C:\godot\bravi-r02b`, 가지 `R08f-swap`(R08f C4 문서 커밋 위에서 시작). 결정 번호 **5074~5089**, 테스트 **T528~T531**.
- 근거:
  - 판 R8 답(사용자 2026-12-11 "좀 싱겁다") → 결정 5051: 덧계획 R08g(R08f 뒤 · R07 앞). BACKLOG R08d-5(905행) · R04-3(552행).
  - R04-3: 짧은 틈에도 손을 치는 손(`disarm_naive`)과 읽는 손(`disarm`)이 해냄 59/60 · 20.9초로 같다 — "읽기가 점수로 보상되지 않는다"(결정 1475 · 2937).
  - 결정 1451(판정은 `_verdict` 하나, 무장 해제의 셈은 조건 하나 — 코어 0줄 · 이벤트 새 열쇠 0), 1457(귀띔은 기회인 틈에만), 1461(손이 풀렸다 — 짧은 틈에는 안 섬), 1470(여유의 바닥 0.5 — 반응 싸움의 칸을 남기지 않는다), 1858(D-1 주문 글에 없는 감점을 만들지 않는다), `commission.gd:40` 주석(의뢰인의 한마디는 그 정산 구간이 될 수 있는 모든 판에서 참).
  - 로드맵 `docs/plans/R08-quest-variety-roadmap.md` 254행: 판정이 걸리면 design · tech 둘 다 검토, **목록 밖 채점이 글자까지 같다**.
  - 위임: 결정 5052(사용자 "알아서 정해 주거나 필요할 때 또 물어봐 달라").

## 0. "짧은 틈"이 가리키는 것 (못 박음)

**짧은 틈**은 `DisarmCondition._chance_after`가 `OUT_SHORT`로 가르는 경우 하나다: 열린 패리(`STRIKE`의 `result == PARRIED`이고 `recovery > 0`) 뒤, 다음 `TELL_START` · `STRIKE` · `END` 앞의 **첫 `ATTACK_START`가 칼 든 손**이고, 그 받아넘김의 회수(다리 덤 포함) − 그 누름의 실제 손 예비(`judge_time − t` — 칼 쪽 상단 베기 0.35초, 밀착 × 0.6, 부위 덤 포함)가 `min_margin`(0.5초) 아래인 것. 바르톨로의 찌르기 받아넘김(교전 0.15 · 밀착 0.43 · 다리 덤 0.45초)이 대표다. 그때 손은 여유가 0 아래면 회수가 끝난 뒤 판정돼 **막히고**(누른 때는 빈틈 안이라 섣부른 공격이 아니다 — 자세를 돌려주지 않는다), 0~0.5초면 **보통 스침**(자세만 깎임)이다. 일곱 무장 해제 의뢰가 모두 `graze_penalty = 0`이라 어느 쪽이든 **지금 대가가 0**이다. 막힘이 연 틈, 받아넘긴 틈에서 손 아닌 곳(`elsewhere`), 기회인 틈에서 늦게 누른 손(`late`)은 짧은 틈이 아니다. 여유는 누른 **때**와 상관없이 회수 길이와 손 예비로만 정해지므로, 짧은 틈인지는 받아넘긴 공격의 종류(예비 동작에서 이미 본 것)와 귀띔 "받아넘겼다 — 칼 든 손"의 유무로 누르기 전에 읽힌다(결정 1457).

## 1. 목표와 범위

이 계획이 끝나면:
1. 무장 해제 의뢰 일곱(`variants/sister_sword` · `chains/lace_4` · `relic_4` · `town_gown_2` · `wedding_1` · `variants/silvio_scale` · `story/edict_anselmo`)에서 **짧은 틈에 손을 치면 그 순간 받아넘김 자리에 "짧은 틈 — -10"이 서고, 칼을 다 쳐낸 판의 충족도가 하나에 10, 한 판 25까지 깎인다.** 정산의 구간(0 이하 / 문턱 70 이하 / 그 위)은 짧은 틈 감점만으로 바뀌지 않는다.
2. 봇으로: 읽는 손 · 다리 덤 손 · 어긋난 손(`-Miss`)의 줄은 바탕과 **글자까지 같고**, 모르는 손(`disarm_naive`)의 `score,` · `disarm,` 줄의 점수만 내려간다(해냄 수 · 판 길이 · `stat,` 줄은 같음).
3. 목록 밖 — 무장 해제가 아닌 모든 의뢰, `tests/fixtures/bastiano/disarm_trial.tres`, 시험 의뢰 아홉 — 의 채점 · 글 · 판 흐름이 글자까지 같다. 이벤트 골든 · 걷기 골든 42 · 100 · 500 SAME.

범위 밖: 코어(`duel_core.gd`) · 뇌 · 이벤트의 열쇠 · 봇 도구(`duel_stats.gd` · `duel_bots.gd` · `run_duel_stats.ps1`) · 귀띔 훅(`opening_hint`) — 0줄. 일정 · 사연의 고침(사연 · 한마디가 새 규칙과 어긋날 때만 그 줄 — 작업 0이 본다). 무장 해제 판 길이(해낸 판 평균 20초대 — 판 R4-2 사용자 답 1475, 그대로).

## 2. 고칠 길 — 견줌과 고른 것

| 길 | 무엇 | 좋은 점 | 걸리는 점 | 판단 |
|---|---|---|---|---|
| **(가) 짧은 틈 감점** | 조건 칸 `short_penalty`(하나에) · `short_penalty_max`(한 판 한도). 칼을 다 쳐낸 판에서만 깎는다. 판 중에는 받아넘김 자리에 "짧은 틈 — -10"(있는 훅 `attack_note`) | 원칙 2(보수 · 팁은 충족도로) 그대로. 조건 한 파일 + 데이터 일곱 — 코어 0줄 · `check_end` 0줄이라 판 흐름 · 이벤트 · 봇 `stat,` 줄이 안 움직인다. 칸이 0이면 한 줄도 다르게 안 돈다(관례). 감점은 누른 때가 아니라 읽기의 잘못에만 붙는다(원칙 4) | 결과 · 판 중 글만으로 "싱거움"이 풀리는지는 손맛 판이 본다. 정산 한마디의 참을 지키려면 한도와 바닥이 필요(3절) | **고름** |
| (나) 칼을 고쳐 쥠 | 짧은 틈의 손이 쳐낸 수를 하나 되돌림(게이지가 내려감) | 판 중의 대가가 크게 보인다. 판이 길어진다 | `check_end`가 바뀌어 판 흐름 · 봇 해냄 · 판 길이가 다 움직인다. 6번짜리 5장 열쇠(`edict_anselmo`)에서 모르는 손이 시간 초과로 무너질 수 있다 — 대가가 보수가 아니라 시간이 된다(원칙 2에서 비낌). 테스트 T335~T338의 셈이 바뀐다 | 버림(가가 손맛 판에서 "여전히 싱겁다"면 다음 후보) |
| (다) 섣부른 공격으로 셈 | 짧은 틈의 손이 막히거나 스치면 상대가 자세를 되찾음 | 공방 규칙 하나로 자연스럽다 | 코어(`_judge_attack` · `is_rash_now`)를 고친다 — 결정 1451 "코어 0줄"을 깨고, 깃발로 가둬도 이벤트 열쇠(`posture_gain`)가 움직여 골든 꼴을 건드린다. 의뢰마다 공방 규칙이 달라진다 | 버림 |
| (라) 다음 기회를 지움 | 짧은 틈의 손 뒤 첫 기회인 틈은 세지 않음 | 조건 안에서 된다 | 보이지 않는 벌이다 — 귀띔이 서는데 칼이 안 떨어지는 판이 생겨 결정 1457의 귀띔이 거짓이 된다 | 버림 |

**고른 길 (가)**: 짧은 틈에 칼 든 손을 눌러 판정까지 간 공격(`ATTACK`이 있는 `OUT_SHORT`) 하나마다 `short_penalty`(10)를 깎되 한 판 `short_penalty_max`(25)까지, 칼을 다 쳐낸 판에서만, 그리고 출혈 · 스침 감점 뒤의 점수가 0보다 크면 1 아래로는 내리지 않는다. 판 중에는 그 공격의 순간 받아넘김 자리에 "짧은 틈 — -10"(한도에 닿은 뒤에는 "짧은 틈")이 서고, 주문 글(`describe`)에 한 구절, 결과 화면에 한 줄이 선다. 칸이 0(기본)이면 `describe` · `evaluate` · `explain` · `attack_note`가 글자까지 지금과 같다.

## 3. 설계 결정

- **5074. 길 (가) — 짧은 틈 감점을 `DisarmCondition` 안에 둔다.** 덧조건(`ForbidCondition`)의 새 종류로 두지 않는 까닭: 짧은 틈은 무장 해제 조건의 `chances()`와 `min_margin`이 정하는 것이라 덧조건이 본 조건의 셈을 빌려야 하고, 덧조건의 누르기 전 경고(`warning_now`)는 조준 열로만 서서 이 경우를 말하지 못한다. 되돌리기 쉽다(칸을 0으로).
- **5075. 값 — 하나에 10, 한 판 한도 25, 칼을 다 쳐낸 판에서만**(임시, 메인이 대신 고름 — 결정 5052 위임). 하나 → 90, 둘 → 80(전액 기준 80 그대로), 셋 이상 → 75(전액 기준에 못 미쳐 보수가 깎임). 못 끝낸 판은 부분 점수(0 · 20 · 40) 그대로 — 출혈 감점과 같은 꼴(결정 1453). 한도의 까닭: 출혈 없이 칼을 다 쳐낸 판이 팁 문턱(70) 이하로 떨어지면 의뢰인의 `partial_line`("피가 났다고…")이 거짓이 된다(`commission.gd:40`). 그래서 데이터 규칙 **`short_penalty_max < 100 − tip_floor`**(T530).
- **5076. 바닥 1 — 짧은 틈 감점은 정산의 구간을 바꾸지 않는다.** 출혈 · 스침 감점 뒤의 점수 `s`가 0보다 크면 `maxi(s − 짧은 틈 감점, 1)`, 0이면 그대로 0. 그래서 출혈 둘(20점) + 짧은 틈 셋이 0점(`fail_line` "칼은 아직 허리에")이 되지 않는다. 구간 셋 가운데 움직이는 것은 "그 위" 구간 안의 100 → 75뿐이다.
- **5077. 세는 것은 판정까지 간 누름뿐**: `OUT_SHORT`이고 `ev_index ≥ 0`(그 누름의 `ATTACK`이 있음). 밀치기로 취소된 누름(`SHOVE.cancelled_attack`)은 판 중 글이 설 자리가 없으니 세지 않는다. 늦음 · 헛침 · 다른 곳 · 막힘이 연 틈은 세지 않는다. 바닥의 등호는 지금 그대로(`MARGIN_EPS` — 여유가 딱 0.5면 기회).
- **5078. 판 중 글 — 있는 훅 `attack_note`, 받아넘김 자리, "짧은 틈 — -N"**(N은 그 누름이 실제로 더한 감점: `min(P·k, 한도) − min(P·(k−1), 한도)`, 0이면 "짧은 틈"만). 덧조건 어김 글("찌르기 — -25", 결정 5004)과 같은 꼴 · 같은 자리, 새 색 · 연출 · 소리 0. "손이 풀렸다"(결정 1461)와 겹치지 않는다(한 공격은 무장 해제이거나 짧은 틈이거나 하나). 결정 900("판 중에 늦다를 말하지 않는다")과 부딪치지 않는다 — 늦음이 아니라 규칙의 어김이고, 누른 때와 상관없다.
- **5079. 주문 글 — `describe`에 한 구절**(D-1, 결정 1858): 칸이 0보다 크면 끝에 `" 짧은 틈(귀띔 없는 받아넘김)에 손을 치면 -%d."`를 붙인다(긴 꼴). **정하는 한도는 결투 HUD의 조건 칸 — T75(`tests/manuscript_tests.gd` 248~252행: 310px · 16pt · 높이 74px, `duel_hud.gd:556`, 결정 5070)**이고, 연습 카드의 줄 수 한도(`SelectScript.COND_LINES` — `const SelectScript := preload("res://scripts/commission/commission_select.gd")`, `class_name`이 없다. `practice_screen_tests` [바] · `overlay_tests` ④)도 함께 지킨다. 꼴은 셋 가운데 한도에 드는 첫째: ① 긴 꼴 ② 짧은 꼴 `" 짧은 틈에 손을 치면 -%d."` ③ **마지막 대안 — 글 전체를 갈음** `"무장 해제 — 받아넘긴 직후 칼 든 손을 쳐 칼을 %d번. 피(유효타)와 짧은 틈의 손은 감점."`(지금 글과 글자 수가 같아 줄 수가 늘지 않는다 — 값은 판 중 글 "짧은 틈 — -10"과 결과 화면이 말한다, 출혈 감점과 같은 꼴). 고르는 걸음은 작업 2(데이터 앞). 0이면 지금 글 그대로.
- **5080. 결과 화면 — 한 줄**: 칼을 다 쳐냈고 셈한 짧은 틈이 하나 이상이면 출혈 줄 뒤에 `"짧은 틈에 손 %d번 — -%d"`(한도에 닿았으면 끝에 `"(한도)"`). 지금의 "받아넘긴 틈 a번 · 그 틈에 손 b번(…짧은 틈 e)" 줄과 "짧은 틈: 손까지 0.5초가…" 줄은 그대로.
- **5081. 스침 감점과 겹치지 않게**: `short_penalty > 0`이면 `_other_grazes`가 짧은 틈으로 센 공격(`ev_index`)을 빼고 센다. 칸이 0이면 지금 셈 그대로. 지금 일곱 모두 `graze_penalty = 0`이라 숫자는 안 움직인다(앞으로 둘을 함께 켜는 의뢰를 위한 울타리). 짧은 틈의 손이 무너진 상대에 닿아 유효타(HIT)가 되면 출혈 감점과 짧은 틈 감점이 **함께** 깎인다(일부러 — 어김이 둘이다. 바닥 1은 그대로).
- **5082. 대상은 트리의 무장 해제 의뢰 일곱 전부**(규칙이 의뢰마다 다르지 않게). 5장 열쇠 `edict_anselmo`도 넣는다 — 한도 25 · 바닥 1 덕에 모르는 손도 해냄(70 넘음)은 그대로라 장의 문이 막히지 않는다. 시험 손 `tests/fixtures/bastiano/disarm_trial.tres`는 목록 밖(0 그대로 — `bastinaive` 줄이 바탕과 같은 대조).
- **5083. 봇 도구 0줄**: 모르는 손의 대가는 이미 있는 `score,`(평균 충족도 · 100점 수)와 `disarm,`(점수 평균) 줄에서 읽는다. `disarm,` 줄의 "충족도 70 넘음" 칸은 `graze_penalty > 0`일 때만 서므로 건드리지 않는다(넓히면 읽는 손 줄의 꼴까지 바뀐다).
- **5084. 손맛은 사용자 몫** — BACKLOG에 다음 손맛 판의 물음 한 줄(작업 4). 값(10 · 25)은 그 답으로 바꾼다(데이터만).

## 4. 작업 목록

구현은 Sonnet 구현자. **Edit로 작게** 고치고(큰 Write 금지), 고친 뒤 다시 Read하지 않는다. 이 나무는 세션 폴더 밖이라 Edit 전에 고칠 범위를 offset · limit으로 한 번 Read한다. 새 이름은 쓰기 전에 Grep으로 겹침 0을 본다.

### 작업 0 — 출발 확인 (코드 0줄)
- 가지 `R08f-swap`의 끝이 R08f C4 문서 커밋인지(`git log -1`), 작업 트리가 깨끗한지.
- Grep 0건: `short_penalty` · `short_label` · `"T528"`~`"T531"` · `5074.`~`5084.`(DECISIONS).
- 일곱 의뢰의 `dialogue` · `success_line` · `partial_line` · `fail_line`을 읽고 "짧은 틈의 손은 괜찮다"류로 새 규칙과 어긋나는 줄이 있는지 **보고만**(이 계획을 세울 때 `sister_sword`는 어긋남 없음 — "찌르기를 받아넘긴 뒤엔 손을 쳐도 칼을 안 놓아요"). 어긋나면 그 줄만 작업 3에서 고치고 보고서에 적는다.
- `tests/*.gd`에서 일곱 의뢰 경로를 Grep해, 실제 코어로 그 의뢰를 돌려 `evaluate` · `explain`의 값을 못 박은 단언이 있는지 본다(있으면 작업 3에서 기대를 고치고 까닭을 적는다).
- 완료 확인: 보고 세 줄(가지 · 겹침 0 · 어긋난 글 / 단언 목록).

### 작업 1 (C1) — 테스트 틀 · 바탕 재기 (게임 코드 0줄)
- `tests/disarm_tests.gd` `list()`(31~36행)에 **T528** "짧은 틈 감점 칸이 0이면 글자까지 같음" 한 줄과 새 함수 `t528_zero_same()`을 파일 끝에 더한다. 손으로 지은 기록 넷(도우미 `_gap` · `_record` · `_cond` 재사용 — ① 기회 셋으로 끝 ② 짧은 틈 둘(여유 0.30 스침 · 여유 −0.20 막힘) + 기회 셋으로 끝 ③ 짧은 틈 하나 + 기회 하나에서 시간 초과 ④ 출혈 하나 + 짧은 틈 하나 + 기회 셋)에 대해 `_cond(3)`(지금 기본값)의 `describe()` · `evaluate()` · `explain()` · 각 `ATTACK` 뒤의 `attack_note()`를 **지금 코드가 내는 글 · 수를 문자열 상수로 적어** 견준다(구현자는 Godot를 돌리지 않는다 — 코드를 읽어 손으로 기대 글을 쓰고, 실패 메시지가 실제 글을 찍게 하며, 메인이 check 결과로 상수를 맞춘다). 기록 ⑤ `graze_penalty = 10`인 사본에 짧은 틈 스침 하나 + 기회 셋(칸 0에서 `_other_grazes`의 셈이 지금과 같음)도 더한다. 이 테스트는 C1에서도, 구현 뒤에도 통과해야 한다.
- 바탕 재기(봇): `-Bots father4,father4naive,lace4,lace4naive,lace4low,town2,town2naive,wed1,wed1naive,relic4,spicescale,edict5,edict5naive,edict5low,bastinaive`를 `-LogDir $env:TEMP\bravi-R08g\base`로(PARTIAL이면 같은 `-LogDir`로 다시). 단계 기록에서 `^\s*(stat|score|parts|disarm),` 줄을 `$env:TEMP\bravi-R08g\base_lines.txt`로 모은다.
- 완료 확인: `check.ps1 -Turn R08g -Budget 450` → `CHECK: OK`(T528 PASS), 바탕 줄 파일이 15 단계 모두의 줄을 가진다. **바탕의 읽는 손 · 다리 덤 손 `disarm,` 줄에서 "그 틈의 첫 수: 짧은 틈"이 0인지 먼저 본다**(읽는 봇은 패리 때의 `core.attack_windup`으로 여유를 재고 조건은 실제 `judge_time − t`로 잰다 — `duel_stats.gd:723`. 0이 아니면 V3 ①의 그 단계는 "글자까지 같음" 대신 "`stat,` · `parts,` 같음 + 점수 평균이 짧은 틈 수 × 10 안에서만 내림"의 띠로 바꾸고 보고서에 적는다). 커밋 C1.

### 작업 2 (C2) — 조건 구현 (`scripts/commission/disarm_condition.gd`만)
- 칸(15~27행의 `@export` 끝, `stagger_text` 뒤): `@export var short_penalty := 0`(주석 한 줄: 짧은 틈에 손을 친 판정 하나마다 깎는 점수, 0이면 셈 · 글 모두 지금 그대로 — 결정 5074), `@export var short_penalty_max := 25`(한 판 한도 — `100 − tip_floor`보다 작게, 결정 5075), `@export var short_label := "짧은 틈"`.
- 새 도우미(파일 끝 `_other_grazes` 뒤): `_short_presses(all) -> int`(`OUT_SHORT`이고 `ev_index ≥ 0`의 수), `_short_lost(n) -> int`(`mini(short_penalty * n, short_penalty_max)`).
- `describe()`(30~31행): 지금 글 뒤에 칸 > 0일 때만 결정 5079의 구절. **꼴 고르기(데이터 앞)**: T529 ⑧이 칸 10 · `disarms_needed` 1~6의 `describe()`를 T75와 같은 잣대(310px · 16pt · 높이 ≤ 74 — `manuscript_tests.gd` 248~252행의 재는 꼴을 그대로 쓴다)와 `SelectScript.text_lines(…)` ≤ `SelectScript.COND_LINES`로 재고, 실패 메시지에 높이를 찍는다. 구현자는 긴 꼴로 쓰고, 메인이 C2의 check에서 FAIL이면 짧은 꼴 → 마지막 대안 차례로 그 한 줄을 바꾼다(고른 꼴은 결정 줄로).
- `evaluate()`(40~50행): 다 쳐낸 갈래에서 지금 `lost`로 `var score := maxi(100 - lost, 0)`을 셈한 뒤, `short_penalty > 0 and score > 0`이면 `score = maxi(score - _short_lost(_short_presses(all)), 1)`(결정 5076). 못 끝낸 갈래는 그대로.
- `explain()`(53~77행): 출혈 줄(62~64행) 뒤에, 칸 > 0 · 다 쳐냄 · 셈한 짧은 틈 ≥ 1이면 결정 5080의 줄.
- `attack_note()`(113~132행): 찾기 고리에서 마지막 `ATTACK`이 `OUT_SHORT` 갈래의 `ev_index`이면 `is_short`를 세우고 그때까지의 짧은 틈 수 k를 센다. 돌려주기 차례: 무장 해제면 지금 그대로 `loosen_text`, 아니면 `is_short and short_penalty > 0`이면 결정 5078의 글, 아니면 "". 칸이 0이면 지금 글 그대로.
- `_other_grazes()`(238~249행): `short_penalty > 0`이면 짧은 틈 갈래의 `ev_index`도 `disarmed`처럼 뺀다(결정 5081).
- 테스트(`tests/disarm_tests.gd`, `list()`에 두 줄 · 함수는 파일 끝):
  - **T529** "짧은 틈 감점의 셈"(손으로 지은 기록, `_cond(3)`의 사본에 `short_penalty = 10`): ① 짧은 틈 하나 + 끝 → 90, 둘 → 80, 셋 → 75(한도), 넷 → 75 ② 못 끝낸 판은 부분 점수 그대로 ③ 출혈 하나 + 셋 → 35, 출혈 둘 + 셋 → 1(바닥), 출혈 셋 → 0 그대로 ④ 늦음 · 헛침 · 다른 곳 · 막힘이 연 틈 · 밀치기로 취소된 짧은 틈 → 감점 0 ⑤ 여유 딱 0.5 → 기회(감점 0) ⑥ `attack_note`: 짧은 틈 `ATTACK`마다 "짧은 틈 — -10", 셋째 "짧은 틈 — -5", 넷째 "짧은 틈", 기회 첫째 "손이 풀렸다" ⑦ `explain`의 줄과 "(한도)" ⑧ `describe` 구절 ⑨ `graze_penalty = 10`을 함께 켜면 짧은 틈 스침은 스침 감점에서 빠짐.
  - **T531** "짧은 틈의 판 중 글, 실제 결투 씬": `_scene_opp(&"thrust")` · `_scene_commission(…, 칸 10인 조건)` · `_scene_cfg(_guard_parry, side, 0.0, true)`로 걷다 첫 `ATTACK`(손)에서 멈춰(`_walk`에 `&"attack"` 갈래 하나를 더하거나 테스트 안의 짧은 고리) 먼저 `cond.chances(…)`의 마지막 원소가 `OUT_SHORT`임을 단언하고(거짓 통과 · 거짓 실패 막기) 뷰의 `_deflect_text == "짧은 틈 — -10"`, 같은 걸음을 칸 0으로 돌리면 `_deflect_text`가 그 글이 아님.
- 완료 확인: `check.ps1 -Turn R08g -Budget 450` → `CHECK: OK`, T528(그대로 통과) · T529 · T531 PASS, 이벤트 골든 OK. `*_condition.gd`는 `impact.psd1`의 Full 목록이라 이 확인은 전부 돈다 — PARTIAL이면 같은 명령을 여러 번 다시. 커밋 C2.

### 작업 3 (C3) — 데이터 일곱 · 데이터 테스트 · 대본 줄 · 재기
- `.tres` 일곱의 `[sub_resource … id="condition_disarm"]` 안 `graze_penalty = 0` 다음 줄에 `short_penalty = 10` 한 줄(한도는 기본 25라 적지 않는다): `data/commissions/variants/sister_sword.tres` · `chains/lace_4.tres` · `chains/relic_4.tres` · `chains/town_gown_2.tres` · `chains/wedding_1.tres` · `variants/silvio_scale.tres` · `story/edict_anselmo.tres`. 작업 0이 어긋난 글을 찾았으면 그 줄만.
- **T530** (`tests/disarm_tests.gd`) "짧은 틈 감점 데이터": `CommissionLibrary.load_tree(COMMISSION_DIR)`의 모든 `DisarmCondition`이 ① 일곱 파일 집합과 같고 ② `short_penalty == 10` · `short_penalty_max == 25` · `graze_penalty == 0` ③ `short_penalty_max < 100 − EconomyRules.tip_floor`(`data/economy_rules.tres`) ④ `SelectScript.condition_lines(c) <= SelectScript.COND_LINES`(파일 머리에 `const SelectScript := preload("res://scripts/commission/commission_select.gd")` — 이미 있으면 그것을 쓴다) ⑤ 조건 글의 높이가 T75의 잣대(310px · 16pt)로 74 이하. `tests/fixtures/bastiano/disarm_trial.tres`는 `short_penalty == 0`(목록 밖 대조).
- `tests/score_script_tests.gd`: 104~113행 뒤에 `wedding_1` "짧은 틈" 줄(짧은 틈 `_gap(2.0, 1.0, AR.GRAZE)` + 기회 셋 → 90 · 끝남), 146~147행 뒤에 `relic_4` "짧은 틈 셋" 줄(짧은 틈 셋 + 기회 셋 → 75 · 끝남). `ROW_COUNT` 102 → 104(18행). 지금의 "실수" 줄(짧은 틈 하나 + 못 끝냄 → 20)은 그대로 통과해야 한다(못 끝낸 판은 안 깎음의 대본 확인).
- 작업 0이 찾은 단언이 있으면 기대만 고치고 커밋 글에 까닭.
- 재기: 작업 1과 같은 `-Bots` 목록을 `-LogDir $env:TEMP\bravi-R08g\after`로, 같은 꼴로 `after_lines.txt`. 견줌(5절 V3).
- 완료 확인: `check.ps1 -Turn R08g -Budget 450` → `CHECK: OK`(T490 · T528~T531 · `practice_screen_tests` [바] · `overlay_tests` ④ 포함), V3 통과. 커밋 C3.

### 작업 4 (C4) — 문서 (코드 0줄)
- `docs/rules/duel.md` 35행 끝에 한 문장: "짧은 틈에 손을 치면 무장 해제 의뢰가 하나에 10, 한 판 25까지 깎는다 — 칼을 다 쳐낸 판에서만, 정산 구간은 안 바뀐다(계획 R08g)".
- `docs/rules/commissions.md` 29행 `DISARM`: "(스침은 채점하지 않는다)" 뒤에 짧은 틈 감점 · 판 중 글 "짧은 틈 — -10"을 한 구절.
- `docs/DECISIONS.md` 5074~5084 + 실행에서 생긴 줄, `docs/BACKLOG.md`: R04-3을 닫음(→ R08g), 새 **R08g-1 [다음 손맛 판의 물음]** "무장 해제 판에서 짧은 틈 감점(-10 · 한도 25)과 판 중 글이 '싱겁다'를 풀었나 — 아니면 길 (나) 고쳐 쥠. 짧은 틈을 누르기 전에 귀띔이 없다는 것을 알아챘나, '-10'을 보고서야 알았나(뒤쪽이면 다음 손은 값이 아니라 귀띔 쪽)", (생기면) R08g-2 실행 중 미룬 것. `docs/PROGRESS.md` 끝, 보고서 `docs/reports/R08g-disarm-short.md`(바탕 · 뒤 견줌 표, 모르는 손의 점수 평균 변화), `docs/HANDOFF.md` 규칙 갈래 문단.
- CLAUDE.md 요약은 안 바뀐다(3장 · 4장의 줄 그대로) — 고치지 않는다.
- 완료 확인: 끝 확인(5절 V4) 뒤 커밋 C4.

## 5. 확인

- **V1 (작업 1 · 2 · 3 뒤마다)**: `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn R08g -Budget 450` (PARTIAL이면 같은 명령을 다시). 기대: 요약에 `CHECK: OK`, FAIL 줄 0, 새 테스트 PASS(C1 T528 / C2 T528 · T529 · T531 / C3 + T530 · T490), **T75 PASS(조건 글 높이 74 — C3에서 일곱 의뢰의 진짜 글을 잰다)**, 이벤트 골든 OK(개수 바탕 그대로).
- **V2 (봇 바탕 — 작업 1)**: `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn R08g -Budget 450 -Bots father4,father4naive,lace4,lace4naive,lace4low,town2,town2naive,wed1,wed1naive,relic4,spicescale,edict5,edict5naive,edict5low,bastinaive -LogDir $env:TEMP\bravi-R08g\base`.
- **V3 (봇 견줌 — 작업 3)**: 같은 명령을 `-LogDir $env:TEMP\bravi-R08g\after`로. 통과 조건:
  - ① 읽는 손 · 다리 덤 손 · 대조 열 단계(`father4` · `lace4` · `lace4low` · `town2` · `wed1` · `relic4` · `spicescale` · `edict5` · `edict5low` · `bastinaive`)의 `stat,` · `score,` · `parts,` · `disarm,` 줄이 바탕과 **글자까지 같다**(읽는 손은 짧은 틈에 손을 안 누르므로 감점 0 — 작업 1의 앞 확인에서 바탕의 짧은 틈 첫 수가 0이었던 단계에 한해, 다르면 조건의 버그. 0이 아니었던 단계는 작업 1의 띠로). `-Miss` 손(`*wrong`)의 줄은 이 계획에서 재지 않는다(목표 2의 그 말은 T528 · T529 ④가 대신 지킨다).
  - ② 모르는 손 다섯(`father4naive` · `lace4naive` · `town2naive` · `wed1naive` · `edict5naive`)의 `stat,` 줄과 `disarm,` 줄의 "점수 평균" 앞 칸이 모두 같고(해냄 수 · 해낸 판 평균 초 · 짧은 틈 s 그대로 — 판 흐름 불변), `score,` 줄의 평균 충족도와 `disarm,` 줄의 점수 평균만 **내려간다**. 기대 띠: 모르는 손 점수 평균 ≥ 71(바닥 1 · 한도 25 — 출혈 판이 없으면 75 이상)이고 읽는 손보다 낮다. 판 길이 띠는 바탕과 같은 수(원칙 1의 판 30~180초는 해낸 판 평균이 바탕 그대로 — 20초대는 사용자 답 1475로 그대로).
  - ③ 짧은 틈 감점이 들어간 판의 몫을 보고서 표에(모르는 손 다섯의 평균 충족도 바탕 → 뒤). 값 고름 규칙(메인이 대신 고름): 모르는 손 다섯의 평균이 모두 **85 이상**(대가가 팁 조금뿐)이면 `short_penalty`를 15로 올리고(한도 25 그대로) V3를 다시, 하나라도 **75 미만**이면 그 까닭(출혈 판)을 적고 값은 그대로. 15로 올리면 데이터 일곱 · T529의 기대(사본 값이라 그대로 둬도 됨) · T530 ② · 대본 줄 `wedding_1` "짧은 틈"(90 → 85)을 한 커밋에서 함께 고치고 V1 · V3를 다시.
- **V4 (끝 — 작업 4 커밋 앞)**: `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn R08g -Full -Long -Budget 450` (PARTIAL이면 같은 명령을 다시). 기대: `CHECK: OK`, 이벤트 골든 OK, 걷기 골든 `story_walk_42` · `story_walk_100` · `storygold500`(+ `tale_walk_*`) **SAME**(점수 손은 조건을 갈아 끼우고 — 결정 5053 — 기록 손 calm · hurt · decline은 실제 조건으로 채점하지만 그 기록은 무장 해제 이벤트가 없는 TIME_UP · 패배라 부분 점수 그대로다 — `story_walk.gd` 137~170행), 스모크 OK, UI 찍기 OK(이름 그대로).
- **창에서 볼 것(선택, 메인이 판단)**: 카운터 · 연습 카드 · 결투 HUD의 조건 줄이 넘치지 않는지는 T530 ④ ⑤ · T75(결투 HUD 74px) · `practice_screen_tests` [바] · `overlay_tests` ④가 본다. 그것으로 모자라다고 보면 playtester에게 `sister_sword` 연습 한 판(찌르기를 받아넘기고 손을 쳐 "짧은 틈 — -10"이 받아넘김 자리에 서는지 · 조건 줄)을 맡긴다.
- **손맛**: 사용자 몫 — BACKLOG R08g-1로 다음 손맛 판에.

## 6. 위험

- **W1 "점수만 깎는 함정"**(로드맵 W1): 누르기 전에 알 길은 받아넘긴 공격의 종류(찌르기 — 예비 동작에서 봄)와 귀띔의 유무다. 귀띔은 기회인 틈에만 서고(결정 1457) 주문 글이 "귀띔 없는 받아넘김"을 말한다. 사람이 귀띔을 못 본다고 하면 손맛 판의 답으로 귀띔 쪽을 본다(이 계획에서 새 경고는 안 넣는다 — 결정 1457의 "닿을지는 말하지 않는다"를 지킴).
- **W2 판 중 글의 가짜 감점**: 판을 못 끝내면 "짧은 틈 — -10"이 섰어도 점수는 부분 점수다. 출혈 줄("피를 봤다 — -40")과 같은 꼴의 이미 있는 어긋남이라 그대로 두고 보고서에 적는다.
- **W3 조건 줄의 길이**: 정하는 한도는 결투 HUD의 T75(310px · 16pt · 74px)다 — 지금 글이 이미 세 줄 가까이라 긴 꼴 · 짧은 꼴 모두 넘칠 수 있다. 결정 5079의 세 꼴 가운데 드는 첫째를 작업 2의 T529 ⑧에서 고르고(마지막 대안은 지금 글과 글자 수가 같다), 작업 3의 T75 · T530 ⑤ · `practice_screen_tests` [바]가 진짜 의뢰로 다시 잡는다.
- **W4 다른 갈래와의 겹침**: 데이터 일곱 가운데 `chains/*` · `story/edict_anselmo`는 스토리 갈래(096 · 088)가 쓰는 파일이다. 바꾸는 것은 조건 SubResource의 한 줄뿐이고, 공용에 합칠 때 그 갈래에 알린다(HANDOFF의 알림 줄). `tests/score_script_tests.gd` 18행 `ROW_COUNT`는 스토리 나무(80)와 반드시 부딪힌다 — 행 수의 합으로 푼다는 것을 알림 줄에 넣는다.

## 7. 사용자 결정 필요

없음. 값(10 · 25) · 대상 일곱 · 글은 결정 5052 위임으로 메인이 고르고, 손맛은 BACKLOG R08g-1로 다음 손맛 판에 묻는다.
