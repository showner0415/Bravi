# 보고서 A06 — 글의 흘림: 인물의 말이 한 자씩 · 클릭 한 번에 끝까지 · 다시 보는 글은 즉시 · 속도 설정 · 새 글자의 사건 (2026-12-09)

계획 `docs/plans/A06-text-flow.md` v2 · 결정 6070~6093 · 가지 `sound-A06`(A03 끝 `e43a662` 위, 작업 트리 `C:\godot\bravi-sound`). 검토 2회: 1회차 design APPROVE · tech REVISE(T1) → 2회차 tech APPROVE.

## 1. 한 일

- **흐름 노드** `scripts/ui/text_flow.gd`(새, `class_name TextFlow`): `Label`의 자식으로 붙어 글을 한 자씩 보인다(보통 40자/초, 쉼 — 쉼표류 0.08 · 문장 끝 0.2 · 줄임표 0.3 · 줄바꿈 0.2 · 문단 0.35초, 문장부호 덩이의 가장 큰 쉼 한 번, 속도에 비례). 좌클릭 · Enter/Space · Esc 누름이 그 화면의 흐름을 모두 끝까지 보이고 입력은 삼키지 않는다(버튼의 일이 그대로 일어남, 도착 누름 400 ms는 거름). 같은 하루 · 같은 인물 · 같은 글은 다시 흐르지 않는다. 차례(돌려보낸 말 → 사연)는 앞 흐름이 살아서 흐를 때만 기다린다. 첫머리 판이 서면 사연을 붙들고 판이 닫히면 흐른다. A04가 받을 신호 넷(`flow_started` · `char_shown` · `flow_finished` · `shown_at_once`), 그룹 `text_flow`. 소리는 내지 않는다.
- **설정** `scripts/settings.gd`: `text_speed`(slow · normal · fast · instant), 파일 칸 `text.speed`(있었거나 바꿨을 때만 적음, 옛 파일은 보통), `detach_for_run()`은 즉시. `scripts/ui/settings_screen.gd`: 화면 탭의 "글 흐름" 줄(버튼 넷).
- **화면에 걸기**: `scripts/commission/counter.gd`(사연 `Dialogue` · 돌려보낸 말 `DeclinedLine` · 흥정 대답 `HaggleLine`), `scripts/economy/settlement.gd`(`Reaction`), `scripts/economy/closing.gd`(폐점 `DeclinedLine`).
- **테스트** `tests/text_reveal_tests.gd`(새, T6070~T6077), `tests/run_tests.gd` · `tests/impact.psd1` 등록.
- **문서**: `docs/style/SOUND_BIBLE.md` 8.3 · 8.4 · 13절, `docs/rules/day-and-reputation.md`, `docs/rules/workflow.md`, `docs/DECISIONS.md` "계획 A06", `docs/BACKLOG.md` A06-1~3, `docs/PROGRESS.md`, 계획의 실행 줄, HANDOFF 사운드 갈래.
- 커밋: 계획 `123dd24` · C1 `56ae5ec` · C2 `34e63ba` · C3 `69ac475` · C4(이 문서).

## 2. 확인한 것 / 못 한 것

- `check.ps1 -Full` OK(C3 트리): 빠른 층 340 + 8(새 T6070~T6077 모두 통과) · 통계 9 · 스모크 · 카운터 · storygold 42 · 100 · 상대 57 · 패턴 125 · UI 152장 바탕과 같음. 카운터 걸음의 "diff 24"는 바탕 캐시가 `-Shots` 찍기 기록이라 생긴 PNG 줄 차이 — 판정 줄은 같다.
- 판정 · 데이터 diff 0: `scripts/duel` · `scripts/ai` · `commission.gd` · `*_condition.gd` · `day_state.gd` · `day_ui.gd` · `data` 빈 출력.
- 설정 화면 PNG(`settings-display`)를 새 sonnet 에이전트가 판정: 겹침 · 잘림 없음, 찍기에서 눌린 칸은 "즉시"(6076대로).
- T6076 실측: 데이터의 모든 사연이 보통에서 10초 안 — 최장 spar 250자 8.97초 · washer_ledger 280자 8.88초 · boar_drive 265자 8.87초. 느리게에서는 최장 11.96초. 그 밖 한마디 최장 2.11초.
- **못 한 것**: 게임 창에서 흐름을 직접 보지 않았다(계획대로 playtester 없음 — 손맛은 사용자). 장의 끼운 사연의 흐름 시간(BACKLOG A06-1). 헤드리스에서 GUI 누름이 버튼에 닿았는지(A06-3 — 소스 검사가 대신 지킴).

## 3. 계획과 다르게 한 것

- 테스트 파일 이름 `text_reveal_tests.gd`(6085) — `text_flow_tests`는 `flow_tests`와 겹쳐 check.ps1 표 검사가 막았다.
- `attach`에 테스트용 끝 인자 `flow_cps`, `after`는 `Variant`(6086). 속도 값은 `Settings.TEXT_CPS` 한 곳(6087).
- 줄바꿈도 쉼 덩이에 든다 — 문장 끝 + 문단은 0.35 한 번(6088).
- 붙든 · 기다리던 흐름을 클릭으로 끝내면 `flow_started` 없이 `flow_finished`만 난다(6089, A04에 넘김 — A06-2).
- 메인이 T6075의 단언 한 줄을 고쳤다(붙든 흐름은 `is_flowing()` 거짓 — 계획 6072의 붙들기 줄과 맞춤, 6091).
- 장의 끼운 사연 정보 줄은 넣지 않았다(6090).

## 4. 사용자가 정할 것

막는 것은 없다. 아래는 정해 둔 값이고 뒤집을 수 있다.

- 6070 속도 칸 느리게 30 · 보통 40 · 빠르게 80 · 즉시(설정 화면 탭). 값은 `Settings.TEXT_CPS` 한 줄.
- 6071 기억은 같은 하루 · 같은 인물 · 같은 글만. 날을 넘겨 기억하려면 한 줄(범위 글), 껐다 켜도 기억하려면 저장 칸이 필요해 새 계획.
- 6074 Esc도 흐름을 끝낸다. 정산에서 Enter는 흐름을 끝내며 곧 다음으로 넘어간다.
- 6075 돌려보낸 손님의 말도 흐른다(카운터에서는 사연보다 먼저).
- **손맛으로 볼 것(게임에서 직접)**: 40자/초와 쉼 다섯이 읽기 좋은가, 9초 가까운 긴 사연이 길게 느껴지는가, 돌려보낸 말 → 사연의 차례, 클릭 한 번에 끝나는 손맛. "느리게"에서는 최장 사연이 약 12초로 바이블의 10초를 넘는다 — 플레이어가 고른 칸이라 두었다. 길면 "느리게"의 쉼만 속도 비례에서 빼거나 자수를 올린다.
- 남은 것(A03에서 이어짐): A02 소리 후보(`C:\godot\bravi-sound-samples\<축>\`), Q5(ElevenLabs의 WAV · 상업 이용 · 길이 · 반복).

## 5. 다음 제안

- **A04 웅얼거림**(A03 · A06 위): 목소리 데이터(묶음 · 높이 · 빠르기)와 인물 칸, `TextFlow`의 신호에 음절을 거는 법, Voice 버스. 음절 파일은 A02가 들어와야 귀로 맞출 수 있으니, A04의 코드는 무음 흉내로 서고 소리는 A02 뒤에 맞춘다.
- A02는 사용자가 후보를 만들면 곧바로(듣기 판 HTML).
- 공용에 합치기는 A02의 1차 축 파일이 들어온 뒤 A03 · A06을 함께(A03 Q1 답 (나)).
