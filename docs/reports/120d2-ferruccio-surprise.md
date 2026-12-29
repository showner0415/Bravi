# 보고서 120d2 — 페루초의 놀라움: `draper_gown`의 한 갈래 사본 `draper_gown_s1_paid`

- 날짜: 2026-12-23 · 가지 **`story-120d`** · 작업 폴더 **`C:\godot\bravi-story120d`**
- 계획: `docs/plans/120d2-ferruccio-surprise.md` v1 · 결정 3158~3165(다음 빈 결정 **3166**, 다음 빈 테스트 **T479** — 새 테스트 ID 0)
- 검토: 1회(design APPROVE · tech APPROVE — 차단 0, 비차단 권고 둘은 아래 3 · 5번)
- 커밋: 계획 v1 d829b8c · 번호 옮김 f3c27b0 · C1 2156f2d · C2 2baff20 · C3 문서(이번)

## 1. 한 일

- **놀라움을 판으로 세웠다(3158 · 3159).** 새 의뢰 `data/commissions/variants/draper_gown_s1_paid.tres` — 되풀이 판 `draper_gown`(차례 칼 든 팔 → 칼 든 손 × 12 페루초)과 같은 판이고, 문은 `knot.town_gown` + `chain.widow.1`(185일차 과부의 판 첫째 `widow_1`을 맡아 정산한 손). 첫 문단만 새 글이다: "대학의 페루초가 학위 날을 기다리지 않고 남은 가운 값을 제 발로 치르고 갔소. 결투장은 적힌 날대로 치르겠다오. 요즘은 칼도 처음 연 줄부터 닫는다 하오." + 버릇 귀띔(S0 그대로). 둘째 문단은 S0 글자 그대로.
- `draper_gown.tres`에 `excluded_flags ["chain.widow.1"]` 한 줄 — 그 판을 맡은 손은 사본만, 안 맡은(거절한) 손은 원본만 만난다.
- `tests/story_tables.gd` `RECURRING_STEPS`에 한 줄(`done_from_day` 185).
- **자리(3162)**: `draper_gown`이 든 날 파일 열다섯 모두에 사본을 바로 뒤에 — 꼬리 `tail_b1` · `b6` · `c1` · `c6` · `d2` · `d5`, 머리 날 `day_187` · `191` · `198` · `201` · `205` · `208` · `212` · `215` · `219`.
- **`widow_1` 정산 한마디 둘을 55자로(3160)** — 해냄 65 → 55 · 못 해냄 57 → 55("적혔어요" · "열 개"만 빠짐).
- **테스트의 틀 넷(3161)**: `character_tests.gd` `_condition_sig`가 하위 자원을 제 칸으로 펼침(`_sig_value`) + T426 어김 단언 둘, `week2_frame_tests.gd` T409 ⑤ · `_step_start` · `_flag_sets`(새 `_recurring_stands`).
- 표 · 수(3163): 의뢰 트리 251 → 252(`provoke_tests` · `sequence_tests` · `timed_tests`), `score_script_tests.gd` `ROW_COUNT` 404 → 406(사본 두 줄), `swap_tests.gd`(`PLANNED_SWAPS` · `R08F_SWAPPED` 18 · `PRESERVED`), `counter_art_tests.gd` · `stage_tests.gd` · `second_opponent_tests.gd` 한 줄씩.
- 노트 `docs/story/characters.md`: ferruccio 놀라움 〔노트만 → 120d2〕 → 〔판〕 · 나오는 판, emilio S2 · 나오는 판.
- 골든 `tests/golden/story_walk_500.txt`(187일차부터).
- **번호 옮김(사용자 2026-12-23, 3165)**: 스토리 로드맵의 121(11장) · 122(2막 막간) · 123(2막 점검) → **129 · 130 · 131**. 고친 문서: `docs/plans/097-act2-roadmap.md`(머리에 옮김 줄) · `091-long-run-roadmap.md` · `docs/BACKLOG.md` · `docs/story/characters.md` · `characters-audit.md` · `docs/HANDOFF_BOARDS.md` · `docs/rules/commissions.md` · `AGENTS.md`(손맛 갈래는 132부터 — `C:\godot\bravi`의 작업 트리에도 같은 줄을 넣었다, 커밋은 Codex의 다음 커밋에 실린다).
- 문서(C3): `docs/DECISIONS.md` 3158~3165 + 실행 줄 · `docs/BACKLOG.md`(096e2-2 닫음 · 120-1 · 120c-5 닫음 · 새 120d2-1~3) · `docs/HANDOFF_BOARDS.md`(볼 거리) · `docs/story/characters-audit.md` · 로드맵 097 세 자리 · `docs/PROGRESS.md` · `CLAUDE.md` 9장 · 이 보고서 · `docs/HANDOFF.md` · `docs/HANDOFF_HISTORY.md`.
- `scripts/` · `data/opponents/` 0줄(`git diff --stat 51d7ee1 -- scripts/ data/opponents/` 빔).

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

확인은 모두 verifier가 돌렸다(메인의 모델이 Fable이라 check를 직접 돌리지 않는다).

- **글자 수**(구현자, PowerShell `.Length`): 사본 사연 276 · 첫 문단 139, 한마디 39 · 42 · 32 · 29, `widow_1` 해냄 55 · 못 해냄 55 — 모두 계획의 셈과 같다.
- **C1의 첫 check**: `CHECK: FAIL` — 실패는 `storygold500` 하나("187째 줄 앞뒤")뿐이고 예상된 골든 다름이다(tests A 91 · B 99 ALL PASS, `storygold` · `storygold100` 바탕과 같음). 계획은 이 걸음이 `-Long`에서만 돈다고 적었으나 날 · 의뢰 파일이 바뀌면 기본 걸음으로 돈다 — 차례를 바꿔 골든을 먼저 다시 썼다(3번).
- **V1 ① 골든 다시 쓰기**: `STORY WALK OK 500`, error lines 0.
- **V1 ② 날 견줌**(`golden_day_diff.ps1 -MinDay 187 -SkipFrame`): `RESULT: OK` — `story_walk_500` first 187 · last 499 · keys 180, 100일 골든 셋 keys 0 other 0, EARLY 없음.
- **V1 ③ 칸 견줌**(스크래치패드의 견줌 스크립트): `walk changed 90 (bad 0, first day 187), digest changed 90 (early 0), other 0` — `walk` 줄은 `draper_gown/opponent_12/` → `draper_gown_s1_paid/opponent_12/` 바꿈만 다르다.
- **V1 ④ 손으로 짠 판의 몫**: `walkratio2,always,181-210,19,90,21` · `walkgap2,always,181-210,3,202` · `walkratio2,always,211-240,10,90,11` · `walkgap2,always,211-240,13,228` — 119c · 120d 때의 수(19/90 · 10/90)와 같다.
- **V1 ⑤ 이벤트 골든**: `EVENT DIGEST OK 72 skipped 0`(`-Write` 없음).
- **V1 ⑥ `check -Long`**: `CHECK: OK` 열쇠 k1-3a558c6 — tests A 91 · B 99 · C 143 · D 84 ALL PASS(고른 87파일, 합 417), `storygold` 42 · `storygold100` · `storygold500` · `storylong`(3000) OK, UI 97 OK. 다섯 번 부름(PARTIAL 셋 · 메모리 부족으로 꺼짐 하나 · OK). 그 앞 verifier는 백그라운드 실행을 남긴 채 끝나 check가 꺼졌다(결과 없음 — 다시 돌림).
- **문서 커밋 앞 `check -Full -Long`**: `CHECK: OK` 열쇠 k1-3a558c6(C2 트리 2baff20 + 문서) — tests A 108 · B 138 · C 153 · D 95 · 통계 S1 5 · S2 4 ALL PASS(합 503 — 바탕과 같다, 새 테스트 ID 0), 걸음 여덟(smoke · counter · storygold · storygold100 · storygold500 · storylong · opponent · pattern) OK, UI 202 OK, `fail: -`. 네 번 부름(PARTIAL 셋 → OK). 이 트리가 129의 믿는 바탕이다.
- **확인 못 한 것**: 게임 창에서의 눈 확인은 하지 않았다(카운터에 사본의 사연 276자가 두 문단으로 넘침 없이 서는가 · 연습 화면의 목록). 사연 길이는 T117 · T601 · T609가, 화면은 UI 찍기 97장이 지킨다 — 사본만의 장은 따로 없다. 손맛 · 글맛은 사용자의 볼 거리(`docs/HANDOFF_BOARDS.md` "계획 120d2의 볼 거리").

## 3. 설계 문서와 다르게 구현한 부분과 이유

- **넘겨받은 범위(120d 3150)보다 넓다** — 계획 v1이 검토 앞에 정한 것이라 승인 범위 안이다: 꼬리 둘 → 여섯(T426 ⑤가 꼬리를 날과 상관없이 다 본다), `widow_1` 한마디 둘(120d가 쓴 글 — 표시를 남기는 판의 56자 한도), 테스트 틀 넷.
- **확인의 차례**: 계획은 C1 check OK → C1 커밋 → 골든 → `-Long` → C2 커밋이었으나, C1의 check가 예상된 골든 다름으로 FAIL해 골든을 먼저 다시 쓰고 `-Long` 한 번으로 둘을 함께 확인한 뒤 C1 · C2를 차례로 커밋했다(커밋의 내용은 계획과 같다). 다음 planner에게는 BACKLOG 120d2-3.
- tech 검토의 비차단 권고(꼬리 파일의 꼴 — `tail_b6`의 `load_steps=21format=3` · `tail_b1` · `tail_c1`의 쉼표 뒤 공백 없음)는 구현자 지시문에 적어 그대로 지켰다.
- `week2_frame_tests.gd`의 `_is_recurring_base`는 부르는 곳이 없어졌지만 남겼다(BACKLOG 120d2-2).

## 4. 사용자가 결정해야 할 것

막는 것은 없다.

- **받은 답**: 번호 겹침(BACKLOG 120c-5) — "스토리를 129~로"(3165). 다음 스토리 계획은 **129(11장)**.
- **3막 계획들의 번호 띠**: 손맛 갈래가 132부터 쓰니, 131(2막 점검)이 끝날 때 3막의 번호(스무 개 넘게)를 어디에 둘지 정해야 한다. 3막 로드맵 번호 124는 그대로 뒀다.
- **가지 합침**: `story-120d`(120d · 120d2)를 `story-120`에 언제, 127(Codex, `C:\godot\bravi`에서 커밋 없이 진행 중) · 126(`duel-126`)과 어떤 차례로 합칠지. 합칠 때 `C:\godot\bravi`에 남은 120d C1의 낡은 열한 파일은 버리고 이 가지의 것을 쓰며, `tests/golden/event_digest.txt`를 다시 쓰고 check를 다시 돌린다. 129를 이 가지에서 이어 갈지, 합친 뒤에 할지도 이 답에 달렸다(답이 없으면 이 가지에서 잇는다).
- 메인이 대신 고른 것(되돌리기 쉬움): 3158(문 `chain.widow.1` 그대로 · 문 날 안 밂) · 3159(사본 글 — "처음 연 줄") · 3160(`widow_1` 한마디 둘을 줄임) · 3161(테스트 틀 넷) · 3162(꼬리 여섯 · 머리 날 아홉) · 3163(표 · 수) · 3164(골든 · 확인).
- 볼 거리(판 아님): 사본이 놀라움으로 읽히는가 · 되풀이로 다시 서도 어색하지 않은가(해냄 한마디 "닫겠소" — BACKLOG 120d2-1) · 줄인 `widow_1` 한마디.

## 5. 다음 작업 제안

- **129 — 2막 6장(11장) 「끝을 보지 않는 판」**(로드맵 097의 옛 121 줄): `/clear` 뒤 새 planner부터.
- 곁: 119b · 114b · 111b · 109b · 106b · 104b · 101b · 100b(그림 갈래).
- BACKLOG 120d2-1~3.

검토 라운드 1회 · 최종 판정 design APPROVE · tech APPROVE.
