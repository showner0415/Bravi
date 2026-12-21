# 계획 119b 보고서 — 2막 의뢰인 그림 둘(도메니코 · 리차르다) + 의뢰인 색 규칙 좁힘

- 계획: `docs/plans/119b-domenico-ricciarda-portraits.md` v1.1. tech 1회차 REVISE(T1 — 판 K의 좋은 쪽 기준)를 메인이 v1.1로 반영 → 2회차 APPROVE. design은 해당 없음(그림 · 도구만).
- 날짜: 2026-12-21. 작업 폴더 `C:\godot\bravi-arttools`, 가지 `art-119b`(`art-109b2` 275ad95 + 뼈대 `story-119` dc4c697 합침). 결정 8312~8337(덧줄 8319a), 새 테스트 ID 없음. 작업 폴더 `%TEMP%\bravi-119b\`.
- 커밋: C0 `7ed93d2`(뼈대 합침) · C0b `29fdbfc` · C0p(계획 v1.1) `aad8f72` · C0c `f0f36b2` · C1 `b89c660` · C0d `80e8b56` · C1b `97e19e7` · C1c `7ec5d82` · C2 `5097aac` · C3(이 문서).

## 1. 한 일

- **의뢰인 그림 둘**(40 → 42):
  - `assets/art/clients/ricciarda.png` — 통 공방 과부 리차르다(`widow_1` · `widow_2` · `widow_4`). 뒤로 틀어 올린 쪽머리 · 짙은 리본, 밝힌 쪽빛 모직 상복(`#62628F` / `#525278`), 보는 쪽 오른팔에 낀 작은 나무 통, 보는 쪽 왼손에 늘어뜨린 남편의 가죽 칼띠(칼 없음). 표정 "단호함"(새 줄). 셋째 장, 칠 옮김 없음.
  - `assets/art/clients/domenico.png` — 칼집 장인 도메니코(`lastsheath_1~3`). 짧은 잿빛 머리 · 짧은 콧수염, 걷은 소매의 셔츠(`#A4AA98`) 위의 마른 이끼빛 가죽 가슴받이 앞치마(`#8A8F6C` / `#757A5B`), 반쯤 꿰맨 칼집과 바늘 · 실. 표정 "옹고집"(새 줄 — 8319a 입 폭). 첫째 장, 앞치마 칠 옮김 `7F7F59` → `8A8F6B`.
- **의뢰인 색 규칙을 견줌 줄로 좁힘**(사용자 답 — 8312): 명세 1부 "의뢰인과 카운터" · 바이블 8절 · 13.6 `CL` 줄 · 13.8 · `docs/rules/art-and-folders.md` 한 줄. 노프리 조끼는 (B) 좁은 예외(라파엘레 · 토마소와만 걸림, 칠 그대로 — 8313). BACKLOG 116b-n 닫음.
- **C0b(8337)**: 뼈대를 받은 뒤 T167에 걸린 변주 판 넷(`modesto_playbill` · `concetta_stall` · `cataldo_line` · `nofri_harvest`)에 그림 줄, `adele_record`는 `adele_notary.png`로.
- **이미지 생성 모델**(사용자 — 8336): `gpt-6.2-sol` → `gpt-6.3-sol`(계정에서 거절) → `gpt-6.3-astra` · `high`. 이 가지의 `CLAUDE.md` 7장 · `art-and-folders.md` · `run-codex.ps1`.
- 생성 **4장**(리차르다 3 · 도메니코 1), 감은 눈 장 둘(둘 다 붙임 — `BLINK_BOXES` 27 → 29), 의뢰인 찍기 34 → 36, `NO_PORTRAIT` 일곱 → 하나(`draft_oddone` — 곁 계획 118b로).
- 변경한 파일(C0b ~ C2): `assets/art/clients/ricciarda.png` · `domenico.png` · `blink/` 둘 + `.import` · `assets/MANIFEST.md` · 의뢰 여섯(`data/commissions/chains/widow_1 · 2 · 4` · `lastsheath_1 · 2 · 3`, 세 줄씩) · 변주 다섯(`data/commissions/variants/modesto_playbill` · `concetta_stall` · `cataldo_line` · `nofri_harvest` · `adele_record`) · `tests/counter_art_tests.gd` · `tests/ambient_motion_tests.gd` · `tests/client_shots.gd` · `tests/run_client_shots.ps1` · `docs/style/`(명세 · GENERATION · prompts 넷 · samples · basis · tools 덮개 둘 · `run-codex.ps1`) · `docs/STYLE_BIBLE.md` · `docs/rules/art-and-folders.md` · `CLAUDE.md` 7장(모델 줄).
- 문서(C3): `docs/DECISIONS.md`(계획 119b 절 8312~8337) · 이 보고서 · `docs/HANDOFF_BOARDS.md`(판 119b · 119b-S0 · 119b-G) · `docs/BACKLOG.md`(116b-n 닫음 · 118-1 · 119b-1~ · 119b-n) · `docs/PROGRESS.md` · `docs/rules/commissions.md` 16행 · `docs/style/act2-faces.md` 두 줄 끝 · `docs/HANDOFF.md` · `docs/HANDOFF_HISTORY.md`. `scripts/` · `data/opponents/` · 일정 · 사연 글 · 골든 · `chapter_tests.gd` · `story_tables.gd` 0줄.

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

| 확인 | 결과 |
|---|---|
| 판 K(자 시험, 0장 — 판 S0 답 뒤 새 꼴의 자로 다시) | 좋은 쪽 FAIL 0(옛 그림 다섯 PASS 8 · 8 · 8 · 7 · 7, 스케치 둘 PASS 19 · 19) · 나쁜 쪽 4/4가 그 줄에서 FAIL |
| 판 S0(스케치) | 블라인드 두 번 걸림(리차르다 "수녀" → "두건 쓴 여인 · 수도사", 도메니코의 가로 칼집 "총 · 석궁 · 무기") → 사용자가 소품을 바꿈(8330 · 8331) → 3회차 굳은 줄 통과 |
| 판 G1 | 도메니코 첫째 장: 블라인드 "가죽 · 바느질 장인" · 무기 아님 · 손 · 팔 걸림 없음, 자는 칼집 길이 1.35 Fh(문턱 1.3) — 받음(8334). 리차르다 첫째 장: 입 "꿰맨 입" · 칼띠 "막대 · 열쇠", 자 FAIL 셋 — 한 장 더 |
| 판 G2 | 리차르다 둘째 장: 입 · 칼띠 고쳐짐, 팔 옆에 뜬 선 둘 · 먼 눈썹 · 뭉툭한 주먹, 자 근소 둘(띠 끝 642 / 632 · 통 0.89 / 0.9 Fh) — 한 장 더 |
| 판 G3 | 리차르다 셋째 장: 블라인드 "통 가게 일꾼 · 허리띠 / 칼띠 · 무기 아님 · 뜬 선 0", 자 FAIL 1(띠 끝 고리 635 / 632) — 받음(8335) |
| 감은 눈 W1 · W2 | 둘 다 붙임, `-Verify` 세 값 0 |
| V1 `check.ps1 -Turn arttools -Budget 300` | OK k1-b00799c |
| V2 의뢰인 찍기 | `RESULT: OK (CLIENT SHOTS OK 36, error 0, warning 0)` |
| V3 `check -Full` | OK **k1-e675beb** — tests ALL PASS · 스모크 · 카운터 23 · 걷기 골든 42 · 100 · 상대 57 · 패턴 167 · UI 202 same |
| 찍은 카운터 장 눈 판정(리차르다 · 도메니코, 새 sonnet) | 막는 걸림 없음 · INFO 여럿(BACKLOG 119b-1~4) |
| `check027.ps1` | V1 3 · V2 outside 15 · V7 0 · V9 0(C1 때와 같음) |

확인 못 한 것: 게임 창에서의 손 플레이(playtester 안 부름) · 감은 눈의 움직이는 모습(창) · 손맛.

## 3. 설계 문서와 다르게 구현한 부분과 이유

- **소품이 바뀜**(판 S0의 사용자 답 — 8330 · 8331): 도메니코는 가로로 든 빈 칼집 · 송곳이 아니라 짓던 칼집과 바늘, 리차르다는 베일 · 감은 칼띠 · 통 테가 아니라 머릿것 없는 쪽머리 · 늘어뜨린 칼띠 · 작은 나무 통. 그에 맞춰 자의 표지 줄을 새 꼴로 다시 짜고 판 K를 다시 돌렸다(좋은 쪽 FAIL 0 · 나쁜 쪽 4/4) — **검토 뒤의 변경**이고 재검토는 받지 않았다(사용자 답을 옮긴 것).
- **이미지 생성 모델**(8336): 계획 · `CLAUDE.md`의 `gpt-6.2-sol` 대신 `gpt-6.3-astra`(사용자). 이 가지에서만 고쳤다.
- **C0b(8337)** — 계획에 없던 덧커밋: 합침 뒤 T167 때문에 변주 넷의 그림 줄과 `adele_record`의 그림을 먼저 넣었다(계획 v1.1이 나무와 맞춤).
- **생성 4장** — 계획의 첫 돌림 2장에서 리차르다 다시 그리기 둘(사용자 "한 장 더" 두 번). 상한은 없다(8306).
- **근소한 자 둘을 통과로 받았다** — 도메니코 칼집 길이 1.35 Fh · 리차르다 띠 끝 635. 메인이 넘긴 것이 아니라 사용자가 그 장을 받은 것이다(8334 · 8335).
- **옹고집의 입 폭**(8319a): 작업 0에서 "신중"과 한 칸만 갈려 입을 두 눈 사이 폭으로.
- 표정 줄 수: 계획 어림 49 + 2가 아니라 바이블 4절 50(명세만의 난처를 더하면 51).

## 4. 사용자가 결정해야 할 것

- **꼭 정할 것 없음**(위임 묶음 — 사용자 답은 8312 · 8330~8336, 물음 ① (나)).
- **판 119b**(`docs/HANDOFF_BOARDS.md`): 막지 않음, 답이 없으면 이대로. 띄울 장 `%TEMP%\bravi-119b\board-G3.html` · `board-G1.html` · 찍은 장 `%TEMP%\bravi-119b\shots\counter-ricciarda.png` · `counter-domenico.png`. 물음 ① 리차르다가 과부로 읽히는가(상중의 표시를 더할지) ② 리차르다의 띠 끝 고리가 카운터 선에 붙음 · 눈썹이 눈에서 조금 뜸 ③ 도메니코의 바늘 · 칼집이 읽히는가(바늘이 작고 칼집이 가죽 통으로 읽힘) ④ 노프리 좁은 예외 그대로(칠을 옮길지) ⑤ 그 밖. 색이면 0장 덧계획 119b2, 꼴 · 얼굴 · 손이면 새 장(장 수는 사용자가).
- **다음 곁 계획 고름**: 118b(부두 짐꾼 `draft_oddone` — 사용자 답으로 미룬 것) · 114b2 · 109b4 · G06b · 판 119b의 답이 부르면 119b2.
- **공용 · 다른 가지의 생성 모델 줄**을 `gpt-6.3-astra`로 맞출지(지금은 `art-119b`에서만 고침 — 공용 `CLAUDE.md` 7장 · `art-and-folders.md` · `run-codex.ps1`은 `gpt-6.2-sol`). 뼈대가 이 가지를 합치면 함께 들어간다.

## 5. 다음 작업 제안

- 다음은 사용자가 고른다: 118b(이 계획의 도구 사본 · 좁힌 색 규칙 · 판 K를 그대로 쓸 수 있다 — 꾸러미가 없어 꼴을 사연 한 판에서 새로 짠다) · 114b2 · 109b4 · G06b.
- 뼈대가 `art-119b`를 합칠 때: BACKLOG 119b-n — `art-119b`는 `art-109b2`(곁 계획 전부)와 `story-119` dc4c697을 담는다. 2026-12-21 지금 뼈대의 `story-120`(머리 2607fda — 계획 121 진행 중 WIP)과 dc4c697 사이에 이 계획이 고친 파일 가운데 바뀐 것은 `CLAUDE.md` 9장 · `concetta_stall.tres`(사연 한 문장 — 이 가지는 그림 줄만) · `chapter_tests.gd` 한 줄(T259, 이 가지는 0줄)뿐이다.

## 검토 라운드

tech 2회(1회차 REVISE T1 → 메인이 v1.1로 반영 → 2회차 APPROVE). design 해당 없음. 최종 판정: APPROVE(소품 바뀜과 새 꼴의 자는 검토 뒤 사용자 답을 옮긴 것 — 3번).
