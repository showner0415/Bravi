# 보고서 G10 — 깜빡임 넓히기 + 정산 화면 손님의 숨

- 날짜: 2026-12-13 · 그림 곁 갈래 G(작업 폴더 `C:\godot\bravi-arttools` · 가지 `tools-art`)
- 계획: `docs/plans/G10-blink-all.md` v1.1 — tech 1회차 REVISE(T1 — 살빛 밖 얼굴의 재는 법) → 메인이 고침(결정 7110) → 2회차 APPROVE
- 결정 7440~7449 · 테스트 T866 넓힘 + T875 · 이미지 생성 0장(상한 6) · 판정 0줄

## 1. 한 일

카운터에 서는 의뢰인 가운데 열여덟이 피포처럼 몇 초에 한 번 0.12초 눈을 감는다. 정산 화면의 손님은 숨만 쉰다(서기 · 까딱임 없음).

서른하나의 결과:

| 결과 | 수 | 누구 |
|---|---|---|
| 붙임 | 18 | adele · anselmo · bartolo · bruno · clara · emilio · ferruccio · giovanna · guglielmo · ines · leandro · lucia · matteo · nella · orsola · ottavia · sandro · silvio |
| 깜빡임 없음(원 그림이 이미 감은 눈 · 안경 · 베일) | 11 | agostino · benedetto · cecilia · cornelia · gasparo · lorenzo · nino · raffaele · serafina · taddeo · vittorio |
| 깜빡임 없음(눈 판정에 두 번 걸림) | 2 | beatrice · tomaso |

| 커밋 | 무엇 | 파일 |
|---|---|---|
| 2f96bfd | 계획 v1.1 | `docs/plans/G10-blink-all.md` |
| 10f13e0 (C1) | 정산의 손님 · 테스트 · 녹화 판정 | `scripts/ui/client_motion.gd`(역할 `breath_only` · 칸 `_still`), `scripts/economy/settlement.gd`(1줄), `tests/ambient_motion_tests.gd`(T866 넓힘 · T875), `tests/run_motion_reel.ps1`(장이 있는지로 판정) |
| 8087526 (C2 · C3) | 감은 눈 장 열여덟 | `assets/art/clients/blink/<이름>.png` · `.import` 열여덟, `docs/style/tools/blink-<이름>.psd1` 열여덟 + `blink-bartolo-cover.psd1` · `blink-ines-cover.psd1`, `tests/ambient_motion_tests.gd`(`BLINK_BOXES` 열여덟 줄), `assets/MANIFEST.md` |
| C5 | 문서 | `docs/DECISIONS.md` · `BACKLOG.md` · `PROGRESS.md` · `HANDOFF.md` · `HANDOFF_HISTORY.md` · `HANDOFF_BOARDS.md` · 이 보고서 |

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

확인한 것:

- **G09의 밀린 `-Full`**: 이 계획을 시작하기 전에 `CHECK: OK`까지 돌렸다(트리 0eb6f6a).
- **C1** `check.ps1` OK: 빠른 층 422 ALL PASS(T866 · T875 포함), UI 165 same.
- **C2 · C3** `check.ps1` OK(트리 0eace66): 빠른 층 422 ALL PASS, 걸음 · 골든 · 상대 찍기 57 · 패턴 125 · UI 165 모두 same.
- **화소 검사**(`facetouch.ps1 -Verify`): 열여덟 모두 `outside_changed=0 · foreign_color=0 · allow_hits=other:0,protect:0`. 저장소 경로로 다시 돌린 장의 sha256이 눈 판정을 받은 장과 같다.
- **눈 판정**(sonnet, 물음 다섯): 열여덟 통과(lucia는 한 번 고친 뒤).
- **V1**(창, verifier): 앞(2f96bfd) · 뒤(8087526)를 이어 찍은 `counter-,settle,pair-,closing,result` 121장 SAME · DIFF 0. 녹화 판정 OK — 피포 위상 장 5 · 깜빡임 2회, 베아트리체 위상 장 4 · 0회.
- **V2**: 감은 눈 장이 없는 열셋 = 위 표의 열하나 + 둘.
- **`-Full`**: `CHECK: OK`(트리 0eace66, 통계 9 포함).

확인 못 한 것:

- **정산 화면 손님의 숨 · 깜빡임을 창에서 눈으로 보지 않았다.** T875와 멈춘 장의 해시뿐이다(BACKLOG G10-4).
- **움직이는 깜빡임의 느낌** — 0.12초 장 바꿈이 열여덟 얼굴에서 어색하지 않은가는 판 S-G10(사용자)의 몫이다. 눈 판정은 멈춘 장 둘을 견준 것이다.
- V1의 뒤 나무 찍기는 가져오기를 건너뛰었다(`-SkipImport`) — 바로 앞 `check.ps1`이 가져온 캐시를 믿었다.

## 3. 설계 문서와 다르게 구현한 부분과 이유

- **눈꺼풀 선의 색**: 눈썹 가운데 색이 아니라 눈 점의 어두운 쪽 색. 눈썹 색이면 화소 검사에 늘 걸렸다(`other` 1~18).
- **굵기**: 계획 식(9~13px)이 아니라 5~8px. 식대로면 선이 벽처럼 보였다(눈 판정).
- **살빛 안인데 덮어 칠하기로 간 셋**(bartolo · ines · leandro): 지움이 코 옆 줄무늬나 그늘 경계의 계단을 남겼다.
- **nella**: 판정 줄은 "고침"이었지만 다섯 물음이 모두 통과 답이라 붙였다(BACKLOG G10-5 — 판에서 본다).
- **MANIFEST 줄의 자리**: 그 사람 줄 아래가 아니라 피포의 blink 줄 아래에 모았다(BACKLOG G10-3).
- **판 S-G9의 답 옮기기(C4)는 돌지 않았다**: 답이 없어 기본값(모두 "이대로")이다.
- **C2 · C3의 확인이 한 번 꺼졌다**: 백그라운드로 넘어간 부름이 메모리 부족으로 꺼져 다시 걸지 않고 알렸고, 사용자의 "계속해" 뒤 전경으로 돌려 OK를 받았다.

## 4. 사용자가 결정해야 할 것

**판 S-G10**(`docs/HANDOFF_BOARDS.md`, 견줌 장 `%TEMP%\bravi-G10\board\S-G10.html`):

1. 붙인 열여덟 가운데 빼거나 고칠 사람 — 기본 없음.
2. beatrice · tomaso — 그대로 뺌 / 생성 1장씩으로 다시 / 걸린 장을 그래도 붙임.

→ **답(사용자 2026-12-13 선택창)**: ① 모두 이대로 ② 그대로 뺌. 판 S-G10은 닫혔다(결정 7449a, G10b 없음).

**판 S-G9**(상대의 숨)는 아직 열려 있다 — 답이 오면 작은 고침으로 옮긴다.

## 5. 다음 작업 제안

- **G11**(무대 넷의 빛과 공기 — 로드맵 `docs/plans/G07-animation-roadmap.md` 143행~, 검토는 tech + design). 번호가 바뀌니 `/clear` 뒤 "곁 세션 계획 계속 진행해줘".
- 판 S-G10의 답에 "고침"이나 "생성"이 있으면 G10b.
