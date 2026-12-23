# 계획 R13k — 진짜 판의 첫 피 다시 보기 ㄱ: 판 R17의 답이 없어도 되는 몫

- 계획 번호: R13k (로드맵 R13의 덧계획 — 같은 번호 R13이라 `/clear` 자리 아님, 200k 규칙만)
- 버전: v1.1 (2026-12-23)
- 고침 v1.1(메인 — 검토 1회차 design REVISE D1 · tech REVISE T1): **D1** D2 표 머리에 막는 규칙의 목록 한 줄 · `first_blood_usurer` · `return_baker` · `count_toll` · `fathers_sword_2` 줄에 ㄴ을 열린 갈래로(조건부 막힘의 까닭). **T1** check 명령의 `-Bots`에 기존 걸음 `r13jstraw` · `r13dspread`를 더함 · 확인 ①의 기대에 `(vs base: same)` · `n/a`일 때의 대체 확인 · W3의 감지 문구. 비차단 반영: `RELAY_SHARE_MAX`를 잰 값으로 위든 아래든 맞춤(D5 · 확인 ①), 사연 문장의 design 권고 둘은 작업 0 ⑤가 낱말 규칙을 본 뒤 고름("글" 절).
- 개발 단계: 6단계 끝 뒤 규칙 갈래 · 퀘스트 다양화 — 여섯째 묶음 "의뢰 재미"(로드맵 `docs/plans/R13-commission-play-roadmap.md`). 단계를 넘지 않는다.
- 작업 나무: `C:\godot\bravi-r02b`, 가지 `R13k-real-boards`(바탕 `df96564b` = R13j 끝)
- 검토: 둘 다(사연 · 조건의 가름 · 걷기의 문 — design, 새 시험 · 걷기 문 · 봇 도구 — tech)
- **나눔 제안**: 로드맵의 R13k를 둘로 가른다 — **R13k(이 계획, 지금)** = 판 R17의 답에 안 걸리는 몫, **R13k2(판 R17의 답 뒤, planner부터)** = 진짜 판에 가산 · 첫 닿음을 얹는 몫("R13k2에 넘기는 것" 절). 이 계획 안은 커밋 C1(데이터 · 시험) · C2(봇 도구 · 미리 잰 표)로 나누고 구현자 한 번 · 확인 한 번으로 돈다. 메인이 더 작게 원하면 C2를 덧계획 R13k1b로 떼어도 C1이 C2에 기대지 않는다.

## 근거

- 사용자 2026-12-23: "R13k부터 해줘" — 판 R17을 "안 해 봤다 — 그냥 진행". 그래서 판 R17은 열어 둔 채 답에 안 걸리는 몫만 하고, 판 R17의 물음(`docs/HANDOFF_BOARDS.md` 472~498 — R17-1~R17-12, 가산 · 첫 닿음 몫은 R17-1~R17-11)은 메인도 planner도 대신 고르지 않는다(결정 5424 · 5430 · 5435).
- 로드맵 37 · 321행(R13k 완료 기준 ①~④), E2 217~227(가산 셋 · W6 — 덤 판 ≠ 가산 판 · 첫 닿음 판에 가산 없음), E3 229~237(첫 닿음 · 75 · 흥정 판 제외 · "첫날과 첫선" ①~③ · 첫 피 판 스물 다시 보기 ㄱ ㄴ ㄷ ㄹ), E10 295~301(평범한 판 · 30일 몫), 363 · 367행(스토리 나무 경계 — `STORY_PENDING` 판 · 스토리 판 · 2막 판은 표만 넘김, 골든은 이 나무에서 다시 씀), W1 393 · W7 399.
- 판 R17의 답이 가는 곳(`HANDOFF_BOARDS.md` 497): R17-1 → 가산 ③을 남길지(빠지면 `BIG_FINISH` · `-BigFinish`를 거둠), R17-2 → 조건 글 "뜻대로" 줄, R17-3 → 가산 값(R13k 앞), R17-4 → 순간 줄 쓰기, R17-5~11 → 진짜 판 고름 · 75의 값 · 귀띔.
- 굳은 규칙(답과 무관 — 이 계획이 기대는 것): E3 v2.1 "첫날과 첫선"(1일차 에밀리오 ㄴ · 첫선은 3일차 뒤 · 머리 안 씀 · 1~30일 흥정 판에 첫 닿음 안 얹음), T596(`tests/first_touch_tests.gd` — 첫 닿음 판은 덧조건 · 덤 · 가산 · 짝 0, 머리 · 모자 없음, 75, 쌍둥이 A · B 깸, 첫 SUCCESS 줄 `FIRST_TOUCH_MISSED`, 몸통 하나 · 팔 하나는 못 씀), T590(`tests/intent_tests.gd` 355~371 — 가산 판은 덧조건 · 덤 · 짝 0, 첫 닿음 판 아님), T593(`moment_tests.gd` — 가산 판의 첫 해냄 줄은 INTENT_DONE).
- BACKLOG(`docs/BACKLOG.md` 1121~1163): R13d-1 · R13d-3 · R13e-1(판 R17), R13d-2 · R13e-3 · R13f-2 · R13f-4 · R13i-3 · R13j-3(R13k 몫), R13i-1(30일 몫), R13j-4(계획이 놓친 지킴 줄 — "걸리는 시험" 표에 미리).
- 앞 덧계획이 넘긴 것: R13g 계획 45 · 112 · 329행(`feather_cut` · `sister_hat`의 T572 빚은 R13k — 고치면 사본 `feather_cut_again` · `sister_hat_topple` · `sister_hat_fair`의 같은 문단도 같이 고치고 `STORY_PENDING`에서 함께 뺌, T598이 같이 듦을 봄. `first_blood` · `first_blood_again`은 칸 0), R13f 계획 185~187행(`REAL_TOUCH_TABLE` · 흥정 줄을 T596에 더할지 R13k가 고름 · `first_try`로 판마다), R13i 계획 61 · 386행(`LAZY_EXEMPT` 1 · 12), R13j 계획 247행(30일 몫 셋 · 몫 25% · 새 판 넷은 칸 0).
- 읽은 값(2026-12-23, `df96564b`):
  - T572 낱말(`tests/story_words_tests.gd`): 지정 부위 = 부위 낱말 + `ELSEWHERE`("다른 데" · "다른 곳" · "딴 데"), 첫 피 = `BLOOD_WORDS` + 머리 말("머리" · "얼굴"), 첫 닿음 칸이 있으면 `FIRST_TOUCH_WORDS`("첫 칼" · "처음 닿" · "처음 대") + 부위, 가산 = `BONUS_WORDS`("더 얹" · "더 드리" …) + 종류 낱말. 첫 문단의 귀띔 문장(`HabitTests.HINT_WORDS`를 품은 문장)은 빼고 찾는다. `STORY_PENDING` 19~27행(쉰넷) — 목록의 줄은 지금 걸려야 한다(② "이미 지난다 — 목록에서 빼라").
  - `feather_cut` · `feather_cut_again`(클라라 × 01, 모자 · `graze_penalty 0`)은 `ELSEWHERE`가 없다("그 사람 몸에 상처는 내지 말고요"). `sister_hat` · `sister_hat_topple` · `sister_hat_fair`(이네스 × 06, 모자 · `hit_penalty 30`)도 없다(둘째 문단 "살갗에는 상처를 내지 마세요" — 셋이 글자까지 같음). `sister_hat_s1_kept` · `s1_failed`는 둘째 문단이 따로 쓰였고 31일 뒤 꼬리(`tail_1` · `tail_3` · `tail_6` · `tail_b*`)에만 선다.
  - 흥정: `haggle_min_stars` 기본 1, 0이면 흥정 없음(`commission.gd` 32~34).
  - 걷기 문(`tests/story_walk.gd` 1259~1377): `RELAY_GATE_ON` · `LAZY_EXEMPT [1, 12]` · `RELAY_FLOORS` throw · hold · spar · pair 각 2 · `floor12_disarm` · `floor12_flourish`(12일차까지 ≥ 1, 1-30 실패) · `info_disarm` · `info_flourish` · `share`는 INFO. R13j 끝 실측: always `info_flourish 3` · `info_disarm 1`(R13j 보고서 44행), 몫 32%(R13i 29/90 — R13j 뒤 값은 작업 0이 못 잼, 확인 ①이 냄).
  - 봇: `run_duel_stats.ps1 -AddIntent only:<부위>|spread:<n>|big`이 의뢰 사본에 가산을 얹어 잰다(`duel_stats.gd` 327~335, 선례 `r13dtorsoappeal` — `verify.ps1` 554). 첫 닿음은 칸이 있는 의뢰에만 `touch,` 줄(`duel_stats.gd` 947~956) — 진짜 판에 칸 없이 잴 인자가 없다. 순간 줄의 빈도를 내는 줄은 없다(R13e-3).
  - 다음 빈 번호: 결정 **5516~**, 시험 **T636~**(작업 0 ②가 다시 Grep).

## 가름 — (가) 이 계획 · (나) R13k2 (결정 5516)

| 몫 | 가름 | 까닭(한 줄) |
|---|---|---|
| 첫 피 판 스물하나의 표 — 판마다 날 · 상대 · 흥정 · 덧조건 · 덤 · 쌍둥이 · 주인(규칙 / 뼈대), 지금 **막힌 갈래**와 그 규칙(D2) | 가 | 표의 칸은 데이터와 굳은 규칙(E3 v2.1 · T590 · T596)만 읽는다 — 답이 바꾸는 칸(어느 갈래를 고르나)은 비워 둔다 |
| 1일차 에밀리오(`first_blood` · `first_blood_again` · 문 자리 `first_blood_pre_gown`)를 ㄴ으로 박음(D4 ③) | 가 | 로드맵 v2.1 D1이 굳혔다 — 판 R17의 물음 밖 |
| E3 "첫날과 첫선"의 데이터 규칙(1~30일 첫 닿음 판은 흥정 0 · 1~3일 목록에 없음)을 시험으로(D4) | 가 | 굳은 규칙이고 지금 칸 있는 진짜 판이 0이라 빈 채로 통과 — R13k2가 판을 얹으면 그때 문다. R13f가 "흥정 줄을 T596에 더할지 R13k가 고름"으로 넘김 |
| `feather_cut` · `sister_hat`과 사본 셋의 T572 빚(D3) | 가 | 지정 부위의 "다른 데" 말은 가산 · 첫 닿음과 상관없이 빠져 있다. 가산 문장이 들어갈 **글자 자리를 남긴다**(≤ 245자) |
| 30일 몫: 관중 앞에서 3날을 실패 문으로 · 평범한 판 몫을 지금 값으로 못 박음(래칫) · 무장 해제는 INFO 그대로(D5) | 가 | 관중 앞에서는 이미 셋이고, 몫은 (나)가 판을 평범에서 빼는 쪽으로만 움직여 래칫이 (나)를 막지 않는다. 무장 해제 셋은 새 판이나 ㄹ이 있어야 해 (나) |
| 봇으로 미리 잼 — 첫 닿음 후보의 첫 빈틈 닿음(R13f-4) · 가산 ① ② 후보의 아는 손 · 순간 열쇠의 빈도(R13e-3)(D6) | 가 | 재기만 하고 판은 안 고친다. ③ 큰 칼질은 R17-1이 열려 있어 안 잰다 |
| 진짜 판에 가산 얹기(1일차 `feather_cut` ① / ③ — 첫날 쌍둥이 깨기, 첫 피 판의 ②, 그 사연 · INTENT_DONE 줄) | 나 | R17-1(③이 남나) · R17-2(조건 글 줄) · R17-3(값) · R17-4(순간 줄 — T593이 가산 판의 첫 해냄 줄을 요구) |
| 진짜 판에 첫 닿음 얹기(부위 · 75 · 귀띔 · 사연의 "첫 칼") · `REAL_TOUCH_TABLE` | 나 | R17-5(얹을지) · R17-6(75) · R17-7(다리 / 손등 첫선) · R17-8(귀띔) · R17-10 · 11 |
| 판마다 ㄴ / ㄹ의 고름(1일차 에밀리오 · 문 자리 사본 · 덤 판 둘 밖) | 나 | ㄹ을 고를지는 ㄱ · ㄷ이 남는지에 달린다 — 예: `dance_beat`는 덧조건을 빼고 ㄱ("첫 칼은 다리에 — 발장난")으로 갈지 ㄹ로 갈지가 R17-5 · 7의 답에 걸림. 애매해 (나) |
| `LAZY_EXEMPT` 1 · 12 풀기 · 몫 25%를 실패 문으로 · 무장 해제 30일 셋 | 나 | 1일차는 `feather_cut`의 가산(R17), 12일차 `boar_drive` · `dance_beat`는 둘 다 덧조건이 있어 가산 · 첫 닿음이 막혀 ㄹ이나 덧조건 빼기가 필요(위 줄), 25% · 무장 해제는 ㄱ · ㄷ · ㄹ이 판을 옮긴 뒤 |
| R13d-2(장기 판과 가산 ③ 판을 가까운 날에 두지 않음) · W1(같은 날 같은 가산 종류 둘 없음 · 아는 손 쌍둥이) | 나 | ③이 남는지(R17-1), 가산이 진짜 판에 선 뒤라야 셀 것이 있다 |

**(가)가 (나)의 자리를 막지 않는 법**: ① ㄴ으로 박는 판은 로드맵이 굳힌 셋뿐이고 다른 판의 갈래는 비워 둔다 ② 고친 사연은 문장 하나를 더 넣을 글자 자리를 남긴다 ③ 새 문 둘은 (나)가 움직이는 쪽(평범한 판이 주는 쪽 · 관중 앞에서가 그대로인 쪽)으로만 막는다 ④ 새 시험 T636은 굳은 규칙만 본다 ⑤ 봇은 판 데이터를 안 고친다.

## 목표와 범위

이 계획이 끝나면 확인할 결과:

1. **표**: 첫 피 판 스물하나마다 "지금 막힌 갈래 · 그 규칙 · 주인"이 서고(D2), R13k2는 답을 받으면 비어 있는 칸만 고르면 된다. 뼈대 몫 열둘의 표는 스토리 알림에 넘어간다.
2. **사연만으로 조건**: `feather_cut` · `feather_cut_again` · `sister_hat` · `sister_hat_topple` · `sister_hat_fair` 다섯이 T572를 지나 `STORY_PENDING`이 54 → 49줄(D3). 사본의 둘째 문단은 S0과 글자까지 같다(T598). 다섯 모두 245자 이하.
3. **1일차 에밀리오 박음 · 첫선 규칙**: 새 시험 T636이 ① `first_blood` 가족 셋은 가산 · 첫 닿음 칸 0 ② 칸 있는 진짜 판은 1~3일 목록에 없음 ③ 1~30일 목록에 서는 칸 있는 진짜 판은 흥정 0을 단언하고, 반증 셋이 문다(D4).
4. **30일 몫**: 1-30 창에서 관중 앞에서가 앞 셋에 선 날 ≥ 3(실패 문)과 평범한 판 몫 ≤ 지금 값(실패 문 — 래칫), always · door 둘 다 OK. 무장 해제는 INFO(D5).
5. **미리 잰 표**: 첫 닿음 후보 둘(`first_blood_poor` · `proxy_challenge`)의 다리 · 손등 첫 빈틈 닿음(`first_try`) · 아는 손 100점, 가산 후보 넷의 아는 손 가산 받음, 순간 열쇠 셋 판의 서는 빈도가 보고서에 선다(D6).
6. **그대로**: 일정 · 판의 종류 · 판 수 · 판 값(사연 다섯 줄 밖) 0줄 — 걷기 골든 · 이벤트 골든 same, `scripts/` 0줄.

범위 밖: 진짜 판에 가산 · 첫 닿음(R13k2), 판마다 ㄴ / ㄹ의 고름(박는 셋 밖), `LAZY_EXEMPT`, 몫 25%, 무장 해제 30일 셋, 31일 뒤 판 · `STORY_PENDING` 판 · 스토리 판의 데이터(표만 — 뼈대), 판 R17의 글.

## 설계 결정

### D1 — 가름 (5516)

위 "가름" 표. 판 R17의 답이 오면 R13k2가 planner부터 선다. 답이 오기 전에 판 R15 · R16의 답이 있으면 로드맵 4절대로 R12r · c를, 셋 다 없으면 메인이 사용자에게 "판 R17 먼저 / R13m부터"를 묻는다(W7 399).

### D2 — 첫 피 판 스물하나의 표 (5517)

주인: **규칙** = 1~30일 목록에 서고 `STORY_PENDING` · `story/` 밖, **뼈대** = 그 밖(사용자 지시 "31일 뒤와 스토리 판은 뼈대 몫", 로드맵 363). 쌍둥이 = T582 `LAZY_A_PERFECT` · `LAZY_B_PERFECT`에 듦. "막힌 갈래"는 굳은 규칙으로만 — 고름 칸은 R13k2. **막는 규칙은 셋뿐이다**(v1.1 — D1): ① 흥정이 서는 판(1~30일) → ㄱ 막힘(E3 233) ② 덧조건 · 덤 → ㄱ · ㄷ 막힘(T590 · T596) ③ 기본 자리는 하루 앞 셋에 하나(E3 237) → **ㄴ은 조건부** — `first_blood`가 ㄴ으로 박혔으니, 그 판이 서는 날의 앞 셋에 `first_blood`(또는 그 사본)와 같이 서는 날이 있으면 그 날에는 막힘. 앞 셋은 플래그로 거른 뒤에 정해져 목록만으로는 모른다 — R13k2가 걷기의 앞 셋으로 센다. 줄에 적히지 않은 갈래는 열린 것이다(ㄴ 포함).

| 판 | 의뢰인 × 상대 | 1~30일 목록 | 흥정 | 덧 · 덤 | 쌍둥이 | 주인 | 지금 정한 것 / 막힌 갈래 |
|---|---|---|---|---|---|---|---|
| `first_blood` | 에밀리오 × 01 | 1~27 | 3 | 0 · 순간 줄 | A · B | 규칙 | **ㄴ 박음**(E3 ① — T636 ①) |
| `variants/first_blood_again` | 같은 판 사본 | 2~27 | 3 | 0 | A · B | 규칙 | **ㄴ**(S0과 같은 값 — T598) |
| `variants/first_blood_pre_gown` | 문 자리 사본(90) | — | 3 | 0 | A · B | 뼈대 자리 · 규칙 값 | **ㄴ**(`same_as` first_blood — T636 ①) |
| `variants/first_blood_poor` | 토마소 × 01 | 2 · 4 · 5 · 7 | **0** | 0 | A · B | 규칙 | ㄱ 후보 — 단 2일차 목록에 있어 ㄱ이면 2일차에서 빼야(첫선 3일차 뒤 — T636 ②) |
| `variants/proxy_challenge` | 세라피나 × 04 | 9 | **0** | 0 | A · B | 규칙 | ㄱ 후보(라이벌 판 — 1~30일 흥정 0인 첫 피 판은 이 둘뿐) |
| `variants/first_blood_usurer` | 비토리오 × 03 | 2~29(단골 일곱) | 5 | 0 | A · B | 규칙(31일 뒤에도 섬) | ㄱ 막힘(흥정 — 1~30일), ㄴ(조건부 — 규칙 ③, 2~27일에 `first_blood`와 앞 셋에 같이 서는 날은 R13k2가 걷기로 셈) · ㄷ · ㄹ · "흥정을 끄고 ㄱ"은 R13k2 |
| `variants/return_baker` | 굴리엘모 × 02 | 8(`sided_baker`) | 1 | 0 | A · B | 규칙 | ㄱ 막힘(흥정), ㄴ(조건부 — 규칙 ③, 8일차 앞 셋) · ㄷ · ㄹ은 R13k2 |
| `variants/dance_beat` | 오르솔라 × 05 | 12(이야기 머리) | 3 | 금지(버릇) | A · B | 규칙 | ㄱ · ㄷ 막힘(덧조건 — T590 · T596, 흥정), ㄹ 또는 "덧조건 빼고 ㄱ / ㄷ"은 R13k2(`LAZY_EXEMPT` 12의 열쇠) |
| `variants/count_toll` | 레안드로 × 08 | 23 | 2 | 0 | A · B | 뼈대(`STORY_PENDING`) | 표만 — ㄱ 막힘(흥정), ㄴ은 조건부(규칙 ③ — 23일차 앞 셋) |
| `chains/fathers_sword_2` | 가스파로 × 07 | 24 | 3 | 0 | A · B | 뼈대(`STORY_PENDING` · 연계) | 표만 — ㄱ 막힘(흥정), ㄴ은 조건부(규칙 ③ — 24일차 앞 셋) |
| `variants/first_blood_usurer_pre_exam` | 문 자리 사본(87) | — | 5 | 0 | A · B | 뼈대 자리 · 규칙 값 | S0(`first_blood_usurer`)을 따름(`same_as`) |
| `variants/first_blood_usurer_s1_kept` · `s1_failed` | 비토리오 × 03 S1 | — (34~) | 5 | 0 | A · B | 뼈대 | 표만 |
| `chains/veteran_1` | × 07 (36) | — | 3 | 덧조건 | — | 뼈대 | 표만 — ㄱ · ㄷ 막힘(덧조건) |
| `chains/town_gown_1` | × 12 (38) | — | 3 | 0 | A · B | 뼈대(`STORY_PENDING`) | 표만 |
| `chains/wedding_2` | × 03 (61) | — | 3 | 0 | A · B | 뼈대(`STORY_PENDING`) | 표만 |
| `chains/relic_1` | 베네데토 × 14 (62) | — | 3 | 덤 | A · B | 뼈대 | 표만 — ㄱ · ㄷ 막힘(덤 — W6), 권고 ㄴ |
| `variants/draper_awning` | × 11 (63) | — | 2 | 0 | A · B | 뼈대 | 표만 |
| `variants/customs_dice` | 가스파로 × 08 (72) | — | 2 | 덤 | A · B | 뼈대 | 표만 — ㄱ · ㄷ 막힘(덤), 권고 ㄴ |
| `chains/physician_3` | × 05 (74) | — | 3 | 덧조건 | A · B | 뼈대 | 표만 — ㄱ · ㄷ 막힘(덧조건) |
| `story/market_silvio` | × 06 | — | 2 | 0 | A · B | 뼈대(`story/`) | 표만 |

- 표의 값은 작업 0 ⑥이 데이터로 다시 센다(틀리면 이 표를 보고서에서 고친다 — 계획은 그대로).
- 1~30일 규칙 판 일곱 가운데 R13k2가 고를 판은 넷(`first_blood_poor` · `proxy_challenge` · `first_blood_usurer` · `return_baker`)과 12일차의 `dance_beat`다. 다섯 모두 T572를 이미 지난다(사연 다시 읽기의 바탕 — 고칠 말은 갈래가 서야 생긴다).
- 1일차 앞 셋(`throw_match` · `first_blood` · `feather_cut`)의 쌍둥이는 `first_blood`가 ㄴ이라 `feather_cut` 쪽에서만 깬다(E3 ①) — R13k2.

### D3 — T572 빚: "다른 데는 상처" (5518)

- 지정 부위 판은 스침이 공짜(`graze_penalty 0`)이고 다른 곳의 유효타가 감점이라, 말은 "다른 데는 **건드리지** 말라"가 아니라 "다른 데는 **상처** 내지 말라"로 쓴다(BACKLOG R13b2-3 — `appeal_2`가 "건드리지 마시오"라 금하는데 스침 감점이 없어 어긋난 선례).
- `feather_cut` · `feather_cut_again`: 첫 문단 "칼을 섞는 거야 어쩔 수 없지만, 그 사람 몸에 상처는 내지 말고요." → **"칼을 섞는 거야 어쩔 수 없지만, 깃털 말고 다른 데는 상처 내지 말고요."** 둘 다 같은 문장(사본은 첫 문단이 S0과 다르기만 하면 된다 — T598, 이 문장 앞의 "지난번 일로…"가 그대로 다름). 둘째 문단 0줄. 귀띔 문장("공격이 자꾸 막히면…")은 안 건드린다.
- `sister_hat` · `sister_hat_topple` · `sister_hat_fair`: 둘째 문단 끝 "살갗에는 상처를 내지 마세요." → **"다른 데는 상처를 내지 마세요."** 셋이 글자까지 같게(T598). 첫 문단 0줄.
- `sister_hat_s1_kept` · `s1_failed`는 뼈대 몫이라 0줄 — `STORY_PENDING`에 남는다(알림).
- **글자 자리**: 다섯 모두 고친 뒤 **245자 이하**(R13k2가 "모자만 스쳐 주시면 더 드릴게요" 꼴 한 문장 ~20자 · "첫 칼" 꼴을 넣을 자리, T117 280자). 넘는 판이 있으면 그 판의 같은 뜻 구절을 줄이는 초안을 메인이 지시문에(작업 0 ⑤).
- `STORY_PENDING`에서 다섯 줄을 뺀다(54 → 49). 되돌리기 쉬움(문장 한 줄씩 · 목록 다섯 줄).

### D4 — 1일차 에밀리오 박음 · 첫선의 데이터 규칙 — T636 (5519)

새 시험 **T636**(`tests/first_touch_tests.gd`, "첫 닿음의 첫선(E3 v2.1): 1일차 에밀리오 칸 0 · 1~3일 목록 밖 · 1~30일 흥정 0 · 반증"):

1. `res://data/commissions/first_blood.tres` · `variants/first_blood_again.tres` · `variants/first_blood_pre_gown.tres`: `intent == null` · 본 조건 `FirstBloodCondition`의 `first_touch_parts`가 빔.
2. `data/commissions` 트리에서 첫 닿음 칸이 있는 판(T596과 같은 `_touch_cond_of`)의 줄기가 `data/day_schedule.tres`의 1 · 2 · 3번째 날 목록(`DayData.commissions` — 플래그로 거르기 전 전부)에 없다.
3. 같은 판이 1~30번째 날 목록 어디에 있으면 `haggle_min_stars == 0`.
4. 반증(사본만 — 로드한 자원은 안 고침): `r13f_touch_legs` 사본을 ② · ③의 도우미에 "2일차 목록에 있음"으로 넘기면 ②가 문다 · `haggle_min_stars = 1` 사본을 "5일차 목록에 있음"으로 넘기면 ③이 문다 · `first_blood` 사본에 `first_touch_parts = [LEGS]`를 넣으면 ①이 문다. 바탕(`r13f_touch_legs` 그대로 · 날 없음)은 어김 0을 먼저 단언.
- 도우미는 날 목록을 인자로 받는 순수 함수(`_first_line_problems(c: Commission, days_listed: Array[int]) -> Array[String]`)로 둬 본 줄과 반증이 같은 길을 탄다. 지금 칸 있는 진짜 판이 0이라 ② · ③은 빈 채 통과하고 INFO 줄 하나(`INFO T636 칸 있는 진짜 판 0`)를 낸다.
- 까닭: E3 "첫날과 첫선"이 "R13k가 판마다"로 남긴 규칙을 판보다 먼저 세워 R13k2가 판을 얹을 때 문다. "부위가 첫 빈틈에서 닿음"(E3 ③)은 시험이 아니라 봇 표(D6)로 — 대본은 상대 AI를 안 돌린다. "첫선의 부위"(다리 / 손등)는 R17-7이라 안 넣는다.

### D5 — 30일 몫의 문 (5520, 위임된 고름 — 메인이 대신 고름)

| 잣대 | 지금(always) | 이 계획 | 까닭 |
|---|---|---|---|
| 관중 앞에서 앞 셋에 선 날 | 3(INFO) | **≥ 3 실패 문**(1-30, always · door) | E10 · R13i-1의 "셋"에 이미 닿음 — R13j가 놓은 판을 지킨다 |
| 평범한 판 몫(`share`) | 32%(R13i — R13j 뒤 값은 확인 ①) | **≤ 지금 값 실패 문(래칫)** — 상수 `RELAY_SHARE_MAX` | 25%는 R13k2가 판을 평범에서 뺀 뒤. 래칫은 (나)가 움직이는 쪽을 안 막는다 |
| 무장 해제 앞 셋에 선 날 | 1(INFO) | INFO 그대로 | 셋으로 올리려면 새 판이나 ㄹ(첫 피 → 무장 해제)이 있어야 — R13k2 · 뼈대 |

- 구현: `story_walk.gd` `RELAY_FLOORS`에 `["flourish", 3]`(floors · has 사전에 `flourish` 열쇠가 이미 `has`에 있으니 `floors` 초기값에만 더함), `share` 줄을 `_relay_row`로(`bad` = 몫 > `RELAY_SHARE_MAX`), `info_flourish` · `info_disarm` INFO 줄은 그대로 남긴다(보고서 · 골든 비교의 꼴 유지). 머리 주석에 "R13k 30일 몫(5520)".
- door의 관중 앞에서 날이 3 미만이면(확인 ①에서 처음 보임) `flourish` 문은 always에만 걸지 않고 **그 줄을 빼고 INFO 그대로** 둔 뒤 보고서에 수(W2) — 문을 손마다 다르게 만들지 않는다.
- `RELAY_SHARE_MAX`는 처음 32로 두고, 확인 ①의 `walkrelay,*,1-30,share` 값이 32와 다르면 작업 7이 그 값(두 손 가운데 큰 값)으로 **위든 아래든** 맞춘다(v1.1 — 32는 R13i에서 잰 값이고 R13j가 1~30일 목록을 바꾼 뒤의 `share`는 아무도 안 쟀다. 래칫의 뜻은 "지금 값") — 보고서에 R13i와의 차이를 적는다. 멈춤은 작업 7 뒤 두 번째 어긋남에만.
- T626(`twin_alarm_tests.gd` — `relay_lines` 반증)에 둘: 관중 앞에서가 두 날뿐인 가짜 행 → `floor_flourish` FAIL, 평범한 판 몫이 한도 + 1인 가짜 행 → `share` FAIL. 문 꺼짐(`gate_on = false`)은 둘 다 INFO.

### D6 — 봇으로 미리 잼 (5521)

- 도구(테스트 쪽만, `scripts/` 0줄): `tests/duel_stats.gd`에 ① `--add-touch=<부위 번호,..>` — `--add-intent`(327~335행) 꼴로 의뢰 사본과 **본 조건 사본**(`conditions[0].duplicate()`)을 만들고 `first_touch_parts`를 넣는다(첫 피가 아니면 `stat,<값>,첫 피가 아님`으로 끝). 그 사본이 칸을 가지므로 기존 `touch,` 줄이 저절로 난다. 꼬리표 `,addtouch=<값>`. ② `--moments` — 판마다 `Commission.moment_words(record, score, tip_floor)`(`commission.gd` 87)의 열쇠와, `moment_lines` 줄마다 `holds(record, intent, conditions)`가 참인 판 수를 세어 끝에 한 줄 `moment,<이름>,<kind>,runs=N,fired=<열쇠>:<수>;..|none:<수>,holds=<열쇠>:<수>;..`. `tip_floor`는 정산이 쓰는 경제 규칙 값(작업 0 ⑦이 읽은 이름). 둘 다 안 주면 줄이 옛 그대로. `tests/run_duel_stats.ps1`에 `-AddTouch [string]` · `-Moments [switch]`(머리 주석 한 줄 ASCII).
- 걸음 열넷(`tests/verify.ps1` — 이름 표 · 인자 표 · 출력 거름, 아래 "봇 걸음" 표). 문은 두지 않는다 — **재기만** 하고 보고서에 표로. "선다"의 눈금은 로드맵의 봇 문 그대로 적어 둔다: 첫 닿음 아는 손 100점 ≥ 30/60 · `first_try` ≥ 30/60(E3 ③), 가산 아는 손 가산 받음 ≥ 30/60 · 평균 30~150초(E2).
- 안 재는 것: 게으른 손(대본 A · B가 팔 하나 · 몸통 하나라 ① ② · 다리 · 손등을 못 받는다 — R13d 60/0 · 56/0, R13f 0), 가산 ③(R17-1), `feather_cut` × ①(시험 판 `r13d_intent_hat`이 같은 클라라 × 바르톨로 1단으로 60/0 — 작업 0 ⑧이 값이 같은지만 견줌, 다르면 걸음 하나를 더함).

## 글 (D3의 초안 — 작업 0 ⑤가 글자 수를 셈)

- `feather_cut` 첫 문단 넷째 문장: "칼을 섞는 거야 어쩔 수 없지만, 깃털 말고 다른 데는 상처 내지 말고요." (`feather_cut_again`도 같은 문장)
- `sister_hat` · `sister_hat_topple` · `sister_hat_fair` 둘째 문단 셋째 문장: "다른 데는 상처를 내지 마세요."
- 낱말: 부위("깃털" · "모자") · `ELSEWHERE`("다른 데") — 귀띔 문장 밖. 숫자 0.
- design 권고(v1.1 — 비차단, 작업 0 ⑤가 T572의 낱말 규칙을 본 뒤 고름): ① `sister_hat` 셋은 "모자 말고 다른 데는 상처를 내지 마세요."(+5자, 앞 문장 "망신은 그쪽 몫" 뒤라 "다른 데"가 장소로 읽힐 수 있다 — 셋을 같은 글자로, T598) ② `feather_cut` 둘은 T572가 부위 낱말을 같은 문장에서 찾지 않으면 "칼을 섞는 거야 어쩔 수 없지만, 다른 데는 상처 내지 말고요."(앞 문장 "깃털만 잘라 주세요"와 겹침을 덞). 규칙이 같은 문장을 요구하면 초안 그대로.

## 걸리는 시험 (코드 · 데이터를 읽어 셈)

| 시험 | 보는 것 | 이 계획의 기대 | 닫는 법 |
|---|---|---|---|
| T572 ① ② ③(story_words) | 사연의 낱말 · 면제 목록 | 다섯이 지나 목록에서 빠짐(54 → 49), `sister_hat_s1_*`는 남아 걸림 | 실측 — 다섯 가운데 하나라도 빠진 묶음이 남으면 그 판의 글만 다시(D3의 뜻 안) |
| T598(regulars) | 사본의 판 값 · 둘째 문단이 S0과 같음 · 첫 문단 다름 | 그대로 지남(D3 — 사본과 S0을 같은 문장으로) | 실측 |
| T117 · T601 · T562 | 280자 · 문단 둘 · 쪽 나눔 · 말풍선 여유 | 지남(다섯 모두 ≤ 245) | 작업 0 ⑤ + 실측 |
| 귀띔(habit_tests) | 첫 문단에 `HINT_WORDS` | 그대로(귀띔 문장 0줄) | 손셈 |
| T593(moment) | 순간 줄 · `REAL_TABLE` | 그대로(`feather_cut` 줄 0줄) | 실측 |
| T596 · T636(first_touch) | 첫 닿음 데이터 규칙 · 첫선 | T596 그대로, T636 새로(D4) | 실측 |
| T590(intent) | 가산 데이터 규칙 | 그대로 | 실측 |
| T582(twin_alarm) | 게으른 손 만점 목록(래칫) | 0줄(글만 바뀜) | 실측 — 바뀌면 멈춤 |
| T624 · T625 · T626(walk · twin_alarm) | 걷기 문 · `relay_lines` 반증 | 새 줄 `floor_flourish` · `share`가 1-30에서 OK, 반증 둘(D5) · 기존 반증 그대로(③ 514~550행의 줄 글은 `floor12_*` · `lazy_exempt`만 봄) | 실측 — 줄 수를 세는 단언이 있으면 같은 꼴로 +1(작업 7) |
| 걷기 골든 · 이벤트 골든 · `MIX_PINS` | 날 목록 · 판 섞임 | **same**(일정 · 종류 0줄 — `walkrelay` 줄은 골든에 없음) | 실측 — DIFF면 멈춤 |
| R13j-4의 지킴 줄: T410 · T428 · T193 · T623 ⑤ · T527 · 상대별 의뢰 명단(T78 · T93 · T120 · T126 · T163) · T526 표 · 의뢰 트리 수(`sequence` · `provoke` · `timed` 시험의 `== N`) · `chapter_tests` ⑧ · T490 `ROW_COUNT` 236 | 일정 · 판의 종류 · 판 수 | **안 걸림**(판 0개 더함 · 종류 0 · 일정 0줄) | 실측 — 걸리면 손셈이 틀린 것이라 멈추고 보고 |
| check `-DryRun` 표 검사 | `verify.ps1` 걸음 · 출력 거름 · `impact.psd1` | 새 걸음 열넷이 이름 표 · 인자 표 · 거름에 다 있음 | 실측 |
| 봇 인자를 박은 시험(작업 0 ⑨가 Grep) | `run_duel_stats.ps1` 인자 · `duel_stats.gd` 인자 표 | 있으면 같은 꼴로 두 줄 | 실측 |
| UI 장 | 카운터의 사연 말풍선 | `feather_cut`(1일차 등) · `sister_hat`(15일차 둘레)의 사연이 찍힌 `counter-*` 장만 DIFF 허용 | 확인 ① — 그 밖의 DIFF면 멈춤 |

## 작업 0 — 바탕 · 번호 · 실측 (메인, 코드 0줄)

1. **바탕**: `git -C C:\godot\bravi-r02b log -1 --format=%h`가 `df96564b`, 가지 `R13k-real-boards`, 나무가 깨끗(이 계획 파일만 새로).
2. **번호**: 세 나무(`C:\godot\bravi-r02b` · `C:\godot\bravi` · `C:\godot\bravi-duel126`)의 `docs` · `tests` · `scripts`를 `\b55(1[6-9]|2[01])\b`와 `\bT636\b`로 Grep(한 나무씩). 0이면 결정 **5516~5521** · 시험 **T636**. 차 있으면 다음 빈 번호로 이 파일과 지시문을 바꾼다(보고서에 한 줄).
3. **이름**: `add-touch|AddTouch|--moments|r13k|RELAY_SHARE_MAX` — 세 나무의 `tests` · `docs`에 0줄.
4. **스토리 나무 견줌**(읽기만): R13j 계획 작업 0 ④ 꼴로 `merge-base`와 `diff --stat <바탕> <그때의 뼈대 가지> -- data/commissions/feather_cut.tres data/commissions/variants/feather_cut_again.tres data/commissions/variants/sister_hat.tres data/commissions/variants/sister_hat_topple.tres data/commissions/variants/sister_hat_fair.tres tests/story_words_tests.gd tests/first_touch_tests.gd tests/story_walk.gd tests/twin_alarm_tests.gd tests/duel_stats.gd tests/run_duel_stats.ps1 tests/verify.ps1` — 줄이 있으면 파일마다 한 줄씩 보고서 "합칠 때"에.
5. **글자 수**: 고친 다섯 사연을 PowerShell `("…").Length`로(줄바꿈 포함) — 모두 ≤ 245. 넘으면 그 판의 같은 뜻 구절을 줄인 초안을 지시문에.
6. **표 다시 셈**(D2): 스물하나마다 `haggle_min_stars` · `modifiers` · `extra_order` · 1~30일 목록(`data/days/day_01~30.tres`, 16 · 20 · 28은 머리 날 파일) · `LAZY_A/B_PERFECT` 줄을 Grep으로. 다르면 보고서에서 표를 고친다.
7. **단 · 값**: 봇 걸음의 `-Tier`를 상대 `from_day`로 센다(1단 = 첫 문턱 앞): 01 바르톨로 4 · 7일차, 04 세라피나 9일차, 03 로렌초 2 · 29일차, 02 브루노 8일차, 05 아고스티노 12일차, 09 멧돼지 12일차. 정산의 팁 문턱 이름(`EconomyRules.tip_floor` 꼴)을 `day_state.gd` 832행 둘레에서 읽어 지시문에.
8. **시험 판 견줌**: `data/trials/r13d_intent_hat.tres`의 상대 · 자세 · 모자 · 조건 칸이 `feather_cut.tres`와 같은지(가산 칸 · 글 밖). 다르면 봇 걸음에 `r13kfeatherhat`(`feather_cut` × `-AddIntent only:1`, `r13dhat`의 인자)을 더한다.
9. **박힌 봇 인자**: `tests`를 `add-intent|AddIntent|ListBots`로 Grep해 인자 목록을 글자로 박은 시험 · 표를 찾아 작업 5에 더한다.
10. **기존 걸음의 인자**: `verify.ps1`에서 `first_blood` · `throw_match`를 도는 걸음의 인자 줄을 찾아(던지기 손 `-Throw` 꼴) 봇 표의 "본" 칸을 채운다.

## 작업 목록

구현자(Sonnet) 한 번 — 작업 1~6. Godot · 커밋 안 함. 30KB 넘는 파일은 줄 범위만, 작업 나무(세션 폴더 밖)의 파일은 Edit 전에 그 범위를 한 번 Read. `scripts/` 0줄. 테스트 파일 고침은 이 한 번에 모은다(BACKLOG R13i2-4). 그 뒤 메인이 verifier에게 "확인" 절의 명령을 맡기고, 잰 값이 있으면 작업 7.

| # | 대상 | 할 일 | 완료 확인 |
|---|---|---|---|
| 1 | `data/commissions/feather_cut.tres` · `variants/feather_cut_again.tres` · `variants/sister_hat.tres` · `variants/sister_hat_topple.tres` · `variants/sister_hat_fair.tres` | D3 · "글"의 문장만 — `dialogue` 칸 안의 한 문장씩, 다른 칸 0줄 | `git diff --numstat` 파일마다 `1 1` · T572 · T598 PASS |
| 2 | `tests/story_words_tests.gd` | `STORY_PENDING`(19~27행)에서 `feather_cut` · `feather_cut_again` · `sister_hat` · `sister_hat_fair` · `sister_hat_topple` 다섯 줄기를 뺌(정렬 · 줄바꿈 꼴 그대로), 주석 0줄 | T572 ② PASS(빠진 판 B 수가 다섯 줄어 INFO 줄에) |
| 3 | `tests/first_touch_tests.gd` | D4 — 머리 주석(2행)에 "T636: 첫선(E3 v2.1, 결정 5519)", `list()`에 한 줄, 끝에 `t636_first_line`과 도우미 `_first_line_problems`. 날 목록은 `data/day_schedule.tres`를 `load`해 1~30번째 `DayData`의 `commissions` 경로로(목록 읽는 꼴은 `tests/relay_days_tests.gd`의 날 읽기를 Grep해 따름). `REAL_TOUCH_TABLE` 0줄 | T636 PASS · 반증 셋이 문다(바탕 어김 0 단언 포함) |
| 4 | `tests/story_walk.gd` · `tests/twin_alarm_tests.gd` | D5 — ① `RELAY_FLOORS`에 `["flourish", 3]` · `floors` 초기 사전에 `"flourish": 0` · 상수 `RELAY_SHARE_MAX := 32`(주석 한 줄 — 5520 래칫), `share` 줄을 `_relay_row(... "share", 몫, str(RELAY_SHARE_MAX), 몫 > RELAY_SHARE_MAX, gating)`로(줄 글 꼴 `walkrelay,<손>,<창>,share,<지금>,<한도>,<상태>` — 한도 칸이 `-`에서 숫자로 바뀜), `info_flourish` · `info_disarm` 줄 그대로 ② T626 반증 둘(D5 끝) — 기존 가짜 행 만드는 도우미를 그대로 씀 | T624 · T625 · T626 PASS |
| 5 | `tests/duel_stats.gd` · `tests/run_duel_stats.ps1` | D6 도구 — `--add-touch` · `--moments`(머리 주석 22~23행 꼴로 한 줄씩, 인자 읽기 288행 꼴, 사본 만들기 327~335행 꼴, `moment,` 줄은 `touch,` 줄(947~956) 꼴의 함수 하나). ps1은 `param` 두 칸 · `$userArgs` 두 줄(155행 꼴) · 머리 ASCII 주석 한 줄. 작업 0 ⑨가 찾은 박힌 표 | 안 주면 옛 줄 그대로(기존 걸음 출력 같음 — 확인 ①의 기존 봇 걸음이 없으니 `-DryRun` · 걸음 열넷이 돎으로 봄) |
| 6 | `tests/verify.ps1` | 봇 걸음 열넷(아래 표) — 이름 표 · 인자 표(`r13jballad` 뒤, ASCII 주석 `# Plan R13k decision 5521: pre-measure first touch / intent / moments on real boards (no data change).`) · 출력 거름(첫 닿음 여섯 `^(stat|score|touch),` · 가산 다섯 `^(stat|score|parts|intent),` · 순간 셋 `^(stat|score|moment),`) | `check.ps1 -DryRun` 표 검사 OK |
| 7 | (조건부 — 구현자 한 번 더, 메인이 값만 넘김) | ① `RELAY_SHARE_MAX`를 확인 ①의 값으로(32와 다르면 위든 아래든 — D5 v1.1) ② W2면 `["flourish", 3]`을 빼고 INFO 그대로 ③ T626 · T624의 줄 수 단언이 걸리면 같은 꼴로 +1. 다른 줄 0 | 확인 ② |

### 봇 걸음 (작업 6 — `run_duel_stats.ps1`, 모두 `-Opening 3 -Nine -Runs 60 -Early 0.2`)

| 이름 | 의뢰 | 다른 인자 | 볼 것(보고서 표의 칸) |
|---|---|---|---|
| `r13kpoorlegs2` | `variants/first_blood_poor.tres` | `-Tier 2 -AddTouch 5 -Counter low -Finisher low`(`r13flegs` 꼴) | 100점 · `first_try` · 평균 초 |
| `r13kpoorhand2` | 같음 | `-Tier 2 -AddTouch 4 -Counter hand -Finisher top`(`r13fhand` 꼴) | 같음 |
| `r13kpoorlegs5` · `r13kpoorhand5` | 같음 | 위 둘의 `-Tier 5`(7일차) | 같음 |
| `r13kproxylegs` · `r13kproxyhand` | `variants/proxy_challenge.tres` | `-Tier <작업 0 ⑦ — 9일차>`, 다리 · 손등 위 꼴 | 같음 — 04의 높이 바꿈 찌르기 · 물러섬이 첫 빈틈을 가리는가 |
| `r13kusurer1` · `r13kusurer6` | `variants/first_blood_usurer.tres` | `-Tier 1` / `-Tier <29일차> -AddIntent spread:3 -Counter spread`(`r13dspread` 꼴) | 가산 받음 · 100점 · 평균 초 |
| `r13kbaker` | `variants/return_baker.tres` | `-Tier <8일차> -AddIntent spread:3 -Counter spread` | 같음 |
| `r13kdance` | `variants/dance_beat.tres` | `-Tier <12일차> -AddIntent spread:3 -Counter spread` | 같음 — 덧조건(금지)이 있어 T590상 지금은 못 얹는 판이다. "덧조건을 빼고 ㄷ" 갈래의 값으로만 쓴다(보고서에 그 뜻) |
| `r13kboarhat` | `variants/boar_drive.tres` | `-Tier <12일차> -AddIntent only:1 -Counter hand -Finisher top`(`r13dhat` 꼴) | 같음 — 같은 까닭(덧조건)으로 "덧조건을 빼고 ①" 갈래의 값, 09의 `aim_table`이 모자를 막는가 |
| `r13kmomfirst` | `first_blood.tres` | `-Tier 1 -Moments` + 작업 0 ⑩의 본 인자 | `moment,` 줄의 열쇠별 서는 수 |
| `r13kmomfeather` | `feather_cut.tres` | `-Tier 1 -Moments -Counter hand -Finisher top` | 같음 |
| `r13kmomthrow` | `throw_match.tres` | `-Tier 1 -Moments` + 작업 0 ⑩의 던지기 인자 | 같음 — FELL_GUARDING · FELL_ATTACKING의 몫 |

- `r13kusurer1`의 `-Tier 1`과 `r13kusurer6`의 단은 "단골 일곱"의 처음과 끝. 가산 걸음은 아는 손만(D6 "안 재는 것").
- 작업 0 ⑧이 다르다고 하면 `r13kfeatherhat`을 더해 열다섯.

## 확인 (verifier에게 한 명령씩)

이 컴퓨터의 메인은 Godot 확인을 직접 돌리지 않는다 — verifier(Haiku) 한 번에 **한 명령**, 요약 줄만 받는다. 명령은 `C:\godot\bravi-r02b`에서. 백그라운드로 넘어가면 완료 알림마다 같은 명령을 다시(캐시에서 이어 감) — "턴을 끝내지 말고 `CHECK: OK` 또는 남은 단위 0의 `FAIL`까지"를 지시문에. 작업 6이 `Full` 목록의 `tests/verify.ps1`을 고치니 전부 돈다 — `PARTIAL`이 여러 번 나는 것이 정상. 봇과 `-Long`은 한 check로(BACKLOG R13i2-4). 같은 번호 R13의 덧계획이라 `-Full` 인자는 따로 주지 않는다.

**check 명령**: `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-r02b\tests\check.ps1 -Turn rules -Budget 240 -Long -Bots r13kpoorlegs2,r13kpoorhand2,r13kpoorlegs5,r13kpoorhand5,r13kproxylegs,r13kproxyhand,r13kusurer1,r13kusurer6,r13kbaker,r13kdance,r13kboarhat,r13kmomfirst,r13kmomfeather,r13kmomthrow,r13jstraw,r13dspread`

- **기존 걸음 둘**(v1.1 — T1): `r13jstraw`(`touch,` 거름 묶음 — verify.ps1 687행) · `r13dspread`(`intent,` 거름 묶음 — 686행)는 새 인자를 안 주는 옛 걸음이다. 요약의 그 걸음 줄이 **`(vs base: same)`**이어야 "인자를 안 주면 출력 그대로"가 선다(`Get-CompareText` — check.ps1 873~889). 바탕 기록이 없어 `n/a`가 나오면 대체 확인: 메인이 `git diff -- tests/duel_stats.gd`에서 새 길 전부가 `_add_touch != ""` · `_moments`에 묶여 있고 그 밖의 고친 줄이 0줄임을 본다(보고서 2번에 어느 길로 봤는지).

| # | 언제 | verifier에게 | 기대 요약 | 어긋나면 |
|---|---|---|---|---|
| ① | 작업 1~6 뒤 | check 명령 | 표 검사 OK · `import:` · `load:` OK · tests 전부 PASS(T572 · T598 · T636 · T596 · T590 · T582 · T593 · T624 · T625 · T626 · T117 · T601 · T562 · R13j-4 줄) · storygold · storygold100 · storygold500 **same** · 이벤트 골든 same · `walkpin` OVER · UNDER 0 · `storygold100.log`의 `walkrelay,always,1-30,*` · `walkrelay,door,1-30,*` 모두 OK(새 `floor_flourish` · `share` 포함) · 봇 열넷이 돎(줄이 남) · 기존 걸음 `r13jstraw` · `r13dspread`가 `(vs base: same)`(`n/a`면 위의 대체 확인) · ui DIFF는 "걸리는 시험" UI 줄의 장뿐 | 걷기 · 이벤트 골든 DIFF면 멈춤(일정 0줄이라 오를 까닭이 없다). `share`가 32와 다름(FAIL이든 OK든) → 작업 7 ①, `floor_flourish` FAIL(door) → 작업 7 ②. 기존 걸음 둘이 `diff` → W3. 그 밖의 FAIL은 "걸리는 시험"의 닫는 법 |
| ② | (작업 7을 했으면) | ①과 같은 명령 | ①과 같음 | 두 번째도 어긋나면 멈춤 |

- `walkrelay` 줄과 봇의 `touch,` · `intent,` · `moment,` 줄은 요약에 안 오른다 — verifier가 요약 끝 `logs:` 폴더의 `storygold100.log`(`walkrelay,*,1-30,` 줄)와 봇 로그를 걸러 돌려준다. 메인은 `share` · `floor_flourish` · `info_disarm` · `lazy_exempt`와 봇 표를 보고서에.
- DIFF 난 UI 장은 메인이 PNG를 읽지 않고 새 하위 에이전트(`sonnet`)에게 경로와 볼 것(말풍선 넘침 · 고친 문장이 보이는가 · 쪽 나눔)을 주어 판정 줄만 받는다.
- **커밋**(넷): 계획(검토 통과 뒤 메인) · **C1** — ① OK 뒤 "R13k C1: 첫 피 다시 보기 ㄱ — feather_cut · sister_hat과 사본 셋의 T572 빚(다른 데는 상처), STORY_PENDING −5, T636(1일차 에밀리오 칸 0 · 첫선 1~3일 밖 · 1~30일 흥정 0), 걷기 문 30일 몫(관중 앞에서 ≥ 3 · 평범한 판 몫 래칫 N)" · **C2** — "R13k C2: 봇 미리 잼 — duel_stats --add-touch · --moments, 걸음 열넷(판 데이터 0줄)" · 문서(아래 절). C1 · C2는 같은 확인 뒤 파일로 나눠 커밋한다.

## 문서 (메인, 코드 0줄)

- `docs/DECISIONS.md` 5516~5521(D1~D6 — 잰 값으로: 다섯 사연의 글자 수 · `STORY_PENDING` 49 · `share` 한도 · door의 관중 앞에서 날 · 봇 표의 수).
- `docs/rules/commissions.md`: 164행 "못 닿은 것"에 "관중 앞에서 1~30일 3날은 실패 문(R13k 5520), 몫은 지금 값 래칫 — 25%는 R13k2", 첫 닿음 절(145~149)에 "첫선 규칙(1~3일 목록 밖 · 1~30일 흥정 0 · 1일차 에밀리오 칸 0)은 T636".
- `docs/BACKLOG.md`: R13i-1 · R13j-3에 "관중 앞에서 셋 실패 문 · 몫 래칫(R13k 5520), 무장 해제 · 25%는 R13k2", R13f-4 · R13e-3에 "R13k가 미리 잼(보고서 R13k 봇 표) — 얹기는 R13k2"(줄을 지우지 않음 — 진짜 판에 얹은 뒤 잰다는 몫이 남음), R13f-2 · R13d-2 · R13i-3에 "R13k2", 새 줄 R13k-1(R13k2의 물음 후보 — 아래 "R13k2에 넘기는 것"의 ③).
- `docs/PROGRESS.md` 끝 · 보고서 `docs/reports/R13k-real-boards.md`(D2 표의 다시 셈 · 봇 표 · 작업 0 ②의 번호 · ④의 견줌) · `docs/HANDOFF.md` 규칙 갈래 문단(다음은 **판 R17의 답 → R13k2**, 같은 번호 R13이라 `/clear` 자리 아님 — 답이 없으면 W7의 물음) · 스토리 알림 블록에 아래 절.
- CLAUDE.md 0줄(R13m이 묶어서).

## 위험

- **W1 다섯 사연 가운데 T572가 아직 걸림**(귀띔 문장 · 낱말의 꼴): 그 판의 고친 문장만 "다른 곳" · "딴 데"로 바꿔 한 번 더, 그래도면 그 판을 `STORY_PENDING`에 남기고 보고(사본과 S0은 함께 — T598).
- **W2 door의 관중 앞에서 날이 3 미만**: door는 문밖을 보고 평범한 단골을 돌려보내 맞붙는 셋이 다르다 — `floor_flourish`를 넣지 않고 INFO(D5), 보고서에 두 손의 수. R13k2 · R13m이 다시 본다.
- **W3 봇 도구가 기존 걸음의 줄을 바꿈**: 안 주면 옛 그대로여야 한다 — check 명령에 든 기존 걸음 `r13jstraw` · `r13dspread`의 `(vs base: same / diff)` 판정으로 본다(v1.1 — T1, `n/a`면 diff 읽기). 둘 가운데 하나라도 `diff`면 구현자가 한 번 고치고, 그래도 `diff`면 C2를 되돌리고 C1만 커밋(C1은 C2에 안 기댄다).
- **W4 봇 시간**: 열넷 × 60판 — 네 세션이 차례를 나누면 한 시간을 넘을 수 있다(BACKLOG R13i2-4). 줄이려면 `r13kpoor*5` 둘을 먼저 뺀다(2단이 첫선의 날).
- **W5 판 R17의 답이 R13k를 뒤집음**: (가)는 답과 무관하게 남는다 — 다만 R17-5가 "첫 닿음을 거둔다"면 T636 ② ③은 빈 채로 남아도 되고(규칙은 맞음), R17-1이 ③을 거두면 걸음에 영향 없음(③은 안 쟀다).

## R13k2에 넘기는 것 (판 R17의 답 뒤 — planner부터)

| 몫 | 걸린 물음 | 이 계획이 남긴 바탕 |
|---|---|---|
| 1일차 `feather_cut`에 가산 ① 또는 ③ — 첫날 쌍둥이 깨기(사본 `feather_cut_again`에도 — T598), INTENT_DONE 첫 해냄 줄, 사연의 "더 드릴" 문장 | R17-1 · R17-2 · R17-3 · R17-4 | 글자 자리 ≤ 245(D3), `r13d_intent_hat` 60/0 |
| 첫 피 판에 가산 ②(`first_blood_usurer` · `return_baker` 후보) · W1(같은 날 같은 종류 ✕ · 아는 손 쌍둥이) | R17-2 · R17-3 · R17-4 | 봇 표 `r13kusurer*` · `r13kbaker` |
| 첫 닿음을 진짜 판에(`first_blood_poor` · `proxy_challenge` 후보, 부위 · 75 · 귀띔 · 사연 "첫 칼") · `REAL_TOUCH_TABLE` · `poor`를 2일차 목록에서 뺄지 | R17-5 · R17-6 · R17-7 · R17-8 · R17-10 · R17-11 | T636 · 봇 표 `r13kpoor*` · `r13kproxy*` |
| 흥정 판에 첫 닿음을 주려면 흥정을 끌지(1~30일 흥정 0인 첫 피 판은 둘뿐) | R17-5 · R17-6 | D2 표 |
| `dance_beat` · `boar_drive`(12일차 — 둘 다 덧조건이 있어 ㄱ · ㄷ이 막힘): ㄹ / 덧조건을 빼고 ㄱ · ㄷ / 그대로 — `LAZY_EXEMPT` 12 | R17-1 · 5 · 7 | 봇 표 `r13kdance` · `r13kboarhat` |
| `LAZY_EXEMPT` 1(위 `feather_cut`) · 평범한 판 몫 25%를 실패 문으로(래칫 `RELAY_SHARE_MAX`를 내림) · 무장 해제 30일 셋(ㄹ로 첫 피 → 무장 해제를 쓸지) | 위 줄들의 답 | D5의 래칫 · INFO 줄 |
| R13d-2(장기 판과 가산 ③ 판의 거리) | R17-1 | — |
| 진짜 판에 순간 줄 넓히기 | R17-4 | 봇 표 `r13kmom*` |
| 완료 기준 ① ③(로드맵 321 — 쌍둥이 · 평범한 판 몫 · 얹은 판마다 봇 60판) · 첫 피 판마다 고른 갈래와 까닭 표의 빈칸 | 위 전부 | D2 표 |

## 스토리 나무에 알릴 것 (메인이 HANDOFF 스토리 알림 블록에)

"R13k가 첫 피 판 다시 보기의 앞 몫을 했다(판 R17의 답 없이) — ① T572 `STORY_PENDING`에서 다섯 줄을 뺐다(`feather_cut` · `feather_cut_again` · `sister_hat` · `sister_hat_topple` · `sister_hat_fair` — 지정 부위 판에 "다른 데는 상처" 문장). 합칠 때 그쪽 목록에서도 빼야 T572 ②가 안 문다. `sister_hat_s1_kept` · `s1_failed`는 그쪽 글이라 목록에 남았다 — 같은 문장(둘째 문단 "살갗…" → "다른 데는 상처를 내지 마세요")을 쓰면 뺄 수 있다. ② 새 시험 T636(`first_touch_tests.gd`) — 칸 있는 진짜 판은 1~3일 목록 밖 · 1~30일 목록이면 흥정 0, `first_blood` 가족 셋은 칸 0(문 자리 `first_blood_pre_gown` 포함). 2막 판에 첫 닿음을 얹을 때 ① 첫 줄만 그쪽에도 걸린다(31일 뒤는 흥정 줄 밖). ③ 걷기 문 1-30 창에 `floor_flourish ≥ 3` · `share ≤ N`(래칫) — 그쪽이 1~30일에 평범한 판을 더하면 문다, 31일 뒤 창은 INFO 그대로. ④ 봇 인자 `-AddTouch` · `-Moments`(테스트 도구만). ⑤ 첫 피 판 가운데 그쪽 몫 열둘의 표(아래) — 지금은 막힌 갈래만, 고르는 칸은 R13k2 뒤에 다시 보낸다: `count_toll`(23 · 흥정 2 · `STORY_PENDING`) · `fathers_sword_2`(24 · 3 · 연계) · `first_blood_usurer_s1_kept` · `s1_failed`(34~ · 5) · `veteran_1`(36 · 덧조건 — ㄱ · ㄷ 막힘) · `town_gown_1`(38 · `STORY_PENDING`) · `wedding_2`(61 · `STORY_PENDING`) · `relic_1`(62 · 덤 — 권고 ㄴ) · `draper_awning`(63) · `customs_dice`(72 · 덤 — 권고 ㄴ) · `physician_3`(74 · 덧조건 — ㄱ · ㄷ 막힘) · `story/market_silvio`, 문 자리 사본 `first_blood_usurer_pre_exam`은 S0을 따름. 1~30일 밖의 첫 닿음 판은 E3의 흥정 줄 밖이지만 `haggle_full_pay_score 100`이면 75 → 보수 75% · 팁 17%(E3 233)라 흥정 판에는 얹지 않기를 권한다. ⑥ 합친 뒤 걷기 골든 · `run_event_digest.ps1 -Write`는 이 계획으로는 안 바뀐다(일정 0줄)."

## 사용자 결정 필요

없다 — 검토 앞에 물을 것도 없다. 판 R17의 물음은 열린 채 두고(대신 안 고름), 아래는 묶음 규칙대로 **메인이 대신 고름**(답에 따라 달라지는 것):

- **① R13k를 (가) · (나)로 가름**(D1): 가(권고) 지금 (가)만 하고 R13k2는 판 R17 뒤 / 나: R13k 전부를 판 R17 뒤로(이 계획을 접음 — 로드맵 191행 그대로). 나면 이 계획의 커밋 0, 메인이 W7의 물음으로.
- **② 30일 몫의 문**(D5): 가(권고) 관중 앞에서 ≥ 3 실패 + 몫 래칫 / 나: 둘 다 INFO 그대로(R13k2에서 한꺼번에). 나면 작업 4 · T626 반증 둘 · 문서의 그 줄을 뺀다.
- **③ 봇 미리 잼**(D6): 가(권고) 지금 열넷 / 나: R13k2에서 고른 판만. 나면 C2 · 작업 5 · 6 · W3 · W4를 뺀다(C1 그대로).
