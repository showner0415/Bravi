# 계획 109b2 보고서 — 람베르토의 의뢰인 그림

- 계획: `docs/plans/109b2-lamberto-client-portrait.md` v2.1. v1.1은 tech 1회차 REVISE(T1 · T2) → 2회차 APPROVE, 그 길(파츠 합성)은 사용자 답으로 v2에서 닫음. v2는 tech REVISE(T1)를 메인이 v2.1로 반영(통과 조건 그대로 — 재검토 없음).
- 날짜: 2026-12-17 ~ 2026-12-21. 작업 폴더 `C:\godot\bravi-arttools`, 가지 `art-109b2`(`art-116b` ff7f0a2에서 냄). 결정 8285~8311, 새 테스트 ID 없음.
- 커밋: C0p `785cfe4` · C0p2 `59c530b`(12-17) · C1 `655acdb` · C1b `22e55fb` · C1c `925951b` · C2 `65251be`(12-21) · C3(이 문서).

## 1. 한 일

- **의뢰인 그림 하나**(39 → 40, `assets/art/clients/lamberto.png`): 람베르토(`rite_lamberto`, 166일차 9장 곁). 결투 그림을 둘째 그림으로 넣어 생성한 가슴까지의 노인 — 대머리 · 흰 머리 테 · 짧은 흰 수염 · 바랜 자두빛 외투(`#94788C` / `#7C6375`), 보는 쪽 왼손에 짙은 나무 지팡이(`#5A4636` / `#4A392C`), 표정 "지켜봄". `NO_PORTRAIT` 1 → 0.
- 생성 **3장**(모델 `gpt-6.2-sol` · 추론 `high`): 첫 장은 자 FAIL 2 · 눈 확인 걸림, 둘째 장은 자 통과 · 같은 사람 걸림(멈춤 조건), 사용자가 상한을 없애고 손가락 · 주먹 · 팔 이음을 늘 보라고 해서 셋째 장 — 눈 확인 전부 통과, 자 4개 근소하게 걸림(사용자가 받음). 칠 옮김은 0장.
- 감은 눈 장(`blink/lamberto.png`, "붙임"): `BLINK_BOXES` 26 → 27. 의뢰인 찍기 표 33 → 34.
- 변경한 파일(C0p ~ C2): `assets/art/clients/lamberto.png` · `blink/lamberto.png` + `.import` · `assets/MANIFEST.md` · `data/commissions/story/rite_lamberto.tres`(세 줄) · `tests/counter_art_tests.gd` · `tests/ambient_motion_tests.gd` · `tests/client_shots.gd` · `tests/run_client_shots.ps1` · `tests/chapter_tests.gd`(T470 [③]) · `docs/style/`(명세 · GENERATION · prompts 셋 · samples · basis · tools 덮개) · `docs/STYLE_BIBLE.md`. `partsclient.ps1` 고침은 되돌림.
- 문서(C3): `docs/DECISIONS.md`(계획 109b2 절 8285~8311) · 이 보고서 · `docs/rules/commissions.md` 16행 · `docs/HANDOFF_BOARDS.md`(판 109b2 · 109b2-S0 · 109b2-G) · `docs/BACKLOG.md`(109b-10 닫음 · G02-1 · 116b-2 · 116b-6 덧붙임 · 109b2-1~) · `docs/PROGRESS.md` · `docs/HANDOFF.md` · `docs/HANDOFF_HISTORY.md`. `scripts/` · 일정 · 사연 글 · 골든 0줄. `CLAUDE.md` · 로드맵 097 · `act2-faces.md` · `docs/story/`는 0줄(합칠 때 — BACKLOG 109b2-n).

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

| 확인 | 결과 |
|---|---|
| 판 K(자 시험, 0장) | FAIL 0 · PASS 41 |
| 판 S1(스케치) | 블라인드 통과(지팡이), 눈 확인 첫 번 걸림(두 팔이 같아 보임 · 윗끝 짧음) → 스케치 고침 → 둘째 번 통과 |
| 판 G1(첫 장) | 자 FAIL 2(지팡이 폭 38.0px · 윗끝 0.941 Fh) · 눈 확인 걸림(얼굴 넓음 · 몸 두꺼움) · 블라인드 통과 |
| 판 G2(둘째 장) | 자 FAIL 0 · PASS 24 · 블라인드 통과 · 같은 사람 걸림(코 · 어깨 · 표정 · 늘어뜨린 팔) |
| 판 G3(셋째 장 — 받음) | 블라인드 통과 · 눈 확인 아홉 물음 전부 통과(손가락 넷 · 팔 이음 · 같은 사람 · 표정) · 자 FAIL 4 근소(어깨 2.031/2.01 · 지팡이 폭 40.0/42.5 · 윗끝 0.613/0.6 · 기울기 -0.14/0) · Fh 168 |
| 감은 눈 W1 · W2 · W3 | W2 "고침" → W3 → 다시 본 W2 "붙임", `-Verify` 세 값 0 |
| V1 `check.ps1 -Budget 300` | OK(T470 [③]을 고친 뒤 — 첫 실행은 FAIL 1) |
| V2 의뢰인 찍기 | `RESULT: OK (CLIENT SHOTS OK 34, 1280x720, error lines 0, warning lines 0)` · `portrait,` 34줄 모두 (80, 120) 300×450 — 116b가 못 돌린 둘(116b-6)도 함께 찍힘 |
| V3 `-Full` | OK k1-7717516 — tests ALL PASS · 스모크 · 카운터 23 · 걷기 골든 42 · 100 · 상대 57 · 패턴 167 · UI 199 |
| `check027.ps1` | 못 찾은 수가 C1 때(`c027-after.txt`)와 같음 |

확인 못 한 것: 창에서의 눈 판정(찍기 34장은 수 열만 봄 — 카운터 합성이 대신 봄) · 손으로 한 플레이 · 깜빡임의 움직이는 모습 · 손맛.

## 3. 설계 문서와 다르게 구현한 부분과 이유

- 생성 상한 2장을 넘어 **3장**을 썼다 — 둘째 장이 멈춤 조건 ②에 걸려 선택창으로 물었고 사용자가 상한 자체를 없앴다(8306).
- 근소한 자 넷(어깨 · 지팡이 폭 · 윗끝 · 기울기)을 통과로 받았다. 메인이 넘긴 것이 아니라 사용자가 셋째 장을 받은 것이다(8307).
- 판 S1에서 스케치를 한 번 고쳤다(쥔 팔 두 마디 · 빈 주먹 y 570~669 · 윗끝 0.546 Fh — 8303).
- 깜빡임은 W3까지 갔다(눈꺼풀 선 길이 18 · 굵기 8 — 8308). 계획의 "굵기 6 시작"에서 고침.
- 계획이 놓친 것: `tests/chapter_tests.gd` T470 [③]이 "곁 의뢰에 그림이 없다"를 단언해 V1이 FAIL 1 → "그림이 `lamberto.png`다"로 고침(뼈대 115의 테스트, 8309).
- 명세 절은 116b보다 짧다("계획 109b2의 줄" — 넣는 그림 둘 · 바꾸는 줄 · 판정 줄의 수치만).

## 4. 사용자가 결정해야 할 것

- **꼭 정할 것 없음**(위임 묶음 — 사용자 답은 8300 · 8301 · 8306 · 8307).
- **판 109b2**(`%TEMP%\bravi-109b2\board-109b2.html`): 막지 않음, 기본값 모두 "이대로". 물음 넷 — ① 지팡이의 꼴 ② 같은 사람으로 보이는가(결투 그림과 다른 곳) ③ 표정 "지켜봄" ④ 그 밖. 색 · 칠이면 0장 덧계획 109b2b, 꼴 · 얼굴 · 몸이면 새 장 수는 사용자가 정한다(상한은 없음).
- 막지 않는 볼 거리(BACKLOG 109b2-1~): 굵고 짧아 몽둥이로 읽힐 여지가 조금(블라인드 셋 다 둘째 후보로 몽둥이 · 칼집을 듦) · 셋째 장의 엄지가 안 보임 · 늘어뜨린 손 넷째 손가락 마디 선 하나 모자람 · 늘어뜨린 손이 카운터 띠에 잘려 작게 보임.

## 5. 다음 작업 제안

- 다음은 사용자가 고른다: 119b(뼈대 119 뒤 — 시작 가능, 상한 · 몫이 없어졌으니 "의뢰인 몫 4" 줄은 "109b2가 3장 씀, 몫 셈은 사용자 답으로 닫음"으로, 그 앞에 BACKLOG 116b-n의 규칙 좁힘 결정) · 114b2 · 109b4 · G06b · 판 109b2의 답이 부르면 109b2b.
- 뼈대가 `art-109b2`를 합칠 때: BACKLOG 109b2-n(합칠 때 달 것) — `art-109b2`는 `art-116b`(`art-114b`까지 + `story-116`)를 통째로 담는다. `rite_lamberto.tres`의 `load_steps` · `8_portrait`, `counter_art_tests.gd`의 `NO_PORTRAIT` 다시 셈, T470 [③] 고침, `BLINK_BOXES` 27 · 찍기 34는 합친 나무에서 다시 셈.

## 검토 라운드

v1.1 tech 2회(REVISE → APPROVE) · v2 tech REVISE(T1, 메인이 v2.1로 반영) · design 해당 없음(의뢰인 그림만).
