# R13i2 보고서 — 새 판 둘(쉬운 무장 해제 · 쉬운 관중 앞에서)

- 계획: `docs/plans/R13i2-easy-boards.md` **v3**(규칙 갈래 여섯째 묶음 「의뢰 재미」, 로드맵 E10 · R13i W6)
- 날짜: 2026-12-23
- 나무 · 가지: `C:\godot\bravi-r02b` · `R13i2-easy-boards`(바탕 `R13i-relay-days` 41972f3)
- 커밋: 계획 v3 bdf44ec → C1 f4f5636 → 문서(이 커밋)
- 결정 5489~5495 · 시험 T633
- 검토: **2회** — 1회차 design REVISE(D1 3일차에 베아트리체가 처음 서는데 사연에 헛손질 경고 없음 · D2 봇 문이 "쉬움"을 안 잼) · tech REVISE(T1 베아트리체의 상대별 목록 시험 둘이 빠짐) → v3 → 2회차 design APPROVE · tech APPROVE. v1 → v2는 사용자 답(선택창 "새 사람 둘 + 새 그림")으로 다시 씀.

## 1. 한 일

1~30일에 새 판 둘을 세워 무장 해제와 관중 앞에서가 12일차 안에 한 번씩 서게 했다. 코드(`scripts/`) 0줄 — 데이터 · 시험 · 걷기 도구만.

- **3일차 — `variants/straw_credit`**(밀짚 장수 젬마 × 베아트리체 1단, 무장 해제 2): `throw_bet`의 칸을 이었다. 1~4일차 나흘 내리 01 상대 져 주기가 끝나고, 늘 해내는 손의 앞 셋이 `close_baker · first_blood_usurer · straw_credit`(버티기 · 첫 피 · 무장 해제). 값은 `ines_fair`와 같고 보수 35 · 팁 20. 사연이 헛손질을 직접 경고한다("휘두르는 척이 섞이니 처음 내민 칼은 받지 마세요").
- **9일차 — `variants/busker_song`**(거리 악사 풀비오 × 베아트리체 3단, 관중 앞에서 박수 둘): `milliner_hold`의 칸을 이었다. 앞 셋이 `proxy_challenge · master_sweep · busker_song`(첫 피 · 끌어내기 · 관중 앞에서). 그 판 재주는 "헛손질에 속지 않고 진짜 칼을 받아넘김" 하나에 상한 둘(`recipe {"feint": 2}`) — 박수 2 · 1 · 0이 100 · 75 · 50. 자세 7 · 3, 보수 40 · 팁 20.
- **새 의뢰인 둘**(사용자 답): 젬마(`gemma`) · 풀비오(`fulvio`) — 이름 표 · 갈래 `guest` · 인물 노트 두 칸. **그림은 아직 없다**(카운터에 색 도형 — `NO_PORTRAIT`). 바로 다음 덧계획 R13i2b가 그린다.
- **걷기의 문**: `floor12_disarm` · `floor12_flourish`(12일차까지 그 종류가 앞 셋에 선 날 ≥ 1)를 1-30 창의 실패 줄로 올렸다(31일 뒤 창은 INFO).
- **시험**: 새 T633(새 판 둘의 값 · 자리) · T626 ③ 반증 넷 · T490 줄 넷(`ROW_COUNT` 228) · 표 맞춤(T262 ⑧ 예외 · `PAIRED` · `T530_FILES` · T551 `R09I_RECIPES`의 `claps` 칸 · `NO_PORTRAIT` · `ASSIGNED` · 의뢰 트리 수 135 · 베아트리체 상대별 목록 둘 · 글자로 박힌 날 기대 셋). 봇 걸음 둘 `r13i2straw` · `r13i2crowd`, UI 장 둘 `counter-r13i2-straw` · `-crowd`(184 → 186).
- **걷기 골든 일곱** 다시 씀 — 까닭: 3 · 9일차 목록의 한 칸씩. 첫 차이는 일곱 모두 3일차(1 · 2일차 줄 같음), 31일 뒤 차이는 맡은 판 · 돈에서 번짐.

**바뀐 파일**(C1): 새 `data/commissions/variants/straw_credit.tres` · `busker_song.tres`, `data/days/day_03.tres` · `day_09.tres`, `docs/story/characters.md`(목차 · beatrice의 나오는 판 · 새 노트 둘), `tests/` — `story_walk.gd` · `twin_alarm_tests.gd` · `relay_days_tests.gd` · `score_script_tests.gd` · `story_tables.gd` · `character_tests.gd` · `flourish_tests.gd` · `disarm_tests.gd` · `chapter_tests.gd` · `counter_art_tests.gd` · `stage_tests.gd` · `week_tests.gd` · `week2_frame_tests.gd` · `tale_tests.gd` · `sixth_opponent_tests.gd` · `second_opponent_tests.gd` · `provoke_tests.gd` · `sequence_tests.gd` · `timed_tests.gd` · `day_smoke.gd` · `verify.ps1` · `ui_shots.gd` · `impact.psd1` · 골든 일곱(`tests/golden/story_walk_42 · _100 · _500` · `tale_walk_42 · _100`과 각 `_nostory`). 문서 커밋: DECISIONS 5489~5495 · `docs/rules/commissions.md`(DISARM · FLOURISH 줄 · "못 닿은 것" 줄) · BACKLOG(R13i-1 · R13i-2 닫음 · R13b-1 · R13i-4 ⑥~⑩ · 새 R13i2-1~4) · PROGRESS · HANDOFF · 이 보고서.

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

**확인한 것**(메인은 Godot를 돌리지 않았다 — check · 걷기는 verifier가 돌리고 메인은 요약과 로그 줄만 읽음)

- 마지막 확인 `check.ps1 -Long -Bots r13i2straw,r13gfair,r13i2crowd,r09idojoall` **OK** `k1-a718377` — tests 전부 PASS(A 89 · B 83 · C 133 · D 107), 스모크 OK, 걷기 골든 42 · 100 · 500 same · storylong OK(3000), 상대 57 · 패턴 125 · UI 186장(견줄 수 있는 92장 same · 새로 견줄 바탕이 없는 94장), 봇 넷 OK. 이 check는 `verify.ps1` · `impact.psd1`을 고친 탓에 고르지 않고 전부 돈다(Full과 같은 범위).
- 봇 견줌(아는 손 60판):

  | 걸음 | 판 | 100점 | 그 밖 | 평균 |
  |---|---|---|---|---|
  | `r13i2straw`(새) | `straw_credit` — 베아트리체 1단 | 60 | — | 14.2초 |
  | `r13gfair`(견줌) | `ines_fair` — 바르톨로 5단 | 56 | 부분 4 | 17.8초 |
  | `r13i2crowd`(새) | `busker_song` — 베아트리체 3단 | 59 | 0점 1 | 31.7초 |
  | `r09idojoall`(견줌) | `dojo_2` — 베아트리체 6단 | 49 | 0점 11 | 35.0초 |

  두 짝 다 새 판의 100점 수 ≥ · 평균 초 ≤. `busker_song`의 헛손질 뒤 받아넘김 박수는 판당 1.98(박수를 채운 판 59).
- 걷기의 문(`storygold100.log`, always · door 같음): `floor12_disarm 1,1,OK` · `floor12_flourish 1,1,OK` · `info_disarm 1` · `info_flourish 2` — 계획 D4의 기대와 같다. 1-30 창 FAIL 0(always 져 주기 7 · 버티기 10 · 대련 7 · 편 1 · 몫 32 / door 8 · 13 · 7 · 1 · 몫 21). `walkpin` 13칸 SAME(`MIX_PINS` 그대로).
- `walkday3d`: 3일차 `HOLD|FIRST_BLOOD|DISARM` · 9일차 `FIRST_BLOOD|PROVOKE|FLOURISH`. 골든의 3 · 9일차 줄에서 판 이름도 확인.
- T627 바닥 길: 3일차 4 · 9일차 8. `INFO T424`: gemma · fulvio `guest 판 1/1 모자람 0` · `판 셋 미만 1`.
- 작업 0: 번호 5489~5495 · T633 빔(네 나무), 이름 `gemma` · `fulvio` · 새 파일 이름 0, 글자 수(사연 202 · 201자, 문단 95 / 106 · 94 / 106, 한마디 · 낌새 한도 안).
- 새 UI 장 둘(`counter-r13i2-straw` · `-crowd`)의 눈 판정(새 sonnet 하위 에이전트 — 메인은 PNG를 읽지 않음): 둘 다 통과 — 말풍선 넘침 · 잘림 없음, 둘째 문단이 끝 문장까지 보임, 이름 글 "밀짚 장수 젬마" · "거리 악사 풀비오", 손님 자리는 색 도형(남의 그림 아님). 도구 판정 `counterfit`도 둘 다 830 × 440 안.

**확인 못 한 것**

- 창에서 해 본 사람 없음 — 3일차 무장 해제 · 9일차 박수 둘이 손에서 어떤지는 판 R18.
- 사람 손의 판 길이: 봇의 `straw_credit` 평균 14.2초는 받아넘길 칼을 미리 아는 손의 값이다(아래 3번).
- 첫 확인(구현 직후의 check)은 골든을 쓰기 전이라 걷기 골든 견줌 넷(T231 · T244 · storygold 42 · 100)이 계획대로 실패했고, 그 밖의 실패는 스모크 하나였다(아래 3번).

## 3. 설계 문서(계획 v3)와 다르게 구현한 부분과 이유

1. **`straw_credit`의 봇 평균 14.2초 — 계획의 띠(30~150초) 아래.** 무장 해제 판의 선례(결정 2081 · 5467 — `ines_fair` 17.8초도 같은 까닭으로 받아들임)대로 받아들였다(5490). 계획의 견줌 문(평균 초 ≤ `ines_fair`의 17.8초)이 애초에 띠 아래를 요구해 계획 안에서 두 문이 어긋나 있었다 — 뒤에 더한 견줌 문을 따랐다.
2. **확인의 순서** — 계획은 ① check → ② 봇 → ③ 골든 → ④ `-Long`인데, ① 뒤 스모크 한 줄을 고치면서 캐시가 0으로 돌아가 ③ 골든을 먼저 쓰고 ② · ④를 한 check(`-Long -Bots …`)로 묶었다. 네 세션이 차례를 나눠 써 전체 걸음 한 번이 한 시간을 넘기 때문이다(BACKLOG R13i2-4). 골든은 날의 목록만 담아 봇 값과 무관하다.
3. **스모크 한 줄 고침**(계획 밖 · 메인이 직접): `tests/day_smoke.gd` `_plan_rest`가 2일차 손님 수를 날것의 목록(8)으로 세어 "내일의 손님 5 (따로 계산한 값 6)"으로 실패했다. 게임은 플래그로 거른 줄(5)에서 센다. **이번 변경 탓이 아니다** — 구현 전 바탕(R13i 끝 41972f3)의 2026-12-23 08:58 check도 같은 줄로 실패했다(R13i 보고서가 "문서 커밋 뒤에 돌린다"던 `-Full`이 그 실행으로 보이고, 끝까지 못 갔다). 같은 파일의 `_w2_check_first`와 같은 꼴(`for_flags(day.flags)`)로 고쳤다. R13i C2의 `-Long` OK가 이 줄을 어떻게 지났는지는 확인하지 못했다(BACKLOG R13i2-3).
4. **T552 고침**(계획이 못 본 지킴 · 구현자): T552가 관중 앞에서 판마다 제 사건 · 남의 사건을 고르는 갈래와 게이지 글 "박수 0/3"을 박아 두어, `busker_song`을 `dojo_2`와 같은 갈래로 읽고 N을 `claps_needed`에서 읽게 했다. 단언은 넓어지지 않았다.
5. **`impact.psd1` hand-variants 줄에 `relay_days_tests`**(메인이 직접): T633이 `res://…%s.tres` 꼴로 경로를 지어 표 검사(check 6)가 첫 check를 시험 앞에서 멈췄다.
6. **메인이 닫은 물음 둘**(사용자에게 묻지 않음): 박수 둘의 꼴(`{"feint": 2}` — HANDOFF · 로드맵 E10의 "그 판만의 재주 하나"와 같음) · 3일차의 첫 무장 해제를 그대로(R13i W6이 이미 굳힘).
7. 되돌림(D3 끝 — `{"feint": 2, "parry": 1}`) · `MIX_PINS` 고침 · 구현자 한 번 더(작업 8)는 쓰지 않았다.

## 4. 사용자가 결정해야 할 것

지금 막는 것은 없다.

1. **(알림 — R13i2b 앞)** 젬마 · 풀비오의 그림은 Codex(`gpt-6.2-sol` · `high`)로 **2장, 다시 그리기 몫까지 4장** 어림이다. R13i2b의 메인이 첫 호출 전에 한 번 더 알린다.
2. 판 R18에서 해 보실 때 물을 것(BACKLOG R13i-4 ⑥~⑩ — 글은 R13m): 베아트리체가 1~12일에 넷(3 · 5 · 9 · 12일차)인 것 · 3일차에 처음 만난 헛손질을 사연만으로 읽었는가 · 3일차 무장 해제가 너무 빨리 끝나는가(봇 14.2초) · 찌르기를 막은 뒤 손을 노리다 헛친 적이 있는가 · 풀비오의 박수 하나(75점)를 해냄 줄에 둘지.
3. 이어서 열린 채인 것: 판 R15 · R16 · R17, R13g 보고서 4번(2가의 자세 2 · 1 · 넬라가 8일차로 · 흐린 이야기 손님의 표시).

## 5. 다음 작업 제안

- **R13i2b**(같은 번호의 덧계획 — planner부터 · 검토 tech 하나): 젬마 · 풀비오의 그림. 넘기는 것은 계획 "R13i2b에 넘기는 것" 절(생김새 · 고칠 줄 여덟 · 087b의 차례)과 BACKLOG R13i2-1.
- 그 뒤 R13j(편 고르기 — 15~30일 한 날) → 판 R17 기다림 → R13k → R13m. 굴리엘모 "버릇을 부르지 마라" 판은 R12c(5494).
- **스토리 갈래와 합칠 때**(HANDOFF 알림 블록): 이 계획이 고친 파일 가운데 스토리 쪽 가지들(`story-120` · `story-120d` · `duel-126`, 갈림점 7a712c1)에서도 바뀐 것이 열하나다 — `docs/story/characters.md` · `tests/chapter_tests.gd` · `counter_art_tests.gd` · `disarm_tests.gd` · `flourish_tests.gd` · `score_script_tests.gd` · `second_opponent_tests.gd` · `sixth_opponent_tests.gd` · `stage_tests.gd` · `story_tables.gd` · `week2_frame_tests.gd`. 표는 행 수의 합으로 맞춘다. `day_03` · `day_09` · `week_tests` · `tale_tests`는 그쪽 변경이 없다.
