# 계획 R12a: 다듬기 — 같은 상대 같은 종류의 셈(덤 · kind까지) · 낱말 표의 거짓 통과

- 계획 번호: R12a (다섯째 묶음의 첫 덧계획) · 버전: v1 · 2026-12-15
- 개발 단계: CLAUDE.md 9장의 단계 밖 갈래(규칙 갈래 R). 어느 단계로도 넘어가지 않는다.
- 작업 나무: `C:\godot\bravi-r02b`, 가지 `R12a-tidy`(`R12-roadmap` fcd67aa 위). 이 파일의 경로는 모두 이 나무 기준.
- 근거: 로드맵 `docs/plans/R12-fifth-bundle-roadmap.md` 6절 R12a 줄 · 5절 E8 · 8절 번호 자리(결정 5377~, 테스트는 새 ID 없음), 범위 답 5373~5375(로드맵 107~109행). BACKLOG R11c-3(1090행) · R11r-2(1076행).

## 목표와 범위

시험 두 줄을 넓히거나 좁힌다. **데이터 · `scripts/` 0줄**, 걷기 · 이벤트 골든 · UI 바탕 불변.
1. T559 ⑥ "같은 상대 같은 종류 둘까지"가 덤의 덧조건까지 세고, 금지 · 시간 창은 `kind`까지 한 종류로 센다(E8). 07 굴리엘모의 금지 셋이 데이터 0줄로 지나고, 같은 kind 셋(덧조건 둘 + 덤)은 실패로 잡힌다.
2. T572의 부위 낱말(머리 · 다리 · 손)이 "우두머리" · 다리(橋) · "손을 내밀다"로 거짓 통과하지 않는다.

## 작업 0에서 미리 센 것 (2026-12-15 Grep — 작업 0이 다시 본다)

**07 굴리엘모(`opponent_07`)의 덧조건 · 덤** — 넓힌 셈의 열쇠마다 1판, **지난다**:

| 판 | 자리 | 열쇠 |
|---|---|---|
| `chains/veteran_1` | 덧조건 둘 | 밀착 · 금지:3(버릇) |
| `variants/saffron_hand` | 덧조건 | 금지:0(찌르기) |
| `variants/bet_falls` | 덤 | 금지:2(맞음) |

옛 셈(클래스)에서 덤을 더하면 07 금지 = 셋이라 걸렸을 자리다. 이 나무에서 넓힌 셈이 **둘에 찬 자리**(셋째를 더하면 실패): 02 시간 창:0(`fathers_sword_1` · `guild_hat`) · 06 금지:0(`lace_2` · `draper_silk`) · 08 밀착(`lace_1` · 덤 `customs_dice` — 덤을 세서 새로 둘) · 11 시간 창:0(`carnival_2` · `veteran_2`). 셋 이상 0.

## 작업 목록

### 작업 0 — 바탕과 번호 (메인)
- 가지 `R12a-tidy`를 fcd67aa에서. `check.ps1 -Turn rules -Budget 450`이 바뀐 것 없이 OK(바탕 `k1-b430b49`와 같음 — 캐시).
- Grep 다시: `docs/DECISIONS.md` 5368~ 0줄(두 나무), 위 07 표 · 찬 자리, `git -C C:\godot\bravi-096e2 branch --show-current`(스토리 가지 확인, 읽기만).
- 완료 확인: 값이 이 계획과 다르면 구현 지시문에 고친 표를 옮긴다(데이터는 안 고침).

### 작업 1 — T559 ⑥ 넓힘 (`tests/pool_mod_tests.gd`, implementer)
- `_mod_class`(74~81행)의 몸만 바꾼다(이름은 그대로 — `tests/extra_order_tests.gd` 971~978행의 T575 ⑤도 이 함수로 세니 한 규칙을 함께 따른다): `ForbidCondition` → `"금지:%d" % int(kind)`, `TimedCondition` → `"시간 창:%d" % int(kind)`, `CloseFinishCondition` → `"밀착"`, 나머지 `""`. 주석 한 줄: 5377 · T575 ⑤가 함께 씀.
- `_mod_class` 아래에 도우미 셋:
  - `_board_of(stem: String) -> String` — 지금 158~163행의 `_s1_` · `_pre_` 자르기를 옮김.
  - `_kind_keys(c: Commission) -> Dictionary` — `c.modifiers`와 `c.extra_order.modifier`(둘 다 null 확인)의 `_mod_class` 열쇠 집합(빈 열쇠 뺌). 로드한 자원은 읽기만 — `with_extra_order()`는 부르지 않는다.
  - `_kind_overflow(rows: Array) -> Array[String]` — `rows`의 원소는 `[board, opp, keys]`. `opp|열쇠`마다 판 이름 집합을 모아 셋 이상인 것을 `"opp|열쇠 -> 판, 판, 판"`(판 이름 정렬)으로 돌려줌.
- ⑥(154~178행)을 도우미로 다시 쓴다: `all`에서 `[_board_of(줄기), 상대 경로, _kind_keys(c6)]`을 모아 `_kind_overflow` → 줄마다 `"[⑥] 같은 상대 같은 종류(덧조건 · 덤)가 셋 이상이다: …"`. 둘에 찬 열쇠는 `INFO T559 ⑥ 찬 자리 opp|열쇠 -> 판, 판`으로 print(스토리 알림용, 실패 아님).
- ⑥ 반증(⑥ 뒤 · ⑦ 앞, 새로 지은 객체만): `Commission.new()` 셋 — ⓐ `fake_a` · `fake_b`는 `modifiers = [ForbidCondition(kind THRUST)]`, `fake_c`는 `modifiers` 비고 `extra_order = ExtraOrder.new()`의 `modifier = ForbidCondition(THRUST)` → 같은 opp 문자열(`"fake_opp"`)로 rows를 지어 `_kind_overflow`가 **비지 않음**. ⓑ 통제: `fake_c`의 덤만 `kind TOUCHED`인 새 객체로 → **빔**(kind가 종류를 가름). 타입 배열은 `var mods: Array[CommissionCondition] = [...]`로.
- `list()` 48행의 이름 끝을 "같은 상대 같은 종류(덤 포함 · 금지 · 시간 창은 kind까지) 둘까지 · 반증 둘"로.
- 완료 확인: check 요약에서 T559 · T575 · (pool_mod를 preload하는 overlay · swap · story_words) PASS, 출력에 `INFO T559 ⑥ 찬 자리` 넷(위 표).

### 작업 2 — T572 낱말 표 좁히기 (`tests/story_words_tests.gd`, implementer)
- 고른 길: **조사 꼴 대신 제외 낱말**(이유 — 설계 결정 2). `PART_WORDS`(37~44행)는 그대로 두고 아래에 `PART_FALSE`:
  `["우두머리", "첫머리", "뱃머리", "말머리", "머리말", "책머리", "사다리", "돌다리", "다리를 건너", "다리를 막", "손을 내밀", "손을 잡", "손을 씻", "손을 떼", "손을 빌", "일손", "빈손"]`
- `func _strip_false(text: String) -> String` — `PART_FALSE`의 낱말마다 `"#"`으로 바꿈.
- 부위 묶음에만 쓴다: `_group`(76행)에 넷째 인자 `is_part := false`(사전에 `"part"`), 부위 묶음 넷에 참 — `_cond_groups`의 FirstBlood "머리 말"(99행) · TargetPart "부위"(104행) · Sequence "부위 n단계"(128행) · Provoke "부위"(136행). `_missing`(189~214행)에서 `var part_body := _strip_false(body)`, 고를 글 = `count_body`(수) / `part_body`(부위) / `body`(그 밖). 다른 묶음의 글은 그대로("다리를 막다가"의 "막다가" 같은 겹침을 피한다).
- 반증 셋을 ④ 끝((g) 뒤, 338행)에, 바탕 판은 `by_stem`에서 읽기만(311행의 "바탕 판이 없다" 확인에 둘을 더함):
  - (h) `r09d_avoid_scold`(trials): `dialogue.replace("그러고 머리는 빼고 ", "그러고 ")` — 바뀐 글이 원문과 다르고 `_missing(…)`이 `"머리 말"`을 가짐(옛 글처럼 "우두머리"만 남음).
  - (i) `noble_baker`(다리 부위 판): `"다리를 건너 오세요. 다른 데는 건드리지 마세요."` → `_any_begins(…, "부위")`.
  - (j) `saffron_hand`: `"그 손님이 손을 내밀어 빌었어요. 다른 데는 건드리지 마세요."` → `_any_begins(…, "부위")`.
- `list()` 63행의 "반증 일곱" → "반증 열".
- **떨어질 판(예상)**: `chains/town_gown_1` 하나 — 첫 피 판(B, 면제 목록 밖)인데 사연의 머리 말이 "도제 우두머리"뿐이다. 거짓 통과가 맞으니 표를 다시 넓히지 않고 `STORY_PENDING`에 `"town_gown_1"`을 한 줄 더한다(정렬 자리 — `"town_gown_4"` 앞, 사용자 · 메인 결정 필요 1). 글은 안 고친다.
- 그 밖에 ①이 새로 떨어뜨린 판이 있으면: 그 글을 맞대어 읽어 ㉠ 제외 낱말이 진짜 쓰임을 지웠으면 그 낱말을 `PART_FALSE`에서 뺀다, ㉡ 진짜 빠짐이고 B면 town_gown_1처럼 다루고 보고에 적는다, ㉢ A · trials면(③이 면제를 막는다) 멈추고 메인에 보고.
- 완료 확인: T572 PASS, `INFO T572 빠진 판` 줄의 B 수가 바탕보다 1(town_gown_1) 늘어남, 반증 (h)(i)(j)는 고치기 전 표로는 통과하는 글(옛 표면 실패를 못 잡음)임을 구현자가 보고에 한 줄로.

### 작업 3 — 문서 (메인, 목록만)
- `docs/rules/commissions.md` 43행 "같은 상대에 같은 덧조건 종류는 둘까지(T559 ⑥)."를 "같은 상대에 같은 종류는 둘까지 — 덤의 덧조건도 세고, 금지는 무엇을 금하느냐(`kind`), 시간 창은 종 전 · 뒤까지 한 종류, 밀착은 하나(T559 ⑥ · T575 ⑤, 결정 5377)."로.
- BACKLOG R11c-3 · R11r-2 닫음(취소선 + "R12a").
- `docs/DECISIONS.md`: 5373~5375(로드맵 107~109행 그대로), 5376은 비움, R12a 5377~5379(아래 설계 결정).
- PROGRESS · 보고서 `docs/reports/R12a-tidy.md` · HANDOFF "규칙 갈래" 문단 · 스토리 갈래 알림(아래 절).

## 완료 기준
① `data/` · `scripts/` 0줄(`git diff --stat`이 `tests/` 둘과 `docs/`뿐). ② T559 · T575 · T572 PASS, 반증 ⑥ⓐ · (h)(i)(j) 실패를 잡고 ⑥ⓑ 통제는 통과. ③ 07 표가 위와 같음(INFO). ④ 걷기 · 이벤트 골든 · UI 바탕 불변(데이터가 안 바뀌어 check가 안 고름).

## 확인
`powershell -ExecutionPolicy Bypass -File C:\godot\bravi-r02b\tests\check.ps1 -Turn rules -Budget 450` (전경, `PARTIAL`이면 다시) — 기대: `CHECK: OK`, 고른 시험에 pool_mod · extra_order · story_words(+ preload로 overlay · swap) 들고 실패 0, 걷기 · UI 단계는 고르지 않음.

## 설계 결정 (임시)
- 5377. T559 ⑥의 열쇠 = 금지:kind · 시간 창:kind · 밀착, 덤의 덧조건도 센다. `_mod_class` 하나를 고쳐 T575 ⑤(덤 판의 같은 상대 셈)도 같은 규칙을 따른다 — 둘이 다른 셈이면 R12e가 헷갈린다. 지금 판에서 T575 ⑤의 결과는 같다(relic_1 · customs_dice 둘 다 1 · 2). 되돌리기 쉬움(함수 몸 하나).
- 5378. T572의 좁히기는 제외 낱말(`PART_FALSE`)을 부위 묶음의 글에서만 지우는 길. 조사 꼴("머리는 · 머리를 · 머리에")은 "우두머리는"을 못 막고 "머리엔 · 머리부터 · 머리 위로" 같은 진짜 쓰임을 떨어뜨려 더 많은 판을 건드린다. 되돌리기 쉬움(상수 하나).
- 5379. `town_gown_1`을 `STORY_PENDING`에(결정 필요 1의 답이 가일 때). 글은 스토리 갈래가 고치면 그 줄을 뺀다(5331).

## 위험
- 넓힌 ⑥은 kind로 나눠 **느슨해지기도** 한다(한 상대에 금지 최대 넷 × 둘). E8의 뜻대로다 — 같은 손을 시키는 판만 막는다.
- `_strip_false`가 부위 묶음의 진짜 쓰임을 지울 수 있다("다리를 막" 등) — 작업 2의 ㉠으로 그 낱말을 뺀다.
- 스토리 나무를 Grep하다 본 것: 그 나무의 **옛** ⑥(클래스)으로는 01 금지(`draper_belt` · `hive_hireling` · `letter_1`)와 03 시간 창(`dojo_1` · `letter_2` · `hive_verdict`)이 이미 셋이다 — 그 나무의 T559가 지금 실패하는지는 확인 못 함(이 계획 밖, 메인이 알림에 적는다). 넓힌 ⑥으로는 둘 다 지난다.

## 스토리 갈래 알림 (로드맵 9절 꼴 — 메인이 HANDOFF에)
- R12a `tests/pool_mod_tests.gd`(T559 ⑥): 덤까지 · 금지 · 시간 창은 kind까지 센다. 합친 나무(스토리 가지의 새 판 포함, 2026-12-15 Grep)에서 셋 이상 0, **둘에 찬 자리 일곱** — 01 금지:찌르기(`draper_belt` · `letter_1`) · 02 시간 창:종 전(`fathers_sword_1` · `guild_hat`) · 03 시간 창:종 전(`dojo_1` · `letter_2`) · 06 금지:찌르기(`lace_2` · `draper_silk`) · 07 밀착(`veteran_1` · `pippo_smoke`) · 08 밀착(`lace_1` · 덤 `customs_dice`) · 11 시간 창:종 전(`carnival_2` · `veteran_2`). 여기에 셋째를 얹는 판(2막 상대 15~18 · 늦은 단 판 포함)은 T559가 막는다. 그 나무의 옛 ⑥으로 01 · 03이 셋인 것은 위 "위험" 셋째 줄.
- R12a `tests/story_words_tests.gd`(T572): 부위 말에서 "우두머리 · 첫머리 · 뱃머리 · 다리를 건너 · 손을 내밀 · 빈손" 등을 지우고 본다. `town_gown_1`의 사연에 진짜 머리 말이 없다(면제 목록에 듦) — 고치면 목록에서 한 줄 뺀다. `leaflet_2`의 "우두머리"는 사연 밖이라 무관.

## 사용자 · 메인 결정 필요
1. **`town_gown_1`을 면제 목록에 더할지** — 지시는 "`STORY_PENDING` 그대로"였으나, 좁힌 표는 이 판을 반드시 떨어뜨린다(반증 (h)와 같은 "도제 우두머리" 글). 가(추천): 한 줄 더함 — 5331의 쓰임 그대로, 글은 스토리 갈래가. 나: 머리 쪽 좁히기를 빼고(`PART_FALSE`의 머리 낱말 여섯 · 반증 (h) 없음) R11r-2의 머리 반을 연 채 둔다. 다: 글을 고침 — 이 계획 밖. 판정 · 일정 · 값은 안 걸리니 메인이 대신 골라도 되는 자리로 보인다(망설여지면 사용자).
