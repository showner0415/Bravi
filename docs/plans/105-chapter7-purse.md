# 계획 105 — 2막 2장 「법정에 못 가는 사람들」(7장 `purse` — 열쇠 넬라 × 디아만테 받아 주기 · 곁 토마소 × 우고 대련 · 디아만테의 첫 얼굴 · 6장 뒤 소식 둘)

- 계획 번호: 105 · 버전 **v1** · 2026-12-13
- 개발 단계: 6단계 뒤의 메인 스토리 묶음(진행 중 ①, 2막 뼈대)이고 9장의 새 단계가 아니다. 로드맵 097 차례표 295행(105 줄). 이름은 099 결정 2780을 따른다(로드맵의 "엘비라" = **디아만테**, opponent_16). 그림 0장. 메인이 대신 고르는 묶음이라 고름은 결정 번호로 적는다.
- 작업 나무: `C:\godot\bravi-096e2`, 가지 `story-105`(`story-104` c0bf002에서 냄). 이 계획의 모든 경로는 그 나무 아래다.
- 번호: 결정 **2846~2854**, 테스트 **T459**(7장 데이터 — `tests/chapter_tests.gd`). 작업 0 ②가 다시 Grep하고 겹치면 다음 빈 번호를 쓴다.
- `scripts/`는 **0줄**이다(작업 0 ③이 고칠 곳을 `scripts/`에서 찾으면 멈추고 메인이 고른다).

## 사용자 결정 필요(모두 막지 않음 — 기본값으로 가고 보고서 4번에 알림으로)

- **① 7장 곁에서 이네스를 뺐다**(2848): 로드맵의 "곁 둘(토마소 · 이네스 — 그 사람의 S2)" 가운데 이네스의 S2는 102가 이미 2막 꼬리 사본 `throw_match_s2`(99일차부터 c2 · c4 · c5 · c7)로 세웠고, 그 사연이 7장의 뜻("우리 같은 집 다툼은 법정에 낼 돈이 없어요")을 이미 말한다. 7장 창(108~142)에도 그 판이 선다. 기본값 **곁 하나(토마소)**. 다른 길: 이네스의 장 곁을 하나 더(덧계획 105c — 꼬리 사본과 다른 일을 하는 판이어야 하니 노트의 S3 복선 "이젠 제 얘기도 해 볼까 봐요"를 앞당기는 꼴). 답에 따라 바뀌는 것: 7장 `side_tales` 한 줄 · 이야기 · 의뢰 한 벌 · T459 ② ③ · T490 두 줄.
- **② 토마소 곁의 상대 = 14 우고**(2848): 우고의 S2(칙령 앞에 칼을 맡김)는 116의 몫인데, 그 앞 7장에서 "상단 호위로 선 칼"로 한 번 선다. 116이 이 판을 이어받는다(넘기는 것). 다른 상대가 낫다면 같은 꼴의 작은 고침(의뢰 한 파일 · T490 · T459 ③).
- **③ "법정" 무대 = 있는 그림 `court`(이름 "안뜰")**(2846): 새 무대 그림은 2막 범위 밖(2768)이라 글이 "법정 안뜰"이라 부른다.

## 근거

- **로드맵 097**: 295행(105 — `chapter_07` · 열쇠(넬라 × 디아만테 받아 주기) · 곁 둘 · 완료 기준 "손 여섯 7장 띠 안 · 골든 · `-Full -Long`" · 검토 둘 · 알림(골든)), 79행(7장 줄 — 「법정에 못 가는 사람들」 · id `purse` · 열쇠 · 무대 법정 · 갈래 "6장 끝"), 85행(열쇠 조건의 차례 — 첫 피 → **받아 주기** → …), 87행 · 2759(이레네는 끝 글 · 증인 줄 · 소식으로만, 디아만테는 "다툼의 한쪽이 판마다 사는 칼이고 법정의 사람이 아니다"), 94행 · 2776(7장 문 20 · 12 · 108 · 22 · 142 · 매듭 0), 53행(띠 (나) — 늘 해냄 · 반반 손은 늦어도로 열린 2막 장 0), 320행(새 상대는 그가 처음 서는 장 바로 앞 — 104 → 105, 그림은 빌린 몸).
- **101**(본보기 — 6장): 장 · 이야기 · 의뢰 · 일정 · T455 · 골든(`-SkipFrame`) · UI 장 셋 · 문서의 꼴. 보고서: 손마다 6장 첫날 always 80 · declinekey 82 · half 95 · halfb 98 · fail · failhurt 115, 곁은 첫날 + 2, 골든의 첫 다름은 열리는 폐점(첫날 − 1). 2807(첫 얼굴 문을 장 이야기 의뢰의 `sets_flags` 하나로 — `NEW_FACES`), 2808(6장 뒤 소식은 105로), BACKLOG 101-1(6장이 마지막 장인 동안 6장 끝 뒤 폐점 카드에 다음 장 줄 · 소식이 없다 — 105가 닫음).
- **104**(디아만테 — 보고서 63~79행): ① `NEW_FACES`의 `opponent_16` 줄(2842) ② 단의 날 129 · 150 · 171 · 192는 첫 얼굴 108일차 가정 — 다르면 21일 간격으로 옮김(T457 ② · 노트 · 이벤트 골든 네 줄) ③ 디아만테가 상대인 의뢰는 첫 문단에 "한 걸음"(`tests/habit_tests.gd` 595행 `HINT_WORDS` 16) ④ 받아 주기 × 디아만테 — 연속 막힘 3마다 버릇(왼 아래 단발 · `withdraw` · 예비 1.4 · 빈틈 1.3)이 판마다 여러 번(봇 `dia` 3.7~4.3번) — 게이지 · 따라붙기 · 사연의 "쫓지 마라"를 볼 것 ⑤ (다리 유효타만, 16)은 씀 — (받아 주기, −, 16)은 빔 ⑥ 노트 `## diamante`의 〔노트만 → 105〕를 판의 글로, 놀라움 복선 "판값은 장부에 적습니다 — 누가 냈는지까지"는 7장 열쇠가 세움(노트 603행) ⑦ 그림은 빌린 몸(코르넬리아) 그대로. 봇 단계를 `verify.ps1`에 더할 때는 세 곳(2845 — `-Stats` 단계 목록 · 단계 → 스크립트 표 · `$extra`) + 출력 거름. BACKLOG 104-6(이벤트 골든 64줄의 견줌을 한 번).
- **인물 노트**(`docs/story/characters.md`): `## nella` 278(S2 〔노트만 → 105〕 — 아낙들의 삯을 모아 판을 산 쪽이 세운 대리 투사와 맞설 끝을 보지 않는 판, 해요체, 복선 "실컷 받아 준 다음에 이기면 돼요"), `## tomaso` 264(S2 〔노트만 → 105〕 — 품팔이들의 다툼을 모아 판 하나로, 낮춘 합쇼체 · "영감님" · 속 "도둑이 아니라는 이름"), `## ines` 60(S2 〔판〕 — 102), `## ferruccio` 462(S2 〔노트만 → 105〕 — 법정 편에 섰다가 판이 다툼을 닫는 것을 본 증인), `## diamante` 592(겉 · 속 · 약점 · S0 · S1 · S2 〔노트만 → 105〕), `## irene` 639(속 · S0 · S2 〔노트만 → 105〕 — 끝을 보지 않은 판만 골라 적는 기록의 버릇으로 비침, 첫 소식은 105), `## ugo` 534(S2 → 116).
- **데이터에서 읽은 것**: `data/stages/court.tres`(이름 "안뜰"), `data/commissions/variants/washer_ledger.tres`(넬라의 받아 주기 — 8합 · 먼저 댄 칼 35 · "아직이에요" / "이제 쳐요" · 그림 `nella.png`), `variants/porter_price.tres`(토마소 × 우고 · 골목 · 귀띔 "옛 상처" — `HINT_WORDS` 14), `chains/physician_1.tres`(대련의 칸 — `topples_needed` 3 · 0 · 25 · 50 · 자세 3 · 2), `story/circuit_adele.tres` · `data/story/chapter_06.tres` · `data/tales/circuit_prudenza.tres`(장 꼴), `data/story/news/bastiano_after_kept.tres`(소식 꼴 — `after_chapter` · `wait_days` · `needs_end`). 조합: `opponent_16`을 가리키는 의뢰는 `draper_proxy`(다리 유효타만) 하나, `HoldCondition` 판 열다섯 가운데 16은 0. `opponent_14`는 첫 피 · 무장 해제 · 부위(팔 · 손 · 다리) — 대련은 0.
- **테스트에서 읽은 것**(고칠 자리 — 작업 0 ③이 닫음): `_chain_flags_only`(`tests/story_tests.gd` 1165~1178)와 `_face_errors`(`tests/chain_tests.gd` 1343 `is_side := first.chapter != &""`)는 장 이야기라면 열쇠 · 곁을 가리지 않는다 — 열쇠에 첫 얼굴 문을 두어도 테스트 코드 0줄. 표: `story_tests.gd` 296 · 299 · 1265 · 1269 · 1270, `story_save.gd` 14(+ `MIN_DAYS` · `MIN_DONES`), `long_frame_tests.gd` 179 · 233, `story_screen_tests.gd` 901(T441), 의뢰 트리 159(`provoke_tests.gd` 270 · `sequence_tests.gd` 193 · `timed_tests.gd` 239), `score_script_tests.gd` 19(`ROW_COUNT` 146) · 90~97(`held` · `rash` — 8합), `audio_tests.gd` 1350~1357(T6173 `grave` 목록), `ui_shots.gd` 2623(`CH6_ID`).
- **규칙**: `docs/rules/commissions.md` 33행(`HOLD`) · 32행(`SPAR`) · 61행(장의 손님) · 63행(장 데이터 규칙 ③ — 2807의 예외). 확인 길은 `docs/rules/workflow.md` "확인의 고르기"(101과 같음).
- **R09 갈래**: 이 가지는 공용 2c67248까지다. 105는 본 조건 받아 주기 · 대련만 쓰고 덧조건 0이라 영향이 없다.

## 목표와 범위

이번 작업으로 확인할 결과:

1. **실제 일정에 2막 2장이 선다**: `data/story/chapter_07.tres`(id `purse` · 「법정에 못 가는 사람들」 · `act = 2` · 문 20 / 12 / 108 / 22 / 142 / 매듭 0 · 다시 청함 없음). 화면의 이름 "2막 2장". 6장이 마지막 장이 아니게 되어 6장 끝 뒤 폐점 카드에 다음 장 진행 줄이 선다(BACKLOG 101-1 닫음).
2. **손 여섯이 띠 안에서 7장을 연다**: `-Long`의 `walksum` · `walkchap`에서 7장 첫날이 always · declinekey · half · halfb는 142 앞(늦어도로 열리지 않음 — 로드맵 53행), fail · failhurt는 142 이하. 6장 줄 · 막 1 줄은 105 앞과 같다.
3. **7장 사연이 6장 끝으로 갈린다**: 열쇠 사연의 둘째 문단이 갈래 둘(`watched` — 6장 `kept` / `base` — 그 밖). 이레네는 끝 글 · 증인 줄 · 소식으로만, 디아만테의 복선 "누가 냈는지까지"가 끝 글 둘에 선다.
4. **디아만테의 첫 얼굴**: 열쇠 `purse_nella`(7장 첫날 — 늘 해냄 108일차 기대)에서 받아 주기 × 1단. 정산하면 표시 `diamante_met`, `Tables.NEW_FACES`의 `opponent_16` 줄이 그 표시를 문으로 갖는다(T428 ② · T239 ③). 받아 주기 × 디아만테의 봇 띠가 선다(2851).
5. **곁 토마소**: `purse_tomaso`(첫날 + 2)에서 품팔이들의 다툼을 모은 대련 × 우고. 대본 채점 줄(T490)로 띠를 본다.
6. **6장 뒤 소식 둘**(2808 이행): 이레네의 첫 소식과 우고 소식(BACKLOG 087-1의 우고 몫 — 이른 손도 봄).
7. **골든은 6장 뒤 첫 소식 날부터만 다르다**: `story_walk_100` · `story_walk_500`은 `golden_day_diff -MinDay 85 -SkipFrame` OK(85 = 늘 해냄 6장 첫날 80 + 소식 ①의 5일), `tale_walk_100` · `tale_walk_100_nostory` · OLD14 골든 SAME.
8. **장 밖은 그대로**: `scripts/` 0줄, 다른 상대 · 의뢰 · 날 파일 0줄(단의 날이 옮겨질 때의 `opponent_16.tres`만 예외). 이벤트 골든 64줄 SAME(단이 옮겨지면 디아만테 네 줄만).

**범위 밖**: 판 S-L-4의 저장 날(108 — 넘기는 것), 7장 뒤 소식(7장이 마지막 장 — `news_problems` ③, 110), 그림(디아만테 104b · 새 무대), `draper_proxy`의 문 · 꼬리 자리(그 판을 꼬리에 넣는 계획), 이네스의 장 곁(사용자 결정 ①).

## 설계 결정

### 2846. 7장 열쇠 = 세탁부 넬라 · 받아 주기(8합 · 먼저 댄 칼 35) × 16 디아만테 · 안뜰(**메인이 대신 고름** — 로드맵 79행 그대로, 무대만 있는 그림)

- 조합 (받아 주기, −, 16)은 비어 있다(T404 — 작업 0 ②가 다시 셈). 1막 넬라의 첫 판 `washer_ledger`(받아 주기 × 로렌초 · 8합 · 35)를 되받는다 — 노트의 복선 "실컷 받아 준 다음에 이기면 돼요"가 2막에서 법정 대리 투사 앞에 다시 선다. 게이지 글도 같다("아직이에요" / "이제 쳐요").
- 무대 `data/stages/court.tres`(이름 "안뜰") — 글은 "법정 안뜰". 새 무대 그림은 2768 밖.
- 자세 칸 7 · 3, 보수 45 · 팁 20(아낙들의 삯 — 6장 열쇠 50 · 25보다 낮게, `washer_ledger` 40 · 20보다 높게), 평판 `{"accept": 1, "success": 3, "fail": -1, "win": 1}`, 흥정 2(넬라의 흥정 대답 둘 — "글의 초안"), 그림 `nella.png`, 결투 곡 `mus_duel_grave`(1 · 2 · 4 · 5 · 6장 열쇠의 꼴 — T6173 `grave` 목록에 한 줄), `sets_flags = ["diamante_met"]`(2849). 이야기 `purse_nella` — `decline_returns` 2 · `decline_wait_days` 2 · `chapter_wait_days` 0.
- 값 8 · 35 · 7 · 3은 2851의 봇 띠가 사다리로 고칠 수 있다(글의 "여덟"은 사연에만 둔다).
- 되돌리기: 쉽다 — 의뢰 한 파일의 칸.

### 2847. 7장 데이터(**메인이 대신 고름**)

- `data/story/chapter_07.tres`: `id = &"purse"`, `title = "법정에 못 가는 사람들"`(12자 — 한도에 꼭 닿음. T459 ①이 `text_problems`로 재고, 넘치면 "법정 밖의 사람들"), `key_tale = &"purse_nella"`, `side_tales = [&"purse_tomaso"]`, 문 칸 20 · 12 · 108 · 22 · 142 · `min_knots` 0 · `requires_knots` 빔(2776 그대로), `requires_flags` 빔, `retry_limit` 0, `act = 2`, 막간 칸 빔.
- 갈래 둘: `watched`(`after_chapter = &"circuit"` · `after_end = "kept"`) → `base`(입력 없음 — 6장 `failed` · `declined`).
- 증인 줄 둘(2779 — 끝마다 둘 이하, `ends = ["kept", "failed"]` 둘 다 — 7장을 돌려보낸 손은 증인 줄 없이 끝 글만): 이레네(표시 `story.end.circuit.kept` — 앞 장의 끝 표시) · 페루초(표시 `knot.town_gown` — 연계 ⑧을 끝까지 맡은 손, 5장 증인 줄이 같은 꼴의 `knot.*`을 씀). 페루초의 S2("법정 편에 섰다가 판이 다툼을 닫는 것을 본 증인")가 증인 줄로 선다 — 노트 S2를 〔판〕으로.
- 일정: `data/day_schedule.tres`의 `chapters` 끝에 7장, `tales`에 두 이야기를 `circuit_prudenza` 바로 뒤에, `news`에 소식 둘(2850)을 `boar_feast` 뒤에(작업 0 ⑤가 자리 확인).
- 되돌리기: 쉽다(새 파일 일곱 · 일정 다섯 줄).

### 2848. 곁 = 품팔이 토마소 · 대련 × 14 우고 · 골목 하나 — 이네스는 7장 곁에서 뺀다(**메인이 대신 고름** — 로드맵 79행과 다름, 사용자 결정 ① ②)

- **이네스**: S2는 102가 꼬리 사본(`throw_match_s2`, 99일차부터)으로 세웠고 그 사연이 7장의 뜻을 이미 말한다. 장 곁으로 또 세우면 같은 S2를 두 번 한다. 로드맵 2756의 "곁 0~2" 안이다. 로드맵 213행의 "곁 7~9"에서 하나가 준다(110 · 115가 다시 본다).
- **토마소의 판**: 칙령 초안 뒤 성문 밖 순례 상단이 짐꾼 삯 다툼을 다 법정으로 가져가겠다 하자, 법정 문턱을 못 넘는 품팔이들의 다툼을 모아 판 하나로 가져온다(노트 S2). 상단의 칼은 상단 호위로 선 길잡이 우고 — 116의 S2(칙령이 사사로운 호위를 막자 칼을 맡김) 앞의 한 얼굴이다. 조건은 **대련**(스치기만으로 세 번 무너뜨림 · 무너진 상대를 치면 실패) — "피가 나면 상단이 그걸 들고 법정에 간다". S0 "피 한 방울만" · S1 "칼 든 팔에 한 줄"에서 S2 "피 없이"로 가는 토마소의 궤적이고, (대련, −, 14)는 비어 있다.
- `data/commissions/story/purse_tomaso.tres`: 「품팔이 토마소」 · `SparCondition`(`topples_needed` 3 · `partial_scores` 0 · 25 · 50 · `wound_score` 0 · `hold_hint` "치지 마라" — `physician_1`의 칸) × `opponent_14` · `alley`, 자세 칸 3 · 2(대련의 꼴), 보수 30 · 팁 10(품팔이 — `porter_price` 25 · 10의 꼴), 평판 `{"accept": 0, "success": 2, "fail": -1, "win": 1}`, 흥정 2(대답 둘 — "글의 초안"), 그림 `tomaso.png`, 플래그 없음. 이야기 `purse_tomaso` — `chapter_wait_days` 2 · `decline_returns` 0. 사연은 토마소를 처음 보는 손(`tomaso_helped` · `knot.dyers` 없음)에게도 말이 되게 — S1의 "값을 불렀다"를 단정하지 않는다.
- 우고의 단은 날에 매인다(그날의 단). 대련 × 우고의 손맛은 T490 줄로만 보고 판에서 본다(위험 R6).
- 되돌리기: 쉽다(의뢰 · 이야기 한 벌, 장 한 줄).

### 2849. 디아만테의 첫 얼굴 문 = 열쇠 의뢰의 표시 `diamante_met`(**메인이 대신 고름** — 2842를 받음, 2807의 꼴을 열쇠로)

- `Tables.NEW_FACES`에 `"opponent_16": {"first_tale": "purse_nella", "gate": "diamante_met", "decision": 2849}`. `_chain_flags_only` · `_face_errors`는 장 이야기면 열쇠 · 곁을 가리지 않으니 테스트 코드 0줄(근거). 장 끝 표시(`story.end.purse.*`)를 문으로 쓰는 길은 버린다 — 끝이 셋이라 문 하나(`requires_flags`)로 "만났다"를 말할 수 없다.
- 열쇠를 두 번 돌려보낸 손은 표시가 없어 디아만테의 되풀이 판이 서지 않는다(2807과 같은 꼴). 10장 열쇠(118)는 장 이야기라 문과 상관없이 선다.
- `draper_proxy`(일정 밖 · 연습 화면)에는 문을 달지 않는다 — 꼬리에 넣는 계획이 `requires_flags ["diamante_met"]`를 단다(T428 ②가 그때 잡는다, 2807과 같음).
- 장 데이터 규칙 ③의 예외 글(`commissions.md` 63행)을 "새 얼굴의 첫 판인 장 이야기(열쇠 · 곁)"로 넓힌다(C5).
- 되돌리기: 쉽다(표 한 줄 · 의뢰 칸 하나).

### 2850. 6장 뒤 소식 둘(2808 이행 — **메인이 대신 고름**)

- 6장이 마지막 장이 아니게 되어 `news_problems` ③에 걸리지 않는다(6장 `retry_limit` 0). 창은 6장 첫날 + 1 ~ 7장 문(늘 해냄 80 → 108).
- ① `data/story/news/circuit_draft.tres` — 이레네의 첫 소식(칙령 초안이 게시판에 붙음 — 7장의 막), `after_chapter = &"circuit"` · `wait_days` 5 · `needs_end` "" · 표시 빔. 늘 해냄 85 · half 100 · fail 120.
- ② `data/story/news/gate_escort.tres` — 길잡이 우고가 순례 상단의 호위로 붙고 짐꾼 삯은 상단 장부대로(토마소 곁의 막 · BACKLOG 087-1의 우고 몫 — `pilgrim_road`를 못 본 이른 손도 봄), `wait_days` 16 · 표시 빔. 늘 해냄 96 · half 111 · fail 131(fail의 7장 곁 ~139 앞).
- 087-1의 타데오 몫(`physician_queue`)은 119(타데오 S2)로 넘긴다(BACKLOG 087-1 고침).
- 되돌리기: 쉽다(소식 두 파일 · 일정 두 줄).

### 2851. 받아 주기 × 디아만테 — 봇 띠와 사다리(**메인이 대신 고름** — 104 ④를 받음)

- 104 ④의 세 물음에 대한 답: (가) 게이지는 막기 · 받아넘김을 센다 — 디아만테는 늘 셋을 치고 셋을 다 막으면 버릇(한 걸음 · 단발)이 오니 한 바퀴 4합, 8합은 두 바퀴다. 그녀가 물러나 멀리에 있는 동안의 빈 시간은 봇 줄(판 길이 · `hold` 줄)로 잰다. (나) `-Patient` 봇은 게이지가 차기 전에 치지 않고, 따라붙기(전진)는 칼을 대는 것이 아니라 감점이 없다 — 다 찬 뒤에 따라붙는지는 시간 초과 수로 본다. (다) 사연은 "쫓지 마라"를 말하지 않는다 — 따라붙어도 값을 치르지 않고, 104의 막는 법이 "따라붙어라"를 이미 말한다(빠지기 줄은 BACKLOG 104-1).
- **봇 단계 셋**(1단 — 늘 해냄 108일차, 60판 · `-Opening 3` · `-Nine` · `-Habits`): `purse7`(`-Patient`) · `purse7rash`(`-Patient` 없음 — 먼저 댄 칼) · `purse7tiers`(`-Tier 1,2` · `-Patient` — 늦은 손 fail 137일차는 2단, 수만 적음). 출력 거름 `^(stat|score|hold|parts|habit),`.
- **띠**(`purse7`): ① 평균 판 길이 30~150초 · 시간 초과 6판 이하(원칙 1 · 제한 150) ② 평균 점수 80 이상 · 100점 판 30 이상 ③ 버릇 "한 걸음" 판당 1.0 이상(판의 박이 실제로 돈다) ④ `hold` 줄에서 게이지가 다 찬 판 54 이상. `purse7rash`: 평균 점수가 `purse7`보다 15 이상 낮다. `purse7tiers` 2단: 평균 150초 안 · 시간 초과 10% 이하.
- **사다리**(최대 두 걸음, 한 걸음마다 세 단계를 다시): ① 띠 ① · ④에 못 미침 → `blocks_needed` 8 → 7(사연 "여덟" → "일곱" — 메인이 글을 고침) ② 그래도 → 자세 칸 7 → 6. 두 걸음 뒤에도 못 미치면 값을 두 걸음 뒤로 두고 BACKLOG 105-1 · 판 S-L-4 덧물음으로 넘긴다(멈추지 않음). 띠 ② · `purse7rash`만 못 미치면 사다리 없이 보고한다(봇의 한계일 수 있음).
- `verify.ps1`의 세 곳(2845) + 출력 거름 한 줄 + 머리 주석 한 줄(ASCII). 봇 단계는 `impact.psd1`에 넣지 않는다(장 열쇠 봇 단계의 관례 — `sheath` · `nino4`도 없음).

### 2852. 디아만테 단의 날(104 넘김 — 조건부)

- C3 W의 늘 해냄 손에서 7장 첫날(열쇠가 처음 선 날)이 **108**이면 그대로. 다르면 `opponent_16.tres`의 `from_day` 넷을 같은 21일 간격(첫 얼굴 + 21 · 42 · 63 · 84)으로 옮기고 T457 ②의 기대 값 · 노트 "칼과 사연"의 날 · 이벤트 골든의 디아만테 네 줄을 함께 고친다(C3).
- 늦은 손(half 117 · fail 137 어림)은 그날의 단으로 처음 만난다(fail은 2단 — 1막 상대 · 자노비와 같은 꼴). `purse7tiers`가 2단을 잰다.

### 2853. UI 장 셋(**메인이 대신 고름** — 2813의 꼴)

- 새 장 셋(`tests/ui_shots.gd` — `CH6_ID`(2623행) 근처의 6장 열 꼴, 실제 일정 · 저장 표시로 짓는다): `counter-ch7-key`(7장 첫날 카운터 — 꼬리표 " · 이야기 2막 2장", 갈래 `watched`의 둘째 문단), `closing-ch7-open`(7장이 열린 폐점 — 머리 "이야기 — 2막 2장 「법정에 못 가는 사람들」"), `closing-ch7-kept`(7장 해낸 끝 — 끝 글 + 증인 줄 둘). 글이 잘리면 `push_error`(storyfit 명단에 셋). `run_ui_shots.ps1` `$count` 168 → **171**, check의 UI 묶음 175 → 178.
- 6장 장(`closing-ch6-kept` 등)에 다음 장 진행 줄이 서는 DIFF는 C1에서 받는다(작업 0 ④가 이름을 적음).

### 2854. 테스트 하나를 새로, 커밋 다섯(**메인이 대신 고름**)

- **T459**(`tests/chapter_tests.gd`, T455의 꼴 — 그 줄 뒤): 7장 데이터 — ① 장(id · 제목 · 열쇠 · 곁 하나 · `act` 2 · `retry_limit` 0 · 문 칸 · 갈래 둘의 꼴과 차례 · 끝 글 셋에 "판관"이 들고 "이레네"가 하나 이상 · `kept` · `failed` 끝 글에 "누가 냈는지까지" · 증인 줄 둘의 표시와 `ends` · 글 한도 `text_problems` · 아라비아 숫자 · 큰따옴표 없음) ② 이야기 칸(열쇠 2 · 2 · 0, 곁 0 · 2) ③ 의뢰(열쇠 받아 주기 · 칸 값(2851 뒤의 값) · 16 · 안뜰 · `nella.png` · 의뢰인 글이 `washer_ledger`와 같음 · `duel_music` · `sets_flags == ["diamante_met"]` · 나머지 플래그 · 짝 없음 / 곁 대련 3 · 14 · 골목 · `tomaso.png` · 의뢰인 글이 `porter_price`와 같음 · 플래그 없음) ④ 사연(열쇠 한 문단 · "한 걸음"과 "받아 준" · 열쇠 + 가장 긴 갈래 280자 안 / 곁 두 문단 · 첫 문단에 "옛 상처" · 둘째 문단에 "피는") ⑤ 소식 둘(id · `after_chapter` circuit · `wait_days` 5 · 16 · 표시 빔 · ①에 "이레네" · ②에 "우고") ⑥ 조합은 T404 꼴(둘까지).
- 나머지는 기존 테스트의 표 · 단언 고침이다(작업 0 ③의 닫힌 목록).

## 글의 초안

구현자가 글자 그대로 넣는다. 길이는 손으로 센 어림이고 한도(`StoryText` — 제목 12 · 형편 40 · 사건 글 120 · 사연 280자 문단 둘 · 증인 줄 60)와 T117 · T349 ④ · T459가 잰다. 넘치면 메인이 줄인다(뜻 · 귀띔 낱말 · 복선 구절은 남긴다). 넬라는 해요체(-대요 · -거든요), 토마소는 낮춘 합쇼체("영감님"). 지킬 것: 큰따옴표 · 아라비아 숫자 · 화면의 말 없음, 피를 그리지 않음, "위"는 이름 없이, 판관은 말 · 기록으로만, 디아만테는 누구에게 부림받지 않는 "판마다 사는 칼"(청부 · 배후 없음), 6장의 끝을 단정하지 않음(갈래만 말함), 토마소의 1막 판(`first_blood_poor` · `porter_price`)을 단정하지 않음.

**7장 `chapter_07.tres`**
- 제목: "법정에 못 가는 사람들"
- 형편(약 26자): "법정 안뜰 기록인 탁자에 판값 장부가 펼쳐졌다."
- 열림(약 62자): "문을 닫을 무렵, 세탁부 넬라가 빨래 삯을 모은 주머니를 두고 갔다. 법정 안뜰의 판을 맡아 달라는 말뿐이었다."
- 해낸 끝(약 85자): "디아만테는 받아 준 합을 다 세고, 진 쪽 줄에 제 이름을 먼저 댔다. 판값은 장부에 적습니다, 누가 냈는지까지. 판관 이레네가 그 장부를 베껴 갔다."
- 못 해낸 끝(약 80자): "빨래터 자리는 길드 명부에 올랐다. 디아만테는 판값은 장부에 적습니다, 누가 냈는지까지, 하고 칼을 거두었다. 판관 이레네는 그 판도 적었다."
- 거절한 끝(약 68자): "가게는 법정 안뜰의 판을 돌려보냈다. 넬라와 아낙들은 길드 회관 앞에 섰고, 판관은 그 이름들도 적어 갔다고 한다."
- 갈래 `watched`(6장 `kept`, 약 50자): "판관이 지난번 광장 판을 장부 첫 줄에 적었대요. 이 가게 판이라면 안뜰에서도 적겠대요."
- 갈래 `base`(약 49자): "판관은 법정 안뜰 의자에도 앉는대요. 이긴 쪽도 진 쪽도, 판값 낸 쪽까지 다 적는대요."
- 증인 줄 `story.end.circuit.kept`(약 33자): "판관 이레네는 끝을 보지 않은 판만 장부에 따로 베껴 두었다."
- 증인 줄 `knot.town_gown`(약 32자): "법학부 학생 페루초는 법정 편 자리에서 합을 끝까지 세었다."

**열쇠 `purse_nella.tres`**(사연 한 문단, 약 207자 — 가장 긴 갈래를 끼워 약 259자)
- 사연: "세탁부 넬라예요. 칙령 초안이 붙자 견직 길드가 빨래터 자리 다툼을 법정으로 가져간대요. 우린 법정 갈 돈이 없어서 아낙들 삯을 모아 법정 안뜰의 판 하나를 얻었어요. 길드는 법정 대리 투사 디아만테를 샀고요. 그 여자 칼을 여덟 합 다 받아 준 다음에 이겨 주세요. 먼저 치면 길드가 그것부터 적어요. 그 여자는 칼이 세 합 내리 막히면 한 걸음 물러서며 낮게 벤대요."
- 해냄: "다 받아 주고 이기셨어요. 그 여자가 판값 낸 쪽까지 적으래요. 아낙들 삯이에요."
- 돌려보냄: "알겠어요. 아낙들하고 길드 회관 앞에라도 서 볼게요."
- 못 해냄: "빨래터 자리가 길드 명부에 올랐대요. 모은 삯은 아낙들한테 돌려줘야겠어요. 드릴 돈이 없어요."
- 부분: "이기긴 했는데 먼저 쳤다고 한 줄 적혔대요. 길드가 그걸 들고 다녀요. 좀 깎을게요."
- 흥정 받음: "아낙들한테 한 번 더 걷어 볼게요. 그 대신 다 받아 준 다음이에요."
- 흥정 거절: "법정 갈 돈이 없어서 온 거예요. 처음 값으로 해 주세요."
- 2851 사다리로 `blocks_needed`가 바뀌면 사연의 "여덟"만 그 수로(메인).

**곁 `purse_tomaso.tres`**(사연 두 문단, 약 226자)
- 첫 문단(귀띔은 끝 문장): "품팔이 토마소입니다. 칙령 초안이 붙자 성문 밖 상단이 짐꾼들 삯 다툼을 다 법정으로 가져가겠답니다. 품팔이 열둘이 법정 문턱도 못 넘으니, 다툼을 모아 판 하나로 가져왔습니다. 상단 호위로 선 길잡이 우고 영감님은 칼 팔을 세 번 스치면 옛 상처를 감싸고 발목을 베십니다."
- 둘째 문단: "피는 보지 말아 주십시오. 피가 나면 상단이 그걸 들고 법정에 갑니다. 세 번 무너뜨리기만 하면 삯은 이 판으로 셈한다 했습니다."
- 해냄: "영감님이 세 번 주저앉고 상단 장부를 덮으셨습니다. 피 한 방울 없이, 도둑 소리도 없이요. 품팔이들 삯입니다."
- 돌려보냄: "…알겠습니다. 다툼은 다시 하나씩 흩어지겠지요."
- 못 해냄: "영감님은 끝까지 서 계셨습니다. 상단은 장부를 들고 법정으로 갔습니다. 이 돈은 못 드립니다."
- 부분: "무너지긴 하셨는데 세 번은 아니었습니다. 모자란 만큼 덜어 주십시오."
- 흥정 받음: "열둘이 한 닢씩 더 내겠답니다. 좋습니다, 그 값으로 하지요."
- 흥정 거절: "품팔이 열둘의 삯을 모은 겁니다. 처음 값으로 해 주십시오."

**소식**
- `circuit_draft`(약 55자): "판관 이레네가 광장 게시판에 칙령 초안을 붙이게 했다고 한다. 사사로운 다툼은 법정으로 가져오라나."
- `gate_escort`(약 50자): "성문 밖 길잡이 우고가 순례 상단의 호위로 붙었다고 한다. 짐꾼 삯은 이제 상단 장부대로라나."

## 작업 목록

구현은 Sonnet 구현자가 한다(묶음 하나에 새로 하나 — 경로 · 계획 버전 · 앞 묶음의 diff 요약을 넘긴다). 메인은 diff를 보고 `tests/check.ps1`을 전경으로 돈다. 골든 쓰기 · 봇 단계 · 이벤트 골든처럼 check 밖의 Godot 부름은 verifier(차례 `story-096e2` — 메인이 먼저 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-096e2\tests\wait_turn.ps1 -Name story-096e2 -MaxWaitSec 0`을 백그라운드로 걸어 TURN을 받고 같은 이름을 넘긴다, 끝나면 실패해도 `-Release`, 폴링 · `sleep` 금지, 출력은 스크래치패드의 UTF-8 파일, 스크립트는 절대 경로). 눈 판정은 새 `sonnet` 하위 에이전트가 장 경로를 받아 판정 줄만 돌려준다(메인은 장을 Read하지 않는다).

- **확인 한 줄**: `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn story-096e2 -Budget 450`(작업 나무에서, timeout 600000). `CHECK: PARTIAL`이면 같은 명령을 다시. 기대 요약은 묶음마다 아래에.
- **구현자에게 줄 것**: 불러온 자원은 고치지 않는다. 새 이름은 Grep해 겹치지 않게. `.tres`의 `load_steps`와 ext_resource · sub_resource id를 맞추고 1행 띄어쓰기를 지킨다(`load_steps=NN format=3`). 새 파일은 본뜰 파일(아래)의 칸 차례를 따른다. 편집은 파일 하나 · 몇 줄씩 작게, Edit로 고친 뒤 다시 Read하지 않는다. 작업 나무 밖의 파일은 고치지 않는다. 떨어진 단언은 고치지 말고 보고한다. 글은 "글의 초안"을 글자 그대로. 찍는 줄(`walk,` · `digest,` · `walksum` · `stat,` 등)의 꼴은 바꾸지 않는다. 범위 밖은 고치지 않고 보고만. 30KB 넘는 파일(`tests/ui_shots.gd` · `tests/verify.ps1`)은 Grep으로 자리를 찾아 그 범위만 읽는다.

### 작업 0 — 바탕(메인)

| # | 할 일 | 결과 |
|---|---|---|
| ① | 작업 나무 `git status`가 깨끗하고 가지가 `story-105`(c0bf002에서 냄)인지, 다른 가지 · 작업 폴더에 105의 진행분이 없는지(`git branch -a --list "*105*"`) 보고 바탕 커밋 `<B>`를 적는다. story-104 C5 트리의 `-Full -Long` OK가 믿는 바탕이다 | `<B>` |
| ② | Grep(`docs/` 밖): 결정 2846~2854(`docs/DECISIONS.md`), `"T459"`, `purse` · `purse_nella` · `purse_tomaso` · `diamante_met` · `watched` · `circuit_draft` · `gate_escort` · `purse7` · `counter-ch7-key` · `closing-ch7-open` · `closing-ch7-kept` · `CH7_ID`. 조합: `opponent_16`을 가리키는 의뢰 가운데 받아 주기 0, `opponent_14`를 가리키는 의뢰(계획을 쓸 때 `relic_1` · `relic_4` · `porter_price` · `bet_hand` · `physician_2`) 가운데 대련 0 | 모두 0. 조합이 0이 아니면 멈추고 메인이 2846 · 2848을 다시 고른다 |
| ③ | 고칠 테스트의 닫힌 목록: Grep(`tests/`) `chapters.size() == 6` · `"장 여섯"` · `real.size() == 6` · `"circuit"` · `REAL_ORDER` · `REAL_GATES` · `KNOT_TARGET` · `CHAPTER_IDS` · `MIN_DAYS` · `MIN_DONES` · `NEW_FACES` · `PORTRAITS` · `NO_PORTRAIT` · `ASSIGNED` · `CROSSOVER` · `ROW_COUNT` · `== 159` · `grave` · `CH6_ID` · `2막 1장`. 계획을 쓸 때 안 것: `story_tests.gd` 296(장 일곱 · 차례) · 299(`chapter_of`에 두 이야기) · 1265(`REAL_GATES` `"purse": [20, 12, 108, 22, 142, 0]`) · 1269(`KNOT_TARGET` `"purse": 0`) · 1270(`REAL_ORDER`), `story_save.gd` 14(`CHAPTER_IDS`)와 `MIN_DAYS` · `MIN_DONES`(108 · 12), `long_frame_tests.gd` 179(`== 7`) · 233(`circuit` · `purse`가 `act` 2) · T418(" · 이야기 2막 2장"), `story_screen_tests.gd` 901(T441 — `purse` 두 줄), 의뢰 트리 159 → 161(`provoke_tests.gd` 270 · `sequence_tests.gd` 193 · `timed_tests.gd` 239), `score_script_tests.gd` 19, `audio_tests.gd` 1350~1357, `story_tables.gd`(`NEW_FACES` · `CROSSOVER`), `counter_art_tests.gd`. `story_save_main.gd` 129(`circuit` — 2812의 저장 날 확인)는 그대로여야 한다 | C1에서 고칠 줄의 닫힌 목록 |
| ④ | UI: `ui_shots.gd`에서 실제 일정으로 6장 끝 뒤 상태를 짓는 장(`CH6_ID` 둘레 · `closing-ch6-*`)을 Grep해 7장이 들면 진행 줄이 서는 장을 센다. 의뢰인 찍기(`run_client_shots.ps1`)의 목록이 일정의 의뢰를 도는지 본다 | C1 · C4 UI DIFF 기대의 장 이름 · 의뢰인 찍기 수 |
| ⑤ | 읽기: `data/day_schedule.tres`의 `tales`에서 `circuit_prudenza`의 자리와 `news` 배열의 끝(`boar_feast`), `load_steps`. `tests/verify.ps1`의 `sheath` 세 곳(84 · 122 · 202행)과 출력 거름(482 · 493행)의 꼴, 봇 단계만 돌리는 인자(`-Stats -StatsOnly -Only …` — 머리 주석에서 확인) | 2847 · 2850의 자리, C2의 명령 |
| ⑥ | `tests/impact.psd1`: 새 데이터 파일(`data/story/chapter_07.tres` · `data/tales/purse_*` · `data/commissions/story/purse_*` · `data/story/news/circuit_draft.tres` · `gate_escort.tres`)이 고르는 단계(장 · 걷기 골든 · UI 장)와 `chapter_tests.gd`의 조각 | C1 · C3 · C4의 `impact.psd1` 줄 |

### C1 — 7장 데이터 · 소식 · 표 · 골든(구현자 A + 구현자 B + verifier)

| # | 누가 | 파일 | 할 일 |
|---|---|---|---|
| C1a | 구현자 A | `data/story/chapter_07.tres`(새 — `chapter_06.tres`의 꼴) · `data/tales/purse_nella.tres` · `data/tales/purse_tomaso.tres`(새 — `circuit_adele.tres` · `circuit_prudenza.tres`의 꼴) · `data/commissions/story/purse_nella.tres`(새 — `circuit_adele.tres`의 꼴에 `HoldCondition` 서브 자원은 `washer_ledger.tres`의 칸, 흥정 대답 둘 · `sets_flags`) · `data/commissions/story/purse_tomaso.tres`(새 — `circuit_prudenza.tres`의 꼴에 `SparCondition` 서브 자원은 `chains/physician_1.tres`의 칸, 그림 `tomaso.png`, 흥정 대답 둘) · `data/story/news/circuit_draft.tres` · `data/story/news/gate_escort.tres`(새 — `bastiano_after_kept.tres`의 꼴) · `data/day_schedule.tres`(장 한 줄 · 이야기 두 줄 · 소식 두 줄, `load_steps`) | 2846~2850의 칸, "글의 초안" |
| C1b | 구현자 B(새로) | `tests/story_tables.gd`(`NEW_FACES`에 `opponent_16` 한 줄 · `CROSSOVER`는 T238이 요구할 때만) · `tests/story_save.gd`(`CHAPTER_IDS` · `MIN_DAYS` · `MIN_DONES` 칸 하나씩 — `-Chapter 7` 저장은 두지 않는다) · `tests/story_tests.gd`(296 · 299 · T407 표 셋) · `tests/long_frame_tests.gd`(179 · 233 · T418) · `tests/story_screen_tests.gd`(T441 `purse` 두 줄 · 둘 다 이름 든 인물) · `tests/counter_art_tests.gd`(`PORTRAITS`에 `purse_nella` · `purse_tomaso`, `ASSIGNED`가 있으면 그 꼴) · `tests/audio_tests.gd`(T6173 `grave`에 `purse_nella.tres` 한 줄) · `tests/score_script_tests.gd`(T490 네 줄 · `ROW_COUNT` 146 → 150) · 의뢰 트리 159 → 161(셋) · `tests/impact.psd1`(작업 0 ⑥) · 작업 0 ③의 나머지 | 아래 T490 줄, 2849의 표 |
| C1c | verifier | `tests/golden/` 넷 | 아래 "골든 다시 쓰기" |

- **T490 네 줄**(`score_script_tests.gd` — 같은 조건의 앞 줄을 본뜸): `purse_nella` 해냄 `held` → 100 · 실수 `rash` → 65(먼저 댄 칼 35 — `washer_ledger`의 값, `watch_gown` 줄의 꼴) / `purse_tomaso` 해냄 → 100 · 실수 → 50(`physician_1`의 두 줄과 같은 대본 · 끝). 띠가 다르면 구현자는 고치지 말고 보고한다.
- **먼저 check**(골든 쓰기 전): check 한 줄 → 기대는 걷기 골든 단계만 DIFF, 나머지 ALL PASS, UI는 작업 0 ④의 장만 DIFF. 다른 것이 떨어지면 C1b를 고친다(T428 ② · T239 ③이 떨어지면 2849의 "테스트 코드 0줄"이 틀린 것 — 멈추고 메인이 `_face_errors`의 갈래를 읽어 `tests/`만 고친다).
- **골든 다시 쓰기**(verifier, 한 번에 하나): ⓐ `tests/golden/`의 `story_walk_100.txt` · `tale_walk_100.txt` · `tale_walk_100_nostory.txt` · `story_walk_500.txt`를 스크래치패드 `gold105\before\`에 베낌 ⓑ `tests\run_story_walk.ps1 -Mode base -WriteGolden` ⓒ `-Mode base -NoStory -WriteGolden` ⓓ `-Mode base -Hands always -WriteGolden` ⓔ `-Mode base -Long -Hands always -WriteGolden` ⓕ `tests\golden_day_diff.ps1 -Before <스크래치패드>\gold105\before -After tests\golden -MinDay 85 -SkipFrame` → `golddays` 줄 넷과 `RESULT` 줄. 기대: `tale_walk_100` · `tale_walk_100_nostory` SAME, `story_walk_100` · `story_walk_500`은 85일차 앞 다름 0(frame 칸 밖). **85일차 앞에서 frame 칸 밖이 다르면** 멈추고 메인이 까닭을 찾는다(소식의 날 · 일정 자리 — 위험 R4).
- **확인**: check 한 줄을 `-Long`과 함께 한 번(`... -Budget 450 -Long`) → `CHECK: OK`. 기대: tests 수 그대로 ALL PASS, `INFO T441`의 `purse` 줄 끝이 `…/2`, `INFO T424`에 diamante · ferruccio · nella · tomaso · irene · ugo 판 수가 늚, `INFO T404` 둘인 열쇠 수가 바탕과 같음, 걷기 골든 넷 SAME, OLD14 골든 SAME, UI DIFF는 작업 0 ④의 장뿐(받음), `storylong` 로그를 메인이 C3 W에 쓴다. `git diff --stat <B> -- scripts/` → 빈다. 커밋 C1(골든 넷 포함).

### C2 — 받아 주기 × 디아만테의 봇 띠(구현자 C + verifier)

| # | 누가 | 파일 | 할 일 |
|---|---|---|---|
| ① | 구현자 C(새로) | `tests/verify.ps1` | 2851 — 단계 셋 `purse7` · `purse7rash` · `purse7tiers`를 세 곳(`-Stats` 단계 목록 · 단계 → 스크립트 표 `run_duel_stats.ps1` · `$extra` — `sheath` 줄의 꼴에 `-Commission res://data/commissions/story/purse_nella.tres -Opening 3 -Nine -Runs 60 -Habits`, `purse7` · `purse7tiers`에 `-Patient`, `-Tier`는 1 / 1 / `1,2`)에, 출력 거름 한 줄(`^(stat|score|hold|parts|habit),`), 머리 주석 한 줄(ASCII) |
| ② | verifier | — | `tests\verify.ps1 -Stats -StatsOnly -Only purse7,purse7rash,purse7tiers`(작업 0 ⑤가 확인한 인자) → UTF-8 파일. 메인이 2851의 띠와 견준다 |
| ③ | 구현자 C(같은 호출 또는 새로 — 사다리를 밟을 때만) | `data/commissions/story/purse_nella.tres` · `tests/score_script_tests.gd`(`held` · `rash`는 8합이라 7합이어도 띠가 같은지 보고) | 2851 사다리 한 걸음, 사연의 "여덟"은 메인이 |

- 사다리를 밟으면 ②를 다시(한 걸음마다 한 번). 두 걸음 뒤에도 띠 밖이면 값을 두고 BACKLOG 105-1로(멈추지 않음).
- **확인**: check 한 줄 → `CHECK: OK`(verify.ps1이 Full 목록이라 넓게 돈다 — 기대: ALL PASS · 골든 SAME). 봇 띠 표(단 · 평균 초 · 시간 초과 · 평균 점수 · 100점 판 · 한 걸음 판당 · 게이지가 다 찬 판)를 C5 보고서에. 커밋 C2.

### C3 — 걷기 읽기 · T459 · 단의 날 · 이벤트 골든(메인 + 구현자 D + verifier)

1. **W — 걷기**(메인, C1 확인의 `-Long` `storylong` 로그에서 줄 읽기만 — 다시 돌리지 않는다):

| 줄 | 판정 |
|---|---|
| `walkchap` · `walksum`의 손마다 7장(`purse`) 첫날 | always · declinekey · half · halfb는 142 앞, fail · failhurt는 142 이하(목표 2). 늘 해냄 · 반반이 142(늦어도)로 열면 위험 R1 |
| `bandact,<손>,2,circuit,…`(막 2 첫날) · `bandact,<손>,1,…` · `bandend` · `ending=` · `ch5=` | 105 앞과 같음(6장 · 막 1 그대로). 막 2 끝 줄의 `EARLY`는 무시 |
| `walksum`의 `sides=`의 `purse_tomaso:<첫날>/…` | 손마다 7장 첫날 + 2 |
| always의 7장 첫날 | 2852 — 108인가 |

2. **구현자 D**(새로 — W의 값 · C1 · C2 diff 요약을 넘긴다):

| # | 파일 | 할 일 |
|---|---|---|
| ① | `tests/chapter_tests.gd` · `tests/impact.psd1`(작업 0 ⑥의 조각) | T459(2854) — 목록의 T455 줄 뒤에 한 줄, ③의 칸 값은 C2 뒤의 값 |
| ② | (W에서 always 첫날 ≠ 108일 때만) `data/opponents/opponent_16.tres` · `tests/sixteenth_opponent_tests.gd`(T457 ②의 기대) | 2852 — `from_day` 넷을 같은 21일 간격으로 |

3. **이벤트 골든**(verifier — BACKLOG 104-6을 함께): `tests\run_event_digest.ps1` → 기대 `EVENT DIGEST OK 64 skipped 0`. ②를 했으면 메인이 디아만테 네 줄만 새 출력으로 바꾼 뒤 다시 돌려 OK(골든은 같은 C3 커밋에).
4. **확인**: check 한 줄 → `CHECK: OK`. 기대: tests +1(T459) ALL PASS, 골든 SAME. 커밋 C3.

### C4 — UI 장 셋(구현자 E)

| # | 파일 | 할 일 |
|---|---|---|
| ① | `tests/ui_shots.gd` · `tests/run_ui_shots.ps1` · `tests/impact.psd1` | 2853의 새 장 셋(`CH6_ID` 둘레의 6장 열 꼴 — 실제 일정 · 저장 표시로 짓고, storyfit 명단에 셋), `$count` 168 → 171과 머리 주석 한 줄, `impact.psd1`의 7장 파일 · 이야기 · 의뢰에 세 장 이름 |

- **확인**: check 한 줄 → `CHECK: OK`. 기대: UI 묶음 178장, 오류 줄 0, NEW 셋, 기존 장 DIFF 0(C1에서 받음).
- **눈 판정**(새 `sonnet` — check의 UI 출력 폴더에서 새 장 셋): (가) `counter-ch7-key`의 꼬리표가 "이야기 2막 2장"이고 사연 둘째 문단(갈래)이 잘리지 않음 (나) `closing-ch7-open`의 머리가 "2막 2장 「법정에 못 가는 사람들」"이고 제목 · 열림 글이 잘리지 않음 (다) `closing-ch7-kept`에 끝 글과 증인 줄 둘이 서고 겹치지 않음. 판정 줄만. 커밋 C4.

### C5 — 문서(메인)

- `docs/DECISIONS.md` 2846~2854 한 줄씩(실행 줄: W의 손마다 7장 첫날 · 곁 첫날, 봇 띠 · 사다리 걸음, 단의 날).
- `docs/rules/commissions.md`: 61행(장의 손님 — 실제 일정에 2막 2장(7장): 「법정에 못 가는 사람들」 · id `purse` · `act = 2` · 열쇠 세탁부 넬라의 받아 주기 × 디아만테(안뜰 — 첫 얼굴, 표시 `diamante_met`) · 곁 품팔이 토마소의 대련 × 우고(첫날 + 2) · 문 20 · 12 · 108 · 22 · 142 · 갈래 `watched` → `base` · 증인 줄 이레네 · 페루초 · 6장 뒤 소식 둘), 63행(장 데이터 규칙 ③의 예외 — "새 얼굴의 첫 판인 장 이야기(열쇠 · 곁)").
- `docs/story/characters.md`: `## nella` · `## tomaso` S2 → 〔판〕(7장 열쇠 · 곁, 나오는 판), `## ferruccio` S2 → 〔판〕(7장 증인 줄 — 나머지 "피 없이 닫는 판"의 증인은 3막 S3로), `## diamante` 겉 · 속 · 약점 → 〔판〕 또는 〔비침〕(7장 사연 · 끝 글), S0 · S1 → 〔비침〕(노트에만 — 판의 글에 서지 않으면 "〔노트만 → 118〕"), S2 → "7장 열쇠 〔판〕 · 10장 → 118", 놀라움의 복선 자리(7장 끝 글 둘), 칼과 사연의 날(2852를 따름), 나오는 판, `## irene` 속 → 〔비침〕(증인 줄), S0 → 그대로 노트(3막), S2의 "첫 소식은 105"를 끝으로, `## ugo` S2에 "7장 곁의 상단 호위 — 116이 이어받음", `## ines` S2 끝에 "7장 곁은 두지 않음(105 2848)". 수는 C1 check의 `INFO T424`.
- `docs/story/characters-audit.md`: nella · tomaso · ferruccio · diamante · irene · ugo 줄, 배정 줄 "105 — 끝".
- `docs/BACKLOG.md`: 087-1 → "우고 몫 105가 닫음(2850) · 타데오 몫 → 119", 101-1 닫음(7장이 들어 6장 끝 카드에 진행 줄), 104-6 닫음(C3 ③), 105-1(사다리가 두 걸음 뒤에도 띠 밖이면 — 없으면 줄 안 만듦), 105-2(7장이 마지막 장인 동안 7장 끝 뒤 카드에 다음 장 줄 · 소식이 없다 — 110이 닫음), 105-3(사용자 결정 ① — 이네스 장 곁 105c).
- `docs/plans/097-act2-roadmap.md` 295행 105 줄에 "끝(…)" 한 구절(이네스 뺌 2848 · 곁 상대 우고 · 무대 안뜰 · 첫 얼굴 문 2849 · 소식 둘 2850).
- `docs/HANDOFF_BOARDS.md`: 판 S-L-4 절에 덧물음 둘 — (차) 받아 주기 × 디아만테: 한 걸음으로 물러난 뒤의 빈 시간이 지루한가, 여덟 합이 셈하는 맛인가 (카) 대련 × 우고: 피 없이 세 번이 우고의 "옛 상처"(팔 스침 셋 → 발목 베기)와 어떻게 얽히는가.
- `docs/PROGRESS.md` 끝 · 보고서 `docs/reports/105-chapter7-purse.md`(check 요약 · 골든 날 견줌 · W 표 · 봇 띠 표 · UI 눈 판정 · 사용자 결정 ① ② ③ · "규칙 갈래에 알릴 파일" · "넘기는 것").
- `CLAUDE.md` 9장 진행 중 ① 줄에 "105(2막 2장 — 7장 `purse`, 디아만테 첫 얼굴) 끝, 다음은 106 · 곁 104b".
- **번호가 바뀌는 커밋 앞**: `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn story-096e2 -Full -Long -Budget 450`을 OK까지(PARTIAL이면 다시). 그 뒤 `docs/HANDOFF.md` 1번 "다음은 106 · 곁 104b · 100b · 101b 시작 가능" 커밋, 멈춰 `/clear`를 청한다(CLAUDE.md 11장).

## 완료 기준

- 목표와 범위 1~8이 모두 확인됨: 끝의 `check.ps1 -Full -Long` `CHECK: OK`(tests +1 ALL PASS · 걷기 골든 넷 SAME · OLD14 SAME · UI 178장 DIFF 0), C3 W 표의 판정이 모두 맞음(손 여섯 7장 첫날 띠 안), C2 봇 띠가 맞거나 사다리 · BACKLOG 105-1로 넘김, `golden_day_diff -MinDay 85 -SkipFrame`의 85일차 앞 다름 0, 이벤트 골든 OK, `git diff --stat <B> -- scripts/` 빈다.

## 위험

- **R1 — 7장이 늦어도로 열림**: 해낸 수 12 · 뜸 22 · `min_day` 108은 098 시험용 7장과 같은 칸이라 첫날도 같아야 한다(2776: 시험용 걷기는 늘 해냄 · 반반 모두 7장을 늦어도 앞에 열었다). 늘 해냄 · 반반이 142로 열면 문 칸을 고치지 말고 멈춰 사용자에게(문 값은 098의 사용자 답).
- **R2 — 받아 주기 × 디아만테가 길다**: 한 걸음으로 물러난 그녀가 멀리에 있는 동안 게이지가 서고, 다 찬 뒤 봇이 따라붙지 않으면 시간 초과가 는다. 2851의 사다리가 받고, 봇 탓(따라붙기 안 함)이면 값은 두고 판 S-L-4 (차)로.
- **R3 — 열쇠의 첫 얼굴 문(2849)**: `_face_errors`의 "날 목록(1~98일차)의 그 상대 판은 문을 요구" 검사는 디아만테 판이 날 목록에 없어 비어 있다. 열쇠를 돌려보낸 손은 디아만테의 되풀이 판을 못 받는다(2807과 같음 — 받아들임).
- **R4 — 1막 · 6장 창에 새는 판**: 새 이야기 둘은 장 이야기라 7장 전에는 서지 않는다. 소식 ①은 6장 첫날 + 5(늘 해냄 85) — 그 앞에서 골든이 frame 칸 밖으로 다르면 일정 자리(작업 0 ⑤)나 소식 칸을 의심한다. 소식이 하루 한 칸을 다툰다면 같은 날의 다른 소식이 밀릴 수 있다(85일차 뒤만 — 받아들임).
- **R5 — 제목 12자**: 한도에 꼭 닿는다. T459 ①이 넘침을 잡으면 "법정 밖의 사람들"(로드맵의 뜻 그대로)로 바꾸고 2847에 적는다.
- **R6 — 대련 × 우고의 손맛**: 우고의 버릇(칼 든 팔을 세 번 스치면 발목 베기)이 "스치기만으로 무너뜨리기"와 맞물린다. 대련은 맞음을 채점하지 않아 판을 망치지는 않지만 봇 단계 없이 T490으로만 본다(새 의뢰의 관례) — 판 S-L-4 (카).
- **R7 — 7장이 마지막 장인 동안**: 7장 끝 뒤 폐점 카드에 다음 장 줄 · 소식이 없다(110까지 — BACKLOG 105-2). 실제 일정 500일 골든의 108일차 뒤가 110에서 다시 바뀐다.

## 규칙 갈래에 알릴 파일

규칙 갈래(R09 — 작업 폴더 `bravi-r02b`)가 이 가지를 받을 때(또는 이 가지가 공용을 받을 때) 부딪칠 곳. C5 보고서와 HANDOFF에 이 목록을 적는다.

- **골든**: `tests/golden/story_walk_100.txt`(85일차부터) · `story_walk_500.txt`(85일차부터), UI 장(`closing-ch6-*`의 진행 줄 · 새 셋 `counter-ch7-key` · `closing-ch7-open` · `closing-ch7-kept`, `run_ui_shots.ps1`의 `$count` 171).
- **표**: `tests/score_script_tests.gd`(T490 네 줄 · `ROW_COUNT` 150 — 규칙 갈래의 줄과 합칠 때 수를 더한다), `tests/story_tables.gd`(`NEW_FACES`의 `opponent_16`), `tests/audio_tests.gd`(T6173 `grave` 목록 하나 더), 의뢰 트리의 수 161(`provoke_tests.gd` · `sequence_tests.gd` · `timed_tests.gd`), `tests/story_tests.gd`(T407 · 장 목록), `tests/verify.ps1`(봇 단계 셋 — 세 곳 + 거름).
- **데이터**: `data/day_schedule.tres`(장 · 이야기 · 소식 — 손으로 합침).
- **조합**: (받아 주기, −, 16) · (대련, −, 14)가 이제 하나씩 — 규칙 갈래가 같은 조합의 판을 더하면 T404. 덧조건 "버릇을 부름 금지"는 디아만테의 판에 어울리지 않는다(104 보고서 79행 — 받아 주기에서 연속 막힘은 늘 찬다).

## 넘기는 것

- **106**(연계 ㉠ ㉡, 88~135일차): 7장 창(108~142)과 겹치는 판의 날 · `walkgap` · `walkqueue`를 7장이 든 걷기로 다시 본다. 로드맵 213행의 곁 수가 하나 줄었다(2848).
- **108**(가게 · 판 S-L-4): 판의 저장 날 — 7장 열쇠 날 아침(늘 해냄 W의 첫날 − 1의 폐점을 치르는 저장, 2812의 꼴로 `ACT_TWO_HANDS`에 7장 줄), 덧물음 (차) (카).
- **110**(8장): 7장 뒤 소식 · 7장 끝 카드의 진행 줄(BACKLOG 105-2), 곁 수.
- **116**(우고 S2): 7장 곁의 "상단 호위로 선 우고"를 이어받는다(칼을 맡기기 전의 얼굴).
- **118**(10장 × 디아만테): (받아 주기, −, 16)이 하나 — 10장이 다시 받아 주기를 고르면 둘이 되어 짝 표(`PAIRED`). 놀라움(판값을 돌려줌)의 복선은 7장 끝 글 둘의 "누가 냈는지까지".
- **119**(타데오 S2): BACKLOG 087-1의 타데오 몫(`physician_queue`를 못 본 이른 손).
- **꼬리에 디아만테 판을 넣는 계획**(112 · 113 가운데): `draper_proxy`에 `requires_flags ["diamante_met"]`(2849 — T428 ②가 잡는다).
