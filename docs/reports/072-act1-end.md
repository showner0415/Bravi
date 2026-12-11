# 072 보고서 — 1막의 끝: 막간 판 · 끈 없는 칼집 · 막간 카드와 이름 · 막간 손님 판 (2026-12-11)

계획 `docs/plans/072-act1-end.md` v1.1 · 검토 라운드 2(1회 design APPROVE · tech REVISE T1 · T2 → 메인이 계획을 v1.1로 고침(결정 7110) → 2회 tech APPROVE, design은 이전 승인 유지) · 결정 2689~2700 · 가지 `story-072`(작업 폴더 `C:\godot\bravi-096e2`) · 커밋 계획 `761feb0` · C1 `c2a4246` · C2 `88ce860` · C3 `1be9cd3` · C4(이 문서) · HANDOFF.

- 검토 1회의 차단(tech): T1 storyfit이 작은 글 덮임을 못 잡음 · 이름 목록 한쪽만 / T2 `_untied` · `_sign`을 `add_child` 앞에 · 찍기 장의 `push_error`.
- 같은 번호로 겹쳐 시작한 세션 bravi-72의 계획 `072-act1-ending.md`는 그 세션이 손을 떼어 지웠다.

## 1. 한 일

- **① 막간 판**(C1 · C2): 5장 `edict`가 끝난 다음 날 첫 카운터에 한 번 선다. 첫머리 판 `ProloguePanel` 그대로이고, 본문은 끝마다 셋 · 줄은 다섯 가운데 둘까지 · 작은 글 "이야기는 다음 막에서 이어진다.". 닫으면 `story.interlude.1`.
- **② 끈 없는 칼집**(C1): 해냄 + 판을 본 가게의 판 안 · 벽. 새 그림 0장. `Ui.refresh_scabbard`와, 부르는 화면의 `day`를 오리 꼴로 읽는 길이라 카운터 · 폐점 · 정산 · 처음 화면 파일은 0줄.
- **③ 막간의 폐점 카드와 처음 화면 저장 줄**(C1 · C2): 카드 "막간 — 「칼집의 끈」 뒤" + 끝마다 형편 한 줄, 저장 줄 끝 " · 이야기 막간 — 「칼집의 끈」 뒤". "1막"이라는 말은 화면에 없다(2185, T450).
- **④ 막간 손님 판**(C3): 안셀모 의뢰 × 바스티아노 첫 피. 사본 셋 `data/commissions/variants/anselmo_bastiano_{kept,failed,declined}.tres` · 이야기 셋 `data/tales/anselmo_bastiano_*.tres`(`from_day` 60, 날 목록 0줄).
- **⑤ 걷기 줄** `walkinterlude`(C2).
- **⑥ 인물 노트**(`docs/story/characters.md`): 니노 · 바스티아노 · 타데오 · 아고스티노 · 안셀모.
- `story.ending.*` · `story.apprentice_asked`는 만들지 않았다(2690). 판정 · 카운터 0줄, 그림 0.
- **테스트**: 새 T449(막간의 틀) · T450(실제 5장의 막간), T262 ⑥ 고침(네 손 모두), 대본 채점 T490 줄 +2(`ROW_COUNT` 82 · 의뢰 서른), 의뢰 나무 수 134 → 137. **스토리 갈래의 다음 빈 번호 T451**, 다음 빈 결정 번호 2701.
- 변경 파일(`git diff --name-only 11180bd 1be9cd3`, 문서 전): `data/commissions/variants/anselmo_bastiano_declined.tres` · `_failed.tres` · `_kept.tres` · `data/day_schedule.tres` · `data/story/chapter_05.tres` · `data/tales/anselmo_bastiano_declined.tres` · `_failed.tres` · `_kept.tres` · `docs/plans/072-act1-end.md` · `docs/story/characters.md` · `scripts/day_ui.gd` · `scripts/economy/day_state.gd` · `scripts/story/prologue_panel.gd` · `story_chapter.gd` · `story_line.gd` · `story_text.gd` · `tests/chapter_tests.gd` · `counter_art_tests.gd` · `provoke_tests.gd` · `run_story_walk.ps1` · `run_ui_shots.ps1` · `score_script_tests.gd` · `second_opponent_tests.gd` · `sequence_tests.gd` · `stage_tests.gd` · `story_screen_tests.gd` · `story_tables.gd` · `story_tests.gd` · `story_walk.gd` · `story_walk_main.gd` · `tenth_opponent_tests.gd` · `timed_tests.gd` · `ui_shots.gd` · `tests/golden/story_walk_100.txt` · `story_walk_500.txt` · `tale_walk_100.txt` · `tale_walk_100_nostory.txt`.
- 문서(C4): 이 보고서 · `DECISIONS.md`(2689~2700 · 실행 줄 · 7134) · `docs/rules/commissions.md`(막 끝 이야기 넷) · `docs/rules/day-and-reputation.md`(막간 문단) · `BACKLOG.md`(071-1 닫음 · 088-4 한 구절 · 072-1~3) · `HANDOFF_BOARDS.md`(S-L-2 물음 넷) · `docs/story/characters-audit.md` · 로드맵 074 · 091 · `PROGRESS.md` · `CLAUDE.md` 9장 한 구절 · `HANDOFF.md` · `HANDOFF_HISTORY.md`.

## 2. 직접 실행해서 확인한 것 / 못 한 것

- 커밋마다 `tests\check.ps1`:
  - C1 OK(트리 `61fd9dc` — 테스트 411 ALL PASS · 골든 SAME · 스모크 OK · UI 165).
  - C2 OK(트리 `b1d84a0` — UI 170(새 장 다섯) · 골든 SAME). 바탕과 다른 UI는 기존 첫머리 판 넷뿐 — storyfit 줄에 칸 하나가 더해졌다.
  - C3 OK(트리 `a8ecd7e` — 테스트 ALL PASS · storygold SAME · storygold100 SAME(다시 쓴 것) · UI 73 same).
- `check.ps1 -Full` · `-Long`: 문서 커밋 뒤 돌림 — 결과는 HANDOFF 커밋 메시지.

**V1 — 찍기 장의 눈**(새 sonnet 하위 에이전트, 장은 `C:\godot\bravi-072-gold\shots\main-ui0\ui\`)

| 본 것 | 결과 |
|---|---|
| 판 글 · 줄 둘 · 작은 글 · 버튼 | 겹침 없음 — OK |
| 칼집 | 해냄은 끈 없는 칼집 / 못 해냄은 묶인 칼집 — OK |
| 폐점 카드 · 처음 화면 저장 줄 | 한 줄 안 — OK |
| 벽의 끈 없는 칼집 | 바뀌지만 작고 어두워 확 띄지 않음(BACKLOG 072-3 · S-L-2 Q-c) |

다섯 장 모두 OK.

**V2 — 걷기 여섯 손의 막간 줄**(C2, `C:\godot\bravi-072-gold\c2\walk.txt`)

| 손 | 막간 판의 날 | 끝 | 선 줄(flag) |
|---|---|---|---|
| always | 61 | kept | `story.end.scar.kept` · `knot.dojo` |
| half | 82 | kept | `knot.dojo` · `knot.physician` |
| halfb | 79 | kept | `knot.dojo` · `knot.physician` |
| declinekey | 69 | declined | `story.act.1` · `knot.dojo` |
| fail | 87 | failed | `story.end.scar.failed` · `story.act.1` |
| failhurt | 87 | failed | `story.end.scar.failed` · `story.act.1` |

- 줄 다섯이 모두 한 손 이상에 선다(2647).
- 막간 줄을 뺀 1675줄이 C1 바탕과 같다(다름 0). `walkqueue` 여섯 손 3.

**V3 — 막간 손님 판 뒤의 골든과 걷기**(C3)

- 골든 넷 다시 씀(`story_walk_100` · `story_walk_500` · `tale_walk_100` · `tale_walk_100_nostory`): `golden_day_diff -MinDay 60` RESULT OK. 처음 다른 날 넷 다 60(다른 날 수 42 · 442 · 103 · 123, 60 앞 0). 42일 골든은 그대로.
- 걷기 견줌(c2 ↔ c3): 같아야 할 줄(`walkchap` · `walkcameo` · `walkinterlude` · `bandend` · `walkgap` · `walkratio`의 창 `15-34` · `35-54` · `55-74` · `75-end` · `1-end`) 다름 0. `walkqueue` 여섯 손 4(한도 5).

| 손 | `walkratio 1-98` c3 | c2 | 막간 손님 판이 서는 날 | 사본 |
|---|---|---|---|---|
| always | 89,294,30 | 88,294,30 | 64 | kept |
| half | 90,294,31 | 89,294,30 | 85 | kept |
| halfb | 90,294,31 | 89,294,30 | 82 | kept |
| declinekey | 84,294,29 | 83,294,28 | 72 | declined |
| fail | 91,294,31 | 90,294,31 | 90 | failed |
| failhurt | 91,196,46 | 90,196,46 | 90 | failed |

- 사본 셋 모두 한 손 이상에 선다.
- **못 본 것**: 창에서의 플레이(막간 판이 서고 닫히는 느낌 · 벽 칼집이 바뀌는 순간 · 막간 손님 판의 손맛).

## 3. 계획과 다르게 한 것

- ① **막간 손님 판의 보수 60 → 55** — T145(법정 대리 의뢰의 보수 60이 다른 모든 의뢰보다 커야 한다). 5장 열쇠 판 `edict_anselmo`와 같은 값. 그 뒤 골든 넷을 한 번 더 다시 썼다.
- ② T449 ①의 단언 — 계획은 "칸이 없으면 이름 · 카드가 빈다"였으나 시험용 목록에 다음 막의 장이 남아 지금 길의 이름 · 카드가 선다 → "막간 글이 끼지 않는다"로.
- ③ 찍기 `closing-result-apprentice-full`의 `dice_seed`를 7로 고정(090에서 온 것 — 1일차라 `restore`를 안 거쳐 씨앗이 달리기마다 달라 견습의 굴림이 기록 줄에 실렸다). C1의 "UI 다름 0"에서 이 한 장만 예외.
- ④ `tests/run_ui_shots.ps1`의 `$count` 158 → 163(새 장 다섯).
- ⑤ 계획 표 밖의 단언 둘을 고침 — `tests/second_opponent_tests.gd` T78의 상대 표(바스티아노 줄에 사본 셋) · `tests/tenth_opponent_tests.gd`의 바스티아노 의뢰 목록(C3 표 8번).
- ⑥ 인물 노트의 백틱 `interlude_lines`를 "막간 줄"이라는 말로(T425가 백틱 낱말을 플래그로 읽는다).
- ⑦ 계획의 "C1 뒤 걷기 바탕"을 C2 구현 뒤에 받음 — 5장 데이터만 C1 것으로 잠깐 되돌려 걷고 되돌림(결과는 같음).
- ⑧ `scabbard_untied`는 모든 장을 훑어 막이 넘어가도 참으로 남는다(계획이 "지금 장"을 말하지 않아 영구로 읽음).

## 4. 사용자가 결정해야 할 것

- **판 S-L-2의 Q-a~Q-d**(073이 연다 — `docs/HANDOFF_BOARDS.md`): Q-a 처음 화면 저장 줄이 "이어진다"로 읽히는가 · Q-b 막간 판이 게임의 끝처럼 읽히지 않는가 · Q-c 벽의 칼집이 바뀐 것이 보이는가(V1: 작고 어두워 확 띄지 않음 — 안 보이면 그림 1장의 덧계획 072b) · Q-d 니노의 청함이 "칼이 아니라 펜"으로 읽히는가. 답이 없으면 지금 값 그대로.
- **막간 손님 판의 보수 55** — 60을 원하면 법정 대리 쪽을 손본다.
- **BACKLOG 072-1** — 막간 손님 판을 2막 앞에서 끝낼지(097).
- 사용자 결정 2650은 여전히 답 없음((가) 40% — `walkratio 1-end` 늘 해냄 40 그대로).

## 5. 다음 작업 제안

- **073(1막 점검 · 판 S-L-2 — 로드맵 074 399행 · 091 415행)**: 064 결정 1541의 아홉 줄과 074의 완료 기준 열, 맹세의 표(1563)를 새 의뢰까지 다시 셈, BACKLOG 가름, 판 S-L-2를 엶. 가지는 `story-072`에서 `story-073`을 낸다. 차례표 이름 `story-096e2`.
- 088 · 089 · 090 · 072는 공용 `stage6-content`에 안 들었다(push 안 함) — 공용에 넣을 때는 가지 `story-072`를(088~090을 품는다). 규칙 갈래와 합칠 때 다시 셀 것: T490 줄 수(82) · 의뢰 나무 수(137) · `run_tests.gd` · `impact.psd1`.
- 계획 번호가 바뀌니 `/clear` 뒤 "계획 계속 진행해줘" — 073의 planner부터.

## 097이 받을 것

- 막간은 2막 첫 장이 열리면 저절로 끝난다(`interlude_now` null).
- 본 표시는 `story.interlude.1`. 청함 표시는 만들지 않았다 — 원하면 `interlude_flags_kept` 같은 칸을 097이 더한다.
- 2막이 열린 뒤 `story.prologue` 없는 옛 저장에 `prologue_resume_text`가 설 수 있다(계획 R6).
- BACKLOG 072-1(막간 손님 판의 끝 날) · 072-2(아델레의 증인 자리).
- 결정 7134(2막 로드맵에 "곁 세션의 몫" 절 — 새 상대 넷 · 의뢰인 여덟을 먼저 못 박고 결정 · T · 상대 번호 구간을 나눔).
