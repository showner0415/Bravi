# 계획 063 보고 — 도움말 화면 다시 짜기 (2026-11-30)

계획 `docs/plans/063-help-screen.md` v2. 검토 2회: 1회차 디자인 APPROVE · 기술 REVISE(T1~T3) → v2, 2회차 기술 APPROVE(디자인은 이전 승인 유지). 최종 판정: 둘 다 APPROVE.

## 1. 한 일

처음 화면의 도움말을 한 판에 다 싣던 꼴에서 **쪽 탭 여섯**으로 바꿨다: 조작 · 자세와 빈틈 · 간격과 부위 · 상대 읽기 · 의뢰 · 하루와 가게. 글은 18에서 20으로 키웠고 판은 (100, 40, 1080, 580)으로 넓혔다(바닥 620은 그대로). 열면 늘 조작 쪽이 먼저 보이고, "돌아간다"나 Esc로 닫는다.

- 1부(C1 `bdb7d7a` · 확인 `b07ad76`): 내용 표 `scripts/ui/help_book.gd`(새 파일), 덮개 화면 `scripts/ui/help_screen.gd`(`HelpOverlay`, 새 파일), 목업 도구. 목업 여덟 장으로 꼴과 내용을 물었다 — 사용자 답 "쪽 탭 · 이대로 간다".
- 2부(C2 `c180214`):
  - `scripts/title.gd` — 예전 도움말 짓기를 걷고 `HelpOverlay.open(self)`를 부른다. `help_groups()`는 내용 표에서 편다.
  - `scripts/ui/help_screen.gd` — 스크롤 꼴과 꼴 고르기를 걷었다.
  - `tests/week_tests.gd` — T160 고침, 새 T229(쪽 · 길잡이 · 손 줄에 값 없음 · 키 바꿈이 따라감 등 아홉 갈래) · T230(누르고 · 탭 넘기고 · Esc · 닫기, 저장 있음/없음).
  - `tests/week2_frame_tests.gd`(T197) · `tests/manuscript_tests.gd` · `tests/part_effect_tests.gd` — 정적 높이 셈을 걷고 쪽마다 확인.
  - `tests/ui_shots.gd` · `tests/run_ui_shots.ps1` — 장 `help-posture` · `help-range` · `help-read` · `help-work` · `help-shop`(83 → 88), `helpfit` 여섯 줄, `$knownFit = @()`.
  - 지운 것: `tests/help_mock.gd` · `.uid` · `help_mock.tscn` · `run_help_mock.ps1`.
- 문서(C3): `docs/DECISIONS.md` 1520~1528 · 1528a~c, `CLAUDE.md` 5장(도움말 문장) · 9장(실행 줄), `docs/BACKLOG.md`(062-1 닫음, 063-1~4), `docs/HANDOFF.md`, 이 보고서.

## 2. 확인한 것 / 못 한 것

확인한 것(verifier, `tests/verify.ps1 -Shots`):

| 단계 | 결과 |
|---|---|
| 테스트 | ALL PASS **251/251**(249 + T229 · T230) |
| 스모크 | DAY SMOKE OK |
| UI 찍기 | **UI SHOTS OK 88** |
| 패턴 찍기 | 81, 귀띔 겹침 0 |
| 상대 찍기 · 부위 반격 찍기 | 57 · 23 |
| 마지막 줄 | VERIFY: OK |

도움말 여섯 쪽의 넘침 판정(`helpfit`)은 모두 판 안이다:

| 쪽 | 글 바닥 | 판 바닥까지의 틈 |
|---|---|---|
| 조작 | 534 | 70px |
| 자세와 빈틈 | 472 | 132px |
| 간격과 부위 | 570 | 34px |
| 상대 읽기 | 565 | 39px |
| 의뢰 | 503 | 101px |
| 하루와 가게 | 441 | 163px |

판 오른끝은 1180으로 정해진 자리 그대로다.

못 한 것:
- 골든(이벤트 다이제스트)은 돌리지 않았다. 결투 코드와 데이터를 한 줄도 고치지 않았기 때문이다.
- UI 바탕과의 해시 견줌을 하지 않았다. 이번 찍기가 가져오기 직후의 첫 찍기라 견줄 수 없다(BACKLOG 062-5). 바뀐 화면은 도움말뿐이고 다른 화면의 코드 diff는 0이다.
- 게임 창에서 탭을 마우스와 키보드로 넘겨 보는 손 플레이는 하지 않았다.

## 3. 설계와 다르게 한 곳

- T230의 "저장 없음" 갈래는 `save_unreadable = true`로 지었다. 세션의 실제 저장을 읽지 않으려는 것이다(`save_tests`와 같은 길). 버튼은 같다.
- `help_screen.gd`는 구현자가 셸 heredoc으로 통째로 다시 썼다. 메인이 diff를 읽어 확인했다.
- 쪽이 넘쳐 글을 줄인 곳은 없다(D9에 닿지 않음).

## 4. 사용자가 결정해야 할 것

없다. 사용자가 원하면 고를 것(막지 않음):
- 글 크기 20이 크거나 작은가.
- 마지막으로 본 쪽을 기억할까(지금은 늘 조작 쪽).
- 고유 검술의 표지 이름을 "상대 읽기" 쪽에 둘까(BACKLOG 063-2, 지금은 넣지 않음).

## 5. 다음 작업 제안

메인 스토리 묶음의 나눔(계획 064 「칼집의 끈」)을 마친다. v3의 2회차 검토는 디자인 APPROVE이고 기술은 진행 중이다. 그다음은 065(진행의 틀)다. 065는 `tale_line.gd`와 폐점을 고치므로 규칙 세션의 R05a가 합쳐진 뒤 시작한다.
