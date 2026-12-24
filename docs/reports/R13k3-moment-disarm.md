# R13k3 보고서 — 무장 해제 30일 셋 · 순간 줄 넓히기 ㄱ

- 계획: `docs/plans/R13k3-moment-disarm.md` **v1.1**(규칙 갈래 여섯째 묶음 「의뢰 재미」)
- 날짜: 2026-12-24
- 나무 · 가지: `C:\godot\bravi-r02b` · `R13k3-moment-disarm`(바탕 `0ebded5e` = R13k2 끝)
- 커밋: 계획 v1.1 `c7954e5c` → C1 `557326f5`(데이터 · 시험) → C2 `62868f1b`(걷기 · 봇 · 골든) → 문서(이 커밋). 공용 · main에 안 듦, push 안 함.
- 결정 5533~5539 · 새 시험 T638
- 검토: **2회**(상한) — 1회차 design REVISE(D1 · D2) · tech APPROVE(권고 하나) → 메인이 그 절을 직접 고쳐 v1.1(차단 둘 · 통과 조건이 구체적 · 그 절 안) → 2회차 design APPROVE(신규 비차단 하나 — 반영), tech 이전 승인 유지
  - D1: 새 판의 사연이 `porter_splash`의 진흙 사고와 같은 꼴이고, 성공 줄이 사건을 닫는데 26일차에 같은 사연이 다시 온다.
  - D2: UNTOUCHED 줄 셋이 "옷자락 · 안 닿았다" 틀을 나눠 쓰고 판을 못 짚는다(판 R17-4 ㄷ이 다시 나는 자리).

## 1. 한 일

**무장 해제 30일 셋**(결정 5533~5535)

- 새 판 `data/commissions/variants/porter_bolt.tres` — 품팔이 토마소 × 세라피나 6단, 무장 해제 2(조건 칸은 `straw_credit` 그대로), 보수 24 · 팁 12, 무대 `alley`, 그림 `tomaso.png`. 사연 205자(108 / 97): 짐주인이 짐 수가 모자랄 때마다 토마소를 도둑으로 몰고, 이번엔 건너편 의뢰소 세라피나를 대리로 세워 결투장을 보냈다. "그 칼을 두 번 떨어뜨리면 도둑 소리를 거두겠답니다."
- `data/days/day_17.tres` · `day_26.tres` — `first_blood_usurer` 바로 앞에 끼움(대금업자는 넷째로 내려감).
- 걷기의 무장 해제 날: 1날(3) → **3날(3 · 17 · 26)**, 두 손 모두. `floor_disarm ≥ 3`이 1-30 창의 실패 문이 됐다.
- BACKLOG의 후보였던 "8일차 `return_baker` → 무장 해제"는 버렸다 — 걷기의 always · door 두 손 모두 6일차에 모자 가게 편을 들어 8일차에는 `return_hatter`만 선다(바꿔도 셈이 안 오른다). 다른 바꿈 후보의 견줌은 계획 D1 표.

**순간 줄 ㄱ**(결정 5536 · 5537)

| 판 | 줄 1 | 줄 2 |
|---|---|---|
| `master_sweep`(아고스티노) | PARRIED 2 「그 큰 칼을 막는 데서 그치지 않고 받아넘겼다지. 제자들이 입을 못 다물더라.」 | UNTOUCHED 3 「제자들 보는 앞에서 그 양반 칼이 허공만 갈랐다더구나. 도장 칼이 춤이란 소리는 이제 없겠다.」 |
| `bet_head`(가스파로) | UNTOUCHED 3 「그 양반이 당신 몸에 줄 하나 못 세웠다는구려. 반대쪽에 건 사람들이 배당표를 찢었소.」 | PARRIED 2 「제빵사 팔뚝에서 나온 칼을 죄다 받아넘겼다지? 노름판이 벌써 그 얘기로 다음 판을 걸고 있소.」 |
| `porter_bolt`(토마소) | UNTOUCHED 3 「그 아가씨가 한 번도 못 찔렀다는 말에 짐주인 얼굴이 벌게졌답니다. 한동안은 도둑 소리가 없겠지요.」(55자) | PARRIED 4 「찌르는 족족 받아넘기셨다지요. 건너편 의뢰소 장부에 뭐라 적힐지 궁금합니다.」 |

- 고르는 규칙을 세웠다: 판마다 줄 둘까지 · 두 갈래로 해낼 수 있는 곳을 짚는 열쇠 · **줄은 그 판의 걸린 것을 짚고 판끼리 같은 틀을 나눠 쓰지 않는다**(`docs/rules/commissions.md`).
- 1~30일 규칙 판 전부의 열쇠 표(계획 D4) — 나머지 ㄴ 판은 R13k4.

**바뀐 파일**

- 데이터: `data/commissions/variants/porter_bolt.tres`(새) · `variants/master_sweep.tres` · `variants/bet_head.tres` · `data/days/day_17.tres` · `day_26.tres`
- 시험: `tests/relay_days_tests.gd`(T638) · `moment_tests.gd`(`REAL_TABLE` 열다섯) · `chapter_tests.gd`(T262 ⑧) · `disarm_tests.gd`(`T530_FILES`) · `second_opponent_tests.gd`(T78) · `fourth_opponent_tests.gd`(세라피나 명단 — `pair_straw` 뒤) · `counter_art_tests.gd`(`PORTRAITS`) · `stage_tests.gd`(`ASSIGNED`) · `score_script_tests.gd`(T490 두 줄 · `ROW_COUNT` 238) · `provoke_tests.gd` · `sequence_tests.gd` · `timed_tests.gd`(의뢰 트리 수 140) · `twin_alarm_tests.gd`(T626 반증) · `ui_shots.gd`(새 장 `counter-r13k3-bolt`)
- 걷기 · 도구: `tests/story_walk.gd`(`RELAY_FLOORS` · `floors` · `MIX_PINS` 둘) · `tests/verify.ps1`(걸음 `r13k3*` 일곱) · `tests/golden/story_walk_100.txt` · `story_walk_500.txt`
- 문서: `docs/DECISIONS.md` · `docs/rules/commissions.md` · `docs/story/characters.md`(tomaso · serafina의 나오는 판) · `docs/BACKLOG.md` · 로드맵 37행 · `docs/PROGRESS.md` · `docs/HANDOFF.md` · `docs/HANDOFF_HISTORY.md` · 이 보고서
- `scripts/` 0줄.

**구현자 작업 0에서 본 것**: 17 · 26일차 모두 대금업자의 인덱스 2 / 예비 걸음의 단 — 05는 17일차 6단 · 08은 4단 / `counter-r13i2-straw`를 더한 커밋의 자리 셋(새 장을 넣음) / `-Guard parry`는 `miss`보다 먼저 받아넘김을 돌려줘 `-Miss`가 안 먹는다 → `r13k3boltmiss`는 `-Jitter 0.3` / `opponent_07`에 받아넘길 베기 넷이 있어 `bet_head`의 PARRIED 줄을 그대로 실음.

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

세션 모델이 Fable이라 메인은 Godot · `check.ps1`을 돌리지 않았다. 모두 verifier가 돌리고 메인은 요약과 로그 줄을 읽었다.

**확인 ①**(verifier, C2 끝 트리 `f042c6d`): `check.ps1 -Turn rules -Budget 240 -TestJobs 2 -Long -Bots r13k3bolt,r13k3boltmiss,r13k3sweep,r13k3sweepparry,r13k3bet,r13k3betparry` — 부름 둘(PARTIAL → OK), **`CHECK: OK`** `k1-e306a5b`.

- tests A 89 · B 85 · C 127 · D 110 ALL PASS · smoke · counter · storygold 42 · 100 · 500 · storylong 3000 · opponent 57 · pattern 125 · ui 191(same 190 · 새 장 1) · 봇 여섯 OK · `fail: -`
- 골든 쓰기 다섯 명령: 바뀐 것은 `story_walk_100` · `story_walk_500`뿐, 첫 변경 날 17. 42일 골든 셋(`-Old14`)은 same.
- 걷기(1-30 창): `floor_disarm` always 3/3 OK · door 3/3 OK, `floor12_disarm` 1/1 OK, `floor_flourish` 3/3, `same_kind` · `plain_over` · `lazy_a_over` · `lazy_b_over` 0, `share` always 22 · door 18(한도 25), `walkpin` 모두 SAME(어림 34 · 10이 잰 값과 같아 확인 ②는 안 돎).

**문서 트리의 확인**(verifier — 인물 노트 `characters.md`에 새 판 두 줄을 더한 뒤): `check.ps1 -Turn rules -Budget 240 -TestJobs 2` 부름 하나, `CHECK: OK` `k1-fedd764`(바뀐 일곱 경로 가운데 여섯은 확인이 안 읽는 문서 · 고른 테스트 파일 둘 ALL PASS).

**봇 60판**(결정 5539)

| 걸음 | 판 · 손 | 100점 | 평균 | 그 밖 |
|---|---|---|---|---|
| `r13k3bolt` | `porter_bolt` 6단 · 아는 손(받아넘김 흔들림 0.15) | **60** | **16.2초** | 패배 0 · 판당 받아넘긴 틈 3.42 · 출혈 0 |
| `r13k3boltmiss` | 같음 · 흔들리는 손(0.3) | 17 | 20.3초 | 부분 27 · 0점 16 · 패배 43 |
| `r13k3sweep` | `master_sweep` 7단 · 막는 손 | 60 | 45.5초 | 반응을 막음 2.00 |
| `r13k3sweepparry` | 같음 · 받아넘기는 손 | 44 | 25.3초 | 패배 16 · 패리 1.50 |
| `r13k3bet` | `bet_head` 6단 · 빠져서 받는 손 | 47 | 47.5초 | 패배 13 |
| `r13k3betparry` | 같음 · 받아넘기는 손 | 48 | 30.4초 | 패배 12 |

- **새 판의 문**(100점 ≥ 30 · 평균 30~150초): 100점은 넘고 **평균은 밑이다**(16.2초) — 3번 참고.

**순간 줄의 `fired`**(60판 — 아는 손 / 다른 길의 손)

| 판 | 아는 손 | 다른 길의 손 | 닿음 | 갈림 |
|---|---|---|---|---|
| `porter_bolt` | parried 27 · untouched 33 · none 0 | parried 12 · untouched 2 · none 46 | 둘 다 | untouched 33 대 2 |
| `master_sweep` | untouched 60 | parried 44 · none 16 | 둘 다(holds parried 57 · untouched 63) | 막는 손은 UNTOUCHED, 받아넘기는 손은 PARRIED |
| `bet_head` | untouched 11 · none 49 | parried 37 · untouched 11 · none 12 | 둘 다(untouched 22 — 드묾) | parried 0 대 37 |

- 줄 여섯 모두 닿음(≥ 10) · 판 셋 모두 갈림(≥ 20). 같은 100점이 손의 길에 따라 다른 말을 듣는다.

**창 PNG**: 새 장 `counter-r13k3-bolt` 한 장(verifier `-Shots`, `CHECK: OK`) — 눈 판정(새 `sonnet` 하위 에이전트) **OK**: 둘째 문단이 끝 문장 「그때 칼 쥔 손을 치십시오.」까지 보임 · 조건 글 · 의뢰인 카드 · 단추와 겹침 0 · 토마소 그림과 이름표 있음 · 깨진 글자 0. 글 기록의 `counterfit` 줄에 넘침 0.

**확인 못 한 것**

- 창에서의 손맛 — 세라피나 6단의 찌르기를 받아넘기고 손을 치는 판이 17일차에 알맞은가(사용자 · 판 R18).
- playtester는 돌리지 않았다(사용자 청 없음).
- 26일차의 카운터 화면(같은 판이라 17일차 장만 찍음) · 순간 줄이 정산 화면에 서는 모습(T593이 글자 수 · 두 줄을 잼).
- 예비 걸음 `r13k3boltalt`(상대 05 · 08)는 돌리지 않았다.

## 3. 설계 문서와 다르게 구현한 부분과 이유

1. **새 판의 봇 문 — 평균 16.2초로 "30~150초" 밑인데 되돌리지 않았다**(결정 5539, 메인이 대신 고름). 받아넘김이 어긋나지 않는 봇에게 무장 해제 둘 판은 늘 14~18초다(선례 `straw_credit` 14.2 · `ines_fair` 17.8 · `busker_ballad` 14.5초 — R13j가 같은 까닭으로 되돌리지 않았다). 계획의 W1(상대를 05 · 08로 바꿔 다시 재기)은 "버거워서 100점이 모자랄 때"의 길이라 시간에는 듣지 않는다. 계획이 문의 아래 끝을 선례와 안 맞게 잡았다 — 사용자가 뒤집을 수 있다(4번).
2. `r13k3boltmiss`는 `-Miss 0.15` 대신 `-Jitter 0.3`(계획 D7이 미리 적어 둔 갈래 — 작업 0 ⑦).
3. T490의 둘째 줄은 "피 봄" 대신 `straw_credit`의 "게으른 손" 줄을 같은 값으로 옮겼다(구현자가 점수를 어림해 짓지 않음 — BACKLOG R13k3-4).
4. 계획 v1 → v1.1의 글(사연 · 한마디 · UNTOUCHED 줄 넷)은 planner가 아니라 메인이 썼다(차단 둘 · 그 절 안 — `workflow.md` "작은 수정").
5. 확인 ② · ③은 돌지 않았다(핀이 어림과 같음 · W1 안 씀).

## 4. 사용자가 결정해야 할 것

- **`porter_bolt`를 그대로 둘지**(BACKLOG R13k3-2): 아는 봇 16.2초(설계 원칙 "한 판 30~180초"의 아래 끝 밑 — 사람 손은 더 걸린다), 흔들리는 손은 43/60 패배. 판 R18에서 17일차를 해 보고 — 그대로 / 상대를 아고스티노 · 코르넬리아로(예비 걸음 있음) / 무장 해제 하나로 / 빼기.
- 메인이 대신 고른 것 일곱(계획 끝 절): 새 판(기존 판 바꿈 아님) · 17 · 26일차와 세라피나 · 의뢰인 토마소 · `floor_disarm`을 실패 문으로 · `repeated` 핀 9 → 10 · 순간 줄 빈도는 적기만 · `bet_head_pre_hand` 0줄. 어느 것이든 뒤집을 수 있다.
- 앞에서 넘어온 것 그대로: 도전장 사연에 평판 쪽 말(R13k2-3) · 87일차 사본 · 가산 ③ · 판 R15 · R16.

## 5. 다음 작업 제안

- **R13k4**(순간 줄 넓히기 ㄴ — planner부터, 글 · 데이터 · 봇이라 검토 둘 다): 계획 R13k3 D4 표의 ㄴ 판 전부, 줄은 5536의 규칙으로. 그 뒤 R13m(점검 · 묶음의 `-Full -Long` · 공용 ff) → 판 R18.
- 스토리 나무에 알릴 것은 `docs/HANDOFF.md`의 알림 블록에(합칠 때 T404 — BACKLOG R13k3-3).
