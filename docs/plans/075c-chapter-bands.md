# 계획 075c — 장을 새 띠로(문 칸 고르기 · 장 의뢰 여덟의 새 단 · 저장 도구와 긴 일정의 스모크)

- 계획 번호: 075c · 버전 **v2** · 2026-12-01(v1 → v2: 1회차 검토 design REVISE D1 · D2, tech REVISE T1 · T2 — 끝의 "검토 대응")
- 개발 단계: 6단계 뒤의 메인 스토리 묶음(진행 중 ①). 로드맵 `docs/plans/074-story-expansion-roadmap.md` v3의 셋째 계획(075의 덧계획 — 같은 번호라 `/clear` 없이 잇는다, 200k 넘으면 커밋 자리에서 끊는다). 메인이 대신 고르는 묶음.
- 번호: 결정 **2064~2072**, 테스트 **T407**(새) + T249 · T257 · T259 · T261을 같은 ID로 고쳐 씀. 두 나무(`C:\godot\bravi` · `C:\godot\bravi-r02b`)의 `docs/` · `tests/`에 결정 2064~2079 · `T40[7-9]` · `T41\d`가 0이다(이 파일을 쓸 때 Grep). 규칙 갈래는 결정 1980~대를 쓴다.

## 근거

- 범위: 로드맵 "계획의 차례" 표의 075c 줄(364줄). 결정 2004(띠 116~120줄 · 문턱 초안 124~130줄 · 엔딩 60~100은 5장 `min_day` 60과 늦어도 80 + 위 한도 18), 2005(먼저 만난다 — 그대로), 2006(옮기는 길 140~149줄 — v2의 "1장 5~7일차의 길"과 실제 문 칸 테스트), 2014(매듭 목표 누적 0 · 0 · 2 · 4 · 8 — 233줄), 2020의 `OLD14` 줄(288~291줄 — 장 의뢰를 고치면 `-Old14 -Days 42`로 42일 골든 셋을 다시 쓰고 까닭을 적는다), 2021(옛 저장 · 저장 도구의 날 — 305~307줄), 로드맵 9번(68줄 — 스모크에 긴 일정의 다리 30 · 60 · 98일차의 아침).
- 075b가 남긴 것(보고서 `docs/reports/075b-long-schedule.md`):
  - 실제 일정 98일(15~98일차는 꼬리 판 — 머리 0, `loop_from 92`). tests 306 · UI 147 · 골든 넷 SAME · tests 283초.
  - 100일 base(실제 일정 · 옛 문): always 장 첫날 5 · 9 · 11 · 14 · 17(엔딩 17), half 7~19, halfb 5장 막힘(**평판 12 모자람**), declinekey 엔딩 34, fail · failhurt 1장 막힘. 지금의 바탕이다(결정 2062).
  - frame 100일(시험용 장 = 2004 초안의 문 + 시험용 매듭): always 60 · declinekey 68은 그대로, **half 83 · halfb 80 — 2~5장이 `latest`(34 · 50 · 66 · 80일차)로 열렸다**(결정 2063 — 15일차 이후 머리가 없어 해낸 수 · 평판이 덜 찬다).
  - 4번 "075c에 넘김": T249 ① · T257 ① · T259 ① · T261 ①은 장 파일을 직접 읽어 옛 문턱을 단언하고, ⑥ · ⑤의 `each.min_day + chapter_wait_days`는 실제 장 파일 값과 `OLD14`의 `_first_seen_day`를 섞는다.
- 코드로 확인한 것(이 파일을 쓸 때):
  - 문턱 단언: `chapter_tests.gd` 620(T249 ① 14 · 5 · 9 · 2) · 701(T257 ① 16 · 2 · 6 · 2) · 777(T259 ① 16 · 4 · 13 · 3) · 1146(T261 ① 20 · 2 · 13 · 3)이 `load(HEARING_PATH)` 등으로 실제 파일을 읽는다. 223줄(T245)은 `_real_chapter()` = `OLD14`라 그대로다. 섞는 자리: 684(⑥ — `chapter_paths`를 `load`), 761(T257 ⑤), 855(T259 ⑤).
  - `story_tests.gd`의 T237(`_first_met_errors(_base())`)은 075b 뒤 `OLD14`를 본다 — **실제 장의 2005 검사는 지금 아무도 하지 않는다**.
  - 진행 줄의 문턱(`chapter_tests.gd` 330 · 464 · 536 · 931 · 1001 · 1238 · 1465 · 1537)은 `schedule.chapters[i]`(`OLD14`)에서 읽어 그대로다. `week2_frame_tests.gd`의 T405 ④(`_loaded_gates`)는 값이 아니라 "짓기 전후로 같음"만 본다.
  - 저장 도구: `tools/play-story-ch1.ps1 -Chapter N` → `tests/story_save_main.gd` → `tests/story_save.gd`의 상수(`DAY` 4, `CHAPTER_TWO_DAY` 8 · `THREE` 10 · `FOUR` 13 · `FIVE` 16, 깃발 `story.done.<장>.<첫날>.<갈래>.<끝의 해낸 수>` · `story.tally.N` · 다시 청함 `story.open.edict.17.letgo.1`). `tests/day_smoke.gd`의 이야기 다리(1170~1299줄)가 같은 `StorySave.morning` · `day_of`로 다섯 장을 돈다 — 문 칸이 바뀌면 이 다리가 먼저 떨어진다.
  - 단(`OpponentData.tier_for_day` — 1단 = 기본, `from_day`마다 한 단): 아고스티노(05) 6 · 8 · 10 · 12 · 14 → 14일차부터 6단(끝), 세라피나(04) · 베아트리체(06) 15일차부터 6단, 굴리엘모(07) 16일차부터 6단, 코르넬리아(08) 11 · 15 · 17 · 19 · 21 → 19일차 5단 · 21일차부터 6단, 바스티아노(10) 17 · 23 → 23일차부터 3단(끝).
  - 장 의뢰의 재기 단계(`tests/verify.ps1` 159~205줄)와 지금의 단: `sheath*` 2단(`sheathtiers` 1,2,3,last), `hearing*` 2단(`hearingtiers` 1,2,3,last), `market*` 4단(`markettiers` 4,5,last), `sera3*` 5단(`sera3tiers` 4,5,last), `amends*` 5단(`amendstiers` 4,5,last), `nino4*` 1단(`nino4tiers` 1,2,3), `matteo4*` 3단(`matteo4tiers` 3,4,5,last), `edict5*` 2단(`edict5tiers` 1,2,3). 띠와 사다리의 원본: 066 결정 1627(`docs/plans/066-prologue-chapter1.md` 200줄~, 사다리 213줄), 068 1728(`068-chapters-2-3.md` 197줄~, 215줄), 068b 1819(`068b-chapter3.md` 194줄~, 214줄), 070 1838(`070-chapter4.md` 191~215줄), 071 1857. 사다리는 그 의뢰 `.tres`의 칸만, 의뢰마다 두 걸음까지.
  - `BACKLOG` R05c-1(693줄): `markettiers` **5단** 82.9초 — 띠 (마) 평균 30~80초 밖. R05c-2(694줄): `matteo4rash` 100점 16 — 띠 (사) ≤ 6 밖(3단에서 잼). 070의 사다리 (사)는 `guild_matteo`의 `early_touch_penalty` 45 → 55(한 번)다.
  - 판 R5c(`docs/HANDOFF_BOARDS.md` 243~252줄): **사용자가 직접 답한다 — 메인은 대신 고르지 않는다**(결정 1962). R5c-4가 아고스티노 · 베아트리체 · 코르넬리아의 버릇 값과 R05c-1 · R05c-2의 수를 묻는다(가 맞다 / 나 너무 잦다 / 다 너무 드물다 / 라 한 줄). 답이 "나 · 다 · 라"면 규칙 갈래가 **상대 파일**을 고친다.

## 목표와 범위

이번 작업으로 확인할 결과:

1. 실제 장 다섯의 문 칸이 걷기로 고른 값(2064)이고, 새 테스트 T407이 그 값 · 매듭 상한 · 실제 일정 위의 "먼저 만난다"(2005)를 지킨다.
2. 실제 일정 100일 걷기에서 늘 해냄 · 늘 거절 손의 장 첫날 · 엔딩이 `band` · `bandend` OK이고, 늘 해냄 손의 `walkvia`가 모두 `gates`다. 반반 손(half · halfb)은 2065의 판단대로 — 닿으면 같은 기준, 닿지 않으면 까닭(모자란 칸)을 실측으로 적고 그 기준을 076c로 넘긴다.
3. 장 의뢰 여덟이 새 띠에서 만나는 단으로 다시 재어져 그 장 계획의 띠 안이다 — 본 단(손의 띠에서 가장 자주 만나는 단)의 본 단계와 곁가지, 그리고 늘 해냄 · 반반 · 늘 거절 손의 띠가 걸치는 다른 단의 `tiers` 줄까지(2068 — v2: D1 대응). 밖이면 사다리 두 걸음 안에서 의뢰 칸만 고치고, 남으면 수를 판에. R05c-1 · R05c-2가 새 단에서 판정돼 BACKLOG가 갱신되고, 판 R5c-4의 줄에 075c 뒤의 수가 붙는다(v2: D2 대응).
4. 100일 골든 셋이 새 문으로 다시 쓰이고, `OLD14` 42일 골든 셋은 SAME(장 의뢰 칸이 걷기에 닿으면 다시 쓰고 까닭을 적는다).
5. 저장 도구 `-Chapter 1~5`가 새 띠의 아침을 쓰고, 스모크가 새 날의 이야기 다리 다섯과 긴 일정의 다리(30 · 60 · 98일차의 아침)를 지난다. tests 307. UI 147은 G2면 SAME, G1이면 실제 일정의 폐점 장 다섯(V2 ⑦의 목록)만 진행 줄이 달라지는 DIFF(v2: T1 대응).

범위 밖: 매듭을 올리는 일과 연계 판(076~), 머리를 채우는 일(076c), 장 · 이야기의 글(077 — 날의 말이 어긋나면 2072대로 적기만 한다), 단 사다리를 펴는 일(2007), 상대 파일(버릇 · 단 · 가방 — 규칙 갈래), 실제 장 UI 장을 `OLD14`에서 실제 일정으로 되돌려 다시 찍는 일(글이 바뀌는 077과 함께 — BACKLOG에 한 줄).

## 설계 결정

2064. **문 칸의 후보와 고르는 규칙**(로드맵 2004 · 2006 v2 — **메인이 대신 고름**, 값은 임시이고 연계 계획이 매듭과 함께 다시 걷는다):
- 후보 둘(평판 · 해낸 수(앞 장 뒤) · 날 · 뜸 · 늦어도. 모두 `min_knots 0` · `requires_knots []`):

| 장 | G1 `draft`(2004 초안) | G2 `ch1early`(2006 v2) |
|---|---|---|
| 1 sheath | 20 · 12 · 8 · 0 · 16 | **24 · 9 · 5 · 0 · 16**(옛 1장 문 + 늦어도) |
| 2 hearing | 20 · 24 · 20 · 6 · 34 | 같음 |
| 3 ledger | 20 · 24 · 33 · 6 · 50 | 같음 |
| 4 scar | 20 · 24 · 46 · 6 · 66 | 같음 |
| 5 edict | 20 · 24 · 60 · 6 · 80 | 같음 |

- 데이터를 고치기 전에 걷기 도구의 `-Gates`(아래 C1)로 실제 일정 위에서 둘을 모두 걷는다(V1). 장 파일의 사본에 칸을 덮어 걷는다 — `OLD14`의 꼴이고 불러온 자원은 고치지 않는다.
- 고르는 차례:
  1. **G2**를 고른다 — 늘 해냄 · 늘 거절(declinekey) 손의 2~5장 `band`와 `bandend`가 OK, 늘 해냄 손의 `walkvia`가 모두 `gates`, 1장 첫날이 늘 해냄 · 늘 거절 7일차 안, 그리고 half · halfb의 2~5장 첫날이 G1보다 늦지 않을 때. 까닭: 2006 v2(1장이 1주차의 끝에 남고 1 · 2주차 이야기 스물둘이 2장까지를 채운다), 1장 열쇠의 본 단이 지금 잰 2단 그대로라 `sheath*`의 본 단계를 다시 재지 않는다(반반 손이 8~9일차에 만나는 3단은 `sheathtiers`의 판정 줄로 본다 — v2: D1 대응).
  2. 아니면 **G1** — 같은 기준(1장은 `band`의 8~10)을 지킬 때.
  3. 둘 다 늘 해냄 손의 기준을 못 지키면(위험 W2) 메인이 걸린 장의 칸 하나(`min_done` 또는 `min_day`)를 옮긴 셋째 후보를 `-Gates`의 덮어쓰기로 두 번까지 걷는다. 그래도 못 지키면 멈추고 보고한다.
- G2를 고르면 걷기의 띠 `tests/story_walk.gd`의 `BANDS` 1장 칸을 always [5, 7] · half [5, 9] · declinekey [5, 7] · fail [1, 16]으로 고치고(C2), 로드맵 2004의 띠 · 문턱 표의 1장 칸과 2006 147~148줄을 메인이 C4에서 고친다. G1이면 `BANDS`는 그대로다.
- 되돌리기 쉽다: 장 파일의 칸 다섯 × 다섯과 T407의 표.

2065. **반반 손의 `walkvia` 기준 — 판단과 넘김**(**메인이 대신 고름**):
- 판단의 길: V1의 실제 일정 100일 걷기(half · halfb)에서 `walkvia`와 새 줄 `walkshort`(아래 C1 — 늦어도로 열린 장마다 그 폐점의 평판 a/요구 · 앞 장 뒤 해낸 수 b/요구)를 읽는다.
- **가**: 고른 후보에서 half · halfb의 `walkvia`가 모두 `gates`이고 `band,half+halfb`가 OK → 075c의 완료 기준으로 둔다.
- **나**: `latest`가 하나라도 있으면 → **값을 낮추지 않는다**. 2004의 해낸 수 24는 반반 손의 하루 1.5(머리가 있는 날)로 잡은 값이고, 15일차 이후 머리가 0인 지금 맞추면 076c가 머리를 채운 뒤 반반 손이 띠보다 일러진다. `walkshort` 줄(어느 칸이 얼마나 모자랐나 — 평판인가 해낸 수인가)을 보고서 2번에 옮기고, "반반 `walkvia` `latest` 0 · `band,half+halfb` OK"를 076c의 완료 기준으로 넘긴다(C4: 로드맵 074의 076c 줄에 한 마디, HANDOFF 다음 줄). 모자란 칸이 평판이면 076c가 평판 문(2004 "낮게 둔다")을 함께 볼 거리로 적는다.
- 075b의 frame 실측(2063 — half · halfb 2~5장 `latest`)으로 보아 **나**가 될 공산이 크다. 이 경우에도 늘 해냄 · 늘 거절 손의 기준과 반반 손의 `bandend`(엔딩 ≤ 85 — 늦어도가 받는다)는 075c에서 지킨다.

2066. **장 데이터 테스트의 옛 문턱 자리**(075b 보고서 4번 "075c에 넘김" — **메인이 대신 고름**):
- T249 ①(620줄) · T257 ①(701줄) · T259 ①(777줄) · T261 ①(1146줄)의 문턱 단언 한 줄씩을 **뺀다**. 같은 ①의 다른 단언은 그대로다. 테스트 이름의 "문턱"은 "(문턱은 T407)"로 바꾼다. 까닭: 실제 장의 문 칸은 연계 계획마다 움직이므로 한 표(T407)에서만 본다 — 다섯 자리에 흩으면 매듭 하나에 다섯 줄을 고친다.
- ⑥(684줄 — 장 파일 다섯을 `load`)은 `_base_schedule.chapters`(`OLD14`의 사본)를 돌고, ⑤(761 · 855줄)는 `min_day`를 `Old14.OLD_GATES`의 그 장 값에서 읽는다. 까닭: 같은 줄의 `_first_seen_day(_base_schedule)`가 `OLD14`라 한 세계에서 견준다. 실제 일정 위의 같은 규칙은 T407 ③이 본다.
- 이 밖의 장 시나리오 줄은 0줄 변경(075b 2052).

2067. **T407 실제 장의 문 칸**(`tests/story_tests.gd` — `_first_met_errors` · `_first_seen`을 함께 쓴다. 로드맵 2006 v2 149줄):
- ① 실제 일정(`load(Session.SCHEDULE_PATH)`)의 `chapters` 다섯의 id 차례가 sheath · hearing · ledger · scar · edict이고, 장마다 `[min_reputation, min_done, min_day, gap_days, latest_day, min_knots]`가 상수 `REAL_GATES`(2064에서 고른 값)와 같으며 `requires_knots`가 비었다. 주석: "연계 계획이 매듭을 올리면 이 표의 한 줄을 함께 고친다".
- ② `min_knots` ≤ 상수 `KNOT_TARGET`(sheath 0 · hearing 0 · ledger 2 · scar 4 · edict 8 — 2004 · 2014의 누적 목표).
- ③ 2005 "먼저 만난다"를 실제 일정 위에서: `_first_met_errors(real)`가 비었고, 곁 이야기마다 그 상대가 실제 일정에 처음 서는 날 + 1 ≤ 그 장 `min_day` + `chapter_wait_days`(⑥의 규칙).
- ④ 장마다 `latest_day` ≥ `min_day`, `min_day` · `latest_day`가 장 차례로 커진다, edict의 `min_day` ≥ 60(엔딩 ≥ 60)이고 `latest_day` + `Walk.CH5_SPAN_LIMIT`(18) ≤ 98(엔딩 ≤ 100 — 2004 133줄).

2068. **장 의뢰 여덟의 새 단**(로드맵 2006 142~145줄 — **메인이 대신 고름**):
- 만나는 단은 장의 첫날 ~ 늦어도(곁은 + `chapter_wait_days`)이고, 그중 **판정하는 단**은 늘 해냄 · 반반 · 늘 거절 손의 장 첫날 띠(로드맵 2004 114~118줄, G2면 1장은 고친 `BANDS` — 2064)가 걸치는 단이다(v2: D1 대응). 늦어도로만 닿는 단(늘 못 해냄 · 다쳐서 못 해냄 손)은 수만 낸다.
- **본 단**(`tests/verify.ps1`의 본 단계 `-Tier` — C2): 세 손의 띠 날 수를 단마다 더해 가장 많은 단, 같으면 늘 해냄 손의 띠에서 더 많은 단(v2: D1 대응 — v1은 띠의 첫날의 단이었다). 본 단계의 곁가지(`wrong` · `rash` · `naive` · `blind` · `low` · `parry` · `beat` · `bite`)는 본 단을 따르고(띠가 있는지는 그 계획 그대로), `tiers` 단계는 판정하는 단의 줄을 본 단계의 띠로 판정하고 나머지 줄은 수만 낸다.
- 단의 날(근거 20줄): 아고스티노 1단 1~5 · 2단 6~7 · 3단 8~9 · 4단 10~11 · 5단 12~13 · 6단 14~, 코르넬리아 4단 17~18 · 5단 19~20 · 6단 21~, 세라피나 · 베아트리체 15~ · 굴리엘모 16~ 6단, 바스티아노 23~ 3단.

| 의뢰(상대) | 손의 띠가 걸치는 단(날 수: 늘 해냄 · 반반 · 늘 거절) | 본 단 · `-Tier` | `tiers` 단계 — 띠로 판정하는 줄 / 수만 |
|---|---|---|---|
| sheath_adele(05) G1 | [8,10] 3·3·4 · [10,14] 4·4·5·5·6 · [8,10] 3·3·4 → 3단 4 · 4단 4 · 5단 2 · 6단 1 | 3(같으면 늘 해냄 손) — 2 → **3** | `3,4,5,last` — 3 · 4 · 5 · 6 모두 판정 |
| sheath_adele(05) G2 | [5,7] 1·2·2 · [5,9] 1·2·2·3·3 · [5,7] 1·2·2 → 1단 3 · 2단 6 · 3단 2 | **2** 그대로 | `1,2,3,last` — 1 · 2 · 3 판정(2단 줄이 본 단계를 대신한다 — 본 단계는 다시 돌지 않는다), 6(늦어도 16)은 수만 |
| hearing_anselmo(08) | [20,23] 5·6·6·6 · [26,32] 6×7 · [20,26] 5·6×6 → 5단 2 · 6단 15 | 2 → **6** | `5,last` — 5 판정(늘 해냄 · 늘 거절의 20일차), last는 본 단과 같은 6(견줌만) |
| market_silvio(06, 곁) | 모두 6단 | 4 → **6** | `5,last` — 5는 수만(R05c-1의 기록) |
| ledger_serafina(04) | 모두 6단 | 5 → **6** | `5,last` — 5는 수만 |
| amends_leandro(07, 곁) | 모두 6단 | 5 → **6** | `5,last` — 5는 수만 |
| scar_nino(10) | 모두 3단 | 1 → **3** | `2,3` — 2는 수만 |
| guild_matteo(08, 곁) | 모두 6단 | 3 → **6** | `5,last` — 5는 수만 |
| edict_anselmo(10) | 모두 3단 | 2 → **3** | `2,3` — 2는 수만 |

- 판정: 그 장 계획의 띠(066 1627 · 068 1728 · 068b 1819 · 070 1838 · 071 1857)를 **본 단의 본 단계 · 곁가지와 `tiers`의 판정 줄**에 건다. 하나라도 밖이면 그 계획의 사다리(그 의뢰 `.tres`의 칸만, 의뢰마다 두 걸음까지)로 C3을 만들고 그 의뢰의 띠 단계와 `tiers` 단계를 함께 다시 돈다(V3′). 본 단은 안이고 판정 줄(곁 단)만 밖일 때는 한 걸음이 본 단을 띠 밖으로 밀면 그 걸음을 되돌린다(본 단이 앞선다 — 가장 자주 만나는 단). 두 걸음 뒤에도 밖이면 가장 가까운 값으로 두고 수를 그 장의 판(`docs/HANDOFF_BOARDS.md` — 계획 번호로 Grep)에 한 줄로 남긴다.
- 바스티아노 3단(`nino4` · `edict5`)은 071 결정 1867에서 재 두었지만 R05c 앞의 수라 본 단계 하나씩만 다시 돌려 견준다.
- **R05c-1**(`markettiers` 5단 82.9초): 새 띠의 2장(20일차 이상)에서 베아트리체는 6단뿐이다(15일차부터). 6단의 `market`이 068 1728의 띠 안이면 BACKLOG의 R05c-1을 "075c — 5단을 만나지 않음, 6단 N초 띠 안"으로 닫는다. 밖이면 1728의 곁 사다리.
- **R05c-2**(`matteo4rash` 100점 16): 6단에서 다시 잰다. (사) ≤ 6이면 닫는다. 밖이면 070 1838의 사다리 (사) — `guild_matteo.tres`의 `early_touch_penalty` 45 → 55(한 번) — 를 C3으로 밟고 `matteo4` · `matteo4wrong` · `matteo4rash`를 다시 돈다. 그래도 밖이면 수를 판 S-I에 두고 R05c-2는 열린 채 RM에 남긴다.
- **판 R5c와의 관계 — 사용자 답 없이 한다**: 075c는 의뢰 파일의 칸만 고치고 상대 파일은 건드리지 않는다(R05c 결정 1960 — 의뢰의 사다리는 R05c가 밟지 않는다, 그 둘은 BACKLOG에서 이야기 세션 몫이다). R5c-4의 답이 아고스티노 · 베아트리체 · 코르넬리아의 값을 바꾸면 그 규칙 계획이 제 움직일 단계(`matteo4*` 등 — 070 277줄)를 **075c가 바꾼 단으로** 다시 돌리고, 075c의 사다리 한 걸음이 지나치게 되면 그 한 칸을 되돌린다(값 하나 — 되돌리기 쉽다). R5c-1의 "다"(의뢰가 버릇을 끄는 칸 — R06의 코드)는 075c의 값과 겹치지 않는다.
- **판 R5c-4에 지금의 수를 붙인다**(v2: D2 대응): 판은 R05c-1 · R05c-2의 옛 수(5단 82.9초 · 100점 16)를 보여 주고 묻는데, 075c가 그 답보다 먼저 둘을 닫거나 사다리를 밟을 수 있다. C4에서 메인이 `docs/HANDOFF_BOARDS.md`의 R5c-4 줄(250줄 근처 — Grep `R5c-4`)과 그 판이 보고서 `docs/reports/R05c-habits.md` 4번을 가리키는 자리에 한 줄을 덧붙인다 — "075c 뒤: 2장에서는 베아트리체 5단을 만나지 않음(6단 `market` N초), `matteo4rash` 6단 100점 N(사다리 `early_touch_penalty` 45 → 55를 밟았음 | 밟지 않음)". 사다리를 밟았으면 같은 자리에 "R5c-4가 **가 맞다**(이 버릇 값으로 괜찮다)이면 075c의 `early_touch_penalty` 한 걸음을 되돌릴까 — 예 / 아니오"를 한 줄로 묻는다. 옛 수와 판의 물음은 지우지 않는다(사용자가 직접 답하는 판 — 결정 1962). 보고서 `R05c-habits.md` 자체는 규칙 갈래의 파일이라 고치지 않는다.

2069. **골든**(로드맵 2020 291줄 · 301줄):
- C1(걷기 도구만)은 골든 넷 SAME.
- C2(문 칸): 100일 골든 셋을 다시 쓴다(V2a). 보고서에 골든마다 처음 달라진 날을 적는다 — 그 앞은 같아야 한다(G1이면 1장 첫날 5일차 무렵부터, G2면 옛 2장 첫날 9일차 무렵부터). `OLD14` 42일 골든 셋은 `OLD_GATES`를 걸으므로 **SAME**이어야 한다.
- C3(장 의뢰 칸)이 생기면 두 골든 모두 다시 견준다. 사다리의 칸(자세 · 감점)은 걷기 손의 점수에 닿지 않아 SAME일 공산이 크다. DIFF면 `-Old14 -Days 42`와 100일을 다시 쓰고, 바뀐 줄이 그 의뢰의 판뿐인지 보고서에 적는다. 그 판단의 기준 셋(v2: tech 비차단): ① 처음 다른 줄의 날에 그 의뢰의 줄기가 그날 지은 줄 · 치른 판에 있다 ② 그 앞의 줄은 모두 같다 ③ 처음 다른 줄에서 달라진 칸이 소지금 · 평판뿐이다. 셋 중 하나라도 아니면 멈추고 보고한다.

2070. **저장 도구의 날과 스모크 다리**(로드맵 2021 · 9번):
- `tests/story_save.gd`: 장 N의 아침 = 2064에서 고른 장 N의 `min_day` − 1(평판 40 · 돈 100 그대로). 깃발은 앞 장 k마다 `story.done.<id_k>.<min_day_k>.kept.<E_k>`(갈래는 지금 상수 그대로 — `-Base` · `-Bent`도), `story.tally.<M_N>`. 해낸 수: M_1 = 1장의 `min_done`, E_k = M_k + 3(열쇠 · 곁을 친 몫의 어림), M_k = E_(k−1) + 장 k의 `min_done`. 다시 청함 `story.open.edict.<5장 min_day>.letgo.1` · `.base.1`. 늦어도에 걸리지 않음을 확인할 것: 아침 + 1 ≥ 앞 장 `min_day` + `gap_days`(두 후보 모두 참).
  - G1이면 아침 7 · 19 · 32 · 45 · 59일차, G2면 4 · 19 · 32 · 45 · 59일차.
- `tools/play-story-ch1.ps1`의 머리 주석(6~20줄)과 `tests/day_smoke.gd` 1180줄의 날 주석을 새 날로. 스모크의 이야기 다리는 `StorySave.day_of`를 따라 저절로 새 날을 돈다.
- **긴 일정의 다리**(새 — 다섯째 이야기 다리의 `_succeed()` 자리에서 이어 간다, 2주차 다리의 꼴): 30 · 60 · 98일차마다 임시 저장(`{day n, 평판 40, 돈 999, owned [], dice_seed 7}` + 깃발)을 심고 Continue →
  - 처음 화면의 `resume_day`가 n, 첫 카운터가 n일차 · 손님 하나 이상이고 손님의 의뢰가 모두 `schedule.day_for(n)`의 목록에 있거나 이야기의 의뢰(`TaleLine.find`)다(못 만난 1 · 2주차 이야기가 다시 서므로 정확한 줄은 보지 않는다).
  - 모두 돌려보내고 폐점: `story_opened`가 빈 글, 저장의 날이 n + 1.
  - 다음 아침 n + 1일차의 첫 카운터를 같은 규칙으로 본다. 98일차 다리에서는 `schedule.day_for(99) == schedule.days[91]`(92일차의 판)도 본다.
  - 임시 저장을 지우고 실제 저장이 그대로인지 본다. `DAY SMOKE 긴 일정 n일차 …` 줄을 찍는다.
  - 깃발(늘 해냄 손의 그날 — 어느 장도 그 폐점에 열리지 않게): 30 → 1 · 2장 끝(3장 `min_day` 33 > 31, 늦어도 50), 60 → 1~4장 끝 · 해낸 수 = 4장 끝의 수(5장의 앞 장 뒤 해낸 수 0, 늦어도 80 > 61), 98 → 1~5장 끝. 깃발은 `StorySave`의 같은 셈에서 짓는다.

2071. **커밋과 확인의 차례**(메모리 2GB 안팎 — 075b 결정 2061):
- C0 계획 · C1 걷기 도구의 `-Gates` · `walkshort`(데이터 0줄) · C2 문 칸 · T407 · 장 데이터 테스트 · 저장 도구 · 스모크 다리 · `verify.ps1`의 새 단(+ G2면 `BANDS`) · 100일 골든 · C3 장 의뢰의 사다리(필요할 때만) · C4 문서.
- C1을 먼저 두는 까닭: 고르기 전에 데이터를 건드리지 않는다(걷기가 후보를 사본으로 걷는다).
- **코드나 데이터를 고친 커밋마다 tests 조각 넷을 돌린다**(v2: T2 대응): C1은 V1 ④(306 — T407 전), C2는 V2 ①(307), C3은 V4 ①(307). C3의 사다리 걸음은 V3′에서 커밋 없이 밟고, 정해진 뒤 C3 하나로 커밋한다(v1의 C3a · C3b 나눔은 뺐다 — 걸음마다 tests를 돌리지 않으려고).
- tests는 `run_tests.ps1 -Only`의 조각 넷을 **전경에서** 돌린다(075b 보고서 2번의 경계: ① `project_tests`~`manuscript_tests` ② `counter_art_tests`~`feint_tests` ③ `sixth_opponent_tests`~`closing_tests` ④ `tale_tests`~`chain_tests`, 둘째부터 `-SkipImport`, PowerShell timeout 600000). 봇 단계는 **한 번에 하나**(`verify.ps1 -Stats -Only <단계>`), 스모크 · UI · 골든도 따로.

2072. **글의 날 말**(점검만): 1장이 8일차로 가면(G1) 1주차 글과 장 글의 날 말이 어긋날 수 있다. C2 구현자가 `data/story/*.tres` · 장의 이야기 여덟(`data/tales/` · `data/commissions/story/`)에서 "일차 · 이레 · 열흘 · 보름 · 첫 주 · 한 주 · 닷새 · 며칠"을 Grep해 목록을 보고한다. 075c는 글을 고치지 않는다 — 어긋나면 메인이 BACKLOG에 077(글 보강) 몫으로 한 줄.

## 작업 목록

구현은 Sonnet 구현자(worktree)가 하고, Godot를 돌리는 확인은 verifier의 V 단계다. V 단계마다 메인이 먼저 `tests/wait_turn.ps1 -Name story-075c -MaxWaitSec 0`을 백그라운드로 걸어 차례를 잡고, 끝나면(실패해도) `-Release`(CLAUDE.md 11장). verifier의 출력은 UTF-8 파일로 받고 판정 줄만 돌려받는다.

### 작업 0 — 바탕(메인)
- `git status`가 깨끗하고 HEAD가 `78ba893`(또는 075b 문서 뒤)인지, R05c가 나무에 들었는지(`git merge-base --is-ancestor 572cee5 HEAD`), `data/opponents`의 마지막 커밋(V3가 어느 버릇 값으로 재는지 보고서에 적는다).
- 두 나무에서 결정 2064~2072 · T407이 아직 0인지 다시 Grep.
- 아래 "규칙 갈래에 알릴 파일"을 HANDOFF의 알림 줄로 커밋.
- **V0**(verifier): `tests/verify.ps1 -Only ui -Shots <S0>` → UI 147장(바탕). 완료: OK.

### C1 — 걷기 도구의 `-Gates` · `walkshort`(데이터 0줄)
| 파일 | 할 일 | 확인 |
|---|---|---|
| `tests/story_walk.gd` | 상수 `GATE_SETS`(`draft` · `ch1early` — 2064의 표)와 정적 함수 하나: 일정과 명세 글을 받아 장 사본에 칸 다섯(평판 · 해낸 수 · 날 · 뜸 · 늦어도)을 덮은 새 `DaySchedule`을 돌려준다(`days` · `tales`는 같은 객체, 불러온 장 자원은 고치지 않는다 — `tests/old14.gd`의 꼴). 명세: 쉼표로 가른 낱말 — `=` 없는 낱말은 프리셋 이름(먼저 적용), `chN=a/b/c/d/e`는 N장 덮어쓰기. 새 줄 `walkshort,<손>,<장 id>,<날>,rep <a>/<요구>,done <b>/<요구>` — 장이 `latest`로 열린 폐점마다 그 폐점의 값(`walkvia`와 같은 자리에서 낸다). 구현 길(v2: tech 비차단): `_frame_close`에서 `via`를 구한 같은 `kept` 깃발로 `StoryLine.progress(...)`(`scripts/story/story_line.gd` 216~229줄)를 부르면 reputation · reputation_need · done · done_need가 나온다 | V1 ①② |
| `tests/story_walk_main.gd` | 인자 `--gates=<명세>`: `real`(105줄)을 덮은 사본으로 바꾸고 걷는 동안 쥔다. `-Old14` · `-WriteGolden` · `-CheckGolden`과 함께 쓰면 `_fail`, 그리고 `--gates`가 소리 없이 무시되는 `-Mode frame` · `only5` · `-NoStory`(108~114줄)와 함께여도 `_fail`(v2: tech 비차단). 쓰면 `INFO,gates,<명세>` 한 줄(쉼표 꼴 — 아래 거름에 걸리게) | V1 |
| `tests/run_story_walk.ps1` | `-Gates <글>` → `--gates=`. 출력 거름 정규식(65줄 — 줄머리 낱말 `walk` · … · `INFO` 바로 뒤에 쉼표를 요구하는 꼴)에 `walkshort`를 더한다 — `walk,`만 걸려 `walkshort,`는 지금 걸러진다(v2: tech 비차단, v1의 "고칠 것 없음"은 틀렸다) | V1 |

- 구현자에게: 새 이름(`GATE_SETS` · `walkshort` · `--gates`)을 Grep해 겹치지 않게, 기존 `walk` · `digest` · `band` 줄의 칸 0 변경(골든 SAME), 범위 밖에서 걸린 것은 고치지 말고 보고.
- **V1**(verifier): ① `tests/run_story_walk.ps1 -Mode base -Hands always,half,halfb,declinekey,fail,failhurt -Gates draft` ② 같은 손 `-Gates ch1early` — 둘 다 `band` · `bandend` · `band,half+halfb` · `walkvia` · `walkshort` 줄과 초를 그대로 옮긴다 ③ `tests/verify.ps1 -Only storygold,storygold100` → 둘 다 SAME(데이터 0줄) ④ tests 조각 넷(2071) → **306** ALL PASS, 조각마다 초(v2: T2 대응 — `story_walk.gd`를 `story_tests.gd` 5줄의 `Walk` preload와 `chapter_tests.gd` 102줄의 `Walk.walk`가 함께 쓴다. T407은 아직 없다).
- 메인: 2064 · 2065의 차례로 고르고 결정 줄에 "실행 — G1 | G2(까닭 한 줄), 반반 가 | 나(모자란 칸)"를 더한다. 2064의 3번이면 셋째 후보를 V1 ⑤로 걷는다(`-Gates "draft,ch3=…"` 꼴, 두 번까지 — v2: ④가 tests가 되어 번호를 옮김).
- 커밋 C1.

### C2 — 문 칸 · T407 · 장 데이터 테스트 · 저장 도구 · 스모크 다리 · 새 단 · 100일 골든
| 파일 | 할 일 | 확인 |
|---|---|---|
| `data/story/chapter_01.tres`~`chapter_05.tres` | 고른 후보의 `min_reputation` · `min_done` · `min_day` · `gap_days` · `latest_day`(`min_knots` 0 · `requires_knots` 빈 것 그대로). 글 · 갈래 · 열쇠 · 곁은 0줄 | T407 ① |
| `tests/story_tests.gd` | T407(2067)을 목록과 함수로 | T407 OK |
| `tests/chapter_tests.gd` | 2066 — 문턱 단언 넷 빼기, 이름 넷, ⑥ · ⑤의 세 자리 | T249 · T257 · T259 · T261 OK |
| `tests/story_walk.gd` | G2일 때만 `BANDS` 1장 칸(2064) | V2 ⑥ |
| `tests/story_save.gd` | 2070의 날 · 깃발 · 해낸 수 | V2 ② · ⑧ |
| `tools/play-story-ch1.ps1` | 머리 주석의 날(6~20줄) | 읽어서 |
| `tests/day_smoke.gd` | 1180줄 주석의 날, 긴 일정의 다리(2070 — `_plan_long` · `_drive_long` 등, 2주차 다리의 꼴, 정리는 `_finish`의 성공 · 실패 양쪽) | V2 ② |
| `tests/verify.ps1` | 2068 표의 본 단 `-Tier` 인자와 `tiers` 단계의 단 목록(159~205줄), 머리 주석(20~24줄)의 단. 단계 이름 · 수는 그대로(hearing 본 단은 v2에서 5 → **6** — D1) | V3가 뜸 |
| `tests/golden/story_walk_100.txt` · `tale_walk_100.txt` · `tale_walk_100_nostory.txt` | V2a가 쓴다 | V2 ⑤ |

- 구현자에게: 장 파일은 칸 다섯 줄만, 불러온 자원은 고치지 않는다, 2072의 Grep 목록을 보고에 넣는다, 위험 W1의 규칙(목록 밖 떨어짐)은 고치지 말고 보고 — 메인이 고른다.
- **V2**(verifier):
  ① tests 조각 넷(2071) → **307** ALL PASS, 조각마다 초.
  ② `tests/verify.ps1 -Only smoke` → OK, `DAY SMOKE 이야기 …` 다섯 장의 새 날과 `DAY SMOKE 긴 일정` 30 · 60 · 98일차 줄.
  ③ `tests/verify.ps1 -Only storygold` → `OLD14` 42일 SAME, 그리고 `tests/run_story_walk.ps1 -Mode base -Old14 -Days 42 -NoStory -Hands calm,hurt,decline` → nostory SAME.
  ④ V2a — 100일 골든 쓰기(075b V2a의 세 명령: `-Mode base -WriteGolden` · `-Mode base -NoStory -WriteGolden` · `-Mode base -Hands always -WriteGolden`) → `RESULT: OK` 셋. 쓰기 전 파일과 견줘 골든마다 처음 달라진 날(2069).
  ⑤ `tests/verify.ps1 -Only storygold100` → SAME.
  ⑥ `tests/run_story_walk.ps1 -Mode base -Hands always,half,halfb,declinekey,fail,failhurt`(`-Gates` 없이 — 실제 장 파일) → V1에서 고른 후보의 줄과 같다(G2면 `BANDS`를 고쳤으므로 1장 `band` 줄의 판정만 EARLY → OK로 다르다). 완료 기준 2의 판정 줄.
  ⑦ `tests/verify.ps1 -Only ui -Shots <S2>` → 147, S0과 기계로 견준다(v2: T1 대응). 장 이야기 UI는 모두 `OLD14` 위라 그대로지만, `tests/ui_shots.gd`의 `_real_first_day()`(931줄 — 실제 일정 + `story.prologue`)를 지나 폐점에 닿는 장은 폐점 장부에 `StoryText.closing_card`의 진행 줄 "평판 a/need · 해낸 일 b/need"(`scripts/economy/closing.gd` 153~156 → `story_text.gd` 120~130줄)를 그린다.
     - **G2**: 1장 평판 · 해낸 수가 옛 문과 같다(24 · 9) → **SAME 147**.
     - **G1**: 1장 need가 24/9 → 20/12로 바뀌어 아래 다섯 장이 DIFF일 수 있다 — 메인 결정 **(가)**: 그 장만 DIFF를 받아들인다(실제 문 칸이 보여야 할 장이다). 목록(이 파일을 쓸 때 Grep — `_real_first_day` 호출 944 · 964 · 1012 · 1059 · 1143줄 중 폐점에 닿는 것): `_closing_result_new` · `_closing_shop_locked` · `_closing_result_done` · `_closing_shop_done`(`_real_closing` 1058줄) · `_closing_tale_waiting`(`_tale_morning` 1142줄, 6일차). 카운터 · 정산 장(`_counter_injury_risk` · `_settle_injury_closed` · `_ward_*` · `_counter_tale_*`)과 `_tale_hand_day`(장 없는 제 일정)의 장은 SAME이어야 한다. 판정: DIFF가 이 목록 안뿐이고(shop 장은 진행 줄이 안 보이면 SAME이어도 된다), 바뀐 것이 진행 줄뿐인지는 새 `sonnet` 하위 에이전트가 S0 · S2의 같은 장을 두 장씩 견줘 판정 줄만 돌려준다(메인은 장을 Read하지 않는다). 목록 밖의 DIFF거나 진행 줄 밖이 바뀌었으면 멈추고 그 장의 일정부터 본다.
  ⑧ `tools/play-story-ch1.ps1 -Chapter N -NoPlay`(N = 1~5, 그리고 `-Chapter 5 -Retry -NoPlay` · `-Chapter 4 -Base -NoPlay`) → `RESULT: OK (written, not started)`와 `STORY SAVE OK` 줄의 날.
  ⑨ `git status --porcelain -- tests/golden` → 100일 셋만.
- 커밋 C2.

### V3 — 장 의뢰 여덟의 새 단(봇 판, 커밋 없음)
- 한 번에 하나: `tests/verify.ps1 -Stats -Only <단계>`(PowerShell timeout 600000). 먼저 띠로 판정하는 단계 — (G1이면 `sheath` · `sheathwrong` · `sheathrash`) · `sheathtiers`(G1 · G2 모두 — 판정 줄이 있다, v2: D1 대응) · `hearing` · `hearingwrong` · `hearingblind` · `hearingnaive` · `hearingtiers`(5단 줄 판정 — v2: D1 대응) · `market` · `sera3` · `sera3wrong` · `sera3naive` · `amends` · `amendswrong` · `amendsrash` · `matteo4` · `matteo4wrong` · `matteo4rash` · `nino4` · `edict5`. 그다음 수만 — `marketbite` · `markettiers` · `sera3tiers` · `amendstiers` · `matteo4tiers` · `nino4tiers` · `edict5tiers`(G1이면 `sheathbeat`).
- 단계마다 `stat,` · `score,` · `hold,` · `parts,` 줄을 옮긴다(`tiers` 단계는 단마다). 메인이 2068의 띠로 읽고, 보고서의 V3 표에 "단계 · 단 · 판정 줄인가(본 단 / 손의 띠의 곁 단 / 수만) · 수 · 띠 판정"을 적는다.

### C3 — 장 의뢰의 사다리(밖일 때만)
| 파일 | 할 일 | 확인 |
|---|---|---|
| `data/commissions/story/<그 의뢰>.tres` | 그 장 계획의 사다리 한 걸음(칸 하나 — 2068). R05c-2면 `guild_matteo.tres`의 `early_touch_penalty` 45 → 55 | V3′ |

- **V3′**: 그 의뢰의 띠 단계와 판정 줄이 있는 `tiers` 단계를 다시(한 번에 하나, 2068의 판정 — 걸음이 본 단을 밀어내면 되돌림). 걸음은 커밋 없이 밟는다(두 걸음까지).
- **V4**(C3이 있었을 때만, 커밋 전): ① tests 조각 넷(2071) → **307** ALL PASS, 조각마다 초(v2: T2 대응 — 장 의뢰 칸 하나로 T249~T261 ③④나 의뢰 공통 검사가 떨어질 수 있다) ② `tests/verify.ps1 -Only storygold` · `-Only storygold100`, V2 ③의 nostory. DIFF면 2069대로(기준 셋) 다시 쓰고(`-Old14 -Days 42` · 100일) 바뀐 줄을 적는다 ③ `tests/verify.ps1 -Only ui -Shots <S3>`를 S2와 견준다(그 의뢰가 보이는 장만 달라도 된다 — 장 이름을 적는다). 다시 쓴 골든은 C3에 함께.
- 커밋 C3(한 번).

### C4 — 문서(메인)
- `docs/DECISIONS.md`: 2064~2072 한 줄씩 + 실행 줄(고른 후보 · 반반 판정 · 사다리 걸음 · 골든의 첫 다른 날 · tests 초).
- `docs/rules/commissions.md` · `docs/rules/day-and-reputation.md`: 장의 문턱 · 늦어도 · 장 첫날이 걸린 줄(Grep "문턱" · "min_day" · "1장")을 새 값으로. 장 의뢰의 자세 칸 목록이 있으면 사다리 뒤 값.
- `docs/BACKLOG.md`: R05c-1 · R05c-2 갱신(닫음 또는 남은 수), 2072의 목록(있으면), 실제 장 UI 장을 실제 일정으로 되돌리는 일 한 줄, 그리고 "늦어도로 열린 장(늘 못 해냄 손 · 반반 손 일부)의 열쇠를 몇 단으로 만날지(의뢰의 `tier` 고정 등) — 076c · 손맛 판의 볼 거리" 한 줄(v2: design 비차단).
- `docs/HANDOFF_BOARDS.md`: 장 판들의 "빨리 보는 길"(Grep `play-story-ch1`)의 날을 새 날로, 사다리 밖으로 남은 수, 그리고 **R5c-4 줄의 덧줄**(2068 "판 R5c-4에 지금의 수를 붙인다" — v2: D2 대응).
- `docs/plans/074-story-expansion-roadmap.md`: G2면 2004 표의 1장 칸 · 2006 147~148줄, 2065가 **나**면 076c 줄의 완료 확인에 "반반 `walkvia` `latest` 0 · `band,half+halfb` OK(075c에서 넘김)".
- `docs/reports/075c-chapter-bands.md`(10장 형식): 완료 기준의 줄, `walkshort`, V3의 표(단계 · 단 · 판정 줄의 갈래 · 수 · 띠 판정 — V3), R05c-1 · R05c-2, 골든의 첫 다른 날, G1이면 UI DIFF 장의 목록과 판정 줄, 아래 알림.
- `docs/PROGRESS.md` 끝 · `CLAUDE.md` 9장 진행 줄("075c 끝, 다음은 076") · `docs/HANDOFF.md`(다음은 076 — **번호가 바뀌므로 커밋 뒤 멈추고 `/clear`를 청한다**).
- 커밋 C4.

## 완료 기준

1. T407 OK — 실제 장 다섯의 문 칸이 고른 후보(2064)이고 매듭 ≤ 목표, 실제 일정 위 "먼저 만난다" 참.
2. V2 ⑥: always · declinekey의 장 첫날 다섯과 엔딩이 `band` · `bandend` OK, always의 `walkvia`가 모두 `gates`. half · halfb는 2065의 **가**(같은 기준) 또는 **나**(`bandend` OK + `walkshort` 보고 + 076c로 넘김). fail · failhurt `bandend` OK(≤ 100).
3. V3: 띠가 있는 단계가 본 단(2068 — 손의 띠에서 가장 자주 만나는 단)에서, 그리고 `sheathtiers` · `hearingtiers`의 판정 줄(늘 해냄 · 반반 · 늘 거절 손의 띠가 걸치는 다른 단)이 그 장 계획의 띠 안, 또는 사다리 두 걸음 뒤의 수가 판에 있음(v2: D1 대응). R05c-1 · R05c-2가 BACKLOG에서 판정되고, 판 R5c-4의 줄에 075c 뒤의 수(와 사다리를 밟았으면 되돌림 물음)가 붙음(v2: D2 대응).
4. tests ALL PASS — C1 뒤 306, C2 뒤 307, C3이 있으면 그 뒤 307(조각 넷 합의 초를 적는다 — 283초의 1.5배 안, v2: T2 대응), 스모크 OK(이야기 다리 다섯 · 긴 일정 다리 셋), UI 147 — **G2면 SAME, G1이면 (가)**: DIFF가 V2 ⑦의 다섯 장 안뿐이고 바뀐 것이 진행 줄뿐(v2: T1 대응), `OLD14` 42일 골든 셋 SAME(C3이 닿았으면 2069의 기준 셋으로 다시 쓰고 까닭을 적음), 100일 골든 셋이 새 문으로 쓰이고 SAME.
5. 저장 도구 `-Chapter 1~5`(그리고 `-Retry` · `-Base`)가 새 아침을 쓴다.

## 위험

- **W1 목록 밖의 떨어짐**: 실제 일정을 걷는 테스트(`hold_tests` 357 · `week_tests` 240 · `pair_tests` 442 · `injury_tests` 152 · `tale_tests` 1133 · `tenth_opponent_tests` 140 · 336 등 — `load(Session.SCHEDULE_PATH)`)가 옛 1장 5일차 열림에 기대면 V2 ①에서 떨어진다. 옛 14일의 뜻이면 `OLD14`로(075b 2052 · 2060의 꼴, 단언 0줄), 실제 문 칸이 뜻이면 T407의 표를 읽게. 메인이 고르고 보고서 3번에 적는다.
- **W2 늘 해냄 손이 두 후보에서 모두 띠 밖**: 2064의 3번(셋째 후보 두 번까지). 머리가 없는 15일차 이후에 늘 해냄 손의 해낸 수가 날에 묶이지 않으면(하루 2 아래) 2장 이후가 늦어질 수 있다.
- **W3 긴 일정 다리의 손님 줄**: 못 만난 1 · 2주차 이야기가 다시 서서 그날 목록과 다르다 — 2070은 "목록에 있거나 이야기의 의뢰"만 본다. 그래도 흔들리면 깃발에 그 이야기들의 닫힘(`tale_closed.<id>`)을 더해 줄을 고정한다(구현자가 보고).
- **W4 판 R5c의 답이 V3 도중에 온다**: 규칙 갈래가 상대 파일을 고쳐 공용에 넣었으면 V3을 그 위에서 다시 시작한다(작업 0의 `data/opponents` 커밋을 다시 본다).
- **W5 메모리**: 백그라운드 verify가 중단되면 전경 · 한 단계씩(2071). 중단된 단계는 실패로 세지 않고 다시 돈다.

## 규칙 갈래에 알릴 파일(작업 0 — HANDOFF의 알림 줄로)

- `data/story/chapter_01.tres`~`chapter_05.tres`(문 칸), `tests/verify.ps1`(장 의뢰 단계의 `-Tier` 인자 — R05c의 움직일 단계가 이 인자로 돈다, 규칙 갈래가 `-Stats` 단계를 더하는 파일), `tests/day_smoke.gd`(긴 일정 다리 · 이야기 다리의 날), `tests/story_save.gd` · `tools/play-story-ch1.ps1`, `tests/chapter_tests.gd` · `tests/story_tests.gd`(T407), `tests/story_walk.gd` · `tests/story_walk_main.gd` · `tests/run_story_walk.ps1`(`-Gates`).
- C3이 생기면 `data/commissions/story/<그 의뢰>.tres`(특히 `guild_matteo.tres`의 `early_touch_penalty`, `market_silvio.tres`). **상대 파일(`data/opponents/`)은 075c가 건드리지 않는다.**
- 판 R5c의 답으로 아고스티노 · 베아트리체 · 코르넬리아의 값이 바뀌면 그 계획이 `sheath*` · `hearing*` · `market*` · `matteo4*`를 075c의 새 단으로 다시 재고, 075c의 사다리 한 걸음이 지나치면 되돌린다(2068).
- C4에서 `docs/HANDOFF_BOARDS.md`의 R5c-4 줄에 "075c 뒤" 덧줄(과 사다리를 밟았으면 되돌림 물음 한 줄)이 붙는다 — 옛 수와 물음은 그대로다(2068, v2: D2 대응).

## 알림(막지 않음 — 보고서 4번에)

- 076c 전까지 실제 게임에서 반반 손 꼴의 가게는 2~5장이 늦어도의 날(34 · 50 · 66 · 80)에 열릴 수 있다(2065 **나**일 때). 장 사이 열흘 남짓은 되풀이 여섯과 다시 서는 이야기뿐이다 — 손맛 판은 076c 끝(결정 2027).
- 15일차 이상의 개발용 옛 저장은 열린 장은 열린 채, 열리지 않은 다음 장은 새 문을 기다린다(2021).
- 메인이 대신 고른 것: 2064(후보와 고르는 차례 · 값), 2065(반반 기준을 낮추지 않고 076c로 넘김), 2066(문턱 단언을 T407 한 곳으로), 2068(새 단의 인자 · R05c-1 · R05c-2의 처리 — 판 R5c의 답 없이), 2070(저장 도구의 해낸 수 셈 · 긴 다리의 깃발).
- **꼭 사용자가 정해야 할 것은 없다.** 판 R5c는 여전히 사용자 몫이고 075c를 막지 않는다. 075c가 `guild_matteo`의 사다리를 밟으면 R5c-4에 "가 맞다이면 그 한 걸음을 되돌릴까"가 한 줄 더해진다 — 답이 "예"면 `early_touch_penalty` 55 → 45 한 칸과 `matteo4*`의 다시 재기, "아니오"면 그대로(2068, v2: D2 대응).

## 검토 대응

1회차(design REVISE D1 · D2, tech REVISE T1 · T2) → v2.

- **D1**: 2068을 고쳤다 — 판정하는 단을 늘 해냄 · 반반 · 늘 거절 손의 띠가 걸치는 단으로, 본 단을 띠 날 수가 가장 많은 단으로(hearing 5 → 6), 표에 단별 날 수와 `tiers`의 판정 줄 / 수만을 적음, 곁 단만 밖일 때의 사다리 규칙. 2064 1번(G2에서도 `sheathtiers`를 돈다), 목표 3, V3의 차례(`sheathtiers` · `hearingtiers`를 판정 묶음으로), C2의 `verify.ps1` 줄, 완료 기준 3.
- **D2**: 2068에 "판 R5c-4에 지금의 수를 붙인다" 절, C4의 `HANDOFF_BOARDS` 줄, 규칙 갈래에 알릴 파일, 알림의 끝 줄, 완료 기준 3.
- **T1**: V2 ⑦ — G2 SAME, G1은 메인 결정 (가)로 다섯 장(`_closing_result_new` · `_closing_shop_locked` · `_closing_result_done` · `_closing_shop_done` · `_closing_tale_waiting`)의 DIFF만 받아들이고 진행 줄뿐인지 sonnet 하위 에이전트가 판정. 목표 5, 완료 기준 4, C4의 보고서 줄.
- **T2**: V1 ④ tests 306(셋째 후보 걷기는 V1 ⑤로), V4 ① tests 307, 2071에 "고친 커밋마다 tests", C3을 한 커밋으로(C3a · C3b 나눔을 뺌), 완료 기준 4.
- 비차단(tech): C1 표 — 거름 정규식에 `walkshort`를 더하고 `INFO,gates,…` 꼴, `--gates`와 `-Mode frame` · `only5` · `-NoStory`도 `_fail`, `walkshort`의 구현 길(`StoryLine.progress`). 2069에 OLD14 골든 판단의 기준 셋. 비차단(design): C4의 BACKLOG에 늦어도로 열린 장의 열쇠 단 한 줄.
