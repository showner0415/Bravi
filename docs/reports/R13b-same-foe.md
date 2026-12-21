# 보고서 R13b — 같은 상대 변주 · 칸 켜기 (2026-12-21)

계획 `docs/plans/R13b-same-foe.md` v2 · 가지 `R13b-same-foe`(`R13a-measure-tools` 위) · 결정 5410~5414 · T586 · 커밋 계획 `44c4ae4` → C1 `cccc9bd`(ㄱ + ㄴ 한 커밋) · `scripts/` 0줄

## 1. 한 일

- `variants/guild_hat`(22일차): `graze_penalty` 0 → 10, 종 75 → 90초, 둘째 문단 한 문장("다른 데는 스치기만 해도", 95 → 100자 · 쪽 수 2 그대로), `partial_line`("다른 데를 스치셨거나").
- 새 판 둘(날 목록 밖 · 연습 화면에만): `variants/master_sweep`(검술 사범 아고스티노 × 브루노, 끌어내기 N 2, piazza, 보수 30 · 팁 15 · 흥정 별 2), `variants/porter_splash`(품팔이 토마소 × 브루노, 져 주기, alley, `mus_duel_sly`, 18 · 8 · 별 0). 새 사연 네 문단 89 · 89 · 94 · 93자.
- 시험: T586(`twin_alarm_tests.gd` `R13B_BOARDS` 셋), `LAZY_A_PERFECT` 35 → 34(B 27 그대로), T490 줄 다섯(`ROW_COUNT` 197 → 202), 의뢰 트리 수 124 → 126(T514 · T517 · T520), `commission_tests` `seen` 7 → 8, 전수 표 줄들, `overlay_tests.gd` `R08E_FILES`의 `graze` 칸, `PATH_LEN["guild_hat"] = [83.7, 7, "r13bguildhat"]`.
- 도구: 봇 걸음 다섯(`r13bsweep` · `r13bsplash` · `r13bguildhat` · 예비 `r13bsweep4` · `r13bsplash4` — 예비는 안 돌림), UI 장 셋 `counter-r13b-guild` · `-sweep` · `-splash`, `impact.psd1` commissions 규칙의 Tests 넷 · Ui 하나, `characters.md` 세 사람의 "나오는 판".
- 검토 2회: 1회차 design REVISE · tech REVISE → v2 → 2회차 design APPROVE · tech APPROVE.
- 문서: `docs/DECISIONS.md`(5410~5414) · `docs/PROGRESS.md` · `docs/HANDOFF.md` · `docs/BACKLOG.md`(R13b-1~4) · `docs/rules/commissions.md`(군모 판 종 90초) · 이 보고서.

## 2. 확인한 것 / 못 한 것

- ① `-Tests twin_alarm` OK.
- ② check OK `k1-1c5f340`(좁혀 돔).
- ③ ㄴ 뒤 `check -Long` OK `k1-e4e4617` — tests 전부 PASS, storygold · 100 · 500 · storylong same, `walkpin` 1-7 · 8-30 · 1-30 전부 SAME(`MIX_PINS` 안 고침), UI 168 same + 새 장 셋.
- ④ 봇 · ⑤ 아래 표. 카운터 장 셋 PNG 눈 판정(sonnet) 통과.
- ⑥ `-Full` OK `k1-e4e4617`(같은 트리 — tests 전부 PASS, 통계 층 아홉 PASS). 다음 덧계획의 믿는 바탕.
- 못 한 것: 창에서의 손맛(새 판 둘 · 군모 판)은 안 봄 — 판 R17 · R18에서 사용자가.

### 봇 표(브루노 단 7, 60판씩, 같은 아는 손)

| 판 · 길 | 종 | 100점 | 평균 | 비고 |
|---|---|---|---|---|
| `master_sweep` | — | 60/60 | 45.5초 | |
| `porter_splash` | — | 60/60 | 39.6초 | |
| `guild_hat` 옛 길(`r11r2lenguild` — 몸통 4.97 · 팔 1.08 스침) | 75 | 0 | 71.2초 · 충족도 27.5 | 새 칸으로는 감점 |
| `guild_hat` 새 길(`r13bguildhat` — 군모만 스침, 판당 모자 스침 7.00) | 75 | 21/60 | 83.7초 | 감점 든 판 39 |
| `guild_hat` 옛 길 | 90 | 0 | 충족도 35.0 | |
| `guild_hat` 새 길 | 90 | 41/60 | 83.7초 · 충족도 90.5 | 감점 든 판 19 |

종 90 · "늦음" 줄 시각 115초는 판 길이 30~150초 안. 충실한 길의 시간 손해는 +12.5초(71.2 → 83.7 — 계획의 어림 +20~35초보다 작음) — R13d(E5)가 정한다.

## 3. 설계 문서와 다르게 구현한 부분과 이유

1. 계획 확인 ②의 "UI는 `select*` diff"와 달리 `select*` 장은 same — 새 판 둘이 연습 목록의 찍힌 쪽 밖이다(T586 ③이 연습 화면에 서는 것을 지킨다).
2. 확인 ②는 Full이 아니라 좁혀 돌았다(tech 2회차의 말대로).
3. 찍기 셋은 새 도우미 `_counter_last_page`로 끝 쪽까지 넘겨 찍는다.
4. ㄱ · ㄴ을 한 커밋으로.
5. D5의 예상된 길대로 종을 75 → 90초로 옮겼다(조건부 결정이 그 길로 확정).

### 합칠 때

스토리 가지 `story-120`(2607fda)은 `guild_hat.tres`를 안 고쳤다. 전수 표(`second_opponent_tests` · `counter_art_tests` · `stage_tests` · `commission_tests` · `score_script_tests` · `swap_tests` · `difficulty_path_tests` · `overlay_tests` · `audio_tests` · `provoke_tests` · `sequence_tests` · `timed_tests`)와 `characters.md`는 그쪽도 고쳐서 합칠 때 두 쪽 줄을 다 남긴다(의뢰 트리 수 · `ROW_COUNT`는 합으로).

## 4. 사용자가 결정해야 할 것

열린 결정 없음. 사용자 답(2026-12-21, 모두 닫힘): 31일 뒤 지정 부위 판은 "사연이 받쳐 주는 판 전부", 칼 든 팔 판은 "31일 뒤 둘만"(`dance_shove_s1_done` · `lace_2`), 되풀이 `usurer_hand_s1_done`은 "켠다" — 결정 번호는 R13b2가 쓴다. 판 R15 · R16은 "아직 — 열어 둔다"(열린 채).

구현자가 본 범위 밖: T490 시험 이름의 "의뢰 쉰다섯"이 실제 수와 어긋남(판정에 안 쓰임) — BACKLOG R13b-3.

## 5. 다음 작업 제안

R13b2(스침 감점을 `saffron_hand` · `usurer_hand_s1_done` · `veteran_2` · `appeal_2` · `dance_shove_s1_done` · `lace_2` 여섯 판에 켬 — 결정 5415~ · T587, 검토 둘 다) → R13d(가산 틀, 군모 판의 시간 손해 +12.5초를 E5에).
