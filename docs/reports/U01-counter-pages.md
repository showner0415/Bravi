# 계획 U01 보고 — 카운터 사연을 쪽으로 나눠 듣기 (2026-12-09)

계획 `docs/plans/U01-counter-pages.md` v2 · 결정 6001~6014 · 새 테스트 T601~T607 · 가지 `U01-counter-pages`(작업 폴더 `C:\godot\bravi-u01`, 공용 `stage6-content` 68452ab에서 갈라 규칙 갈래 R08c와 병렬로 돌았다).
사용자 지시(2026-12-09): "말이 한번에 다 나오니까 가독성이 떨어져. 일정량 나오고 내가 대답을 눌러야만 그 다음 대사가 나오도록" → "범위는 카운터만. 공용 맞장구 돌려쓰기. 이 세션에서 병렬로 진행".
검토: design 1회 REVISE(D1 — 되풀이 손님이 같은 사연을 날마다 다시 넘긴다) · tech 1회 REVISE(T1 — 들음 표시의 수명이 적히지 않았다) → v2(들음의 키 = 화면에 서는 사연 글, 수명 = 이 실행 전체, 표시는 끝까지 들었을 때만) → 둘 다 APPROVE. 라운드 2, 최종 판정 둘 다 APPROVE.

## 1. 한 일

| 커밋 | 내용 |
|---|---|
| `8f77d00` | 계획 v2 |
| `a1ca1fe` C1 | 새 `scripts/commission/dialogue_pages.gd`(`DialoguePages` — 쪽 나눔 · 맞장구 · 모드의 결정 · 누름 보호) · `scripts/economy/day_state.gd`(`heard_dialogues` · `mark_dialogue_heard` · `dialogue_heard`) · `scripts/game_session.gd`(`_heard_dialogues`) · `scripts/settings.gd`(칸 `reading.dialogue_all_at_once` · `detach_for_run`) · 새 `tests/counter_pages_tests.gd`(T601~T604) · `tests/run_tests.gd` · `tests/impact.psd1`. 화면 0줄 |
| `7b9e3b7` C2 | `scripts/commission/counter.gd`(+165행 — `page_mode` · `PageNext` · `PageAll` · `PageMark` · `next_page` · `reveal_all` · `is_paging` · `page_count`) · `scripts/ui/settings_screen.gd`(넷째 탭 "읽기" — `ReadingPaged` · `ReadingAllAtOnce` · `ReadingHint`) · T605~T607 · `tests/ui_shots.gd` · `tests/run_ui_shots.ps1`(152 → 156, 새 장 `counter-pages-first` · `counter-pages-mid` · `counter-pages-longest` · `settings-reading`). 기존 테스트 파일 11개 0줄 |
| C3 | 문서 — `docs/DECISIONS.md`(6001~6014 · 실행 ①~④) · `docs/rules/day-and-reputation.md`(하루 루프 1번 · 지금 만든 범위) · `docs/BACKLOG.md`(U01-1~9) · `docs/PROGRESS.md` · `docs/HANDOFF.md` · `docs/HANDOFF_BOARDS.md`(판 U1) · 계획 머리 한 줄 · 이 보고서 |

데이터 · 판정 · 채점 · 평판 · 흥정 · 저장 형식(`bravi_save.json`) · 사연은 0줄이다. 카운터만 고쳤고 첫머리 글 판 · 폐점 이야기 카드 · 정산 · 연습 카드는 그대로다.

쪽 나눔의 모습(T601 `pagestat`): 문단마다 한 쪽, 긴 문단은 문장 경계에서 한 번 더. **`SOFT_MAX` 110**으로 `pagestat,0,35,179,12` — 한 쪽 0 · 두 쪽 35 · 세 쪽 179 · 네 쪽 12(사연 226개), 평균 넘김 1.898(기준 1.0~2.0).

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

확인한 것(모두 `tests/check.ps1 -Turn u01 -Budget 450`, 메인이 전경으로):

- **C1**(트리 `66c2304`): `CHECK: OK` — 테스트 네 조각 · 통계 층 · 스모크 · 걷기 골든 · 상대 · 패턴 찍기 · UI 152가 바탕과 같음. `run_tests.gd` · `impact.psd1`을 고쳐 전부 돌았다. T601~T604 OK.
- **C2**(트리 `3888112`): `CHECK: OK` — 테스트 네 조각(B 96개 — 새 T605~T607 포함) · 스모크 · 걷기 골든 둘 · 상대 57 · 패턴 125 · UI 156(기존 152장 바탕과 같음 · 새 4장).
- 첫 확인에서 T607 하나가 실패했다("읽기 탭의 글 · 버튼이 판 밖") — 테스트의 잘못(탭을 바꿨다 돌아온 뒤 안내 글 노드를 다시 찾지 않고 옛 노드의 자리를 쟀다)이라 테스트에 한 줄을 더해 고쳤다. 게임 코드는 그대로.

확인 못 한 것:

- **게임 창**: 실제 게임에서 카운터가 현재 씬으로 열릴 때 쪽으로 서는가(`Ui.is_current_scene` 길은 자동 확인이 지나지 않는다). 계획의 playtester P1~P7(쪽 넘김 셋 · 마지막 대답 직후의 누름 보호 · 정산에서 넘어온 Space · 첫머리 판 · 짝 손님 · 설정 · 가장 긴 사연의 넘침) 전부.
- **손맛**: 쪽 길이 · 맞장구 말투 · 이어 붙은 쪽에서 새 문장을 찾기 쉬운가 · 처음 듣는 손님의 대부분이 두 번 넘김(세 쪽 179/226)인 것이 많은가(판 U1).
- **`-Full`**: 계획 번호가 바뀌는 커밋 앞의 전부 돌리기 — C1에서 통계 층까지 돌았고 C2 뒤로는 빠른 층만 돌았다.
- **설정 화면 다섯 장의 변화**: 계획은 탭 줄이 바뀔 것이라 했으나 `check.ps1`의 UI 견줌은 기존 152장 모두 같음으로 나왔다. 견줌이 무엇을 재는지(탭 줄이 든 장이 왜 같게 나왔는지)는 따져 보지 못했다(BACKLOG U01-9).

## 3. 설계 문서와 다르게 구현한 부분과 이유

- **`SOFT_MAX` 110**(계획 글의 100은 옛 값): 100에서 `pagestat,0,26,173,27` 평균 2.004로 기준 밖이라 10을 올려 맞췄다(결정 6012의 절차).
- `reply_text(base, page)` — 계획의 `seed` 인자 이름이 전역 `seed()`를 가려 `base`로. `_paragraph_ends` · `_best_cut`의 인자 이름은 `begin` · `finish`. `dialogue_heard("")`는 늘 거짓.
- 찍기 · T606이 쓸 의뢰(쪽이 셋인 첫 의뢰 · 사연이 가장 긴 의뢰)를 상수로 박지 않고 `data/commissions`를 정렬해 실행 때 고른다. 새 찍기 장 넷은 `_plan` 맨 끝에 둔다. T606은 `await` 없이 레이아웃을 두 번 부른 뒤 잰다. T605 ⑦의 키 넘김은 `InputEventAction(ui_accept)`를 `_unhandled_input`에 직접 넣는다. T607은 끝에서 설정 화면을 해제한다.
- 설정 화면 다섯 장이 바뀐다던 계획과 달리 견줌은 기존 152장 모두 같음(위 "확인 못 한 것").

## 4. 사용자가 결정해야 할 것

1. **판 U1**(창에서 본 뒤 — `docs/HANDOFF_BOARDS.md`): 쪽 길이 `SOFT_MAX` 110이 맞는가(두 번 넘김이 많으면 올려 한 번으로) · 맞장구 여덟 문장의 말투 · 설정의 처음 값(쪽으로).
2. **공용 가지(`stage6-content`)에 넣는 때**: 그사이 R08c가 공용에 들었으니 U01은 그 뒤에 합친다. 겹칠 파일은 계획의 "다른 갈래에 알릴 파일" 절. `CLAUDE.md`는 이 갈래에서 고치지 않았으니 합칠 때 메인이 9장에 한 줄을 더한다.
3. **playtester를 돌릴지**(사용자가 청할 때만).

## 5. 다음 작업 제안

사용자가 창에서 보고 판 U1 → 공용에 합침. BACKLOG U01-1~9는 계획 그대로(U01-9는 창에서 못 본 것).
