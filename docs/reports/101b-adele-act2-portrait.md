# 계획 101b 보고서 — 아델레의 바뀜 그림: 공증인 견습

- 계획: `docs/plans/101b-adele-act2-portrait.md` v1.1. 검토 — tech 1회차 REVISE(T1: 새 장과 원본의 견줌을 파일 sha가 아니라 디코드한 화소로) → 메인이 v1.1로 고침(결정 7110) → 2회차 APPROVE, design 해당 없음(그림 · 데이터 · 테스트 표만). 라운드 수 2. 최종 판정: APPROVE.
- 날짜: 2026-12-14. 작업 폴더 `C:\godot\bravi-arttools`, 가지 `art-101b`(`art-106b` b59b60d에서 냄). 결정 8073~8087(+ 덧줄), 새 테스트 ID 없음.
- 커밋: C0 `c9a552e`(계획 v1.1) · C1 `5237939`(도구) · C2 `f89a4c7`(그림 · 데이터 · 테스트 · 기록) · C3(문서). C1b · C1c 없음(생성 길을 안 탐). 공용에 안 듦 · push 안 함 · 뼈대가 합칠 수 있음.

## 1. 한 일

- **의뢰인 그림 하나**(34 → 35, `assets/art/clients/`): 공증인 견습 아델레의 바뀜 그림 `adele_notary.png` — 1막 그림 `adele.png`의 바이트 위에 토시(쪽빛 회색 `#6E7588` / `#5C6273`) · 끈으로 묶은 서류 꾸러미 · 잉크병만 얹었다. 쓰는 의뢰 넷: `circuit_adele` · `notary_adele_kept` · `_failed` · `_declined`(8행 경로만). `sheath_adele`(1장)은 `adele.png` 그대로.
- **길은 손 그림, 생성 0장 / 상한 3**(Codex 호출 0). 새 도구 `docs/style/tools/clientprops.ps1`(Zone · Protect · Recolor · Behind · Shapes, 출력 알파 = 원본 알파 · RGB만, `-Verify` 세 값 + `rederive`). 구현 뒤 작은 고침 하나: Recolor · Behind가 배열을 받게(팔뚝이 둘).
- 감은 눈 장 `assets/art/clients/blink/adele_notary.png`(1막의 `blink-adele.psd1` 그대로) — 깜빡이는 의뢰인 21.
- 변경한 파일: `assets/art/clients/adele_notary.png` · `blink/adele_notary.png` + `.import` 둘 · `docs/style/tools/clientprops.ps1` · `docs/style/tools/README.md` · `docs/style/samples/101b-client-adele-notary.psd1` · `assets/MANIFEST.md` · `docs/style/STYLE_SPEC.md` · `docs/STYLE_BIBLE.md` 4 · 8절 · `docs/style/GENERATION.md` · 의뢰 넷 · `tests/counter_art_tests.gd`(`PORTRAITS` 넷 · `NEW_THREE`) · `tests/chapter_tests.gd`(T455 ③) · `tests/ambient_motion_tests.gd`(`BLINK_BOXES`) · `tests/client_shots.gd` · `tests/run_client_shots.ps1`(29).
- 문서(C3): `docs/DECISIONS.md`(계획 101b 절) · 이 보고서 · `docs/rules/commissions.md` 16행 · `docs/style/act2-faces.md`(adele) · `docs/HANDOFF_BOARDS.md`(판 101b) · `docs/BACKLOG.md`(101b-1~8) · `docs/PROGRESS.md` · `docs/HANDOFF.md` · `docs/HANDOFF_HISTORY.md`. `scripts/` · 일정 · 사연 글 · 골든 0줄.

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

| 확인 | 결과 |
|---|---|
| 굳은 확인(판 S0 넷째) | 16 PASS · 0 FAIL: 영역 밖 · 지키는 상자 · 알파의 바뀐 화소 0, `rederive=same`, 판의 장 = 저장소 Spec으로 다시 지은 장(sha 같음), clientmeasure 31키가 1막 그림과 같음, 소품 덩이 상자 `189,443,320,515`(아래 끝 515 ≤ 600), 토시 점유 5.02% |
| 눈 확인(판 S0 넷째) | A안 쪽빛 회색이 ⓒ · ⓓ · ⓔ · ⓖ 모두 PASS, B안 먹빛 남색은 ⓔ FAIL("너무 어둡다") → A안 |
| 감은 눈 장 | 눈 상자 밖 바뀐 화소 0 · 영역 밖이 1막의 감은 눈 장과 같음 · 알파 같음 |
| 1막 그림 | `adele.png` · `blink/adele.png` · `basis/client-adele.png` 0바이트 변경 |
| V1 `check.ps1` | OK(k1-f0f9862 — 고른 테스트 371 ALL PASS, storygold · storygold100 same, UI 68장 바탕과 같음) |
| V3 `check.ps1 -Full` | OK(k1-69df34a — 테스트 459 ALL PASS(fast 450 + stats 9), 스모크 · 카운터 · storygold · storygold100 same, 상대 57 · 패턴 139 · UI 178 바탕과 같음, 한 번 PARTIAL 뒤 이어 감) |
| V2 판 S5(playtester, 창) | `CLIENT SHOTS OK 29` · `portrait,` 29줄 모두 80,120,300,450 · UI 장 `counter-ch6-key` OK. 이름 글 · 말풍선과 안 다툼, 꾸러미가 띠 위로 보임, 1장 장은 1막 그림 그대로 |

확인 못 한 것: 손으로 한 플레이(60일차~ 아델레가 서는 날과 6장 열쇠 의뢰) · 깜빡임의 움직이는 모습(T866이 덮음, 녹화 안 함) · 잉크병이 화면에서 알아보이는지(BACKLOG 101b-1).

## 3. 설계 문서와 다르게 구현한 부분과 이유

- **판 S0이 네 번 돌았다**(계획의 상한은 셋): 첫째 소품이 50×30px라 "가슴의 핀"(ⓔ · ⓕ FAIL) → 둘째 꾸러미 105px가 "상자와 술병", 토시가 "통"(ⓒ · ⓔ · ⓕ FAIL) → 셋째 소품 통과, 토시가 "팔에 낀 회청색 판"(ⓒ · ⓓ · ⓔ FAIL) → 계획 8084 ②대로 멈추고 사용자에게 판을 띄워 물음 → 사용자 "넌 어떻게 했으면 좋겠어?" → 메인이 "토시를 빼고 소품만"을 추천 → 사용자 "아니야 그럼 토시 다시해줘" → 넷째 판(토시 칠을 어둡게 · 영역을 팔 윤곽에 · 휜 조임 띠와 부채꼴 주름)에서 A안이 통과(결정 8084a).
- **토시 칠이 옅은 칠을 돌아 계획의 원래 시안으로 돌아왔다**(8076a): 작업 0의 재기가 점유를 약 10%로 보고 시안과 대안이 색 겹침 규칙에 걸린다며 옅은 회록 `#B8C0B0` / `#9BA194`로 옮김 → 첫째 판 눈 판정이 회청 `#B8C0C8` / `#8E959A`를 고름 → 둘 · 셋째 판에서 옅은 칠이 "판"으로 읽힘 → 실제 토시 점유가 5.0~5.3%(불투명 대비 — 10% 아래라 규칙 밖)로 재져 `#6E7588` / `#5C6273`으로 돌아옴. 명세의 새 변수 `--ad-oversleeve`.
- **UI 견줌이 바탕과 같았다**(8083a): 계획 8083은 UI 장 `counter-ch6-key`가 달라진다고 했으나 check의 UI 견줌은 바탕과 같음이었다(헤드리스 UI 기록은 그림의 화소를 담지 않는 듯). 새 그림이 서는 것은 판 S5의 창 찍기로 확인했다.
- 명세 팔레트 줄을 계획의 자리(`--pq-copper` 뒤) 대신 `--ad-cloak` · `--ad-sleeve` 바로 뒤에 넣었다.
- 판 S1(생성) · C1b · C1c는 손 그림이 판 S0을 넘어 없다.

## 4. 사용자가 결정해야 할 것

- **꼭 정할 것 없음**(위임 묶음 — 결정 8073~8087은 메인이 대신 고름 · 임시). 메인이 대신 고른 것: 범위(그림 하나, 의뢰 넷 — 8073), 손 그림 길(8074), 소품의 꼴(8075), 토시 칠(8076 · 8076a), 깜빡임을 붙인 것(8081), 판 S0 넷째 판의 A안(8084a — 사용자 지시 뒤).
- **판 101b**(`%TEMP%\bravi-101b\board-101b.html`): 띄움 · 막지 않음, 기본값 모두 "이대로". 물음 넷 — ① 새 그림을 6장 열쇠와 1막 끝 뒤의 판 셋에 쓴다(이대로 / 6장부터만 — 뼈대 몫) ② 소품의 꼴과 자리(이대로 / 다시) ③ 토시의 칠과 꼴(쪽빛 회색 이대로 / 더 밝게 · 더 어둡게 / 빼기 — 사용자가 넷째 판의 장을 화면에서 보았다) ④ 손 그림의 화풍(이대로 / 생성으로 다시 — 덧계획 101b2).
- 막지 않는 볼 거리: 잉크병이 작은 어두운 점으로 보임 · 토시가 "파란 소매로 바뀐 옷"으로 먼저 읽힘(BACKLOG 101b-1~5).

## 5. 다음 작업 제안

- 다음은 사용자가 고른다: 곁 109b(람베르토의 그림 — 뼈대 109가 끝나 시작 가능, 뼈대 `story-110`을 받아야 하고 받을 때 충돌 여덟 파일: BACKLOG · DECISIONS · HANDOFF_HISTORY · PROGRESS · `tests/counter_art_tests.gd` · `tests/golden/event_digest.txt` · `tests/impact.psd1` · `tests/stage6_tests.gd`) · G06b · 104b2 · 106b2 · 101b2(판 답 뒤).
- 뼈대가 `art-101b`를 합칠 때(결정 8085a): `git diff --stat story-106 story-110`로 본 뼈대가 같이 고친 겹치는 파일은 `docs/rules/commissions.md`(6줄) · `docs/style/act2-faces.md`(11줄) · `tests/counter_art_tests.gd`(4줄 — 줄 번호가 아니라 상수 이름으로 맞춤) · `tests/ui_shots.gd`(79줄) 넷뿐이고 의뢰 넷 · `chapter_tests` · `ambient_motion_tests` · `client_shots`는 0줄이다. `CLAUDE.md` 9장 · 로드맵 097의 101b 끝 표시는 합칠 때 단다(BACKLOG 101b-8).

라운드 수 2 · 판정 APPROVE(tech) · design 해당 없음.
