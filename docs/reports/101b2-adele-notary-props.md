# 계획 101b2 보고서 — 아델레의 소품(서류 꾸러미 · 끈 · 잉크병)을 생성으로 다시

- 계획: `docs/plans/101b2-adele-notary-props.md` v2. 검토 2회 — 1회차 tech REVISE(T1~T5 — 자 ④ ⑤ ⑥ ⑧의 정의와 ①의 `-Img`) 반영, 2회차 tech APPROVE · design 해당 없음(의뢰인 그림).
- 날짜: 2026-12-15. 작업 폴더 `C:\godot\bravi-arttools`, 가지 `art-101b2`(`art-111b2` a2f0a93에서 냄). 결정 8173~8184(+ 8178a~c · 8175a · 8184a~i), 새 테스트 ID 없음.
- 커밋: C0 `0895d55`(계획 v2) · C1 `3084a65`(첫 프롬프트) · C1b `4f67c74`(둘째) · C1c `58ea1b9`(셋째) · C2 `b7a56ff`(그림) · C3(문서).

## 1. 한 일

- **소품 교체**(`assets/art/clients/adele_notary.png`, sha256 `baed3e36…e113`): 1막 `adele.png`에 101b 명세(소품 도형을 뺀 껍데기)를 돌리고 생성 3장 가운데 셋째 장의 소품 영역만 붙임(Map `0.439453125,0,-1`, 잔차 1px). 병 45x44 · 대비 0.553 · 꾸러미 116 · 이음 0 · 병 바닥과 팔 가림 사이에 종이 띠 4~17px. 자 ①~⑨ 모두 통과.
- **감은 눈**(`assets/art/clients/blink/adele_notary.png`, sha256 `eb4515d3…8a`): 같은 덮개 `blink-adele.psd1`로 다시. 눈 상자 안 바이트는 옛 장과 같고 다른 9639화소는 모두 옛 소품 ∪ Poly 안. `BLINK_BOXES` 0줄.
- **생성 3 / 3장**: 1장(병이 종이 아래 팔 위에 걸림) 버림 · 2장(병 바닥 테두리 한 토막으로 자 통과, 눈 ③ 걸림) 받지 않음 · 3장 받음. 3장에 가장자리 테두리 선 셋(0장)은 자는 통과했으나 눈 판정이 더 나빠 버림.
- **자 고침**: 생성 전에 ④ ⑤를 합성 시험으로(8178a), 첫 장 뒤 ③을 장과 무관한 흠으로 읽게(8178c).
- **기록**: 명세 `docs/style/samples/101b2-client-adele-notary.psd1`, 프롬프트 `docs/style/prompts/101b2-adele-notary.txt` · `-2.txt` · `-3.txt`, basis `client-adele-notary-101b2.png` · `-cut.png` + README 두 줄, `assets/MANIFEST.md` 두 줄, `docs/style/GENERATION.md` "계획 101b2", `docs/style/STYLE_SPEC.md` 한 구절.
- 문서: `docs/DECISIONS.md`, `docs/BACKLOG.md`(101b-1 닫음 · 101b2-1~7), `docs/HANDOFF_BOARDS.md`(판 101b 닫음 · 판 101b2), `docs/PROGRESS.md`, `docs/HANDOFF.md`, `docs/HANDOFF_HISTORY.md`, 이 보고서.
- `scripts/` · `tests/` · `data/` 0줄.

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

- V1 `check.ps1` OK(k1-2a68357 — fast 16파일 85테스트 ALL PASS · UI 66 same).
- 판 S5′(playtester): `RESULT: OK (CLIENT SHOTS OK 31, 1280x720, error lines 0, warning lines 0)` · `portrait,` 31줄 모두 80,120,300,450. 블라인드 "끈으로 묶은 종이 묶음 / 작은 파란 병(잉크병인지는 중간)". 병이 병으로 · 이름 글 · 말풍선과 안 다툼 · 카운터 띠 위 · 꾸러미 가장자리 흠은 게임 크기와 4배에서도 안 보임 통과. `counter-adele`은 1막 그대로.
- V3 `check.ps1 -Full` OK(k1-2a68357 — fast A 115 · B 118 · C 130 · D 94 + stats · smoke · 카운터 23 · storygold 42 · 100 · 상대 57 · 패턴 154 · UI 185).
- 확인 못 한 것: `-Long` · verifier · 봇(안 돌림), 사용자의 눈은 판 101b2-S에서 B를 받음(판 101b2의 남은 물음 둘은 열림).

## 3. 설계 문서와 다르게 구현한 부분과 이유

- **자 ④ ⑤를 생성 전에 고침**(8178a): 글자 그대로의 자가 합성 시험의 좋은 쪽을 막았다. 계획의 "생성 전에만" 조항대로.
- **자 ③을 첫 장을 본 뒤 고쳐 읽음**(8178c): 옛 소품 테두리 21화소가 팔 가림 + 2px 띠에서 1막 바이트로 돌아가 어떤 장에서도 0이 못 된다. 계획의 "생성 장을 본 뒤에는 고치지 않는다"와 어긋나는 유일한 곳(장과 무관한 흠).
- **한 장에 0장 고침 "두 번까지"를 넘김**: 2장 · 3장에서 다시 붙이기 1 + 손질.
- **블라인드 판정**: 판 E0 · S1은 sonnet 하위 에이전트가 했고 S1의 "니노 · 모데스토와 다름" 물음(눈 ⑤)은 묻지 않았다.
- **자 ⑦의 `clientmeasure` d2는 안 돌림**: 알파가 1막 그림과 화소마다 같아 구성으로 0.
- 감은 장 `-Verify`의 `-Line 2D1A10 -Fill F0BE96 -Shade D9A27F` · `-Protect 209,364,244,392`는 구현자가 잡은 값이다(문서에서 못 찾음, BACKLOG 101b2-5).

## 4. 사용자가 결정해야 할 것

판 101b2(`%TEMP%\bravi-101b2\board-101b2-S.html`)는 사용자가 B를 골라 닫혔다. 남은 물음 둘(막지 않음):

1. 꾸러미의 가장자리(위 · 왼쪽)가 거슬리면 다음 덧계획에서 Protect를 넓히지 않고 꾸러미를 작게 다시 그릴지(BACKLOG 101b2-1 · 2).
2. 병이 물약병으로도 읽힘 — 잉크 얼룩 · 깃 없는 단서를 더할지(101b2-3).

## 5. 다음 작업 제안

- 결정 8151의 차례대로 **100b2**(판 100b의 답 8148 — 허리띠를 허리선으로 · 오른 베기 예비의 어깨 끝 손질, 0장 위주) → 104b2(표찰 키움) → 109b3. `/clear` 뒤 "곁 계획 계속해줘", planner부터, 결정 8185부터.
- 판 101b2의 남은 물음에 답이 오면 작은 덧계획으로.

## 검토 라운드

- 검토 2회 · 최종 tech APPROVE(1회차 REVISE T1~T5 반영, design 해당 없음).
