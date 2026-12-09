# 계획 R06 보고 — 작은 고침 (2026-12-09)

계획 `docs/plans/R06-fixes.md` v2 · 결정 2216~2226 · 새 테스트 T500~T506 · 가지 `R06-fixes`(작업 폴더 `C:\godot\bravi-r02b`).
검토: design 1회 APPROVE · tech 1회 REVISE(T1 — 플래그를 남기는 길에 `success_flags`가 빠짐) → v2 APPROVE. 라운드 2, 최종 판정 둘 다 APPROVE.

## 1. 한 일

| 커밋 | 내용 |
|---|---|
| `1d2f70b` | 계획 v2 |
| `c33582b` C1 | **N1** 속은 패턴의 헛침도 빈틈 0(`scripts/ai/opponent_brain.gd` 192행 · `scripts/duel/duel_hud.gd` 819~821행 글 "헛침 — 속아서 틈이 없다") · **T8** 교전 피격 칸 `engage_hit_posture_loss`(기본 1 — `scripts/ai/opponent_data.gd` · `scripts/duel/duel_core.gd` 522행, 상대 파일 0줄) · **T4** 져 주기 정산 글 "막으려다 맞음"(`scripts/commission/throw_undetected_condition.gd`의 `TAKEN_LABELS` · `tests/duel_stats.gd` 1005행) · **T9** 져 주기 `.tres` 일곱에 값 열셋을 그대로 적음(`data/commissions/throw_match.tres` · `variants/throw_bet` · `after_baker` · `throw_match_s1_late` · `throw_match_s1_failed` · `throw_bet_s1_kept` · `throw_bet_s1_failed`) · 테스트 T500(`tests/feint_tests.gd`) · T501(`tests/core_tests.gd`) · T502 · T503(`tests/commission_tests.gd`) · T504(`tests/pause_tests.gd`) |
| `1adebb5` C2a | **092-2** `scripts/economy/tale_line.gd`의 입구 넷이 flags를 한 번 훑은 표를 읽는다 · T505(`tests/tale_tests.gd`) · T502 INFO의 횟수 읽기 한 줄 |
| `86b7a8f` C2b | **055-1 · 059-9** `on_close`가 영영 설 수 없는 이야기에는 `tale_missed`를 적지 않고 지운다(`_never_stands` · `_makes_flag` · `_t_over` · 상수 `UNWATCHED_FLAGS`) · T506 · T308 (마) 조임 · `tests/week2_frame_tests.gd` 주석 한 줄 · 골든 넷 다시 씀(`tests/golden/tale_walk_42.txt` · `tale_walk_42_nostory.txt` · `tale_walk_100.txt` · `tale_walk_100_nostory.txt`) |
| C3 | 문서 — `docs/DECISIONS.md`(계획 R06 절) · `docs/BACKLOG.md`(닫은 것 · 넘긴 것 · R06-1~3) · `docs/rules/duel.md`(밀착 피격 줄) · `docs/rules/commissions.md`(표시 줄) · `docs/PROGRESS.md` · `docs/HANDOFF.md` · `docs/HANDOFF_HISTORY.md` · `CLAUDE.md` 9장 한 구절 · 이 보고서 |

값은 하나도 바꾸지 않았다. 닫은 줄: N1 · R01의 T3 · T4 · T5 · T8 · T9 · T11 · BACKLOG 055-1 · 059-9 · 092-2.

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

확인한 것(모두 `tests/check.ps1 -Turn r06 -Budget 450`, 메인이 전경으로):

- **C1**(트리 `0490f24`): `CHECK: OK` — 테스트 네 조각(79 · 88 · 86 · 84) · 통계 층 9 · 스모크 · 걷기 골든 42 · 100 · 상대 57 · 패턴 125 · UI 152. 이벤트 골든을 싣는 테스트가 그대로 통과(06 줄도 움직이지 않음 — 봇 단계는 돌리지 않았다).
- **C2a**(트리 `4ec2157`): `CHECK: OK` — 걷기 골든 · 줄 골든이 모두 그대로, 찍기 · UI가 바탕과 같음. 프로브(verifier 한 번): `build_full` 243 → **11.1ms**(flags 1481) · `build_now` 2.0ms · ERROR 0.
- **C2b**(트리 `b81d949`): 골든을 다시 쓴 뒤 테스트 네 조각 · 스모크 · 걷기 골든 · 찍기 OK. 골든의 다름은 메인이 기계로 가렸다 — 앞뒤 파일에서 `tale_missed.<id>` 글자를 지우면 넷 다 해시가 같다. 바뀐 줄은 돌려보내는 손(`decline`)의 35 · 35 · 93 · 93줄뿐.
- **끝**(C3 문서 트리 `a3dbf91`): `check.ps1 -Full` → `CHECK: OK`(테스트 79 · 88 · 86 · 86 · 통계 층 9 · 스모크 · counter · 걷기 골든 42 · 100 · 상대 · 패턴 · UI 152 — 모두 바탕과 같음). 이어 `-Long` → `storygold500` OK(500일 골든 그대로) · `storylong` OK. 이 트리가 R08a의 믿는 바탕이다.

확인 못 한 것:

- **N1의 손맛과 화면 글**을 게임 창에서 보지 않았다(테스트의 글자만 — BACKLOG R06-2). 판 R8에서 베아트리체와 붙을 때 본다.
- **T502의 대본 정석 손이 충족도 0**이다(`INFO T502 정석 손 바르톨로 충족도 0 · 공격 없이 4번` · `베아트리체 충족도 0 · 공격 없이 3번`). 단언은 "충족도 = 100 − 의심도"뿐이라 통과하지만, 손이 "공격 없이" 말고 어디서 의심을 쌓는지 가르지 않았다 — R06a-5의 자료로 쓰기 전에 손부터 뜯어 본다(BACKLOG R06-3).
- 06 베아트리체의 봇 띠(`pairspar` 등)는 다시 재지 않았다 — 이벤트 골든이 움직이지 않아 계획대로 돌리지 않았다.

## 3. 설계 문서와 다르게 구현한 부분과 이유

- **헛표시의 "끝났다"에 사슬을 더했다**(C2b): 계획 v2의 ⓑ는 "앞 플래그를 남길 이야기가 모두 닫힘 · 막힘 · 마감 지남"이었다. T308 (마)가 `tale_missed.washer_hand`가 남는 것을 잡았다 — 앞 이야기 `washer_ledger`는 닫힌 것이 아니라 제 앞 플래그 `tomaso_helped`를 남길 토마소 이야기가 닫혀 저도 영영 못 서는 것이었다. 그래서 남길 이야기가 저도 영영 못 서면 끝난 것으로 친다(깊이 4에서 멈춤). 결정 2223의 뜻("영영 못 섬") 안의 고침이고 검토를 다시 받지는 않았다.
- **골든에서 빠진 표시가 예상보다 셋 많다**: 계획은 `return_hatter` · `return_baker` · `washer_hand`를 예상했고, 실제로는 `draper_belt` · `dance_hall` · `raffaele_pond`(일부)도 빠졌다. 앞 플래그 `knot.*`를 남길 연계 판이 돌려보내져 닫힌 뒤라 같은 규칙이다.
- **골든의 다름은 verifier가 아니라 메인이 가렸다**: verifier는 다시 쓰는 명령 넷만 돌리고, 줄 견줌은 `git diff`와 해시로 했다(더 쌌다).
- T501은 ①~④를 한 칸으로 묶었고, T506 (마)에 "보는 플래그 목록이 비지 않음" 단언을 하나 더했다. 테스트 도우미 `_copy_opponent`에 새 칸 복사 한 줄.
- 첫 C1 확인에서 새 테스트 둘이 테스트 쪽 까닭으로 실패해 고쳤다(T500: 막기를 쥔 채로는 걸음이 나가지 않음 · T502: 정산 끝 줄 읽기).

## 4. 사용자가 결정해야 할 것

- 지금 답할 것은 없다. 넘긴 것만 적는다: **R06a-5**(정석으로 져 주는 손에도 "공격 없이"가 붙는다)와 **R04-3**(무장 해제의 읽기가 점수로 보상되지 않는다)은 판 R8의 물음 후보, **046-3**(평판의 "해냈다"가 점수 문턱을 따른다)은 R07의 가름(결정 2224 — 메인이 대신 고름).
- 헛표시의 사슬(3번 첫 줄)이 마음에 걸리면 알려 달라 — 한 줄로 되돌릴 수 있다.

## 5. 다음 작업 제안

- **R08a**(덧조건 틀 + 금지 둘 — 로드맵 `docs/plans/R08-quest-variety-roadmap.md`). 계획 번호가 바뀌니 `/clear` 뒤 "계획 계속 진행해줘".
