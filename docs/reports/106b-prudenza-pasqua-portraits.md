# 계획 106b 보고서 — 의뢰인 그림 둘: 프루덴차 · 파스콰

- 계획: `docs/plans/106b-prudenza-pasqua-portraits.md` v1. 검토 1회 — tech APPROVE(권고 한 줄 반영: 합칠 때 상수 이름으로 맞춤), design 해당 없음(그림 · 데이터 · 테스트 표만). 라운드 수 1. 최종 판정: APPROVE.
- 날짜: 2026-12-14. 작업 폴더 `C:\godot\bravi-arttools`, 가지 `art-106b`(`art-104b` ae41518에서 냄, 뼈대 `story-106` dc334ec를 받음 — 합침 2ac914e). 결정 8058~8072(+ 덧줄), 새 테스트 ID 없음.
- 커밋: 준비 `2ac914e` · C0 `6239406`(계획 v1) · C1 `2c34874`(견본 · 명세 · 바이블 · 프롬프트 둘) · C2 `2ccff71`(그림 · 감은 눈 장 · 데이터 · 테스트 · 기록) · C3(문서). C1b 없음(다시 그리기 없음).

## 1. 한 일

- **의뢰인 그림 둘**(32 → 34, `assets/art/clients/` 34장): 프루덴차(`circuit_prudenza` · `letter_1~4`, `prudenza.png`) · 파스콰(`inn_1~3`, `pasqua.png`). `NO_PORTRAIT`를 106b가 다시 비움(그림 빠짐 0).
- 프루덴차: 자노비의 누이, 가운데 가르마로 높이 올린 작은 쪽머리, 포도주 드레스(`#6C4653`)에 크림 목 천, 닫은 장부를 두 손으로 들고 그 위에 봉랍 없는 편지. 표정 새 줄 "신중". 파스콰: 둥글고 작은 여관 안주인, 쑥빛 리넨의 머릿수건과 앞치마, 병녹색 드레스(`#3E5947`), 왼손에 구리 손촛대(구리는 소품에만), 허리에 열쇠 고리. 표정 새 줄 "푸근함".
- 생성 2장 / 상한 4(사람마다 1), 다시 그리기 0 · 막힌 호출 0. `gpt-6.2-sol` · `high` · read-only를 호출마다 명시. 칠 옮김 둘(0장): 프루덴차 드레스 `72474E` → `6C4653` · 파스콰 드레스 `425B47` → `3E5947`.
- 감은 눈 장 둘(`assets/art/clients/blink/`, 덮개 굵기 6, `-Verify` 세 값 0): 깜빡이는 의뢰인 18 → 20.
- 변경한 파일: `assets/art/clients/prudenza.png` · `pasqua.png` · `blink/` 둘 + `.import` 넷 · `assets/MANIFEST.md` · 의뢰 여덟 `data/commissions/story/circuit_prudenza.tres` · `chains/letter_1~4.tres` · `inn_1~3.tres`(각 세 줄) · `tests/counter_art_tests.gd` · `tests/chapter_tests.gd`(T455 ③) · `tests/ambient_motion_tests.gd`(`BLINK_BOXES`) · `tests/client_shots.gd` · `tests/run_client_shots.ps1`(찍기 28) · `docs/STYLE_BIBLE.md` 4 · 8절 · `docs/style/STYLE_SPEC.md` · `docs/style/GENERATION.md` · `docs/style/basis/`(원본 둘 + README) · `docs/style/prompts/106b-*.txt` · `docs/style/samples/106b-clients.html` · `docs/style/tools/blink-*.psd1`.
- 문서(C3): `docs/DECISIONS.md`(계획 106b 절) · 이 보고서 · `docs/rules/commissions.md` 16행 · `docs/style/act2-faces.md`(prudenza · pasqua 줄) · `docs/HANDOFF_BOARDS.md`(판 106b) · `docs/BACKLOG.md`(106b-1~9) · `docs/PROGRESS.md` · `docs/HANDOFF.md` · `docs/HANDOFF_HISTORY.md`. `scripts/` · 일정 · 사연 글 · 골든 0줄.

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

| 확인 | 결과 |
|---|---|
| 판 S0(스케치, 생성 0) | 굳은 확인 31 PASS · 0 FAIL · 8 INFO, 눈 확인 PASS, 색 시안 셋 그대로(8062a 없음, 자두빛 대안 안 씀). 고친 것: 파스콰 얼굴 반폭 · 얕은 호 눈썹 · 머릿수건의 정수리 매듭과 접힘선 · 초 키움, 프루덴차의 편지를 장부 위로 8유닛 |
| 판 S1a 프루덴차 | 18 PASS · 0 FAIL · 11 INFO. 닫힌 틈 둘을 `cutpocket.ps1`로 지움, 칠 옮김 후 가장 얇은 곳 안셀모 dH 22.1°. 눈 확인 통과(약한 주의: 편지 접힘선 · 얼굴이 조금 갸름) |
| 판 S1b 파스콰 | 22 PASS · 2 FAIL · 8 INFO — FAIL 둘(`no-prop-face` · `keys-waist`)은 자의 한계로 넘김. 칠 옮김 후 가장 얇은 곳 니노 dH 27.8°. 눈 확인 받음(약점: 머릿수건이 모자로도 읽힘 · 머리털이 안 보임 · 열쇠를 손에 쥠 · 약한 윙크 느낌) |
| 감은 눈 장 | W1 → W2 한 번에 둘 다 붙임, `-Verify` 세 값 0 |
| V1 `check.ps1` | OK(k1-be844de — tests ALL PASS 327, storygold · storygold100 same, UI 68 same/n/a) |
| V2 판 S5(playtester, 창) | `RESULT: OK (CLIENT SHOTS OK 28, 1280x720, error lines 0, warning lines 0)`, `portrait,` 28줄 모두 80,120,300,450, 두 장 눈 통과 |
| V3 `check.ps1 -Full` | OK(k1-4f849ca — PARTIAL 뒤 이어 OK, tests A 113 · B 116 · C 127 · D 94 · S1 5 · S2 4 ALL PASS, 스모크 · counter 23 · storygold · storygold100 · 상대 57 · 패턴 139 · UI 178) |

확인 못 한 것:

- 손으로 한 플레이(82일차 프루덴차 · 88일차 파스콰가 서는 날).
- 깜빡임의 움직이는 모습(T866이 덮음, 녹화 안 함).
- 파스콰의 열쇠 꾸러미 아래 끝이 카운터 윗선(y 540)에 닿아 끝이 살짝 묻히는 것(S5에서 걸림 — BACKLOG 106b-4).

## 3. 설계 문서와 다르게 구현한 부분과 이유

- 프롬프트 낱말: `dark bottle green` → `dark muted green`(금지 말 `bottle`), `cream` → `pale sand`, `band of forehead` → `space of bare forehead`, 파스콰의 머릿수건은 "목덜미 뒤 매듭"이 아니라 S0의 정수리 둥근 매듭.
- 표지의 마르치아 앞치마 줄은 "채널 차 ≤ 24"에서 "가장 가까운 부류가 이김"으로 바꿨다(S0).
- Codex 설정 파일의 기본 모델이 `gpt-6.2-astra` · `medium`으로 바뀌어 있었다(해시 BFCB1C04…C667). 호출마다 `-m gpt-6.2-sol` · `model_reasoning_effort=high` · `read-only`를 명시했고 기록 둘 다 sol · high였다.
- 계획 198행과 달리 `docs/style/tools/README.md`에는 blink 절이 없어 고치지 않았다(BACKLOG 106b-8).
- 판 S1b의 FAIL 둘은 8070 ①에 따라 메인이 자의 한계로 넘겼다(`no-prop-face` 107px — 머릿수건이 살 덩이 외접 상자의 윗 모서리에 걸림, `keys-waist` — 손에 쥔 고리의 윗부분이 허리선보다 16px 위).

## 4. 사용자가 결정해야 할 것

- **꼭 정할 것 없음**(위임 묶음 — 결정 8058~8072는 메인이 대신 고름 · 임시). 메인이 대신 고른 것: 후보 없이 한 장씩(8059 · 8066), 프루덴차의 꼴(8060), 파스콰의 꼴과 구리를 소품에 둔 것(8061), 색(8062), 표정 신중 · 푸근함(8063), 깜빡임을 붙인 것(8068).
- **판 106b**(`%TEMP%\bravi-106b\board-106b.html`): 띄움 · 막지 않음, 기본값 모두 "이대로". 물음 넷 — ① 파스콰의 색(구리는 손촛대 · 드레스 짙은 초록 · 리넨 쑥빛 / 대안: 드레스 자두빛) ② 프루덴차의 포도주색이 자노비의 누이로 읽히는가 ③ 얼굴과 소품 ④ 파스콰의 머릿수건이 모자로 읽히는가(대안: 머릿수건만 고쳐 다시 그리기 — 남은 몫 2장, 덧계획 106b2).
- 막지 않는 볼 거리: 프루덴차의 편지 접힘선과 갸름한 얼굴, 파스콰의 약한 윙크 느낌과 열쇠를 손에 쥔 것.

## 5. 다음 작업 제안

- 다음은 사용자가 고른다: 곁 101b · 109b(뼈대 109 뒤) · G06b · 104b2(머리).
- 뼈대가 `art-106b`를 합칠 때: 위 "합치는 쪽에 알릴 것"(결정 8072a) — `art-106b`는 `tools-art` · `art-100b` · `art-104b`와 뼈대 106까지를 통째로 담는다. 뼈대 107 · 108이 고친 겹치는 파일은 `tests/counter_art_tests.gd`(줄 번호가 아니라 상수 이름으로 맞춤, `NO_PORTRAIT`는 합친 나무에서 다시 셈) · `docs/rules/commissions.md`뿐이다. `CLAUDE.md` 9장 · 로드맵 097의 106b 끝 표시는 합칠 때 단다(BACKLOG 106b-9).

라운드 수 1 · 판정 APPROVE(tech) · design 해당 없음.
