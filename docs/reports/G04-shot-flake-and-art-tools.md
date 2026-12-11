# 계획 G04 보고 — 찍기 흔들림 + 그림 도구 정리 (2026-12-12)

계획 `docs/plans/G04-shot-flake-and-art-tools.md` v1 · 결정 7357~7359 · 가지 `tools-art`(작업 폴더 `C:\godot\bravi-arttools`). BACKLOG G03-2 · G03-3 · G02-2. 이미지 생성 0장, 게임 코드 0줄.

## 1. 한 일

| 커밋 | 내용 |
|---|---|
| `5d8bd5a` C0 | 계획 v1(tech APPROVE 1회차, design 해당 없음) |
| `7176953` C1 | `tests/ui_shots.gd` `_closing_result_apprentice_full`에 주석 한 줄과 `day.dice_seed = 7` — 뼈대 가지(계획 072)의 두 줄과 바이트 같음 |
| `0a0f2ac` C2 | `docs/style/tools/lum.ps1`에 `-Stage`(H7 판정 · `H6=EYE` · 조용한 구역 · 290~990 띠 · 밝은 가장자리 · 위아래 회색 띠를 key=value로, 1280×720이 아니면 줄여서) · `docs/style/tools/README.md`(lum 줄, `brow_lift`는 값만) |
| C3 | 문서: DECISIONS 7357~7359 · BACKLOG(G03-2 · G03-3 · G02-2 닫음) · PROGRESS · HANDOFF G 문단 · 이 보고서 |

**흔들림의 까닭**: 그 장은 1일차로 하루를 짓는데 `_tale_hand_day`가 2일차부터만 `restore`로 씨앗 7을 넣는다. 1일차는 `DayState._init`의 `randomize()` 씨앗이 남아 `apprentice_roll`(견습 일의 해냄 · 보수)이 찍을 때마다 갈렸고, 그 값이 기록의 `state,` 줄과 장부 글에 실렸다. 새 게임마다 씨앗이 다른 것은 설계대로다(게임 버그 아님).

## 2. 확인한 것 / 못 한 것

- 같은 트리(ec0d012)에서 `check.ps1 … -Ui closing-result-apprentice-full -NoCache` 네 번: 넷 모두 `CHECK: OK`, 둘째~넷째 `vs prev: same`. 기록의 `state,` 줄은 하나뿐(견습 두 건 `done true` · 보수 32 · 24), `book,…,540,584`.
- `check.ps1 -Turn arttools -Budget 450`: OK, UI 165장 `vs base: diff 2`(그 장의 `state,` · PNG 줄 — 예상된 다름), 나머지 SAME.
- `check.ps1 -Full`: OK(트리 ec0d012) — 테스트 419개 ALL PASS, smoke · counter · storygold · storygold100 · 상대 찍기 57 · 패턴 찍기 125 OK.
- `lum.ps1`(구현자가 돌림): 옛 쓰임 출력 `fc.exe /b` 같음. `-Stage`를 G03의 1280 네 장에 — 기대 표와 정확히 같음. 게임 장 1920×1080 넷 — `scaled_from=1920x1080`, 값 차 0, `H7=PASS` 넷. 16:9 아닌 장(450×675) — `ERROR` 줄 · 종료 2.
- 못 한 것: 없음(창 확인이 필요한 것 없음).

## 3. 설계 문서와 다르게 한 것

- README 22행의 `brow_lift` 문장은 행 맨 끝이 아니라 설명 칸의 끝에 넣었다(표 행이라 맨 끝이면 칸이 깨진다).
- `lum.ps1` 3행의 옛 한글 주석은 그대로 두었다(파일 전체가 ASCII는 아니다 — 새 줄은 모두 ASCII, PS 5.1이 읽는 데 문제 없음).
- 줄이기 설정에 검토자의 비차단 제안(`PixelOffsetMode='HighQuality'` · `DrawImage(…, 'Pixel')` — G03의 `run.ps1`과 같게)을 받았다.

## 4. 사용자가 결정해야 할 것

- 없음.
- **알림**: 뼈대 072를 아직 받지 않은 다른 가지(규칙 `bravi-r02b` · 도구 `bravi-q02` 등)는 `closing-result-apprentice-full`이 계속 흔들린다(`-Full`의 `diff 2`). 뼈대나 이 가지를 받으면 사라진다 — 그때까지 그 장의 `diff 2`는 무시해도 된다.

## 5. 다음 작업 제안

- 다음 G 계획은 정해진 것 없음(결정 7360부터). 뼈대 세션의 097(2막 로드맵 — 곁 세션의 몫)이 서면 새 상대 · 의뢰인 그림을 받는다.
- 그 전에 할 수 있는 그림 일: H03-4(맞은 표정 머리 · 쳐내진 팔), 의뢰인 그림 손질(080b-4 · 080b-2 · 083b-4).
- 뼈대 세션에 넘길 것은 그대로다(HANDOFF G 문단 — G02 · G03 목록).
