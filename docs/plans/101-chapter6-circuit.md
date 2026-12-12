# 계획 101 — 2막 1장 「지켜보는 사람」(6장 `circuit` — 열쇠 아델레 × 아고스티노 · 곁 프루덴차 × 자노비의 첫 얼굴 · 갈래 글 둘 · 이레네의 증인 줄 · 1막 끝 사본 닫음 · 판 S-L-3)

- 계획 번호: 101 · 버전 **v1.1** · 2026-12-13
- 고침 v1.1(메인 — 1회차 design APPROVE · tech REVISE): **T1** 골든 날 견줌 — 6장이 들면 `walk,` 줄의 frame 칸(장 상태 글자 · 곁 칸 · `all_but`)이 1일차부터 바뀌니 C1 ④에서 `golden_day_diff.ps1`에 `-SkipFrame`을 더하고 목표 6 · C2 골든 단계 · 완료 기준 · R4를 그 스위치로 잰다. **T2** 닫힌 목록 — 작업 0 ③의 Grep에 `real.size() == 5` · `act == 1` · `== 143`, C2c에 그 다섯 자리의 새 기대. 비차단 받음: C3 W와 보고서는 걷기의 `sides=` 못 만남 칸을 곁을 못 만난 근거로 읽지 않는다(곁 의뢰에 `sets_flags`가 있어 `TaleLine.leaves_end`가 참 — 끝 표시가 없는 동안 매일 서는 길이라 그 칸은 늘 0). 열쇠 사연의 "맨 앞 장의 두 이름, 제 동생이 받은 결투장과 …"은 "제 동생 이름과 그 맞은편 아고스티노 사범님" 꼴로 쓴다(design 비차단).
- 개발 단계: 6단계 뒤의 메인 스토리 묶음(진행 중 ①, 2막 뼈대)이고 9장의 새 단계가 아니다. 로드맵 097 차례표 291행(101 줄). 이름은 099 결정 2780을 따른다(루도비코 = **자노비** · 비앙카 = **프루덴차**). 그림 0장. 메인이 대신 고르는 묶음이라 고름은 결정 번호로 적는다.
- 작업 나무: `C:\godot\bravi-096e2`, 가지 `story-101`(`story-100` 2bc7b4e에서 냄). 이 계획의 모든 경로는 그 나무 아래다.
- 번호: 결정 **2805~2815**, 테스트 **T455**(6장 데이터 — `tests/chapter_tests.gd`). 작업 0 ②가 다시 Grep하고 겹치면 다음 빈 번호를 쓴다.
- `scripts/`는 **0줄**이다(작업 0 ③이 고칠 곳을 `scripts/`에서 찾으면 멈추고 메인이 고른다).

## 사용자 결정 필요(둘 다 막지 않음 — 기본값으로 간다)

- **① 6장 열쇠의 조합**(2805): 로드맵의 "첫 피 × 05 아고스티노"는 T404(같은 조합 둘까지 · 둘이면 짝 표)에 걸린다 — 이 가지에서 (첫 피, 05)는 이미 둘이다(`variants/dance_beat` · `chains/physician_3`). 기본값 **(가) 몸통 유효타만 × 아고스티노**(사람 · 무대 · 판관의 자리는 로드맵 그대로, 판정 0줄). 다른 길: (나) 첫 피 × 다른 상대(아고스티노의 S2 자리를 다른 계획으로 옮김), (다) 공용(main 478fe90 — R09f가 `dance_beat`에 덧조건을 얹어 (첫 피, 05)가 하나로 줄어듦)을 이 가지에 먼저 받은 뒤 첫 피 × 아고스티노(받기는 101 밖 — 작은 덧계획 `101a`로). 답에 따라 바뀌는 것: C2의 열쇠 의뢰 조건 칸 · 사연 둘째 줄 · 정산 한마디 넷 · T490 두 줄 · T455의 조건 단언 · `Tables.PAIRED` 한 줄((다)만). 덧조건으로 조합을 가르는 길은 버린다 — T523(규칙 갈래의 표)이 본 조건을 부위로만 받고, 갈래 있는 열쇠는 사연이 한 문단이라 둘째 문단 규칙에 걸린다.
- **② 판 S-L-3(2막 첫 재미 판)**: 아래 "판 S-L-3" 절. 답이 오기 전에도 105로 간다(로드맵 318행 — 답은 뒤 장 · 연계의 조건 몫을 고친다).

## 근거

- **로드맵 097**: 291행(101 — `chapter_06`(`act = 2`) · 열쇠 · 곁, 갈래 글 둘(2166 ③), 6장 뒤 소식(이레네 · 087-1), `MIN_DONES` · T407, 저장 도구의 날, 완료 기준 "손 여섯 6장 첫날 띠 안 · 100일 · 500일 골든 다시 씀(80일차~) · `-Full -Long` OK", 판 S-L-3, 비앙카(= 프루덴차)는 색 도형). 78행(6장 줄 — 열쇠 · 곁 · 갈래 `after_end` 5장 `kept` / `failed` · `declined`), 85행(열쇠의 차례 — "장 계획은 T404를 보고 상대만 바꿀 수 있다"), 87행 · 2759(이레네는 끝 글 · 증인 줄 · 소식으로만, "위"는 이름 없이), 107행(6장 첫 문단은 막간 손님 판을 못 만난 손에게도 말이 되게), 199행(소식 · 087-1), 200행 · 2779(2막 장의 증인 줄은 끝마다 둘 이하 — T441에 단언은 101), 239행(골든 — 6장부터 100일 골든 셋 · 500일, `golden_day_diff -MinDay`, OLD14 그대로), 242행(장마다 `MIN_DONES` · T407 · T239 · T441 · T411), 244 · 245행(`-Long`, `bandact`의 2막 끝 줄 EARLY는 무시), 253행(판 S-L-3 ①~⑤), 318행.
- **098**(2막의 띠): 6장 문 표(2776) 평판 20 · 해낸 수 **12** · `min_day` 80 · 뜸 18 · 늦어도 115 · 매듭 0(보고서 4번 ① — 12). 시험용 걷기의 6장 첫날: always 80 · declinekey 82 · half 95 · halfb 98 · fail · failhurt 115. 1막 끝 사본 넷은 손 여섯 모두 6장 첫날 앞에 만났다(보고서 27 · 31행). 2777: 80~115일차 창의 표시 문 달린 판은 15 이하. 시험용 장은 `tests/story_fixture.gd`에만, 2막 모드 `-Mode act2`는 실제 일정 뒤에 시험용 장 여섯을 붙인다(`Fixture.with_act2`, T452).
- **099**(2막 인물): 2783 — 101의 S2 칸 둘(아델레 "공증인 견습의 기록 — 6장 열쇠"가 판관 앞 꼴을 지킴, 아고스티노 "첫 피에서 멈추는 판의 상대"). 2784 — `notary_adele_*` · `redirect_serafina_*` · `matteo_signature_*`(각 셋)에 `excluded_flags story.act.2`, `ACT_END_TALES`의 그 줄(넣기는 101). 2785 — 아델레의 2막 끝 증인은 121. 225행 — 이레네 첫 등장(T424 0 → 1), 프루덴차의 갈래 `planned` → `main`. 노트(`docs/story/characters.md`): `## adele` 350 · `## agostino` 204 · `## zanobi` 577 · `## irene` 640 · `## prudenza` 654(놀라움 복선 "서명 칸의 지운 자국"은 101이 곁 사연에 둔다 — 106).
- **100**(자노비): `data/opponents/opponent_15.tres`, 단의 날 96 · 110 · 124 · 138일차는 **첫 얼굴 82일차 가정**(다르면 같은 간격으로 옮기고 T453 ② · 노트 · 이벤트 골든의 자노비 네 줄을 함께). 귀띔 낱말 "다시 든"(T349 ④ — `habit_tests.gd` 595행). `NEW_FACES` 줄은 101로(2800). 조합 (다리 스침도 · 다리 · 15)는 비어 있다(보고서 65행). 빌린 몸 바르톨로(`ART_PENDING` — 곁 100b, 101은 안 건드림).
- **규칙**: `docs/rules/commissions.md` 55행(막 표시 · 장 끝 표시) · 56행(`act = 2`면 막의 곡 `sting_act`) · 60행(1막 끝 사본) · 61행(장의 손님 — 1~5장의 꼴 · 곁 = 첫날 + `chapter_wait_days` · 열쇠 돌려보냄 이틀 뒤 두 번 · 소식 · 증인 줄) · 63행(장 데이터 규칙 ③ — 장 이야기 의뢰는 `sets_flags`를 두지 않되 제 연계의 끝 표시만). `docs/rules/day-and-reputation.md` 16행(막간 — 다음 막의 첫 장이 열리면 끝남).
- **코드에서 읽은 것**(고치지 않는다):
  - `StoryText.news_problems` ③(`scripts/story/story_text.gd` 394~402): 소식의 `after_chapter`가 **일정의 마지막 장**이거나 `retry_limit`이 0이 아닌 장이면 어김. 101 뒤 6장이 마지막 장이고 5장은 다시 청함 둘이라 **6장 뒤 소식은 101에서 둘 자리가 없다**(2808).
  - 증인 줄 `cameo_problems` ②(437~): 표시는 데이터가 남기는 표시이거나 **앞 장의 끝 표시**(`story.end.edict.<끝>`)여야 한다 — `story.act.2`는 안 된다. T424는 소식과 증인 줄의 글을 함께 센다(`character_tests.gd` 150~168).
  - 막간 카드(`_interlude_card`, 254~266)는 다음 장이 있으면 진행 줄(`progress`)을 단다 — 072 계획 116 · 344행이 정한 대로. 6장이 들면 처음으로 선다 → `ui_shots.gd` 2561~ `closing-interlude-kept`의 "카드 열쇠가 head · mood뿐" 검사가 걸린다.
  - 장 이야기의 의뢰 칸 검사 `_chain_flags_only`(`tests/story_tests.gd` 1165~1174)와 새 얼굴 검사 `_face_errors`(`tests/chain_tests.gd` 1330~1376)는 첫 판이 **연계 이야기**라고 본다(문 = `knot.<연계>`). 장의 곁을 첫 얼굴로 쓰는 길이 없다(2807).
  - 걷기 도구가 "목록의 마지막 장 = 1막 끝"이라 본다: `story_walk.gd` `_last_chapter`(228~231 — 지는 손 `ch5lose*` · `ch5worst`의 패배 자리) · `_last_of`(235) · `_end_day_of`(1330 — `ending=` · `bandend` · `band,<손>,end` · 머리 줄 912 · 960 · 995 · 1049 · 1077) · `frame_summary`의 `ch5=`(1443), 저장 도구 `story_save_main.gd` 120행(1막이 닫힌 날 + 1 확인). 실제 6장이 들면 모두 6장을 1막 끝으로 읽는다(2810).
  - 열쇠의 조합 셈: `chain_tests.gd` `_combo_key`(459~480 — 조건 · 부위 · 덧조건 · 상대), T404(599~ — 둘이면 `Tables.PAIRED`). 장 데이터 시험(`chapter_tests.gd` T259 · T261)은 장 의뢰의 조합이 다른 의뢰와 같지 않음을 본다(852~856).
  - T407(`story_tests.gd` 1243~1298): 표 `REAL_GATES` · `REAL_REQUIRES` · `KNOT_TARGET` · `REAL_ORDER`, 저장 도구 표 `StorySave.MIN_DAYS` · `MIN_DONES`와 견줌, 1284행이 **목록의 마지막 장을 edict로** 읽는다.
  - 저장 도구(`tests/story_save.gd` 14 · 15 · 17 · 161 · 163행, `story_save_main.gd` 80~145, `tools/play-story-ch1.ps1` 29 · 31행 `ValidateSet`).
- **R09 갈래**: 이 가지에는 2c67248까지만 있다. 계획을 쓸 때 `scripts/`에서 `FLOURISH` · `flourish`는 0이었다 — 관중 앞에서 · 밀착에서 끝내기 · 버릇 피하기는 없다. 101은 본 조건 부위 · 덧조건 없음만 쓰니 영향이 없다(받기는 101 밖 — 사용자 결정 ① (다)).
- **확인 길**: `docs/rules/workflow.md` "확인의 고르기" — `tests/check.ps1 -Turn story-096e2 -Budget 450` 전경(PARTIAL이면 다시), 새 의뢰는 T490 대본 채점 줄, 계획 번호가 바뀌는 커밋 앞에 `-Full -Long`. 걷기 골든은 `tests/run_story_walk.ps1 … -WriteGolden`, 날 견줌은 `tests/golden_day_diff.ps1 -Before <앞 골든 폴더> -After tests/golden -MinDay 80`.

## 목표와 범위

이번 작업으로 확인할 결과:

1. **실제 일정에 2막 1장이 선다**: `data/story/chapter_06.tres`(id `circuit` · 「지켜보는 사람」 · `act = 2` · 문 20 / 12 / 80 / 18 / 115 / 매듭 0 · 다시 청함 없음). 화면의 이름은 "2막 1장"이고, 6장이 열리는 폐점에 막의 곡 `sting_act`가 따라온다(데이터 칸 `act`만 — 코드 0줄). 1막 막간은 그 폐점에 끝난다.
2. **손 여섯이 띠 안에서 6장을 연다**: `-Full -Long`의 `bandact` 막 2 첫날 줄 여섯이 모두 `OK`(always 78~86 · half · halfb 78~105 · declinekey 78~92 · fail · failhurt 78~115). 막 2 끝 줄의 `EARLY`는 무시한다(로드맵 245행). 막 1의 줄(`walkchap` 1~5장 · `bandend` · `ending=` · `ch5=`)은 101 앞과 같다.
3. **1막의 두 끝에서 6장 사연이 다르게 읽힌다**: 열쇠 사연의 둘째 문단이 갈래 둘(`amended` — 5장 `kept` / `base` — 그 밖)로 갈린다(2166 ③). 첫 문단은 막간 손님 판을 못 만난 손에게도 말이 된다. 이레네는 끝 글 셋과 증인 줄 둘로만 보이고 화면에 서지 않는다(2759).
4. **자노비의 첫 얼굴**: 곁 `circuit_prudenza`(6장 첫날 + 2 — 늘 해냄 82일차)에서 프루덴차의 의뢰로 다리 스침도. 그 판을 맡아 정산하면 표시 `zanobi_met`이 남고, `Tables.NEW_FACES`의 `opponent_15` 줄이 그 표시를 문으로 갖는다(T428 ② · T239 ③의 장 곁 갈래 — 2807).
5. **1막 끝 사본 셋이 2막 첫 장에서 닫힌다**(2784): 아홉 파일의 `excluded_flags`에 `story.act.2`. 손 여섯 모두 그 판을 6장 첫날 앞에 만난다(098 W1의 다시 잼).
6. **골든은 80일차부터만 다르다**: `story_walk_100` · `tale_walk_100` · `story_walk_500`은 80일차 앞에서 `walk,` 줄의 frame 칸(10번째 칸부터 — 장 상태 글자 · 곁 칸 · `all_but`)만 다르고 나머지는 같고(`golden_day_diff -MinDay 80 -SkipFrame` OK — T1), `tale_walk_100_nostory` · OLD14 42일 골든 셋은 SAME.
7. **판 S-L-3의 저장이 선다**: `tools/play-story-ch1.ps1 -Day 79`(늘 해냄 — 그날 폐점에 6장이 열림)와 `-Day 114`(못 해냄 — 5장 `failed`, 늦어도로 그날 폐점에 열림)가 `STORY SAVE OK`. 날은 C3의 걷기 값으로 굳힌다(2812).
8. **장 밖은 그대로**: `scripts/` 0줄, 다른 상대 · 의뢰 · 날 파일 0줄(1막 끝 사본 아홉의 칸 하나 · 단의 날이 옮겨질 때의 `opponent_15.tres`만 예외). 이벤트 골든 SAME(단의 날이 옮겨지면 자노비 네 줄만). UI는 작업 0 ④가 적은 장과 새 장 셋만 DIFF.

**범위 밖**: 6장 뒤 도시 소식(이레네의 첫 소식 · BACKLOG 087-1 — 105로, 2808), 공용(main) 받기(사용자 결정 ① (다)), 7장 데이터(105), 그림(아델레 바뀜 그림 101b · 프루덴차 106b · 자노비 100b), 늦은 단 · 단 사다리(자노비의 단은 날만 옮길 수 있다), 연습 막는 법의 올려 막기 줄(BACKLOG 100-1 — 110 앞).

## 설계 결정

### 2805. 6장 열쇠 = 공증인 견습 아델레 · 몸통 유효타만 × 05 아고스티노 · 광장(**메인이 대신 고름** — 사용자 결정 ①의 기본값)

- 로드맵의 첫 피는 (첫 피, `opponent_05`)가 이미 둘(`dance_beat` · `physician_3`, 짝 표)이라 셋째가 T404에 걸린다. 로드맵 85행은 "상대만 바꿀 수 있다"지만 아고스티노는 099가 이 판에 S2를 둔 사람이고 "1막 1장의 둘이 판관 앞에서 다시 선다"가 6장의 뼈라 상대를 지킨다. 조건을 첫 피에 가장 가까운 "몸통에 깔끔한 한 줄"(몸통 · 유효타만 — `graze_penalty` 0 · `hit_penalty` 30)로 둔다. (부위 몸통, 05)는 덧조건 없는 판이 없다(`dojo_3`은 시간 창이 얹혀 조합이 다르다) — 작업 0 ②가 셈한다.
- **버린 길**: 첫 피 + 덧조건(찌르기 금지 등)으로 조합을 가르기 — T523(`tests/overlay_tests.gd` 74~102 — 규칙 갈래의 표)이 덧조건 판의 본 조건을 부위 하나로만 받고, 갈래 있는 열쇠는 사연이 한 문단이라 "둘째 문단에 금지 말" 규칙에 걸린다. 그리고 "판관이 본다"를 판정 0줄로 재려는 판 S-L-3 ③과 섞인다.
- **2막 열쇠의 차례**(로드맵 85행): 6장이 유효타만이 되어 8장(칼 든 팔 유효타만 × 15)과 겹친다. 110이 8장을 첫 피 × 15(조합이 빔)로 바꿔 6 · 8장의 조건을 맞바꿀 수 있다 — "110에 넘기는 것".
- 자세 칸 7 · 3, 보수 50 · 팁 25, 평판 `{"accept": 1, "success": 3, "fail": -1, "win": 1}`(4장 열쇠의 꼴), 흥정 0, 그림 `adele.png`(101b가 바뀜 그림을 내면 그 계획이 칸을 바꾼다), 이야기 `circuit_adele` — `decline_returns` 2 · `decline_wait_days` 2 · `chapter_wait_days` 0. 결투 곡 칸은 `edict_anselmo` 의뢰와 같게(작업 0 ⑤가 읽음).
- 되돌리기: 쉽다 — 의뢰 한 파일의 조건 하위 자원 · 글 칸, T490 두 줄, T455의 조건 단언.

### 2806. 6장 데이터(**메인이 대신 고름**)

- `data/story/chapter_06.tres`: `id = &"circuit"`, `title = "지켜보는 사람"`, `key_tale = &"circuit_adele"`, `side_tales = [&"circuit_prudenza"]`, 문 칸 `min_reputation` 20 · `min_done` 12 · `min_day` 80 · `gap_days` 18 · `latest_day` 115 · `min_knots` 0 · `requires_knots` 빔(2776 그대로), `requires_flags` 빔, `retry_limit` 0, `act = 2`, 막간 칸 모두 빔(막의 마지막 장이 아니다 — `interlude_problems`).
- 갈래 둘: `amended`(`after_chapter = &"edict"` · `after_end = "kept"`) → `base`(입력 없음 — 5장 `failed` · `declined`). 문단은 "글의 초안". 갈래 id는 8자 안.
- 증인 줄 둘(2779 — 끝마다 둘 이하): 둘 다 이레네의 줄이고 표시가 5장 끝 표시로 갈린다 — `story.end.edict.kept` 줄 · `story.end.edict.failed` 줄, `ends`는 빔(6장의 모든 끝). 5장을 `declined`로 끝낸 손은 증인 줄을 보지 않고 끝 글의 판관 줄만 본다(그 손은 걷기의 `decline` 손뿐 — 받아들임). `story.act.2`는 증인 줄 표시가 될 수 없다(근거 — `cameo_problems` ②).
- 곁 `circuit_prudenza`: `chapter_wait_days` 2 · `decline_returns` 0 · `until_day` 0, 의뢰 `data/commissions/story/circuit_prudenza.tres` — 「자노비의 누이 프루덴차」 · 다리 스침도(`TargetPartCondition` 다리 · `graze_penalty` 10 · `hit_penalty` 30) × `opponent_15` · 골목 `alley`, 자세 칸 7 · 3, 보수 45 · 팁 20, 평판 `{"accept": 0, "success": 2, "fail": -1, "win": 1}`, 흥정 2(흥정 대답 둘은 비움 — 공통 문구), **그림 없음**(`counter_art_tests.gd` `NO_PORTRAIT` — 색 도형, 106b), `sets_flags = ["zanobi_met"]`(2807).
- 일정: `data/day_schedule.tres`의 `chapters` 끝에 6장, `tales`에 두 이야기를 `edict_anselmo` 바로 뒤에(작업 0 ⑤가 자리를 확인 — 1막 끝 사본보다 앞이면 그 사본이 다시 온 몫을 다투지 않는다).
- 되돌리기: 쉽다(새 파일 다섯 · 일정 두 줄). 6장을 빼면 골든이 101 앞으로 돌아간다.

### 2807. 자노비의 첫 얼굴 문 = 곁 의뢰의 표시 `zanobi_met`(**메인이 대신 고름** — 2800을 받음)

- 첫 얼굴이 연계가 아니라 장의 곁이다. 지금의 표(T428 ② `_face_errors`)는 문을 "첫 판 연계의 끝 표시"로만 받고, 장 데이터 규칙 ③(T239 `_chain_flags_only`)은 장 이야기의 의뢰에 제 연계의 끝 표시 말고는 `sets_flags`를 막는다. 곁을 한 판짜리 연계로 만드는 길은 버린다 — T410의 장 묶음 연계 표(`chain_tests.gd` 19 · 870~945)가 그 연계를 기다리는 문 장(`requires_knots`)을 요구하고 2막 연계 수(2762)를 흐린다.
- **고름**: 곁 의뢰가 `sets_flags = ["zanobi_met"]`(맡아 정산하면 결과와 상관없이 — 결정 752)을 갖고, `Tables.NEW_FACES`에 `"opponent_15": {"first_tale": "circuit_prudenza", "gate": "zanobi_met", "decision": 2807}`. 테스트 둘을 넓힌다(`tests/`만):
  - `_chain_flags_only`: 그 이야기가 `NEW_FACES`의 `first_tale`이면 그 줄의 `gate` 하나도 받는다. 나쁜 표본 하나(첫 얼굴이 아닌 곁이 같은 표시를 가지면 ③).
  - `_face_errors`: 첫 판이 장 이야기(`chapter != &""`)면 — 문이 그 의뢰의 `sets_flags`의 유일한 값인지, 날 목록(1~98일차)의 그 상대 판은 모두 문을 요구하는지, 꼬리 판은 문을 요구하는지(지금 갈래 그대로). 나쁜 표본 하나(문이 곁 의뢰의 표시와 다름).
- 걷기 · 게임: `sets_flags`는 이미 도는 칸이라 코드 0줄. `dance_dawn`(일정 밖)에는 문을 달지 않는다 — 꼬리에 넣는 102가 `requires_flags ["zanobi_met"]`를 단다(T428 ②가 그때 잡는다).
- 돌려보내면(곁은 한 번에 닫힘) 문이 서지 않아 그의 되풀이 판이 서지 않는다 — 연계의 첫 판을 돌려보낸 손과 같다. 8 · 11장 열쇠는 장 이야기라 문과 상관없이 선다.
- 되돌리기: 쉽다(표 한 줄 · 의뢰 칸 하나 · 테스트 도우미 두 갈래).

### 2808. 6장 뒤 도시 소식은 105로 — 이레네는 증인 줄로 먼저 선다(**메인이 대신 고름** — 로드맵 291 · 199행과 다름)

- 소식 규칙 ③이 "일정의 마지막 장 뒤 소식"과 "다시 청함이 있는 장 뒤 소식"을 막는다. 101 뒤 6장은 마지막 장이고 5장은 다시 청함 둘이라 6장 창(80~115)에 소식을 둘 곳이 없다. 규칙을 푸는 것은 `scripts/` 고침이라 하지 않는다.
- **고름**: 이레네의 첫 등장은 6장 증인 줄 둘(2806)과 끝 글 셋이 맡는다(T424 이레네 0 → 2). 6장 뒤 소식 — 이레네 한 줄과 BACKLOG 087-1의 "이른 손도 보는 소식" 한 줄 — 은 7장이 들어 6장이 마지막이 아닐 때 **105**가 둔다(창 = 108 − 80 − 2 = 26일). BACKLOG 087-1 · 로드맵 291행을 그렇게 고친다(C5).
- 되돌리기: 해당 없음(0줄).

### 2809. 1막 끝 사본 셋을 2막 첫 장에서 닫는다(2784 이행)

- `data/commissions/variants/notary_adele_{kept,failed,declined}.tres` · `redirect_serafina_*` · `matteo_signature_*`의 `excluded_flags` 끝에 `"story.act.2"`(지금 칸 뒤에 덧붙임 — 차례가 T421 ②의 기대와 같아야 한다). `tests/story_tables.gd` `ACT_END_TALES`의 세 줄에 `"extra_excluded": ["story.act.2"]`(안셀모 줄의 꼴).
- 확인: C4 걷기에서 손 여섯 모두 세 사본을 그 손의 6장 첫날 앞에 만난다(`walk,` 줄 9번째 칸 `front` — 098 W1의 셈). 만나지 못한 손이 나오면 멈추고 사용자에게(098 R6의 꼴).

### 2810. 걷기 도구의 "1막 끝"은 막 1의 마지막 장이다(**메인이 대신 고름**, `tests/`만)

- `story_walk.gd`에 도우미 하나 — 일정의 장 가운데 `act <= 1`인 마지막 장의 id(장이 없으면 빈 글). `_last_chapter`가 그것을 돌려주고, 요약을 받는 `_last_of` · `_end_day_of` · `_has_last`는 요약의 그 장 줄을 본다(요약 줄에 장 id가 있으니 장 목록을 받는 꼴로 넓히거나 요약에 막 칸을 더한다 — 구현자가 고르되 찍는 줄의 꼴은 바꾸지 않는다). `frame_summary`의 `ch5=` · `ch5limit=`도 같은 장.
- 까닭: 실제 6장이 들면 지는 손(`ch5lose` · `ch5losedecline` · `ch5worst`)이 6장을 지고 5장을 이기며, `ending=` · `bandend` · 저장 도구의 1막 끝 확인(`-Day 61 · 78 · 87`)이 6장 끝을 읽는다. 시험용 2막 모드(098)에서 "읽지 않는다"던 그 줄들도 이 고침 뒤에는 1막을 읽는다.
- 확인: C1(데이터 없이)에서 골든 넷 SAME · `walkchap` 같음. C2 뒤 `-Long`의 `bandend` · `ending=`이 101 앞의 값과 같다.

### 2811. 2막 모드는 실제 2막 장의 수만큼 시험용 장을 앞에서 뺀다(**메인이 대신 고름**, `tests/`만)

- `Fixture.with_act2`: 받은 일정에 `act >= 2`인 장이 k개면 시험용 `ch6`~`ch11` 가운데 앞의 k개(와 그 이야기)를 붙이지 않는다 — 실제 6장이 `ch6`을 갈음한다. `ACT2_GATES` · `ACT2_LEAK_KNOTS`는 그대로(남은 장의 줄만 쓰인다), `-Act2Gates`의 빠진 장 이름은 오류가 아니라 무시.
- T452(`tests/long_frame_tests.gd` 399~)를 k로 고친다: ① 장 수 = 실제 + 6 − k, 시험용 줄의 차례 · 막 · 문 칸, ② ③도 붙은 시험용 장만. k = 0(지금)이면 지금과 같은 값.
- 까닭: 고치지 않으면 2막 모드가 2막 장 일곱(실제 6장 + `ch6`~`ch11`)을 걸어 2막 끝 띠가 20일쯤 늦게 읽힌다 — 105~118은 그 모드로 2막 끝을 어림한다.

### 2812. 판 S-L-3의 저장 날 둘(**메인이 대신 고름**, `tests/` · `tools/`만)

- 날: 그 손의 6장이 **열리는 폐점의 날**(첫날 − 1) 아침 — 그날을 치르면 폐점에 막의 곡 · 열림 카드가 서고 다음 아침 6장 열쇠가 머리에 선다(판 ①이 막의 곡을 듣게). 기대 값 늘 해냄 **79** · 못 해냄(`fail` — 5장 `failed`) **114**. C4 걷기의 실제 첫날 − 1로 굳힌다.
- `tests/story_save.gd`: `SAVE_DAYS`에 둘, 새 표 `ACT_TWO_HANDS := {79: "always", 114: "fail"}`(061 · 073의 `ACT_END_HANDS` 꼴). `story_save_main.gd` `_write_day`: 그 날이면 그 손 · `lasting`으로 걷고, **하루 더 걸어** 그 폐점에 6장(`circuit`)이 열리고 첫날이 `day_n + 1`인지 본다 — 아니면 `STORY SAVE FAIL (6장 첫날 …이 저장 날 + 1과 다르다 — SAVE_DAYS · ACT_TWO_HANDS를 고친다)`. `tools/play-story-ch1.ps1`: `ValidateSet`에 둘, 머리 주석 한 줄(ASCII).
- `CHAPTER_IDS` · `MIN_DAYS` · `MIN_DONES`에 6장 칸(`circuit` · 80 · 12 — T407)을 더하되 `-Chapter 6`(장 저장)은 두지 않는다 — `default_path` · `other_chapter_refusal`은 1~5 그대로(작업 0 ③이 이 표를 도는 줄을 찾는다).

### 2813. UI 장 셋과 막간 카드의 진행 줄(**메인이 대신 고름**)

- 새 장 셋(`tests/ui_shots.gd` — 071의 실제 5장 열 꼴, 실제 일정 · 저장 표시로 짓는다): `counter-ch6-key`(6장 첫날 카운터 — 꼬리표 " · 이야기 2막 1장", 갈래 `amended`의 둘째 문단), `closing-ch6-open`(6장이 열린 폐점 — 머리 "이야기 — 2막 1장 「지켜보는 사람」"), `closing-ch6-kept`(6장 해낸 끝 — 끝 글 + 이레네 증인 줄 하나). 글이 잘리면 `push_error`(storyfit 명단에 셋). `run_ui_shots.ps1` `$count` 164 → **167**, `impact.psd1`의 장 데이터 · 6장 파일에 세 장 이름.
- 막간 카드: 6장이 들면 `closing-interlude-kept`에 진행 줄이 선다(072가 정한 동작). 그 장의 검사를 "head · mood · progress"로 고친다(C2 — 데이터와 한 커밋). 규칙 문서 `day-and-reputation.md` 16행에 "다음 막의 첫 장이 데이터에 있으면 진행 줄도" 한 구절(C5).

### 2814. 자노비 단의 날(100 넘김 — 조건부)

- C4 걷기의 늘 해냄 손에서 `circuit_prudenza`가 처음 선 날(`walksum`의 `sides=` 칸 첫날)이 **82**면 그대로. 다르면 `opponent_15.tres`의 `from_day` 넷을 같은 14일 간격으로 옮기고(첫 얼굴 + 14 · 28 · 42 · 56), T453 ②의 기대 값 · 노트 "칼과 사연"의 날 · 이벤트 골든의 자노비 네 줄을 함께 고친다(C3 — 100 C3의 길).
- 늦은 손(half 97 · fail 117 어림)은 그날의 단(2단)으로 처음 만난다 — 1막 상대들과 같은 꼴(단은 날에 매이고 첫 얼굴에 매이지 않는다)이라 받아들인다. 판 S-L-3 ④가 못 해냄 저장(114)에서 그 맛을 본다.

### 2815. 테스트 하나를 새로, 커밋 다섯(**메인이 대신 고름**)

- **T455**(`tests/chapter_tests.gd`, T261의 꼴): 6장 데이터 — ① 장(id · 제목 · 열쇠 · 곁 하나 · `act` 2 · `retry_limit` 0 · 갈래 둘의 꼴과 차례 · 끝 글 셋에 "판관"이 들고 "이레네"가 하나 이상 · 증인 줄 둘의 표시 · 글 한도 `text_problems` · 아라비아 숫자 · 큰따옴표 없음) ② 이야기 칸(열쇠 2 · 2 · 0, 곁 0 · 2) ③ 의뢰(열쇠 몸통 유효타만 · 05 · 광장 · 그림 · 의뢰인 글이 `notary_adele_kept`와 같음 · 플래그 · 짝 없음 / 곁 다리 · 스침도 · 15 · 골목 · 그림 없음 · `sets_flags == ["zanobi_met"]` · 나머지 플래그 없음) ④ 사연의 귀띔(열쇠 한 문단 · 끝 문장에 "꾸짖", 곁 문단 둘 · 첫 문단 끝 문장에 "다시 든", 곁 둘째 문단에 "판관 앞에 서기 전에"와 "지웠" — 121 · 106의 복선) · 열쇠 + 가장 긴 갈래 280자 안 ⑤ 조합은 T404 꼴(둘까지)로 본다 — 1막 장 시험의 "유일"이 아니다(2막 장은 1막 사람의 S2로 같은 상대를 되부른다). 실제 값이 사용자 결정 ①을 따르면 ③만 바뀐다.
- 나머지는 기존 테스트의 표 · 단언 고침이다(작업 0 ③의 닫힌 목록).

## 글의 초안

구현자가 글자 그대로 넣는다. 길이는 손으로 센 어림이고 한도(`StoryText` — 제목 12 · 형편 40 · 사건 글 120 · 사연 280자 문단 둘 · 증인 줄 60)와 T117 · T349 ④ · T455가 잰다. 넘치면 메인이 줄인다(뜻 · 귀띔 낱말 · 복선 구절은 남긴다). 아델레는 해요체, 프루덴차는 조심스러운 합쇼체(노트). 지킬 것: 큰따옴표 · 아라비아 숫자 · 화면의 말 없음, 피를 그리지 않음, "위"는 이름 없이, 판관은 말 · 기록으로만(카운터에 서지 않는다), 1장의 끝(해냄 · 못 해냄 · 거절)을 단정하지 않음, 막간 손님 판(`anselmo_bastiano_*`)의 일을 말하지 않음.

**6장 `chapter_06.tres`**
- 제목: "지켜보는 사람"
- 형편(`mood_text`, 약 24자): "광장 공증인 탁자 곁에 판관의 의자가 놓였다."
- 열림(`open_text`, 약 70자): "문을 닫을 무렵, 판관의 인장이 찍힌 쪽지가 문틈에 꽂혀 있었다. 칙령을 붙이기 전에 이 도시의 판을 보겠다는 말뿐이었다."
- 해낸 끝(약 80자): "아고스티노 사범이 몸통의 한 줄에 칼을 내렸다. 판관 이레네는 판이 끝날 때까지 의자에서 일어나지 않았고, 아델레의 장부 곁에 한 줄을 적었다."
- 못 해낸 끝(약 75자): "한 줄은 끝내 나지 않았다. 판관 이레네는 그 판도 그대로 적었다. 광장에서는 칙령이 대리 결투까지 묶으리라는 말이 돈다."
- 거절한 끝(약 65자): "가게는 판관 앞의 판을 돌려보냈다. 아델레는 다른 칼을 세웠고, 판관은 이 가게의 이름 칸을 비워 두었다고 한다."
- 갈래 `amended`(5장 `kept`, 약 70자): "고친 조례 사본에 이 가게 이름이 적혀 있지요. 판관은 그 한 줄을 보고 왔대요. 위에서는 대리 결투까지 칙령으로 묶으려 한대요."
- 갈래 `base`(약 60자): "조례는 옛 그대로예요. 판관은 그 장부를 보고 왔대요. 위에서는 칼이라면 대리든 아니든 칙령으로 막으려 한대요."
- 증인 줄 `story.end.edict.kept`(약 32자): "판관 이레네는 고친 조례의 사본을 장부 맨 앞에 끼워 두었다."
- 증인 줄 `story.end.edict.failed`(약 33자): "판관 이레네는 옛 조례의 장부를 덮지 않은 채 광장을 떠났다."

**열쇠 `circuit_adele.tres`**(사연 한 문단, 약 188자 — 가장 긴 갈래를 끼워 약 260자)
- 사연: "공증인 견습 아델레예요. 순회 판관 이레네가 칙령을 붙이기 전에, 이 도시 장부에 적힌 판을 제 눈으로 다시 보겠대요. 맨 앞 장의 두 이름, 제 동생이 받은 결투장과 그 맞은편 아고스티노 사범님이 다시 서요. 크게 흔들린 뒤 몸통에 깔끔한 한 줄이면 판이 끝나요. 다른 데를 깊이 베면 그것도 적혀요. 사범님은 막기만 하면 꾸짖듯 찔러 와요."
- 해냄: "몸통에 한 줄, 거기서 사범님이 칼을 내리셨어요. 판관이 그 판을 장부 첫 줄에 적었어요."
- 돌려보냄: "알겠어요. 판관 앞에는 다른 칼을 세워야겠네요."
- 못 해냄: "한 줄은 끝내 나지 않았어요. 판관은 그것도 그대로 적었어요. 값은 없어요."
- 부분: "한 줄은 났는데 다른 데도 깊이 베셨어요. 판관이 그 자리도 적었어요. 덜게요."

**곁 `circuit_prudenza.tres`**(사연 두 문단, 약 250자)
- 첫 문단(귀띔은 끝 문장): "자노비의 누이 프루덴차입니다. 동생이 다른 도시의 옛 결투장을 돌다 돌아와, 판관 앞에 끝을 보는 판을 청하겠답니다. 아버지가 진 판의 이름을 되찾겠다고요. 동생은 두 번 물러서 헛치게 하면 물러서지 않고 곧장 다시 든다고 합니다."
- 둘째 문단: "칼끝을 뒤로 크게 끌고 어깨를 다 열면, 막기를 뗐다 다시 올려 받으세요. 판관 앞에 서기 전에 동생 다리에 줄 하나만 그어 주세요. 다른 데는 스치지도 마세요. 의뢰서 이름 칸에는 동생 이름을 썼습니다. 먼저 쓴 이름은 지웠고요."
- 해냄: "다리에 줄 하나, 거기서 멈췄습니다. 동생은 그 줄을 오래 내려다보더군요. 판관 앞에는 그래도 서겠답니다."
- 돌려보냄: "알겠습니다. 동생 일은 제 셈으로 다시 해 보겠습니다."
- 못 해냄: "줄 하나를 부탁드렸는데요. 동생은 이걸로 더 굳어졌습니다. 값은 드릴 수 없습니다."
- 부분: "다리에 줄은 났지만 다른 데도 스쳤습니다. 셈대로 덜겠습니다."
- 복선(노트): "판관 앞에 서기 전에 … 다리에 줄 하나"(121 — 자노비의 놀라움), "먼저 쓴 이름은 지웠고요"(106 — 프루덴차의 놀라움). 노트의 놀라움을 먼저 쓰지 않는다.

## 작업 목록

구현은 Sonnet 구현자가 한다(묶음 하나에 새로 하나 — 경로 · 계획 버전 · 앞 묶음의 diff 요약을 넘긴다). 메인은 diff를 보고 `tests/check.ps1`을 전경으로 돈다. 골든 쓰기 · 걷기 · 저장 도구 · 이벤트 골든처럼 check 밖의 Godot 부름은 verifier(차례 `story-096e2` — 메인이 먼저 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-096e2\tests\wait_turn.ps1 -Name story-096e2 -MaxWaitSec 0`을 백그라운드로 걸어 TURN을 받고 같은 이름을 넘긴다, 끝나면 실패해도 `-Release`, 폴링 · `sleep` 금지, 출력은 스크래치패드의 UTF-8 파일). 눈 판정은 새 `sonnet` 하위 에이전트가 장 경로를 받아 판정 줄만 돌려준다(메인은 장을 Read하지 않는다).

- **확인 한 줄**: `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn story-096e2 -Budget 450`(작업 나무에서, timeout 600000). `CHECK: PARTIAL`이면 같은 명령을 다시. 기대 요약은 묶음마다 아래에.
- **구현자에게 줄 것**: 불러온 자원은 고치지 않는다. 새 이름은 Grep해 겹치지 않게. `.tres`의 `load_steps`와 ext_resource · sub_resource id를 맞추고 1행 띄어쓰기를 지킨다(`load_steps=NN format=3`). 새 파일은 본뜰 파일(아래)의 칸 차례를 따른다. 편집은 파일 하나 · 몇 줄씩 작게, Edit로 고친 뒤 다시 Read하지 않는다. 작업 나무 밖의 파일은 고치지 않는다. 떨어진 단언은 고치지 말고 보고한다. 글은 "글의 초안"을 글자 그대로. 찍는 줄(`walk,` · `digest,` · `walksum` 등)의 꼴은 바꾸지 않는다. 범위 밖은 고치지 않고 보고만. 30KB 넘는 파일(`tests/ui_shots.gd`는 Grep으로 자리를 찾아 그 범위만)은 통째로 읽지 않는다.

### 작업 0 — 바탕(메인)

| # | 할 일 | 결과 |
|---|---|---|
| ① | 작업 나무 `git status`가 깨끗하고 가지가 `story-101`(2bc7b4e에서 냄)인지, 다른 가지 · 작업 폴더에 101의 진행분이 없는지(`git branch -a --list "*101*"`) 보고 바탕 커밋 `<B>`를 적는다. story-100 C5 트리의 `-Full` OK가 믿는 바탕이라 바탕 재기는 따로 돌리지 않는다 | `<B>` |
| ② | Grep(`docs/` 밖): 결정 2805~2815(`docs/DECISIONS.md`), `"T455"`, `circuit` · `circuit_adele` · `circuit_prudenza` · `zanobi_met` · `amended` · `ACT_TWO_HANDS` · `counter-ch6-key` · `closing-ch6-open` · `closing-ch6-kept`, R09의 조건(`scripts/`에서 `flourish` · `FLOURISH` — 계획을 쓸 때 0). 조합: `opponent_05`를 가리키는 의뢰 열셋(계획을 쓸 때 `silvio_scale` · `dojo_3` · `notary_adele_*` · `dance_hall` · `physician_3` · `town_gown_4` · `dun_master` · `dance_shove_s1_done` · `dance_beat` · `sheath_adele` · `spar`) 가운데 덧조건 없는 몸통 부위가 0인지, `opponent_15`를 가리키는 의뢰(`dance_dawn` — 몸통) 가운데 다리가 0인지 | 모두 0. 몸통 × 05가 0이 아니면 멈추고 메인이 2805를 다시 고른다(다음 후보: 몸통 스침도 × 05 — 스침/유효타는 T404 조합 밖이라 같은 셈이니, 그때는 사용자 결정 ①로 넘긴다) |
| ③ | 고칠 테스트의 닫힌 목록: Grep `chapters.size() == 5` · `chapters.size() != 5` · `"장 다섯"` · `"다섯 장"` · `REAL_ORDER` · `CHAPTER_IDS` · `MIN_DAYS` · `SAVE_DAYS` · `ACT_END_HANDS` · `ACT_END_TALES` · `anselmo_bastiano` · `NEW_FACES` · `"prudenza"` · `NO_PORTRAIT` · `PORTRAITS` · `ROW_COUNT` · `sting_act` · `act_flag` · `CROSSOVER` · `story.end.edict` · `interlude` · `real.size() == 5` · `act == 1` · `== 143`(`tests/`). 계획을 쓸 때 안 것(T2 — `long_frame_tests.gd` 179 · 182~194(T418) · 228, 의뢰 트리 수 `provoke_tests.gd` 270 · `sequence_tests.gd` 193 · `timed_tests.gd` 239): `story_tests.gd` 296 · 1243~1298, `story_screen_tests.gd` 588 · 874~902(T441), `chain_tests.gd` 1329~1430, `story_tests.gd` 1155~1174, `story_tables.gd` 89~100 · 130~135 · 82, `tests/story_save.gd` 14~17, `counter_art_tests.gd` 9 · 56, `score_script_tests.gd` 18, `long_frame_tests.gd` 386~389(실제 데이터의 표시 집합 — 그대로여야 한다) · 399~(T452), `ui_shots.gd` 2561~2570. 그리고 `Fixture.schedule` · `Fixture.without_story`(`tests/story_fixture.gd`)가 실제 장 이야기를 **장 id 목록이 아니라 `chapter != &""`로** 거르는지(목록이면 6장 이야기가 시험용 일정에 새어 C1에 한 줄 더) | C1 · C2에서 고칠 줄의 닫힌 목록 |
| ④ | UI: `ui_shots.gd`에서 실제 일정으로 5장 끝 뒤 · 막간 상태를 짓는 장(`story.end.edict.*` · `StoryLine.interlude_flag` · 2314~의 5장 열 · 1644 `closing-shop-apprentice`)을 Grep해 6장이 들면 진행 줄이 서는 장을 센다. 의뢰인 찍기(`run_client_shots.ps1`)의 목록이 일정의 의뢰를 도는지 본다 | C2 · C4 UI DIFF 기대의 장 이름 · 의뢰인 찍기 수 |
| ⑤ | 읽기: `data/day_schedule.tres`의 `tales`에서 `edict_anselmo`의 자리와 1막 끝 사본의 자리, `data/commissions/story/edict_anselmo.tres`의 결투 곡 칸, `story_walk.gd` `frame_summary`의 `sides=` 꼴과 base `-Long`이 `walkvia` · `walkactslot`을 찍는지(`story_walk_main.gd`) | 2806의 자리 · 곡 칸, C3 W의 읽을 줄 |
| ⑥ | `tests/impact.psd1`: 새 데이터 파일(`data/story/chapter_06.tres` · `data/tales/circuit_*` · `data/commissions/story/circuit_*`)이 고르는 단계(장 · 걷기 골든 · UI 장)와 `chapter_tests.gd`의 조각 | C2 · C3의 `impact.psd1` 줄 |

### C1 — 걷기 도구의 막 1 끝 · 2막 모드(구현자 A)

| # | 파일 | 할 일 |
|---|---|---|
| ① | `tests/story_walk.gd` | 2810 — 막 1 마지막 장 도우미, `_last_chapter` · `_last_of` · `_end_day_of` · `_has_last` · `frame_summary`의 `ch5=`가 그 장을 본다. 머리 주석 25행 · 227행의 한 구절("목록의 마지막 장" → "막 1의 마지막 장") |
| ② | `tests/story_save_main.gd` | 120행의 1막 끝 확인이 ①의 도우미를 쓰게(요약 꼴이 바뀌면 그에 맞춤) |
| ③ | `tests/story_fixture.gd` · `tests/long_frame_tests.gd` | 2811 — `with_act2`의 k, T452 ① ② ③을 k로. 작업 0 ③이 찾은 `Fixture` 거름 줄(있으면) |
| ④ | `tests/golden_day_diff.ps1` | T1 — 스위치 `-SkipFrame`: `walk,` 줄은 10번째 칸부터(frame 칸)를 빼고 견준다(`digest` 꼴의 줄은 그대로 글자째). 스위치가 없으면 지금과 글자까지 같다. 머리 주석에 한 줄(BACKLOG 083-5를 닫음 — C5에서 적음). frame 칸이 정말 10번째부터인지는 구현자가 `story_walk.gd` `walk_line`(443~448행)에서 확인하고 다르면 그 자리로 |

- **확인**: 스위치의 손 확인 — 메인이 `tests\golden_day_diff.ps1 -Before tests\golden -After tests\golden -MinDay 80 -SkipFrame`(같은 폴더 — 다름 0 · `RESULT`가 OK 꼴, Godot 0). check 한 줄 → `CHECK: OK`. 기대: tests 수 그대로 · ALL PASS(T452 포함), `storygold` · `storygold100` SAME(실제 일정에 2막 장이 없어 k = 0 · 막 1 마지막 장 = 목록의 마지막 장). `git diff --stat <B> -- scripts/ data/` → 빈다. 커밋 C1.

### C2 — 6장 데이터 · 표 · 1막 끝 사본 · 골든(구현자 B + 구현자 C + verifier)

| # | 누가 | 파일 | 할 일 |
|---|---|---|---|
| C2a | 구현자 B | `data/story/chapter_06.tres`(새 — `chapter_05.tres`의 꼴, 막간 칸 · 다시 청함 칸 없이) · `data/tales/circuit_adele.tres` · `data/tales/circuit_prudenza.tres`(새 — `scar_nino.tres` · `guild_matteo.tres`의 꼴) · `data/commissions/story/circuit_adele.tres`(새 — `scar_nino.tres`의 꼴, 조건은 `TargetPartCondition` 몸통 · 0 · 30) · `data/commissions/story/circuit_prudenza.tres`(새 — `guild_matteo.tres`의 꼴에 `TargetPartCondition` 다리 · 10 · 30, 그림 칸 없음) · `data/day_schedule.tres`(장 한 줄 · 이야기 두 줄) | 2805 · 2806 · 2807의 칸, "글의 초안" |
| C2b | 구현자 B(같은 호출) | 1막 끝 사본 아홉(`data/commissions/variants/notary_adele_*` · `redirect_serafina_*` · `matteo_signature_*`) | 2809 — `excluded_flags` 끝에 `"story.act.2"` 하나 |
| C2c | 구현자 C(새로) | `tests/story_tables.gd`(`ACT_END_TALES` 세 줄의 `extra_excluded` · `NEW_FACES` 한 줄 · `CHARACTER_KINDS` `prudenza` → `main`) · `tests/story_save.gd`(`CHAPTER_IDS` · `MIN_DAYS` · `MIN_DONES` 칸 하나씩) · `tests/story_tests.gd`(T407 표 넷과 1284행 — edict를 id로 찾음, 296행의 장 목록, `_chain_flags_only`의 첫 얼굴 갈래와 표본) · `tests/chain_tests.gd`(`_face_errors`의 장 곁 갈래와 표본) · `tests/story_screen_tests.gd`(588행 장 수, T441 — `act >= 2`인 장은 끝마다 둘 이하 · `circuit` 두 줄 · 둘 다 이름 든 인물) · `tests/counter_art_tests.gd`(`PORTRAITS`에 `circuit_adele` · `NO_PORTRAIT`에 `circuit_prudenza`) · `tests/score_script_tests.gd`(T490 네 줄 · `ROW_COUNT` 126 → 130) · `tests/ui_shots.gd`(2813 — `closing-interlude-kept`의 카드 열쇠 검사) · `tests/impact.psd1`(작업 0 ⑥) · **T2의 다섯 자리**: `tests/long_frame_tests.gd` 179(`real.size() == 6`) · 182~194(T418 ① ② — `act <= 1`인 앞 다섯 장만 " · 이야기 N장"으로 돌고, 6장은 " · 이야기 2막 1장"을 따로 하나 단언) · 228(앞 다섯 `act == 1` · `circuit`은 `act == 2`), 의뢰 트리 수 143 → 145(`provoke_tests.gd` 270 · `sequence_tests.gd` 193 · `timed_tests.gd` 239) · 작업 0 ③의 나머지 | 아래 T490 줄, 2807 · 2813의 테스트 몫 |
| C2d | verifier | `tests/golden/` 넷 | 아래 "골든 다시 쓰기" |

- **T490 네 줄**(`score_script_tests.gd` — 같은 조건의 앞 줄을 본뜸): `circuit_adele` 해냄 [스침 머리, 유효타 몸통] → 100 · 실수 [유효타 머리, 유효타 몸통] → 70(`relic_3`의 줄과 같은 대본) / `circuit_prudenza` 해냄 [스침 다리, 유효타 다리] → 100 · 실수 [스침 몸통, 유효타 다리] → 90(스침 감점 10). 띠가 다르면 구현자는 고치지 말고 보고한다.
- **먼저 check**(골든 쓰기 전): check 한 줄 → 기대는 걷기 골든 단계만 DIFF, 나머지 ALL PASS. 다른 것이 떨어지면 C2c를 고친다.
- **골든 다시 쓰기**(verifier, 한 번에 하나): ⓐ `tests/golden/`의 `story_walk_100.txt` · `tale_walk_100.txt` · `tale_walk_100_nostory.txt` · `story_walk_500.txt`를 스크래치패드 `gold101\before\`에 베낌 ⓑ `tests\run_story_walk.ps1 -Mode base -WriteGolden` ⓒ `-Mode base -NoStory -WriteGolden` ⓓ `-Mode base -Hands always -WriteGolden` ⓔ `-Mode base -Long -Hands always -WriteGolden` ⓕ `tests\golden_day_diff.ps1 -Before <스크래치패드>\gold101\before -After tests\golden -MinDay 80 -SkipFrame` → `golddays` 줄 넷과 `RESULT` 줄. 기대(T1): `tale_walk_100_nostory` SAME, `tale_walk_100`(`digest` 꼴)은 80일차 앞 다름 0, `story_walk_100` · `story_walk_500`은 `-SkipFrame`으로 80일차 앞 다름 0(스위치 없이 재면 frame 칸 셋 — 장 상태 글자 한 글자 · `circuit_prudenza:0/0/0` · `all_but`의 `circuit` — 때문에 EARLY가 정상이다). **frame 칸 밖이 80일차 앞에서 다르면** 멈추고 메인이 까닭을 찾는다(새 판이 1막 창에 샘 — 위험 R4).
- **확인**: check 한 줄을 `-Long`과 함께 한 번(`... -Budget 450 -Long`) → `CHECK: OK`. 기대: tests 수 그대로 ALL PASS, `INFO T441`의 장마다 줄 끝이 `…/2`(6장), `INFO T424`에 irene 판 2 · prudenza 판 1 · zanobi(곁 하나 더), `INFO T440` 막 끝 이야기 4줄, `INFO T404` 둘인 열쇠 수가 C1과 같음, 걷기 골든 넷 SAME, `storylong`의 `bandact` 줄(메인이 C3 판정에 옮겨 둔다), UI DIFF는 작업 0 ④가 적은 장뿐, OLD14 골든 SAME. `git diff --stat <B> -- scripts/` → 빈다. 커밋 C2(골든 넷 포함).

### C3 — 걷기 재기 · T455 · 저장 도구 · 단의 날(verifier + 구현자 D)

1. **W — 걷기**(verifier): `tests\run_story_walk.ps1 -Mode base -Long -Hands always,half,halfb,fail,failhurt,declinekey` → UTF-8 파일. 메인이 그 파일에서 읽는다(줄 읽기만 — 다시 돌리지 않는다):

| 줄 | 판정 |
|---|---|
| `bandact,<손>,2,circuit,<첫날>,…` | 여섯 모두 `OK`(띠는 `ACT_BANDS`). 막 2 끝 줄의 `EARLY`는 무시 |
| `bandact,<손>,1,…` · `bandend` · `walksum`의 `ending=` · `ch5=` | 막 1의 줄 — 여섯 모두 1막 띠 안(`OK`), `ch5=`의 장이 5장 |
| `walk,<손>,<날>,…`의 9번째 칸(`front`) | 손마다 `notary_adele_` · `redirect_serafina_` · `matteo_signature_` · `anselmo_bastiano_`가 그 손의 6장 첫날 앞에 하나 이상(2809). 0인 손이 나오면 멈추고 손 · 5장 끝 날 · 6장 첫날을 사용자에게(위험 R5) |
| `walksum`의 `sides=`의 `circuit_prudenza:<첫날>/…` | always의 첫날이 82인가(2814). 손마다 첫날을 보고서에 |
| `walksum`(always · fail)의 6장 첫날 | 2812의 저장 날 = 첫날 − 1(기대 79 · 114) |

2. **구현자 D**(새로 — W의 값 · C2 diff 요약을 넘긴다):

| # | 파일 | 할 일 |
|---|---|---|
| ① | `tests/chapter_tests.gd` · `tests/impact.psd1`(작업 0 ⑥의 조각) | T455(2815) — 목록의 T261 줄 뒤에 한 줄 |
| ② | `tests/story_save.gd` · `tests/story_save_main.gd` · `tools/play-story-ch1.ps1` | 2812 — W가 준 날 둘로 |
| ③ | (W에서 always 첫 얼굴 ≠ 82일 때만) `data/opponents/opponent_15.tres` · `tests/fifteenth_opponent_tests.gd`(T453 ②의 기대) | 2814 — `from_day` 넷을 같은 간격으로 |

3. **확인**: check 한 줄 → `CHECK: OK`. 기대: tests +1(T455) ALL PASS, 골든 SAME. ③을 했으면 verifier가 `tests\run_event_digest.ps1`을 돌려 메인이 자노비 네 줄만 새 출력으로 바꾼 뒤 다시 돌려 `EVENT DIGEST OK 60 skipped 0`(골든은 같은 C3 커밋에).
4. **저장 쓰기**(verifier, 한 번에 하나 — 사용자 저장을 덮지 않는 따로 둔 파일): `tools\play-story-ch1.ps1 -Day 79 -NoPlay`, `-Day 114 -NoPlay`, `-Day 61 -NoPlay`(2810 뒤에도 1막 끝 확인이 서는가). 기대: 셋 모두 `STORY SAVE OK`, 79 · 114의 `STORY SAVE FRONT`는 그날 손님(6장 열쇠는 다음 날), 61은 `STORY SAVE ACTEND hand=always ending=60`. 커밋 C3.

### C4 — UI 장 셋(구현자 E)

| # | 파일 | 할 일 |
|---|---|---|
| ① | `tests/ui_shots.gd` · `tests/run_ui_shots.ps1` · `tests/impact.psd1` | 2813의 새 장 셋(2314~의 실제 5장 열 꼴 — 실제 일정 · 저장 표시로 짓고, storyfit 명단에 셋), `$count` 164 → 167과 머리 주석 한 줄, `impact.psd1`의 6장 파일 · 이야기 · 의뢰에 세 장 이름 |

- **확인**: check 한 줄 → `CHECK: OK`. 기대: UI 167장, 오류 줄 0, NEW 셋, DIFF 0(C2에서 바뀐 장은 그때 받음).
- **눈 판정**(새 `sonnet` — check의 UI 출력 폴더에서 새 장 셋): (가) `counter-ch6-key`의 꼬리표가 "이야기 2막 1장"이고 사연 둘째 문단(갈래)이 잘리지 않음 (나) `closing-ch6-open`의 머리가 "2막 1장 「지켜보는 사람」"이고 열림 글이 잘리지 않음 (다) `closing-ch6-kept`에 끝 글과 이레네 증인 줄이 서고 겹치지 않음. 판정 줄만. 커밋 C4.

### C5 — 문서(메인)

- `docs/DECISIONS.md` 2805~2815 한 줄씩(실행 줄: W의 손마다 6장 첫날 · 첫 얼굴 날 · 저장 날).
- `docs/rules/commissions.md`: 60행(1막 끝 사본 넷 모두 `story.act.2`로 2막 첫 장에서 닫힘 — 계획 101), 61행(장의 손님 — "실제 일정에는 1 · 2 · 3 · 4 · 5장" → "1~5장과 2막 1장(6장)", 6장 한 구절: 「지켜보는 사람」 · id `circuit` · `act = 2` · 열쇠 공증인 견습 아델레의 몸통 유효타만 × 아고스티노(광장) · 곁 자노비의 누이 프루덴차의 다리 스침도 × 자노비(첫날 + 2 — 첫 얼굴, 표시 `zanobi_met`) · 문 20 · 12 · 80 · 18 · 115 · 갈래 `amended` → `base` · 증인 줄 이레네 둘, 장 데이터 규칙 ③의 예외 하나 더 — 새 얼굴의 첫 판인 곁은 `NEW_FACES`의 문 하나를 `sets_flags`에 둔다).
- `docs/rules/day-and-reputation.md` 16행(2813의 한 구절).
- `docs/story/characters.md`: `## adele` S2 → 〔판〕(6장 열쇠), `## agostino` S2 → "몸통에 한 줄에서 멈추는 판의 상대"로 고치고 〔판〕, 둘의 "나오는 판"에 6장 파일. `## zanobi` 겉 · S0 · S1 → 〔판〕 또는 〔비침〕(곁 사연), S2는 "6장 곁 〔판〕 · 나머지 → 110 · 115 · 121", 칼과 사연의 날(2814를 따름), 나오는 판에 `circuit_prudenza`. `## prudenza` 예정 줄 지움, 겉 · 장점이 곧 약점 → 〔판〕(곁 사연 — 서명 칸), 속 · S0 · S1 → 〔비침〕 또는 106, 나오는 판. `## irene` 겉 → 〔비침〕(끝 글 · 증인 줄), S2의 "표시는 101"을 끝으로 고치고 남은 몫을 105(첫 소식) · 110 · 115 · 118 · 121로, 나오는 판에 `chapter_06.tres`. 수는 C2 check의 `INFO T424`.
- `docs/story/characters-audit.md`: prudenza(예정 → 메인 — 101 끝) · irene · zanobi · adele · agostino 줄, 배정 줄 "101 칸 2 — 끝".
- `docs/style/act2-faces.md`: `## prudenza`에 "101에서 그림 없이(색 도형) 섬 — 106b", `## adele` 바뀜 그림 101b가 시작 가능함 한 줄.
- `docs/BACKLOG.md`: 087-1 → "105가 6장 뒤 소식으로(2808)", 072-2 → "6장 열쇠 끝 — 121 · 3막 남음", 098-2 닫음(2809), 101-1(6장이 마지막 장인 동안 6장 끝 뒤 폐점 카드에 다음 장 줄이 없다 — 105가 닫음), 101-2(사용자 결정 ① — 답이 (나) · (다)면 열쇠 조건을 바꾸는 작은 고침), 101-3(2막 열쇠의 차례 — 110이 8장을 첫 피 × 15로 바꿀지, 2805).
- `docs/plans/097-act2-roadmap.md` 291행 101 줄에 "끝(…)" 한 구절(열쇠 조건 2805 · 소식 105로 2808 · 첫 얼굴 문 2807).
- `docs/HANDOFF_BOARDS.md`: 판 S-L-3 절(아래 "판 S-L-3"을 옮기고, 099 · 100의 곁 물음 · 덧물음 절이 그 아래에 붙음을 한 줄로).
- `docs/PROGRESS.md` 끝 · 보고서 `docs/reports/101-chapter6-circuit.md`(check 요약 · 골든 날 견줌 · W 표 · 저장 줄 · UI 눈 판정 · 사용자 결정 ① ②).
- `CLAUDE.md` 9장 진행 중 ① 줄에 "101(2막 1장 — 6장 `circuit`, 자노비 첫 얼굴) 끝, 다음은 102 · 곁 101b".
- **번호가 바뀌는 커밋 앞**: `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn story-096e2 -Full -Long -Budget 450`을 OK까지(PARTIAL이면 다시). 그 뒤 `docs/HANDOFF.md` 1번 "다음은 102 · 곁 101b · 100b 시작 가능" 커밋, 멈춰 `/clear`를 청한다(CLAUDE.md 11장).

## 완료 기준

- 목표와 범위 1~8이 모두 확인됨: 끝의 `check.ps1 -Full -Long` `CHECK: OK`(tests +1 ALL PASS · 걷기 골든 넷 SAME · OLD14 SAME · 이벤트 골든 SAME · UI 167장 DIFF 0), C3 W 표의 판정이 모두 맞음, 저장 셋 `STORY SAVE OK`, `golden_day_diff -MinDay 80 -SkipFrame`의 80일차 앞 다름 0(frame 칸 밖 — T1), `git diff --stat <B> -- scripts/` 빈다.

## 위험

- **R1 — 6장이 띠 밖**: 해낸 수 12 · 뜸 18은 098 시험용 장의 값이고 실제 장도 같은 칸이라 첫날은 098과 같아야 한다. 다르면(새 곁 · 열쇠가 해낸 수를 바꾸지 않으니 원인은 1막 끝 사본의 닫힘) 문 칸을 고치지 말고 멈춰 사용자에게 — 문 값은 098의 사용자 답이다.
- **R2 — 걷기 도구의 막 1 끝(2810)이 덜 고쳐짐**: 증상은 C2 뒤 `ending=` · `bandend` · `ch5=`가 6장 날을 찍는 것. C2 확인의 `-Long`에서 101 앞 값과 견준다.
- **R3 — 열쇠의 조합(2805)**: 작업 0 ②에서 (몸통, 05)가 이미 있으면 멈춘다. 판 S-L-3 ③에서 "첫 피가 아니라 아쉽다"가 나오면 사용자 결정 ① (다)로 101a.
- **R4 — 1막 창에 새는 판**: 새 이야기 둘은 장 이야기라 6장이 열리기 전에는 서지 않는다. 80일차 앞 골든이 frame 칸 밖에서 다르면 `Fixture`의 거름(작업 0 ③)이나 일정 자리(⑤)를 의심한다.
- **R5 — 1막 끝 사본을 못 만나는 손**: 2809로 6장 첫날에 닫히니 늦은 5장 끝 손(fail 115 첫날)은 사본을 짧게 본다. 098 W1은 모두 만났다 — 0인 손이 나오면 사본에 `story.act.2`를 다는 대신 장 문 이틀 뒤로 닫는 길(코드)이 필요하니 사용자에게.
- **R6 — 6장이 마지막 장인 동안**: 6장을 끝낸 손의 폐점 카드에 다음 장 줄 · 소식이 없다(105까지 — BACKLOG 101-1). 실제 일정 100일 골든의 끝(80~100일)이 105에서 다시 바뀐다.

## 규칙 갈래에 알릴 파일

규칙 갈래(R09 — 작업 폴더 `bravi-r02b`)가 이 가지를 받을 때 부딪칠 곳. C5 보고서와 HANDOFF에 이 목록을 적는다.

- 골든: `tests/golden/story_walk_100.txt` · `tale_walk_100.txt` · `story_walk_500.txt`(80일차~), UI 장(`closing-interlude-kept` · 작업 0 ④의 장 · 새 셋).
- 표: `tests/score_script_tests.gd`(T490 네 줄 · `ROW_COUNT` 130 — 규칙 갈래의 줄과 합칠 때 수를 더한다), `tests/story_tables.gd`(`ACT_END_TALES` · `NEW_FACES`), `tests/chain_tests.gd`(`_face_errors`), `tests/story_tests.gd`(`_chain_flags_only` · T407).
- 데이터: 1막 끝 사본 아홉의 `excluded_flags`(규칙 갈래가 덧조건을 얹으면 칸이 다르니 손으로 합침), `data/day_schedule.tres`.
- 조합: (몸통, 05) · (다리, 15)가 이제 하나씩 — 규칙 갈래가 같은 조합의 판을 더하면 T404.

## 110 · 105 · 102에 넘기는 것

- **102**(자노비 되풀이 판): `dance_dawn` 등 자노비 판에 `requires_flags ["zanobi_met"]`(2807 — T428 ②가 잡는다). 단의 날은 2814의 결과.
- **105**(7장): 6장 뒤 도시 소식 둘(이레네 첫 소식 · 087-1 — 2808), 6장이 마지막이 아니게 되며 걷기 골든 끝이 다시 바뀜(R6), `chapter_wait_days`의 꼴.
- **110**(8장): 열쇠의 조건을 첫 피 × 15로 바꿀지(2805 — BACKLOG 101-3), 자노비 S2의 남은 몫.
- **101b**(아델레 바뀜 그림): 열쇠 의뢰의 `client_portrait` 칸 하나 · `PORTRAITS` 줄.

## 판 S-L-3(2막 첫 재미 판 — 로드맵 253행, C5에서 `HANDOFF_BOARDS.md`로)

- 저장: `tools\play-story-ch1.ps1 -Day 79`(늘 해냄 — 그날을 치르고 폐점에 6장이 열림, 다음 아침 6장 열쇠) · `-Day 114`(못 해냄 — 5장 `failed`, 늦어도로 열림).
- 물음 다섯: ① 새 이야기가 열린다는 느낌 — 막간 카드가 끝나고 막의 곡과 "2막 1장" 머리가 서는 폐점 ② 두 저장에서 6장 사연의 둘째 줄(고친 조례 / 옛 조례)이 다르게 읽히는가 ③ 판관이 본다는 무게 — 판정은 1막과 같고(0줄) 글과 증인 줄만 다르다, 그걸로 충분한가 ④ 곁 판의 자노비 — 칼이 1막 상대들과 다르게 느껴지는가(그림은 빌린 몸, 못 해냄 저장은 2단) ⑤ 같은 꼴 조건의 되풀이 — 몸통 유효타만 · 다리 스침도가 지루한가(사용자 결정 ①과 이어짐).
- 099 · 100의 곁 물음(이름 · 자노비 덧물음 (가-1)~(자))은 이 판에 그대로 붙인다.
