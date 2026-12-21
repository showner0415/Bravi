# 계획 119b2 보고서 — 리차르다를 둘째 장으로 (C3에서 선 지우기를 되돌림 — 아래 덧)

- 계획: `docs/plans/119b2-ricciarda-second-sheet.md` v1.1. 검토 1회차 tech REVISE(T1 — 옛 작업 폴더에서 베낄 스크립트 목록에 재기의 의존 파일이 빠짐 · 람베르토 전용 `w2.ps1`) → 메인이 계획의 그 줄을 고침 → 2회차 tech APPROVE. design은 해당 없음(의뢰인 그림).
- 날짜: 2026-12-21. 작업 폴더 `C:\godot\bravi-arttools`, 가지 `art-119b2`(`art-118b` a0e01b6 위). 결정 8361~8368, 새 테스트 ID 없음. 재기 · 판 도구는 저장소 밖 `%TEMP%\bravi-119b2\`.
- 커밋: C0p(계획 v1.1) `390bf48` · C1 `9b3f9e6`(그림 + 테스트 값) · C2(이 문서).

## 1. 한 일

- 사용자 지시(2026-12-21): 둘째 · 셋째 장을 나란히 다시 보고 "둘째 장이 더 낫다 — 뜬 선만 지우고 둘째 장으로 바꿔 줘". **8335(셋째 장 받음)를 뒤집었다**(8361). 생성 0장.
- 리차르다의 게임 그림을 둘째 장(원본 sha256 `F5DCF678…4C77`)으로 바꿨다: 같은 바탕 지우기 길(`clientmeasure -CutMode four`)로 재현한 뒤 뜬 선 둘을 `clientprops` `Move` 명세 하나로 지웠다. 뜬 선은 둘 다 소매 칠 위였다(A 133,418–138,435 · 64화소, B 77,481–110,508 · 171화소). 게임 그림 sha256 `019D570D…D0B3`(450×675).
- 감은 눈 장과 덮개를 둘째 장 눈 자리로 다시 써서 `BLINK_BOXES`의 `ricciarda.png`를 `Rect2i(173, 250, 105, 24)`로 고쳤다.
- 변경한 파일(C1 ~ C2): `assets/art/clients/ricciarda.png` · `blink/ricciarda.png`(`.import` 바뀜 0) · `docs/style/basis/client-ricciarda.png`(둘째 장 원본으로 교체) · `docs/style/samples/119b2-client-ricciarda-lines.psd1` · `docs/style/tools/blink-ricciarda.psd1` · `tests/ambient_motion_tests.gd`(`BLINK_BOXES` 한 줄) · `assets/MANIFEST.md` 두 줄 · `docs/style/basis/README.md` 81행 · `docs/style/GENERATION.md` · `docs/DECISIONS.md`(계획 119b2 절 8361~8368) · 이 보고서 · `docs/HANDOFF_BOARDS.md`(판 119b 고침 · 판 119b-G) · `docs/BACKLOG.md`(119b-2 고침 · 119b2-1 · 119b2-n) · `docs/PROGRESS.md` · `docs/HANDOFF.md` · `docs/HANDOFF_HISTORY.md`. `scripts/` · `data/` · 판정 · 일정 · 골든 0줄.

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

| 확인 | 결과 |
|---|---|
| 재현 시험 | 셋째 장 원본 → 옛 게임 그림 `37A8A21B…`와 같음. 둘째 장 원본을 두 번 → 둘 다 `AE533959…`(판 G2의 `g\ricciarda-2.png`와 같음) |
| 굳은 확인 | `clientprops -Verify` `outside_zone_changed=0` · `protect_changed=0` · `alpha_changed_outside_zone=0` · `rederive=same`, `facetouch -Verify` `outside_changed=0`(inside 456 · foreign_color 0), 선 상자 안 어두운 화소 A 64 → 0 · B 171 → 1, 두 번 돌려 sha 같음 |
| 자 다시 잼 | PASS 17 · FAIL 2 — `mk-belt` 642 / 632 · `mk-barrel` 0.89 / 0.9 Fh뿐(사용자가 받음 8361), 판정이 바뀐 줄 0 |
| 눈 판정(새 sonnet) | `EYE: PASS` — 뜬 선 · 지운 자국 · 다른 뜬 표시 안 보임. 4배에서만 손목 소매 주름 윗끝의 돌기 · 쐐기 하나, 팔 그림자 띠 윗끝 모서리(INFO — BACKLOG 119b2-1). 명세 고침 0회 |
| 깜빡임 W1 · W2 | 붙임, `-Verify` 세 값 0, W2 1회에 통과(약간 "=" 꼴 INFO) |
| V1 `check -Turn art119b2 -Budget 300` | OK k1-c7a4cdb(tests fast 12파일 ALL PASS · UI 76 same) |
| V2 의뢰인 찍기 | `CLIENT SHOTS OK 37`(error 0 · warning 0) + 찍은 카운터 장 `SHOT: PASS`(띠 끝이 카운터 윗선 바로 위에서 끊김 INFO) |
| V3 `check -Full` | OK k1-c7a4cdb — 테스트 518 ALL PASS(A 118 · B 139 · C 157 · D 95 · S1 5 · S2 4), 스모크 · 카운터 23 · 걷기 골든 42 · 100 · 상대 57 · 패턴 167 · UI 202 same |

확인 못 한 것: 게임 창에서의 손 플레이 · 감은 눈의 움직임 · 손맛.

## 3. 설계 문서와 다르게 구현한 부분과 이유

- 뜬 선이 계획의 "팔 옆 바탕"이 아니라 **소매 칠 위**였다 — `Zone`만 쓰고 `Protect`는 없다. 알파 덩이 수는 전후 1 / 1이라 8365 ③은 선 상자 안 어두운 화소 수로 셌다.
- 작업 0 ③의 `clients-sha.txt`는 만들지 않고 `git status`로 바뀐 파일을 봤다. 작업 1의 게임 크기 장은 따로 만들지 않고 온 장(450)으로 눈 판정했다.
- 판(`board-119b2.html`)은 메인이 직접 써서 띄웠다. `-Verify`에 `-Fill` · `-Shade`를 재어 넣었다(없으면 other:360).
- 8364의 450 사본은 두지 않았다(지우기 두 번이 같은 sha).

## 4. 사용자가 결정해야 할 것

- **꼭 정할 것 없음.** 판 119b2(막지 않음 — 기본 이대로, `%TEMP%\bravi-119b2\board-119b2.html`): ① 지운 자리(4배의 돌기 · 쐐기 · 그림자 띠 모서리)를 더 다듬을까 ② 감은 눈의 "=" 꼴이 걸리는가. 사용자가 알고 받은 것(눈에서 먼 눈썹 · 띠 쥔 손 뭉툭함 · `mk-belt` 642 / 632 · `mk-barrel` 0.89 / 0.9 Fh)은 다시 묻지 않는다(8361).
- 다음 곁 계획 고름.

## 5. 다음 작업 제안

- 다음 후보: 114b2 · 109b4 · G06b. 사용자가 고른다.
- 뼈대가 `art-119b2`를 합칠 때: BACKLOG 119b2-n — `art-118b` 위의 한 계획이고 바뀐 파일은 위 1번의 목록.

## 검토 라운드

tech 2회(1회차 REVISE T1 → 계획 v1.1 → 2회차 APPROVE). design 해당 없음. 최종 판정: APPROVE.

## 덧 — C3: 선을 되돌림(사용자 2026-12-21)

- 판 119b2를 본 사용자가 "선 정리를 하니까 오히려 이상한데"라고 했고, 선택창에서 "선을 안 지운 둘째 장"을 골랐다(결정 8369). 위 1번의 뜬 선 지우기(`clientprops` Move)는 되돌렸다.
- 지금 게임 그림: `assets/art/clients/ricciarda.png` = 둘째 장의 바탕만 지운 장, sha256 `AE5339599F0180A2F4E4ADA90BDB43BFDBE7FEB103403EEDF8ADD3CFE64DB5F4`(판 G2의 `g\ricciarda-2.png`와 같은 바이트). 지우기 명세 `docs/style/samples/119b2-client-ricciarda-lines.psd1`은 지움. 감은 눈 장은 새 src로 다시 만듦(sha256 `334AE61D…75BA`, `-Verify` 깨끗, `BLINK_BOXES` 그대로).
- 사용자가 받는 걸림: 자 근소 둘(mk-belt 642 / 632 · mk-barrel 0.89 / 0.9 Fh) · 소매 위의 뜬 선 둘.
- 남은 것: 확인(-Full · 의뢰인 찍기)은 C3 커밋 글. BACKLOG 119b2-1(지운 자리)은 없어짐.
