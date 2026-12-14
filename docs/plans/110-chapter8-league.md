# 계획 110 — 2막 3장 「건너편과 한편」(8장 `league` — 열쇠 세라피나 × 자노비 칼 든 팔 유효타만 · 곁 레안드로 × 람베르토 첫 피 · 람베르토의 첫 얼굴 · 7장 뒤 소식 둘)

- 계획 번호: 110 · 버전 **v1.1** · 2026-12-14
- 고침 v1.1(메인, 1회차 design APPROVE · tech REVISE T1): T1 — C1b의 T490 네 줄 자리를 176행(`customs_dice` 루프) 뒤로(`first_ok` · `first_bad` 선언 172~173행 뒤). 권고 둘 반영: 곁 둘째 문단에 "물러서면 따라붙게"(design), C4에 캐시 변수 `_ch8_scheds` 선언(tech).
- 개발 단계: 6단계 뒤의 메인 스토리 묶음(진행 중 ①, 2막 뼈대)이고 9장의 새 단계가 아니다. 로드맵 097 차례표 300행(110 줄). 이름은 099 결정 2780을 따른다(로드맵의 "루도비코" = **자노비**(opponent_15), "체사레" = **람베르토**(opponent_17)). 그림 0장. 메인이 대신 고르는 묶음이라 고름은 결정 번호로 적는다.
- 작업 나무: `C:\godot\bravi-096e2`, 가지 `story-110`(`story-109` fa7d1ad에서 냄). 이 계획의 모든 경로는 그 나무 아래다(`C:\godot\bravi`의 파일은 읽지도 고치지도 않는다).
- 번호: 결정 **2904~2911**, 테스트 **T465**(8장 데이터 — `tests/chapter_tests.gd`). 작업 0 ②가 다시 Grep하고 겹치면 다음 빈 번호를 쓴다.
- `scripts/`는 **0줄**이다(작업 0 ③이 고칠 곳을 `scripts/`에서 찾으면 멈추고 메인이 고른다).
- 믿는 바탕: 109 끝의 `check.ps1 -Full -Long` OK(k1-2e3ed9d — fast 436 · UI 182 · 이벤트 골든 68줄). 바탕 재기는 따로 하지 않는다.

## 사용자 결정 필요(모두 막지 않음 — 기본값으로 가고 보고서 4번에 알림으로)

- **① 8장 열쇠의 조건 = 칼 든 팔 유효타만 × 자노비(로드맵 그대로)**(2904 · BACKLOG 101-3 — **메인이 대신 고름**): 6장 열쇠가 몸통 유효타만이라 2막 열쇠가 6 · 8장에서 같은 꼴(유효타만)이 된다. 이 계획은 8장의 "첫 피"를 곁(레안드로 × 람베르토 — ②)이 맡게 해 장 안에서 꼴을 가르고, 열쇠는 로드맵 · 노트(자노비 S2 "8장 열쇠에서 칼 든 팔")대로 둔다. 다른 길: 열쇠를 첫 피 × 15로 바꾸고 곁을 다른 꼴로(②의 대안 (나) 몸통 유효타만 — 6장과 같은 부위라 권하지 않음). 판 S-L-3의 사용자 결정 ①(BACKLOG 101-2)이 (다)(6장이 첫 피 × 아고스티노)면 지금 꼴이 그대로 맞다. 답에 따라 바뀌는 것: `league_serafina.tres`의 조건 서브 자원 · 사연의 "칼 든 팔" 두 문장 · 정산 한마디 넷 · 해낸 끝 글의 첫 문장 · T490 두 줄 · T465 ③ ④ · 봇 단계 `league8*`의 `-Finisher`.
- **② 곁의 조건 = 첫 피 × 람베르토**(2906 — 로드맵 80행 "몸통 스침도"와 다름, 109 보고서 4번 ④의 대안 (가), **메인이 대신 고름**): 스침도는 가린 줄의 빈틈마다 "흘려보내라"를 강요한다(2897이 `bet_witness`에서 버린 까닭과 같음). 몸통 유효타만은 몸통이 가운데 줄이라 지킨 자리 길 셋 가운데 둘이 가리고, 6장 열쇠와 같은 꼴이다. 첫 피는 노트(람베르토 S2 "첫 피의 판") · 레안드로의 1막 궤적(`count_toll` "첫 피면 족한") · 2막의 주제 낱말과 맞고, "막은 뒤 비운 줄로 쳐라"가 그대로 답이다. 다른 길로 가면 의뢰 한 파일의 조건 · 사연 둘째 문단 · T490 두 줄 · T465 ③ · 봇 단계 `league8side`가 바뀐다.
- **③ 곁의 무대 = 있는 그림 `court`(이름 "안뜰")를 "옛 결투장 터"로 부름**(2906): 새 무대 그림은 2막 범위 밖(2768). 7장이 같은 그림을 "법정 안뜰"로 불렀다.
- **④ `bet_witness`의 문 = `lamberto_met`(이 계획), 꼬리 자리는 113**(2907): 109가 110에 넘긴 몫 가운데 문만 지금 단다(`dance_dawn`의 102 꼴). 꼬리 자리는 T409 ④(꼬리의 되풀이 상대는 끝 단)와 람베르토의 끝 단 248일차가 걸려 113(`tail_c2*` — BACKLOG 102-1과 같은 줄)으로 넘긴다.

## 근거

- **로드맵 097**: 300행(110 — `chapter_08` · 열쇠(세라피나 × 루도비코 칼 든 팔 유효타만) · 곁(레안드로 × 체사레), 매듭 1(㉠) · 완료 기준 "105와 같음" · 검토 둘 · 알림(골든)), 80행(8장 줄 — 「건너편과 한편」 · id `league` · 의뢰소들이 처음 한편이 되어 판관 앞에 "끝을 보지 않는 판"의 본보기 날을 열고 루도비코가 그 날에 도전장 · 열쇠 · 무대 광장 · 곁 "몸통 스침도 × 17(같은 젊은 귀족으로 루도비코를 말리려는 판)" · 갈래 "7장 끝 · `story.oath_bent`"), 85행(열쇠 조건의 차례 — 첫 피 → 받아 주기 → 유효타만 → …, T404를 보고 상대만 바꿀 수 있음), 87행(이레네는 끝 글 · 증인 줄 · 소식으로만), 95행(8장 문 136 · 22 · 172 · 매듭 1 "꼭 맺을 ㉠"), 102행 · 2773(2막 장의 매듭 문 꼴 (a): `requires_knots`에 연계 id, `min_knots` = 그 수), 115행(의뢰소들이 한편이 되어도 새 칸 · 새 화면 0), 278행(장마다 적는 연계 — 8장 [㉠]), 320행(새 상대는 그가 처음 서는 장 바로 앞 — 109 → 110, 그림은 빌린 몸), 255행(판 S-L-5는 113 — 람베르토가 서는 판은 110의 8장 곁 날 아침).
- **`tests/story_walk.gd` 799행 `ACT2_GATES`** `"ch8": [20, 12, 136, 22, 172]`(098 2776이 걷기로 고른 문 값).
- **106**(보고서 75행 · 결정 2865): 8장은 `requires_knots ["letter"]` · `min_knots 1`. ㉠은 손 여섯 모두 124일차에 맺는다(`letter_4` — `knot.letter` · 해내면 `letter_kept`). ㉠의 끝 판 `letter_4`는 다리 스침도 + 멀리로 물러섬 금지 × 자노비.
- **109**(보고서 79~101행): 첫 얼굴 날의 가정 136일차 안팎(단의 날 164 · 192 · 220 · 248은 장 첫날에 맞춘 것이라 8장 곁의 날이 달라도 그대로), `NEW_FACES`의 `opponent_17` 줄은 110(2902 — 곁이라 101의 꼴), 귀띔 낱말 "받아친"(막는 법에 버릇 줄이 없으니 사연의 귀띔이 유일한 자리 — 흐리게 쓰지 않는다), 8장 곁 조건의 경고 · 대안 셋, 사연 둘째 문단에 "막은 뒤를 보라", 조합 (칼 든 팔 유효타만, 칼 든 팔, 17)은 `bet_witness`가 씀, 봇 단계 인자는 그날의 단(136 → 1단 — `lam` 61.9초), 놀라움의 복선 "그다음은 늙은이가 잊었소"는 110이 세움(노트 618행).
- **100 · 101**: 자노비의 귀띔 낱말 "다시 든"(`HINT_WORDS` 15), 단의 날 96 · 110 · 124 · 138(늘 해냄 136일차의 열쇠는 **4단**, 138일차부터 5단), 조합 (칼 든 팔 유효타만 · 칼 든 팔 · 15 — 칼 쪽 가운데 칸, 봇 `-Finisher arm`). 2807(첫 얼굴 문을 곁 의뢰의 `sets_flags` 하나로 — `NEW_FACES`), BACKLOG 101-3(8장을 첫 피 × 15로 바꿀지 — 110이 고름), 100-1(연습 막는 법의 올려 막기 줄 — 판 S-L-3의 답이 요구할 때만, 아직 답 없음).
- **105**(본보기 — 7장): 장 · 이야기 · 의뢰 · 소식 · 일정 · 표 · T459 · 골든(`-SkipFrame`) · 봇 단계 셋 · UI 장 셋 · 문서의 꼴. 보고서: 7장 첫날 always · declinekey 108 · half 117 · halfb 120 · fail · failhurt 142, 곁 + 2, 소식 줄은 걷기 골든의 frame 칸에만 선다, `CROSSOVER`는 T238이 요구한 줄만. BACKLOG 105-2(7장 끝 카드의 진행 줄 · 7장 뒤 소식 — 110이 닫음).
- **인물 노트**(`docs/story/characters.md`): `## serafina` 320(S2 〔노트만 → 110〕 — 칙령 앞에서 처음 이 가게와 한편, 건너편 장부의 "끝을 보지 않은 판"을 걸고 8장 열쇠를 맡김), `## leandro` 406(S2 〔노트만 → 110〕 — 자노비를 같은 젊은 귀족으로 알아보고 다리를 사려던 제 옛 판을 들어 제 입으로 말림, 말씨 "-일세 · -네"), `## zanobi` 577(S2 — 8장 열쇠에서 칼 든 팔), `## lamberto` 607(겉 · 속 · 약점 · S0 · S1 · S2 〔노트만 → 110〕, 놀라움 복선 618), `## irene` 638(S2 — 110이 한 줄), `## prudenza` 652, `## diamante` 592.
- **데이터에서 읽은 것**: `data/story/chapter_07.tres`(장 꼴 — 갈래 · 증인 줄 서브 자원), `data/commissions/story/circuit_adele.tres`(유효타만 부위 조건 · `piazza` · `mus_duel_grave` · 흥정 없음 `haggle_min_stars 0`), `data/commissions/variants/bet_witness.tres`(칼 든 팔 `target_part = 3` · `graze_penalty 0` · `hit_penalty 30` · 귀띔 문장), `data/commissions/story/market_silvio.tres`(`FirstBloodCondition` 빈 서브 자원), `data/commissions/story/purse_nella.tres`(흥정 대답 칸 `haggle_agree_line` · `haggle_refuse_line`), `data/tales/purse_tomaso.tres`(곁 이야기 꼴), `data/story/news/gate_escort.tres`(소식 꼴), 그림 `assets/art/clients/serafina.png` · `leandro.png`(있음). 무대는 `alley` · `court` · `piazza` 셋. 조합: `opponent_15`를 가리키는 의뢰 `dance_dawn`(몸통 유효타만) · `circuit_prudenza`(다리 스침도) · `letter_4`(다리 스침도 + 금지), `opponent_17`은 `bet_witness`(칼 든 팔 유효타만) 하나.
- **코드에서 읽은 것**: `StoryLine.pick_branch`(`story_line.gd` 171행 — 갈래는 차례대로 첫 맞음), 3장이 이미 `bent`(`story.oath_bent`) → `base` 꼴(`chapter_tests.gd` 713행), `StoryText` 한도(제목 12 · 형편 40 · 사건 글 120 · 사연 280 · 문단 둘 · 소식 60 · 소식 id 24 · 증인 줄 60 · 끝마다 둘). 연습 화면은 `requires_flags`를 보지 않는다(`scripts/`의 `requires_flags`는 story · economy · commission 안에만).
- **테스트에서 읽은 것**(고칠 자리 — 작업 0 ③이 닫음): `story_tests.gd` 296(장 일곱 · 차례) · 299(`chapter_of`) · 300(`side_ids`) · 1259~1271(`REAL_GATES` · `REAL_REQUIRES` · `KNOT_TARGET` · `REAL_ORDER`), `story_save.gd` 14(`CHAPTER_IDS`)와 `MIN_DAYS` · `MIN_DONES`, `long_frame_tests.gd` 179(`== 7`) · 188(T418 — 다음 줄에 " · 이야기 2막 3장") · 234(`act` 2 목록), `story_screen_tests.gd` 903(T441 — `league` 두 줄), `score_script_tests.gd` 19(`ROW_COUNT` 186) · 165~170(7장 줄 — 그 뒤에), `second_opponent_tests.gd` 186 · 190(T78 상대 표), `stage_tests.gd` 56~57, `counter_art_tests.gd` 54(`PORTRAITS`), `audio_tests.gd` 1356 둘레(T6173 `grave`), `story_tables.gd` 146(`NEW_FACES` 끝) · `CROSSOVER`, `ui_shots.gd` 197(장 목록) · 2758~2815(7장 열) · 2873(storyfit 접두), `run_ui_shots.ps1` 98(`$count` 172), 의뢰 트리 179(`provoke_tests.gd` · `sequence_tests.gd` · `timed_tests.gd`). T452(`long_frame_tests.gd` 499~512)는 실제 2막 장이 셋(k = 3)이 되어도 9장(시험용)을 보니 그대로 선다.
- **규칙**: `docs/rules/commissions.md` 27행(`FIRST_BLOOD`) · 28행(`TARGET_PART` 유효타만) · 61행(장의 손님) · 63행(장 데이터 규칙 ③의 예외 — "새 얼굴의 첫 판인 장 이야기(열쇠 · 곁)", 2849가 이미 곁을 덮음). 확인 길은 `docs/rules/workflow.md` "확인의 고르기"(105와 같음).
- **R 갈래**: 이 가지는 공용 2c67248까지다. 110은 본 조건 유효타만 · 첫 피만 쓰고 덧조건 0이라 영향이 없다.

## 목표와 범위

이번 작업으로 확인할 결과:

1. **실제 일정에 2막 3장이 선다**: `data/story/chapter_08.tres`(id `league` · 「건너편과 한편」 · `act = 2` · 문 20 / 12 / 136 / 22 / 172 · `requires_knots ["letter"]` · `min_knots 1` · 다시 청함 없음). 화면의 이름 "2막 3장". 7장이 마지막 장이 아니게 되어 7장 끝 뒤 폐점 카드에 다음 장 진행 줄이 선다(BACKLOG 105-2 닫음).
2. **손 여섯이 띠 안에서 8장을 연다**: `-Long`의 `walksum` · `walkchap`에서 8장 첫날이 always · declinekey · half · halfb는 172 앞(문으로), fail · failhurt는 172 이하. 6 · 7장 줄 · 막 1 줄 · `walkknot`은 110 앞과 같다.
3. **8장 사연이 1막의 맹세로 갈린다**: 열쇠 사연의 둘째 문단이 갈래 둘(`bent` — `story.oath_bent` / `base` — 그 밖). 7장의 끝과 ㉠의 끝은 증인 줄(디아만테 · 프루덴차)로 비친다. 이레네는 끝 글로만.
4. **람베르토의 첫 얼굴**: 곁 `league_leandro`(8장 첫날 + 2 — 늘 해냄 138일차 기대)에서 첫 피 × 1단. 정산하면 표시 `lamberto_met`, `Tables.NEW_FACES`의 `opponent_17` 줄이 그 표시를 문으로 갖는다(T428 ② · T239 ③). `bet_witness`가 그 문을 단다. 놀라움 복선 "그다음은 늙은이가 잊었소"가 곁 사연에 선다.
5. **열쇠 칼 든 팔 유효타만 × 자노비(4 · 5단)와 곁 첫 피 × 람베르토(1 · 2단)의 봇 띠가 선다**(2909).
6. **7장 뒤 소식 둘**(105-2의 몫): 의뢰소들이 한편이 되는 말과 옛 결투장 터의 문 — 람베르토를 첫 판 앞에 소개한다.
7. **골든은 7장 뒤 첫 소식 날부터만 다르다**: `story_walk_100` · `story_walk_500`은 `golden_day_diff -MinDay 114 -SkipFrame` OK(114 = 늘 해냄 7장 첫날 108 + 소식 ①의 6일), `tale_walk_100` · `tale_walk_100_nostory` · OLD14 골든 SAME.
8. **장 밖은 그대로**: `scripts/` 0줄, 상대 파일 · 날 파일 0줄, 다른 의뢰는 `bet_witness`의 `requires_flags` 한 칸만. 이벤트 골든 68줄은 상대 파일이 그대로라 돌리지 않는다.

**범위 밖**: 판 S-L-5의 저장 날 · 덧물음 판(113 — 넘기는 것), 8장 뒤 소식(8장이 마지막 장 — `news_problems` ③, 115), `bet_witness` · `dance_dawn` · `draper_proxy`의 꼬리 자리(113), 그림(람베르토 109b · 새 무대), 연습 막는 법의 올려 막기 줄(BACKLOG 100-1 — 판 S-L-3의 답 뒤), 람베르토의 놀라움(115).

## 설계 결정

### 2904. 8장 열쇠 = 건너편 의뢰소 세라피나 · 칼 든 팔 유효타만 × 15 자노비 · 광장(**메인이 대신 고름** — 로드맵 80행 그대로, BACKLOG 101-3의 답, 사용자 결정 ①)

- 조합 (유효타만, 칼 든 팔, 15)은 비어 있다(T404 — 작업 0 ②가 다시 셈). 6장 열쇠(몸통 유효타만)와 꼴이 같지만 8장의 첫 피는 곁이 맡아 장 안의 두 판이 갈린다(2906). 6장 곁 "다리에 줄 하나" → ㉠ 끝 "다리 줄 한 판 더" → 8장 "칼 든 팔에 한 줄"로 자노비가 받는 줄이 몸을 타고 올라간다 — 11장 무장 해제(121)의 앞자리다.
- 날의 단: 늘 해냄 136일차 = 자노비 **4단**(다 연 어깨의 가운데가 높이를 고름), 반반 · 못 해냄 손(139~164) = 5단. 봇 띠(2909)가 둘을 잰다.
- `data/commissions/story/league_serafina.tres`: 「건너편 의뢰소 세라피나」(`ledger_serafina`와 같은 이름 글) · `TargetPartCondition`(`target_part = 3` · `graze_penalty = 0` · `hit_penalty = 30` — `bet_witness`의 칸) × `opponent_15` · `piazza`, 자세 칸 7 · 3, 보수 50 · 팁 25(6장 열쇠와 같은 줄 — 의뢰소들이 모은 판), 평판 `{"accept": 1, "success": 3, "fail": -1, "win": 1}`, `haggle_min_stars = 0`(흥정 대답 없음 — `ledger_serafina` · `circuit_adele`의 꼴), 그림 `serafina.png`, 결투 곡 `mus_duel_grave`(열쇠의 꼴 — T6173 `grave` 목록에 한 줄), 플래그 없음 · 짝 없음. 이야기 `data/tales/league_serafina.tres` — `decline_returns` 2 · `decline_wait_days` 2 · `chapter_wait_days` 0.
- 사연은 열쇠 한 문단(자노비 귀띔 "다시 든"은 끝 문장) + 갈래 문단 — "글의 초안".
- 값 7 · 3은 2909의 사다리가 고칠 수 있다.
- 되돌리기: 쉽다 — 의뢰 한 파일의 칸.

### 2905. 8장 데이터(**메인이 대신 고름**)

- `data/story/chapter_08.tres`(`chapter_07.tres`의 꼴): `id = &"league"`, `title = "건너편과 한편"`, `key_tale = &"league_serafina"`, `side_tales = [&"league_leandro"]`, 문 칸 20 · 12 · 136 · 22 · 172(`ACT2_GATES` ch8 그대로), `min_knots = 1` · `requires_knots = [&"letter"]`(2865 · 2773 — ㉠ 124일차와 136 사이 12일 틈), `requires_flags` 빔, `retry_limit = 0`, `act = 2`.
- 갈래 둘(3장의 `bent` → `base` 꼴, 첫 맞음): `bent`(`requires_flags ["story.oath_bent"]` · `after_chapter` 빔) → `base`(입력 없음). 로드맵 80행의 "7장 끝" 입력은 갈래가 아니라 증인 줄 ①로 받는다(한 문단에 두 갈림을 겹치지 않는다).
- 증인 줄 둘(2779 · 2806 — 끝마다 둘 이하, `ends = ["kept", "failed"]` 둘 다): ① 디아만테(표시 `story.end.purse.kept` — 앞 장의 끝 표시, 노트 "세라피나가 끝을 적어 왔다면, 그녀는 합을 센다") ② 프루덴차(표시 `letter_kept` — ㉠을 해낸 손, 이 장의 매듭).
- 일정: `data/day_schedule.tres`의 `chapters` 끝에 8장, `tales`에 두 이야기를 `purse_tomaso` 바로 뒤에, `news`에 소식 둘(2908)을 `gate_escort` 뒤에, `load_steps` +5. **1행은 지금 `load_steps=274format=3`(띄어쓰기 빠짐)이다 — 고칠 때 `load_steps=279 format=3`처럼 띄어 쓴다**(작업 0 ⑤가 실제 수를 셈).
- 되돌리기: 쉽다(새 파일 일곱 · 일정 다섯 줄).

### 2906. 곁 = 젊은 백작 레안드로 · 첫 피 × 17 람베르토 · 안뜰("옛 결투장 터")(**메인이 대신 고름** — 로드맵 80행 "몸통 스침도"와 다름, 109 경고의 (가), 사용자 결정 ② ③)

- **조건**: 첫 피. 버린 것 — (다) 몸통 스침도: 지킨 자리의 빈틈마다 "흘려보내라"가 답이 되어 "반격만 기다리는 판"(2897의 까닭 그대로). (나) 몸통 유효타만: 몸통은 가운데 줄이고 지킨 자리 길 셋 가운데 둘(`l1_root` · `l_g2`)이 가운데를 가려 끝내는 자리가 자주 막히며, 6장 열쇠와 같은 꼴 · 같은 부위다. 첫 피는 어느 비운 줄이든 받으니 "막은 뒤를 보고 비운 줄로 쳐라" · "빠지면 따라붙어라"가 그대로 답이고, 머리 첫 피(40점)만 덜어 "얼굴은 두게"가 사연의 말이 된다. 조합 (첫 피, −, 17)은 비어 있다.
- **판의 뜻**: 자노비를 말리려는 젊은 백작이 그 스승에게 첫 피까지의 판을 청하고, 늙은 입회인은 옛 절차대로 받는다(노트 람베르토 S2 · 레안드로 S2). 첫 피에서 거두는 스승을 자노비가 본다.
- `data/commissions/story/league_leandro.tres`: 「젊은 백작 레안드로」(`amends_leandro`와 같은 이름 글) · `FirstBloodCondition`(빈 서브 자원 — `market_silvio`의 꼴) × `opponent_17` · `court`, 자세 칸 7 · 3, 보수 50 · 팁 20, 평판 `{"accept": 0, "success": 2, "fail": -1, "win": 1}`, `haggle_min_stars = 2` · 흥정 대답 둘, 그림 `leandro.png`, `sets_flags = ["lamberto_met"]`(2907), 결투 곡 없음. 이야기 `data/tales/league_leandro.tres` — `chapter_wait_days` 2 · `decline_returns` 0.
- 사연 두 문단: 첫 문단 끝에 귀띔 "받아친"(109 — 흐리게 쓰지 않음), 둘째 문단에 "막은 뒤" 읽기와 놀라움 복선 "그다음은 늙은이가 잊었소"(노트 618 — 115가 받음). 레안드로를 처음 보는 손(`story.oath_bent` · `amends_leandro` 없음)에게도 말이 되게 — "남의 다리를 사려던" 일은 모든 손에서 사실(그가 의뢰소를 돌았음)이다.
- 람베르토의 단은 날에 매인다: 늘 해냄 138일차 1단, 못 해냄 손 166일차 2단(164부터).
- 되돌리기: 쉽다(의뢰 · 이야기 한 벌, 장 한 줄).

### 2907. 람베르토의 첫 얼굴 문 = 곁 의뢰의 표시 `lamberto_met`(**메인이 대신 고름** — 2902를 받음, 2807의 꼴 그대로)

- `Tables.NEW_FACES`에 `"opponent_17": {"first_tale": "league_leandro", "gate": "lamberto_met", "decision": 2907}`. `_chain_flags_only` · `_face_errors`는 장 이야기면 열쇠 · 곁을 가리지 않으니 테스트 코드 0줄(105 근거와 같음).
- `data/commissions/variants/bet_witness.tres`에 `requires_flags = PackedStringArray("lamberto_met")` 한 줄(102가 `dance_dawn`에 단 꼴). 일정 밖 · 연습 화면은 그대로(연습 화면은 `requires_flags`를 보지 않는다). 꼬리 자리는 113(사용자 결정 ④).
- 곁을 돌려보낸 손(`decline_returns 0`)은 표시가 없어 람베르토의 되풀이 판이 서지 않는다(2807과 같은 꼴 — 받아들임). 9장의 옛 절차 판(115)은 장 이야기라 문과 상관없이 선다.
- **단의 날은 그대로**(109 넘김): 164 · 192 · 220 · 248은 9~11장 첫날에 맞춘 값이라 8장 곁 첫날(138 기대)과 상관없다. `opponent_17.tres` 0줄 · 이벤트 골든 0줄. 노트 "칼과 사연"의 "136일차 가정"만 C3 W의 실제 날로.
- 되돌리기: 쉽다(표 한 줄 · 의뢰 칸 둘).

### 2908. 7장 뒤 소식 둘(BACKLOG 105-2 — **메인이 대신 고름**)

- 7장이 마지막 장이 아니게 되어 `news_problems` ③에 걸리지 않는다(7장 `retry_limit` 0). 창은 7장 첫날 + 1 ~ 8장 문(늘 해냄 108 → 136).
- ① `data/story/news/league_talk.tres` — 세라피나가 의뢰소들을 돌며 장부를 맞춰 보자 함(8장의 막), `after_chapter = &"purse"` · `wait_days` 6 · `needs_end` "" · 표시 빔. 늘 해냄 114 · half 123 · fail 148.
- ② `data/story/news/yard_gate.tres` — 옛 결투장 터를 지키던 람베르토 노인이 문을 다시 열었고 젊은 귀족 하나가 드나든다(람베르토의 첫 소개 · 노트 S0 · 약점의 비침), `wait_days` 18 · 표시 빔. 늘 해냄 126 · half 135 · fail 160(fail의 8장 164 앞).
- 되돌리기: 쉽다(소식 두 파일 · 일정 두 줄).

### 2909. 봇 띠 셋과 사다리(**메인이 대신 고름** — 105 2851의 꼴, 109 넘김을 받음)

- **봇 단계 셋**(`tests/verify.ps1` — 머리 주석 한 줄 · `-Stats` 단계 목록 · 단계 → 스크립트 표 `run_duel_stats.ps1` · `$extra`의 네 곳(2845 · BACKLOG 104-5) + 출력 거름):
  - `league8` = `-Commission res://data/commissions/story/league_serafina.tres -Opening 3 -Nine -Runs 40 -Habits -Tier 4,5 -Finisher arm` · 거름 `^(stat|score|parts|habit),`
  - `league8keep` = `league8` + `-Guard keep`(다 연 어깨를 쥐고만 버티는 손) · 거름 `^(stat|score),`
  - `league8side` = `-Commission res://data/commissions/story/league_leandro.tres -Opening 3 -Nine -Runs 40 -Habits -Tier 1,2 -Chase 1` · 거름 `^(stat|score|withdraw|cover|habit),`
- **띠**: `league8`(4 · 5단 각각) ① 평균 판 길이 30~150초 · 시간 초과 4판 이하(10%) ② 평균 점수 80 이상 · 100점 판 24 이상 ③ `parts` 줄의 칼 든 팔 유효타 판당 0.9 이상(끝내기가 실제로 팔에 닿음). `league8keep`: 같은 단의 `league8`보다 평균이 길다(버티기의 벌 — 보고만, 띠 아님). `league8side`(1 · 2단 각각) ① 30~150초 · 시간 초과 4판 이하 ② 평균 점수 80 이상. `league8side`의 받아치기 판당 · `cover`의 걸린 몫은 수만 적는다(첫 피는 첫 유효타에서 끝나 버릇이 덜 돈다 — 109의 `lam` 줄과 견줌).
- **사다리**(열쇠만, 최대 두 걸음, 한 걸음마다 `league8` · `league8keep`를 다시): ① 띠 ① · ②에 못 미침 → 자세 칸 7 → 6 ② 그래도 → 회복 3 → 2. 두 걸음 뒤에도 못 미치면 값을 두 걸음 뒤로 두고 BACKLOG 110-1 · 판 S-L-5 덧물음으로 넘긴다(멈추지 않음). 띠 ③만 못 미치면 사다리 없이 보고(봇의 끝내기 자리 한계일 수 있음). 곁은 사다리 없음 — 평균이 30초 아래면 자세 칸 7 → 8 한 걸음만(R6, `league8side`를 다시), 그 밖의 띠 밖은 값을 두고 BACKLOG 110-2 · 판 S-L-5 (자)로.
- 봇 단계는 `impact.psd1`에 넣지 않는다(장 열쇠 봇 단계의 관례 — `purse7`도 없음).

### 2910. UI 장 셋(**메인이 대신 고름** — 2853의 꼴)

- 새 장 셋(`tests/ui_shots.gd` — 2758~2815행 7장 열의 꼴 그대로, 실제 일정 · 저장 표시로 짓는다): `counter-ch8-key`(8장 첫날 카운터 — 꼬리표 " · 이야기 2막 3장", 갈래 `bent`의 둘째 문단 — 두 갈래 가운데 긴 쪽), `closing-ch8-open`(8장이 열린 폐점 — 머리 "이야기 — 2막 3장 「건너편과 한편」"), `closing-ch8-kept`(8장 해낸 끝 — 끝 글 + 증인 줄 둘). 글이 잘리면 `push_error`(storyfit 접두에 `closing-ch8-`). `run_ui_shots.ps1` `$count` 172 → **175**, check의 UI 묶음 182 → 185.
- 앞 장 표시 `_ch8_prior_flags()` = `_ch7_prior_flags()` + 7장 열림(`watched`) · 7장 해냄(`CH7_OPEN_DONE + 1`) · `story.end.purse.kept` · `knot.letter` · `letter_kept` · `story.oath_bent`. `CH8_FIRST_DAY = 136`, `CH8_OPEN_DONE = CH7_OPEN_DONE + 1 + 12`.
- 7장 장(`closing-ch7-kept`)에 다음 장 진행 줄이 서는 DIFF는 C1에서 받는다(작업 0 ④가 이름을 적음).

### 2911. 테스트 하나를 새로, 커밋 다섯(**메인이 대신 고름**)

- **T465**(`tests/chapter_tests.gd`, T459의 꼴 — 목록의 T459 줄 뒤): 8장 데이터 — ① 장(id · 제목 · 열쇠 · 곁 하나 · `act` 2 · `retry_limit` 0 · 문 칸 · `min_knots` 1 · `requires_knots == ["letter"]` · `requires_flags` 빔 · 갈래 둘의 id · 입력(`bent` = `["story.oath_bent"]` · `after_chapter` 빔 / `base` 빔)과 차례 · 끝 글 셋에 "판관"이 들고 "이레네"가 하나 이상 · `kept` 끝 글에 "칼 든 팔" · 증인 줄 둘의 표시(`story.end.purse.kept` · `letter_kept`)와 `ends` · `text_problems` 빔 · 아라비아 숫자 · 큰따옴표 없음) ② 이야기 칸(열쇠 2 · 2 · 0 · `until_day` 0, 곁 0 · 2) ③ 의뢰(열쇠 부위 조건 · 칼 든 팔 · 스침 0 · 유효타 30 · 자세(2909 뒤의 값 — 상수) · 15 · `piazza` · `serafina.png` · 의뢰인 글이 `ledger_serafina`와 같음 · `duel_music` · 플래그 넷 빔 · 짝 없음 / 곁 첫 피 · 자세(2909 뒤의 값 — 상수) · 17 · `court` · `leandro.png` · 의뢰인 글이 `amends_leandro`와 같음 · `sets_flags == ["lamberto_met"]` · 나머지 플래그 빔) ④ 사연(열쇠 한 문단 · "다시 든"과 "칼 든 팔" · 열쇠 + 가장 긴 갈래 280자 안 / 곁 두 문단 · 첫 문단에 "받아친" · 둘째 문단에 "그다음은 늙은이가 잊었소") ⑤ 소식 둘(id · `after_chapter` purse · `wait_days` 6 · 18 · `needs_end` "" · 표시 빔 · ①에 "세라피나" · ②에 "람베르토") ⑥ 조합은 T404 꼴(둘까지) ⑦ `bet_witness.requires_flags == ["lamberto_met"]`.
- 나머지는 기존 테스트의 표 · 단언 고침이다(작업 0 ③의 닫힌 목록).

## 글의 초안

구현자가 글자 그대로 넣는다. 길이는 손으로 센 어림이고 한도와 T117 · T349 ④ · T465가 잰다. 넘치면 메인이 줄인다(뜻 · 귀띔 낱말 · 복선 구절은 남긴다). 세라피나는 "-입니다"와 해요체를 섞고, 레안드로는 하게체("-일세 · -네 · -게"). 지킬 것: 큰따옴표 · 아라비아 숫자 · 화면의 말 없음, 피를 그리지 않음, "위"는 이름 없이, 판관은 말 · 기록으로만, 람베르토 · 자노비는 누구에게 부림받지 않음, 1막의 갈림(맹세 · 궂은일)을 갈래 밖에서 단정하지 않음, 람베르토의 글에 "끝을 본 판" · "마지막 줄"의 뜻을 풀지 않음(놀라움은 115).

**8장 `chapter_08.tres`**
- 제목: "건너편과 한편"
- 형편(약 30자): "광장 판관석 곁에 두 의뢰소의 장부가 나란히 펼쳐졌다."
- 열림(약 66자): "문을 닫을 무렵, 건너편 의뢰소 세라피나가 장부 한 권을 두고 갔다. 본보기 날의 판을 맡아 달라는 쪽지가 끼워져 있었다."
- 해낸 끝(약 88자): "자노비의 칼 든 팔에 한 줄이 났고, 그는 칼을 내려 그 줄을 오래 보았다. 세라피나는 두 가게의 이름을 한 줄에 적었다. 판관 이레네가 그 줄을 베껴 갔다."
- 못 해낸 끝(약 72자): "본보기 날은 자노비의 도전장으로 끝났다. 세라피나는 장부의 그 쪽을 접어 두었다. 판관 이레네는 끝을 보자는 말까지 그대로 적었다."
- 거절한 끝(약 62자): "가게는 본보기 날의 판을 돌려보냈다. 세라피나는 제 칼로 광장에 섰고, 판관은 건너편의 이름만 적어 갔다고 한다."
- 갈래 `bent`(`story.oath_bent`, 약 48자): "백작 댁 일을 해 준 가게라는 것도 제 장부에 있어요. 그래도 이 판은 여기 맡겨요."
- 갈래 `base`(약 45자): "건너편과 이 가게가 같은 편에 서는 건 처음이에요. 장부에도 처음 적는 줄이고요."
- 증인 줄 `story.end.purse.kept`(약 38자): "법정 대리 투사 디아만테는 본보기 날의 합을 제 장부에도 세어 두었다."
- 증인 줄 `letter_kept`(약 35자): "자노비의 누이 프루덴차는 광장 끝에서 동생의 칼 든 팔만 보았다."

**열쇠 `league_serafina.tres`**(사연 한 문단, 약 217자 — 가장 긴 갈래를 끼워 약 266자)
- 사연: "건너편 의뢰소의 세라피나입니다. 의뢰소들이 처음 한편이 되어 판관 앞에 끝을 보지 않는 판의 본보기 날을 열어요. 자노비가 그날에 끝을 보자는 도전장을 냈고요. 걸 것은 우리 장부의 끝을 보지 않은 판들이에요. 크게 흔들린 뒤 칼 든 팔에 깔끔한 한 줄이면 돼요. 다른 데를 깊이 베면 그것도 적혀요. 어깨를 다 열면 막기를 뗐다 다시 올리세요. 두 번 헛치게 하면 곧장 다시 든대요."
- 해냄: "칼 든 팔에 한 줄, 거기서 멈추셨군요. 자노비가 칼을 내렸어요. 이 판은 두 가게 이름으로 적겠어요."
- 돌려보냄: "알겠어요. 본보기 날에는 제 칼로 서지요."
- 못 해냄: "한 줄은 끝내 나지 않았어요. 자노비의 도전장이 그날의 마지막 줄이 됐어요. 값은 없습니다."
- 부분: "팔에 한 줄은 났는데 다른 데도 깊이 베셨어요. 판관이 그 자리도 적었어요. 덜 드려요."

**곁 `league_leandro.tres`**(사연 두 문단, 약 250자)
- 첫 문단(귀띔은 끝 문장): "젊은 백작 레안드로일세. 자노비라는 젊은이가 옛 결투장 터의 람베르토 노인에게 끝을 보는 판의 절차를 배운다네. 남의 다리를 사려던 나라서 그 길을 알지. 노인에게 첫 피까지의 판을 청했더니 옛 절차대로 받겠다더군. 얼굴은 두게. 노인은 두 번 스치면 위에서 크게 받아친다네."
- 둘째 문단: "첫 칼은 늘 아래일세. 막고 나서 보게, 친 자리는 지키고 한 줄은 비워 두거나 치고 물러선다네. 물러서면 따라붙게. 절차를 다 읊다가 마지막 줄 앞에서, 그다음은 늙은이가 잊었소, 하더군."
- 해냄: "첫 피에서 노인이 칼을 거두고 결판이라 하더군. 자노비가 그 절차를 끝까지 보았네. 약속한 값일세."
- 돌려보냄: "그런가. 자노비에게는 내 입으로 다시 말해 보겠네."
- 못 해냄: "노인은 피 한 방울 내주지 않았네. 자노비는 스승의 절차가 옳다고 더 믿겠지. 값은 못 주겠네."
- 부분: "피는 났네만 얼굴이었네. 노인이 그건 절차에 없다더군. 덜 주겠네."
- 흥정 받음: "값이야 얼마든 주지. 그 대신 첫 피에서 멈추게."
- 흥정 거절: "값은 이미 넉넉히 쳤네. 그 값으로 하게."

**소식**
- `league_talk`(약 54자): "건너편 의뢰소 세라피나가 의뢰소들을 돌며 장부를 맞춰 보자 했다고 한다. 판관 앞에 같이 서자나."
- `yard_gate`(약 53자): "옛 결투장 터를 지키던 람베르토 노인이 문을 다시 열었다고 한다. 젊은 귀족 하나가 드나든다나."

## 작업 목록

구현은 Sonnet 구현자가 한다(묶음 하나에 새로 하나 — 경로 · 계획 버전 · 앞 묶음의 diff 요약을 넘긴다). 메인은 diff를 보고 `tests/check.ps1`을 전경으로 돈다. 골든 쓰기 · 봇 단계처럼 check 밖의 Godot 부름은 verifier(차례 `story110` — 메인이 먼저 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-096e2\tests\wait_turn.ps1 -Name story110 -MaxWaitSec 0`을 백그라운드로 걸어 TURN을 받고 같은 이름을 넘긴다, 끝나면 실패해도 `-Release`, 폴링 · `sleep` 금지, 출력은 스크래치패드의 UTF-8 파일, 스크립트는 `C:\godot\bravi-096e2\tests\…` 절대 경로 — BACKLOG 102-4). 눈 판정은 새 `sonnet` 하위 에이전트가 장 경로를 받아 판정 줄만 돌려준다(메인은 장을 Read하지 않는다).

- **확인 한 줄**: `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-096e2\tests\check.ps1 -Turn story110 -Budget 450`(작업 나무에서, 전경, timeout 600000). `CHECK: PARTIAL`이면 같은 명령을 다시. 기대 요약은 묶음마다 아래에.
- **구현자에게 줄 것**: 불러온 자원은 고치지 않는다. 새 이름은 Grep해 겹치지 않게. `.tres`의 `load_steps`와 ext_resource · sub_resource id를 맞추고 1행 띄어쓰기를 지킨다(`load_steps=NN format=3`). 새 파일은 본뜰 파일(아래)의 칸 차례를 따른다. 편집은 파일 하나 · 몇 줄씩 작게, Edit로 고친 뒤 다시 Read하지 않는다. 작업 나무 밖의 파일은 고치지 않는다(세션 폴더 밖이라 고칠 범위를 먼저 한 번 Read). 떨어진 단언은 고치지 말고 보고한다. 글은 "글의 초안"을 글자 그대로. 찍는 줄(`walk,` · `digest,` · `walksum` · `stat,` 등)의 꼴은 바꾸지 않는다. 범위 밖은 고치지 않고 보고만. 30KB 넘는 파일(`tests/ui_shots.gd` · `tests/verify.ps1` · `tests/story_tests.gd` · `tests/chain_tests.gd`)은 Grep으로 자리를 찾아 그 범위만 읽는다.

### 작업 0 — 바탕(메인)

| # | 할 일 | 결과 |
|---|---|---|
| ① | 작업 나무 `git status`가 깨끗하고 가지가 `story-110`(fa7d1ad에서 냄)인지, 다른 가지 · 작업 폴더에 110의 진행분이 없는지(`git branch -a --list "*110*"`) 보고 바탕 커밋 `<B>`를 적는다 | `<B>` |
| ② | Grep(`docs/` 밖, `tests/golden/` 밖): 결정 2904~2911(`docs/DECISIONS.md`), `"T465"`, `league` · `league_serafina` · `league_leandro` · `lamberto_met` · `league_talk` · `yard_gate` · `league8` · `counter-ch8-key` · `closing-ch8-open` · `closing-ch8-kept` · `CH8_ID`. 조합: `opponent_15`를 가리키는 의뢰(계획을 쓸 때 `dance_dawn` · `circuit_prudenza` · `letter_4`) 가운데 칼 든 팔 유효타만 0, `opponent_17`(`bet_witness`) 가운데 첫 피 0 | 모두 0. 조합이 0이 아니면 멈추고 메인이 2904 · 2906을 다시 고른다 |
| ③ | 고칠 테스트의 닫힌 목록: Grep(`tests/*.gd` · `*.ps1` · `*.psd1`) `chapters.size() == 7` · `real.size() == 7` · `"purse"` · `REAL_ORDER` · `REAL_GATES` · `REAL_REQUIRES` · `KNOT_TARGET` · `CHAPTER_IDS` · `MIN_DAYS` · `MIN_DONES` · `NEW_FACES` · `PORTRAITS` · `NO_PORTRAIT` · `ASSIGNED` · `CROSSOVER` · `ROW_COUNT` · `== 179` · `grave` · `CH7_ID` · `2막 2장` · `bet_witness`. 계획을 쓸 때 안 것은 "근거"의 테스트 줄. T238의 `_recurring`(`story_tests.gd` 1000행 둘레)이 "건너편 의뢰소 세라피나" · "젊은 백작 레안드로"를 되풀이 이름으로 잡는지 본다(잡으면 `CROSSOVER` 줄이 C1b에 든다) | C1에서 고칠 줄의 닫힌 목록 · `CROSSOVER` 기대 |
| ④ | UI: `ui_shots.gd`에서 실제 일정으로 7장 끝 뒤 상태를 짓는 장(`closing-ch7-*` · 장 목록을 그리는 장)을 Grep해 8장이 들면 진행 줄이 서는 장을 센다. 의뢰인 찍기(`run_client_shots.ps1`)가 일정의 의뢰를 도는지 본다 | C1 · C4 UI DIFF 기대의 장 이름 · 의뢰인 찍기 수 |
| ⑤ | 읽기: `data/day_schedule.tres`의 1행(`load_steps` — 띄어쓰기 빠짐), `s_ch07` · `t_purse_tomaso` · `n_gate_escort` 자리와 배열 세 줄의 끝. `tests/verify.ps1`의 `purse7` 네 곳(머리 38 · 단계 목록 · 표 · `$extra` 408~410)과 거름(521행)의 꼴, 봇 단계만 돌리는 인자(`-Stats -StatsOnly -Only …` — 머리 주석에서 확인) | 2905 · 2908의 자리, C2의 명령 |
| ⑥ | `tests/impact.psd1`: 새 데이터 파일(`chapter_08` · `tales/league_*` · `commissions/story/league_*` · `news/league_talk` · `yard_gate`)이 기존 글롭 · 접두로 고르는 단계(장 · 걷기 골든 · UI 장)와 `chapter_tests.gd`의 조각. 105는 0줄이었다 | C1 · C3 · C4의 `impact.psd1` 줄(0이면 0) |

### C1 — 8장 데이터 · 소식 · 표 · 골든(구현자 A + 구현자 B + verifier)

| # | 누가 | 파일 | 할 일 |
|---|---|---|---|
| C1a | 구현자 A | `data/story/chapter_08.tres`(새 — `chapter_07.tres`의 꼴, `requires_knots` · `min_knots` 칸만 다름) · `data/tales/league_serafina.tres` · `data/tales/league_leandro.tres`(새 — `purse_nella.tres` · `purse_tomaso.tres`의 꼴) · `data/commissions/story/league_serafina.tres`(새 — `circuit_adele.tres`의 꼴에 조건 서브 자원은 `bet_witness.tres`의 칸, 그림 `serafina.png`) · `data/commissions/story/league_leandro.tres`(새 — `purse_nella.tres`의 칸 차례(흥정 대답 · `sets_flags`)에 조건 서브 자원은 `market_silvio.tres`의 `FirstBloodCondition`, 상대 `opponent_17` · 무대 `court` · 그림 `leandro.png`) · `data/story/news/league_talk.tres` · `yard_gate.tres`(새 — `gate_escort.tres`의 꼴) · `data/day_schedule.tres`(장 한 줄 · 이야기 두 줄 · 소식 두 줄 · 배열 셋 · `load_steps` +5 · 1행 띄어쓰기) · `data/commissions/variants/bet_witness.tres`(`requires_flags = PackedStringArray("lamberto_met")` 한 줄 — `reputation_effect` 뒤, `circuit_prudenza`의 `sets_flags` 자리와 같은 꼴) | 2904~2908의 칸, "글의 초안" |
| C1b | 구현자 B(새로) | `tests/story_tables.gd`(`NEW_FACES`에 `opponent_17` 한 줄 · `CROSSOVER`는 T238이 요구할 때만 — 작업 0 ③) · `tests/story_save.gd`(`CHAPTER_IDS`에 `"league"` · `MIN_DAYS` 136 · `MIN_DONES` 12 — `-Chapter 8` 저장은 두지 않는다) · `tests/story_tests.gd`(296 장 여덟 · 299 `chapter_of` 두 줄 · 300 `side_ids`에 `league_leandro` · `REAL_GATES` `"league": [20, 12, 136, 22, 172, 1]` · `REAL_REQUIRES` `"league": ["letter"]` · `KNOT_TARGET` `"league": 1` · `REAL_ORDER`) · `tests/long_frame_tests.gd`(179 `== 8` · T418에 `chapter_tag(7, real) == " · 이야기 2막 3장"` 한 줄 · 234 목록에 `"league"`) · `tests/story_screen_tests.gd`(T441 `"league"` 두 줄) · `tests/counter_art_tests.gd`(`PORTRAITS`에 `league_serafina.tres` → `serafina.png` · `league_leandro.tres` → `leandro.png`) · `tests/stage_tests.gd`(56~57 표에 `piazza` · `court`) · `tests/second_opponent_tests.gd`(186 목록에 `league_serafina.tres`, 190을 `in ["bet_witness.tres", "league_leandro.tres"]`로) · `tests/audio_tests.gd`(T6173 `grave`에 `league_serafina.tres` 한 줄) · `tests/score_script_tests.gd`(T490 네 줄 · `ROW_COUNT` 186 → 190) · 의뢰 트리 179 → 181(셋) · `tests/impact.psd1`(작업 0 ⑥) · 작업 0 ③의 나머지 | 아래 T490 줄, 2907의 표 |
| C1c | verifier | `tests/golden/` 넷 | 아래 "골든 다시 쓰기" |

- **T490 네 줄**(`score_script_tests.gd` **176행 — `customs_dice` 루프 — 뒤**에 네 줄 모두: `first_ok` · `first_bad`가 172~173행에서 선언되므로 그 앞(170행 뒤)에 두면 파스 오류다 — T1. 주석 "110의 8장 의뢰 둘(결정 2904 · 2906): league_serafina는 bet_witness의 칼 든 팔 지정(유효타만, 다른 부위 유효타 -30), league_leandro는 first_ok · first_bad(첫 피 — 몸 100, 머리 40)와 같은 사건 · 띠."): `league_serafina` 해냄 `[_attack(5.0, AR.GRAZE, PART.LEGS), _attack(9.0, AR.HIT, PART.SWORD_ARM)]` → 100 · 실수 `[_attack(5.0, AR.HIT, PART.TORSO), _attack(9.0, AR.HIT, PART.SWORD_ARM)]` → 70 / `league_leandro` 해냄 `first_ok` → 100 · 실수 `first_bad` → 40. 띠가 다르면 구현자는 고치지 말고 보고한다.
- **먼저 check**(골든 쓰기 전): 확인 한 줄 → 기대는 걷기 골든 단계만 DIFF, 나머지 ALL PASS, UI는 작업 0 ④의 장만 DIFF. 다른 것이 떨어지면 C1b를 고친다(T428 ② · T239 ③이 떨어지면 2907의 "테스트 코드 0줄"이 틀린 것 — 멈추고 메인이 `_face_errors`의 갈래를 읽어 `tests/`만 고친다).
- **골든 다시 쓰기**(verifier, 한 번에 하나, 모두 `C:\godot\bravi-096e2\tests\` 절대 경로): ⓐ `tests\golden\`의 `story_walk_100.txt` · `tale_walk_100.txt` · `tale_walk_100_nostory.txt` · `story_walk_500.txt`를 스크래치패드 `gold110\before\`에 베낌 ⓑ `run_story_walk.ps1 -Mode base -WriteGolden` ⓒ `-Mode base -NoStory -WriteGolden` ⓓ `-Mode base -Hands always -WriteGolden` ⓔ `-Mode base -Long -Hands always -WriteGolden` ⓕ `golden_day_diff.ps1 -Before <스크래치패드>\gold110\before -After C:\godot\bravi-096e2\tests\golden -MinDay 114 -SkipFrame` → `golddays` 줄 넷과 `RESULT` 줄. 기대: `tale_walk_100` · `tale_walk_100_nostory` SAME, `story_walk_100`은 frame 칸 밖 다름 0, `story_walk_500`은 114일차 앞 다름 0(frame 칸 밖 — 실제 첫 다름은 8장이 열리는 폐점 135일차 안팎). **114일차 앞에서 frame 칸 밖이 다르면** 멈추고 메인이 까닭을 찾는다(소식의 날 · 일정 자리 — 위험 R4).
- **확인**: 확인 한 줄에 `-Long`을 더해 한 번 → `CHECK: OK`. 기대: tests 수 그대로(436) ALL PASS, `INFO T441`의 `league` 줄 끝이 `…/2`, `INFO T424`에 serafina · leandro · zanobi · lamberto · diamante · prudenza 판 수가 늚, `INFO T404` 둘인 열쇠 수가 바탕과 같음, 걷기 골든 넷 SAME, OLD14 골든 SAME, UI DIFF는 작업 0 ④의 장뿐(받음), `storylong` 로그를 메인이 C3 W에 쓴다. `git diff --stat <B> -- scripts/ data/opponents/ data/days/` → 빈다. 커밋 C1(골든 넷 포함).

### C2 — 봇 띠(구현자 C + verifier)

| # | 누가 | 파일 | 할 일 |
|---|---|---|---|
| ① | 구현자 C(새로) | `tests/verify.ps1` | 2909 — 단계 셋 `league8` · `league8keep` · `league8side`를 네 곳(머리 주석 한 줄(ASCII, `purse7` 38행 꼴) · `-Stats` 단계 목록 · 단계 → 스크립트 표 `run_duel_stats.ps1` · `$extra` — 410행 `purse7tiers` 뒤, 주석 한 줄 "Plan 110 decision 2909")에, 출력 거름 세 줄(2909의 거름) |
| ② | verifier | — | `C:\godot\bravi-096e2\tests\verify.ps1 -Stats -StatsOnly -Only league8,league8keep,league8side`(작업 0 ⑤가 확인한 인자) → UTF-8 파일. 메인이 2909의 띠와 견준다 |
| ③ | 구현자 C(같은 호출 또는 새로 — 사다리를 밟을 때만) | `data/commissions/story/league_serafina.tres`(또는 R6이면 `league_leandro.tres`) | 2909 사다리 한 걸음(자세 칸만 — 사연 글은 그대로) |

- 사다리를 밟으면 ②를 `league8,league8keep`로 다시(한 걸음마다 한 번). 두 걸음 뒤에도 띠 밖이면 값을 두고 BACKLOG 110-1로(멈추지 않음).
- **확인**: 확인 한 줄 → `CHECK: OK`(verify.ps1이 Full 목록이라 넓게 돈다 — 기대: ALL PASS · 골든 SAME). 봇 띠 표(단계 · 단 · 평균 초 · 시간 초과 · 평균 점수 · 100점 판 · 팔 유효타 판당 · 받아치기 판당)를 C5 보고서에. 커밋 C2.

### C3 — 걷기 읽기 · T465(메인 + 구현자 D)

1. **W — 걷기**(메인, C1 확인의 `-Long` `storylong` 로그에서 줄 읽기만 — 다시 돌리지 않는다):

| 줄 | 판정 |
|---|---|
| `walkchap` · `walksum`의 손마다 8장(`league`) 첫날 | 기대 always · declinekey 136 · half 139 · halfb 142 · fail · failhurt 164(문). always · declinekey · half · halfb는 172 앞, fail · failhurt는 172 이하(목표 2). 늘 해냄 · 반반이 172(늦어도)로 열면 위험 R1 |
| `bandact,<손>,2,…` · `bandact,<손>,1,…` · `bandend` · `ending=` · `ch5=` · 6 · 7장 첫날 · 곁 첫날 · `walkknot` | 110 앞과 같음. 막 2 끝 줄의 `EARLY`는 무시 |
| `walksum`의 `sides=`의 `league_leandro:<첫날>/…` | 손마다 8장 첫날 + 2(늘 해냄 138 — 람베르토 첫 얼굴 날, 2907 · 판 S-L-5의 저장 날) |
| `walkfoeweek2` · `walkratio2` · `walkgap2` | 보고만(창 88~135 밖이라 `walkratio2` · `walkgap2`는 같아야 한다 — 다르면 까닭을 적음) |

2. **구현자 D**(새로 — W의 값 · C1 · C2 diff 요약을 넘긴다):

| # | 파일 | 할 일 |
|---|---|---|
| ① | `tests/chapter_tests.gd` · `tests/impact.psd1`(작업 0 ⑥의 조각) | T465(2911) — 목록의 T459 줄 뒤에 한 줄, 상수는 `PURSE_*`의 꼴(`LEAGUE_*`), ③의 자세 칸은 C2 뒤의 값 |

3. **확인**: 확인 한 줄 → `CHECK: OK`. 기대: tests +1(437, T465) ALL PASS, 골든 SAME. 커밋 C3. 이벤트 골든은 돌리지 않는다(상대 파일 0줄 — 목표 8).

### C4 — UI 장 셋(구현자 E)

| # | 파일 | 할 일 |
|---|---|---|
| ① | `tests/ui_shots.gd` · `tests/run_ui_shots.ps1` · `tests/impact.psd1` | 2910의 새 장 셋 — 197행 목록에 세 줄, 2815행 뒤에 8장 열(`CH8_ID := "league"` · `CH8_KEY_ID := &"league_serafina"` · `CH8_FIRST_DAY := 136` · `CH8_OPEN_DONE` · `_ch8_prior_flags` · `_ch8_day` — 갈래 `bent`로 열림 · `_counter_ch8_key` · `_closing_ch8_open` · `_closing_ch8_kept` — 7장 열을 이름만 바꿔. `_ch8_day`가 쓰는 캐시 변수 `_ch8_scheds`도 7장의 것 옆에 함께 선언한다), 2873행 storyfit 접두에 `closing-ch8-`, `$count` 172 → 175와 머리 주석 한 줄, `impact.psd1`의 8장 파일 · 이야기 · 의뢰에 세 장 이름(작업 0 ⑥이 0줄이면 0) |

- **확인**: 확인 한 줄 → `CHECK: OK`. 기대: UI 묶음 185장, 오류 줄 0, NEW 셋, 기존 장 DIFF 0(C1에서 받음).
- **눈 판정**(새 `sonnet` — check의 UI 출력 폴더에서 새 장 셋): (가) `counter-ch8-key`의 꼬리표가 "이야기 2막 3장"이고 사연 둘째 문단(`bent`)이 잘리지 않음 (나) `closing-ch8-open`의 머리가 "2막 3장 「건너편과 한편」"이고 제목 · 열림 글이 잘리지 않음 (다) `closing-ch8-kept`에 끝 글과 증인 줄 둘(디아만테 · 프루덴차)이 서고 겹치지 않음. 판정 줄만. 커밋 C4.

### C5 — 문서(메인)

- `docs/DECISIONS.md` 2904~2911 한 줄씩(실행 줄: W의 손마다 8장 첫날 · 곁 첫날, 봇 띠 · 사다리 걸음, `CROSSOVER` 줄).
- `docs/rules/commissions.md`: 61행(장의 손님 — 실제 일정에 2막 3장(8장): 「건너편과 한편」 · id `league` · `act = 2` · 열쇠 건너편 의뢰소 세라피나의 칼 든 팔 유효타만 × 자노비(광장) · 곁 젊은 백작 레안드로의 첫 피 × 람베르토(안뜰 — 첫 얼굴, 표시 `lamberto_met`, 첫날 + 2) · 문 20 · 12 · 136 · 22 · 172 · 매듭 ㉠(`requires_knots ["letter"]` · `min_knots 1`) · 갈래 `bent` → `base` · 증인 줄 디아만테 · 프루덴차 · 7장 뒤 소식 둘).
- `docs/story/characters.md`: `## serafina` S2 → 〔판〕(8장 열쇠 · 열림 글 · 끝 글 · 소식 ①, 나오는 판), `## leandro` S2 → 〔판〕(8장 곁), `## zanobi` S2의 "8장 열쇠에서 칼 든 팔"에 판 경로(나머지 115 · 121), 나오는 판, `## lamberto` 겉 → 〔판〕(곁 사연 · 소식 ②), 속 → 〔비침〕(곁 사연의 "그다음은 늙은이가 잊었소"), 약점 → 〔비침〕(곁 사연 "절차를 배운다네" · 소식 ② "젊은 귀족 하나가 드나든다나"), S0 → 〔비침〕(소식 ② "옛 결투장 터를 지키던"), S1 → 〔노트만 → 115〕(처음 한 번 문을 닫음 — 판의 글에 서지 않음), S2 → "8장 곁 〔판〕 · 9장 → 115", 놀라움 복선 자리(곁 사연 둘째 문단), 칼과 사연의 "136일차 가정" → W의 실제 날, 나오는 판, `## irene` S2에 8장 끝 글 한 줄, `## prudenza` · `## diamante`에 8장 증인 줄. 수는 C1 check의 `INFO T424`.
- `docs/story/characters-audit.md`: serafina · leandro · zanobi · lamberto · irene · prudenza · diamante 줄, 배정 줄 "110 — 끝".
- `docs/BACKLOG.md`: 105-2 닫음(8장이 들어 7장 끝 카드에 진행 줄 · 7장 뒤 소식 둘, 2908 · 2910), 101-3 → "110이 고름(2904 — 그대로, 첫 피는 곁) · 사용자 결정 ①", 100-1의 "[마감 110 앞]" → "[판 S-L-3 답 뒤]"(답이 아직 없음), 110-1(열쇠 사다리가 두 걸음 뒤에도 띠 밖이면 — 없으면 줄 안 만듦), 110-2(곁 띠 밖이면 — 없으면 안 만듦), 110-3(8장이 마지막 장인 동안 8장 끝 뒤 카드에 다음 장 줄 · 소식이 없다 — 115가 닫음).
- `docs/plans/097-act2-roadmap.md` 300행 110 줄에 "끝(…)" 한 구절(열쇠 그대로 2904 · 곁 첫 피 2906 · 무대 안뜰 · 첫 얼굴 문 2907 · 소식 둘 2908).
- `docs/HANDOFF_BOARDS.md`: 판 S-L-5 덧물음(109의 (가)~(아) 뒤에) — (자) 첫 피 × 람베르토(8장 곁 날 아침): 막은 뒤 비운 줄을 찾아 첫 피를 내는 판이 "읽기"로 느껴지는가, 머리를 피하라는 말이 거슬리는가 (차) 칼 든 팔 유효타만 × 자노비 4단: 다 연 어깨 뒤 칼 쪽 가운데로 끝내는 맛 · 6장 열쇠(몸통 유효타만)와 같은 판처럼 느껴지는가(사용자 결정 ① · BACKLOG 101-3).
- `docs/PROGRESS.md` 끝 · 보고서 `docs/reports/110-chapter8-league.md`(check 요약 · 골든 날 견줌 · W 표 · 봇 띠 표 · UI 눈 판정 · 사용자 결정 ①~④ · "규칙 갈래에 알릴 파일" · "넘기는 것").
- `CLAUDE.md` 9장 진행 중 ① 줄에 "110(2막 3장 — 8장 `league`, 람베르토 첫 얼굴) 끝, 다음은 111 · 곁 109b".
- **번호가 바뀌는 커밋 앞**: `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-096e2\tests\check.ps1 -Turn story110 -Full -Long -Budget 450`을 OK까지(PARTIAL이면 다시). 그 뒤 `docs/HANDOFF.md` 1번 "다음은 111 · 곁 109b 시작 가능" 커밋, 멈춰 `/clear`를 청한다(CLAUDE.md 11장).

## 완료 기준

- 목표와 범위 1~8이 모두 확인됨: 끝의 `check.ps1 -Full -Long` `CHECK: OK`(tests +1 ALL PASS · 걷기 골든 넷 SAME · OLD14 SAME · UI 185장 DIFF 0), C3 W 표의 판정이 모두 맞음(손 여섯 8장 첫날 띠 안 · 6 · 7장 · 막 1 줄 그대로), C2 봇 띠가 맞거나 사다리 · BACKLOG 110-1 · 110-2로 넘김, `golden_day_diff -MinDay 114 -SkipFrame`의 114일차 앞 다름 0, `git diff --stat <B> -- scripts/ data/opponents/ data/days/` 빈다.

## 위험

- **R1 — 8장이 늦어도로 열림**: 문 값은 098 시험용 8장과 같은 칸이라 첫날도 같아야 한다(2776). 다른 것은 매듭 ㉠뿐이고 손 여섯 모두 124일차에 맺는다(106 `walkknot`). 늘 해냄 · 반반이 172로 열면 문 칸을 고치지 말고 멈춰 사용자에게(문 값은 098의 사용자 답).
- **R2 — 칼 든 팔 유효타만 × 자노비 5단이 길다**: 5단은 다 연 어깨의 높이 뽑기와 사슬이 다 서고, 팔은 칼 쪽 가운데 한 칸이다. 2909의 사다리가 받고, 봇 끝내기 자리 탓(띠 ③)이면 값은 두고 판 S-L-5 (차)로.
- **R3 — 곁의 첫 얼굴 문(2907)**: 곁을 돌려보낸 손은 람베르토의 되풀이 판을 못 받는다(2807과 같음 — 받아들임). `bet_witness`의 문은 일정 밖 판이라 지금은 아무 손에도 안 걸린다(113이 꼬리에 넣을 때 T428 ②가 잡는다).
- **R4 — 7장 창에 새는 판**: 새 이야기 둘은 장 이야기라 8장 전에는 서지 않는다. 소식 ①은 7장 첫날 + 6(늘 해냄 114) — 그 앞에서 골든이 frame 칸 밖으로 다르면 일정 자리(작업 0 ⑤)나 소식 칸을 의심한다. 소식 ②(126)는 같은 창의 ㉠ 끝 판(124)과 이틀 차이 — 소식은 판을 밀지 않는다.
- **R5 — 갈래와 증인 줄의 손**: `story.oath_bent`를 가진 걷기 손이 없으면 `bent` 문단은 UI 장(2910)과 T465로만 본다. 증인 줄 둘은 7장 해냄 · ㉠ 해냄 손만 본다 — 둘 다 없는 손은 끝 글만(받아들임, 105와 같음).
- **R6 — 첫 피 × 람베르토가 짧다**: 첫 피는 첫 유효타에서 끝나 받아치기 · 가림을 한두 번만 볼 수 있다. 띠 ①의 아래(30초)에 걸리면 자세 칸 7 → 8 한 걸음(2909 — 곁의 유일한 고침, BACKLOG 110-2에 적음).
- **R7 — 8장이 마지막 장인 동안**: 8장 끝 뒤 폐점 카드에 다음 장 줄 · 소식이 없다(115까지 — BACKLOG 110-3). 실제 일정 500일 골든의 135일차 뒤가 115에서 다시 바뀐다.
- **R8 — `day_schedule.tres` 1행**: 지금 `load_steps=274format=3`로 띄어쓰기가 빠져 있다. 고칠 때 띄어 쓰고, Godot가 1행을 달리 읽어 무엇이든 떨어지면 멈추고 메인이 본다(105는 같은 줄을 지나갔다).

## 규칙 갈래에 알릴 파일

규칙 갈래(작업 폴더 `bravi-r02b`)가 이 가지를 받을 때(또는 이 가지가 공용을 받을 때) 부딪칠 곳. C5 보고서와 HANDOFF에 이 목록을 적는다.

- **골든**: `tests/golden/story_walk_100.txt`(frame 칸) · `story_walk_500.txt`(114일차 · 실제로는 135일차 안팎부터), UI 장(`closing-ch7-kept`의 진행 줄 · 새 셋 `counter-ch8-key` · `closing-ch8-open` · `closing-ch8-kept`, `run_ui_shots.ps1`의 `$count` 175).
- **표**: `tests/score_script_tests.gd`(T490 네 줄 · `ROW_COUNT` 190 — 합칠 때 수를 더한다), `tests/story_tables.gd`(`NEW_FACES`의 `opponent_17` · `CROSSOVER`(T238이 요구했으면)), `tests/audio_tests.gd`(T6173 `grave` 하나 더), 의뢰 트리의 수 181(`provoke_tests.gd` · `sequence_tests.gd` · `timed_tests.gd`), `tests/story_tests.gd`(T407 · `REAL_REQUIRES` · 장 목록), `tests/second_opponent_tests.gd`(T78), `tests/stage_tests.gd` · `counter_art_tests.gd`(표 끝), `tests/chapter_tests.gd`(T465), `tests/verify.ps1`(봇 단계 셋 — 네 곳 + 거름).
- **데이터**: `data/day_schedule.tres`(장 · 이야기 · 소식 · 1행 — 손으로 합침), `data/commissions/variants/bet_witness.tres`(`requires_flags` 한 칸).
- **조합**: (칼 든 팔 유효타만, 칼 든 팔, 15) · (첫 피, −, 17)이 이제 하나씩 — 같은 조합의 판을 더하면 T404. 덧조건 "버릇을 부름 금지"는 람베르토의 판에 어울리지 않는다(109 — 반격 자체를 막는다).

## 넘기는 것

- **111**(연계 ㉢ ㉣, 125~175일차): 8장 창(136~172)과 겹치는 판의 날 · `walkgap` · `walkqueue`를 8장이 든 걷기로 다시 본다. 8장이 연계 ㉠ 하나만 요구한다(㉢ ㉣은 9 · 10장 몫 — 278행).
- **112**(2막 늦은 단 ㄱ — 6~8장 뒤): 자노비는 8장 열쇠에서 4 · 5단으로 섰다(2904 · C2 띠).
- **113**(2막 중간 점검 · 판 S-L-5): 판의 저장 날 — 8장 곁 날 아침(늘 해냄 W의 곁 첫날 − 1의 폐점을 치르는 저장, 2812의 꼴로 `ACT_TWO_HANDS`에 8장 줄), 덧물음 (자) (차). `bet_witness`(문 `lamberto_met` — 2907) · `dance_dawn` · `draper_proxy`의 꼬리 자리(BACKLOG 102-1).
- **115**(9장 — 람베르토 의뢰인): 놀라움 "마지막 줄만 빼고 청함"의 복선이 8장 곁 사연에 섰다("그다음은 늙은이가 잊었소"). 노트 S1(처음 한 번 문을 닫음)은 115의 글로. 8장 뒤 소식 · 8장 끝 카드의 진행 줄(BACKLOG 110-3). 로드맵 213행의 곁 수(8장 곁 하나).
- **121**(11장): 자노비가 받은 줄이 다리 → 다리 → 칼 든 팔로 올라왔다(2904) — 무장 해제의 앞자리. 프루덴차 증인 줄은 `letter_kept`로 갈림(8장에서도).
- **곁 세션 109b**: 람베르토의 그림 — 그가 실제 일정에 처음 서는 날은 늘 해냄 138일차(W). 그 전까지 빌린 몸(브루노).
