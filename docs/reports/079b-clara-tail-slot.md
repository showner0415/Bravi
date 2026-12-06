# 계획 079b 보고서 — 클라라 묶음의 꼬리 자리(문 자리)

- 계획: `docs/plans/079b-clara-tail-slot.md` v1. 검토 1회 — design APPROVE · tech APPROVE(차단 0, 비차단 제안 하나씩).
- 날짜: 2026-12-06. 가지 `story-079b`(worktree `C:\godot\bravi-076`). 결정 2271~2275, 새 테스트 ID 없음(T406 · T409 · T426을 같은 ID로 넓힘).
- 커밋: 계획 `dd7fff5` · 작업 0 `4735164` · C1 `3cb2b09` · C2(문서).

## 1. 한 일

- **문 자리**: milliner_hold의 사본 `milliner_hold_pre_mask`(사육제 끝 판의 표시 `knot.carnival`이 서면 빠진다)를 꼬리 6 · 7에 두고, 바로 뒤에 가면 판 묶음 셋(`clara_mask` · 해냄 사본 · 못 해냄 사본 — `knot.carnival`이 서야 나온다)을 두었다. 문 없는 손은 전과 같은 판을 만나고, 문 있는 손은 34일차부터 클라라의 계단 판을 만난다. 어느 손에게도 클라라 자리가 비지 않는다.
- 머리 날 34 · 41은 같은 넷, 21 · 27은 사본만. 꼬리 3 · 원본 `milliner_hold.tres` · 상대 · 판정 · 봇 코드는 0줄.
- 표: `RECURRING_STEPS` 클라라 `done_from_day` 34, 새 `DOOR_SLOTS`, `PAIRED` 한 줄, `CROSSOVER` 네 줄.
- 테스트: T406(문만 선 갈래, 31일차부터) · T409(문 자리 접기) · T426 ⑧과 어김 둘, 명단 · 그림 표 · 무대 표에 새 파일.
- 바뀐 파일: `data/commissions/variants/milliner_hold_pre_mask.tres`(새) · `clara_mask.tres` · `clara_mask_s1_kept.tres` · `clara_mask_s1_failed.tres`, `data/days/tail_6` · `tail_7` · `day_21` · `day_27` · `day_34` · `day_41`, `tests/story_tables.gd` · `week2_frame_tests.gd` · `character_tests.gd` · `second_opponent_tests.gd` · `sixth_opponent_tests.gd` · `counter_art_tests.gd` · `stage_tests.gd`, `tests/golden/` 실제 일정 넷. 문서: DECISIONS · `docs/rules/commissions.md` · `docs/story/characters.md` · `characters-audit.md` · BACKLOG · HANDOFF_BOARDS · 로드맵 074 · 091 · PROGRESS · CLAUDE.md 9장 · HANDOFF.

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

확인한 것(verifier, 차례 `story-079b`):

| 확인 | 결과 |
|---|---|
| tests | 328 ALL PASS(A 84 · B 80 · C 82 · D 82). 첫 실행은 327 — T238(3번) |
| 스모크 | OK(오류 0 · 경고 0) |
| 옛 14일 골든 | 42일 SAME · 장 뺀 일정 SAME |
| 실제 일정 골든 넷 | 다시 씀. 처음 다른 날 넷 모두 20, `storygold100` · `500` SAME |
| 골든 속의 문 | 가면 판 줄은 모두 34일차부터 · 문 뒤(어김 0), 사본 줄은 모두 문 앞(어김 0) |
| 걷기의 띠 | 079 바탕과 162줄이 같음(늘 해냄 5 · 20 · 33 · 46 · 60 · 엔딩 60) |
| 긴 일정 | `storylong` OK |
| UI 149장 | SAME 141 · DIFF 8(연습 선택 6 · 폐점 2), 깨짐 0 |

확인 못 한 것:

- 창에서의 플레이(34 · 35일차에 이틀 이어 서는 클라라 · 로산나 판의 손맛) — 판 S-L-1의 볼 거리에 한 줄 얹었다.
- 해냄 · 못 해냄 사본이 실제 줄에 서는 모습 — 걷는 손이 그 자리를 치르지 않아 골든에 없다. 갈림은 T426이 flags로만 지킨다(BACKLOG 079b-4).

## 3. 설계 문서와 다르게 구현한 부분과 이유

- **`CROSSOVER` 네 줄(결정 2275)**: 계획에 없던 표. 가면 판이 날 목록에 서자 로산나가 되풀이 인물이 되어 T238이 `carnival_1~3` · `veteran_2`를 잡았다. 겹침은 의도라 표에 적었고 단언은 그대로다.
- **UI DIFF가 연습 장 밖에도 둘**: 계획은 연습 선택 장뿐이라 보았다. `closing-ch4-progress`는 의도한 바뀜(34일차 클라라의 한마디가 가면 판의 것). `closing-ch3-progress`는 찍기 픽스처가 21일차에 문을 이르게 세워 클라라가 빠진 것으로, 실제 손에게는 없는 꼴이다(BACKLOG 079b-3).
- **문이 서는 날의 도우미를 모으지 않음**: 기술 검토의 비차단 제안. 두 테스트 파일이 서로 부르지 않아 그대로 두었다(BACKLOG 079b-2).

## 4. 사용자가 결정해야 할 것

- 없다(묶음 위임 — 2271은 메인이 대신 골랐다). 손맛은 판 S-L-1의 새 줄(34 · 35일차)에서 본다.
- worktree `C:\godot\bravi-076` · `bravi-092` · `bravi-094`를 지울지는 여전히 사용자에게 묻는다.

## 5. 다음 작업 제안

- 080(연계 ⑥ 밀수 레이스) — V0에서 반반 손의 5장 띠를 먼저 본다(BACKLOG 079-3). 번호가 바뀌므로 `/clear` 뒤 "계획 계속 진행해줘".

검토 라운드 1회, 최종 판정 design APPROVE · tech APPROVE.
