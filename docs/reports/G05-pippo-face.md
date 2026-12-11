# 계획 G05 보고 — 피포 얼굴만 손질 (2026-12-12)

계획 `docs/plans/G05-pippo-face.md` v1.1 · 결정 7360~7369a · 가지 `tools-art`(작업 폴더 `C:\godot\bravi-arttools`). BACKLOG 080b-4 · 080b-2 · 083b-4. 이미지 생성 2장(상한 3), 게임 코드 0줄. 검토: tech 1회차 REVISE(허용 상자를 도구가 셈 · 지우기 규칙 하나 · `foreign_color` 정의) → v1.1 → 2회차 APPROVE, design 해당 없음.

## 1. 한 일

| 커밋 | 내용 |
|---|---|
| `ddae2a0` C0 | 계획 |
| `9d669aa` C1b | 프롬프트 둘 |
| `b322837` C1 | `docs/style/tools/facetouch.ps1`(얼굴 획 지우기 · 다시 그리기 · 생성 장의 획 얹기 · `-Verify`) · README |
| C1c | `Stamp`의 맞춤 경고를 기대 배율과 견주게 고침 |
| `363c5bb` C2 | `assets/art/clients/pippo.png` 교체(sha256 `7E7C24DC…`) · 손질 데이터 `docs/style/samples/G05-client-pippo-face.psd1` · 생성 원본 `docs/style/basis/client-pippo-face.png` · MANIFEST · GENERATION · basis README · 바이블 시치미 줄 둘에 "비낀 입" |
| C3 | 문서: DECISIONS 7360~7369a · BACKLOG(080b-4 · 080b-2 · 083b-4 닫음, G05-1~3) · PROGRESS · HANDOFF G 문단 · 이 보고서 |

판 S-F의 답은 G2(face2의 선 색 획만 얹음). 눈 판정(이름 가림): G2 시치미 > 지금(놀람 우세) > G1 멍함 > T2 뚱함 > T1 순수한 놀람. 080b-2 · 083b-4는 사용자가 그대로 두기로 해 코드 · 그림 0.

## 2. 확인한 것 / 못 한 것

- 후보 T1 · T2 · G1 · G2 모두 `outside_changed=0` · `foreign_color=0` · `allow_hits` 0, `Fh_j` 166 · `Ft_j` 215 · `Fb_j` 380 · `rise_j` 0.404(바탕과 같음), d2 덩이 0. 넣은 장은 `-Verify` inside 5208, `ALIGN=OK`(scale_rel 0.9996), 저장소 경로로 다시 만든 해시 같음.
- `check.ps1 -Turn arttools -Budget 450` OK(테스트 47 · UI 60 same). `-Full` OK(트리 40d2d43, 빠른 층 410 + 통계 9, UI 165 same — 피포가 서는 UI 장이 없어 모두 SAME).
- 못 한 것: G2의 `brow_lift`(눈썹이 가늘고 기울어 `clientmeasure`가 못 잡음, 눈 판정으로 대신). 의뢰인 찍기 `run_client_shots.ps1`과 playtester(카운터에 선 피포는 창에서 안 봄, 판의 전체 장으로 대신).

## 3. 계획과 다르게 한 것

- 색 문턱 8 → 12(얼굴 안쪽 화소의 96.68%만 8 안, 12에서 98.40%).
- 선 색 `#3E291B` → `#332014`(획의 심 — 앞 값은 `allow_hits other` 75, 새 값 0).
- `Stamp` 맞춤 경고가 배율을 1과 견줘 1024폭 생성 장이 늘 `WARN`이었다(계획 명세의 틈) — 기대 배율과 견주게 고침(C1c).
- `-Verify`에 `-Protect`(코 상자), `Stamp`에 `FaceHint` 칸 더함. 판 S-F는 HTML이 아니라 나란한 PNG 한 장. 눈 판정은 얼굴 4배 조각만. 지우기가 그림자 경계에 옅은 줄을 남겨 지우기 상자를 나눔(G05-2).

## 4. 사용자가 결정해야 할 것

- 없음. G2의 눈썹이 기존 선보다 가는 것이 거슬리면 G05-1.

## 5. 다음 작업 제안

- 다음 G 계획은 정해진 것 없음(결정 7370부터). 뼈대 097의 "곁 세션의 몫"이 서면 받는다. 그 전 후보: H03-4(맞은 표정 머리 · 쳐내진 팔), G02-1.
- 뼈대 세션에 넘길 것 없음(피포 그림 한 장 · MANIFEST 피포 줄이 합칠 때 겹칠 수 있다 — 뼈대 가지의 그 줄은 지금 같다).
