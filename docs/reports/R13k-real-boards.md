# R13k 보고서 — 진짜 판의 첫 피 다시 보기, 앞 몫(판 R17의 답 없이 되는 것)

- 계획: `docs/plans/R13k-real-boards.md` **v1.1**(규칙 갈래 여섯째 묶음 「의뢰 재미」)
- 날짜: 2026-12-23
- 나무 · 가지: `C:\godot\bravi-r02b` · `R13k-real-boards`(바탕 `df96564b`, R13j 끝)
- 커밋: 계획 `6a33f64a` → C1 `1781301a`(데이터 · 시험) → C2 `e1c28099`(봇 도구) → 문서(이 커밋). 공용 · main에 안 듦, push 안 함.
- 결정 5516~5521 · 새 시험 T636
- 검토: **2회** — 1회차 design REVISE(D1) · tech REVISE(T1) → 메인이 v1.1 → 2회차 둘 다 APPROVE
  - D1: D2 표의 두 줄에서 ㄴ 갈래가 근거 없이 빠졌다.
  - T1: 새 봇 인자를 안 줬을 때 출력이 그대로인지를 확인이 보지 못했다.
  - 차단 둘이고 통과 조건이 구체적이라 메인이 계획의 그 절을 고쳤다(결정 7110의 길).

## 1. 한 일

사용자가 "R13k부터 해줘"라 했고 판 R17은 "안 해 봤다 — 그냥 진행"이었다. 그래서 로드맵의 R13k를 둘로 갈랐다. R13k(이번)는 판 R17의 답에 안 걸리는 몫이다. R13k2는 진짜 판에 가산 · 첫 닿음을 얹는 몫이고 답 뒤에 planner부터 선다.

- **사연 다섯의 한 문장씩(T572 빚)**
  - `feather_cut`(218자) · `feather_cut_again`(227자): "그 사람 몸에 상처는 내지 말고요." → "다른 데는 상처 내지 말고요."
  - `sister_hat`(196자) · `sister_hat_topple`(208자) · `sister_hat_fair`(220자): "살갗에는 상처를 내지 마세요." → "모자 말고 다른 데는 상처를 내지 마세요."(셋이 글자까지 같다)
  - 모두 245자 이하다. R13k2가 문장 하나를 더 넣을 자리가 있다.
  - design 검토의 비차단 권고 둘을 받은 글이다. T572는 부위 낱말과 `ELSEWHERE`를 사연 어디에서든 찾는다.
  - `STORY_PENDING` 54 → 49.
- **새 시험 T636**(`tests/first_touch_tests.gd`, 결정 5519)
  - `first_blood` · `first_blood_again` · `first_blood_pre_gown` 셋은 가산(`intent`) · 첫 닿음 칸 0.
  - 첫 닿음 칸이 있는 진짜 판은 1~3일 목록에 없다.
  - 1~30일 목록에 서는 첫 닿음 판은 흥정이 열려 있지 않다.
  - 반증 셋. 지금 진짜 판에 첫 닿음 칸은 0이라 뒤 둘은 INFO만 낸다.
- **걷기 문**(`tests/story_walk.gd`, 결정 5520)
  - `RELAY_FLOORS`에 `["flourish", 3]`(1-30 창 실패 문).
  - 평범한 판 몫 래칫 `RELAY_SHARE_MAX = 31`.
  - 잰 값: always `share` 31 · door 21. `floor_flourish` 두 손 모두 3/3 OK.
  - `floor12_disarm` 1 · `info_disarm` 1은 INFO 그대로, `LAZY_EXEMPT` 1 · 12도 그대로(R13k2).
  - T626에 반증을 더했다(관중 바닥 셋 · 몫 셋).
- **봇 도구**(결정 5521)
  - `tests/duel_stats.gd` `--add-touch <부위 번호>` · `--moments`, `tests/run_duel_stats.ps1` `-AddTouch` · `-Moments`, `tests/verify.ps1` 걸음 열넷.
  - 인자가 없으면 출력은 그대로다.
  - `moment,` 줄의 꼴: `moment,<상대>,…,runs=N,fired=<열쇠>:<n>;…|none:<n>,holds=<열쇠>:<n>;…`
- 판의 종류 · 일정 · 판 수 · `scripts/`는 0줄이다.

변경한 파일:

- 데이터: `data/commissions/feather_cut.tres` · `variants/feather_cut_again.tres` · `variants/sister_hat.tres` · `variants/sister_hat_fair.tres` · `variants/sister_hat_topple.tres`
- 시험 · 도구: `tests/first_touch_tests.gd` · `tests/story_words_tests.gd` · `tests/story_walk.gd` · `tests/twin_alarm_tests.gd` · `tests/duel_stats.gd` · `tests/run_duel_stats.ps1` · `tests/verify.ps1`
- 문서: 계획 파일, `docs/DECISIONS.md` · `docs/rules/commissions.md` · `docs/BACKLOG.md` · `docs/PROGRESS.md` · `docs/HANDOFF.md` · `docs/HANDOFF_HISTORY.md` · 이 보고서

### 첫 피 판 스물하나의 표 (결정 5517)

계획의 D2 표를 옮겼다. **다시 세지 않음** — planner가 읽은 값 그대로다. R13k2의 planner가 고를 때 다시 센다.

주인은 둘이다. **규칙**은 1~30일 목록에 서고 `STORY_PENDING` · `story/` 밖인 판이고, **뼈대**는 그 밖이다. 쌍둥이는 T582 `LAZY_A_PERFECT` · `LAZY_B_PERFECT`에 드는 것이다.

막는 규칙은 셋뿐이다. ① 흥정이 서는 판(1~30일) → ㄱ 막힘 ② 덧조건 · 덤 → ㄱ · ㄷ 막힘(T590 · T596) ③ 기본 자리는 하루 앞 셋에 하나 → ㄴ은 조건부. 줄에 적히지 않은 갈래는 열린 것이다.

| 판 | 의뢰인 × 상대 | 1~30일 목록 | 흥정 | 덧 · 덤 | 쌍둥이 | 주인 | 지금 정한 것 / 막힌 갈래 |
|---|---|---|---|---|---|---|---|
| `first_blood` | 에밀리오 × 01 | 1~27 | 3 | 0 · 순간 줄 | A · B | 규칙 | **ㄴ 박음**(T636 ①) |
| `variants/first_blood_again` | 같은 판 사본 | 2~27 | 3 | 0 | A · B | 규칙 | **ㄴ**(S0과 같은 값 — T598) |
| `variants/first_blood_pre_gown` | 문 자리 사본(90) | — | 3 | 0 | A · B | 뼈대 자리 · 규칙 값 | **ㄴ**(T636 ①) |
| `variants/first_blood_poor` | 토마소 × 01 | 2 · 4 · 5 · 7 | **0** | 0 | A · B | 규칙 | ㄱ 후보 — 2일차 목록에 있어 ㄱ이면 2일차에서 빼야 |
| `variants/proxy_challenge` | 세라피나 × 04 | 9 | **0** | 0 | A · B | 규칙 | ㄱ 후보(라이벌 판) |
| `variants/first_blood_usurer` | 비토리오 × 03 | 2~29(단골 일곱) | 5 | 0 | A · B | 규칙 | ㄱ 막힘(흥정), ㄴ 조건부(③) · ㄷ · ㄹ · "흥정을 끄고 ㄱ"은 R13k2 |
| `variants/return_baker` | 굴리엘모 × 02 | 8(`sided_baker`) | 1 | 0 | A · B | 규칙 | ㄱ 막힘(흥정), ㄴ 조건부(③) · ㄷ · ㄹ은 R13k2 |
| `variants/dance_beat` | 오르솔라 × 05 | 12(이야기 머리) | 3 | 금지(버릇) | A · B | 규칙 | ㄱ · ㄷ 막힘(덧조건 · 흥정), ㄹ 또는 "덧조건 빼고 ㄱ / ㄷ"은 R13k2 |
| `variants/count_toll` | 레안드로 × 08 | 23 | 2 | 0 | A · B | 뼈대 | ㄱ 막힘(흥정), ㄴ 조건부(③) |
| `chains/fathers_sword_2` | 가스파로 × 07 | 24 | 3 | 0 | A · B | 뼈대 | ㄱ 막힘(흥정), ㄴ 조건부(③) |
| `variants/first_blood_usurer_pre_exam` | 문 자리 사본(87) | — | 5 | 0 | A · B | 뼈대 자리 · 규칙 값 | S0(`first_blood_usurer`)을 따름 |
| `variants/first_blood_usurer_s1_kept` · `s1_failed` | 비토리오 × 03 S1 | — (34~) | 5 | 0 | A · B | 뼈대 | 표만 |
| `chains/veteran_1` | × 07 (36) | — | 3 | 덧조건 | — | 뼈대 | ㄱ · ㄷ 막힘(덧조건) |
| `chains/town_gown_1` | × 12 (38) | — | 3 | 0 | A · B | 뼈대 | 표만 |
| `chains/wedding_2` | × 03 (61) | — | 3 | 0 | A · B | 뼈대 | 표만 |
| `chains/relic_1` | 베네데토 × 14 (62) | — | 3 | 덤 | A · B | 뼈대 | ㄱ · ㄷ 막힘(덤), 권고 ㄴ |
| `variants/draper_awning` | × 11 (63) | — | 2 | 0 | A · B | 뼈대 | 표만 |
| `variants/customs_dice` | 가스파로 × 08 (72) | — | 2 | 덤 | A · B | 뼈대 | ㄱ · ㄷ 막힘(덤), 권고 ㄴ |
| `chains/physician_3` | × 05 (74) | — | 3 | 덧조건 | A · B | 뼈대 | ㄱ · ㄷ 막힘(덧조건) |
| `story/market_silvio` | × 06 | — | 2 | 0 | A · B | 뼈대 | 표만 |

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

확인은 verifier가 돌렸다.

**확인한 것**

- `check.ps1 -Turn rules -Budget 240 -TestJobs 2 -Long -Bots <열여섯>` (걸음 열넷 + `r13jstraw` · `r13dspread`)
  - 확인 ① FAIL 한 건. `twin_alarm_tests.gd` 566행의 실패 글에 `%`가 그대로 들어가 포맷 오류가 났다. 메인이 `%%`로 고쳤다(한 글자, 구현자를 다시 부르지 않음). 같은 때 `RELAY_SHARE_MAX`를 32 → 31(잰 값)로 맞췄다.
  - 확인 ② **`CHECK: OK`**, 열쇠 `k1-0596fee`. tests A · B · C · D · S ALL PASS, smoke · counter · storygold 42 · 100 · 500 · storylong 3000 · opponent · pattern · UI 190 OK, 봇 열여섯 OK.
  - `-Full` 인자는 따로 주지 않았다(같은 번호 R13의 덧계획). `duel_stats.gd`를 고쳐 전부 돌았다.
- 걷기 골든(42 · 100 · 500 · 3000일) same, UI 190장 same(DIFF 0).
- 기존 봇 걸음 `r13jstraw`는 바탕과 same이다. `r13dspread`는 바탕 기록이 없어 n/a였고, 메인이 diff에서 기존 줄은 머리 주석 한 줄 밖에 안 바뀐 것을 봤다.

**봇 표**(60판씩, `-Opening 3 -Nine -Early 0.2`, 판 데이터 0줄 — 미리 잰 것)

첫 닿음. `first_try`는 첫 빈틈에서 바란 부위에 닿은 판이다. 모두 on 60 · missed 0 · 100점 60.

| 판 × 상대 | 단(날) | 다리 `first_try` | 다리 평균 초 | 손등 `first_try` | 손등 평균 초 |
|---|---|---|---|---|---|
| `first_blood_poor` × 01 바르톨로 | 2단(4일차) | 60 | 55.2 | 36 | 48.4 |
| `first_blood_poor` × 01 바르톨로 | 5단(7일차) | 60 | 56.1 | 35 | 52.0 |
| `proxy_challenge` × 04 세라피나 | 3단(9일차) | 60 | 49.6 | 60 | 27.3 |

가산. "가산 받음"은 아는 손이 가산을 받은 판(kept)이다.

| 판 × 상대 | 가산 | 단 | 가산 받음 | 100점 | 평균 초 | 덧붙임 |
|---|---|---|---|---|---|---|
| `first_blood_usurer` × 03 로렌초 | ② 고루 | 1단 | 53 | 59 | 45.6 | |
| `first_blood_usurer` × 03 로렌초 | ② 고루 | 6단(29일차) | 53 | 58 | 56.7 | |
| `return_baker` × 02 브루노 | ② 고루 | 5단(8일차) | 43 | 60 | 39.7 | |
| `dance_beat` × 05 아고스티노 | ② 고루 | 5단(12일차) | 30(kept_tip 8) | 2 | — | 평균 충족도 39.2 · 덧조건 감점이 든 판 58 |
| `boar_drive` × 09 멧돼지 | ① 그 부위로만 | 1단(12일차) | 57 | 57 | 105.8 | 시간 초과 3 · 덧조건 감점 0 |

`dance_beat`는 덧조건이 남은 채로 잰 값이다. "덧조건을 빼고" 갈래의 값이 아니다.

순간 열쇠.

| 판 | 열쇠 | 선 판 | 덧붙임 |
|---|---|---|---|
| `first_blood` | `untouched` | 60/60 | |
| `feather_cut` | `only_part` | 60/60 | holds에 `big_finish` 41 |
| `throw_match`(던지기 손) | `fell_attacking` | 60/60 | |

가산 ③(큰 칼질)은 R17-1이 열려 있어 재지 않았다.

**확인 못 한 것**

- 고친 사연 다섯을 창(카운터 말풍선)에서 본 사람이 없다. UI 찍기 190장이 same이라 그 판들의 카운터 장이 찍기에 없다. 글자 수 시험과 T572 · T598 · T117로만 봤다(BACKLOG R13k-3).
- 순간 열쇠의 게으른 손 빈도(BACKLOG R13k-4).
- D2 표의 다시 셈.

**스토리 나무 견줌**(작업 0 ④, 갈림점 `7a712c1b`, 가지 `story-129`)

| 이 계획이 고친 파일 | 그쪽 변경 |
|---|---|
| `tests/duel_stats.gd` | +3 |
| `tests/run_duel_stats.ps1` | 2 |
| `tests/story_walk.gd` | +623 |
| `tests/story_words_tests.gd` | 21 |
| `tests/verify.ps1` | 151 |
| 사연 다섯 · `first_touch_tests.gd` · `twin_alarm_tests.gd` | 0 |

## 3. 설계 문서(계획 v1.1)와 다르게 구현한 부분과 이유

1. 작업 0의 ⑤ ⑦ ⑧ ⑨ ⑩은 메인 대신 구현자가 했다. ⑥(D2 표 다시 셈)은 하지 않았다.
2. 작업 0 ⑦의 "03 로렌초 2 · 29일차"는 단의 문턱이 아니라 판이 서는 날이었다. 실제 문턱(`from_day`)은 7 · 9 · 11 · 13 · 15 · 33이다. 걸음은 1단과 6단(29일차)으로 잡았다.
3. `moment,` 줄에 `opening=` 칸을 넣었다(`touch,` 줄 꼴).
4. `--add-touch`는 틀린 부위 번호나 첫 피가 아닌 본 조건이면 `stat,` 한 줄을 내고 끝난다.
5. 걸음 `r13kfeatherhat`은 더하지 않았다. 시험 판 `r13d_intent_hat`과 `feather_cut`은 상대 · 무대 · 모자 · 조건 · 보수가 같다.
6. T626 반증은 계획의 둘이 아니라 단언 여섯이다(관중 바닥 셋 · 몫 셋).
7. `check.ps1`의 봇 캐시 거름(1401행 `$botKeep`)에 `touch` · `intent` · `moment`가 없다. 캐시 파일에 그 줄이 안 남아 실제로 돈 실행의 `logs:` 폴더에서만 읽힌다. 고치지 않았다(BACKLOG R13k-2, 도구 갈래 후보).

## 4. 사용자가 결정해야 할 것

1. **판 R17**(R17-1~12). 위 봇 표가 답의 재료다. 특히 바르톨로의 손등 첫 닿음은 36/60 · 35/60으로 첫 빈틈의 6할이다. 세라피나는 60/60이다.
2. (앞에서 이어짐) 판 R15 · R16, 앞 덧계획에서 넘어온 것(봇 띠 밖 둘 R13j-2 등)은 그대로다.

## 5. 다음 작업 제안

- 판 R17의 답 → **R13k2**(planner부터).
- 판 R15 · R16의 답이 와 있으면 R12r.
- 셋 다 답이 없으면 메인이 "판 R17 먼저 / R13m(점검)부터 — R13k2는 판 뒤"를 묻는다(로드맵 W7).

### R13k2에 넘기는 것

| 몫 | 걸린 물음 | 이 계획이 남긴 바탕 |
|---|---|---|
| 1일차 `feather_cut`에 가산 ① 또는 ③ — 첫날 쌍둥이 깨기(사본 `feather_cut_again`에도 — T598), INTENT_DONE 첫 해냄 줄, 사연의 "더 드릴" 문장 | R17-1 · 2 · 3 · 4 | 글자 자리 ≤ 245, `r13d_intent_hat` 60/0 |
| 첫 피 판에 가산 ②(`first_blood_usurer` · `return_baker` 후보) · W1(같은 날 같은 종류 없음 · 아는 손 쌍둥이) | R17-2 · 3 · 4 | 봇 표 `r13kusurer*` · `r13kbaker` |
| 첫 닿음을 진짜 판에(`first_blood_poor` · `proxy_challenge` 후보, 부위 · 75 · 귀띔 · 사연 "첫 칼") · `REAL_TOUCH_TABLE` · `poor`를 2일차 목록에서 뺄지 | R17-5 · 6 · 7 · 8 · 10 · 11 | T636 · 봇 표 `r13kpoor*` · `r13kproxy*` |
| 흥정 판에 첫 닿음을 주려면 흥정을 끌지 | R17-5 · 6 | D2 표 |
| `dance_beat` · `boar_drive`(12일차 — 둘 다 덧조건이 있어 ㄱ · ㄷ이 막힘): ㄹ / 덧조건을 빼고 ㄱ · ㄷ / 그대로 — `LAZY_EXEMPT` 12 | R17-1 · 5 · 7 | 봇 표 `r13kdance` · `r13kboarhat` |
| `LAZY_EXEMPT` 1 · 평범한 판 몫 25%를 실패 문으로(`RELAY_SHARE_MAX`를 내림) · 무장 해제 30일 셋 | 위 줄들의 답 | 래칫 · INFO 줄 |
| R13d-2(장기 판과 가산 ③ 판의 거리) | R17-1 | — |
| 진짜 판에 순간 줄 넓히기 | R17-4 | 봇 표 `r13kmom*` |
| 완료 기준 ① ③(로드맵 321 — 쌍둥이 · 평범한 판 몫 · 얹은 판마다 봇 60판) · 첫 피 판마다 고른 갈래와 까닭 표의 빈칸 | 위 전부 | D2 표 |
