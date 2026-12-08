# 계획 087b: 의뢰인 그림 둘 — 순례자 베네데토 · 의사 타데오

- 버전: v1 (2026-12-09)
- 개발 단계: CLAUDE.md 9장 — 진행 중 ① 메인 스토리의 늘리기 묶음(로드맵 `docs/plans/074-story-expansion-roadmap.md` 328 · 393행의 088b를 당김, `docs/plans/091-long-run-roadmap.md` 410 · 412행). 단계를 넘지 않는다. 메인이 위임받아 대신 고르는 묶음이고(`docs/DECISIONS.md` "메인이 대신 고름"), 이 계획의 결정은 모두 **메인이 대신 고름 · 임시**다. 사용자에게 막는 물음은 없다(보고서 4번 "대신 고른 것").
- 번호: 결정 **2519~2532**(`docs/DECISIONS.md`의 끝은 2518과 그 실행 줄 — 작업 0 ②가 두 나무에서 2519 이후 Grep 0을 다시 본다). **새 테스트 ID 없음** — T77 · T167 ③의 표와 의뢰인 찍기 수만 고친다.
- 작업 트리: `C:\godot\bravi`, 가지 `story-087b`(087 C3 `5d0e5f6` 위 — 끝나면 메인이 공용 `stage6-content`에 합친다, 087이 아직 안 들었으면 함께. 085b의 꼴). 차례표 이름 `story-087b`. 작업 폴더 `%TEMP%\bravi-087b\`. 골드 폴더는 두지 않는다(Q01 — 바탕은 check.ps1의 캐시와 믿는 트리).
- 시작 수: tests 350(빠른 341 + 통계 9), UI 152, `CLIENT SHOTS OK 24`, 그림 스물아홉, `NO_PORTRAIT` 일곱(`relic_1~4` · `physician_1~3`). 믿는 바탕은 087 C1c 트리 `dae95ef`(DECISIONS 4151행 — "087b 앞에 따로 `-Full` 불요"), C3 `5d0e5f6`은 문서만. `scripts/` 0줄.

## 근거

- 087 결정 2518(`docs/DECISIONS.md` 4147행): 087b = 베네데토 · 타데오의 의뢰인 그림, 088b에서 당김, **장 2 · 몫 4**. 둘이 62~78일차에 일곱 판을 서는데 088b는 096 · 088 뒤라 그동안 색 도형으로 선다. 색 고름은 올리브 · 황록을 피한다(BACKLOG 085b-1 826행 — 조반나 드레스 `#5B6344` ↔ 로렌초 둘째 면 `#6F6B3F` 색조 20.5°, 규칙 끝).
- 꼴의 본: 계획 `docs/plans/085b-masterpiece-wedding-portraits.md` v1과 보고서 `docs/reports/085b-masterpiece-wedding-portraits.md`. 085b의 덧줄(DECISIONS 4039~4044행)에서 배운 것:
  - 2446a: 쓴 3장(다시 그리기 1), 막힌 호출 0.
  - 2449a: 계획이 손으로 센 니노 126°가 잰 값으로는 111°라 조반나 시안이 규칙에 걸려 작업 0에서 옮겼다 — **색은 잰 값으로 고른다**.
  - 2450a: 조반나 첫 그림이 굳은 확인 19/19였는데 눈썹 안쪽 들림 0.079 / 0.096 Fh(스케치 0.022)가 근심으로 읽혀 다시 그렸다 — 이 계획은 눈썹 들림을 굳은 확인에 넣는다(2524).
  - 2452a: 표지의 문턱을 스케치 단계에서 고쳤다(0장에서 닫는다).
  - 2457a: 생성 감싸개가 깨끗한 git을 요구해 다시 그리기 프롬프트를 C2가 아니라 생성 전 덧커밋 C1b로 넣었다. 구현자가 의뢰 1행을 `load_steps=8format=3`(띄어쓰기 빠짐)으로 써서 메인이 바로잡았다.
- 남자 의뢰인의 본보기: `docs/style/prompts/083b-sandro.txt`(새 얼굴 · 한 장 길 · `He`). 바꾸는 줄의 목록은 명세 `docs/style/STYLE_SPEC.md` 2062행(085b "공통")과 같다 — `Subject:` · 구도 둘째(손의 자리) · 셋째(소품이 틀 안) · 둘째 항목 끝의 표정 문장 · 셋째 항목(디테일) · 다섯째 항목(칠) · 일곱째 Do not add · 색 첫째 줄.
- 확인의 꼴: `docs/rules/workflow.md` 21~30행(Q01 — check.ps1 한 줄과 기대 요약, 번호가 바뀌는 커밋 앞 `-Full`). `tests/impact.psd1`: `data/commissions/*` → `storygold` · `storygold100` · UI `select-many` · `select-story` · `select-posture`(35행), `assets/art/clients/*` → UI `counter-*`(37행), 역색인이 `counter_art_tests`(`PORTRAIT_DIR`) · 의뢰 폴더를 읽는 테스트를, `hand-character-notes`가 `character_tests`를 고른다. **`tests/client_shots.*` · `tests/run_client_shots.ps1`은 Ignore(11행)** — check.ps1은 의뢰인 찍기를 돌리지 않으니 판 S5에서 playtester가 창으로 돌린다. 087 277행: 087b 끝에 HANDOFF를 "다음은 096"으로 고치는 커밋 앞에 `-Full`.
- **우고**(상대 14 — 명세 2091~2122행, 바이블 4절 172행 끝): 짧은 흰 머리 · 짧은 흰 수염 · 귀밑 흉터 · 누빈 가죽 조끼 `#A6866B` · 칼 없는 쪽 어깨에만 걸친 짧은 잿빛 망토 `#959EA5` · 허리띠의 조롱박 물병과 작은 조가비 배지 · 붕대 감은 소매 · 가죽 장갑 · 각반, 의뢰 모자는 앞챙을 조금 접어 올린 짙은 갈색 여행자 모자 `#6B5440`에 조가비. 우고는 `relic_1` · `relic_4` · `physician_2`의 상대다 — 순례길의 흔한 표지(조가비 · 조롱박 · 지팡이 · 챙 모자) 가운데 조가비 · 조롱박을 그가 이미 가졌다.
- 노트(`docs/story/characters.md` 548~574행): **베네데토** — 산골 마을 성당의 함을 큰 성지까지 지고 가는 순례자, 속: 함 속이 성인의 것인지 그도 모르고 지키는 것은 마을 사람들이 맡긴 기도, 장점이 곧 약점 "우직한 걸음"(둘러 가지 않는다). **타데오** — 역병 때 성에 남은 의사, 속: 남은 것이 용기가 아니었다(갈 별장이 없었을 뿐), 장점이 곧 약점 "남는 고집". 이 계획은 노트를 고치지 않는다.
- 바이블 4절: 의뢰인 문단(168행 — 성격은 표정 · 옷 하나 · 소품 하나, 칼 · 피 · 상처 · 붕대 없음, 허리 위, G8), 표정 표 110~146행(35줄 — 085b 뒤 지킴이 더해짐) + 명세에만 있는 "난처" = 36줄.
- 데이터에서 읽은 사실(일곱 모두 `load_steps=7 format=3`, ext_resource 다섯 `1_commission` · `2_condition` · `3_*` · `4_opponent` · `5_stage`(3~7행), `client_portrait` 없음 — 새 id `6_portrait`는 겹치지 않는다):

| 파일(`data/commissions/chains/`) | `client_name` | 3번 id | 상대(6행) | `stage =` 줄 |
|---|---|---|---|---|
| `relic_1.tres` | 순례자 베네데토 | `3_cond` | `opponent_14`(우고) | 20행 |
| `relic_2.tres` | 순례자 베네데토 | `3_hold` | `opponent_09`(멧돼지) | 24행 |
| `relic_3.tres` | 순례자 베네데토 | `3_target_part` | `opponent_11`(로산나) | 23행 |
| `relic_4.tres` | 순례자 베네데토 | `3_disarm` | `opponent_14`(우고) | 23행 |
| `physician_1.tres` | 의사 타데오 | `3_spar` | `opponent_12`(페루초) | 24행 |
| `physician_2.tres` | 의사 타데오 | `3_target_part` | `opponent_14`(우고) | 23행 |
| `physician_3.tres` | 의사 타데오 | `3_cond` | `opponent_05`(아고스티노) | 20행 |

- 테스트에서 읽은 사실: `tests/counter_art_tests.gd` 9~42행 `PORTRAITS`(41행이 085b의 줄 — 끝), 43행 주석("(085b가 다시 비웠다)"), 44행 `NO_PORTRAIT`(일곱), 45행 주석 · 46행 `NEW_THREE`(열아홉, 끝 `"giovanna.png"`). `tests/client_shots.gd` 2행 머리 주석("스물넷", "085b가 둘을 더했다"), 10~33행 스물넷(33행 `counter-giovanna`), 34행 `]`. `tests/run_client_shots.ps1` 6 · 7 · 8행 주석(24 · twenty-four) · 27행 `$count = 24`. `tests/ui_shots.gd`에 `relic_` · `physician_` 0(Grep) — UI 장은 이 의뢰를 세우지 않는다. `tests/stage6_tests.gd` 329행 T198 ⑨는 `NO_PORTRAIT`를 그림 빠짐으로 세지 않는다(비면 일곱이 그림으로 센다). `character_tests.gd` 714행의 사본 견줌 — `relic_` · `physician_` 사본 없음(Grep 0). 새 `.import`의 꼴은 `assets/art/clients/lucia.png.import`(26행 `mipmaps/generate=false`).
- 잰 표: 085b 작업 0 ⑤(`%TEMP%\bravi-085b\task0.md` 14~42행 — 스물일곱의 대표 면 · 큰 면 둘, `color.ps1`)와 2449a의 넣은 그림 잰 색(루치아 `#937B9F` 280° · Y 0.513, 조반나 드레스 `#5B6344`, 비단 `#D9AAA9`). 아래 시안의 여유는 이 **잰 hex에서 셈한 값**이고, 작업 0 ⑤가 도구로 다시 잰다(계획의 수를 믿지 않는다 — 2449a).

## 목표와 범위

**확인할 결과**:

1. 62 · 64 · 67 · 69 · 73 · 74 · 78일차의 카운터 · 정산에 색 도형으로 서던 ⑪ · ⑫의 의뢰 일곱이 제 사람의 그림으로 선다. `NO_PORTRAIT`가 다시 빈다(그림 빠짐 0, 그림 서른하나).
2. 베네데토가 먼 길을 걷는 순례자로 읽히고(평평한 챙 넓은 모자 · 지팡이 · 등에 진 작은 나무 함과 멜빵), 같은 연계의 상대 우고와 한눈에 갈린다 — 흰 머리 · 흰 수염 · 한쪽 망토 · 가죽 조끼 · 조가비 · 조롱박이 없다.
3. 타데오가 지친 눈의 중년 의사로 읽힌다(걷은 소매 · 가죽 약가방 · 수수한 어두운 겉옷). 부리 가면 · 챙 모자 · 검은 긴 옷 · 지팡이(역병 의사의 이름난 꼴)가 없고, 오타비아 · 페루초 · 니노와 갈린다.
4. 판정 · 일정 · 상대 · `scripts/` 0줄. check.ps1 OK, 마지막 트리의 `-Full` OK(tests 350 · UI 152 SAME — 087 C1c와 같은 수), 의뢰인 찍기 24 → 26.

**범위 밖**: 사연 · 한마디 · 의뢰의 다른 칸, 노트 · 인물 표(`characters.md`), 우고의 그림 · 의뢰 모자, 엔딩의 증인 칸(072), BACKLOG 083b-1(UI 찍기의 누출을 고치는 것). 이 계획이 둘을 다 넣으면 088b는 빈 계획이 된다 — 로드맵의 줄은 C3가 고친다.

## 의뢰 → 그림 표(결정 2519)

| 의뢰 파일 | `client_name` | 서는 날(늘 해냄) | 상대 | 그림 파일 |
|---|---|---|---|---|
| `chains/relic_1.tres` · `relic_2.tres` · `relic_3.tres` · `relic_4.tres` | 순례자 베네데토 | 62 · 67 · 73 · 78 | 우고(14) · 멧돼지(09) · 로산나(11) · 우고(14) | `benedetto.png` |
| `chains/physician_1.tres` · `physician_2.tres` · `physician_3.tres` | 의사 타데오 | 64 · 69 · 74 | 페루초(12) · 우고(14) · 아고스티노(05) | `taddeo.png` |

## 인물의 꼴 — 스케치가 정하는 시안(결정 2521 · 2522)

사람마다 **한 장**이다(후보 a · b 없음 — 2520). 아래는 시안이고 판 S0에서 메인이 스물아홉 의뢰인 · 우고와 나란히 놓고 고친다.

| 사람 | 실루엣 · 몸 · 옷 | 소품 · 몸짓 | 표정(새 줄 시안 — 2524) | 가까운 짝과 가르는 것 |
|---|---|---|---|---|
| **베네데토**(산골 순례자) | 쉰 안팎의 다부진 산골 사내, 넓은 어깨, 넓적하고 **둥근 얼굴**, **수염 없음**, 짧은 짙은 머리털이 모자 아래 귀 옆으로 조금 보인다. **챙 넓은 둥근 펠트 모자** — 낮고 둥근 머리 덩이와 사방으로 **평평하게** 펼친 챙(접어 올림 · 깃털 · 조가비 · 띠 장식 없음), 챙 끝은 눈썹 위에서 끝난다. 모자와 겉옷은 **같은 바랜 회녹색**(한 벌 — 먼지는 칠로 그리지 않고 바랜 색이 말한다, 바이블 4절 "질감 없음"). 두 어깨를 다 덮는 소매 긴 무늬 없는 거친 모직 겉옷(앞이 닫혔고 장식 없음), 무늬 없는 좁은 가죽 허리띠 | 등에 진 **작은 나무 함** — 지붕 꼴 뚜껑의 위 끝이 보는 쪽 오른쪽 어깨 위로 솟는다(챙 끝 바깥 · 얼굴 상자 밖, 무늬 · 글자 · 십자 · 쇠장식 없음). 함의 **멜빵 두 줄**(선 색)이 두 어깨에서 가슴으로 내려오고, 보는 쪽 오른손 엄지를 가슴 앞 멜빵 아래에 걸었다. 보는 쪽 왼손이 **지팡이**를 곧게 세워 쥔다 — 위 끝을 둥글게 깎은 무늬 없는 나무 막대, 위 끝은 챙 높이 언저리(틀 안 · 얼굴 상자 밖), 쇠 끝 · 매단 것 없음 | **순박** — 조금 든 굵고 짧은 둥근 호 둘(안쪽 · 바깥 끝 높이 같음) / 위로 굽은 짧은 선 둘(웃음기로 감은 눈) / 양 끝이 아주 조금 오른 다문 짧은 곧은 선 | **우고**(같은 연계의 상대 — 짝 줄 첫째): 흰 머리 · 흰 수염 · 흉터 대 짙은 머리 · 수염 없음, 한쪽 망토 · 가죽 조끼 대 두 어깨를 덮는 한 벌 겉옷, 조롱박 · 조가비 · 붕대 · 장갑 없음, 앞챙 접은 짙은 갈색 모자 + 조가비 대 평평한 회녹색 챙. 토마소(쥔 모자 · 새끼 허리띠) · 체칠리아(밀짚 챙) · 니노(이끼빛 · 반망토 · 장갑) · 산드로(세이지 녹색 · 맨머리 · 곱자) · 아델레(청록 여행 망토) · 넬라(풀빛 몸판)와 머리 · 소품 · 대표 면으로 |
| **타데오**(역병 때 남은 의사) | 마흔 후반의 마른 중년 남자, 조금 처진 어깨, **갸름한 얼굴**(베네데토의 둥근 얼굴과 다르게), 수염 없음, 짧은 짙은 머리에 이마가 조금 넓다(머리선이 조금 물러났다). **머리에 쓴 것이 없다**. 소매 긴 무늬 없는 **수수한 짙은 청회색 겉옷**(앞이 닫혔고 단추 · 장식 없음, 목에 크림 셔츠 깃이 좁게 보인다), 두 소매를 **팔꿈치까지 걷어** 크림 셔츠 소매 끝이 접혀 보이고 그 아래 맨 팔뚝 | **가죽 약가방** — 닳은 갈색 가죽의 납작한 가방(덮개 하나 · 짧은 손잡이 하나, 닫힘, 장식 · 글자 · 십자 없음). 보는 쪽 왼손이 손잡이를 쥐어 허리 앞에 들고, 오른손을 덮개 위에 펴서 얹었다. 가방은 얼굴 상자 밖 · 허리 높이 | **고단함** — 가는 수평 곧은 막대 둘(안쪽 · 바깥 끝 높이 같음) / 곧은 눈꺼풀 선이 점의 위 절반을 덮고, 점 바로 아래에 짧은 아래로 굽은 호 하나(눈 밑 그늘 — 지친 눈) / 다문 넓은 곧은 선(두 눈 사이 폭) | **오타비아**(짙은 남청 겉옷 — 귀 아래 짧은 머리 · 열쇠 · 등불) · **페루초**(의뢰인 그림 — 학생 모자 · 열린 가운 · 황토 · 두 손의 책, `physician_1`의 상대) · 니노(이끼빛 · 반망토 · 장갑 · 깃펜) · 안셀모(자주 예복 · 잿빛 네모 수염 · 두루마리) · 가스파로(짙은 조끼 · 붉은 목수건) · 루치아(걷은 소매 — 여자 · 라일락 · 북) · 우고(`physician_2`의 상대 — 붕대 · 장갑: 타데오에게 없다)와 머리 · 소품 · 대표 면으로 |

- 얼굴이 가려지지 않는다(G8): 챙은 눈썹 위에서 끝나고, 지팡이 · 함 · 가방 · 손은 얼굴 상자 밖.
- 둘 다: 칼 · 칼집 · 피 · 상처 · 붕대 · 글자 · 십자 · 해골을 그리지 않는다. 배지 · 문장 · 갑옷 · 장갑 · 보석이 없다(2362 — 조합 · 길드의 표지로 읽히지 않게).
- 베네데토에게 조가비 · 조롱박 · 물병 · 묵주 · 십자가 · 두건 · 망토 · 조끼를 두지 않는다. 타데오에게 가면 · 부리 · 챙 모자 · 두건 · 지팡이 · 검은 긴 옷 · 메스 · 톱 · 약병 · 주사기를 두지 않는다.

## 설계 결정

모두 **메인이 대신 고름 · 임시**다. 실행 중에 정한 값(잰 색 · 표정 줄 · 문턱 · 쓴 장)은 그 결정의 덧줄(`2523a` 꼴)로 DECISIONS에 적는다.

2519. **범위 — 둘, 의뢰 일곱**: 위 표. 같은 사람의 의뢰는 같은 그림(T167 ①). 되돌리기: 쉽다 — 한 사람을 빼면 그 그림 · `.import` · 원본 · MANIFEST 한 줄, 그 의뢰의 세 줄씩, `PORTRAITS` 줄을 `NO_PORTRAIT`로, `NEW_THREE` · 찍기 한 줄.

2520. **몫과 차례**: 그림 **2장**(사람마다 하나) + 다시 그리기 **2** = **몫 4**(2518 그대로).
- 후보 a · b를 두지 않는다 — 사람마다 장 1이고 위임 묶음이라 사용자 고름 판이 없다(2527). 꼴은 스케치 판 S0에서 메인이 닫는다.
- 다시 그리기 둘은 사람과 상관없이 쓴다(한 사람에 둘까지). 쓰는 때: 판 S1에서 그 장이 굳은 확인에 걸렸고, 눈 에이전트가 "자의 한계"가 아니라고 하고, 칠 옮김(2530 ②)으로 풀리지 않을 때. 베네데토가 우고로 읽히거나(흰 머리털 · 수염 · 한쪽 망토 · 조가비 · 조롱박) 타데오가 역병 의사로 읽히면(가면 · 챙 모자 · 지팡이) 자의 한계로 넘기지 않는다.
- 생성 차례는 게임에서 먼저 서는 사람부터: 베네데토(62) → 타데오(64).
- 돌리기 전에 메인이 사용자에게 알린다(묻지 않음): "2장(사람마다 1), 몫 4(다시 그리기 2), 모델 `gpt-6.2-sol` · 추론 `high`"와 판 S0의 스케치 줄 한 장(`start`로 띄우기만). 호출마다 이번 · 쓴 장 · 남은 몫을 `%TEMP%\bravi-087b\gen-log.md`에 먼저 적고 한 줄로 알린다. 저장소의 `docs/style/GENERATION.md`로는 생성이 다 끝난 뒤(C2)에 옮긴다.
- 막힌 호출은 장으로 세지 않는다. 같은 프롬프트로 한 번 더, 또 막히면 그 사람을 멈추고 2530 ④.

2521. **베네데토 — 새 얼굴(한 장 길), 우고와 가른다**: 위 "인물의 꼴" 표. 본보기 `083b-sandro.txt`의 차례 · 블록 그대로(넣는 그림은 스케치 `docs/style/generated/in/087b-in-client-benedetto.png` 하나), 바꾸는 줄은 명세 2062행의 목록만.
- 가르는 일은 머리(수염 없음 · 짙은 머리 · 평평한 회녹색 챙) · 소품(함과 멜빵 · 지팡이) · 대표 면(한 벌 회녹색)이 한다.
- 버린 길: 수염 — 흰 수염은 우고, 짙은 수염도 턱 덩이가 우고 · 안셀모와 겹치고 순박의 입이 묻힌다. 조가비 · 조롱박 — 순례의 흔한 표지지만 우고가 가졌다. 어깨 망토(순례 망토) — 우고의 한쪽 망토 · 니노의 반망토와 겹친다. 두건 · 발목까지의 긴 옷 · 끈 허리띠 — 수도사로 읽히고 끈 허리띠는 토마소의 표지. 앞챙을 접어 올린 모자 — 우고의 의뢰 모자. 함을 가슴 앞에 안기 — 2518의 "등에 멘"을 따른다.
- S0의 고침 둘(0장, 고치면 덧줄 2521a): 정면에서 함이 읽히지 않으면 멜빵을 한쪽 어깨에만 걸고 함이 그쪽 옆구리 위(가슴 옆)로 오게 옮긴다. 지팡이가 무기(봉)로 읽히면 위 끝을 어깨 높이로 낮춘다.

2522. **타데오 — 새 얼굴(한 장 길)**: 위 표. 본보기 `083b-sandro.txt` 그대로(넣는 그림은 스케치 `087b-in-client-taddeo.png` 하나), 바꾸는 줄은 2521과 같은 목록(구도 둘째는 손잡이를 쥔 손과 덮개 위의 손, 셋째는 가방이 틀 안 · 얼굴 상자 밖).
- 버린 길: 부리 가면 · 챙 모자 · 발목까지의 검은 긴 옷 · 지팡이 — 역병 의사의 이름난 꼴(2518). 붉은 의사 가운(르네상스 의사의 옷) — 짙은 포도주는 Y 0.30 바닥에 붙고 오르솔라(354°) · 세라피나 · 상대 로산나와 가깝다. 가방을 어깨에 메기 — 끈이 베네데토의 멜빵 · 우고의 물병 끈과 겹친다. 열린 가방 · 약병 · 도구 — 작은 소품이 멀리에서 읽히지 않고 날붙이로 읽힐 수 있다. 관자놀이의 흰 줄 — 우고의 흰 머리와 같은 색 부류가 되고 작은 덩이라 멀리에서 안 읽힌다(나이는 넓은 이마와 지친 눈이 말한다).

2523. **색**(규칙: 034 348 · 080b 2307 · 083b 2381 · 085b 2449 — 스물아홉 의뢰인의 대표 면과 점유 10% 이상의 큰 면, 그리고 서로와 색조 차 ≥ 20° 또는 Y 차 ≥ 0.08, S ≤ 40%, Y ≥ 0.30, 신호 구역(S ≥ 55% · V ≥ 85%) 밖. 목표는 색조 30° 또는 Y 0.10. 새 사람 쪽도 점유 10% 이상의 면만 규칙에 건다(085b `color.ps1`의 비교 대상과 같은 문턱). 짝 상대 우고는 규칙이 아니라 눈 확인):
- **베네데토 대표 면(겉옷 + 모자 — 같은 칠)** 시안 바랜 회녹색 `#617A61`(120° · S 20 · Y 0.451), 그림자 `#546954`(Y 0.39). 잰 hex에서 셈한 여유: 넬라 `#7B9171`(101° · Y 0.541) 19° · Y 0.090, 니노 `#496145`(111° · 0.352) 9° · Y 0.099, 산드로 `#769E85`(143° · 0.579) 22.5° · Y 0.128, 베아트리체 `#618070`(149°) 29°, 조반나 드레스 `#5B6344`(75°) 45°, 클라라 `#778152`(73°) 47°, 타데오 시안 79°. 생성이 색조를 9° 옮겨도 넬라 · 니노 · 산드로 쪽은 Y 차가 지킨다. 가장 얇은 곳은 넬라 Y 0.090(목표 0.10에 0.01 모자람 — 걸리면 칠 옮김).
  - 버린 길(잰 표가 막는다): 갈색 · 베이지의 순례 옷 — 색조 22~41°에 열 사람 남짓의 면이 Y 0.35~0.91로 빽빽해 어느 Y에서도 규칙 밖(가장 넓은 틈 Y 0.76도 레안드로 둘째 면 `#DFD7CC`와 0.078). 먼지 빛 회청 — 굴리엘모(201° · 0.647) · 이네스(207° · 0.441) · 마테오(233°) 사이에 빈 Y가 없다. 올리브 · 황록(60~100°) — BACKLOG 085b-1.
  - 모자를 다른 칠로 두지 않는 까닭: 넓은 챙은 점유가 커 둘째 면이 되는데, 먼지 빛(옅은 갈 · 회)은 위의 갈색 줄과 같이 막힌다. 한 벌로 칠해 큰 면 하나로 둔다. 함 · 지팡이는 나무 `--sc-knob` `#8A6440`, 멜빵 · 허리띠는 선 색, 머리털은 `--sa-hair` — 모두 점유 10% 아래여야 한다(판 S0이 잰다 — 넘으면 함을 줄인다).
- **타데오 대표 면(겉옷)** 시안 짙은 청회색 `#475A63`(199° · S 28 · Y 0.340), 그림자 `#3D4D55`(Y 0.29). 여유: 이네스 `#627381`(207° · 0.441) 8° · Y 0.101, 아델레 `#455A58`(174° · 0.335) 25°, 오타비아 `#484E63`(227° · 0.307) 28°, 라파엘레 둘째 면 `#6E7A8F`(218° · 0.474) 19° · Y 0.134, 굴리엘모 `#9CA7AD` Y 0.31, 실비오 `#6A8A84`(169°) 30°. 가장 얇은 곳은 어두운 이웃 아델레 · 오타비아(Y가 같아 색조만 지킨다 — 생성이 5° 넘게 한쪽으로 옮기면 20° 아래 → 칠 옮김).
  - 버린 길: 짙은 포도주(2522), 짙은 갈색 · 검정(갈색 줄이 막고, 검정은 Y ≥ 0.30 밖이며 역병 의사의 옷), 밝은 회청(Y 0.52~0.55 — 이네스 · 굴리엘모 · 라파엘레 둘째 면 사이에서 0.08을 다 지킬 수 없다).
  - 소매 끝 · 깃은 `--cl-ribbon` `#E2D3B4`, 가방은 `--sa-belt` `#5B4630`(점유 10% 아래), 머리털은 `--sa-hair`.
- 새 색은 명세 팔레트에 먼저(`--bn-coat` / `-sh` · `--td-coat` / `-sh` — `--be-`는 베아트리체가 쓴다), 바이블 8절에 옮긴다(결정 195).
- 작업 0 ⑤가 시안 둘을 도구로 다시 잰다. 걸리면 판 S0 전에 옮기고 까닭을 2523a에 적는다(085b 2449a의 길).

2524. **표정 새 줄 둘**(시안은 위 표 — 순박 · 고단함):
- 표의 36줄(바이블 4절 35 + 명세의 난처 — 작업 0 ⑥이 센다)과 새 둘끼리 **눈썹 · 눈 · 입 가운데 둘 이상이 다르다**(067 1710). 새 둘끼리는 셋 다 다르다.
- 가까운 줄 — **순박**: 자부(눈이 같다 — 눈썹: 수평 막대 대 둥근 호, 입: 넓은 호 대 짧은 곧은 선), 능청(눈이 같다 — 눈썹: 흰 덩이, 입: 한쪽 꼬리), 대기 · 시치미 · 들뜸(눈썹이 호 — 눈 · 입이 다르다), 지킴(우고 — 셋 다 다르다). **고단함**: 담담함(눈썹이 가깝다 — 눈: 위 3분의 1 대 절반 + 눈 밑 호, 입: 한쪽 처진 짧은 선 대 넓은 곧은 선), 가늠(눈 덮음이 같다 — 눈썹: 낮게 깐 굵은 막대 대 가는 막대, 입 길이, 눈 밑 호), 집중(곧은 막대 — 눈 · 입 길이), 경계 · 검사 · 뚝심(넓은 곧은 입 — 눈썹 · 눈), 질색(눈 덮음 — 눈썹 · 입). 줄마다 다른 둘이 갈리는지 S0에서 표로 본다.
- **눈썹 들림은 굳은 확인이다**(2450a에서 배움): 두 사람 모두 눈썹 안쪽 끝이 바깥 끝보다 높은 양 ≤ 0.03 Fh(스케치는 ≤ 0.025 Fh). 고단함이 슬픔 · 근심으로 읽히면 눈 밑 호를 짧게, 순박이 흐뭇한 자랑(자부)으로 읽히면 입을 더 곧게 — 스케치에서는 0장, 생성 뒤면 `Change:` 한 줄(2530 ③).
- 눈썹이 V자가 아니다. 화남은 쓰지 않는다. 명세 표정 표에 먼저, 바이블 4절 표에 옮긴다(C1).

2525. **프롬프트**:
- 파일 둘: `docs/style/prompts/087b-benedetto.txt` · `087b-taddeo.txt`(둘 다 한 장 길). 다시 그리기는 `-2` · `-3`(직전 그림을 넣는 `Change:` 한 줄 — 083b 2383a의 `-First`). 모두 영어 · ASCII · 큰따옴표 없음, F11의 세 구절, 게임 · 작가 이름 없음. `Subject:`에 사연(결투 · 성유물 · 성인 · 유골 · 역병 · 조합 · 순례 · 성지)을 쓰지 않는다(034 막힘). 남자라 `He` / `His`.
- 굵은 구절(시안 — 작업 2가 다듬는다): 베네데토의 모자 `a wide round felt hat with a low rounded crown and a broad flat brim that stays level all around, the same faded green as his coat; the brim ends above his eyebrows`, 지팡이 `a plain wooden walking staff with a rounded knob at the top, held upright in his hand on the viewer's left, its top at the height of the hat brim`, 함 `a small plain wooden box with a little peaked lid like a tiny roof, carried on his back; only its peaked top shows above his shoulder on the viewer's right`, 멜빵 `two plain dark leather carrying straps run from his shoulders down over his chest; the thumb of his hand on the viewer's right is hooked under one strap`. 타데오의 겉옷 `a plain dark slate blue grey coat, closed at the front, with a narrow cream shirt collar at the neck`, 소매 `the sleeves of his coat are rolled up to the elbows, showing the folded cream cuffs of his shirt and his bare forearms`, 가방 `a flat worn brown leather bag with one flap and one short handle, closed, held by the handle in his hand on the viewer's left in front of his waist; his other hand rests flat on the flap`.
- **없어야 할 말**(바꾸는 줄에서 Grep — 막는 구절 `No …` · `holds no sword` · `Nothing covers …` · Do not add 목록 안은 세지 않는다, 낱말 앞머리로):
  - 둘 다: 083b의 목록(명세 "계획 083b의 줄" — 080b 의뢰인 목록에 `guild` · `badge` · `emblem` · `crest` · `insignia` · `fencing` · `scabbard` · `sheath` · `hammer` · `mallet` · `axe` · `chisel`을 더한 것)에 `skull` · `bone` · `cross` · `crucifix` · `rosary` · `relic` · `saint` · `holy` · `sacred` · `plague` · `beak` · `mask` · `scalpel` · `saw` · `syringe` · `leech` · `vial` · `potion` · `glove` · `beard` · `moustache` · `mustache` · `white` · `silver` · `jewel`을 더한다.
  - 베네데토는 여기에 `pilgrim` · `shell` · `scallop` · `gourd` · `bottle` · `cloak` · `cape` · `mantle` · `vest` · `quilt` · `robe` · `habit` · `cassock` · `monk` · `friar` · `priest` · `hood` · `cowl` · `feather` · `olive` · `yellow` · `grey` · `gray` · `dust` · `rope`(우고 · 수도사 · 토마소의 꼴과 우고 망토의 색 말)를 더한다.
  - 타데오는 여기에 `hat` · `cap` · `cane` · `stick` · `staff` · `black` · `red` · `crimson` · `scarlet` · `wine` · `gown` · `robe` · `cloak` · `cape` · `hood` · `apron` · `book` · `bottle` · `jar` · `bandage`를 더한다.
- 일곱째 Do not add(시안): 둘 다 `a sword` · `a scabbard` · `a badge` · `an emblem` · `armor` · `gloves` · `jewelry` · `lettering` · `a beard` · `a cross` · `a skull` · `blood` · `bandages`. 베네데토는 더해 `a shell` · `a gourd` · `a bottle` · `a cloak` · `a cape` · `a vest` · `a feather` · `a hat band` · `a rosary`, 타데오는 더해 `a hat` · `a cap` · `a mask` · `a cane` · `a cloak` · `an apron` · `bottles` · `tools` · `a book`.
- 명세에 "계획 087b의 줄" 절(사람마다 바꾸는 줄 · 새 색 · 표정 둘 · 판정 줄)을 더하고, 바이블 13.3 표의 "의뢰인" 줄은 그대로 쓴다(새 블록 없음).

2526. **판(굳은 확인과 눈 확인)**: 아래 "판" 절. 스물아홉에 견주는 문턱은 작업 0 ⑤가 잰 뒤 스케치 단계(0장)에서 맞추고, 맞출 수 없으면 그 줄을 어떻게 바꿀지 적고 멈춘다(054 871의 길).
- 재기는 `docs/style/tools/clientmeasure.ps1`(표에 없는 사람은 `-Pal`), 손질은 `cutpocket.ps1`(닫힌 틈 — 베네데토의 지팡이와 몸 사이 · 멜빵 아래 엄지, 타데오의 가방 쥔 팔과 몸 사이 · 덮개 위 손) · `fitclient.ps1`(450×675). 모든 의뢰인 자는 450×675 손질본에서 잰다.
- 그림 준비(지우기 · 손질 · 재기 · 칠 옮김 · 판 합성)는 `sonnet` 하위 에이전트가 하고 **판 하나마다 새로** 부른다. 재기 출력은 `%TEMP%\bravi-087b\measure-<판>.txt`로 돌려 판정 줄만 받는다. 판 S1의 눈 판정은 그 판의 준비 에이전트가 판 장 한 장을 보고 함께 해도 된다(085b의 꼴).
- 085b의 작업 폴더 도구(`%TEMP%\bravi-085b\` — `gen.ps1` · `run-codex-085b.ps1` · `an.ps1` · `table.ps1` · `color.ps1` · `marks.ps1` · `s0measure.ps1` · `boards-s0.ps1` · `faces2.ps1` · `sd-comp.ps1`)를 `%TEMP%\bravi-087b\`로 복사해 이름 · 경로 · 사람만 바꿔 쓴다. 저장소 도구는 고치지 않는다.
- **메인은 장을 Read하지 않는다.** 사용자에게 보일 장은 `start`로 띄운다.

2527. **고름 — 사용자 판 없음**: 사람마다 한 장이고 위임 묶음이라 메인이 판 S1의 판정으로 넣는다. 판 S-D는 **띄우기만 하고 막지 않는다**. 사용자가 반대하면 남은 몫 안에서 그 사람만 다시(같은 계획 — C2 뒤면 그림 파일 하나 · MANIFEST의 sha256 · 원본 줄만 바꾸는 덧커밋), 몫이 없으면 BACKLOG에 한 줄. 버린 길: 후보 둘과 막는 판 — 몫 4로는 다시 그리기가 0이 되고 위임 묶음의 "묻지 않는다"와 어긋난다(085b 2453).

2528. **데이터 · 테스트**(아래 "테스트" 절):
- 의뢰 일곱마다 세 줄 — 1행 `load_steps=7 format=3]` → `load_steps=8 format=3]`(**`8`과 `format` 사이 띄어쓰기 하나** — 2457a), 7행 뒤에 `[ext_resource type="Texture2D" path="res://assets/art/clients/<benedetto|taddeo>.png" id="6_portrait"]`, `[resource]`의 `stage = ExtResource("5_stage")` 줄(근거 표의 행) 바로 다음에 `client_portrait = ExtResource("6_portrait")`. 다른 칸 0줄.
- 새 테스트 ID 없음, 합 **350 그대로**. T77 · T167 ③의 표와 주석, 의뢰인 찍기 24 → 26.
- **판정 · 뇌 · 채점 · 일정 · 상대 파일(`data/opponents/`) · 날 파일 · 이야기 · `scripts/` · `tests/duel_stats.gd` · 노트 0줄.**

2529. **확인 — Q01의 꼴**(아래 "확인" 절):
- 자동 확인은 메인이 `tests/check.ps1`을 **전경으로**(PowerShell timeout 600000) 돌려 요약만 읽는다. `PARTIAL`이면 같은 명령을 다시. verifier는 부르지 않는다(긴 견줌이 없다).
- 의뢰인 찍기는 check.ps1이 고르지 않는다(Ignore) — 판 S5의 playtester가 `tests\run_client_shots.ps1 -Shots`로 창을 한 번 띄워 `RESULT:` 줄과 두 장을 함께 본다. 차례는 메인이 `wait_turn.ps1`을 백그라운드로 걸어 받고 끝나면(실패해도) `-Release`. `sleep` 폴링 없음.
- 새 PNG의 `.import`는 첫 check.ps1의 가져오기가 만든다. 그 트리는 가져오기 전의 트리로 기록되므로, **커밋할 트리(`.import` 포함)에서 `-Full`을 한 번 더** 돌린다 — 그 트리가 C2이고 096의 믿는 바탕이다(087 277행의 약속). C3는 문서만(Ignore)이라 더 돌리지 않는다.
- UI 장은 이 의뢰를 세우지 않으니 고른 장 · Full의 152장 모두 SAME이어야 한다. DIFF면 085b 2455의 길 — 새 `sonnet` 에이전트가 바탕 장과 기계로 견줘 2387a의 세 상자(그만두기 · 멈춤의 "N일차" 숫자, 설정의 음량 값) 안이면 누출로 받아들이고 2529a에 적는다, 밖이면 멈춘다.

2530. **걸리면**:
- ① 굳은 확인에 걸린 줄을 눈 에이전트가 "자의 한계"(067 보고서 3번 · 080b 2314a의 꼴)라 하면 메인이 넘기고 판 S-D와 덧줄에 적는다. 베네데토의 "우고와 갈림" 줄(흰 머리털 · 수염 · 한쪽 망토 · 조가비 · 조롱박 부류 0)과 타데오의 "역병 의사 꼴 없음" 줄(가면 · 머리 위 덩이 · 지팡이 0), 두 사람의 눈썹 들림 줄은 넘기지 않는다.
- ② 대표 면의 **잰 색만** 걸리면(꼴은 통과) 다시 그리지 않고 칠을 옮긴다(바이블 13.8 — `docs/style/tools/recolor-marzia.ps1`를 작업 폴더에 `recolor-087b.ps1`로 복사해 색 값만 바꿔 쓴다, 저장소 도구는 고치지 않는다, 0장). 테두리 · 살 · 머리털 · 소품은 건드리지 않는다. 옮긴 뒤 같은 판을 다시 잰다.
- ③ 아니면 다시 그리기(2520 — 직전 그림과 `Change:` 한 줄). 베네데토: 수염 → `He is clean-shaven; there is no beard.`, 챙이 접힘 → `The hat brim is flat and level all around.`, 함이 안 보임 → `The peaked top of the small wooden box shows above his shoulder on the viewer's right.`, 조가비 · 물병 → `There is nothing hanging from his belt and nothing on his hat.`, 망토 · 조끼 → `His one coat covers both shoulders the same way; there is no cloak and no vest.`, 수도사 → `He is a plain traveller in a green wool coat and a felt hat, with no religious clothing.`, 자랑으로 읽힘 → `His mouth is a short straight line with both corners only slightly raised.`. 타데오: 머리 위 → `Nothing covers his head.`, 가면 → `His face is bare.`, 소매 → `His sleeves are rolled up to the elbows and his forearms are bare.`, 가방이 열림 · 도구 → `The bag is closed and nothing shows from it.`, 슬픔 · 근심 → `His eyebrows are level; he looks tired but calm, not sad.`. 화풍이 어긋나면 `basis/client-sandro.png`를 둘째 그림으로 더한다.
- ④ 몫 안에서 넘지 못한 사람은 그림을 두지 않는다 — 그 의뢰는 `NO_PORTRAIT`에 남고(색 도형), BACKLOG에 한 줄, 빈 088b 자리가 받는다. 다른 사람은 그대로 넣는다. 다른 계획의 몫을 당겨 쓰지 않는다.

2531. **커밋의 차례**: C0(계획 · HANDOFF 알림 줄) → C1(견본 · 명세 · 바이블 · 프롬프트, 생성 0 · Godot 0) → [생성 — 호출 전후 `git status` 깨끗] → C1b(다시 그리기 프롬프트 — 쓸 때만, **그 다시 그리기 호출 전에** 덧커밋, 2457a) → C2(그림 · 데이터 · 테스트 — V3 `-Full` OK 트리) → C3(문서 · HANDOFF "다음은 096"). 생성이 도는 동안 저장소를 고치지 않는다 — 넣기 · 데이터 · 테스트(작업 6 · 7)는 모든 생성 · 다시 그리기 · 칠 옮김이 끝난 뒤다.

2532. **애셋 기록**: `assets/MANIFEST.md` 의뢰인 절에 두 줄(파일 · 쓰는 의뢰 · 450×675 · `generated` · 원본 `docs/style/basis/client-<이름>.png` · 프롬프트 · thread · 손질(칠 옮김을 했으면 그 색) · sha256 · 굳은 확인의 PASS/넘긴 줄 · 밉맵 끔). 원본 둘을 `docs/style/basis/`에 올리고 `basis/README.md`에 한 줄씩("메인이 대신 고름 — 087b"). `docs/style/GENERATION.md`에 "계획 087b" 절(몫 · 호출 · 재기 · 칠 옮김 · 배운 것 — `gen-log.md`에서 옮김, 085b 절 뒤). 바이블 4절 "의뢰인" 문단 끝에 둘의 한 줄, 표정 설명 한 줄, 쓸 만한 배운 것이 있으면 13.8에 한 줄.

## 판

작업 폴더 `%TEMP%\bravi-087b\`. 판의 장은 sonnet 에이전트가 만들고, 메인은 판정 줄만 받는다.

| 판 | 무엇을 나란히 | 굳은 확인(수) | 눈 확인(새 sonnet 에이전트 — S5만 playtester) |
|---|---|---|---|
| **S0** 스케치(0장) | ① 스케치 둘을 카운터 방 합성(의뢰인 자리 (80, 120) 300×450)에 스물아홉 의뢰인과 한 줄로. ② 한 색 실루엣 줄. ③ 짝 줄 — 베네데토 스케치 · `basis/ugo-front.png` · 토마소 · 체칠리아 · 니노 · 산드로 · 아델레 · 넬라 / 타데오 스케치 · 오타비아 · 페루초(의뢰인) · 니노 · 안셀모 · 가스파로 · 루치아 · `ugo-front.png` · 베네데토 스케치. ④ 표정 둘과 표 36줄 | 054의 ⓐ 얼굴 높이(클라라 · 비토리오 평균 ±15%) · ⓒ 틀(위 4줄 · 위쪽 450행 좌우 4열 불투명 0 — 지팡이 · 함 · 챙 포함) · ⓓ 구멍 0 · ⓔ 얼굴 상자 안 소품 0 · 대표 면과 점유 10% 넘는 면(2523) · 표정의 둘 이상 다름(2524) · 눈썹 들림 ≤ 0.025 Fh · 사람마다의 표지(아래) | 둘이 스물아홉과 섞이지 않는다. 베네데토가 우고와 같은 판에서 한눈에 다른 사람이고 먼 길을 걷는 순례자로 읽히며 수도사로 읽히지 않는다. 함이 정면에서 읽히고(안 읽히면 2521의 고침) 지팡이가 무기로 읽히지 않는다. 타데오가 지친 의사로 읽히고 역병 의사 · 학자(페루초) · 야경대(오타비아)로 읽히지 않으며 슬퍼 보이지 않는다 |
| **S1a** 베네데토 · **S1b** 타데오(생성 뒤, 사람마다) | 생성 원본 · 지운 장 · 450 손질본 · 카운터 합성, 그 사람의 짝 줄(S0 ③) | 034 작업 4(H3 · H4 · H5 · K1 · K2′ · K3′ · K5 · K6 · G8) + S0의 줄을 잰 색으로 + d2 20화소 이상 덩이 0(필요하면 `cutpocket.ps1`) + 눈썹 들림 ≤ 0.03 Fh + 사람마다의 표지 | 베네데토: 함과 지팡이를 지닌 순례자, 우고와 다른 사람, 함이 관 · 배낭 · 상자 더미로, 지팡이가 칼 · 봉으로 읽히지 않는다, 순박이 흐뭇한 자랑으로 읽히지 않는다. 타데오: 가방을 든 지친 의사, 가방이 닫혀 있고 도구 · 약병이 없다, 고단함이 슬픔 · 근심으로 읽히지 않는다. 둘 다 칼 · 피 · 글자 · 십자 없음 |
| **S-D** 띄움(막지 않음 — 2527) | `%TEMP%\bravi-087b\board-SD.html` 한 장: 사람마다 카운터 합성(게임 크기), 베네데토 곁에 우고 전신, 타데오 곁에 오타비아 · 페루초, 사연 첫 문장, 굳은 확인 요약(PASS 수 · 넘긴 줄 · 칠 옮김), 눈 확인 한 줄, 잰 색 겹침(베네데토 ↔ 넬라 · 니노 · 산드로, 타데오 ↔ 이네스 · 아델레 · 오타비아). 맨 아래 서른하나 한 줄 | — | 메인이 `start`로 띄우고 기다리지 않고 작업 6으로 간다. 반대는 2527의 길 |
| **S5** 게임(작업 8 — playtester) | 의뢰인 찍기 스물여섯(창 — `-Shots`) | `RESULT: OK (CLIENT SHOTS OK 26, 1280x720, …)`, `portrait,` 26줄이 모두 (80, 120) 300×450 ± 2 | `counter-benedetto` · `counter-taddeo` 두 장: 이름 글 · 말풍선과 다투지 않는다, 지팡이 · 함의 윗끝이 위 벽 줄에, 가방이 카운터 앞 띠에 묻히지 않는다. `RESULT:`가 실패면 C2 전에 고친다. 눈에 걸린 것은 그림을 바꾸지 않고 HANDOFF_BOARDS의 판 S-D 줄로 |

**사람마다의 표지**(S0 · S1의 굳은 확인. 스물아홉 · 우고에 견주는 문턱은 작업 0 ⑤의 표로 고친다. 부류는 채널 차 24 안이고, 살빛 · 나무와 겹치는 부류는 그 확인에서 빼고 덧줄에 적는다 — 2452a의 꼴):
- **베네데토**: 수염 부류 0(입 · 턱 둘레에 머리털 부류 덩이 0). 우고의 흰 머리털 부류(`ugo-front.png`에서 잰 값, 명세 `#C4C6C8`) 덩이 0 · 망토 부류(`#959EA5`) 덩이 0 · 조끼 부류(`#A6866B`) 덩이 0 · 조롱박 부류(`#C4A06C`) 살빛 밖 덩이 0. 모자: 머리 위 덩이가 대표 면 부류, 챙 폭 ≥ 1.5 Fw, 챙 아래 가장자리의 기울기 ≤ 10°(접어 올림 없음), 챙 아래 끝이 눈썹 위. 두 어깨의 칠이 같은 부류(좌우 어깨 칠의 채널 차 ≤ 24 — 한쪽 망토 없음). 지팡이: 나무 부류 세로 덩이, 기울기 ≤ 10°, 길이 ≥ 1.5 Fh, 얼굴 상자와 겹침 0. 함: 나무 부류 덩이가 어깨선 위 · 얼굴 상자 밖, 폭 0.4~0.9 Fw. 함 · 지팡이 · 멜빵의 점유 각 < 10%(넘으면 2523의 규칙에 건다). 얼굴 높이 ÷ 폭 INFO(둥근 칸 0.86~1.05).
- **타데오**: 머리 위 솟음 ≤ 0.25 Fh, 머리 위에 머리털 부류 밖 색 0(쓰개 없음), 수염 부류 0, 얼굴 상자 안에 살빛 · 선 · 머리털 밖 덩이 0(가면 없음), 길이 ≥ 1.5 Fh의 세로 막대 덩이 0(지팡이 없음). 걷은 소매: 크림 부류(`--cl-ribbon`) 덩이 둘이 팔꿈치 높이에, 그 아래 살빛 팔뚝 덩이 둘. 가방: `--sa-belt` 부류 덩이, 위 끝이 턱 + 1.2 Fh보다 아래, 폭 0.7~1.3 Fw, 얼굴 상자와 겹침 0, 점유 < 10%. 대표 면의 잰 Y 0.30~0.40. 얼굴 높이 ÷ 폭을 베네데토의 값과 나란히 적는다(INFO — 갸름함은 눈이 본다).
- 순박의 감은 눈 · 고단함의 눈 밑 호는 눈 확인(작은 선이라 재지 않는다).

## 테스트(결정 2528 — 새 ID 없음, 합 350 그대로)

| ID · 파일 | 고침 |
|---|---|
| T77 · `tests/counter_art_tests.gd` `PORTRAITS`(9~42행) | 41행(085b의 줄) 뒤에 한 줄: `"relic_1.tres": "benedetto.png", "relic_2.tres": "benedetto.png", "relic_3.tres": "benedetto.png", "relic_4.tres": "benedetto.png", "physician_1.tres": "taddeo.png", "physician_2.tres": "taddeo.png", "physician_3.tres": "taddeo.png",` |
| T77 · 같은 파일 `NO_PORTRAIT`(43 · 44행) | 44행을 빈 목록으로(`const NO_PORTRAIT: Array[String] = []` — 타입 그대로). 43행 주석 끝 "(085b가 다시 비웠다)" → "(087b가 다시 비웠다)" |
| T167 ③ · 같은 파일 `NEW_THREE`(45 · 46행) | `"benedetto.png"` · `"taddeo.png"`를 끝에 더한다. 45행 주석 끝 "085b의 둘." → "085b의 둘, 087b의 둘." |
| T176 | 고침 0 — 폴더의 PNG를 다 본다(d2 20화소 이상 덩이 0) |
| T198 ⑨ · `tests/stage6_tests.gd` | 고침 0(`NO_PORTRAIT`가 비면 일곱이 그림으로 센다) |
| 찍기 · `tests/client_shots.gd` 33행 뒤 | 두 줄 — `["counter-benedetto", "res://data/commissions/chains/relic_1.tres"],` · `["counter-taddeo", "res://data/commissions/chains/physician_1.tres"],`. 2행 머리 주석 "의뢰인 스물넷" → "의뢰인 스물여섯", "085b가 둘을 더했다" → "085b가 둘을, 087b가 둘을 더했다" |
| 찍기 · `tests/run_client_shots.ps1` 6 · 7 · 8 · 27행 | `$count = 26`. 6행 "(24 shots - … plan 085b two)" → "(26 shots - … plan 085b two, plan 087b two)", 7행 "CLIENT SHOTS OK 24" → "26" · "twenty-four" → "twenty-six", 8행 "twenty-four" → "twenty-six"(ASCII · BOM 없음) |

## 작업 목록

차례대로 한다. 완료 확인은 메인의 diff · 파일 읽기, 재기 도구의 판정 줄, check.ps1의 요약이다.

| # | 작업 | 대상 | 완료 확인 |
|---|---|---|---|
| 0 | **사전 읽기**(고치지 않는다). ① 가지 `story-087b`, `git status` 깨끗(2383a의 gitlink 두 줄 말고), 머리 `5d0e5f6`(또는 그 뒤의 이 계획 커밋). 의뢰 일곱의 `client_name` · ext_resource id · `load_steps` · `stage =` 줄을 Grep(근거 표와 같은가). ② 두 나무(공용 `C:\godot\bravi` · 규칙 갈래의 작업 트리 — HANDOFF 규칙 갈래 문단의 경로)에서 2519~2532 · `benedetto.png` · `taddeo.png` · `--bn-` · `--td-` · `087b-`가 없는가. 규칙 갈래 가지와의 `git diff --stat`(읽기만)에서 아래 "규칙 갈래에 알릴 파일"과 겹치는 줄 → HANDOFF 알림 줄(C0). ③ `~/.codex/config.toml`의 해시, 의뢰인 스물아홉 · `basis/ugo-front.png`의 SHA-256. ④ 085b의 감싸개(`%TEMP%\bravi-085b\gen.ps1` · `run-codex-085b.ps1`, `-First` 포함)를 `%TEMP%\bravi-087b\`로 옮겨 이름 · 경로 · `-Name benedetto\|taddeo`만 바꾼다(넣는 그림의 해시 · `git-before.txt` · `git-after.txt` · `-TimeoutSec 170`, 한 장 꼴). 없으면 `docs/style/tools/run-codex.ps1`을 부르는 감싸개를 새로 쓴다. ⑤ **스물아홉의 표**(sonnet 에이전트 — 085b 작업 0 ⑤의 스물일곱 줄은 ③의 해시가 085b 때와 같으면 그대로 쓰고, `lucia` · `giovanna`와 `ugo-front.png`(머리털 · 망토 · 조끼 · 물병 · 의뢰 모자 색)만 새로 잰다): 2523의 시안 둘의 규칙 판정(`color.ps1`), 가장 얇은 여유, 표지의 문턱을 수로. ⑥ 바이블 4절 표 · 명세에만 있는 표정 줄을 센다(어림 36). ⑦ `check.ps1 -DryRun`("확인" 절) | `%TEMP%\bravi-087b\task0.md` | 일곱 답이 기록에 있다. ⑤의 표가 판 S0의 바탕이다. 시안이 붙으면 옮긴 값과 까닭(2523a). 넘을 수 없는 문턱이 있으면 그 줄을 어떻게 바꿀지 적고 멈춘다 |
| 1 | **견본 스케치와 판 S0**(0장). `docs/style/samples/087b-clients.html` — 스케치 둘(`085b-clients.html`의 손, 220×390 틀). `docs/style/tools/bake026.ps1`로 `docs/style/generated/in/087b-in-client-<benedetto\|taddeo>.png`(1024×1536, 바탕 `#D8D8D8`, 로컬). 판 S0(sonnet 준비 · sonnet 눈). 시안의 색 · 표정 줄 · 표지 문턱 · 함의 자리 · 지팡이 길이(2521)를 고친다 | 견본 하나, 로컬 `in/087b-*` 둘, `board-S0*.png` · `measure-S0.txt` | 판 S0의 굳은 확인과 눈 확인을 스케치 둘이 넘는다(몫을 쓰기 전에 여기서 닫는다) |
| 2 | **명세 · 바이블 · 프롬프트**. 명세 팔레트 표에 `--bn-coat` · `--td-coat`(각 `-sh`), "계획 087b의 줄" 절(사람마다 바꾸는 줄 · 새 색 둘 · 표정 둘 · 판정 줄), 바이블 4절 표정 두 줄과 설명 한 줄 · "의뢰인" 문단의 둘, 8절 팔레트(새 색). 프롬프트 둘(2525) | `docs/style/STYLE_SPEC.md` · `docs/STYLE_BIBLE.md`, `docs/style/prompts/087b-benedetto.txt` · `087b-taddeo.txt` | ASCII · 큰따옴표 0 · 금지 이름 0 · 2525의 없어야 할 말 0(Grep). 바꾸지 않은 블록이 `083b-sandro.txt`와 글자까지 같다. F11 세 구절. `docs/style/tools/check027.ps1`의 못 찾은 수 0. 마른 실행(`-DryRun`)의 명령에 `gpt-6.2-sol` · `high` · `read-only`, `--image` 하나 |
| 3 | **C1 커밋** — 1 · 2의 파일(생성 0 · Godot 0) | — | `git status` 깨끗 — 생성 전 조건 |
| 4 | **알림 → 생성 2장**(2520의 차례). 첫 호출 전에 사용자에게 장 수를 알리고 판 S0의 스케치 줄 한 장을 `start`로 띄운다(알림이지 물음이 아니다 — 사용자가 그 자리에서 반대하면 생성 전에 멈추고 이 계획을 고친다). 호출마다 `gen-log.md`에 먼저 적는다. 한 장이 나오면 지우기 → `cutpocket.ps1`(필요하면) → `fitclient.ps1` 450×675 → 판 S1(그 사람, 새 sonnet). 걸리면 2530(칠 옮김 → 다시 그리기, 몫 4 안). **다시 그리기 프롬프트(`-2` · `-3`)는 그 호출 전에 C1b로 덧커밋**(2531). 그 밖에는 저장소를 고치지 않는다 | 로컬 `docs/style/generated/087b-<이름>.png`, 작업 폴더의 손질본 · `measure-S1<a\|b>.txt` · `board-S1<a\|b>.png` · `gen-log.md` | 판 S1a · S1b의 판정 줄. 호출 전후 `git status` 깨끗. 쓴 장 ≤ 4 |
| 5 | **판 S-D 띄움**(2527). sonnet 에이전트가 `board-SD.html`을 만들고 메인이 `start`로 띄운다. 기다리지 않는다 | `%TEMP%\bravi-087b\board-SD.html` | 띄웠다는 기록이 `gen-log.md`에 있다 |
| 6 | **그림을 게임에**. 손질본 → `assets/art/clients/<benedetto\|taddeo>.png`(판에서 본 장과 같은 해시), 원본 → `docs/style/basis/client-<이름>.png`, `basis/README.md` 두 줄, `assets/MANIFEST.md` 두 줄, `gen-log.md`를 `docs/style/GENERATION.md` "계획 087b"로(2532) | 위 파일 | 해시 대조. 기존 의뢰인 스물아홉 · `ugo-front.png`의 해시가 작업 0 ③과 같다 |
| 7 | **데이터 · 테스트**(구현자 — Sonnet, Edit로만, 다시 읽지 않기, 새 이름 Grep). 의뢰 일곱(2528의 세 줄 — 지시문에 "일곱 모두 ext_resource id `6_portrait`, 1행은 `load_steps=8 format=3]`(8과 format 사이 띄어쓰기 하나), `client_portrait`는 `stage =` 줄 바로 다음(근거 표의 행), `relic_*`는 `benedetto.png` · `physician_*`는 `taddeo.png`"를 못박는다), "테스트" 절의 표 | `data/commissions/chains/relic_1~4.tres` · `physician_1~3.tres`, `tests/counter_art_tests.gd` · `client_shots.gd` · `run_client_shots.ps1` | 의뢰마다 diff 세 줄, 1행을 메인이 `load_steps=8 format=3`으로 Grep(일곱). 테스트 diff가 표 · 주석 · 찍기 줄뿐. `run_client_shots.ps1`은 ASCII · BOM 없음. `scripts/` · `data/opponents/` · `data/days/` · `data/tales/` · `data/day_schedule.tres` · 노트 diff 0 |
| 8 | **V1 → `.import` 봄 → V2(판 S5) → V3 `-Full` → C2 커밋**("확인" 절). C2 = 그림 둘 · `.import` 둘 · 원본 둘 · `basis/README.md` · MANIFEST · GENERATION.md · 의뢰 일곱 · 테스트 셋(다시 그리기 프롬프트는 C1b에 이미). V3 뒤에 트리를 고치면 V3를 다시 | — | "확인" 절의 기대 요약. C2의 트리가 V3가 OK를 낸 트리와 같다 |
| 9 | **문서 → C3 커밋 → 멈춤**. 아래 "커밋" 절의 C3. HANDOFF "다음은 096" 뒤 번호가 바뀌니 멈추고 `/clear` 뒤 "계획 계속 진행해줘"를 청한다(CLAUDE.md 11장). 공용 합침은 메인이(`story-087b` → `stage6-content`) | 문서 | `check027.ps1`의 못 찾은 수 0. 10장 형식의 보고. `git status` 깨끗 |

## 확인(결정 2529 — 메인의 check.ps1 · S5만 playtester)

명령은 모두 `C:\godot\bravi`에서, check.ps1은 전경(timeout 600000)이고 요약만 읽는다.

- **작업 0 ⑦**: `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn story-087b -DryRun` → Godot 0, `check:` 줄의 바탕이 087의 믿는 트리이고 바뀐 경로가 Ignore뿐(계획 · HANDOFF). 바탕이 잡히지 않아 "전부"로 고르면 그 줄을 적고 V1의 기대 수를 그에 맞춘다.
- **V1**(작업 7 뒤): `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn story-087b -Budget 450` → 기대 요약: `import: OK`, 빠른 층의 고른 테스트 ALL PASS(역색인 · 표가 고른 `counter_art_tests`(T77 · T167 · T176) · `stage6_tests`(T198 ⑨) · `character_tests` · 의뢰 폴더를 읽는 테스트 — 수는 그 실행의 고름 줄 그대로), `storygold` · `storygold100` SAME, UI(`counter-*` · `select-many` · `select-story` · `select-posture`) SAME, 마지막 줄 `CHECK: OK`. `PARTIAL`이면 같은 명령을 다시. 끝나면 메인이 `git status`로 새 `assets/art/clients/benedetto.png.import` · `taddeo.png.import`를 보고 두 파일에서 `uid=`와 `mipmaps/generate=false`를 Grep(`lucia.png.import` 26행과 같은 꼴).
- **V2 = 판 S5**(playtester): 메인이 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi\tests\wait_turn.ps1 -Name story-087b -MaxWaitSec 0`을 백그라운드로 걸어 "TURN"을 받은 뒤 이름을 넘긴다. playtester는 `powershell -ExecutionPolicy Bypass -File tests\run_client_shots.ps1 -Shots %TEMP%\bravi-087b\shots`를 한 번(창) 돌려 `RESULT: OK (CLIENT SHOTS OK 26, 1280x720, …)`와 `portrait,` 26줄이 (80, 120) 300×450 ± 2인지 보고, `counter-benedetto.png` · `counter-taddeo.png`를 "판" 절 S5의 눈 확인으로 본다. 끝나면(실패해도) 메인이 `-Release`.
- **V3**(C2 직전, `.import`가 든 마지막 트리): `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn story-087b -Full -Budget 450`을 OK까지(PARTIAL이면 다시) → 기대 요약: 테스트 350(빠른 341 + 통계 9) ALL PASS · 스모크 · 카운터 23 · `storygold` 42 · `storygold100` · 상대 57 · 패턴 125 · UI 152 SAME · `CHECK: OK`(087 C1c와 같은 수 — DECISIONS 4151행). 이 트리로 C2를 만든다 — 096의 믿는 바탕(087 277행의 약속). C3는 문서만(Ignore)이라 더 돌리지 않는다.
- 돌리지 않는 것: verifier · 봇 단계(`-Bots` — 새 상대 · 새 규칙이 아니다) · `tale_walk_100`(BACKLOG 083b-3 — 보고서 "확인 못 한 것"). 이벤트 골든 등은 `-Full`이 고르는 만큼만.
- 다르면: 테스트 FAIL은 `fail:` 줄과 `logs:`의 걸음 로그로 원인을 좁혀 고치고(그림 · 데이터 · 테스트 표 안), 골든이 다르면 멈춘다(그림은 걷기 · 기록에 닿지 않아야 한다). UI DIFF는 2529의 길.

## 커밋

- C0 — 계획(메인)과 HANDOFF의 규칙 갈래 알림 줄(아래 절).
- C1 — 견본 스케치 · 명세 · 바이블 · 프롬프트 둘(생성 0 · Godot 0).
- C1b — 다시 그리기 프롬프트(쓸 때만, 그 호출 전에 — 2531).
- C2 — 그림 둘(`assets/art/clients/benedetto.png` · `taddeo.png` · `.import` 둘) · 원본 둘 · `basis/README.md` · MANIFEST · GENERATION.md · 의뢰 일곱 · 테스트 셋. V3(`-Full`) OK 트리.
- C3 — 문서:
  - `docs/DECISIONS.md` "계획 087b" 절 2519~2532(+ 덧줄 · 실행 줄 — 쓴 몫, 잰 색, 눈썹 들림, V1 · V3 요약).
  - 보고서 `docs/reports/087b-relic-physician-portraits.md`(4번에 "메인이 대신 고른 것" — 아래 "사용자 결정 필요"의 목록).
  - `docs/rules/commissions.md` 15행 — "…`NO_PORTRAIT`를 085b가 다시 비웠다." 뒤에 "087이 `relic_1~4` · `physician_1~3`을 `NO_PORTRAIT`에 넣었다가 계획 087b가 베네데토 · 타데오를 더해 그림 서른하나 — `NO_PORTRAIT`를 087b가 다시 비웠다."
  - `docs/story/characters-audit.md` 36 · 37행("087b(의뢰인 그림)" → "087b **끝**(의뢰인 그림)"), 75행(087b 줄 — 이미 "끝"이면 그대로).
  - 로드맵 074: 327행 뒤에 087b 줄("의뢰인 둘 — 베네데토 · 타데오(087 2518, 088b에서 당김). **끝**(2026-12-09, 결정 2519~2532, 다음 096) — 쓴 N · 몫 4 · 남은 M"), 328 · 393행의 088b 줄은 "087b로 당김 — 빈 계획"(넘지 못한 사람이 있으면 그 사람만 남김), 394행 089의 앞 계획 칸. 091: 410행(087 · 087b 끝, 다음 096), 412 · 413행의 088b.
  - `docs/HANDOFF_BOARDS.md` — 판 S-D(087b)의 줄(반대하면 남은 몫으로 다시), 판 S-T(483행)의 볼 거리에 한 줄("62 · 64일차부터 베네데토 · 타데오가 그림으로 선다 — 베네데토가 우고와 한눈에 갈리는가, 타데오가 의사로 읽히는가").
  - `docs/BACKLOG.md` — 085b-1 닫음("087b가 올리브 · 황록을 피함 — 회녹 120° · 청회 199°"), 새 줄이 있으면.
  - `docs/PROGRESS.md` 끝, `CLAUDE.md` 9장 진행 줄의 한 구절("… 087(…) 끝. 다음은 087b(의뢰인 그림 둘) …" → "… 087(…) · 087b(의뢰인 그림 둘 — 베네데토 · 타데오) 끝. 다음은 096 …"), `docs/HANDOFF.md`(다음은 096 — 번호가 바뀌니 `/clear`를 청한다) · `docs/HANDOFF_HISTORY.md`(앞 문단을 머리로).

넘지 못한 사람이 있으면(2530 ④) 그 사람의 줄만 C2에서 빠지고 `NO_PORTRAIT`에 그 의뢰가 남는다(C3의 수도 그만큼).

## 위험

- **R1 베네데토가 우고로 · 수도사로 읽힌다**(같은 연계 · "순례자"를 생성이 조가비 · 조롱박 · 망토 · 두건으로 그리기 쉽다): → 프롬프트에 `pilgrim`을 쓰지 않고 꼴만 적는다, 없어야 할 말(`shell` · `gourd` · `cloak` · `vest` · `robe` · `hood` · `beard` · `white` …)과 Do not add, S0 · S1의 짝 줄 첫째에 `ugo-front.png`, 표지의 우고 부류 0. 걸리면 자의 한계로 넘기지 않고 다시 그리기(2530 ③).
- **R2 함이 정면에서 읽히지 않거나 관 · 배낭으로 읽힌다**: → 지붕 꼴 뚜껑이 어깨 위로 솟는 작은 함 · 가슴 앞 멜빵 두 줄, S0의 고침(멜빵 하나로 옆구리 위 — 0장, 2521a).
- **R3 지팡이가 무기(봉)로, 또는 마르치아의 잣대처럼 막대로 읽힌다**: → 둥근 손잡이 끝 · 쇠 끝 없음 · 곧게 세움, S0의 고침(어깨 높이로 낮춤), 눈 확인.
- **R4 타데오가 역병 의사 · 학자 · 야경대로 읽힌다**(`physician`이 가운 · 모자 · 가면을 끌어온다): → 없어야 할 말(`plague` · `beak` · `mask` · `hat` · `gown` · `black` · `cane`)과 Do not add, 걷은 소매 · 닫힌 가방, 짝 줄에 오타비아 · 페루초.
- **R5 표정이 슬픔 · 근심 · 자랑으로 읽힌다**(085b 2450a): → 눈썹 들림 ≤ 0.03 Fh를 굳은 확인으로, 순박의 입은 거의 곧게, 고단함의 눈 밑 호는 짧게. 걸리면 `Change:` 한 줄.
- **R6 생성이 색을 옮긴다**(083b 2381a — 약 9°): → 베네데토는 Y 차가 넬라 · 니노 · 산드로 쪽을 지키고(가장 얇은 넬라 Y 0.090), 타데오는 아델레 · 오타비아 쪽을 색조로만 지킨다. 꼴이 통과하면 칠 옮김(2530 ② — 0장)이 먼저.
- **R7 닫힌 틈(d2)**: 베네데토의 지팡이와 몸 사이 · 멜빵 아래 엄지, 타데오의 가방 쥔 팔과 몸 사이 → `cutpocket.ps1`, T176.
- **R8 몫 4가 모자란다**: 둘에 다시 그리기 둘뿐 → 칠 옮김 · 자의 한계로 몫을 아끼고(R1 · R4 · 눈썹 줄만 빼고), 넘지 못한 사람은 `NO_PORTRAIT`에 남긴다(2530 ④).
- **R9 `.import`가 트리를 바꿔 check가 두 번 돈다**: → V1은 고른 걸음만(빠름), V3는 커밋할 트리에서 한 번 — 번호가 바뀌는 커밋 앞의 `-Full`과 같은 한 번이라 더 늘지 않는다.
- **R10 구현자가 1행을 `load_steps=8format=3`으로 쓴다**(2457a): → 지시문에 못박고 메인이 V1 전에 Grep.
- **R11 다른 세션과 겹친다**: 아래 절. 규칙 갈래의 R06이 이 의뢰 일곱을 고치면 합칠 때 `load_steps`를 ext_resource 수로 다시 센다.

## 규칙 갈래에 알릴 파일(작업 0 ② — HANDOFF의 알림 줄로, C0와 함께)

규칙 갈래(R05c 끝 → R06 → R07)가 같은 파일을 고치면 합칠 때 겹친다. 이 계획이 고치는 공용 파일:
- 데이터: `data/commissions/chains/relic_1~4.tres` · `physician_1~3.tres` — 세 줄씩(`load_steps` 7 → 8 · ext_resource `6_portrait` · `client_portrait`). R06이 이 의뢰의 조건 · ext_resource를 고치면 합칠 때 `load_steps`를 다시 세고, 새 ext_resource id가 `6_portrait`와 겹치지 않게 한다. `relic_4`는 무장 해제(R04 `DISARM`), `relic_2`는 받아 주기(`HOLD`), `physician_1`은 대련(`SPAR`) 판이라 규칙 갈래가 그 조건의 칸을 고치면 이 파일에서 만난다.
- 테스트: `tests/counter_art_tests.gd`(`PORTRAITS` · `NO_PORTRAIT` · `NEW_THREE`), `tests/client_shots.gd` · `tests/run_client_shots.ps1`(찍기 26).
- 그림 · 기록: `assets/art/clients/benedetto.png` · `taddeo.png`(+ `.import`), `assets/MANIFEST.md`, `docs/style/`(명세 · GENERATION · prompts · samples · basis), `docs/STYLE_BIBLE.md` 4 · 8절.
- 문서: `docs/rules/commissions.md` 15행.
- 0줄: `scripts/` · `data/opponents/` · `data/days/` · `data/tales/` · `data/day_schedule.tres` · `tests/duel_stats.gd` · `tests/impact.psd1` · 골든 · UI 장 — 규칙 갈래의 판정 변경 · 바탕과 겹치지 않는다.

## 되돌리기

- 쉽다. 한 사람을 빼면 2519의 되돌리기. 둘을 다 빼면 C2를 되돌리고 `NO_PORTRAIT`에 일곱이 돌아온다.
- 함의 자리 · 지팡이 길이를 바꾸는 것(2521)은 스케치 한 장 — 생성 전이면 0장, 생성 뒤면 다시 그리기 한 장.

## 넘기는 것

- **096**: 다음 계획 — 번호가 바뀌니 `/clear` 뒤.
- **088b**: 이 계획이 둘을 다 넣으면 빈 계획이다(로드맵 줄은 C3가 고친다). 넘지 못한 사람이 있으면 그 사람만 남는다(2530 ④). 이 계획의 색 표(작업 0 ⑤ + 새 둘)를 다음 의뢰인 그림이 바탕으로 쓴다 — 큰 면의 빈 자리가 회녹(120° · Y 0.45) · 짙은 청회(199° · Y 0.34)로 더 좁아졌다.
- **072**(엔딩 증인 칸 `knot.physician`)와 **097**(베네데토 S1 · S2 · 타데오 S2): 글이 그들을 그릴 때 그림의 꼴을 따른다 — 베네데토는 수염 없이 평평한 회녹 챙 모자 · 한 벌 회녹 겉옷 · 등의 작은 함과 멜빵 · 지팡이(조가비 · 조롱박 · 망토 아님), 타데오는 맨머리 · 짙은 청회 겉옷 · 팔꿈치까지 걷은 소매 · 닫힌 가죽 약가방(가면 · 모자 · 지팡이 아님).
- **판 S-T**(087 손맛): 62일차부터 베네데토, 64일차부터 타데오가 그림으로 선다 — 볼 거리에 한 줄(HANDOFF_BOARDS).

## 사용자 결정 필요

- **꼭 정할 것 없음**(위임 묶음 — 결정 2519~2532는 메인이 대신 고름 · 임시).
- **알림(묻지 않음)**: 생성 2장(사람마다 1), 몫 4(다시 그리기 2), `gpt-6.2-sol` · `high`. 첫 호출 전에 판 S0의 스케치 줄 한 장을 띄운다 — 그 자리에서 반대하면 생성 전에 멈추고 이 계획을 고친다.
- **띄움(막지 않음)**: 판 S-D(넣기 전 두 그림). 반대하면 남은 몫으로 그 사람만 다시(덧커밋), 몫이 없으면 BACKLOG.
- 메인이 대신 고른 것(보고서 4번에 적는다): 후보 없이 한 장씩(2520 · 2527); 베네데토의 꼴 — 수염 없음 · 평평한 챙 넓은 모자와 겉옷을 한 벌 회녹색으로 · 등의 지붕 꼴 작은 함과 멜빵 두 줄 · 둥근 손잡이 지팡이, 조가비 · 조롱박 · 망토 · 조끼 없음(2521); 타데오의 꼴 — 맨머리 · 갸름한 얼굴 · 짙은 청회 겉옷 · 팔꿈치까지 걷은 소매 · 손잡이로 든 닫힌 가죽 약가방, 역병 의사 · 붉은 가운 · 관자놀이 흰 줄 없음(2522); 색 회녹 `#617A61` · 청회 `#475A63`(올리브 · 황록 · 갈색 · 포도주를 피함 — 2523); 표정 순박 · 고단함과 눈썹 들림의 굳은 확인(2524); 의뢰인 찍기는 check.ps1이 아니라 판 S5의 playtester 창으로, `-Full`은 `.import`가 든 C2 트리에서 한 번(2529).
- 단계: 9장의 단계를 넘지 않는다(진행 중 ① 묶음 안).
