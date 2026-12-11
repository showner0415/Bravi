# 계획 G02 보고 — 바르톨로 의뢰인 그림(파츠 합성) (2026-12-11~12)

계획 `docs/plans/G02-bartolo-client-portrait.md` v2 · 결정 7320~7344 · 가지 `tools-art`(작업 폴더 `C:\godot\bravi-arttools`). BACKLOG 076-1의 그림 몫.

## 1. 한 일

| 커밋 | 내용 |
|---|---|
| `9e559e8` C0 | 계획 v1(스케치 + 생성) |
| `fd30651` C1 | 견본 스케치 · 명세 · 바이블 표정 줄(설렘) · 프롬프트 둘 |
| `67c6a27` C1b | 다시 그리기 프롬프트(`G02-bartolo-a-2.txt`) |
| `92d465d` C0b | 계획 v2(파츠 합성, 생성 0) |
| `d83a475` C1c | `docs/style/tools/partsclient.ps1` · 손질 데이터 `docs/style/samples/G02-client-bartolo-overlay.psd1` · 명세 v2 소절 · 바이블 |
| `0a22cfa` C2 | `assets/art/clients/bartolo.png`(450×675) · `.import` · MANIFEST 한 줄 · GENERATION "계획 G02" |
| C3 | 문서: DECISIONS 7320~7344 · BACKLOG(076-1 줄 끝 · G02-1 · G02-2) · PROGRESS · HANDOFF G 문단(앞 문단은 HANDOFF_HISTORY로) · `docs/rules/art-and-folders.md` 한 줄 · 이 보고서 |

바뀐 · 새 파일(da2fad1..0a22cfa): `assets/MANIFEST.md` · `assets/art/clients/bartolo.png` · `.import` · `docs/STYLE_BIBLE.md` · `docs/plans/G02-bartolo-client-portrait.md` · `docs/style/GENERATION.md` · `docs/style/STYLE_SPEC.md` · `docs/style/prompts/G02-bartolo-{a,b,a-2}.txt` · `docs/style/samples/G02-client-bartolo-overlay.psd1` · `G02-client-bartolo.html` · `docs/style/tools/partsclient.ps1`.

경위: v1(스케치 + 생성) → 판 S0 눈 확인 세 번(표정 줄 두 번 고침) → 생성 a · b 둘 다 V자 눈썹 → a 다시 → 판 S-P에서 사용자가 셋 다 버림(원문 "일단 바르톨로도 그렇고 이미지를 만들때는 사람의 체형을 그대로 사용해야해. a2,a, b에서 머리 스타일도 다르고 몸 두께도 다르고, 심지어 b는 입고있는 옷도 달라. 이런거 디테일을 신경써야해.") → v2(파츠 합성, 생성 0) → 지운 자리 얼룩 · 종이 쥔 손 고침 → 판 S-P2 "넣는다".

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

- 생성 3장 씀(a · b · a 다시), 모두 버림, 남은 몫 1은 안 씀. 넣은 그림은 합성 + 손질(s=2.1), final sha256 `4EDE3D19846B85891AE835771EC82F9391D827E7050A770FE7CBA8C8146B099F` — 두 번 + 넣기 앞 한 번 같은 해시.
- 굳은 확인 23 PASS · 넘긴 줄 0: Fh 180 · Fw 174 · 눈썹 들림 +0.012 Fh · 머리털 겹침 1.0000 · 단추 6 · 깃 물결 5 · 저고리 색 차 1 · 허용 상자 밖 바뀐 화소 0.
- check.ps1 V1 OK(고른 테스트 29 ALL PASS · UI 60), `-Full` OK(트리 8df8755 — 테스트 419 ALL PASS · smoke · counter · storygold · storygold100 · opponent 57 · pattern 125 · UI 165).
- 못 한 것: 게임 창에서 카운터에 선 모습(부르는 의뢰가 아직 없어 못 봄 — 뼈대 세션의 찍기 몫). 사용자 눈 판정은 판 S-P2 한 번.

## 3. 계획과 다르게 한 것

- 표정 이름: 계획의 "들뜸"은 굴리엘모의 줄과 겹쳐 "설렘"으로(7343).
- v1 → v2로 길을 바꿈(생성 → 파츠 합성). 사용자 판 S-P 답 때문(7344).
- 알릴 것(눈 확인이 적음): 결투 파츠의 비 그대로라 다른 의뢰인보다 몸이 넓고 머리가 작으며, 정면 직립 · 두 팔 좌우 대칭이고 표정이 놀람 쪽으로 조금 기울 여지가 있다. 사용자가 판에서 보고 "넣는다"를 골랐다.
- 재기 스크립트의 f-noletters 문턱을 "잔점 2개 이하"에서 "잔점 화소 합 24 이하"로 바꿈(종이 테두리 안티앨리어싱 조각 17화소 때문).
- 검토 2회: v1 tech APPROVE · v2 tech APPROVE(design 해당 없음).

## 4. 사용자가 결정해야 할 것

없음(남은 생성 몫 1은 안 씀). 알림 — 이 가지는 공용에 안 들었고 push 안 했다.

## 5. 다음 작업 제안

뼈대 세션(`C:\godot\bravi-096e2`)에 넘길 것(공용에 합친 뒤, 줄 번호는 그 트리에서 Grep으로 다시 본다):
- `data/commissions/chains/fathers_sword_3.tres` 8행 path `gasparo.png` → `bartolo.png`(id `6_portrait` · `load_steps` 그대로), 19행 `client_name`(예: "바르톨로"), 사연 · 한마디의 말씨(제 결투장을 받아 달라고 제가 돈을 내는 판 — 080b 2302). 그림의 소품(내린 손에 쥔 접은 결투장 한 장)이 사연 첫 문장과 맞는지.
- `tests/counter_art_tests.gd` 21행 `"fathers_sword_3.tres": "gasparo.png"` → `"bartolo.png"`, `NEW_THREE`(55행)에 `"bartolo.png"`.
- `tests/story_tables.gd` 15행 `"who"`(결정 2079)와 64 · 74행의 이름 표, `tests/character_tests.gd`의 T424 셈, `docs/story/characters.md`의 두 사람 "나오는 판".
- `tests/client_shots.gd` · `run_client_shots.ps1`에 `counter-bartolo` 한 줄과 수(창 찍기 — playtester).
- `docs/rules/commissions.md`의 의뢰인 그림 수 문장, 076 계획의 까닭 표 · 그림 표 한 줄, BACKLOG 076-1 닫음.

다음 G 계획은 정해진 것 없음 — 뼈대 세션이 2막의 새 상대 · 의뢰인 그림을 넘길 때 G03(결정 번호 7345부터). 같은 사람의 새 그림은 파츠 합성이 먼저(7344). 남은 몫: BACKLOG G02-1 · G02-2.
