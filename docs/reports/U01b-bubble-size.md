# 계획 U01b 보고 — 쪽으로 듣는 동안 말풍선을 글만큼 줄이기 (2026-12-10)

계획 `docs/plans/U01b-bubble-size.md` v2 · 결정 6015~6020 · 새 테스트 T608 · T609 · 가지 `U01-counter-pages`(작업 폴더 `C:\godot\bravi-u01`). 지시와 계획 · 검토는 2026-12-09, 구현 확인과 커밋은 2026-12-10.
사용자 지시(2026-12-09, U01의 새 화면 네 장을 본 뒤): "일단 글이 적어진만큼 말이 써진 ui가 말풍선정도로 크기가 줄었으면 좋겠어" · "그렇다고 아예 말풍선처럼 글자에 딱맞추라는건 아니야".
검토: tech 1회 REVISE(T1 — 찍기 판정의 글 바닥 한계가 16px 느슨해짐) → v2(`70 + 높이 − 16`) → APPROVE. design은 해당 없음(화면의 크기만). 라운드 2, 최종 판정 APPROVE.

## 1. 한 일

| 커밋 | 내용 |
|---|---|
| `b33bcb6` | 계획 v2 |
| `1bf7f6b` C1 | `scripts/commission/dialogue_pages.gd`(상수 `CHARS_PER_LINE` 38 · `SMALL_BUBBLE_LINES` 5, 함수 `estimated_lines` · `fits_small_bubble`) · `scripts/commission/counter.gd`(상수 `BUBBLE_RECT` · `SMALL_BUBBLE_HEIGHT`, 변수 `_bubble_panel`, 함수 `_paged_bubble_height` · `_set_bubble_height`, `_start_pages` · `reveal_all` 고침) · `tests/counter_pages_tests.gd`(새 T608 · T609, T606 한 줄) · `tests/run_ui_shots.ps1`(`counter-pages-*` 장의 판 크기 판정) |
| C2 | 문서 — `docs/DECISIONS.md`(6015~6020 · 실행 ①~⑤) · `docs/rules/day-and-reputation.md` · `docs/BACKLOG.md`(U01b-1~3) · `docs/PROGRESS.md` · `docs/HANDOFF.md` · `docs/HANDOFF_BOARDS.md`(판 U1 물음 ⑦) · 계획 머리 한 줄 · 이 보고서 |

쪽으로 듣는 동안 사연 판이 작은 고정 풍선(830×270)으로 선다. 판의 자리(410, 70)와 폭 830은 그대로, 아래 끝만 짧다. 대답 버튼 셋은 풍선 바닥 줄에 붙어 한 사연 안에서 움직이지 않는다. 마지막 앞 쪽이 다섯 줄을 넘는 사연(장의 열쇠 · 쪽 넷 등)은 처음부터 U01의 큰 판으로 듣는다. 다 펼치면(마지막 쪽 · "다 듣는다" · 설정) 판이 830×440으로 바로 돌아오고 글은 움직이지 않는다. 한 번에 보이는 길 · 판정 · 채점 · 저장 · 데이터는 0줄이다.

**재는 절차의 실행(결정 6019)**: 처음 값 300으로 `bubblemetric,56,127`(글 위 − 70 = 56, 다섯 줄 높이 127) → `ceil10(56 + 127 + 80)` = 270으로 굳힘. `bubblestat`: 작은 풍선 190 · 큰 판 36(쪽으로 듣는 사연 226개의 84% — 70% 문턱을 넘어 `SMALL_BUBBLE_LINES` 5 그대로), 가장 좁은 틈은 270에서 33. `CHARS_PER_LINE` 38 그대로(T609 ④ 통과). **굳은 값: `CHARS_PER_LINE` 38 · `SMALL_BUBBLE_LINES` 5 · `SMALL_BUBBLE_HEIGHT` 270.**

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

확인한 것: `tests/check.ps1` OK(트리 `4f997dd`) — 테스트 네 조각(A 79 · B 98 · C 86 · D 94) · 스모크 · 걷기 골든 둘 · 카운터 찍기 23 · 상대 57 · 패턴 125 · UI 156. **바탕과 달라진 UI 장은 `counter-pages-first` · `counter-pages-mid` 둘뿐**(`counter-pages-longest`는 큰 판이라 그대로, 기존 152장 같음).

확인 못 한 것:
- 게임 창: 풍선에서 큰 판으로 바뀌는 순간의 느낌, 계획의 playtester P1~P5 전부.
- 손맛: 높이 270이 "말풍선쯤"으로 보이는가, 큰 판으로 듣는 36개 사연과의 차이.
- `-Full`.

## 3. 설계 문서와 다르게 구현한 부분과 이유

1. `_start_pages`에서 `_show_page()`를 먼저 부르고 그다음 `_set_bubble_height`를 부른다(계획 1-6은 반대 순서). 크기를 먼저 넣으면 줄바꿈 전 라벨의 폭(한 문단이 한 줄 — 2293px)에 판이 넓어졌다(T609 ① · ② · ⑧이 잡음 — 계획의 위험 절이 내다본 갈래).
2. `_set_bubble_height`가 다음 프레임에 크기를 한 번 더 맞춘다(`set_deferred`). 화면을 지은 그 프레임에 바로 다 펼치면 라벨의 최소 높이가 옛 값이라 판 높이가 3931로 커졌다. 실제 게임에서는 도착 보호 400ms 때문에 그 순서가 생기지 않지만 안전장치로 넣었다. T609 ③의 "1쪽에서 바로 reveal_all" 칸은 실제처럼 레이아웃을 두 번 지난 뒤에 부르게 고쳤다.
3. T609 ③의 견줌 카운터는 FOLLOW 대신 `Mode.ALL_AT_ONCE`로 짓는다(현재 씬 · 설정에 기대지 않게).
4. 테스트의 잘못 둘을 고쳤다: 판을 찾는 도우미가 라벨에서 두 단계만 올라가 판이 아니라 안쪽 여백 컨테이너를 쟀다(세 단계로 — T606의 그 줄도), 서식 글의 `70%`를 `70%%`로.

## 4. 사용자가 결정해야 할 것

1. **판 U1 물음 ⑦**(창에서 본 뒤 — `docs/HANDOFF_BOARDS.md`): 풍선의 크기 · 폭, 펼칠 때 판이 내려가는 느낌. "더 작게"면 `SMALL_BUBBLE_LINES` 4(큰 판으로 가는 사연이 늘어남), "폭도 좁게"면 BACKLOG U01b-2, "튄다"면 U01b-1(트윈).
2. **공용 가지에 넣는 때**: U01과 같다(R08c 뒤에 합침). `CLAUDE.md`는 이 갈래에서 고치지 않았다.

## 5. 다음 작업 제안

사용자가 창에서 보고 판 U1(물음 ⑦ 포함) → 공용에 합침. BACKLOG U01b-1~3은 계획 그대로.
