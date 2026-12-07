# 계획 085b: 의뢰인 그림 둘 — 견직 길드 도제 루치아 · 신부 어머니 조반나

- 버전: v1 (2026-12-08)
- 개발 단계: CLAUDE.md 9장 — 진행 중 ① 메인 스토리의 늘리기 묶음(로드맵 `docs/plans/074-story-expansion-roadmap.md` 327 · 387행, `docs/plans/091-long-run-roadmap.md` 410행). 단계를 넘지 않는다. 메인이 위임받아 대신 고르는 묶음이고(`docs/DECISIONS.md` "메인이 대신 고름"), 이 계획의 결정은 모두 **메인이 대신 고름 · 임시**다. 사용자에게 묻는 판은 없다.
- 번호: 결정 **2445~2458**(2430~2444는 085까지 — 작업 0이 두 나무에서 2445 이후 Grep 0을 다시 본다). **새 테스트 ID 없음** — T77 · T167 ③의 표와 의뢰인 찍기 수만 고친다.
- 작업 트리: `C:\godot\bravi`, 가지 `story-085b`(공용 `stage6-content` `8de7bc4`에서 갈랐다 — 끝나면 메인이 공용에 합친다, 084b의 꼴). 차례표 이름 `story-085b`. 작업 폴더 `%TEMP%\bravi-085b\`. 바탕 · 결과 `C:\godot\bravi-085b-gold\`(v0 · v1 · v2).
- 시작 수: tests 336(조각 A 84 · B 87 · C 82 · D 83), UI 151, `CLIENT SHOTS OK 22`, 이벤트 골든 52, 실제 일정 골든(`storygold` · `storygold100` · `storygold500`) · nostory 그대로, `scripts/` 0줄.

## 근거

- 085 결정 2444(`docs/DECISIONS.md` 4016행): 085b = 루치아 · 조반나의 의뢰인 그림, 088b에서 당김, **장 2 · 몫 4**(로드맵 2023 — 사람마다 장 1 · 몫 2). 루치아는 46 · 51 · 58일차, 조반나는 55 · 61 · 66일차에 선다(결정 2431 · 2432). 085 계획의 의뢰 표(169~174행)가 그림 칸을 "없음(085b)"로 두었다.
- 꼴의 본: 계획 `docs/plans/083b-town-gown-portraits.md` v1(tech APPROVE 1회)과 보고서 `docs/reports/083b-town-gown-portraits.md`. 083b에서 배운 것(덧줄 `docs/DECISIONS.md` 3936~3943행):
  - 시안 색이 작업 0의 잰 표에서 걸려 옮겨졌고(2381a), 생성이 대표 면의 색조를 약 9° 노랑 쪽으로 옮겨 다시 그렸다(2388a) — 목표 여유를 색조 30° 또는 Y 0.10으로 둔 까닭.
  - 스케치가 판 S0의 눈 판정에서 한 번 고쳐졌다(2388a) — 몫을 쓰기 전에 닫는 자리.
  - 감싸개에 `-First`(직전 그림을 넣는 그림으로)를 붙였고, 오래된 worktree gitlink 둘이 `git status`에 ` m`으로 떠서 그 두 줄만 빼고 깨끗함을 봤다(2383a, BACKLOG 083b-2).
  - UI 150 중 63장이 바탕과 달랐다 — 사용자 저장의 날 · 음량이 찍기에 샌다(2387a, BACKLOG 083b-1 · 084b-1 "다음 UI 바탕은 직전 나무에서"). `tale_walk_100`만 견주는 길이 없다(083b-3).
- 새 얼굴의 길: 080b 결정 2305 — 넣는 그림은 그 사람의 스케치 하나. 여자의 본보기는 `docs/style/prompts/080b-ottavia-b.txt`(한 장 길, `She`), 바꾸는 줄의 목록은 `083b-sandro.txt`(명세 `docs/style/STYLE_SPEC.md` 2025행)와 같다.
- 바이블 13.8(690행 — 084b 2422): 한 색으로 평평하게 칠한 면이 생성에서 명세 색보다 흐르면 다시 그리지 않고 칠만 옮긴다(`docs/style/tools/recolor-marzia.ps1`의 꼴).
- **마르치아**(상대 13 — 명세 1863~1884행, 바이블 8절 322~325행, 084b의 넘김 `docs/HANDOFF_HISTORY.md` 19행): 녹슨 갈색 두건 `#957062`(정수리 · 뒤통수를 덮고 목덜미에서 매며 이마에 곧게 접은 띠), 푸른 잿빛 원피스 `#6B7686`(215°)와 **팔꿈치 위로** 한 번 걷은 소매 · 맨 팔뚝 · 손목 띠, 곧은 원통 치마, 생베 앞치마 `#C4B49A`, 칼 없는 쪽 어깨 뒤로 솟는 회양목 잣대 `#C9A86A`, 길고 차분한 얼굴, 표정 "채점". 루치아는 같은 견직 길드의 도제라(084 넘김) 한 판에 앞뒤로 서도 갈려야 한다.
- 가까운 의뢰인(바이블 4절 162행 · 8절): 넬라 — 머리에 붙고 목덜미 옆에 매듭과 늘어진 두 끝이 있는 머릿수건 `#9C7068` · 풀빛 몸판 `#749073` · 걷은 소매 아래 굵은 맨 팔뚝 · 앞치마 · 방망이. 라파엘레 — 쪽빛 팔뚝 · 녹 갈색 앞치마 · 접은 천. 에밀리오 — 조끼 · 줄자 · 천 한 필. 클라라 — 리본 모자 · 앞치마 · 올리브 옷 `#6F7F4F`. 코르넬리아 — 연보라 제복 `#A59EBA` · 원통 모자. 오르솔라 · 이네스 — 숄. 체칠리아 — 장밋빛 흙색 드레스 `#C48E80`.
- 노트(`docs/story/characters.md` 504~530행): **루치아** — 견직 길드 도제, 과부 마님의 베틀에서 배운 손, 장점이 곧 약점은 끈기(옛 장부를 뒤져 다른 조항을 찾아낸다). **조반나** — 신부 어머니, 딸이 집 베틀로 짠 혼수 비단, 장점이 곧 약점은 옛말("혼삿길엔 칼집을 닫아 두랬지요"), 큰아버지의 "가난한 집 딸"에 맞선다. 이 계획은 노트를 고치지 않는다.
- 결정 2362: 길드는 상인 · 장인 길드이고 결투를 열거나 시키지 않는다 — 그림의 소품이 결투사 길드로 읽히면 안 된다.
- 데이터에서 읽은 사실(여섯 모두 `load_steps=7`, ext_resource 다섯 · sub_resource 하나, `client_portrait` 없음):

| 파일 | `client_name` | 3번 id | `stage =` 줄 |
|---|---|---|---|
| `data/commissions/chains/masterpiece_1.tres` | 견직 길드 도제 루치아 | `3_target_part` | 23행 |
| `masterpiece_2.tres` | 견직 길드 도제 루치아 | `3_hold` | 24행 |
| `masterpiece_3.tres` | 견직 길드 도제 루치아 | `3_spar` | 24행 |
| `wedding_1.tres` | 신부 어머니 조반나 | `3_disarm` | 23행 |
| `wedding_2.tres` | 신부 어머니 조반나 | `3_cond` | 20행 |
| `wedding_3.tres` | 신부 어머니 조반나 | `3_target_part` | 24행(23행은 `opponent_wears_hat`) |

  ext_resource id는 여섯 모두 `1_commission` · `2_condition` · `3_*` · `4_opponent` · `5_stage`(3~7행)라 새 id `6_portrait`는 겹치지 않는다(083b의 `town_gown_1` 8행 · 22행과 같은 꼴).
- 테스트에서 읽은 사실: `tests/counter_art_tests.gd` 9~41행 `PORTRAITS`(40행 `draper_awning`이 끝), 42 · 43행 주석, 44행 `NO_PORTRAIT`(여섯), 45행 주석 · 46행 `NEW_THREE`(열일곱). `tests/client_shots.gd` 2행 머리 주석("스물둘"), 10~31행 스물둘. `tests/run_client_shots.ps1` 6 · 7 · 8행 주석(22 · twenty-two), 27행 `$count = 22`. `tests/ui_shots.gd`에 `masterpiece` · `wedding`이 없다(Grep 0) — UI 장은 이 계획의 의뢰를 카운터 · 정산에 세우지 않는다. 이벤트 골든의 `data_sha`는 상대 · 규칙 · 칼만 해시한다(`tests/event_digest.gd` 149행) — 의뢰 파일은 닿지 않는다. 게임에서 그림을 읽는 코드(083b 근거 19행)는 고치지 않는다.

## 목표와 범위

**확인할 결과**:

1. 46 · 51 · 58 · 55 · 61 · 66일차의 카운터 · 정산에 색 도형으로 서던 ⑨ · ⑩의 의뢰 여섯이 제 사람의 그림으로 선다. `NO_PORTRAIT`가 다시 빈다(그림 빠짐 0, 그림 스물아홉).
2. 루치아가 같은 길드의 시험관 마르치아와 나란히 놓아 한눈에 갈린다 — 정수리를 덮는 두건이 없고(좁은 머리띠 아래 머리털이 보인다), 잣대 · 앞치마가 없고, 북과 실패를 든 젊은 도제로 읽힌다.
3. 조반나가 혼수 비단을 내보이는 신부 어머니로 읽히고 에밀리오 · 라파엘레(천) · 오르솔라 · 이네스(숄)와 갈린다. 수녀 · 과부로 읽히지 않는다.
4. 판정 · 일정 · 상대 · `scripts/` 0줄. tests 336 그대로, UI 151장이 이 계획 직전 나무의 바탕과 같음, 이벤트 골든 52 · 실제 일정 골든 SAME, 의뢰인 찍기 22 → 24.

**범위 밖**: 사연 · 한마디 · 의뢰의 다른 칸, 노트 · 인물 표(`characters.md`), 088b의 둘(베네데토 · 타데오), 마르치아의 그림 · 의뢰인 그림(그는 상대로만 선다 — 2430), 조반나의 딸 · 신랑 쪽 사람, BACKLOG 083b-1(UI 찍기의 누출을 고치는 것 — 이 계획은 바탕을 직전 나무에서 새로 찍어 피해 간다).

## 의뢰 → 그림 표(결정 2445)

| 의뢰 파일 | `client_name` | 서는 날(늘 해냄) | 상대 | 그림 파일 |
|---|---|---|---|---|
| `chains/masterpiece_1.tres` · `masterpiece_2.tres` · `masterpiece_3.tres` | 견직 길드 도제 루치아 | 46 · 51 · 58 | 마르치아(13) 셋 | `lucia.png` |
| `chains/wedding_1.tres` · `wedding_2.tres` · `wedding_3.tres` | 신부 어머니 조반나 | 55 · 61 · 66 | 마르치아(13) · 로렌초(03) · 굴리엘모(07) | `giovanna.png` |

## 인물의 꼴 — 스케치가 정하는 시안(결정 2447 · 2448)

사람마다 **한 장**이다(후보 a · b 없음 — 2446). 아래는 시안이고 판 S0에서 메인이 스물일곱 의뢰인 · 마르치아와 나란히 놓고 고친다.

| 사람 | 실루엣 · 몸 · 옷 | 소품 · 몸짓 | 표정(새 줄 시안 — 2450) | 가까운 짝과 가르는 것 |
|---|---|---|---|---|
| **루치아**(견직 길드 도제) | 스물 남짓의 작고 마른 젊은 여자, **둥근 얼굴**(마르치아의 긴 얼굴과 다르게), 수염 · 안경 없음. 짙은 머리를 뒤로 모아 묶었고 **정수리의 머리털이 보인다** — 크림색 천을 좁게 접은 머리띠 하나가 이마 위 머리선을 따라 귀 뒤로 돌아간다(매듭 · 늘어진 끝은 보이지 않음). 소매 긴 무늬 없는 바랜 라일락 원피스 몸판, 두 소매를 **팔꿈치 아래 팔뚝 가운데까지** 한 번 걷었다(가는 팔뚝 — 메인의 지시. 마르치아는 팔꿈치 위, 넬라는 굵은 팔뚝). 앞치마 없음 | 보는 쪽 왼손에 나무 북 하나(양 끝이 둥글게 깎인 길쭉한 배 꼴, 가운데 홈에 실이 감긴 심이 보임)를 가로로 들고, 오른손에 실 감긴 작은 실패 하나 — 두 손을 가슴 아래 앞에 모아 내보인다(마님 베틀에서 배운 손). 북 · 실패는 얼굴 상자 밖 | **다짐** — 곧은 수평 막대 둘(보통 굵기 · 높이) / 세로로 조금 긴 점 둘(높이가 보통 점의 1.4배, 똑바로 봄) / 다문 짧은 곧은 선, 양 끝에 짧은 세로 눌림 선 하나씩 | 마르치아와: 정수리를 덮는 두건이 아니라 좁은 머리띠(머리털이 보임) · 크림 대 녹슨 갈색 · 라일락 대 푸른 잿빛 · 잣대 · 앞치마 없음 · 둥근 얼굴 · 소매 길이 · 북과 실패. 넬라(머리에 붙는 머릿수건 · 굵은 팔뚝 · 방망이 · 앞치마) · 라파엘레(쪽빛 팔뚝 · 앞치마 · 천) · 클라라(리본 모자 · 앞치마) · 아델레(어깨 앞의 땋은 머리 · 팔짱) · 코르넬리아(연보라 제복 · 원통 모자)와 머리 · 소품 · 대표 면으로 |
| **조반나**(신부 어머니 — 비단 짜는 집의 안주인) | 마흔 중반의 넉넉한 몸, 둥근 어깨, 부드러운 둥근 얼굴, 수염 없음. 가운데 가르마의 짙은 머리를 귀 위로 넘겨 목덜미에 낮게 쪽졌고 **머리에 쓴 것이 없다**(관자놀이의 희끗한 줄은 판 S0이 넣을지 정한다). 소매 긴 무늬 없는 짙은 올리브 녹색 드레스, 네모 목둘레 안에 크림 천이 보인다 | **혼수 비단**: 접어 길게 편 연한 장밋빛 비단 한 폭을 두 팔뚝 위에 가로로 걸쳐 손바닥을 위로 받쳐 들고, 두 끝이 팔뚝 아래로 늘어진다(허리 아래, 얼굴 상자 밖). 광택은 같은 칠의 밝은 띠 하나. 무늬 · 글자 없음 | **당부** — 안쪽 끝이 조금 들린 얕은 호 둘 / 점 위를 짧은 아래로 굽은 눈꺼풀 호가 덮은 부드럽게 내리뜬 눈 / 입꼬리가 조금 내려간 다문 넓은 호(두 눈 사이 폭) | 에밀리오(만 천 한 필) · 라파엘레(접은 천 덩이)와는 팔뚝에 걸쳐 늘어진 가로 띠의 꼴과 장밋빛으로. 오르솔라(자두색 · 숄 · 부채) · 이네스(숄 · 손수건) · 체칠리아(장밋빛 흙색 드레스 · 밀짚 챙) · 클라라(올리브 옷 · 리본 모자 · 앞치마)와 머리 · 소품 · 색으로. 루치아와 나이 · 몸 · 머리띠 없음 · 대표 면으로 |

- 얼굴이 가려지지 않는다(G8): 북 · 실패 · 비단 · 손은 얼굴 상자 밖.
- 칼 · 칼집 · 피 · 상처 · 글자는 그리지 않는다. 둘 다 배지 · 문장 · 띠 · 장갑 · 갑옷을 두지 않는다(2362). 루치아에게 가위 · 바늘 · 물렛가락(날 · 뾰족한 것)을 두지 않는다. 조반나의 비단은 무늬 · 술 · 글자가 없다.

## 설계 결정

모두 **메인이 대신 고름 · 임시**다. 실행 중에 정한 값(잰 색 · 표정 줄 · 문턱 · 쓴 장)은 그 결정의 덧줄(`2449a` 꼴)로 DECISIONS에 적는다.

2445. **범위 — 둘, 의뢰 여섯**: 위 표. 같은 사람의 의뢰는 같은 그림(T167 ①). 되돌리기: 쉽다 — 한 사람을 빼면 그 그림 · `.import` · MANIFEST 한 줄, 그 의뢰 셋의 세 줄씩, `PORTRAITS` 줄을 `NO_PORTRAIT`로, `NEW_THREE` · 찍기 한 줄.

2446. **몫과 차례**: 그림 **2장**(사람마다 하나) + 다시 그리기 **2** = **몫 4**(2444 그대로).
- 후보 a · b를 두지 않는다 — 몫이 사람마다 장 1이고 위임 묶음이라 사용자 고름 판이 없다(2453). 꼴은 스케치 판 S0에서 메인이 닫는다.
- 다시 그리기 둘은 사람과 상관없이 쓴다(한 사람에 둘까지). 쓰는 때는 하나: 판 S1에서 그 장이 굳은 확인에 걸렸고, 눈 에이전트가 "자의 한계"가 아니라고 하고, 칠 옮김(2456 ②)으로 풀리지 않을 때. 루치아가 마르치아로 읽히면(정수리를 덮는 두건 · 앞치마 · 잣대 같은 긴 막대) 자의 한계로 넘기지 않는다.
- 생성 차례는 게임에서 먼저 서는 사람부터: 루치아(46) → 조반나(55).
- 돌리기 전에 메인이 사용자에게 알린다(묻지 않음): "2장(사람마다 1), 몫 4(다시 그리기 2), 모델 `gpt-6.2-sol` · 추론 `high`"와 판 S0의 스케치 줄 한 장(`start`로 띄우기만). 호출마다 이번 · 쓴 장 · 남은 몫을 `%TEMP%\bravi-085b\gen-log.md`에 먼저 적고 한 줄로 알린다. 저장소의 `docs/style/GENERATION.md`로는 생성이 다 끝난 뒤(C2)에 옮긴다.
- 막힌 호출은 장으로 세지 않는다. 같은 프롬프트로 한 번 더, 또 막히면 그 사람을 멈추고 2456의 마지막 줄.

2447. **루치아 — 새 얼굴(한 장 길), 마르치아와 가른다**: 위 "인물의 꼴" 표. 본보기 `080b-ottavia-b.txt`의 차례 · 블록 그대로(넣는 그림은 스케치 `docs/style/generated/in/085b-in-client-lucia.png` 하나), 바꾸는 줄은 083b 산드로와 같은 목록(`Subject:` · 구도 둘째(북 · 실패를 든 두 손) · 셋째(소품이 틀 안 · 얼굴 상자 밖) · 둘째 항목 끝의 표정 문장 · 셋째 항목의 디테일 · 다섯째 항목의 칠 · 일곱째 Do not add · 색 첫째 줄)만.
- 걷은 소매는 메인의 지시대로 둔다. 넬라 · 라파엘레 · 마르치아와 겹치는 표지라 **가르는 일은 소매가 아니라** 머리(정수리 머리털 + 좁은 크림 띠) · 소품(북 · 실패) · 대표 면(라일락)이 한다. 판 S0의 눈 판정이 걷은 소매 때문에 마르치아 · 넬라와 섞인다고 하면 스케치에서 소매를 손목까지 내리고 덧줄 2447a에 적는다(되돌리기 쉽다 — 스케치 한 장, 0장).
- 버린 길: 다른 색 · 꼴의 두건이 정수리를 덮는 것 — 머리 위 덩이의 실루엣이 마르치아 · 넬라와 같아져 색으로만 갈린다. 땋은 머리를 어깨 앞으로 — 아델레의 표지. 앞치마 — 마르치아 · 넬라 · 클라라 · 라파엘레의 표지. 잣대 · 자 · 가위 · 바늘 · 물렛가락 — 마르치아의 잣대이거나 날 · 뾰족한 것으로 읽힌다(2362). 베틀 북만 길게 — 막대로 읽혀 잣대와 겹치니 북은 가로로, 길이는 Fw의 0.5~0.9.

2448. **조반나 — 새 얼굴(한 장 길)**: 위 표. 본보기 `080b-ottavia-b.txt` 그대로(넣는 그림은 스케치 `085b-in-client-giovanna.png` 하나), 바꾸는 줄은 2447과 같은 목록(구도 둘째는 비단을 받쳐 든 두 팔뚝, 셋째는 비단의 두 끝이 틀 안).
- 버린 길: 머리에 쓰개 · 베일 — 수녀 · 과부로 읽히고(084b 명세 1884행의 없어야 할 말과 같은 까닭) 넬라 · 마르치아와 머리 덩이가 겹친다. 숄 — 오르솔라 · 이네스의 표지. 비단을 만 통으로 — 에밀리오의 천 한 필. 열쇠 꾸러미 — 오타비아. 혼례를 말하는 꽃 · 관 · 보석 — 디테일의 양(바이블 4절 155행)을 넘고 작은 소품이 멀리에서 안 읽힌다.

2449. **색**(규칙: 034 348 · 080b 2307 · 083b 2381 — 스물일곱 의뢰인과 서로의 큰 면 둘과 색조 차 ≥ 20° 또는 Y 차 ≥ 0.08, S ≤ 40%, Y ≥ 0.30, 신호 구역(S ≥ 55% · V ≥ 85%) 밖. 목표는 색조 30° 또는 Y 0.10. 아래 수는 계획이 팔레트 hex로 손으로 센 것이고 작업 0 ⑤가 잰 표로 다시 본다):
- **루치아 대표 면(원피스 · 걷은 소매)** 시안 바랜 라일락 `#9282A4`(색조 268° · S 21% · Y 0.53 — 바이블 8절의 Y 식). 코르넬리아 `#A59EBA`(255° · Y 0.63)와 13° · Y 0.10(Y로 넘음 — 가장 얇은 여유), 레안드로 `#8E7493`(290°)와 22°, 안셀모 `#69506A`(298°)와 30°, 세라피나 `#8E6E80`(326°)와 58°, 마르치아 `#6B7686`(215°)와 53°. 머리띠 · 실은 있는 팔레트 `--cl-ribbon` `#E2D3B4`, 북 · 실패의 나무는 `--sc-knob` `#8A6440`(마르치아 잣대의 회양목 `--ma-rod`와 갈리게), 머리털은 `--sa-hair`.
- **조반나 대표 면(드레스)** 시안 짙은 올리브 녹색 `#4E6440`(97° · S 36% · Y 0.36). 클라라 `#6F7F4F`(80° · Y 0.47)와 17° · Y 0.11(Y로 넘음), 니노 `#466449`(126°)와 29°, 넬라 몸판 `#749073`(118° · Y 0.53)와 21° · Y 0.17, 피포 `#595437`(50°)와 47°. **둘째 큰 면(비단)** 연한 장밋빛 `#D9B3AE`(7° · S 20% · Y 0.73): 체칠리아 `#C48E80`(12° · Y 0.60)와 5° · Y 0.13, 넬라 머릿수건 `#9C7068`과 Y 0.26, 카운터 벽 `--parch-1`(41° · Y 0.85)와 34°. 목둘레 천은 `--cl-ribbon`, 머리털은 `--sa-hair`.
- 바이블 팔레트에 없는 옛 의뢰인(034의 일곱 등)의 큰 면은 작업 0 ⑤가 잰다. 시안이 붙으면 판 S0 전에 옮기고 까닭을 2449a에 적는다(083b 2381a의 길).
- 새 색은 명세 팔레트에 먼저(`--lu-dress` / `-sh` · `--gi-dress` / `-sh` · `--gi-silk` / `-sh`), 바이블 8절에 옮긴다(결정 195).

2450. **표정 새 줄 둘**(시안은 위 표 — 다짐 · 당부):
- 바이블 4절 표의 지금 줄(109~142행, 어림 32줄)과 명세에만 있는 줄(083b 2382a의 "난처" 등 — 작업 0 ⑥이 센다), 그리고 새 둘끼리 **눈썹 · 눈 · 입 가운데 둘 이상이 다르다**(067 1710). 가까운 줄: 다짐 ↔ 채점(입의 눌림 선 — 채점은 한쪽뿐) · 실눈(입) · 집중 · 경계(눈썹) — 눈(세로로 긴 점)이 표에 없는 꼴이라 입과 함께 둘이 갈린다. 당부 ↔ 근심(눈썹) · 담담함(눈꺼풀) · 근엄(입의 넓은 호) · 하소연(눈썹 · 입) — 줄마다 다른 둘이 갈리는지 S0에서 표로 본다.
- 눈썹이 V자가 아니다(안쪽 끝이 내려가지 않는다). 화남은 쓰지 않는다. 조반나가 슬픔(하소연 · 근심)으로 읽히면 S0에서 입의 호를 얕게 고친다.
- 명세 표정 표에 먼저, 바이블 4절 표에 옮긴다(C1).

2451. **프롬프트**:
- 파일 둘: `docs/style/prompts/085b-lucia.txt` · `085b-giovanna.txt`(둘 다 한 장 길). 다시 그리기는 `-2` · `-3`(직전 그림을 넣는 `Change:` 한 줄 — 083b 2383a의 `-First`). 모두 영어 · ASCII · 큰따옴표 없음, F11의 세 구절, 게임 · 작가 이름 없음. `Subject:`에 사연(결투 · 시험 · 혼례 · 혼수 · 길드 · 조항)을 쓰지 않는다(034 막힘). 여자라 `She` / `Her`.
- 굵은 구절(시안 — 작업 2가 다듬는다): 루치아의 머리 `her dark hair is gathered back and the top of her head shows dark hair; one narrow folded band of cream cloth runs over her hair just above the hairline and goes behind her ears`, 북 `a small wooden weaving shuttle shaped like a long narrow boat with both ends rounded, held level`, 실패 `a small wooden spool wound with cream thread`, 소매 `rolled up once to the middle of the forearm`. 조반나의 비단 `a long folded length of pale rose silk laid across both forearms, palms up, its two ends hanging down below her forearms`, 머리 `dark hair parted in the middle and smoothed back into a low round knot at the nape; nothing covers her head`.
- **없어야 할 말**(바꾸는 줄에서 Grep — 막는 구절 `No …` · `holds no sword` · Do not add 목록 안은 세지 않는다, 낱말 앞머리로):
  - 둘 다: 083b의 목록(명세 2028행 — 080b의 의뢰인 목록에 `guild` · `badge` · `emblem` · `crest` · `insignia` · `fencing` · `scabbard` · `sheath` · `hammer` · `mallet` · `axe` · `chisel`을 더한 것)에 `nun` · `veil` · `wimple` · `coif` · `hood` · `cowl` · `widow` · `maid` · `servant` · `scissors` · `needle` · `spindle` · `bride` · `wedding` · `dowry` · `crown` · `jewel` · `necklace`를 더한다.
  - 루치아는 여기에 `headscarf` · `kerchief` · `scarf` · `apron` · `rod` · `ruler` · `stick` · `staff` · `slate` · `grey` · `rust`(마르치아의 꼴 · 색)를 더한다.
  - 조반나는 여기에 `shawl` · `scarf` · `headscarf` · `apron` · `roll` · `bolt` · `black` · `white` · `gold` · `purple` · `plum`을 더한다.
- 일곱째 Do not add(시안): 둘 다 `a sword` · `a scabbard` · `a badge` · `an emblem` · `armor` · `gloves` · `jewelry` · `lettering`. 루치아는 더해 `a hat` · `a headscarf` · `a hood` · `an apron` · `a measuring rod` · `a ruler` · `scissors` · `a needle`, 조반나는 더해 `a hat` · `a veil` · `a headscarf` · `a shawl` · `an apron` · `a pattern on the silk` · `fringe`.
- 명세에 "계획 085b의 줄" 절(사람마다 바꾸는 줄 · 새 색 · 표정 둘 · 판정 줄)을 더하고, 바이블 13.3 표의 "의뢰인" 줄은 그대로 쓴다(새 블록 없음).

2452. **판(굳은 확인과 눈 확인)**: 아래 "판" 절. 스물일곱에 견주는 문턱은 작업 0 ⑤가 잰 뒤 스케치 단계(0장)에서 맞추고, 맞출 수 없으면 그 줄을 어떻게 바꿀지 적고 멈춘다(054 871의 길).
- 재기는 `docs/style/tools/clientmeasure.ps1`(표에 없는 사람은 `-Pal`), 손질은 `cutpocket.ps1`(닫힌 틈 — 루치아의 두 팔과 몸 사이 · 북을 쥔 손, 조반나의 비단과 몸 · 팔뚝 사이) · `fitclient.ps1`(450×675). 모든 의뢰인 자는 450×675 손질본에서 잰다.
- 그림 준비(지우기 · 손질 · 재기 · 칠 옮김 · 판 합성)는 `sonnet` 하위 에이전트가 하고 **판 하나마다 새로** 부른다. 재기 출력은 `%TEMP%\bravi-085b\measure-<판>.txt`로 돌려 판정 줄만 받는다. 판 S1의 눈 판정은 그 판의 준비 에이전트가 판 장 한 장을 보고 함께 해도 된다(080b · 083b의 꼴).
- **메인은 장을 Read하지 않는다.** 사용자에게 보일 장은 `start`로 띄운다.

2453. **고름 — 사용자 판 없음**: 사람마다 한 장이고 위임 묶음이라 메인이 판 S1의 판정으로 넣는다. 판 S-D는 **띄우기만 하고 막지 않는다**. 사용자가 반대하면 남은 몫 안에서 그 사람만 다시(같은 계획 — C2 뒤면 그림 파일 하나 · MANIFEST의 sha256 · 원본 줄만 바꾸는 덧커밋), 몫이 없으면 BACKLOG에 한 줄. 버린 길: 후보 둘과 막는 판 — 몫 4로는 다시 그리기가 0이 되고 위임 묶음의 "묻지 않는다"와 어긋난다(083b 2385).

2454. **데이터 · 테스트**(아래 "테스트" 절):
- 의뢰 여섯마다 세 줄 — 1행 `load_steps=7` → `load_steps=8`, 7행 뒤에 `[ext_resource type="Texture2D" path="res://assets/art/clients/<lucia|giovanna>.png" id="6_portrait"]`, `[resource]`의 `stage = ExtResource("5_stage")` 줄(근거 표의 행) 바로 다음에 `client_portrait = ExtResource("6_portrait")`. 다른 칸 0줄.
- 새 테스트 ID 없음, 합 **336 그대로**. T77 · T167 ③의 표와 주석, 의뢰인 찍기 22 → 24.
- **판정 · 뇌 · 채점 · 일정 · 상대 파일(`data/opponents/`) · 날 파일 · `scripts/` · `tests/duel_stats.gd` · 노트 0줄** — 봇 판 · 결투 기록 골든은 돌리지 않는다(메인이 diff로 본다).

2455. **UI 장 · 찍기 · 골든의 기대**:
- **UI 바탕은 이 계획 직전의 나무에서 새로 찍는다**(V0 — BACKLOG 083b-1 · 084b-1: 옛 바탕과 견주면 사용자 저장의 날 · 음량이 63장에 샌다). V1의 151장은 V0의 151장과 모두 같다(`same`) — `ui_shots.gd`에 이 계획의 의뢰를 세우는 장이 없다. DIFF가 나면 새 `sonnet` 에이전트가 V0 장과 그 장을 기계로 견줘, 차 화소가 2387a의 세 상자(그만두기 · 멈춤의 "N일차" 숫자, 설정의 음량 값) 안이면 누출로 받아들이고 2455a에 적는다. 상자 밖이면 멈춘다.
- 그림이 실제로 서는 장은 **의뢰인 찍기 둘**(새): `counter-lucia`(`chains/masterpiece_1.tres`) · `counter-giovanna`(`chains/wedding_1.tres`). `CLIENT SHOTS OK 24`, 둘의 `portrait,` 상자가 (80, 120) 300×450 ± 2. 그리고 T77이 의뢰 여섯을 카운터 · 정산에 세워 본다(창 없음).
- 이벤트 골든 52 · `OLD14` 42일 nostory · 실제 일정 골든 셋은 바이트 같음(그림은 걷기 · 기록 · 이벤트 해시에 닿지 않는다). 다르면 멈춘다. 골든은 쓰지 않고 견주기만 한다. `tale_walk_100`은 견주는 길이 없어 돌리지 않는다(BACKLOG 083b-3 — 보고서 "확인 못 한 것").

2456. **걸리면**:
- ① 굳은 확인에 걸린 줄을 눈 에이전트가 "자의 한계"(067 보고서 3번 · 080b 2314a의 꼴)라 하면 메인이 넘기고 판 S-D와 덧줄에 적는다. 루치아의 "마르치아와 갈림" 줄(정수리 머리털 · 두건 부류 0 · 잣대 · 앞치마 부류 0)은 넘기지 않는다.
- ② 대표 면 · 비단의 **잰 색만** 걸리면(꼴은 통과) 다시 그리지 않고 칠을 옮긴다(바이블 13.8 690행 — `recolor-marzia.ps1`를 작업 폴더에 `recolor-085b.ps1`로 복사해 색 값만 바꿔 쓴다, 저장소 도구는 고치지 않는다, 0장). 테두리 · 살 · 머리털 · 소품은 건드리지 않는다. 옮긴 뒤 같은 판을 다시 잰다.
- ③ 아니면 다시 그리기(2446 — 직전 그림과 `Change:` 한 줄). 루치아가 두건을 쓰면 `Change:`는 `The top of her head shows dark hair; only one narrow cream band lies over her hair.`, 앞치마가 생기면 `There is no apron.`, 북이 길어지면 `The shuttle is short, held level, both ends rounded.`. 조반나가 머리를 덮으면 `Nothing covers her head; her dark hair is smoothed back into a low knot.`, 비단이 숄 · 앞치마가 되면 `The pale rose silk lies across both forearms and its two ends hang down; it is not worn.`. 화풍이 어긋나면 `basis/client-ottavia.png`를 둘째 그림으로 더한다.
- ④ 몫 안에서 넘지 못한 사람은 그림을 두지 않는다 — 그 의뢰 셋은 `NO_PORTRAIT`에 남고(색 도형), BACKLOG에 한 줄, 088b가 받는다. 다른 사람은 그대로 넣는다. 다른 계획의 몫을 당겨 쓰지 않는다.

2457. **확인을 나눈다**:
- Godot를 돌리는 확인은 모두 verifier다. 메인이 먼저 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi\tests\wait_turn.ps1 -Name story-085b -MaxWaitSec 0`을 백그라운드로 걸어 "TURN"을 받은 뒤 같은 이름을 넘기고, 끝나면(실패해도) `-Release`. `sleep` 폴링 없음. verifier는 `C:\godot\bravi`에서 돌리고 출력을 UTF-8 파일로 받아 판정 줄만 돌려준다. tests는 조각 넷을 전경으로.
- 의뢰인 찍기는 `tests\run_client_shots.ps1`을 verifier가 **직접** 돌린다(verify의 `counter` 걸음은 결투의 부위 반격 찍기라 돌리지 않는다 — 080b v2 T1).
- Codex 호출은 차례표를 거치지 않는다. **생성이 도는 동안 저장소를 고치지 않는다** — 호출 전후 `git status`가 깨끗해야 한다(감싸개가 `git-before.txt` · `git-after.txt`를 남긴다, 2383a의 gitlink 두 줄은 뺀다). 그래서 넣기 · 데이터 · 테스트(작업 6 · 7)는 모든 생성 · 다시 그리기 · 칠 옮김이 끝난 뒤다.

2458. **애셋 기록**: `assets/MANIFEST.md` 의뢰인 절에 두 줄(파일 · 쓰는 의뢰 · 450×675 · `generated` · 원본 `docs/style/basis/client-<이름>.png` · 프롬프트 · thread · 손질(칠 옮김을 했으면 그 색) · sha256 · 굳은 확인의 PASS/넘긴 줄 · 밉맵 끔). 원본 둘을 `docs/style/basis/`에 올리고 `basis/README.md`에 한 줄씩("메인이 대신 고름 — 085b"). `docs/style/GENERATION.md`에 "계획 085b" 절(몫 · 호출 · 재기 · 칠 옮김 · 배운 것 — `gen-log.md`에서 옮김). 바이블 4절 "의뢰인" 문단 끝에 둘의 한 줄, 표정 설명 한 줄, 쓸 만한 배운 것이 있으면 13.8에 한 줄.

## 판

작업 폴더 `%TEMP%\bravi-085b\`. 판의 장은 sonnet 에이전트가 만들고, 메인은 판정 줄만 받는다.

| 판 | 무엇을 나란히 | 굳은 확인(수) | 눈 확인(새 sonnet 에이전트) |
|---|---|---|---|
| **S0** 스케치(0장) | ① 스케치 둘을 카운터 방 합성(의뢰인 자리 (80, 120) 300×450)에 스물일곱 의뢰인과 한 줄로. ② 한 색 실루엣 줄. ③ 짝 줄 — 루치아 스케치 · `basis/marzia-front.png` · 넬라 · 라파엘레 · 클라라 · 아델레 · 코르넬리아 / 조반나 스케치 · 에밀리오 · 라파엘레 · 오르솔라 · 이네스 · 체칠리아 · 클라라 · 루치아 스케치. ④ 표정 둘과 바이블 표 | 054의 ⓐ 얼굴 높이(클라라 · 비토리오 평균 ±15%) · ⓒ 틀(위 4줄 · 위쪽 450행 좌우 4열 불투명 0) · ⓓ 구멍 0 · ⓔ 얼굴 상자 안 소품 0 · 대표 면 · 비단(2449) · 표정의 둘 이상 다름(2450) · 사람마다의 표지(아래) | 둘이 스물일곱과 섞이지 않는다. 루치아가 마르치아와 같은 판에 서도 한눈에 다른 사람이고(두건 · 잣대 · 앞치마로 읽히지 않음), 걷은 소매가 넬라 · 마르치아로 끌고 가지 않는다(끌면 2447의 소매 내림). 조반나가 수녀 · 과부 · 숄 · 천 장수로 읽히지 않는다 |
| **S1a** 루치아 · **S1b** 조반나(생성 뒤, 사람마다) | 생성 원본 · 지운 장 · 450 손질본 · 카운터 합성, 그 사람의 짝 줄(S0 ③) | 034 작업 4(H3 · H4 · H5 · K1 · K2′ · K3′ · K5 · K6 · G8) + S0의 줄을 잰 색으로 + d2 20화소 이상 덩이 0(필요하면 `cutpocket.ps1`) + 사람마다의 표지 | 루치아: 북과 실패를 내보이는 젊은 도제, 마르치아와 다른 사람, 북이 칼 · 단검으로 읽히지 않는다. 조반나: 혼수 비단을 내보이는 어머니, 비단이 팔뚝에 걸쳐 있다(입은 숄 · 앞치마가 아니다). 둘 다 칼 · 피 · 글자 없음 |
| **S-D** 띄움(막지 않음 — 2453) | `%TEMP%\bravi-085b\board-SD.html` 한 장: 사람마다 카운터 합성(게임 크기), 루치아 곁에 마르치아 전신, 사연 첫 문장, 굳은 확인 요약(PASS 수 · 넘긴 줄 · 칠 옮김), 눈 확인 한 줄, 잰 색 겹침(루치아 ↔ 코르넬리아 · 레안드로, 조반나 ↔ 클라라 · 니노, 비단 ↔ 체칠리아). 맨 아래 스물아홉 한 줄 | — | 메인이 `start`로 띄우고 기다리지 않고 작업 6으로 간다. 반대는 2453의 길 |
| **S5** 게임(작업 8 뒤) | 의뢰인 찍기 둘(창 — `-Shots`), 스물아홉을 카운터 방에 한 줄로(게임 파일) | `portrait,` 상자 둘이 (80, 120) 300×450 ± 2, UI 151 V0와 `same`, T77 · T167 · T176 통과 | 카운터에서 이름 글 · 말풍선과 다투지 않는다. 비단의 늘어진 끝이 카운터 앞 띠에 묻히지 않는다. 걸린 것은 그림을 바꾸지 않고 HANDOFF_BOARDS의 판 S-D 줄로 |

**사람마다의 표지**(S0 · S1의 굳은 확인. 스물일곱에 견주는 문턱은 작업 0 ⑤의 표로 고친다):
- **루치아**: 머리 상자 위 0.2 Fh 띠 안의 머리털 부류 폭 ÷ 머리 폭 ≥ 0.6(정수리 머리털이 보임). 녹슨 갈색 부류(`--ma-scarf` · `--ne-scarf`와 채널 차 24 안) 머리 위 덩이 0. 크림 부류 가로 띠(머리띠)가 머리털 안 이마 위에 있고 폭 ≥ 0.5 Fw, 높이 ≤ 0.12 Fh. 수염 부류 0. 회양목 부류(`--ma-rod` 채널 차 24 안) 덩이 0, 생베 부류(`--ma-apron` 채널 차 24 안)의 허리 아래 덩이 0(앞치마 없음). 북: 나무 부류 덩이, 긴 축이 수평 ±20°, 길이 0.5~0.9 Fw, 얼굴 상자 밖. 실패: 크림 · 나무 부류 덩이, 얼굴 상자 밖. 걷은 소매: 소매 끝 아래 살빛 팔뚝 덩이 둘. 대표 면의 잰 색이 2449의 규칙이고, `marzia-front.png` 원피스의 잰 색과 색조 ≥ 30°. 얼굴 높이 ÷ 폭을 재어 마르치아의 같은 값과 나란히 적는다(INFO — 둥근 얼굴의 확인은 눈이 한다).
- **조반나**: 모자 · 두건 · 베일 부류 0(머리 위 덩이가 머리털 부류뿐), 머리 위 솟음 ≤ 0.25 Fh, 수염 부류 0. 비단: 장밋빛 부류 덩이의 가로 폭 ≥ 1.2 Fw, 얼굴 상자와 겹침 0, 덩이 위 끝이 턱 + 0.8 Fh보다 아래, 덩이 아래 가장자리에서 아래로 내려간 갈래 둘(늘어진 두 끝). 비단 덩이 안에서 칠 · 그림자 · 밝은 띠 세 톤 밖 화소 ≤ 3%(무늬 · 글자 없음). 대표 면 · 비단의 잰 색이 2449의 규칙.

## 테스트(결정 2454 — 새 ID 없음, 합 336 그대로)

| ID · 파일 | 고침 |
|---|---|
| T77 · `tests/counter_art_tests.gd` `PORTRAITS`(9~41행) | 40행(`"draper_awning.tres": "emilio.png",`) 뒤에 한 줄: `"masterpiece_1.tres": "lucia.png", "masterpiece_2.tres": "lucia.png", "masterpiece_3.tres": "lucia.png", "wedding_1.tres": "giovanna.png", "wedding_2.tres": "giovanna.png", "wedding_3.tres": "giovanna.png",` |
| T77 · 같은 파일 `NO_PORTRAIT`(42~44행) | 44행을 빈 목록으로(`Array[String]` 타입 그대로 — `const NO_PORTRAIT: Array[String] = []`). 42행 주석 끝 "(083b가 다시 비웠다)" → "(085b가 다시 비웠다)", 43행 주석 줄은 지운다 |
| T167 ③ · 같은 파일 `NEW_THREE`(45 · 46행) | `"lucia.png"` · `"giovanna.png"`를 끝에 더한다. 45행 주석 끝 "083b의 둘." → "083b의 둘, 085b의 둘." |
| T176 | 고침 0 — 폴더의 PNG를 다 본다(d2 20화소 이상 덩이 0) |
| T198 ⑨ · `tests/stage6_tests.gd` | 고침 0 |
| 찍기 · `tests/client_shots.gd` 31행 뒤 | 두 줄 — `["counter-lucia", "res://data/commissions/chains/masterpiece_1.tres"],` · `["counter-giovanna", "res://data/commissions/chains/wedding_1.tres"],`. 2행 머리 주석 "의뢰인 스물둘" → "의뢰인 스물넷", "083b가 둘을 더했다" → "083b가 둘을, 085b가 둘을 더했다" |
| 찍기 · `tests/run_client_shots.ps1` 6 · 7 · 8 · 27행 | `$count = 24`. 6행 "(22 shots - … plan 083b two)" → "(24 shots - … plan 083b two, plan 085b two)", 7행 "CLIENT SHOTS OK 22" → "24" · "twenty-two" → "twenty-four", 8행 "twenty-two" → "twenty-four"(ASCII · BOM 없음) |

## 작업 목록

차례대로 한다. 완료 확인은 메인의 diff · 파일 읽기와 재기 도구의 판정 줄이고, Godot 확인은 "확인" 절에 모은다. 메인은 테스트 · Godot를 직접 돌리지 않는다.

| # | 작업 | 대상 | 완료 확인 |
|---|---|---|---|
| 0 | **사전 읽기**(고치지 않는다). ① 가지 `story-085b`, `git status` 깨끗(2383a의 gitlink 두 줄 말고), 머리 `8de7bc4`(또는 그 뒤의 이 계획 커밋). 의뢰 여섯의 `client_name` · ext_resource id · `load_steps` · `stage =` 줄을 Grep(근거 표와 같은가). ② 두 나무(`C:\godot\bravi` · 규칙 갈래 `C:\godot\bravi-r02b`)에서 2445~2458 · `lucia.png` · `giovanna.png`(`assets/art/clients/` · 테스트)가 없는가. 규칙 갈래 가지와의 `git diff --stat`(읽기만)에서 아래 "규칙 갈래에 알릴 파일"과 겹치는 줄 → HANDOFF 알림 줄(C0). ③ `~/.codex/config.toml`의 해시, 의뢰인 스물일곱 · `basis/marzia-front.png`의 SHA-256. ④ 083b의 감싸개(`%TEMP%\bravi-083b\`의 생성 · 마른 실행 스크립트, `-First` 포함)가 남았으면 `%TEMP%\bravi-085b\`로 옮겨 이름 · 경로만 바꾸고, 없으면 `docs/style/tools/run-codex.ps1`을 부르는 감싸개를 새로 쓴다(넣는 그림의 해시 · `git-before.txt` · `git-after.txt` · `-TimeoutSec 170`, 한 장 꼴 + `-First`). ⑤ **스물일곱의 표**(sonnet 에이전트 — `clientmeasure.ps1`): Fh · Fw · 머리 위 솟음 · 얼굴 높이 ÷ 폭 · 큰 면 둘(색조 · S · Y), 그리고 `marzia-front.png`의 원피스 · 두건 · 앞치마 · 잣대 색과 얼굴 높이 ÷ 폭. 2449의 시안 셋(라일락 · 올리브 · 장밋빛)의 가장 얇은 여유와 표지의 문턱을 수로. ⑥ 바이블 4절 표 · 명세에만 있는 표정 줄을 센다. ⑦ **V0**(verifier — "확인" 절) | `%TEMP%\bravi-085b\task0.md` | 일곱 답이 기록에 있다. ⑤의 표가 판 S0의 바탕이다. 시안이 붙으면 옮긴 값과 까닭(2449a). 넘을 수 없는 문턱이 있으면 그 줄을 어떻게 바꿀지 적고 멈춘다 |
| 1 | **견본 스케치와 판 S0**(0장). `docs/style/samples/085b-clients.html` — 스케치 둘(`083b-clients.html`의 손, 220×390 틀). `docs/style/tools/bake026.ps1`로 `docs/style/generated/in/085b-in-client-<lucia\|giovanna>.png`(바탕 `#D8D8D8`, 로컬). 판 S0(sonnet 준비 · sonnet 눈). 시안의 색 · 표정 줄 · 표지 문턱 · 루치아의 소매(2447)를 고친다 | 견본 하나, 로컬 `in/085b-*` 둘, `board-S0*.png` · `measure-S0.txt` | 판 S0의 굳은 확인과 눈 확인을 스케치 둘이 넘는다(몫을 쓰기 전에 여기서 닫는다) |
| 2 | **명세 · 바이블 · 프롬프트**. 명세 "계획 085b의 줄"(사람마다 바꾸는 줄 · 새 색 셋 · 표정 둘 · 판정 줄), 바이블 4절 표정 두 줄과 설명 한 줄 · "의뢰인" 문단의 둘, 8절 팔레트(새 색). 프롬프트 둘(2451) | `docs/style/STYLE_SPEC.md` · `docs/STYLE_BIBLE.md`, `docs/style/prompts/085b-lucia.txt` · `085b-giovanna.txt` | ASCII · 큰따옴표 0 · 금지 이름 0 · 2451의 없어야 할 말 0(Grep). 바꾸지 않은 블록이 `080b-ottavia-b.txt`와 글자까지 같다. F11 세 구절. `docs/style/tools/check027.ps1`의 못 찾은 수 0. 마른 실행(`run-codex.ps1 -DryRun`)의 명령에 `gpt-6.2-sol` · `high` · `read-only`, `--image` 하나 |
| 3 | **C1 커밋** — 1 · 2의 파일(생성 0 · Godot 0) | — | `git status` 깨끗 — 생성 전 조건 |
| 4 | **알림 → 생성 2장**(2446의 차례). 첫 호출 전에 사용자에게 장 수를 알리고 판 S0의 스케치 줄 한 장을 `start`로 띄운다(알림이지 물음이 아니다 — 사용자가 그 자리에서 반대하면 생성 전에 멈추고 이 계획을 고친다). 호출마다 `gen-log.md`에 먼저 적는다. 한 장이 나오면 지우기 → `cutpocket.ps1`(필요하면) → `fitclient.ps1` 450×675 → 판 S1(그 사람, 새 sonnet). 걸리면 2456(칠 옮김 → 다시 그리기, 몫 4 안). 다시 그리기 프롬프트(`-2` · `-3`)는 로컬에 쓰고 C2에 함께 넣는다. 저장소는 고치지 않는다 | 로컬 `docs/style/generated/085b-<이름>.png`, 작업 폴더의 손질본 · `measure-S1<a\|b>.txt` · `board-S1<a\|b>.png` · `gen-log.md` | 판 S1a · S1b의 판정 줄. 호출 전후 `git status` 깨끗. 쓴 장 ≤ 4 |
| 5 | **판 S-D 띄움**(2453). sonnet 에이전트가 `board-SD.html`을 만들고 메인이 `start`로 띄운다. 기다리지 않는다 | `%TEMP%\bravi-085b\board-SD.html` | 띄웠다는 기록이 `gen-log.md`에 있다 |
| 6 | **그림을 게임에**. 손질본 → `assets/art/clients/<lucia\|giovanna>.png`(판에서 본 장과 같은 해시), 원본 → `docs/style/basis/client-<이름>.png`, `basis/README.md` 두 줄, `assets/MANIFEST.md` 두 줄, `gen-log.md`를 `docs/style/GENERATION.md` "계획 085b"로(2458) | 위 파일 | 해시 대조. 기존 의뢰인 스물일곱 · `marzia-front.png`의 해시가 작업 0 ③과 같다 |
| 7 | **데이터 · 테스트**(구현자 — Sonnet, Edit로만, 다시 읽지 않기, 새 이름 Grep). 의뢰 여섯(2454의 세 줄 — 지시문에 "여섯 모두 ext_resource id `6_portrait`, `load_steps` 7 → 8, `client_portrait`는 `stage =` 줄 바로 다음(근거 표의 행), `masterpiece_*`는 `lucia.png` · `wedding_*`는 `giovanna.png`"를 못박는다), "테스트" 절의 표 | `data/commissions/chains/masterpiece_1~3.tres` · `wedding_1~3.tres`, `tests/counter_art_tests.gd` · `client_shots.gd` · `run_client_shots.ps1` | 의뢰마다 diff 세 줄. 테스트 diff가 표 · 주석 · 찍기 줄뿐. `run_client_shots.ps1`은 ASCII · BOM 없음. `scripts/` · `data/opponents/` · `data/days/` · `data/day_schedule.tres` · 노트 diff 0 |
| 8 | **V1 · V2**(verifier — "확인" 절) → **C2 커밋**(그림 둘 · `.import` 둘 · 원본 둘 · `basis/README.md` · MANIFEST · GENERATION.md · 다시 그리기 프롬프트가 있으면 그것 · 의뢰 여섯 · 테스트 셋) → **판 S5**(새 sonnet) | — | "확인" 절. 판 S5에서 걸린 것은 그림을 바꾸지 않고 HANDOFF_BOARDS로 |
| 9 | **문서 → C3 커밋 → 공용에 합침**. 아래 "커밋" 절의 C3. 합침은 메인이(`story-085b` → `stage6-content`, 084b의 꼴) | 문서 | `check027.ps1`의 못 찾은 수 0. 10장 형식의 보고. `git status` 깨끗 |

## 확인(verifier — 결정 2457)

바탕 · 결과 파일은 `C:\godot\bravi-085b-gold\`. 명령은 하나씩, 출력은 UTF-8 파일로, 판정 줄만 돌려준다.

- **V0**(작업 0 ⑦, 고치기 전 나무 `8de7bc4`):
  - ① UI 바탕 — `powershell -ExecutionPolicy Bypass -File tests\verify.ps1 -Only ui -Shots C:\godot\bravi-085b-gold\v0\shots` → `v0\shots\ui`에 151장, ui 걸음 OK(2455).
  - ② `powershell -ExecutionPolicy Bypass -File tests\run_client_shots.ps1`(`-Shots` 없이 headless)의 `RESULT:` 줄이 `CLIENT SHOTS OK 22`.
- **V1**(작업 8, C2 전):
  - ① 테스트 조각 넷 A~D, 합 **336**, 모두 `ALL PASS`. T77 · T167 · T176 · T198이 든 조각이 통과한다. T167 ②의 INFO에 `lucia` · `giovanna`가 없다. T176 INFO 두 줄(20화소 이상 덩이 0).
  - ② 가져오기 오류 0. 새 `.import` 둘에 `uid`가 있고 밉맵이 꺼져 있다.
  - ③ UI — `tests\verify.ps1 -Only ui -Shots C:\godot\bravi-085b-gold\v1\shots` 뒤 `tests\run_ui_shots.ps1 -CompareOnly -Baseline C:\godot\bravi-085b-gold\v0\shots\ui -Shots C:\godot\bravi-085b-gold\v1\shots\ui` → `COMPARE: OK (SAME 151 DIFF 0 NEW 0 GONE 0)`. DIFF면 2455의 길.
  - ④ 의뢰인 찍기 — `tests\run_client_shots.ps1`(headless) → `RESULT: OK (CLIENT SHOTS OK 24, 1280x720, …)`, `portrait,` 24줄이 모두 (80, 120) 300×450 ± 2.
  - ⑤ `tests\verify.ps1 -Only smoke,storygold,storygold100,storygold500` → smoke OK, story golden SAME 셋. `tests\run_story_walk.ps1 -Mode base -Old14 -Days 42 -NoStory -Hands calm,hurt,decline` → nostory SAME(083b V1 ⑤의 명령). 이벤트 골든 `tests\run_event_digest.ps1`(쓰지 않음 — 085 V1의 명령을 메인이 지시문에 옮긴다) → OK 52 · skipped 0.
  - verify의 `counter` 걸음 · 결투 골든 · 봇 통계 · `storylong` · `tale_walk_100`은 돌리지 않는다(2454 · 2455).
- **V2**(작업 8): `tests\run_client_shots.ps1 -Shots %TEMP%\bravi-085b\shots`로 창 한 번 — 둘의 `portrait,` 줄이 (80, 120) 300×450 ± 2. 장 둘은 판 S5의 sonnet 에이전트가 본다.

## 커밋

- C0 — 계획(메인)과 HANDOFF의 규칙 갈래 알림 줄(아래 절).
- C1 — 견본 스케치 · 명세 · 바이블 · 프롬프트 둘(생성 0 · Godot 0).
- C2 — 그림 둘(`assets/art/clients/lucia.png` · `giovanna.png` · `.import`) · 원본 둘 · `basis/README.md` · MANIFEST · GENERATION.md · 다시 그리기 프롬프트(있으면) · 의뢰 여섯 · 테스트 셋.
- C3 — 문서: `docs/DECISIONS.md` "계획 085b" 절 2445~2458(+ 덧줄), 보고서 `docs/reports/085b-masterpiece-wedding-portraits.md`, `docs/rules/commissions.md` 15행(그림 스물일곱 → 스물아홉, "085가 `masterpiece_1~3` · `wedding_1~3`을 `NO_PORTRAIT`에 넣었다가 계획 085b가 루치아 · 조반나를 더해 그림 스물아홉 — `NO_PORTRAIT`를 085b가 다시 비웠다"), `docs/story/characters-audit.md` 33 · 34행("085b **끝**") · 70행(085b 줄 끝), 로드맵 074 327 · 387행과 091 410행(085b 끝 · 086 다음), `docs/HANDOFF_BOARDS.md`(판 S-D의 줄 — 반대하면 남은 몫으로 다시, 판 S-R에 "46 · 55일차부터 루치아 · 조반나가 그림으로 선다 — 루치아가 마르치아와 갈리는가" 볼 거리 한 줄), `docs/BACKLOG.md`(새 줄이 있으면, 083b-1 · 084b-1에 "085b는 V0 바탕을 직전 나무에서 찍어 피해 감" 한 줄), `docs/PROGRESS.md` 끝, `CLAUDE.md` 9장 진행 줄("085b(의뢰인 그림 둘 — 루치아 · 조반나) 끝. 다음은 086"), `docs/HANDOFF.md`(다음은 086 — 번호가 바뀌니 `/clear`를 청한다) · `docs/HANDOFF_HISTORY.md`.

넘지 못한 사람이 있으면(2456 ④) 그 사람의 줄만 C2에서 빠지고 `NO_PORTRAIT`에 그 의뢰 셋이 남는다(C3의 수도 그만큼).

## 위험

- **R1 루치아가 마르치아로 읽힌다**(같은 길드 · 같은 판, 생성이 "여자 직공"을 두건 · 앞치마로 그리기 쉽다): → 머리띠 · 정수리 머리털 · 라일락 · 북과 실패, 없어야 할 말(`headscarf` · `apron` · `rod` · `slate` · `rust` …)과 Do not add(`a headscarf` · `a hood` · `an apron` · `a measuring rod` · `a ruler` · `a hat`), S0 · S1의 짝 줄에 `marzia-front.png`, 표지의 녹슨 갈색 · 회양목 · 생베 부류 0. 걸리면 자의 한계로 넘기지 않고 다시 그리기(2456 ③).
- **R2 걷은 소매가 넬라 · 라파엘레 · 마르치아의 표지와 겹친다**(메인의 지시로 둔 것): → 팔꿈치 아래 · 가는 팔뚝 · 라일락 소매로 갈래를 좁히고, 가르는 일은 머리 · 소품 · 대표 면이 한다. S0 눈이 섞인다고 하면 스케치에서 소매를 내린다(2447 — 0장, 2447a).
- **R3 북 · 실패가 칼 · 단검 · 막대로 읽힌다**: → 둥근 끝 · 가로로 든 짧은 북(0.5~0.9 Fw), 없어야 할 말(`spindle` · `needle` · `scissors` · `stick`), 눈 확인.
- **R4 조반나의 비단이 숄 · 앞치마 · 천 한 필로 읽힌다**: → 팔뚝에 걸쳐 늘어진 두 끝 · 위로 받친 손바닥 · 장밋빛, 표지(가로 폭 · 아래로 내려간 갈래 둘), `Change:` 줄(2456 ③).
- **R5 조반나가 수녀 · 과부로 읽힌다**(짙은 옷의 중년 여자): → 머리에 쓴 것 없음, 밝은 비단, 올리브(검정 아님), 없어야 할 말(`nun` · `veil` · `wimple` · `widow` · `black`), 눈 확인.
- **R6 생성이 색을 옮긴다**(083b 2381a — 약 9°): → 목표 여유 30° 또는 Y 0.10, 꼴이 통과하면 칠 옮김(2456 ② — 0장)이 먼저. 가장 얇은 여유는 루치아 ↔ 코르넬리아(Y 0.10)와 조반나 ↔ 클라라(Y 0.11)다.
- **R7 닫힌 틈(d2)**: 루치아의 두 팔과 몸 사이 · 북을 쥔 손, 조반나의 비단과 몸 · 팔뚝 사이 → `cutpocket.ps1`, T176.
- **R8 몫 4가 모자란다**: 둘에 다시 그리기 둘뿐 → 칠 옮김 · 자의 한계로 몫을 아끼고(R1의 줄만 빼고), 넘지 못한 사람은 `NO_PORTRAIT`에 남기고 088b로(2456 ④).
- **R9 UI 장이 바탕과 다르다**(083b-1 · 084b-1의 누출): → V0이 같은 나무 · 같은 날에 바탕을 새로 찍는다. 그래도 DIFF면 2455(세 상자 안이면 받아들임).
- **R10 다른 세션과 겹친다**: 아래 절. 규칙 갈래의 R06이 이 의뢰 여섯을 고치면 합칠 때 `load_steps`를 ext_resource 수로 다시 센다.

## 규칙 갈래에 알릴 파일(작업 0 ② — HANDOFF의 알림 줄로, C0와 함께)

규칙 갈래(R05c 끝 → R06 → R07, 작업 트리 `C:\godot\bravi-r02b`)가 같은 파일을 고치면 합칠 때 겹친다. 이 계획이 고치는 공용 파일:
- 데이터: `data/commissions/chains/masterpiece_1~3.tres` · `wedding_1~3.tres` — 세 줄씩(`load_steps` 7 → 8 · ext_resource `6_portrait` · `client_portrait`). R06이 이 의뢰의 사연 · 조건 · ext_resource를 고치면 합칠 때 `load_steps`를 다시 세고, 새 ext_resource id가 `6_portrait`와 겹치지 않게 한다. `wedding_1`은 무장 해제(R04 `DISARM`) 판이라 규칙 갈래가 무장 해제의 칸을 고치면 이 파일에서 만난다.
- 테스트: `tests/counter_art_tests.gd`(`PORTRAITS` · `NO_PORTRAIT` · `NEW_THREE`), `tests/client_shots.gd` · `tests/run_client_shots.ps1`(찍기 24).
- 그림 · 기록: `assets/art/clients/lucia.png` · `giovanna.png`, `assets/MANIFEST.md`, `docs/style/`(명세 · GENERATION · prompts · samples · basis), `docs/STYLE_BIBLE.md` 4 · 8절.
- 문서: `docs/rules/commissions.md` 15행.
- 0줄: `scripts/` · `data/opponents/` · `data/days/` · `data/day_schedule.tres` · `tests/duel_stats.gd` · 골든 · UI 장 — 규칙 갈래의 판정 변경 · 바탕과 겹치지 않는다.

## 되돌리기

- 쉽다. 한 사람을 빼면 2445의 되돌리기. 둘을 다 빼면 C2를 되돌리고 `NO_PORTRAIT`에 여섯이 돌아온다.
- 루치아의 소매를 내리는 것(2447)은 스케치 한 장 — 생성 전이면 0장, 생성 뒤면 다시 그리기 한 장.

## 넘기는 것

- **086**(새 상대 N4 우고): 다음 계획 — 번호가 바뀌니 `/clear` 뒤.
- **088b**(의뢰인 그림 베네데토 · 타데오): 이 계획이 넘지 못한 사람이 있으면 그 사람도(2456 ④). 이 계획의 색 표(작업 0 ⑤ + 새 셋)를 바탕으로 쓴다 — 큰 면의 빈 자리가 라일락(268°) · 짙은 올리브(97°) · 연한 장밋빛(7° · Y 0.73)으로 더 좁아졌다.
- **097**(루치아 · 조반나의 S1 막간): 글이 그들을 그릴 때 그림의 꼴을 따른다 — 루치아는 좁은 크림 머리띠 · 걷은 소매 · 북과 실패(두건 · 앞치마 아님), 조반나는 머리에 쓴 것 없이 쪽진 머리 · 올리브 드레스 · 장밋빛 비단.
- **판 S-R**(085 손맛): 46일차부터 루치아, 55일차부터 조반나가 그림으로 선다 — "루치아가 시험관 마르치아와 한눈에 갈리는가"를 볼 거리에 한 줄(HANDOFF_BOARDS).

## 사용자 결정 필요

- **꼭 정할 것 없음**(위임 묶음 — 결정 2445~2458은 메인이 대신 고름 · 임시).
- **알림(묻지 않음)**: 생성 2장(사람마다 1), 몫 4(다시 그리기 2), `gpt-6.2-sol` · `high`. 첫 호출 전에 판 S0의 스케치 줄 한 장을 띄운다 — 그 자리에서 반대하면 생성 전에 멈추고 이 계획을 고친다.
- **띄움(막지 않음)**: 판 S-D(넣기 전 두 그림). 반대하면 남은 몫으로 그 사람만 다시(덧커밋), 몫이 없으면 BACKLOG.
- 메인이 대신 고른 것(보고서 4번에 적는다): 후보 없이 한 장씩(2446 · 2453), 루치아의 꼴 — 좁은 크림 머리띠 · 정수리 머리털 · 라일락 · 북과 실패 · 앞치마 없음, 걷은 소매는 지시대로 두되 S0이 섞인다고 하면 내림(2447), 조반나의 꼴 — 쓰개 없는 쪽진 머리 · 짙은 올리브 · 팔뚝에 걸친 장밋빛 비단(2448 · 2449), 표정 다짐 · 당부(2450), UI 바탕을 직전 나무에서 새로(2455).
