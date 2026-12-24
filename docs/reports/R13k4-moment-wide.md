# R13k4 보고서 — 순간 줄 넓히기 ㄴ (앞 몫: 3~13일차 판 여덟)

- 날짜: 2026-12-24
- 계획: `docs/plans/R13k4-moment-wide.md` v2 (결정 5540~5546, 새 T 번호 없음 — T593 · T490 안)
- 가지: `R13k4-moment-wide`(`R13k3-moment-disarm` 끝 22222edc 위) — 계획 5135a2f1 → C1 ad36420b → C2(문서)
- 검토: 2회(상한 다 씀). 1회차 design REVISE(D1 · D2) / tech REVISE(T1 · T2) → 새 planner v2 → 2회차 design APPROVE / tech APPROVE. 2회차 비차단 둘은 메인이 받음(아래 3절).
- 공용 · main에 안 듦, push 안 함.

## 1. 한 일

남은 ㄴ 판 열여덟을 **R13k4(이른 날 여덟) · R13k5(나머지 열)**로 끊었다(5540 — 한 계획이면 봇 걸음 36 · 확인 7~10 부름 어림). 이 계획은 앞 여덟에 순간 줄을 둘씩 얹었다(`REAL_TABLE` 열다섯 → 스물셋).

| 판 | 종류 × 상대 | 날 | 줄 1 | 줄 2 |
|---|---|---|---|---|
| `straw_credit`(젬마) | 무장 해제 × 06 | 3 | UNTOUCHED 3 「그 여자 칼끝이 소매 근처에도 못 왔대요. 하나뿐인 단골이랑 얼굴 붉힐 일도 없겠어요.」 | PARRIED 3 「그 여자 칼을 받아넘기고 또 받아넘기셨대요. 밀짚 띠 엮는 손보다 바쁘셨겠어요.」 |
| `washer_ledger`(넬라) | 받아 주기 × 03 | 6 | PARRIED 4 「받아넘길 때마다 세라피나가 장부 넘기던 손을 멈췄대요. 비겁하단 줄은 쓸 데가 없었고요.」 | UNTOUCHED 9 「그날 입으신 옷은 빨래터에 가져와도 헹굴 데가 한 군데 없겠대요.」 |
| `after_hatter`(굴리엘모) | 끌어내기 × 03 | 7 | PARRIED 2 「모자 구긴 그자 칼을 두 번은 튕겨 내셨답죠. 그 양반이 그 얘기에 웃었습죠.」 | UNTOUCHED 3 「성나 뛰어든 칼이 반죽 치대듯 헛돌기만 했답죠. 그 양반 가게 문이 다시 열렸습죠.」 |
| `return_hatter`(베아트리체) | 대련 × 02 | 8 | PARRIED 3 「받아넘긴 그 양반 칼이 바람 맞은 모자챙처럼 휘청였다면서요? 씌운 모자엔 피 한 점 없고요.」 | UNTOUCHED 3 「모자는 투구면 족하다더니, 그 양반 칼은 투구 없는 당신을 끝내 못 건드렸잖아요?」 |
| `busker_song`(풀비오) | 관중 앞에서 × 06 | 9 | BIG_FINISH 「그 여자 큰 베기 끝에 한 칼로 끝내셨다죠. 제 노래 마지막 소절이 거기서 나왔어요.」 | UNTOUCHED 3 「그 여자 칼이 끝내 박자를 못 맞췄다죠. 구경꾼들이 후렴 삼아 헛칼을 세더래요.」 |
| `swarm_customs`(체칠리아) | 대련 × 08 | 10 | PARRIED 3 「검사관 칼을 세 번이나 받아넘기셨다지요. 봉인 찍던 손이 한동안 무디겠습니다.」 | UNTOUCHED 3 「검사관 칼이 몸에 내려앉을 자리를 끝내 못 찾았다지요. 우리 벌보다 날래셨습니다.」 |
| `customs_boots`(코르넬리아) | 끌어내기 × 03 | 11 | PARRIED 3 「받아넘긴 수가 셋은 된다고 들었소. 항구 법 문서 여백에 적어 둘 일이오.」 | UNTOUCHED 4 「검사해 보니 귀하 옷엔 그자 칼이 지나간 흔적조차 없소. 깨끗한 통관이오.」 |
| `porter_splash`(토마소) | 져 주기 × 02 | 11 · 13 | FELL_GUARDING 「몇 번 막아 내시다 무너지셨다니 짐꾼들이 브루노 나리 칼이 세긴 세다고 수군댑니다.」 | FELL_ATTACKING 「칼을 내미시다 쓰러지셨다니 나리가 장화 흙탕물 일은 잊으셨답니다.」 |

- **새 규칙 둘**(T593 `_key_pairing` + 반증 둘):
  - 5543 — 받아 주기 · 끌어내기 판의 UNTOUCHED `count`는 받아낼 수보다 크게(같으면 받아낼 만큼만 막은 기록으로 `success_line`을 단언하는 옛 시험 `week_tests` ③ · `sequel2_tests` ①이 깨진다).
  - 5542 — 무장 해제 판에는 BIG_FINISH 줄을 못 얹는다(그 열쇠는 유효타로 끝내야 참인데 무장 해제 판은 유효타면 40점이 깎여 SUCCESS에 못 선다 — tech T2).
- **줄의 규칙 덧붙임**(5542 — 계획 D2): 뜻 틀("몸 · 옷에 자국이 없다" · "칼이 빗나가기만 했다" · PARRIED 수 세기 꼴)도 판끼리 나눠 쓰지 않는다, **열쇠의 참만 말한다**(PARRIED는 받아넘긴 수만 센다 — 무엇을 받아넘겼는지 단정하지 않는다. 휩쓸기는 패리가 없다).
- T490에 `porter_bolt` "피 봄" 줄(60 · 60 — 100 − `hit_penalty` 40, `ROW_COUNT` 239, 5546 — BACKLOG R13k3-4 닫음).
- `bet_head`의 UNTOUCHED는 그대로(5545).
- `tests/verify.ps1`에 봇 걸음 `r13k4*` 열여섯(세 자리).

**고친 파일(열한 + 문서)**: `data/commissions/variants/` 여덟(`straw_credit` · `washer_ledger` · `after_hatter` · `return_hatter` · `busker_song` · `swarm_customs` · `customs_boots` · `porter_splash` — `moment_lines` · `ext_resource` · `load_steps`만), `tests/moment_tests.gd`, `tests/score_script_tests.gd`, `tests/verify.ps1`. 문서: `docs/plans/R13k4-moment-wide.md`, 이 보고서, `docs/DECISIONS.md`, `docs/rules/commissions.md`, `docs/BACKLOG.md`, `docs/PROGRESS.md`, `docs/HANDOFF.md`, `docs/HANDOFF_HISTORY.md`, 로드맵 37행. `scripts/` 0줄, `characters.md` 0줄, CLAUDE.md 0줄.

### 작업 0

- ① 여덟 판의 SUCCESS 정산 글을 단언하는 옛 시험: 계획 표 밖 0(W1 해당 없음).
- ② `--big-finish`는 `--provoke=recipe` · `--guard=read`와 함께 받아진다(`duel_stats.gd` 293) — `r13k4buskerbig`은 계획 그대로.
- ③ `r13k4splashmiss`는 `-Tier 7 -Finisher off -Miss 0.2`, `-Throw` 없음(`wrong_height` → `duel_bots` 392 → `duel_core` 541 `WRONG_GUARD`, 판의 `wrong_guard_suspicion 0`).
- ④ A 인자 여덟이 옮겨 온 걸음(`ledger` · `returnhat` · `swarm` · `r08fhatwise` · `r09gbootwise` · `r13bsplash` · `r13i2straw` · `r13i2crowd`)과 같고 `-Tier`가 D1 표와 같다.
- ⑤ 스토리 나무(`story-130`, 갈림점 7a712c1b)와의 견줌: 여덟 판 · `moment_tests.gd`는 그쪽 변경 0, `score_script_tests.gd`(+534) · `verify.ps1`(+151)은 그쪽도 고침 — 합칠 때 행의 합.

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

**확인(verifier, Haiku)** — `check.ps1 -Turn rules -Budget 240 -TestJobs 2 -Bots <r13k4 열여섯>` **OK `k1-d006d61`, 세 부름**(4분 49초 PARTIAL → 6분 49초 PARTIAL → 7분 08초 OK. 곁 · 스토리 세션과 차례를 함께 씀).
- tests A 89 · B 85 · C 127 · D 110 ALL PASS(T593 새 규칙 둘 · 반증 둘, T490 새 줄 포함) · smoke · counter(23) · storygold 42 · storygold100 OK(걷기 골든 same — 다시 안 씀) · opponent 57 · pattern 125 · ui 191 OK · 봇 열여섯 OK. `-Long` 안 씀(계획 D0 — 걷기 스크립트에 순간 줄이 0).
- T593이 실제 글꼴로 잰 가장 긴 줄: `return_hatter` 51자 · `washer_ledger` 49 · `straw_credit` 48 · `busker_song` 47 · `after_hatter` 46 · `porter_splash` 46 · `swarm_customs` 45 · `customs_boots` 41 — 모두 56자 안, 셈 높이 23(두 줄 안).

**잰 값 — 두 손 60판**(`moment,` 줄. 닿음 = 두 손 `holds` 합 ≥ 10, 갈림 = 어떤 열쇠에서 `fired` 차 ≥ 20. 문이 아니라 적기만):

| 판 | A 손(걸음) 100점 · `fired` | B 손(걸음) 100점 · `fired` | 줄 1 · 줄 2 닿음(`holds` 합) | 갈림(가장 큰 차) | 돈 부름 `logs:` |
|---|---|---|---|---|---|
| `straw_credit` | `r13k4straw` 60 · untouched 24 · parried 20 · none 16 | `r13k4strawjit`(`-Jitter 0.3`) 42(부분 14 · 0점 4) · parried 21 · untouched 10 · none 29 | UNTOUCHED 34 · PARRIED 78 | **안 갈림**(untouched 14) | 둘째 `…-141519-19496` |
| `washer_ledger` | `r13k4ledger` 57 · untouched 22 · none 38 | `r13k4ledgerparry` 35(0점 25) · parried 35 · none 25 | PARRIED 59 · UNTOUCHED 26 | 갈림(parried 35) | 둘째 / 셋째 `…-142245-14512` |
| `after_hatter` | `r13k4after` 52 · untouched 26 · none 34 | `r13k4afterparry` 33(0점 27) · parried 33 · none 27 | PARRIED 58 · UNTOUCHED 30 | 갈림(parried 33) | 셋째 |
| `return_hatter` | `r13k4return` 60 · untouched 60 | `r13k4returnparry` 48(부분 9 · 0점 3) · parried 48 · none 12 | PARRIED 58 · UNTOUCHED 66 | 갈림(untouched 60) | 셋째 |
| `busker_song` | `r13k4busker` 59 · big_finish 9 · untouched 7 · none 44 | `r13k4buskerbig` 55 · big_finish 55 · none 5 | BIG_FINISH 64 · UNTOUCHED 17 | 갈림(big_finish 46) | 셋째 |
| `swarm_customs` | `r13k4swarm` 60 · untouched 60 | `r13k4swarmparry` 59 · parried 59 · none 1 | PARRIED 60 · UNTOUCHED 83 | 갈림(untouched 60) | 셋째 |
| `customs_boots` | `r13k4boots` 48 · untouched 12 · none 48 | `r13k4bootsparry` 24(0점 36) · parried 24 · none 36 | PARRIED 58 · UNTOUCHED 13 | 갈림(parried 24) | 셋째 |
| `porter_splash` | `r13k4splash`(`-Throw ready`) 60 · fell_attacking 60 | `r13k4splashmiss`(`-Miss 0.2`) 24(부분 36) · fell_guarding 32 · none 28 | FELL_GUARDING 60 · FELL_ATTACKING 60 | 갈림(fell_attacking 60) | 셋째 |

- **줄 열여섯 모두 닿음, 판 일곱 갈림 · `straw_credit` 하나 안 갈림.** `straw_credit`는 두 손이 같은 길(받아넘겨 무장 해제)을 걷고 흔들림만 달라 UNTOUCHED 24 대 10 · PARRIED 20 대 21이다 — 2회차 tech 비차단이 미리 짚은 꼴(PARRIED `count 3`이 해낸 판 대부분에서 참: `holds` 44/60 · 34/42). BACKLOG R13k4-2.
- `porter_splash`의 B 손은 계획의 어림("SUCCESS에 못 닿아 `none`에서만 갈림")과 달리 FELL_GUARDING이 32판 섰다 — 확인 ②(`-Miss 0.4`) 안 돎.
- 대련 둘(`return_hatter` · `swarm_customs`)의 막는 손은 UNTOUCHED가 60/60이다 — 틀리지 않는 봇이라 그렇고(사람 손은 다름), 판은 갈린다. 적어만 둔다(R13k4-2).
- B 손의 0점이 많은 판(`customs_boots` 36 · `after_hatter` 27 · `washer_ledger` 25)은 받아넘기는 봇(`-Jitter 0.15`)이 그 판에서 버거워서다 — 판 값은 이 계획이 안 건드렸다.

**확인 못 한 것**
- 정산 화면에서 순간 줄이 선 모습을 사람 눈으로(창 · playtester 안 돌림, 새 찍기 장 0 — 계획대로).
- 손맛 · 줄이 "짚었다"로 읽히는지(판 R18).
- `ui`의 바탕 견줌은 `n/a`(이 컴퓨터에 바탕 기록이 없음 — 191장 OK만).

**확인 중에 있었던 일**: verifier의 명령이 부름마다 180초쯤에 백그라운드로 넘어갔다(`timeout` 600000을 적어도 — BACKLOG R13k3-5 그대로). 첫 verifier가 완료 뒤 스스로 깨어나 같은 명령을 다시 불렀는데 메인이 그걸 모르고 둘째 verifier에게도 맡겨 **`check.ps1`이 같은 나무에서 두 벌** 돌았다(늦게 뜬 한 벌은 가져오기 · 로드 검사까지만 가고 메인이 멈춤 — 테스트는 먼저 뜬 쪽이 돌렸다. 그 부름의 결과는 ALL PASS · 실패 0). 다음부터: verifier 하나가 PARTIAL 고리를 끝까지 맡고, 메인은 그 백그라운드 출력 파일의 `CHECK:` 줄만 지켜본다.

## 3. 설계 문서와 다르게 구현한 부분과 이유

- `verify.ps1`의 `r13k4*` 출력 거름에 `flourish`를 더했다(계획은 `stat|score|disarm|habit|throw|moment` — `busker_song`의 관중 앞에서 줄을 보려고).
- 2회차 비차단 둘을 메인이 받았다(재검토 없음 — 승인 근거 안): ① design 신규 — `return_hatter` 줄 2의 "맨머리인 당신"(게임이 플레이어의 머리를 정한 적 없음)을 검토자의 글 "투구 없는 당신을 끝내"로 ② tech 신규 — `straw_credit` PARRIED `count 3`의 갈림을 잼에서 봄(위 표 — 안 갈림, R13k4-2).
- 확인 ②(`-Miss 0.4` 다시 돌리기)는 조건이 안 서서 안 돌았다.

## 4. 사용자가 결정해야 할 것

- 없음(계획의 "메인이 물을 것: 없음" 그대로). 뒤집을 수 있는 것은 계획 끝 절 "메인이 대신 고른 것" 여섯 — R13k4/R13k5로 끊음 · 잼 줄이기 · `porter_splash`를 FELL 둘로 · `bet_head` UNTOUCHED 그대로 · UNTOUCHED `count` = 받아낼 수 + 1 · T490 피 본 줄.
- 앞에서 넘어온 것 그대로: `porter_bolt`를 그대로 둘지(R13k3-2 — 판 R18의 17일차) · 도전장 사연의 평판 말(R13k2-3) · 87일차 사본 · 가산 ③ · 판 R15 · R16.

## 5. 다음 작업 제안

- **R13k5 — 순간 줄 넓히기 ㄴ 뒤 몫**(planner부터 · 검토 둘 다, 가지 `R13k5-…`를 `R13k4-moment-wide` 끝에서, 결정 5547~ · T639~): `boar_drive` · `dance_beat` · `sister_hat` 셋 · `pair_busker` + `pair_straw` · `draper_silk` · `straw_stall` · `guild_hat` · `hive_pipe` · `dance_booth`(걸음 20 어림). 넘길 것은 계획 R13k4 "R13k5에 넘길 것" 절 · D1 표의 R13k5 열 · D2의 틀 목록과 규칙 항 · 이 보고서 2절 표 · BACKLOG R13k4-1~4.
- R13k5가 함께 볼 것: `straw_credit` PARRIED `count`를 4로 올릴지(R13k4-2).
- 그 뒤 R13m(점검 · 묶음의 `-Full -Long` · 공용 ff) → 판 R18.
