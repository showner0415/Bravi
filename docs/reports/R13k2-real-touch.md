# R13k2 보고서 — 진짜 판에 가산 · 첫 닿음(판 R17의 답 뒤)

- 계획: `docs/plans/R13k2-real-touch.md` **v2**(규칙 갈래 여섯째 묶음 「의뢰 재미」)
- 날짜: 2026-12-24
- 나무 · 가지: `C:\godot\bravi-r02b` · `R13k2-real-touch`(바탕 `f9c5f157`)
- 커밋: 판 R17의 답 `44b77062` → 계획 v1 `05e89b46` → v2 `2689e04f` → C1 `a954ede5`(데이터 · 코드 · 시험) → C2 `629cc9c7`(걷기 · 봇) → 문서(이 커밋). 공용 · main에 안 듦, push 안 함.
- 결정 5522~5524(판 R17의 답) · 5525~5532(이 계획) · 새 시험 T637
- 검토: **2회**(상한) — 1회차 design REVISE(D1) · tech REVISE(T1~T7) → 새 planner가 v2 → 2회차 둘 다 APPROVE
  - D1: 첫 칼도 어긋나고 얼굴도 벤 판에서 정산 한마디가 까닭을 잘못 짚는다.
  - T1~T7: 값 70이 깨는 반증 줄 · `sequel_tests` 머리 줄 · T582 139행 · T637의 사본 규칙 · C1만으로는 확인이 안 됨 · UI 장 둘 · 걸음 자리 하나.

## 1. 한 일

사용자가 판 R17을 직접 해 보고 선택창으로 답했다(메인은 대신 고르지 않았다). 답 열둘과 "어긋난 점수 70"으로 이 계획이 섰다.

**판 R17의 답**(결정 5522~5524)

| 물음 | 답 |
|---|---|
| R17-1 큰 칼질 뒤 가산 | ㄱ 남긴다 |
| R17-2 "뜻대로" 줄 | ㄱ 도움이 됐다 |
| R17-3 가산 값 | ㄱ 갈 만했다 |
| R17-4 순간의 한마디 | ㄱ 짚었다 |
| R17-5 첫 칼의 자리를 생각했나 | ㄱ 그렇다 |
| R17-6 어긋난 75점 | ㄱ 가볍다 → 선택창에서 **70** |
| R17-7 · 8 첫선 부위 · 귀띔 | 상관없음 |
| R17-9 손님 말이 알려 줬나 | ㄱ 그렇다 |
| R17-10 어긋남이 내 탓으로 느껴졌나 | ㄷ 어긋난 적 없음 |
| R17-11 부위만 바꾼 판을 더 | ㄴ 조금 |
| R17-12 단골의 기억 | ㄱ 맞다 |

**첫 피 판의 갈래 표**(결정 5525 — ㄱ 첫 닿음 / ㄴ 그대로 / ㄷ 가산)

| 판 | 날 | 갈래 | 까닭 |
|---|---|---|---|
| `first_blood` 가족 셋 | 1 | ㄴ | 박음(5519) |
| `feather_cut` · `feather_cut_again` | 1 | ㄷ ① 모자로만 +13 | 첫날의 쌍둥이를 클라라 쪽이 깬다 |
| `first_blood_poor` | 2 | ㄴ | ㄱ이면 2일차 목록에서 빼야 하고 손님이 셋이 된다 |
| `first_blood_usurer` · `_pre_exam` | 8 · 87 | ㄷ ② 세 군데 +10 | 버릇 "세 번 스치면 뛰어든다"와 맞물린다 |
| `return_baker` | 8 | ㄴ | 8일차 목록에 ① · ②가 이미 있다(T637) |
| `proxy_challenge` | 9 · 16 · 23 | ㄱ 다리 | 흥정 0인 첫 피 판 |
| `dance_beat` · `boar_drive` | 12 | 그대로 | 덧조건 판 |

가산 ③(큰 칼질 뒤)은 진짜 판에 얹지 않았다. 연습 판 `r13d_intent_big`에만 남는다.

**어긋난 점수 70**(결정 5526)

- `FirstBloodCondition.first_touch_miss_score` 기본값 75 → 70. 판에는 안 적는다.
- 진짜 돈 규칙에서 보수 88% · 팁 60%. 70은 팁 문턱을 못 넘어 해낸 판이 아니다.
- 9일차 도전장(그날 배율 200%)의 평판: 바란 곳 +18, 어긋나면 +4.
- 순간 줄 `FIRST_TOUCH_MISSED`의 구간은 `band_for(70)` = PARTIAL.
- 새 함수 `first_touch_capped(record)`: 어긋났고 점수가 어긋난 점수와 같을 때만 참. 첫 칼 줄은 이때만 선다. 첫 칼이 머리 유효타면 40점이고 판의 `partial_line`(얼굴 이야기)이 선다.

**판 다섯**(결정 5527~5529)

| 판 | 칸 | 순간 줄 | 사연 |
|---|---|---|---|
| `feather_cut` | `intent` ONLY_PART 모자 +13 | INTENT_DONE 「…약속대로 더 얹었어요.」 | 247자 |
| `feather_cut_again` | 같음 | 같음 | 256자 |
| `first_blood_usurer` | `intent` SPREAD 3 +10 | INTENT_DONE 「…말한 대로 더 얹었소.」 | 199자 |
| `first_blood_usurer_pre_exam` | 같음 | 같음 | 199자(글자까지 같음) |
| `proxy_challenge` | `first_touch_parts` 다리 | FIRST_TOUCH_MISSED(`band = 1`) | 266자 |

**걷기**(결정 5530)

- `board_meta`: 가산 · 첫 닿음 판은 평범한 판이 아니다. 쌍둥이 셈이 가산을 본다.
- `LAZY_EXEMPT [1, 12]` → `[12]`.
- 평범한 판 몫 S: always 31 → **22**, door 21 → **18**. `RELAY_SHARE_MAX` 31 → 25(실패 문).
- `MIX_PINS`: 1-7 `plain` 8 → 6 · `plain2` 1 → 0 · `twin_a` 1 → 0, 8-30 `plain` 20 → 14.

**새 시험 T637**(`tests/intent_tests.gd`, 결정 5531)

- 1~30일의 같은 날 목록에 같은 가산 종류 둘 · 첫 닿음 둘 없음.
- 가산 판끼리 아는 손의 대본이 서로를 만점 + 가산으로 만들지 않음.
- 기억 · 문 자리 사본의 가산 칸이 S0과 같음. S0과 사본은 한 판으로 친다.
- 반증 넷.

변경한 파일:

- 코드: `scripts/commission/first_blood_condition.gd` · `scripts/commission/moment_line.gd`
- 데이터: `data/commissions/feather_cut.tres` · `variants/feather_cut_again.tres` · `variants/first_blood_usurer.tres` · `variants/first_blood_usurer_pre_exam.tres` · `variants/proxy_challenge.tres` · `data/trials/r13f_touch_legs.tres` · `r13f_touch_hand.tres`
- 시험: `tests/first_touch_tests.gd` · `intent_tests.gd` · `moment_tests.gd` · `sequel_tests.gd` · `twin_alarm_tests.gd` · `score_script_tests.gd` · `modifier_tests.gd` · `manuscript_tests.gd` · `ui_shots.gd`
- 도구: `tests/story_walk.gd` · `tests/verify.ps1`
- 문서: `docs/plans/R13k2-real-touch.md` · `docs/plans/R13-commission-play-roadmap.md`(E3 두 줄) · `docs/rules/commissions.md` · `docs/DECISIONS.md` · `docs/BACKLOG.md` · `docs/HANDOFF.md` · `docs/HANDOFF_HISTORY.md` · `docs/HANDOFF_BOARDS.md` · `docs/PROGRESS.md` · 이 보고서

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

모두 verifier가 돌렸다(메인은 요약만 읽었다). 나무는 C2 끝 트리다.

**확인한 것**

- `check.ps1 -Turn rules -Budget 240 -TestJobs 2` — **CHECK: OK**
  - tests A 102 · B 124 · C 143 · D 120 · S1 5 · S2 4 ALL PASS
  - smoke · counter · storygold 42 · storygold100 · opponent 57 · pattern 125 · ui 190 OK
- `check.ps1 … -Long -Bots <r13k2 열>` — **CHECK: OK**, 열쇠 `k1-5f07585`
  - storygold500 OK · storylong 3000 OK
  - walkrelay 1-30: share always 22/25 OK · door 18/25 OK, `plain_over` 0 · `lazy_a_over` 0 · `lazy_b_over` 0, `floor_*` OK
  - walkpin 1-7 · 8-30 모두 SAME
- 걷기 골든 다섯을 `-WriteGolden`으로 다시 썼다. `git diff -- tests/golden`은 비었다.
- 봇 60판(문: 아는 손 ≥ 30 · 게으른 손 ≤ 10 · 평균 30~150초 — 모두 넘음)

| 걸음 | 판 · 단 | 손 | 가산 받음 / first_try | 100점 | 평균 시간 |
|---|---|---|---|---|---|
| `r13k2feather` | 깃털 · 바르톨로 1단 | 아는 손 | 가산 60 | 60 | 85.0초 |
| `r13k2feather5` | 깃털 · 5단 | 아는 손 | 가산 59 | 59 | 94.8초(시간 초과 1) |
| `r13k2featherlazy` | 깃털 · 1단 | 게으른 손 | 가산 0 | 60 | 49.1초 |
| `r13k2usurer1` | 대금업자 · 로렌초 1단 | 아는 손 | 가산 53 | 59 | 45.6초(패배 1) |
| `r13k2usurer6` | 대금업자 · 6단 | 아는 손 | 가산 53 | 58 | 56.7초(패배 2) |
| `r13k2usurerlazy` | 대금업자 · 1단 | 게으른 손 | 가산 0 | 60 | 39.6초 |
| `r13k2proxylegs` | 도전장 · 세라피나 3단 | 다리 손 | first_try 60 | 60 | 49.6초 |
| `r13k2proxylate` | 도전장 · 6단 | 다리 손 | first_try 60 | 60 | 44.4초 |
| `r13k2proxyarm` | 도전장 · 3단 | 팔 손 | 어긋남 60 | 0(전부 70) | 27.8초 |
| `r13k2proxythrust` | 도전장 · 3단 | 찌르기 손 | — | 0(전부 70) | 49.2초 |

- 창 PNG 아홉 장의 눈 판정(새 `sonnet` 하위 에이전트) — 아홉 장 모두 OK, 넘침 · 잘림 · 깨진 겹침 없음.
  - `duel-far`: 조건 글 넉 줄이 상자 안.
  - `counter-proxy-challenge`: 사연 266자가 끝 문장까지 보임. 조건 글에 "어긋나면 70점까지".
  - `duel-first-touch-result`: 충족도 70 · "바란 곳(다리)이 아니라 70점까지" · 아쉬움 줄.
  - `settle-moment-feather`: 팁 줄 "팁 (뜻대로 +13) 38 / 38".

**확인 못 한 것**

- 창에서 손으로 해 본 사람이 없다. 도전장에서 첫 칼을 다리에 대는 맛 · 어긋난 70의 무게 · 깃털과 대금업자의 가산이 하루 안에서 어떻게 느껴지는지는 사용자가 본다.
- playtester는 안 돌렸다.
- `first_blood_usurer_pre_exam`(87일차)의 화면은 안 찍었다. 본판과 글자까지 같다.
- 눈 판정이 짚은 것 하나: 연습 결과판의 제목이 "포목상 에밀리오 —"로 줄표 뒤가 빈 채 찍혔다. 찍기용 상태인지 실제 화면도 그런지는 안 봤다(BACKLOG R13k2-6).

## 3. 설계 문서와 다르게 구현한 부분과 이유

- **걷기 골든이 안 바뀌었다.** 계획은 가산의 팁으로 돈 줄이 바뀐다고 봤다. 걷기의 점수 손은 결투를 하지 않아 가산 · 첫 닿음이 돈에 닿지 않는다. 골든 다섯은 다시 써도 same이었다.
- **좁은 시험을 골든 앞에 넣었다.** 계획의 차례는 골든 → 전체 확인이었다. 느린 컴퓨터라 다섯 파일만 먼저 돌려 옛 기대값 셋(T170 · T589 · T595)을 일찍 잡았다.
- **계획에 없던 시험 고침 여섯.** T170(도전장 봇을 다리 봇으로) · T589(진짜 판의 가산은 꼭 넷) · T595 ⑤(시험용 돈 규칙에서는 팁 0 — 진짜 돈 규칙 줄을 더함) · T490(시험 판의 75 → 70) · T507(조건 글 = 본 조건 + 뜻 줄) · T75(가산 판의 HUD 조건 글 넉 줄, 높이 한도 76). 모두 옛 기대값이었다(BACKLOG R13k2-5).
- **T596의 표 견줌.** 계획은 경로 전체를 견주라 했고, 구현은 `get_file()` 줄기로 견준다. 결과는 같다.
- **T75 · `MIX_PINS` · `RELAY_SHARE_MAX`는 메인이 직접 고쳤다.** 값 한 줄씩이고 잰 값을 그대로 박는 일이라 구현자를 다시 부르지 않았다.
- **UI에서 달라진 장은 일곱.** `select-spare` · `select-bastiano` · `select-rosanna` · `select-ferruccio` · `select-marzia` · `select-ugo`(각 넉 줄)와 `duel-first-touch-result`(두 줄). `select-*` 여섯은 계획의 기대 목록에 이름이 없었다 — 연습 고름의 판 카드에 "뜻대로" 줄 · 70이 실린 것이다. 요약의 "diff 26"은 장 수가 아니라 줄 수다.
- **87일차 문 자리 사본을 고쳤다.** "31일 뒤 판 0줄"의 예외다. `character_tests` ⑧이 S0과 글자까지 같게 요구한다(메인이 대신 고름, 결정 5528).

## 4. 사용자가 결정해야 할 것

1. **도전장의 평판.** 9일차 도전장에서 첫 칼이 어긋나면 보수 88% · 팁 60%에 더해 평판이 +18 → +4로 떨어진다. 사연은 돈("주머니를 덜겠습니다")만 말한다. 사연에 평판 쪽 말을 더할지(BACKLOG R13k2-3). 값 70은 사용자 답이라 건드리지 않았다.
2. **정산 한마디가 짚는 것.** 첫 칼도 어긋나고 얼굴도 벤 판은 얼굴 이야기만 한다(점수를 정한 까닭만 짚는다 — design 검토의 권고). 둘을 다 말하게 할지.
3. **87일차 문 자리 사본.** 본판을 따라 가산 ②를 얹었다. 스토리 나무와 합칠 때 같은 파일이 겹친다.
4. **가산 ③(큰 칼질 뒤).** 진짜 판에는 안 얹었고 연습 판에만 있다. R17-1 "남긴다"를 "거두지 않는다"로 읽었다. 진짜 판에도 세우고 싶으면 말해 주면 된다.
5. 판 R15 · R16의 물음은 그대로 남아 있다.

## 5. 다음 작업 제안

- **R13k3**: 순간 줄을 고치지 않은 1~30일 판에 넓히기(R17-4) · 무장 해제를 1~30일 앞 셋에 셋으로(지금 1날). planner부터, 검토 둘 다.
- 그 뒤 **R13m**(여섯째 묶음 점검)과 판 R18.
- 같은 번호 R13이라 `/clear` 자리가 아니지만, 이 세션의 컨텍스트가 커서 이 커밋 자리에서 끊는다.
