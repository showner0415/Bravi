# R13j 보고서 — 편 고르기 하나 더(거리 악사 풀비오 · 밀짚 장수 젬마)

- 계획: `docs/plans/R13j-side-pick.md` **v2**(규칙 갈래 여섯째 묶음 「의뢰 재미」 — 로드맵 `R13-commission-play-roadmap.md` 6절 R13j 줄, 결정 5403)
- 날짜: 2026-12-23
- 나무 · 가지: `C:\godot\bravi-r02b` · `R13j-side-pick`(바탕 `R13i2b-client-portraits` 9bd2a785)
- 커밋: 계획 `629da6fc` → 코드 · 데이터 `0e0a24ed` → 문서(이 커밋). 공용 · main에 안 듦, push 안 함.
- 결정 5509~5515 · 새 시험 T634 · T635
- 검토: **2회** — 1회차 design REVISE(D1 · D2) · tech REVISE(T1 · T2) → v2 → 2회차 design APPROVE · tech APPROVE(남은 차단 0)
- 그림 생성 0장 · `scripts/` 0줄

## 1. 한 일

1~30일에 편 고르기(짝 손님) 판을 하나 더 깔았다. 새 사람 · 새 그림 없이, R13i2가 세운 두 사람을 다시 썼다.

- **다툼**: 풀비오가 젬마 편을 든다고 "외상 밀짚" 노래를 불렀는데, 그 노래 때문에 젬마의 장사가 기운다. 둘 다 상대를 위한다고 믿는다.
- **16일차 머리의 짝**(한 손님 자리에 둘)
  - `variants/pair_busker` — 풀비오 편. 상대 아고스티노(05, 6단), 차례 셋(칼 든 팔 스침 → 다리 스침 → 몸통 유효타), 보수 40 · 팁 25 · 평판 +1.
  - `variants/pair_straw` — 젬마 편. 상대 세라피나(04, 6단), 받아 주기 여섯, 보수 30 · 팁 10 · 평판 +3.
- **19일차의 다음 방문**(편을 못 얻은 쪽, 한 가게에 하나만)
  - `variants/straw_stall` — 풀비오 편을 든 손에게 젬마가. 상대 코르넬리아(08, 5단), 관중 앞에서 박수 둘.
  - `variants/busker_ballad` — 젬마 편을 든 손에게 풀비오가. 상대 로렌초(03, 6단), 무장 해제 둘.
- **플래그 넷**: `fulvio.side_taken` · `gemma.side_taken` · `gemma.stall_taken` · `fulvio.ballad_taken`. 둘 다 돌려보내면 남는 플래그 없이 이야기가 닫힌다.
- **1~30일 몫**: 편 고르기 1 → 2(걷기 문 `floor_pair` 2), 관중 앞에서 2 → 3날, 무장 해제 1날 그대로.

변경한 파일:

- 새 파일 7: `data/commissions/variants/pair_busker.tres` · `pair_straw.tres` · `straw_stall.tres` · `busker_ballad.tres`, `data/tales/pair_busker.tres` · `straw_stall.tres` · `busker_ballad.tres`
- 데이터: `data/day_schedule.tres`(ext 셋 · `tales` 끝 셋) · `data/days/day_16.tres` · `day_19.tres`
- 시험: `tests/pair_tests.gd`(T634 · T635) · `score_script_tests.gd`(줄 여덟, `ROW_COUNT` 236) · `story_walk.gd`(`floor_pair` 2 · `MIX_PINS` 둘) · `relay_days_tests.gd` · `week2_frame_tests.gd` · `chain_tests.gd` · `twin_alarm_tests.gd` · `swap_tests.gd` · `story_tables.gd` · `counter_art_tests.gd` · `flourish_tests.gd` · `stage_tests.gd` · `disarm_tests.gd` · `sequence_tests.gd` · `provoke_tests.gd` · `timed_tests.gd` · `chapter_tests.gd` · 상대 시험 다섯(`second_` · `third_` · `fourth_` · `fifth_` · `eighth_opponent_tests.gd`)
- 도구: `tests/verify.ps1`(봇 걸음 넷) · `tests/ui_shots.gd`(카운터 장 넷) · `tests/impact.psd1`
- 골든: `tests/golden/story_walk_100.txt` · `story_walk_500.txt` · `tale_walk_100.txt` · `tale_walk_100_nostory.txt`
- 문서: `docs/story/characters.md`(여섯 사람) · `docs/DECISIONS.md` · `docs/BACKLOG.md`(R13j-1~4) · `docs/rules/commissions.md` · `docs/PROGRESS.md` · `docs/HANDOFF.md` · `docs/HANDOFF_HISTORY.md` · 이 보고서

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

확인은 모두 verifier와 sonnet 하위 에이전트가 돌렸다(이 컴퓨터의 메인은 Godot를 돌리지 않는다).

**확인한 것**

- `check.ps1 -Turn rules -Budget 240 -TestJobs 2 -Long -Bots r13jbusker,r13jstraw,r13jstall,r13jballad` → **`CHECK: OK`**, 열쇠 `k1-459da8e`. 믿는 바탕이 없어 전부 돌았다(`-Full` 인자는 주지 않음).
  - tests: A 102 · B 124 · C 143 · D 118 · 통계 9, 모두 PASS. T634 · T635 · T490 포함.
  - 걷기: 42 · 100 · 500일 골든 OK, 3000일 걷기 OK.
  - 스모크 · 부위 카운터 23 · 상대 찍기 57 · 패턴 찍기 125 · UI 190장 OK. 파스 오류 0.
- 걷기 실측(`storygold100.log`): `floor_pair` 2/2 OK(always · door) · `info_flourish` 3 · `info_disarm` 1 · `walkpin` OVER · UNDER 0(핀 둘을 조인 뒤).
- 골든 일곱 쓰기: 명령 일곱 모두 OK. 옛 14일 일정의 셋은 그대로, 100 · 500일 쪽 넷이 16일차 줄부터 바뀜. 16일차 앞 셋 `pair_busker · legs_only · draper_apron`, 19일차 앞 셋 `draper_silk · straw_stall · legs_only`.
- 봇 60판:

| 판 | 100점 | 부분 · 0점 | 평균 길이 | 띠(100점 30 이상 · 30~150초) |
|---|---|---|---|---|
| `pair_busker` | 25 | 30 · 5 | 56.9초 | 100점이 5 모자람 |
| `pair_straw` | 60 | 0 · 0 | 76.1초 | 안 |
| `straw_stall` | 46 | 0 · 14(진 판) | 35.3초 | 안 |
| `busker_ballad` | 58 | 1 · 1 | 14.5초 | 길이가 짧음 |

- 새 카운터 장 넷(`counter-pair-busker` · `-other` · `counter-straw-stall` · `counter-busker-ballad`)의 눈 판정: 넷 다 PASS — 말풍선 넘침 없음 · 둘째 문단까지 보임 · 이름과 그림이 맞음 · 짝 장에서 뒤에 선 사람이 얼굴과 말풍선을 가리지 않음 · 편 바꾸기 단추의 글이 맞음.

**확인 못 한 것**

- 창에서의 흐름: 편 바꾸기 단추를 실제로 누르는 것, 흥정 뒤 굳는 것, 정산 화면(시험 T635가 데이터로는 본다).
- 손맛: 두 편이 모두 마음에 걸리는지(판 R18 ④ — BACKLOG R13j-1).
- T627의 16 · 19일차 손님 수(계획의 기대 6 · 4): 시험은 PASS지만 INFO 줄의 수는 읽지 않았다.
- 채점 줄 여덟의 기대 값은 구현자의 손셈이고 T490 PASS로만 맞춰 봤다.

**확인이 걸린 길**: 여섯 번 맡겼다. 첫 시도는 메모리 부족으로 꺼짐 → 둘째에서 실패 아홉 → 고침 → 골든이 옛것이라 일찍 멈춤 → 골든 쓰기 → 실패 하나(T527) → 고침 → OK.

## 3. 설계 문서(계획 v2)와 다르게 구현한 부분과 이유

1. **봇 띠 밖 둘을 되돌리지 않았다**(계획 W1은 "판마다 한 번 되돌림").
   - `pair_busker` 100점 25(띠 30): 재는 봇이 차례를 모른다. 빗나간 뒤에도 다음 부위로 넘어가 차례가 어긋난 판이 30이다. 60판 모두 조건으로 끝났고 진 판은 0. 되돌림(단계 셋 → 둘)은 봇의 한계 때문에 판을 무디게 한다.
   - `busker_ballad` 14.5초(띠 30초): 같은 값의 `ines_fair` 17.8초를 받아들인 선례(결정 2081). 되돌림(둘 → 하나)은 판을 더 짧게 한다.
2. **계획이 놓친 지킴 줄에 좁은 예외 셋**(계획에 있던 예외는 T623 ⑤ 하나).
   - T428 `EITHER_HEADS`: 19일차 머리가 셋으로 세어짐 — 다음 방문 둘은 한 가게에 하나만 서니 하나로 센다.
   - T410 `SIDE_PICKS`: 편 고르기 묶음은 짝 · 편 플래그를 가져 "한 번뿐인 판은 플래그 없이 그날 첫째" 규칙 밖 — 날 · 파일 · 그날에만 서는지만 본다.
   - T193 `R13J_PAIR_DAY`: 2주차 줄의 "16일차에 이야기 손님 없음".
   - 셋 다 반증을 하나씩 두었고 다른 날 · 다른 판은 한 줄도 다르게 돌지 않는다. 플레이어가 보는 것은 승인된 계획 그대로다.
3. **`pair_busker` 둘째 문단의 한 문장**: "차례가 틀리면 노래도 틀려요." → "그전엔 몸통에 칼끝도 대지 마세요." 차례 판의 글 규칙(T514 ③)이 그 낱말을 요구한다.
4. **계획 목록에 없던 시험 고침**: T527의 게이지 분모(박힌 2 → 단계 수), 상대별 의뢰 명단 다섯, T526 표, 의뢰 트리 수 셋(`sequence` · `provoke` · `timed`), `chapter_tests` ⑧의 무장 해제 허용 목록, `flourish_tests`의 `_own_events` 분기. `CROSSOVER`는 0줄(새 이야기는 장 · 연계가 비어 그 시험이 보지 않는다).
5. **`PAIRED` 두 줄**: 계획은 무장 해제 × 03 하나를 셌는데, 받아 주기 × 04(`appeal_1`)도 같은 열쇠라 한 줄 더.
6. **`busker_ballad` 부분 한마디**를 "칼은 한 번만 떨어졌대요. …"로 다듬음(design 2회차의 비차단 제안).

## 4. 사용자가 결정해야 할 것

1. **봇 띠 밖 둘을 그대로 둘지**(위 3-1). 뒤집으면 `pair_busker`는 차례 둘(다리 → 몸통), `busker_ballad`는 무장 해제 하나가 된다. 메인의 권고는 그대로 두기 — 판 R18에서 손으로 해 본 뒤에 정해도 늦지 않다.
2. (메인이 대신 고른 것 — 알림) 두 사람은 풀비오 · 젬마, 짝의 날은 16일차 머리. 두 검토자 모두 받아들였다.
3. (앞 계획에서 이어짐) 판 R15 · R16 · R17의 답, 2가의 자세 2 · 1, 넬라가 8일차로, 흐린 이야기 손님의 표시, 판 S-D.

## 5. 다음 작업 제안

- 로드맵의 차례는 "판 R17 기다림 → R13k(가산 · 첫 닿음)"다. R13k는 판 R17의 답(가산의 종류 · 첫 닿음의 손맛)에 값이 걸린다.
- 판 R17의 답 없이 갈 수 있는 몫: 1~30일 몫 셋(관중 앞에서 3날 · 무장 해제 1날)을 실패 문으로 올릴지, `feather_cut` · `sister_hat`의 T572 빚.
- R13m(점검)에 넘긴 것: 판 R18 ④의 볼 판과 물음 셋(BACKLOG R13j-1).
- 도구 후보: 차례를 아는 봇 손(빗나가면 같은 부위를 다시) — `r13jbusker` · `oncepipe`를 다시 잴 수 있다(BACKLOG R13j-2).
