# 계획 083b: 의뢰인 그림 둘 — 장학생 페루초 · 도제 우두머리 산드로

- 버전: v1 (2026-12-07)
- 개발 단계: CLAUDE.md 9장 — 진행 중 ① 메인 스토리의 늘리기 묶음(로드맵 `docs/plans/074-story-expansion-roadmap.md` 326 · 390행, `docs/plans/091-long-run-roadmap.md` 410행의 083b 줄). 단계를 넘지 않는다. 메인이 위임받아 대신 고르는 묶음이고(`docs/DECISIONS.md` "메인이 대신 고름"), 이 계획의 결정은 모두 **메인이 대신 고름 · 임시**다. 사용자에게 묻는 판은 없다.
- 번호: 결정 **2377~2390**(2362~2376은 083까지 — 작업 0이 두 나무에서 2377 이후 Grep 0을 다시 본다). **새 테스트 ID 없음** — T77 · T167 ③의 표와 의뢰인 찍기 수만 고친다.
- 작업 트리: `C:\godot\bravi`, 가지 `stage6-content`(머리 `06940eb` — 083이 커밋한 자리). 차례표 이름 `story-083b`. 작업 폴더 `%TEMP%\bravi-083b\`. UI 바탕 `C:\godot\bravi-083-gold\v1c\shots\ui`(150장).
- 시작 수: tests 333(조각 넷 A~D), UI 150, `CLIENT SHOTS OK 20`, 이벤트 골든 48, 실제 일정 골든 넷, `scripts/` 0줄.

## 근거

- 083 결정 2376(계획 `docs/plans/083-appeal-and-town-gown.md` 246행): 083b = 페루초(의뢰인 — `town_gown_2`) · 산드로(`town_gown_1` · `3` · `4`), 080b의 꼴, **장 2 · 몫 4**(로드맵 2173 — 사람마다 장 1 · 몫 2). 산드로는 38 · 49 · 54일차, 페루초 의뢰인은 43일차에 선다(083 172~175행, 실제 일정 골든 `story_walk_100` 38 · 43 · 49 · 54행).
- 꼴의 본: 계획 080b(`docs/plans/080b-client-portraits.md` v2)와 보고서(`docs/reports/080b-client-portraits.md` — 10장 모두 첫 시도, 다시 그리기 0, 판 S1의 눈 판정을 준비 에이전트가 함께 함, 걸림은 "자의 한계"로 메인이 넘김 2314a).
  - 같은 사람(상대이면서 의뢰인)의 길: 080b 2304 — 넣는 그림 둘(허리 위 스케치 · 올린 전신), `Subject:`는 상대 전신의 줄에서 칼을 빼고 `the same man as in the second referenced image, shown from the waist up as a customer at a counter.` · `He holds no sword.`를 더함, 큰 면의 잰 색이 올린 전신과 채널 차 12 안, **색은 지키고 실루엣으로 가른다**. 본보기 `docs/style/prompts/080b-lorenzo-a.txt`(넣은 그림).
  - 새 얼굴의 길: 080b 2305 — 넣는 그림은 그 사람의 스케치 하나, 본보기 `docs/style/prompts/080b-pippo-b.txt`(넣은 그림 — 블록은 `067-A1a-client-adele.txt`와 같다).
- 페루초의 몸(082b v2 — 명세 `docs/style/STYLE_SPEC.md` 1831~1850행, 바이블 4절 138 · 144행, 8절 313행): 기운 납작한 학생 모자(보는 쪽 오른쪽으로 기움, 모자 아래 이마가 보임) · **어깨에 걸친** 앞이 열린 먹밤색 가운 `#7C6B60`과 빈 겉소매(앞에서는 좁은 앞자락 둘, 겉소매는 곧게 늘어진 평평한 판) · 안의 바랜 황토 윗옷 `#BFA275`(몸 폭의 절반 넘게) · 흰 접은 깃 · 좁은 허리띠와 짧은 사슬의 작은 벽돌색 책 `#A5533F` · 긴 얼굴 · 수염 없음 · 짧은 짙은 머리. 표정 외움(수평 막대 + 미간 세로 주름 / 점 / 조금 연 세로 네모 입). v1(여민 가운)은 사용자가 물렸다 — "걸친"은 되고 "여민 · 입은"은 안 된다. 모자 벗은 머리는 그리지 않았다. 올린 전신 `docs/style/basis/ferruccio-front.png`, 원문 `prompts/082b-F2a-ferruccio-front.txt`, 그의 줄의 없어야 할 말은 명세 1850행.
- 산드로(노트 `docs/story/characters.md` 474~486행): 방앗간 마을에서 페루초와 장학 시험을 같이 보고 떨어져 길드에 든 도제 우두머리. 도제는 길드 규칙상 칼을 못 찬다(`town_gown_1` 사연). 장점이 곧 약점은 앞장서는 의리("우리 애들"). 말씨는 하십시오체, 짧은 문장.
- 결정 2362: 길드는 상인 · 장인 길드이고 결투를 열거나 시키지 않는다 — 그림의 소품이 결투사 길드로 읽히면 안 된다.
- 테스트에서 읽은 사실: `tests/counter_art_tests.gd` 9~39행 `PORTRAITS`, 41행 `NO_PORTRAIT = ["town_gown_1.tres" … "town_gown_4.tres"]`(끝 주석 "083 결정 2372 — 083b가 그리면 뺀다"), 40행 주석 "(080b가 다시 비웠다)", 42~43행 `NEW_THREE`(열다섯). `tests/stage6_tests.gd` 329행 주석은 일반 문장이라 고치지 않는다. `tests/client_shots.gd` 10~29행(스물), `tests/run_client_shots.ps1` 6행 머리 주석 · 27행 `$count = 20`. `tests/ui_shots.gd`에 `town_gown`이 없다(Grep 0) — UI 장은 이 계획의 의뢰를 카운터 · 정산에 세우지 않는다. `docs/story/characters.md`는 T422~T425가 읽지만 이 계획은 노트를 고치지 않는다(산드로 · 페루초 노트에 "그림" 표시가 없다). `characters-audit.md`는 테스트가 읽지 않는다(Grep 0) — 64행은 C3에서 고친다.
- 데이터에서 읽은 사실: `data/commissions/chains/town_gown_1~4.tres` 넷 모두 `load_steps=7`, ext_resource id `1_commission` · `2_condition` · `3_*` · `4_opponent` · `5_stage`, `client_portrait` 없음. `client_name`은 `town_gown_1` · `3` · `4`가 "도제 우두머리 산드로", `town_gown_2`가 "장학생 페루초"로 글자까지 같다. 게임에서 그림을 읽는 곳은 `scripts/commission/counter.gd` 166 · 176 · 179행, `scripts/economy/day_state.gd` 164행, `settlement.gd` 83행 — 코드는 고치지 않는다.

## 목표와 범위

**확인할 결과**:

1. 38 · 43 · 49 · 54일차의 카운터 · 정산에 색 도형으로 서던 ⑧의 의뢰 넷이 제 사람의 그림으로 선다. `NO_PORTRAIT`가 다시 빈다(그림 빠짐 0).
2. 의뢰인 페루초가 결투의 페루초와 같은 사람으로 읽힌다 — 학생 모자를 쓰고, 가운을 **걸쳤고**(앞이 열려 황토 윗옷이 보이고 빈 겉소매가 늘어진다), 칼은 없다.
3. 산드로가 스물다섯 의뢰인 · 페루초와 나란히 놓아 한눈에 갈리고, 장인 쪽 사람으로 읽힌다(결투사 길드 · 무기의 표지가 없다 — 2362).
4. 판정 · 일정 · 상대 · `scripts/` 0줄. tests 333 그대로, UI 150장 모두 같음, 이벤트 골든 48 · 실제 일정 골든 넷 SAME, 의뢰인 찍기 20 → 22.

**범위 밖**: 사연 · 한마디 · 의뢰의 다른 칸, 노트 · 인물 표, 088b의 넷, 페루초의 모자 벗은 머리, 상대 그림(`assets/art/opponents/ferruccio/` · `data/opponents/ferruccio_art.tres`)의 고침.

## 의뢰 → 그림 표(결정 2377)

| 의뢰 파일 | `client_name` | 처음 서는 날(늘 해냄) | 상대 | 그림 파일 |
|---|---|---|---|---|
| `chains/town_gown_1.tres` · `town_gown_3.tres` · `town_gown_4.tres` | 도제 우두머리 산드로 | 38 · 49 · 54 | 페루초(12) · 페루초(12) · 아고스티노(05) | `sandro.png` |
| `chains/town_gown_2.tres` | 장학생 페루초 | 43 | 로렌초(03) | `ferruccio.png` — 상대 12와 같은 사람 |

## 인물의 꼴 — 스케치가 정하는 시안(결정 2379 · 2380)

사람마다 **한 장**이다(후보 a · b 없음 — 2378). 아래는 시안이고 판 S0에서 메인이 스물다섯 의뢰인과 나란히 놓고 고친다.

| 사람 | 실루엣 · 몸 · 옷 | 소품 · 몸짓 | 표정(새 줄 시안 — 2382) | 가까운 짝과 가르는 것 |
|---|---|---|---|---|
| **페루초**(장학생 — 상대 12) | 올린 전신 그대로의 사람: 스물 남짓의 마른 몸, 긴 얼굴, 수염 없음, 짧은 짙은 머리, 기운 납작한 학생 모자(늘 씀). 앞이 열린 먹밤색 가운을 어깨에 걸쳤고 빈 겉소매가 앞자락 곁에 곧게 늘어진다. 안은 황토 윗옷 · 흰 접은 깃 · 좁은 허리띠 | 두 팔이 가운의 열린 앞에서 황토 소매로 나와, 허리띠 사슬에 달린 작은 벽돌색 책을 닫은 채 두 손으로 허리 앞에 쥔다(학칙을 읊으러 온 학생). 칼 없음 | **조심** — 안쪽 끝이 조금 들린 곧은 막대 둘과 미간의 짧은 세로 주름 선 하나 / 눈 자리의 아래쪽에 붙은 점 둘(내리깐 눈) / 조금 연 작은 세로 네모(안은 선 색 — 외움과 같은 입, 같은 사람의 표지) | 상대 페루초(외움 · 칼 · 다른 손은 등 뒤)와 표정 · 칼 없음 · 손으로만 다르다. 니노(이끼빛 저고리 · 반망토 · 깃펜) · 라파엘레(쪽빛 팔뚝 · 앞치마) · 에밀리오 · 토마소 · 아고스티노와 학생 모자 · 열린 앞자락 · 빈 겉소매 · 책으로 |
| **산드로**(도제 우두머리) | 스물 남짓이나 일로 굳은 몸: 페루초보다 어깨가 넓고 목이 굵은 다부진 남자, 넓은 네모 얼굴, 수염 없음, 짧게 친 짙은 머리, 모자 없음(맨머리). 엉덩이까지 오는 소매 긴 무늬 없는 작업 웃옷(대표 면)과 넓은 가죽 허리띠 | 무늬 없는 나무 곱자(L자 직각자) 하나를 한 손에 쥐어 긴 팔을 어깨 곁에 곧게 세우고 짧은 팔은 몸 바깥쪽으로(양 끝이 틀 안, 얼굴 상자 밖). 다른 손은 엄지를 허리띠에 건다(앞장서는 사람) | **뚝심** — 미간이 좁아 거의 이어진 두툼한 수평의 곧은 막대 둘 / 점 둘과 각 점의 바깥 아래에 짧은 눈가 주름 선 하나 / 두 눈 사이만큼 넓은 다문 곧은 선 | 페루초와 맨머리 · 넓은 어깨 · 곱자 · 색으로. 브루노(대머리 · 콧수염 · 조끼) · 토마소(기운 셔츠 · 쥔 모자) · 굴리엘모 · 마테오(놋쇠 방패 배지) · 넬라(걷은 소매 · 방망이)와 머리 · 소품 · 대표 면으로 |

- 얼굴이 가려지지 않는다(G8): 책 · 곱자 · 손은 얼굴 상자 밖.
- 칼 · 칼집 · 피 · 상처 · 글자는 그리지 않는다. 산드로에게 배지 · 문장 · 띠 · 장갑 · 갑옷을 두지 않는다(2362 — 마테오 · 안셀모의 놋쇠 방패 배지와도 겹치지 않게). 페루초의 책은 닫혀 있다(글자 없음).

## 설계 결정

모두 **메인이 대신 고름 · 임시**다. 실행 중에 정한 값(잰 색 · 표정 줄 · 문턱 · 쓴 장)은 그 결정의 덧줄(`2381a` 꼴)로 DECISIONS에 적는다.

2377. **범위 — 둘, 의뢰 넷**: 위 표. 같은 사람의 의뢰는 같은 그림(T167 ①). 페루초의 의뢰인 그림은 `assets/art/clients/ferruccio.png`에 따로 두고 상대의 조각은 건드리지 않는다(080b 브루노 · 로렌초의 꼴). 되돌리기: 쉽다 — 한 사람을 빼면 그 그림 · `.import` · MANIFEST 한 줄, 그 의뢰의 세 줄, `PORTRAITS` 줄을 `NO_PORTRAIT`로, `NEW_THREE` · 찍기 한 줄.

2378. **몫과 차례**: 그림 **2장**(사람마다 하나) + 다시 그리기 **2** = **몫 4**(2376 그대로).
- 후보 a · b를 두지 않는다 — 몫이 사람마다 장 1이고, 위임 묶음이라 사용자 고름 판이 없다(2385). 고르는 몫이 없으니 스케치 판 S0에서 메인이 한 꼴로 닫는다.
- 다시 그리기는 두 장을 사람과 상관없이 쓴다(한 사람에 둘까지). 쓰는 때는 하나: 판 S1에서 그 장이 굳은 확인에 걸렸고 눈 에이전트가 "자의 한계"가 아니라고 할 때(2388). 페루초의 "걸친"이 무너지면(앞이 여며짐 · 소매에 팔이 듦) 자의 한계로 넘기지 않는다.
- 생성 차례는 게임에서 먼저 서는 사람부터: 산드로(38) → 페루초(43).
- 돌리기 전에 메인이 사용자에게 알린다(묻지 않음): "2장(사람마다 1), 몫 4(다시 그리기 2), 모델 `gpt-6.2-sol` · 추론 `high`"와 판 S0의 스케치 줄 한 장(`start`로 띄우기만). 호출마다 이번 · 쓴 장 · 남은 몫을 `%TEMP%\bravi-083b\gen-log.md`에 먼저 적고 한 줄로 알린다. 저장소의 `docs/style/GENERATION.md`로는 생성이 다 끝난 뒤(C2)에 옮긴다.
- 막힌 호출은 장으로 세지 않는다. 같은 프롬프트로 한 번 더, 또 막히면 그 사람을 멈추고 2388의 마지막 줄.

2379. **페루초 — 같은 사람(두 장 길)**:
- 넣는 그림 둘: 첫째 허리 위 스케치 `docs/style/generated/in/083b-in-client-ferruccio.png`(구도), 둘째 올린 전신 `docs/style/basis/ferruccio-front.png`(같은 사람 — 인물과 화풍). 지시 블록 · 구도의 첫째 · 둘째 항목 · 화풍의 머리 줄은 `080b-lorenzo-a.txt` 그대로.
- `Subject:`는 082b F2a의 `Subject:`(명세 1837행)에서 `swordsman`과 `He holds a rapier.`를 빼고, 하의 문장(`Slim fitted grey-blue hose, both feet placed neatly together, low very dark shoes.`)을 뺀다(허리 위라 다리가 없다 — 080b와 다른 점). 그리고 `the same man as in the second referenced image, shown from the waist up as a customer at a counter.` · `He holds no sword.` · 손의 문장을 더한다. 모자 · 열린 가운 · 빈 겉소매 · 황토 윗옷 · 깃 · 허리띠 · 책의 문장은 글자까지 그대로 둔다(v1의 버림을 다시 밟지 않는다).
- 색 첫째 줄은 082b의 줄에서 칼날 · 날밑(`pale warm grey CFC8BA for the rapier blade and guard`)과 양말(`grey-blue 8E9AA8 …`)을 뺀다. 표정 문장만 새 줄(2382)로 바꾼다.
- **색은 지킨다**(080b 2304의 까닭 — 결투와 카운터의 색이 다르면 "같은 사람"이 깨진다). 황토 윗옷 `#BFA275`(색조 37° · Y 0.65)는 토마소 · 아고스티노의 대표 면(40° · Y 0.66~0.68 — 작업 0 ⑤가 다시 잰다)과 거의 같다. 학생 모자 · 열린 앞자락 · 빈 겉소매 · 책의 실루엣으로 가르고 잰 차를 판 S-D와 DECISIONS 덧줄에 적는다. 가운 `#7C6B60`(24° · Y 0.43)과 에밀리오(32° · Y 0.45)도 같은 길.
- 굳은 확인의 **같은 사람**: 황토 윗옷 · 가운 · 모자의 잰 색이 올린 전신의 같은 면과 채널 차 12 안 + 아래 "판"의 표지. 눈 확인은 판 S1b에서 올린 전신과 나란히.

2380. **산드로 — 새 얼굴(한 장 길)**: 위 "인물의 꼴" 표. 본보기 `080b-pippo-b.txt`의 차례 · 블록 그대로, 바꾸는 줄(`Subject:` · 구도 둘째 · 셋째(곱자의 양 끝이 틀 안) · 둘째 항목 끝의 표정 문장 · 셋째 항목의 디테일 · 다섯째 항목의 칠 · 일곱째 Do not add · 색 첫째 줄)만. 버린 길:
- 망치 · 메 · 끌 · 도끼를 든다 — 칼을 못 차는 사람이 무기처럼 읽히는 연장을 들면 2362와 사연("칼을 못 찹니다")에 어긋난다.
- 길드 배지 · 문장 · 어깨띠 — 결투사 길드 · 마테오 · 안셀모의 놋쇠 방패 배지와 섞인다.
- 밀가루 자루를 멘다 — 방앗간 마을은 그가 떠난 곳이고(노트), 둥근 자루 덩이가 피포 · 굴리엘모의 둥근 실루엣과 겹친다.
- 걷은 소매 · 맨 팔뚝 — 넬라 · 라파엘레의 표지와 겹친다.
- 모자 · 머릿수건 — 페루초의 학생 모자와 머리 위 덩이가 겹쳐 둘이 같은 판에 설 때 갈리지 않는다.
- 곱자는 장인 쪽(수레 · 목공)의 연장이다. 그의 길드가 무슨 길드인지는 노트 · 글에 더하지 않는다(그림의 소품만 — 되돌리기 쉽다).

2381. **색**:
- 페루초: 상대의 `--fe-*` 그대로(2379). 새 색 0.
- 산드로의 대표 면(작업 웃옷) 시안: 바랜 세이지 청록 `#658C7C` 언저리 — 색조 155° · S 28% · Y 0.51(바이블 8절의 Y 식). 니노 `#466449`(126° · Y 0.36)와 29° · Y 0.15, 아델레 `#3B585A`(184° · Y 0.32)와 29° · Y 0.19, 클라라 · 로렌초 올리브(80°)와 75°. 넬라 · 실비오 · 마테오의 대표 면은 작업 0 ⑤가 잰다.
- 규칙(034 348 · 080b 2307): 스물다섯 + 페루초의 큰 면 둘과 색조 차 ≥ 20° 또는 Y 차 ≥ 0.08, S ≤ 40%, Y ≥ 0.30, 신호 구역(S ≥ 55% · V ≥ 85%) 밖. 목표는 30° 또는 Y 0.10(생성이 색조를 몇 도 옮긴다). 시안이 붙으면 판 S0 전에 옮기고 까닭을 덧줄에 적는다(080b 2307a의 길).
- 허리띠 · 곱자 · 머리는 있는 팔레트에서(명세 "계획 083b의 줄"에 이름을 적는다). 새 색은 명세 팔레트에 먼저, 바이블 8절에 옮긴다(결정 195).

2382. **표정 새 줄 둘**(시안은 위 표 — 조심 · 뚝심):
- 바이블 4절 표의 지금 줄(작업 0 ⑥이 센다 — 108~138행, 어림 29줄)과 명세에만 있는 줄, 그리고 새 둘끼리 **눈썹 · 눈 · 입 가운데 둘 이상이 다르다**(067 1710). 가까운 줄: 조심 ↔ 외움(눈썹 기울기 · 눈) · 멋쩍음(눈썹의 주름 · 입) · 근심(셋 다) · 하소연(눈썹의 주름 · 눈 · 입), 뚝심 ↔ 근엄(눈 · 입) · 자부(눈 · 입) · 가늠(눈 · 입) · 경계(눈썹 · 눈).
- 눈썹이 V자가 아니다(안쪽 끝이 내려가지 않는다 — 뚝심의 막대는 수평). 화남은 쓰지 않는다.
- 페루초는 입(조금 연 세로 네모)과 미간 주름을 상대와 같게 두어 같은 사람의 표지로 쓴다(080b 로렌초의 눈과 같은 길). 그는 학칙 십칠 조를 읊으러 온 사람이라 입이 열려 있다(`town_gown_2` 사연).
- 판 S0에서 메인이 표와 나란히 놓고 고친다. 명세 표정 표에 먼저, 바이블 4절 표에 옮긴다(C1).

2383. **프롬프트**:
- 파일 둘: `docs/style/prompts/083b-sandro.txt`(한 장 길) · `083b-ferruccio.txt`(두 장 길). 다시 그리기는 `-2` · `-3`(직전 그림을 넣는 `Change:` 한 줄 — 067 1715의 길). 모두 영어 · ASCII · 큰따옴표 없음, F11의 세 구절, 게임 · 작가 이름 없음. `Subject:`에 사연(결투 · 장학금 · 시험 · 다툼 · 길드 규칙)을 쓰지 않는다(034 막힘).
- **없어야 할 말**(바꾸는 줄에서 Grep — 막는 구절 `No …` · `holds no sword` · Do not add 목록 안은 세지 않는다):
  - 둘 다: 080b의 의뢰인 목록(명세 1936행 — `blood` · `wound` · `scar` · `injur` · `maim` · `cripple` · `bandage` · `kill` · `death` · `fight` · `battle` · `duel` · `angry` · `teeth` · `curly` · `curled` · `ringlet` · `puffy` · `ruffle` · `frill` · `blush` · `sweat` · `tear` · `sword` · `weapon` · `dagger` · `knife` · `rapier` · `halberd` · `smuggl` · `soldier` · `bruise` · `cold`)에 `guild` · `badge` · `emblem` · `crest` · `insignia` · `fencing` · `scabbard` · `sheath` · `hammer` · `mallet` · `axe` · `chisel`(2362 · 2380)을 더한다.
  - 페루초는 여기에 082b의 그의 목록(명세 1850행 — `gown` · `robe` · `cloak` · `cape` · `draped` · `mortarboard` · `beret` · `shawl` · `mantle` · `long coat` · `sleeveless` · `vest` · `glove` 등 전부)을 더한다. `worn open and loose over his shoulders` · `without his arms in its sleeves`는 082b 그대로 쓴다.
- 명세에 "계획 083b의 줄" 절(사람마다 바꾸는 줄 · 산드로의 새 색 · 표정 둘 · 판정 줄)을 더하고, 바이블 13.3 표의 "의뢰인" 줄은 그대로 쓴다(새 블록 없음).

2384. **판(굳은 확인과 눈 확인)**: 아래 "판" 절. 스물다섯에 견주는 문턱은 작업 0 ⑤가 잰 뒤 스케치 단계(0장)에서 맞추고, 맞출 수 없으면 그 줄을 어떻게 바꿀지 적고 멈춘다(054 871의 길).
- 재기는 `docs/style/tools/clientmeasure.ps1`(표에 없는 사람은 `-Pal`), 손질은 `cutpocket.ps1`(닫힌 틈 — 페루초의 앞자락 · 빈 겉소매 · 팔 사이, 산드로의 곱자와 몸 사이) · `fitclient.ps1`(450×675). 모든 의뢰인 자는 450×675 손질본에서 잰다.
- 그림 준비(지우기 · 손질 · 재기 · 판 합성)는 `sonnet` 하위 에이전트가 하고 **판 하나마다 새로** 부른다. 재기 출력은 `%TEMP%\bravi-083b\measure-<판>.txt`로 돌려 판정 줄만 받는다. 판 S1의 눈 판정은 그 판의 준비 에이전트가 판 장 한 장을 보고 함께 해도 된다(080b 보고서 3번의 꼴).
- **메인은 장을 Read하지 않는다.** 사용자에게 보일 장은 `start`로 띄운다.

2385. **고름 — 사용자 판 없음**: 사람마다 한 장이고 위임 묶음이라 메인이 판 S1의 판정으로 넣는다. 판 S-D(아래)는 **띄우기만 하고 막지 않는다**. 사용자가 반대하면 남은 몫 안에서 다시 그리기(같은 계획 — C2 뒤면 그 그림 파일 하나 · MANIFEST의 sha256 · 원본 줄만 바꾸는 덧커밋), 몫이 없으면 BACKLOG에 한 줄. 버린 길: 080b처럼 후보 둘과 막는 판 S-P — 몫 4로는 사람마다 후보 둘을 그리면 다시 그리기가 0이 되고, 위임 묶음의 "묻지 않는다"와 어긋난다.

2386. **데이터 · 테스트**(아래 "테스트" 절):
- 의뢰 넷마다 세 줄 — `load_steps` 7 → 8, `[ext_resource type="Texture2D" path="res://assets/art/clients/<sandro|ferruccio>.png" id="6_portrait"]`, `[resource]`의 `stage` 다음에 `client_portrait = ExtResource("6_portrait")`. 다른 칸 0줄.
- 새 테스트 ID 없음, 합 **333 그대로**. T77 · T167 ③의 표와 주석, 의뢰인 찍기 20 → 22.
- **판정 · 뇌 · 채점 · 일정 · 상대 파일(`data/opponents/`) · 날 파일 · `scripts/` · `tests/duel_stats.gd` · 노트 0줄** — 봇 판 · 결투 기록 골든은 돌리지 않는다(메인이 diff로 본다).

2387. **UI 장 · 찍기 · 골든의 기대**:
- UI 150장은 모두 바탕과 같다(`same`) — `ui_shots.gd`에 이 계획의 의뢰를 세우는 장이 없다. DIFF가 한 장이라도 나면 멈추고 새 `sonnet` 에이전트가 바탕과 그 장을 견줘 판정 줄을 준다. 그 장이 `town_gown_*`을 카운터 · 정산에 세운 것이면 받아들이고 장 이름을 2387a에 적는다. 아니면 멈춘다.
- 그림이 실제로 서는 장은 **의뢰인 찍기 둘**(새): `counter-sandro`(`chains/town_gown_1.tres`) · `counter-ferruccio`(`chains/town_gown_2.tres`). `CLIENT SHOTS OK 22`, 둘의 `portrait,` 상자가 (80, 120) 300×450 ± 2. 그리고 T77이 의뢰 넷을 카운터 · 정산에 세워 본다(창 없음).
- 이벤트 골든 48 · `OLD14` 42일 골든 · nostory · 실제 일정 골든 넷은 바이트 같음(그림은 걷기 · 기록에 닿지 않는다). 다르면 멈춘다. 골든은 쓰지 않고 견주기만 한다.

2388. **걸리면**:
- 굳은 확인에 걸린 줄을 눈 에이전트가 "자의 한계"(067 보고서 3번 · 080b 2314a의 꼴)라 하면 메인이 넘기고 판 S-D와 덧줄에 적는다.
- 아니면 다시 그리기(2378 — 직전 그림과 `Change:` 한 줄). 페루초가 여며지면 `Change:`는 082b의 "open … without his arms in its sleeves" 문장을 되풀이하고 첫째 그림(스케치)을 그대로 둔다. 산드로의 화풍이 어긋나면 `basis/client-vittorio.png`를 둘째 그림으로 더한다.
- 몫 안에서 넘지 못한 사람은 그림을 두지 않는다 — 그 의뢰는 `NO_PORTRAIT`에 남고(색 도형), BACKLOG에 한 줄, 088b가 받는다. 다른 사람은 그대로 넣는다. 다른 계획의 몫을 당겨 쓰지 않는다.

2389. **확인을 나눈다**:
- Godot를 돌리는 확인은 모두 verifier다. 메인이 먼저 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi\tests\wait_turn.ps1 -Name story-083b -MaxWaitSec 0`을 백그라운드로 걸어 "TURN"을 받은 뒤 같은 이름을 넘기고, 끝나면(실패해도) `-Release`. `sleep` 폴링 없음. verifier는 `C:\godot\bravi`에서 돌리고 출력을 UTF-8 파일로 받아 판정 줄만 돌려준다. tests는 조각 넷을 전경으로.
- 의뢰인 찍기는 `tests\run_client_shots.ps1`을 verifier가 **직접** 돌린다(verify의 `counter` 걸음은 결투의 부위 반격 찍기라 돌리지 않는다 — 080b v2 T1).
- Codex 호출은 차례표를 거치지 않는다. **생성이 도는 동안 저장소를 고치지 않는다** — 호출 전후 `git status`가 깨끗해야 한다(감싸개가 `git-before.txt` · `git-after.txt`를 남긴다). 그래서 넣기 · 데이터 · 테스트(작업 6 · 7)는 모든 생성과 다시 그리기가 끝난 뒤다.

2390. **애셋 기록**: `assets/MANIFEST.md` 의뢰인 절에 두 줄(파일 · 쓰는 의뢰 · 450×675 · `generated` · 원본 `docs/style/basis/client-<이름>.png` · 프롬프트 · thread · 손질 · sha256 · 굳은 확인의 PASS/넘긴 줄 · 밉맵 끔). 원본 둘을 `docs/style/basis/`에 올리고 `basis/README.md`에 한 줄씩("메인이 대신 고름 — 083b"). `docs/style/GENERATION.md`에 "계획 083b" 절(몫 · 호출 · 재기 · 배운 것 — `gen-log.md`에서 옮김). 바이블 4절 "의뢰인" 문단 끝에 둘의 한 줄, 쓸 만한 배운 것이 있으면 13.8에 한 줄.

## 판

작업 폴더 `%TEMP%\bravi-083b\`. 판의 장은 sonnet 에이전트가 만들고, 메인은 판정 줄만 받는다.

| 판 | 무엇을 나란히 | 굳은 확인(수) | 눈 확인(새 sonnet 에이전트) |
|---|---|---|---|
| **S0** 스케치(0장) | ① 스케치 둘을 카운터 방 합성(의뢰인 자리 (80, 120) 300×450)에 스물다섯 의뢰인과 한 줄로. ② 한 색 실루엣 줄. ③ 짝 줄 — 페루초 스케치 · `ferruccio-front.png` · 니노 · 라파엘레 · 에밀리오 · 토마소 · 아고스티노 / 산드로 스케치 · 페루초 스케치 · 브루노 · 토마소 · 굴리엘모 · 마테오 · 넬라. ④ 표정 둘과 바이블 표 | 054의 ⓐ 얼굴 높이(클라라 · 비토리오 평균 ±15%) · ⓒ 틀(위 4줄 · 위쪽 450행 좌우 4열 불투명 0) · ⓓ 구멍 0 · ⓔ 얼굴 상자 안 소품 0 · 대표 면(2381) · 표정의 둘 이상 다름(2382) · 사람마다의 표지(아래) | 둘이 스물다섯과 섞이지 않는다. 페루초 스케치가 전신과 같은 사람이고 가운이 걸쳐져 있다. 산드로가 장인 쪽 사람이지 결투사 · 병사가 아니다 |
| **S1a** 산드로 · **S1b** 페루초(생성 뒤, 사람마다) | 생성 원본 · 지운 장 · 450 손질본 · 카운터 합성, 그 사람의 짝 줄(S0 ③), 페루초는 올린 전신 | 034 작업 4(H3 · H4 · H5 · K1 · K2′ · K3′ · K5 · K6 · G8) + S0의 줄을 잰 색으로 + d2 20화소 이상 덩이 0(필요하면 `cutpocket.ps1`) + 사람마다의 표지 + 페루초는 **같은 사람**(2379) | 산드로: 앞장서는 다부진 도제 우두머리, 곱자가 연장으로 읽힌다(무기 · 배지 없음 — 2362). 페루초: 결투의 그 학생이 칼 없이 청하러 온 얼굴, 가운이 **걸쳐져** 있다("여민 · 입은"으로 읽히면 걸림). 둘 다 칼 · 피 · 글자 없음 |
| **S-D** 띄움(막지 않음 — 2385) | `%TEMP%\bravi-083b\board-SD.html` 한 장: 사람마다 카운터 합성(게임 크기), 페루초 곁에 결투 전신, 사연 첫 문장, 굳은 확인 요약(PASS 수 · 넘긴 줄), 눈 확인 한 줄, 잰 색 겹침(페루초 ↔ 토마소 · 아고스티노 · 에밀리오). 맨 아래 스물일곱 한 줄 | — | 메인이 `start`로 띄우고 기다리지 않고 작업 6으로 간다. 반대는 2385의 길 |
| **S5** 게임(작업 8 뒤) | 의뢰인 찍기 둘(창 — `-Shots`), 스물일곱을 카운터 방에 한 줄로(게임 파일) | `portrait,` 상자 둘이 (80, 120) 300×450 ± 2, UI 150 `same`, T77 · T167 · T176 통과 | 카운터에서 이름 글 · 말풍선과 다투지 않는다. 걸린 것은 그림을 바꾸지 않고 HANDOFF_BOARDS의 판 S-D 줄로 |

**사람마다의 표지**(S0 · S1의 굳은 확인. 스물다섯에 견주는 문턱은 작업 0 ⑤의 표로 고친다):
- **페루초**: 모자 덩이(잰 색이 전신의 모자와 채널 차 12 안)가 머리 위에 있고 높이 ÷ 폭 ≤ 0.3, 긴 축이 보는 쪽 오른쪽으로 내려가게 기움(≥ 5°), 모자 아래 이마 살빛 띠가 보임 — 모자 부류 0이면 걸림. 수염 부류 0. **열린 가운**: 턱 + 1.0 Fh 행에서 몸 폭 안 황토 부류 폭 ÷ 몸 폭 ≥ 0.5이고 그 좌우에 가운 부류 띠 둘(앞자락), 그 바깥에 손 없는 가운 부류 세로 덩이 둘(빈 겉소매) — 황토 폭이 0.5 미만이면 "여민"으로 걸림. 두 팔은 황토 부류로 앞자락 사이에서 나온다. 책: 벽돌 부류 덩이가 두 손 사이 허리 높이, 얼굴 상자 밖, 덩이 안 글자 화소 0. 황토 윗옷 · 가운의 잰 색이 `ferruccio-front.png`의 같은 면과 채널 차 12 안.
- **산드로**: 모자 부류 0, 머리 위 솟음 ≤ 0.25 Fh(짧게 친 머리), 수염 부류 0. 어깨 폭 ÷ Fw가 페루초 손질본의 같은 값의 1.2배 이상(다부진 몸 — 둘이 같은 판에 선다). 곱자 덩이가 L 꼴(두 팔의 긴 축 사이 80~100°), 긴 팔 ≥ 1.0 Fh, 얼굴 상자와 겹침 0, 양 끝이 틀 안(좌우 4열 불투명 0). 대표 면의 잰 색이 2381의 규칙. 배지 · 문장 덩이(놋쇠 부류의 가슴 위 덩이) 0.

## 테스트(결정 2386 — 새 ID 없음, 합 333 그대로)

| ID · 파일 | 고침 |
|---|---|
| T77 · `tests/counter_art_tests.gd` `PORTRAITS`(9~39행) | 38행 뒤에 한 줄: `"town_gown_1.tres": "sandro.png", "town_gown_2.tres": "ferruccio.png", "town_gown_3.tres": "sandro.png", "town_gown_4.tres": "sandro.png",` |
| T77 · 같은 파일 `NO_PORTRAIT`(40~41행) | 빈 목록(`Array[String]` 타입 그대로). 40행 주석 끝 "(080b가 다시 비웠다)" → "(083b가 다시 비웠다)", 41행 끝 주석은 지운다 |
| T167 ③ · 같은 파일 `NEW_THREE`(42~43행) | `"ferruccio.png"` · `"sandro.png"`를 끝에 더한다. 42행 주석 끝 "080b의 다섯" → "080b의 다섯, 083b의 둘" |
| T176 | 고침 0 — 폴더의 PNG를 다 본다(d2 20화소 이상 덩이 0) |
| T198 ⑨ · `tests/stage6_tests.gd` | 고침 0(329행 주석은 일반 문장) |
| 찍기 · `tests/client_shots.gd` 29행 뒤 | 두 줄 — `["counter-sandro", "res://data/commissions/chains/town_gown_1.tres"],` · `["counter-ferruccio", "res://data/commissions/chains/town_gown_2.tres"],` |
| 찍기 · `tests/run_client_shots.ps1` 6 · 27행 | `$count = 22`, 머리 주석 "(20 shots - … plan 080b five)" → "(22 shots - … plan 080b five, plan 083b two)"(ASCII · BOM 없음) |

## 작업 목록

차례대로 한다. 완료 확인은 메인의 diff · 파일 읽기와 재기 도구의 판정 줄이고, Godot 확인은 "확인" 절에 모은다. 메인은 테스트 · Godot를 직접 돌리지 않는다.

| # | 작업 | 대상 | 완료 확인 |
|---|---|---|---|
| 0 | **사전 읽기**(고치지 않는다). ① `git status` 깨끗, 머리 `06940eb`(또는 그 뒤의 문서 커밋). 의뢰 넷의 `client_name` · ext_resource id · `load_steps`를 Grep(근거의 사실과 같은가). ② 두 나무(`C:\godot\bravi` · 규칙 갈래 `C:\godot\bravi-r02b`)에서 2377~2390 · `sandro.png` · `ferruccio.png`(`assets/art/clients/` · 테스트)가 없는가. 규칙 갈래 가지와의 `git diff --stat`(읽기만)에서 아래 "규칙 갈래에 알릴 파일"과 겹치는 줄. ③ `~/.codex/config.toml`의 해시, 의뢰인 스물다섯 · `ferruccio-front.png`의 SHA-256. ④ 080b의 감싸개(`%TEMP%\bravi-080b\`의 생성 · 마른 실행 스크립트)가 남았으면 `%TEMP%\bravi-083b\`로 옮겨 이름 · 경로만 바꾸고, 없으면 `docs/style/tools/run-codex.ps1`을 부르는 감싸개를 새로 쓴다(넣는 그림의 해시 · `git-before.txt` · `git-after.txt` · `-TimeoutSec 170`, 한 장 · 두 장 꼴). ⑤ **스물다섯의 표**(sonnet 에이전트 — `clientmeasure.ps1`): Fh · Fw · 머리 위 솟음 · 어깨 폭 · 대표 면(색조 · S · Y), 그리고 `ferruccio-front.png`의 황토 윗옷 · 가운 · 모자 색. 2381의 빈 자리(산드로)와 2379의 겹침 차(페루초), 표지의 문턱을 수로. ⑥ 바이블 4절 표 · 명세에만 있는 표정 줄을 센다. ⑦ **V0**(verifier): `tests/verify.ps1 -Only ui`의 바탕 `C:\godot\bravi-083-gold\v1c\shots\ui`가 150장인가(파일 수만), `powershell -ExecutionPolicy Bypass -File tests\run_client_shots.ps1`(`-Shots` 없이 headless)의 `RESULT:` 줄이 `CLIENT SHOTS OK 20`인가 | `%TEMP%\bravi-083b\task0.md` | 일곱 답이 기록에 있다. ⑤의 표가 판 S0의 바탕이다. 넘을 수 없는 문턱이 있으면 그 줄을 어떻게 바꿀지 적고 멈춘다 |
| 1 | **견본 스케치와 판 S0**(0장). `docs/style/samples/083b-clients.html` — 스케치 둘(034 견본의 손, 220×390 틀). `docs/style/tools/bake026.ps1`로 `docs/style/generated/in/083b-in-client-<sandro\|ferruccio>.png`(바탕 `#D8D8D8`, 로컬). 판 S0(sonnet 준비 · sonnet 눈). 시안의 색 · 표정 줄 · 표지 문턱을 고친다 | 견본 하나, 로컬 `in/083b-*` 둘, `board-S0*.png` · `measure-S0.txt` | 판 S0의 굳은 확인을 스케치 둘이 넘는다(몫을 쓰기 전에 여기서 닫는다) |
| 2 | **명세 · 바이블 · 프롬프트**. 명세 "계획 083b의 줄"(사람마다 바꾸는 줄 · 산드로의 새 색 · 표정 둘 · 판정 줄), 바이블 4절 표정 두 줄과 설명 한 줄 · "의뢰인" 문단의 둘, 8절 팔레트(산드로의 색). 프롬프트 둘(2383) | 문서 둘, 프롬프트 둘 | ASCII · 큰따옴표 0 · 금지 이름 0 · 2383의 없어야 할 말 0(Grep). 바꾸지 않은 블록이 본보기와 글자까지 같다(페루초는 082b F2a의 옷 문장도). F11 세 구절. `docs/style/tools/check027.ps1`의 못 찾은 수 0. 마른 실행(`run-codex.ps1 -DryRun`)의 명령에 `gpt-6.2-sol` · `high` · `read-only`, 페루초는 `--image` 둘 |
| 3 | **C1 커밋** — 1 · 2의 파일(생성 0 · Godot 0) | — | `git status` 깨끗 — 생성 전 조건 |
| 4 | **알림 → 생성 2장**(2378의 차례). 첫 호출 전에 사용자에게 장 수를 알리고 판 S0의 스케치 줄 한 장을 `start`로 띄운다(알림이지 물음이 아니다 — 사용자가 그 자리에서 반대하면 생성 전에 멈추고 이 계획을 고친다). 호출마다 `gen-log.md`에 먼저 적는다. 한 장이 나오면 지우기 → `cutpocket.ps1`(필요하면) → `fitclient.ps1` 450×675 → 판 S1(그 사람, 새 sonnet). 걸리면 2388(다시 그리기는 몫 4 안). 저장소는 고치지 않는다 | 로컬 `docs/style/generated/083b-<이름>.png`, 작업 폴더의 손질본 · `measure-S1<a\|b>.txt` · `board-S1<a\|b>.png` · `gen-log.md` | 판 S1a · S1b의 판정 줄. 호출 전후 `git status` 깨끗. 쓴 장 ≤ 4 |
| 5 | **판 S-D 띄움**(2385). sonnet 에이전트가 `board-SD.html`을 만들고 메인이 `start`로 띄운다. 기다리지 않는다 | `%TEMP%\bravi-083b\board-SD.html` | 띄웠다는 기록이 `gen-log.md`에 있다 |
| 6 | **그림을 게임에**. 손질본 → `assets/art/clients/<sandro\|ferruccio>.png`(판에서 본 장과 같은 해시), 원본 → `docs/style/basis/client-<이름>.png`, `basis/README.md` 두 줄, `assets/MANIFEST.md` 두 줄, `gen-log.md`를 `docs/style/GENERATION.md` "계획 083b"로(2390) | 위 파일 | 해시 대조. 기존 의뢰인 스물다섯 · `ferruccio-front.png`의 해시가 작업 0 ③과 같다 |
| 7 | **데이터 · 테스트**(구현자 — Sonnet, Edit로만, 다시 읽지 않기, 새 이름 Grep). 의뢰 넷(2386의 세 줄 — 지시문에 "넷 모두 ext_resource id `6_portrait`, `load_steps` 7 → 8, `town_gown_2`만 `ferruccio.png`"를 못박는다), "테스트" 절의 표 | `data/commissions/chains/town_gown_1~4.tres`, `tests/counter_art_tests.gd` · `client_shots.gd` · `run_client_shots.ps1` | 의뢰마다 diff 세 줄. 테스트 diff가 표 · 주석 · 찍기 줄뿐. `run_client_shots.ps1`은 ASCII · BOM 없음. `scripts/` · `data/opponents/` · `data/days/` · `data/day_schedule.tres` · 노트 diff 0 |
| 8 | **V1 · V2**(verifier — "확인" 절) → **C2 커밋**(그림 둘 · `.import` 둘 · 원본 둘 · `basis/README.md` · MANIFEST · GENERATION.md · 의뢰 넷 · 테스트 셋) → **판 S5**(새 sonnet) | — | "확인" 절. 판 S5에서 걸린 것은 그림을 바꾸지 않고 HANDOFF_BOARDS로 |
| 9 | **문서 → C3 커밋**. 아래 "커밋" 절의 C3 | 문서 | `check027.ps1`의 못 찾은 수 0. 10장 형식의 보고. `git status` 깨끗 |

## 확인(verifier — 결정 2389)

- **V0**(작업 0 ⑦): 위 표.
- **V1**(작업 8, C2 전):
  - ① 테스트 조각 넷 A~D, 합 **333**, 모두 `ALL PASS`. T77 · T167 · T176 · T198이 든 조각이 통과한다. T167 ②의 INFO에 `sandro` · `ferruccio`가 없다. T176 INFO 두 줄(20화소 이상 덩이 0).
  - ② 가져오기 오류 0. 새 `.import` 둘에 `uid`가 있고 밉맵이 꺼져 있다.
  - ③ `tests/verify.ps1 -Only ui` + 바탕 `C:\godot\bravi-083-gold\v1c\shots\ui` → **150장 모두 같음**(2387). DIFF면 멈춘다.
  - ④ 의뢰인 찍기 — `powershell -ExecutionPolicy Bypass -File tests\run_client_shots.ps1`(`-Shots` 없이 headless) → `RESULT: OK (CLIENT SHOTS OK 22, 1280x720, …)`, `portrait,` 22줄이 모두 (80, 120) 300×450 ± 2.
  - ⑤ `tests/verify.ps1 -Only smoke,storygold,storygold100,storygold500` → smoke OK, `story golden` SAME 셋. `tests/run_story_walk.ps1 -Mode base -Old14 -Days 42 -NoStory -Hands calm,hurt,decline` → nostory SAME. `tale_walk_100` · `tale_walk_100_nostory`는 `-Mode base -CheckGolden` · `-Mode base -NoStory -CheckGolden`(쓰지 않음) → SAME. 이벤트 골든 48 → SAME(083 V1 ④의 명령 그대로 — 메인이 지시문에 옮긴다).
  - verify의 `counter` 걸음 · 결투 골든 · 봇 통계 · `storylong`은 돌리지 않는다(2386).
- **V2**(작업 8): `powershell -ExecutionPolicy Bypass -File tests\run_client_shots.ps1 -Shots %TEMP%\bravi-083b\shots`로 창 한 번 — 둘의 `portrait,` 줄이 (80, 120) 300×450 ± 2. 장 둘은 판 S5의 sonnet 에이전트가 본다.

## 커밋

- C0 — 계획(메인)과 HANDOFF의 규칙 갈래 알림 줄(아래 절).
- C1 — 견본 스케치 · 명세 · 바이블 · 프롬프트 둘(생성 0 · Godot 0).
- C2 — 그림 둘(`assets/art/clients/*.png` · `.import`) · 원본 둘 · `basis/README.md` · MANIFEST · GENERATION.md · 의뢰 넷 · 테스트 셋.
- C3 — 문서: `docs/DECISIONS.md` 2377~2390(+ 덧줄), 보고서 `docs/reports/083b-town-gown-portraits.md`, `docs/rules/commissions.md` 15행(그림 스물다섯 → 스물일곱, "`NO_PORTRAIT`를 083b가 다시 비움" — 083이 넷을 넣었다가), `docs/story/characters-audit.md` 64행("083b **끝**"), 로드맵 074 326 · 390행과 091 410행(083b 끝 · 084 다음), `docs/HANDOFF_BOARDS.md`(판 S-D의 줄 — 반대하면 남은 몫으로 다시), `docs/BACKLOG.md`(새 줄이 있으면), `docs/PROGRESS.md` 끝, `CLAUDE.md` 9장 진행 줄("083b 끝, 다음은 084"), `docs/HANDOFF.md`(다음은 084 — 번호가 바뀌니 `/clear`를 청한다) · `docs/HANDOFF_HISTORY.md`.

넘지 못한 사람이 있으면(2388) 그 사람의 줄만 C2에서 빠지고 `NO_PORTRAIT`에 그 의뢰가 남는다.

## 위험

- **R1 페루초의 가운이 여며지거나 소매에 팔이 든다**(082b v1에서 사용자가 물린 꼴): → 082b F2a의 옷 문장을 글자까지 지키고 그의 없어야 할 말(명세 1850행)을 다 건다, 둘째 그림이 v2 전신, 표지의 "황토 폭 ≥ 0.5 · 빈 겉소매 둘", 눈 확인의 "걸친". 걸리면 자의 한계로 넘기지 않고 다시 그리기(2388).
- **R2 페루초의 모자가 빠지거나 커진다**: → 모자 문장 그대로, 표지의 모자 덩이 · 높이 비, 걸리면 다시 그리기. 모자 벗은 머리는 그리지 않는다.
- **R3 페루초의 색이 토마소 · 아고스티노 · 에밀리오와 붙는다**: → 2379 — 색은 지키고 실루엣으로. 잰 차를 판 S-D · 덧줄에.
- **R4 산드로가 결투사 · 병사 · 길드 배지로 읽힌다**(2362): → 소품은 곱자, 없어야 할 말(`guild` · `badge` · …), Do not add에 `a sword` · `a scabbard` · `a badge` · `an emblem` · `armor` · `gloves`, 눈 확인.
- **R5 닫힌 틈(d2)**: 페루초의 앞자락 · 빈 겉소매 · 팔 사이, 산드로의 곱자와 몸 사이 → `cutpocket.ps1`, T176.
- **R6 몫 4가 모자란다**: 둘에 다시 그리기 둘뿐 → 자의 한계는 메인이 넘김(페루초의 "걸친"만 빼고), 넘지 못한 사람은 `NO_PORTRAIT`에 남기고 088b로(2388).
- **R7 UI 장이 뜻밖에 바뀐다**: → 2387(멈추고 sonnet이 봄, `town_gown`을 세운 장이면 받아들임).
- **R8 다른 세션과 겹친다**: 아래 절. 규칙 갈래의 R06이 이 의뢰 넷을 고치면 합칠 때 `load_steps`를 ext_resource 수로 다시 센다.

## 규칙 갈래에 알릴 파일(작업 0 ② — HANDOFF의 알림 줄로, C0와 함께)

규칙 갈래(R05c 끝 → R06 → R07, 작업 트리 `C:\godot\bravi-r02b`)가 같은 파일을 고치면 합칠 때 겹친다. 이 계획이 고치는 공용 파일:
- 데이터: `data/commissions/chains/town_gown_1~4.tres` — 세 줄씩(`load_steps` 7 → 8 · ext_resource `6_portrait` · `client_portrait`). R06이 이 의뢰의 사연 · 조건 · ext_resource를 고치면 합칠 때 `load_steps`를 다시 세고, 새 ext_resource id가 `6_portrait`와 겹치지 않게 한다.
- 테스트: `tests/counter_art_tests.gd`(`PORTRAITS` · `NO_PORTRAIT` · `NEW_THREE`), `tests/client_shots.gd` · `tests/run_client_shots.ps1`(찍기 22).
- 그림 · 기록: `assets/art/clients/sandro.png` · `ferruccio.png`, `assets/MANIFEST.md`, `docs/style/`(명세 · GENERATION · prompts · samples · basis), `docs/STYLE_BIBLE.md` 4 · 8절.
- 문서: `docs/rules/commissions.md` 15행.
- 0줄: `scripts/` · `data/opponents/` · `data/days/` · `data/day_schedule.tres` · `tests/duel_stats.gd` · 골든 · UI 장의 해시 — 규칙 갈래의 판정 변경 · 바탕과 겹치지 않는다.

## 되돌리기

- 쉽다. 한 사람을 빼면 2377의 되돌리기. 둘을 다 빼면 C2를 되돌리고 `NO_PORTRAIT`에 넷이 돌아온다.
- 산드로를 088b로 돌리면(2376의 되돌리기) 이 계획은 페루초 한 장(장 1 · 몫 2).

## 넘기는 것

- **084**: 다음 계획(번호가 바뀌니 `/clear` 뒤).
- **096**: 페루초를 꼬리에 넣을 때 카운터의 그는 `ferruccio.png`(`town_gown_2`)뿐이다 — 되풀이 판 `draper_gown`의 의뢰인은 에밀리오라 그림 줄 0.
- **판 S-L-1(손맛)**: 38일차부터 산드로, 43일차 페루초가 그림으로 선다. "의뢰인 페루초가 결투의 페루초와 같은 사람으로 읽히는가"를 볼 거리에 한 줄(HANDOFF_BOARDS).

## 사용자 결정 필요

- **꼭 정할 것 없음**(위임 묶음 — 결정 2377~2390은 메인이 대신 고름 · 임시).
- **알림(묻지 않음)**: 생성 2장(사람마다 1), 몫 4(다시 그리기 2), `gpt-6.2-sol` · `high`. 첫 호출 전에 판 S0의 스케치 줄 한 장을 띄운다 — 그 자리에서 반대하면 생성 전에 멈추고 이 계획을 고친다.
- **띄움(막지 않음)**: 판 S-D(넣기 전 두 그림). 반대하면 남은 몫으로 그 사람만 다시(덧커밋), 몫이 없으면 BACKLOG.
- 메인이 대신 고른 것(보고서 4번에 적는다): 후보 없이 한 장씩(2378 · 2385), 페루초의 색을 지킴 — 토마소 · 아고스티노와 겹침을 실루엣으로(2379), 산드로의 꼴 · 곱자 · 맨머리 · 세이지 청록(2380 · 2381), 표정 조심 · 뚝심(2382).
