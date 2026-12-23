# 계획 129 — 2막 6장 「끝을 보지 않는 판」(11장 `unended` — 열쇠 자노비 제 도전장 · 무장 해제 세 번 × 자노비 끝 단 · 다시 청함 2 · 사흘 · 2막 막간 판 · 10장 뒤 소식 둘 · 걷기 `-Mode only11`)

- 계획 번호: 129 · 버전 **v1.1** · 2026-12-23
- **고침(v1.1 — 1회차 검토, 메인이 고침)**: tech **T1**(C2 ② · ③ — 봇 단계를 `check.ps1 -Turn story120d -Bots …`로, 차례를 받는 길) · **T2**(3175 · C2 ⑤ — `closing-interlude2-kept`의 카드 열쇠는 head · mood 둘, 벽 칼집은 `SCABBARD_UNTIED_PATH`) · tech 권고(C1b T450 [②]의 가드 · "알릴 파일"에 셋) · design 권고(열쇠 사연에 "끝까지" 한 번 · T479 ⑤).
- 개발 단계: 6단계 뒤의 메인 스토리 묶음(진행 중 ①, 2막 뼈대)이고 새 단계가 아니다. 2막의 마지막 장이지만 3막 로드맵(124)은 이 계획의 범위가 아니다. 그림 0장. 메인이 대신 고르는 묶음이라 고름은 결정 번호로 적는다.
- 작업 나무: `C:\godot\bravi-story120d`(가지 `story-120d`). 작업 0 ①이 같은 나무에서 가지 `story-129`를 낸다(118의 꼴 — 메인이 `story-120d`에 잇기로 하면 그대로). 이 계획의 모든 경로는 그 나무 아래다. `C:\godot\bravi`의 파일은 읽지도 고치지도 않는다.
- 번호: 결정 **3166~3176**, 테스트 **T479**(11장 데이터 — `tests/chapter_tests.gd`) · **T480**(걷기 도구 `only11` — `tests/long_frame_tests.gd`). 작업 0 ②가 다시 Grep하고 겹치면 다음 빈 번호를 쓴다.
- `scripts/`는 **한 줄 고침 하나**(`scripts/economy/day_state.gd` `interlude_untied()` — 3170). `scripts/duel/` · `scripts/ai/` · `scripts/commission/`는 0줄, 상대 파일 0줄(`data/opponents/` — 127 · 128과 겹치지 않게).
- 믿는 바탕: 120d2 끝 `check.ps1 -Full -Long` OK(`k1-3a558c6`). 합친 수: `ROW_COUNT` 406 · 의뢰 트리 252 · 상대 18 · UI 202(`$count` 192) · 장 10 · `ONE_OFFS` 52 · `load_steps` 427 · `R08F_SWAPPED` 18. 창 `walkratio2,always,181-210` 19/90 · `211-240` 10/90. 바탕 재기는 따로 하지 않는다.
- 이 가지에는 결투 손맛 계획 121 · 122 · 125가 들어 있고 126(가지 `duel-126`) · 127 · 128(가지 `story-120`의 WIP — 첫 자세의 반격 부위 `pose_openings`)은 없다. 이 계획은 판정을 고치지 않는다.

## 알림(사용자 결정 아님 — 막지 않음, 보고서 4번에)

- **① 창 211-240에서 이 계획의 몫은 +1이다(로드맵 · 3104의 +2가 아님)**(3173): 다시 청하는 장은 곁을 두지 않는다(064 1579 — 다시 청함이 장의 첫날을 옮기고 065 테스트가 데이터로 본다). 늘 해냄 손은 11장 열쇠 220일차 하나로 10 → 11/90, 목표 19/90까지 남은 **8은 130**이 진다.
- **② 자노비의 의뢰인 그림은 색 도형**(3166): 이 나무에 `assets/art/clients/zanobi.png`가 없다. 곁 세션 100b(가지 `art-100b`)에 의뢰인 그림이 들어 있으면 합칠 때 `client_portrait` 한 칸과 `NO_PORTRAIT` → `PORTRAITS` 한 줄, 없으면 곁 129b(생성 — 같은 사람은 몸 · 머리 · 옷 그대로)로 넘긴다(BACKLOG 129-1).
- **③ 2막 막간 판의 칼집 그림을 한 줄로 바로잡는다**(3170): 지금 `DayState.interlude_untied()`는 막간 판의 장이 `unties_scabbard`일 때만 참이라, 1막을 해낸 가게가 2막 막간 판에서 묶인 칼집을 보게 된다(벽은 풀린 그림). 규칙 갈래와 함께 쓰는 파일이라 "알릴 파일"에 적는다.

## 근거

- **로드맵 097**: 머리 7행(이름 바꿈 — 루도비코 = 자노비, 누이 비앙카 = 프루덴차, 지네브라 = 리차르다), 8행(번호 옮김 — 옛 121 = 129), 84행(11장 `chapter_11` · `unended` · 「끝을 보지 않는 판」 · 의뢰인이 곧 상대 · 무장 해제 × 15 · 광장 · 다시 청함 2 · 사흘 · 곁 없음(1579) · 갈래 "10장 끝 · 8장 끝"), 85행(열쇠 꼴의 차례 끝 = 무장 해제), 87행(의뢰인 권고 = 자노비 제 도전장), 99행 · 2757(11장 문 20 · 12 · 220 · 22 · 262 · 매듭 4), 101행(못 해냄 손 2막 끝 ≤ 290), 104행(클라이맥스 한도 — 129가 `only11` · `ch11worst`로), 110행 · 2758(2막 막간 판 `story.interlude.2`는 072의 틀, 막간 손님 판 `story.end.unended.*`와 막간 연계는 130), 147 · 154행(프루덴차 · 리차르다 = 11장 증인), 2773 278~280행(매듭 문 꼴 (a) — `requires_knots`에 2막 연계 id, `min_knots` = 그 수, 11장 [㉠ ㉡ ㉢ ㉣]), 2770 S-L-6(131 — ① 무장 해제 클라이맥스 · 다시 청함 ② 2막 끝이 3막을 기다리게 하는가 ③ 늦어도의 열쇠 단), 317행(129 줄 — 범위 · 완료 기준).
- **091 2166**: 클라이맥스는 `DISARM` — "칼을 떨구되 꺾지 않는 판", 맞수는 누구에게 부림받지 않음, "위"는 이름 없이, 판관은 말 · 기록으로만.
- **098 2778 · BACKLOG 073-1**: `-Mode only5 -Hands ch5worst`는 열쇠 아홉 번(2 · 4 · 7 · 10 · 12 · 14 · 17 · 19 · 21일차), 설 차례를 뺏긴 날 0 — 기다림의 합만으로 19일(한도 18), 실제 일정 `ch5=60/failed/78/18/9/3` OK. 다시 청함 2 · 사흘 · 돌려보냄 2 · 이틀이 같은 장의 최악 손은 기다림의 셈만으로 19일이다.
- **064 1579**: 다시 청하는 장(`retry_limit > 0`)에는 곁을 두지 않는다.
- **072**: 2689~2694(막간 판 = 첫머리 판 · 표시 `story.interlude.<막>` · 조건 "막의 마지막 장이 끝났고 다음 장이 안 열림" · 카드 머리 "막간 — 「%s」 뒤" · 본문 110자 세 문단 · 줄 40자 둘까지 · 줄의 flag는 데이터 표시 · 앞 장 끝 표시 · `story.act.<k>`), 2690(저장 예산의 예약 이름에 `story.interlude.2`가 이미 있음).
- **118**(바로 앞 장 — 이 계획의 꼴), **115** · **101**(자노비 첫 얼굴), **100**(자노비 — 끝 보기, 단 1~5 · 82 · 96 · 110 · 124 · 138일차, 그 뒤 단 없음).
- **BACKLOG**: 118-2(10장이 마지막 장인 동안 10장 끝 카드에 다음 장 줄 · 소식이 없다 — 129가 닫음), 119-1(창 211-240 10/90 · 남은 몫), 119-2(자노비가 211일차 `widow_4`에 섬 — 11장 아흐레 앞, S-L-6 덧물음 ④), 119-3(㉧ `widow_kept` · `knot.widow` 211일차 — 11장 증인 · 매듭은 129가 고름), 072-2(아델레의 2막 끝 증인 자리 — 129), 075c-2(늦어도 장의 열쇠 단 — 보고서에), 120d2-3(골든이 바뀌는 계획은 골든 다시 쓰기를 첫 check 앞에).
- **인물 노트**(`docs/story/characters.md`): `## zanobi` 577~590(S2 "11장에는 제 도전장을 들고 의뢰인으로 한 번 카운터에 서서 무장 해제를 청한다" 〔노트만 → 129〕 · 놀라움 588 "11장 다시 청함의 둘째 판 앞에서 … '끝까지'에 줄을 긋고 처음 '첫 피까지'를 묻는다" 〔노트만 → 129〕 · 말씨 반듯한 하오체 · 짧은 문장 · 아버지 이야기에서만 길어짐 · 버릇 "두 번 물러서 헛치게 하면 곧장 다시 든다"), `## irene` 645("그 뒤 129가 한 줄"), `## prudenza` 659("11장 증인 후보 줄은 129로 — 해냄 표시로 갈린다"), `## lamberto` · `## nino`(막간 줄).
- **데이터에서 읽은 것**: `data/story/chapter_05.tres`(다시 청함 칸 `retry_limit 2` · `retry_wait_days 3` · `retry_paragraphs` 둘 · `retry_text` %d · 막간 칸 아홉 · `interlude_lines` 다섯), `data/story/chapter_10.tres`(2막 장 꼴), `data/tales/edict_anselmo.tres`(`from_day 1` · `decline_returns 2` · `decline_wait_days 2` · `chapter_wait_days 0`), `data/commissions/story/edict_anselmo.tres`(무장 해제 서브 자원 · `duel_music` grave · 보수 55 · 팁 30 · 평판 1/3/−1/1 · `haggle_min_stars 0`), `data/commissions/chains/leaflet_4.tres` · `lastsheath_3.tres`(2막 무장 해제 — `disarms_needed 3` · `hit_penalty 40` · `short_penalty 10` · `partial_scores (0, 20, 40)` · 자세 7 · 3), `data/opponents/opponent_15.tres`(단 다섯 — `from_day` 96 · 110 · 124 · 138, 그 뒤 없음 → 220일차 이후 모든 손 5단), 표시 `letter_kept`(㉠ 끝) · `widow_kept` · `knot.widow`(㉧ 끝 `widow_4`) · `lastsheath_kept` · `lamberto_met`(8장 곁).
- **조합**: `opponent_15`를 가리키는 의뢰는 열(`sandro_gauntlet` · `pasqua_shelf` · `hatter_apprentice` · `dojo_zanobi` · `dance_dawn` · `rite_lamberto` · `league_serafina` · `circuit_prudenza` · `widow_4` · `letter_4`)이고 무장 해제 판은 0 — **(무장 해제, −, 15)는 0**이라 `PAIRED` 그대로.
- **코드 · 테스트에서 읽은 것**: `scripts/story/story_text.gd` 330~364(`text_problems` — 갈래 · 다시 청함이 있으면 열쇠 사연은 한 문단, 사연 + 갈래 / 다시 청함 문단 각각 280자 · 두 문단), 368~433(`news_problems` — 다시 청하는 장 뒤 소식 금지 ③, `wait_days` 1 ~ 다음 장 `min_day` − 이 장 `min_day` − 2, 열쇠가 다시 오는 날 금지, 마지막 장 뒤 금지), 436~482(`cameo_problems` — 60자 · `ends` · 앞 장 끝 표시 허용), 486~(`interlude_problems` — 막의 마지막 장만 · 여덟 칸 · 제목 12 · 표시 30 · 형편 40 · 본문 110 · 줄 40), 상수 `CAMEO_LIMIT 2` · `INTERLUDE_LINE_LIMIT 2`. `scripts/story/story_line.gd` 261~301(`act_last` · `interlude_now` · `scabbard_untied`), `scripts/economy/day_state.gd` 267~269(`interlude_untied`), `scripts/story/prologue_panel.gd` 33~36 · 90(판의 칼집 그림은 `interlude_untied()`만 본다). `tests/story_walk.gd` 19 · 37 · 38(`FIVE_HANDS` · `CH5_SPAN_LIMIT 18` · `CH5_STOOD_LIMIT 9`), 83(`is_score_hand`), 218~232(`_fight` — 5장 손은 `last_chapter`의 열쇠만 진다), 236~242(`_last_chapter` — 막 1의 마지막 장), 266~279(`_declines_now`), 313(`_fight`의 부름 — `_last_chapter(schedule)`), 506~514(`only5_schedule` — `Fixture.without_story` + 시험용 5장), 802~809(`ACT2_GATES` ch11 `[20, 12, 220, 22, 262]`), 1546~1563(`_end_day_of` · `_act_end_day_of`), 1641~1687(`frame_summary` — `ch5=` · `ch5limit=` 칸), `tests/story_walk_main.gd` 76~109 · 140 · 162~176(모드 목록 · 기본 손 · 일정 짓기), `tests/run_story_walk.ps1` 17 · 28(`ValidateSet`) · 84(줄 거름 — `walksum` 든다), `tests/story_fixture.gd` 77~85(`without_story`), `tests/story_tests.gd` 1259~1309(`REAL_GATES` · `REAL_REQUIRES` · `KNOT_TARGET` · `REAL_ORDER` · T407 [④] `edict.latest_day + CH5_SPAN_LIMIT <= ACT1_WINDOW_END`), `tests/story_screen_tests.gd` 1168~1181(T449 ⑦ — `interlude_untied`의 단언) · 1190~1221(T450 [②] "막간 칸을 가진 장이 edict 하나"), `tests/story_words_tests.gd` 119~123 · 237~239(T572 무장 해제 — "떨어뜨/쳐내/쳐 내/놓치" · 수 · "받아넘" · 피 낱말, `T530_FILES`가 훑는 목록(edict 뺌)), `tests/disarm_tests.gd` 978(`T530_FILES` — 짧은 틈 감점을 가진 무장 해제 의뢰의 닫힌 목록), `tests/score_script_tests.gd` 19 · 936~942 · 1000~1001(`ROW_COUNT` 406 · `disarm_one` · `disarm_one_hit` · `giovanna_inlaw` 두 줄), `tests/verify.ps1` 25 · 250~254 · 630(봇 `edict5*` — `-Guard parry -Jitter 0.15 -Counter disarm -Finisher off`), `tests/run_duel_stats.ps1` 33 · 41(`disarm` · `disarm_naive` · `-Habits`), `tests/run_ui_shots.ps1` 102(`$count 192`), `tests/ui_shots.gd` 169~215(장 목록 — ch5 · interlude · ch10) · 3158 · 3180(storyfit 접두).
- **규칙**: `docs/rules/commissions.md`(장의 손님 단락 · `DISARM` 판 목록 · 첫 문단 귀띔 · 280자 · 5297), `docs/rules/day-and-reputation.md` 16행(막간). 확인 길은 `docs/rules/workflow.md` "확인의 고르기".

## 목표와 범위

이번 작업으로 확인할 결과:

1. **실제 일정에 2막 6장이 선다**: `data/story/chapter_11.tres`(id `unended` · 「끝을 보지 않는 판」 · `act = 2` · 문 20 / 12 / 220 / 22 / 262 · `requires_knots ["letter", "inn", "leaflet", "marketday"]` · `min_knots 4` · 다시 청함 2 · 사흘 · 곁 없음). 화면의 이름 "2막 6장". 10장 끝 뒤 폐점 카드에 다음 장 진행 줄이 선다(BACKLOG 118-2 닫음).
2. **손 여섯이 2막 끝 띠 안에서 11장을 끝낸다**: always · declinekey · half · halfb는 262 앞(`walkvia` 문), fail · failhurt는 262(늦어도). `bandact,<손>,2`의 끝 줄이 `ACT_BANDS`(always 220~240 · half 220~270 · declinekey 220~250 · fail 220~290) 안 — `EARLY`가 아닌 `OK`. 6~10장 줄 · 막 1 줄 · `walkknot`은 129 앞과 같다.
3. **11장 사연이 10장 · 8장의 끝으로 갈린다**: 열쇠 사연의 둘째 문단이 갈래 셋(`inked` — 10장 해냄 / `marked` — 8장 해냄 / `base`), 다시 청한 판은 다시 청함 문단 둘.
4. **자노비 S2의 끝과 놀라움이 선다**: 의뢰인으로 처음 카운터에 서서 제 도전장으로 무장 해제를 청하고, 첫 다시 청함 문단과 해낸 끝 · 못 해낸 끝 글에서 도전장의 "끝까지"에 줄을 긋고 처음 "첫 피까지"를 묻는다.
5. **2막 막간 판이 선다**: 11장이 끝난 다음 날 첫 카운터에 막간 판(「판관의 장부」 — 끝마다 본문 · 줄 둘까지), 그 뒤 폐점 카드 머리 "막간 — 「판관의 장부」 뒤" · 형편 한 줄, 처음 화면 " · 이야기 막간 — 「판관의 장부」 뒤", 판을 닫으면 `story.interlude.2`. 1막을 해낸 가게의 판은 풀린 칼집 그림이다(3170).
6. **10장 뒤 소식 둘**(자노비 · 이레네 — BACKLOG 118-2 닫음).
7. **걷기 도구**: `run_story_walk.ps1 -Mode only11 -Hands ch11lose,ch11losedecline,ch11worst`의 `walksum`이 셋 모두 `ch11limit=OK`(한도 `CH11_SPAN_LIMIT 19` · `CH11_STOOD_LIMIT 9` — 3172).
8. **봇 띠**: 열쇠 무장 해제 세 번 × 자노비 5단 — 아는 손 띠 안(3174).
9. **창 211-240의 몫 1**: 늘 해냄 · 반반 · 반반b `walkratio2,<손>,211-240`이 10 → 11(3173).
10. **골든은 10장 뒤 첫 소식 날부터만 다르다**: `story_walk_500`은 `golden_day_diff -MinDay 202 -SkipFrame` OK(202 = 늘 해냄 10장 첫날 192 + 소식 ①의 10일), `story_walk_100` · `tale_walk_100` · `tale_walk_100_nostory` · OLD14 골든 SAME(`-SkipFrame` 견줌 — `story_walk_100`의 frame 칸은 장 상태 열이 열한 칸이라 다시 쓴다).
11. **장 밖은 그대로**: 상대 파일 · 날 파일 0줄, 다른 의뢰 0줄, `scripts/`는 3170의 한 줄뿐. 이벤트 골든은 상대 파일이 그대로라 돌리지 않는다.

**범위 밖**: 2막 막간 손님 판(`story.end.unended.*` 사본 셋) · 막간 연계 둘 · 226~240일차 판(130), 자노비의 의뢰인 그림(곁 100b · 129b), 자노비 6단(늦은 단 — 3막 로드맵이 본다), 11장 뒤 소식(막의 마지막 장 — `news_problems`가 막음), 3막 첫 장 · `gap_days`(3막 로드맵), 판 S-L-6의 저장 날(131).

## 설계 결정

### 3166. 11장 열쇠 = 젊은 귀족 자노비 제 도전장 · 무장 해제 세 번 × 15 자노비(5단 — 끝 단) · 광장 · 다시 청함 2 · 사흘(**메인이 대신 고름** — 로드맵 84 · 85 · 87행, 2166)

- **의뢰인이 곧 상대인 까닭**: 로드맵 87행의 권고 그대로다(맞수가 카운터에 서는 단 한 번 — 3장 `ledger_serafina`의 꼴). 누이 프루덴차의 의뢰는 ㉠에서 이미 "제 이름으로 청한 집안의 판"으로 놀라움을 썼다(`letter_4`). 자노비가 "끝을 보는 판"을 청하고, 이 가게는 그 판을 무장 해제로 받는다 — 판이 끝을 보지 않는 것을 자노비 스스로 판의 조건으로 내건다("이 가게 칼이 끝을 보지 않는다면 … 칼을 세 번 떨어뜨려 보시오"). 원칙 3(비살상) · 2166(클라이맥스는 `DISARM`)을 지킨다.
- **조건 값**: `DisarmCondition` — `disarms_needed = 3` · `min_margin = 0.5` · `hit_penalty = 40` · `graze_penalty = 0` · `short_penalty = 10`(한도는 기본값 25) · `partial_scores = PackedInt32Array(0, 20, 40)` — 2막 무장 해제 판(`leaflet_4` · `lastsheath_3`)과 같은 칸이고 T530 ②(10 · 25 · 0)를 지난다. 5장의 여섯 번(`edict_anselmo`)은 한 장에 판이 셋까지 서는 다시 청하는 장에서 길다(1857 — 5장 띠 평균 40~90초). 수는 3174의 사다리가 고칠 수 있다.
- `data/commissions/story/unended_zanobi.tres`(`edict_anselmo.tres`의 칸 차례): `client_name = "젊은 귀족 자노비"` · 조건 위 · `opponent_15` · `piazza` · `duel_music = &"mus_duel_grave"` · **그림 없음**(`client_portrait` 줄과 그 ext_resource 없음 — 알림 ②) · `opponent_posture_max = 7` · `opponent_recover_posture = 3`(2막 무장 해제 판과 같음) · 보수 55 · 팁 30 · 평판 `{"accept": 1, "success": 3, "fail": -1, "win": 1}` · `haggle_min_stars = 0`(흥정 대답 없음) · 플래그 넷 빔 · 짝 없음 · 덤 없음 · 덧조건 없음. `load_steps`는 ext · sub 수로 다시 센다.
- `data/tales/unended_zanobi.tres`(`edict_anselmo.tres`의 꼴): `id = &"unended_zanobi"` · `from_day = 1` · `decline_returns = 2` · `decline_wait_days = 2` · `chapter = &"unended"` · `chapter_wait_days = 0`(`until_day` 줄 없음 = 0).
- 사연은 한 문단(갈래 · 다시 청함이 있으면 한 문단 — `story_text.gd` 360행). 그 문단 안에 조건의 말이 다 든다(받아넘긴 틈 · 칼 든 손 · 세 번 · 떨어뜨려 · 피를 — 5297 · T572), 버릇 귀띔은 끝 문장(자노비 제 입 — `ledger_serafina`의 꼴).
- 단: 220일차 이후 모든 손에서 5단(상대 파일 `from_day` 138이 마지막). 늦어도 손(262)도 5단이라 BACKLOG 075c-2의 보고는 "같은 단"이다.
- **버린 것**: 프루덴차의 의뢰(87행의 대안 — 그녀의 놀라움은 ㉠에서 썼다), 첫 피(2막 처음의 꼴 · 리차르다의 ㉧ 끝 판이 211일차에 자노비와 첫 피), 무장 해제 여섯(5장의 수 — 판이 길다), 덧조건 · 덤(열쇠 한 문단 + 갈래가 약 222자라 덧조건의 말 규칙 T523 ③ · T553 ⑤와 덤 말풍선에 자리가 없다 — 3071 ②와 같음).
- 되돌리기: 쉽다(의뢰 · 이야기 한 벌).

### 3167. 11장 데이터와 일정(**메인이 대신 고름**)

- `data/story/chapter_11.tres`(`chapter_10.tres` + `chapter_05.tres`의 다시 청함 · 막간 칸): `id = &"unended"` · `title = "끝을 보지 않는 판"` · `key_tale = &"unended_zanobi"` · `side_tales = []`(1579) · 문 칸 20 · 12 · 220 · 22 · 262(`ACT2_GATES` ch11 그대로) · `min_knots = 4` · `requires_knots = [&"letter", &"inn", &"leaflet", &"marketday"]`(2773 — ㉣ `marketday` 168과 220 사이 52일 틈. ㉧ `widow`(211)는 문에 넣지 않는다 — 틈이 아흐레라 다시 온 몫에 줄 선 판이 늘 해냄 손의 장을 밀 수 있고(2773 279행), 2773의 꼭 맺을 연계가 아니다 — BACKLOG 119-3 닫음) · `requires_flags` 빔 · `retry_limit = 2` · `retry_wait_days = 3` · `retry_paragraphs` 둘 · `retry_text` · `act = 2` · 막간 칸(3169) · `unties_scabbard` 줄 없음(거짓).
- 갈래 셋(첫 맞음 차례): `inked`(`after_chapter = &"draft"` · `after_end = "kept"`) → `marked`(`after_chapter = &"league"` · `after_end = "kept"`) → `base`(입력 없음). 로드맵 84행 "10장 끝 · 8장 끝"(8장 = 자노비를 처음 열쇠 상대로 받은 판). 갈래 id `marked`는 다른 장에 없다(작업 0 ②가 봄 — 같은 id가 있어도 장마다 따로라 그대로).
- 증인 줄 셋(끝마다 둘 이하 — 2779): ① 프루덴차(`letter_kept` · `ends ["kept", "failed"]` — ㉠을 해낸 손) ② 리차르다(`widow_kept` · `ends ["kept", "failed"]` — ㉧을 해낸 손, 칙령에 찬성하는 쪽) ③ 아델레(`story.end.circuit.kept` · `ends ["declined"]` — 6장을 해낸 손, 판이 서지 않은 날의 장부 칸 · BACKLOG 072-2 닫음). 로드맵 147 · 154행 · 072-2의 후보 셋 그대로다.
- 일정: `data/day_schedule.tres`의 `chapters` 끝에 11장, `tales`에 `unended_zanobi`를 `draft_oddone` 바로 뒤에, `news`에 소식 둘(3171)을 `market_quiet` 뒤에, `load_steps` +4(427 → 431 — 작업 0 ⑤가 실제 수를 셈). 1행은 `load_steps=NNN format=3`처럼 띄어 쓴다.
- 되돌리기: 쉽다(새 파일 다섯 · 일정 네 줄).

### 3168. 자노비의 놀라움 — 첫 다시 청함 문단 + 해낸 끝 · 못 해낸 끝(**메인이 대신 고름** — 노트 588)

- 노트의 "다시 청함의 둘째 판 앞에서"를 **11장의 둘째 판(= 첫 다시 청함) 앞**으로 읽는다 — `retry_paragraphs[0]`에 "끝까지라는 말엔 내 손으로 줄을 그었소 · 첫 피까지로 서면 어떻겠소"를 둔다. 셋째 판 앞(`[1]`)으로 두면 두 번 진 손만 보아 놀라움이 거의 서지 않는다.
- 첫 판에 이기는 손(늘 해냄)도 보게 해낸 끝 글에 같은 일을 둔다("도전장의 끝까지에 줄을 긋고 처음으로 첫 피까지를 물었다"). 못 해낸 끝(세 판을 다 진 손 — 첫 다시 청함 문단을 이미 봄)은 "그은 줄을 지우지 않았다". 거절한 끝은 판이 서지 않았거나 진 뒤 돌려보낸 손이라 놀라움을 두지 않는다(118 디아만테의 꼴).
- **조건과 부딪히지 않게**: 다시 청함 문단의 "첫 피까지"는 칙령의 날(3막)의 일로 묻고 "오늘 판은 그대로요"로 닫는다 — 사연이 다른 조건을 말하지 않는다(5297). 피 낱말은 열쇠 문단의 "피를 낼 때마다 … 흠"이 진다.
- 복선은 6장 곁 `circuit_prudenza`의 "판관 앞에 서기 전에 동생 다리에 줄 하나"(101) — 이 계획은 고치지 않는다.

### 3169. 2막 막간 판 — `chapter_11.tres`의 막간 칸(**메인이 대신 고름** — 072 2689~2694, 로드맵 2758)

- 새 코드 0(072의 틀): 막간 칸 여덟 + 줄 셋을 채우면 `StoryLine.interlude_now`가 11장을 돌려준다(막 2의 마지막 장 · 끝남 · 다음 막의 장 없음). 3막 첫 장이 데이터에 없으니 막간은 518일까지 이어진다(1막 막간이 2막 전에 그랬던 꼴).
- 제목 **「판관의 장부」**(6자): 2막은 판관 이레네가 끝을 보지 않은 판을 따로 적어 온 막이고(노트 640), 막간 머리 "막간 — 「판관의 장부」 뒤"가 3막(그녀가 칼을 드는 막)을 기다리게 한다. 「칼 없는 법」은 2 · 3막 전체의 이름이라 2막 뒤에 쓰면 "이야기가 끝났다"로 읽혀 버렸다.
- 본문 셋은 1막의 끝(칼집 풀림 / 묶임)에 기대지 않는다 — 두 가게 모두에게 참인 글. 작은 글은 1막과 같은 "이야기는 다음 막에서 이어진다.".
- 줄 셋(목록 차례로 처음 맞는 둘): L1 니노(`story.end.draft.kept` · `ends []`) · L2 람베르토(`lamberto_met` · `ends ["kept"]`) · L3 자노비(`story.act.2` · `ends ["failed", "declined"]` — 끝으로만 가르는 늘 서는 줄). 어림: 늘 해냄 L1 · L2 / 열쇠 거절 · 못 해냄 L3(+ 10장을 해냈으면 L1) — 2647(판 셈에 넣는 줄은 걷기의 한 손 이상에 선다)을 W가 `walkinterlude`로 본다.
- 막간 손님 판(`story.end.unended.*`)과 막간 연계 둘은 130이다(2758).
- 되돌리기: 쉽다 — 막간 칸을 비우면 막간이 서지 않는다.

### 3170. `DayState.interlude_untied()` 한 줄 — 앞 막에서 이미 푼 칼집(**메인이 대신 고름**)

- 지금(267~269행): 막간 판의 장이 `unties_scabbard`이고 끝이 kept일 때만 참. 2막 막간 판에서 1막을 해내고 1막 막간 판을 본 가게는 벽이 풀린 그림인데 판은 묶인 그림이 된다(`ProloguePanel` 33~36 · 90행).
- 고침: `chapter == null`이면 거짓(그대로), 아니면 `scabbard_untied() or (chapter.unties_scabbard and <끝> == END_KEPT)`. 까닭 주석 한 줄("앞 막에서 이미 푼 칼집은 다음 막의 막간 판에서도 풀린 그림 — 계획 129 결정 3170").
- 새 칸이 없으면 한 줄도 다르게 돌지 않는다: 1막 막간 판은 판을 보기 전이라 `scabbard_untied()`가 거짓(`story.interlude.1`이 아직 없음)이고, 장이 꺼진 일정은 `interlude_chapter()`가 null이다 — T449 ⑦의 단언이 그대로 지난다.
- 버린 것: `chapter_11`의 `unties_scabbard = true`(2막을 해내면 1막을 못 해낸 가게의 끈까지 풀림 — 칼집의 뜻을 바꾸는 이야기 결정이라 3막 로드맵 몫).
- 되돌리기: 쉽다(한 줄).

### 3171. 10장 뒤 소식 둘(BACKLOG 118-2 — **메인이 대신 고름**)

- 11장이 들어 10장은 마지막 장이 아니다. `wait_days`는 1~26(220 − 192 − 2)이고 2 · 4(열쇠 `draft_nino`가 다시 오는 날)를 피한다. 날은 10장 첫날 + `wait_days`(늘 해냄 192 → 202 · 210, fail · failhurt 232 → 242 · 250 — 모두 11장 문 앞).
- ① `data/story/news/zanobi_last_writ.tres` — 자노비 S2: 칙령의 날 전 마지막 옛 판을 청하겠다는 말, `after_chapter = &"draft"` · `wait_days` 10 · `needs_end` "" · 표시 빔.
- ② `data/story/news/irene_binding.tres` — 이레네 S2: 이 도시의 판을 장부 한 권으로 묶는다는 말(막간 제목의 복선), `wait_days` 18 · 표시 빔.
- 11장 뒤 소식은 없다(막의 마지막 장 · 다시 청하는 장 — `news_problems` ③ ④). ㉦ ㉧ 결과 소식은 두지 않는다(119 3081).
- 되돌리기: 쉽다(소식 두 파일 · 일정 두 줄).

### 3172. 걷기 도구 `-Mode only11` · 손 셋 · 한도(**메인이 대신 고름** — 로드맵 104 · 317행, 2778)

- **`only11_schedule(base)`**(`tests/story_walk.gd`, `only5_schedule` 바로 뒤): `Fixture.without_story(base)`에 **실제** `unended` 장의 `duplicate()` 사본 하나(문 칸을 비움 — `min_reputation` · `min_done` · `min_day` · `gap_days` · `latest_day` · `min_knots` 0, `requires_knots`는 새 빈 `Array[StringName]`, `requires_flags`는 새 빈 `PackedStringArray` — 받은 자원은 고치지 않는다)와 `base.tales` 가운데 `chapter == &"unended"`인 이야기(같은 객체)를 붙인다. 1일차 폐점에 열려 2일차가 첫날이다. 실제 장이라 다시 청함 2 · 사흘 · 돌려보냄 2 · 이틀이 그대로 잰다. 갈래는 앞 장이 없어 `base`로 선다.
- **손 셋** `const ELEVEN_HANDS: Array[String] = ["ch11lose", "ch11losedecline", "ch11worst"]`(`FIVE_HANDS` 바로 뒤): `is_score_hand`에 더한다. 새 함수 `_final_chapter(schedule)` = 일정의 마지막 장 id(막을 가리지 않음, 없으면 빈 글)와 `_target_chapter(hand, schedule)` = `ELEVEN_HANDS`면 `_final_chapter`, 아니면 `_last_chapter`. 313행의 `_fight` 부름은 마지막 인자를 `_target_chapter(hand, schedule)`로, `_fight`는 `FIVE_HANDS.has(hand) or ELEVEN_HANDS.has(hand)`에서 같은 셈(그 장의 열쇠만 지고 나머지는 이김), `_declines_now`의 `var last`도 `_target_chapter(hand, day.schedule)`로 바꾸고 `ch11losedecline` · `ch11worst` 갈래를 `ch5losedecline` · `ch5worst`의 꼴로 더한다. 5장 손과 기존 손은 한 줄도 다르게 돌지 않는다(`_target_chapter`가 `_last_chapter`를 그대로 돌려줌).
- **한도** `const CH11_SPAN_LIMIT := 19` · `const CH11_STOOD_LIMIT := 9`(`CH5_*` 바로 뒤, 까닭 주석 한 줄 "2778: 다시 청함 2 · 사흘 + 돌려보냄 2 · 이틀의 최악 손은 기다림의 합만으로 19일 · 아홉 번 — 넘으면 다른 판이 열쇠의 차례를 뺏은 것"). 한도는 5장(18)보다 하루 넉넉한 것이 아니라 같은 셈의 실측(only5 19)이다. 실제 일정에서도 늦어도 262 + 19 = 281 ≤ 290(2막 끝 못 해냄 띠)이라 T407 [④]에 한 줄(`ACT2_WINDOW_END := 290`).
- **`walksum` 칸 둘**: `frame_summary` 끝에 `,ch11=<첫날>/<끝>/<끝난 날>/<날 수>/<선 날>/<진 판>,ch11limit=OK|OVER|-`(`ch5=`와 같은 꼴). 대상 장은 새 `_act_last_of(summary, 2)`(막 2의 마지막 장 id, 없으면 빈 글 — 그때 `0/none/0/0/0/0` · `-`). 기존 칸의 차례 · 글자는 그대로이고 새 칸은 맨 끝이다. 실제 일정 · `only11`은 `unended`, `act2` 모드는 시험용 ch11을 본다(보고만).
- **러너**(`tests/story_walk_main.gd`): 모드 목록 · 실패 글에 `only11`, 기본 손(`only11` → `ELEVEN_HANDS`), `built = Walk.only11_schedule(real)`, 머리 주석 한 줄. `tests/run_story_walk.ps1`: `ValidateSet`에 `'only11'`, 보기 주석 한 줄(17행 꼴). 줄 거름(84행)은 그대로(`walksum` 든다).
- 되돌리기: 쉽다(도구만 — 게임 0줄).

### 3173. 날의 띠와 창 211-240의 몫 1(**메인이 대신 고름** — 3104를 고침)

- 11장 첫날은 늘 해냄 220(= `min_day`, 10장 첫날 192 + 28 ≥ 뜸 22). 반반 · 반반b · 열쇠 거절도 문으로 220~232 안을 기대한다(매듭 넷은 171일차까지 모든 손이 맺음). 못 해냄 · 다친 손은 262(늦어도) → 세 판을 지고 268 안팎에 끝(≤ 290).
- 몫: 3104의 "+2(11장 220 · 곁 222 가정)"는 곁이 없는 장(1579)이라 +1이다. 늘 해냄 · 반반 · 반반b `walkratio2,<손>,211-240` 10 → **11**, 열쇠 거절은 열쇠를 받지 않으니 그대로, 못 해냄 · 다친 손은 11장이 262라 이 창에 0. 목표 19/90까지 남은 **8은 130**(226~240의 한 번뿐인 판 · 막간 판) — BACKLOG 119-1 · 129-2.
- 11장 앞 220~223일차는 119c가 비워 둔 날이다(212 · 213 · 215 · 217 · 218 · 219 · 224 · 225를 씀). 자노비가 211일차 `widow_4`에 선다(BACKLOG 119-2 — 아흐레 앞, 받아들임).
- 되돌리기: 쉽다(문 칸은 098의 값 그대로).

### 3174. 봇 띠와 사다리(**메인이 대신 고름** — 1857 · 2081 · 3085의 꼴)

- **봇 단계 셋**(`tests/verify.ps1` — 머리 주석 한 줄 · `-Stats` 단계 목록 · 단계 → 스크립트 표 · `$extra`의 네 곳 + 출력 거름):
  - `unended11`(아는 손) = `-Commission res://data/commissions/story/unended_zanobi.tres -Opening 3 -Nine -Runs 60 -Habits -Tier 5 -Guard parry -Jitter 0.15 -Counter disarm -Finisher off` · 거름 `^(stat|score|parts|disarm|habit),`
  - `unended11wrong` = 위에 `-Miss 0.1` · 거름 `^(stat|score|disarm),`
  - `unended11naive` = 위에서 `-Counter disarm_naive` · 거름 `^(stat|score|disarm),`
- **띠**(60판): (가) `unended11` 평균 40~120초 · 시간 초과 6판 이하 · 해냄(충족도 > `tip_floor` — `disarm,` 줄의 "충족도 70 넘음" 칸, 1857) 36판 이상 (나) `unended11wrong` · `unended11naive`는 보고만 — naive의 해냄이 (가)보다 적으면(받아넘긴 틈의 여유를 읽는 값이 섬) 그대로, 아니면 위험 R2로 적고 판 S-L-6 덧물음.
- **사다리**(한 걸음, 걸음마다 `unended11`을 다시): 해냄이 36 아래거나 평균 120초 위면 `disarms_needed` 3 → 2, 평균 40초 아래면 3 → 4. **수를 옮기면 열쇠 사연의 "세 번"도 같은 우리말 수로 고친다**(T572 수 묶음 · T479 ④). 한 걸음 뒤에도 띠 밖이면 값을 두고 BACKLOG 129-4 · 판 S-L-6 덧물음으로(멈추지 않음). `min_margin` · 감점 칸은 사다리로 바꾸지 않는다(R04 판정 값).
- 봇 단계는 `impact.psd1`에 넣지 않는다(장 열쇠 봇 단계의 관례).

### 3175. UI 장 여섯(**메인이 대신 고름** — 3075 · 072의 꼴)

- 새 장(`tests/ui_shots.gd`의 10장 열 · 1막 막간 장의 꼴): `counter-ch11-key`(11장 첫날 카운터 — 꼬리표 " · 이야기 2막 6장", 가장 긴 갈래 문단 — 작업 0 ⑦이 셈, 어림 `base`), `counter-ch11-retry1`(첫 다시 청함 — 꼬리표 " · 다시 청해 왔다" · `retry_paragraphs[0]`), `closing-ch11-open`(11장이 열린 폐점 219일차 — 머리 "이야기 — 2막 6장 「끝을 보지 않는 판」"), `closing-ch11-kept`(해낸 끝 글 + 증인 줄 둘 — 프루덴차 · 리차르다), `counter-interlude2-kept`(221일차 첫 카운터의 2막 막간 판 — 1막 해냄 · `story.interlude.1` · 11장 해냄 · 줄 L1 · L2, **풀린 칼집**), `closing-interlude2-kept`(막간 카드 — 머리 "막간 — 「판관의 장부」 뒤" · 해냄 형편. **카드 열쇠는 head · mood 둘뿐이다**(T2) — 3막 장이 데이터에 없어 `StoryLine.progress`가 `{}`이고 11장 뒤 소식도 없으니 progress · news 칸이 없다. 1막 장의 `card.size() != 3` · progress 단언을 본뜨지 않고 `card.size() != 2` · head · mood만 단언한다. 벽 칼집은 `SCABBARD_UNTIED_PATH`로 본다).
- 앞 장 표시 `_ch11_prior_flags()` = `_ch10_prior_flags()` + 10장 열림 · 해냄(`StoryLine.open_flag` · `done_flag`의 `CH10_*`) · `story.end.draft.kept` · `knot.marketday` · `letter_kept` · `widow_kept` · `knot.widow` · `lamberto_met`(사슬에 이미 있으면 더하지 않음 — 작업 0 ④). `CH11_FIRST_DAY = 220`, `CH11_OPEN_DONE = CH10_OPEN_DONE + 1 + 12`. 막간 장 둘의 표시 = `_ch11_prior_flags()` + 11장 열림 · 해냄 + `story.end.unended.kept` + 1막 막간을 본 표시(`story.interlude.1`)와 5장 해냄(1막 막간 장 `counter-interlude-kept`의 사슬 — 작업 0 ④가 이름을 적음).
- storyfit 접두에 `closing-ch11-`, 판 글 맞춤 목록(3158행 둘레 — `counter-interlude-kept`가 든 목록)에 `counter-interlude2-kept`. `run_ui_shots.ps1` `$count` 192 → **198**과 머리 주석 한 줄, check의 UI 묶음 202 → 208.
- 10장 장(`closing-ch10-kept`)에 다음 장 진행 줄이 서는 DIFF는 C1에서 받는다(작업 0 ④가 이름을 적음).

### 3176. 테스트 둘 · 골든 · 커밋 셋(**메인이 대신 고름**)

- **T479**(`tests/chapter_tests.gd`, T472의 꼴 — 목록의 T472 줄 뒤, 상수 `UNENDED_*`): ① 장(id · 제목 · 열쇠 · 곁 0 · `act` 2 · `retry_limit` 2 · `retry_wait_days` 3 · `retry_paragraphs` 둘 · 문 칸 · `min_knots` 4 · `requires_knots == ["letter", "inn", "leaflet", "marketday"]` · `requires_flags` 빔 · 갈래 셋의 id · 입력과 차례 · 증인 줄 셋의 표시와 `ends` · 끝 글 셋에 "판관"이 들고 "이레네"가 하나 이상 · `kept` · `failed` 끝 글에 "끝까지" · "줄" · `retry_paragraphs[0]`에 "줄을 그었소" · "첫 피까지" · `text_problems` · `cameo_problems` · `interlude_problems` 빔 · 아라비아 숫자 · 큰따옴표 없음) ② 막간(제목 "판관의 장부" · 여덟 칸 빔 아님 · `unties_scabbard` 거짓 · 줄 셋의 표시 · `ends` · `StoryLine.act_last(chapters, 2)`가 이 장) ③ 이야기 칸(2 · 2 · 0 · `until_day` 0 · `chapter` unended) ④ 의뢰(`DisarmCondition` 하나 · `disarms_needed`(C2 뒤의 값 — 상수) · 0.5 · 40 · 0 · 10 · `partial_scores` · 자세 7 · 3 · 15 · `piazza` · 그림 없음 · `duel_music` grave · 플래그 넷 빔 · 짝 · 덤 · 덧조건 없음) ⑤ 사연(한 문단 · "자노비" · "끝까지" · "받아넘" · "떨어뜨" · "피를" · 수 낱말(C2 뒤의 값) · 끝 문장에 "헛치게" · 열쇠 + 가장 긴 갈래 / 다시 청함 문단 280자 안) ⑥ 소식 둘(id · `after_chapter` draft · `wait_days` 10 · 18 · `needs_end` "" · 표시 빔 · ①에 "자노비" · ②에 "이레네") ⑦ DayState(실제 일정 + 표시 — 1막 해냄 · `story.interlude.1` · 11장 해냄이면 `interlude_untied()` 참, 1막 못 해냄 · `story.interlude.1` · 11장 해냄이면 거짓, 두 경우 모두 `prologue_text()`가 2막 막간 글 — 3170) ⑧ 조합은 T404 꼴(둘까지).
- **T480**(`tests/long_frame_tests.gd`, 098 도구 테스트의 꼴): ① `Walk.only11_schedule(real)`의 장이 하나 · id `unended` · 문 칸 여섯이 0 · `requires_knots` · `requires_flags` 빔 · 실제 장 객체가 아님(사본) · 실제 `unended`의 문 칸 · `requires_knots`가 그대로 ② 이야기 가운데 `chapter`가 빈 것이 아닌 것은 `unended_zanobi` 하나(실제 이야기와 같은 객체) ③ `ELEVEN_HANDS` 셋이 `is_score_hand` · 기록 손 아님 ④ `CH11_SPAN_LIMIT` 19 · `CH11_STOOD_LIMIT` 9 ⑤ `frame_summary`를 지은 요약 하나로 부르면(요약 칸은 `chapter_summary`가 짓는 열쇠 그대로 — 막 2 장 하나 · 첫날 2 · 끝 failed · 끝난 날 21 · 선 날 9) 끝이 `,ch11=2/failed/21/19/9/<진 판>,ch11limit=OK`, 끝난 날 22면 `OVER`, 막 2 장이 없으면 `,ch11=0/none/0/0/0/0,ch11limit=-`.
- **T407 [④] 한 줄**(`tests/story_tests.gd` 1309행 뒤): `unended`를 id로 찾아 `latest_day + Walk.CH11_SPAN_LIMIT <= ACT2_WINDOW_END`(상수 `ACT2_WINDOW_END := 290`을 `ACT1_WINDOW_END` 옆에, 주석 "2막 끝 못 해냄 띠의 끝 — `story_walk.gd` `ACT_BANDS`").
- 나머지는 기존 테스트의 표 · 단언 고침이다(작업 0 ③의 닫힌 목록).
- **골든**: 걷기 골든 다시 쓰기를 **첫 check 앞에** 둔다(BACKLOG 120d2-3). 커밋 셋: C1(데이터 · 소식 · 표 · T490 · 걷기 도구 · T480 · 골든), C2(봇 띠 · 사다리 · T479 · `day_state.gd` 한 줄 · UI 장), C3(문서).

## 글의 초안

구현자가 글자 그대로 넣는다. 길이는 손으로 센 어림이고 한도(`StoryText` — 제목 12 · 형편 40 · 사건 글 120 · 사연 280 · 문단 둘 · 소식 60 · 소식 id 24 · 증인 줄 60 · 막간 본문 110 세 문단 · 막간 줄 40 · 작은 글 30)와 T117 · T349 ④ · T572 · T479가 잰다. 넘치거나 걸리면 메인이 줄인다(뜻 · 조건의 말(받아넘긴 틈 · 손 · 세 번 · 떨어뜨려 · 피를) · 귀띔(두 번 물러서 · 헛치게 · 곧장 다시) · 놀라움 구절(끝까지에 줄 · 첫 피까지)은 남긴다). 자노비는 반듯한 하오체 · 짧은 문장, 아버지 이야기에서만 길어진다. 지킬 것: 큰따옴표 · 아라비아 숫자 · 화면의 말 없음, 피를 그리지 않음, "위"는 이름 없이, 판관은 말 · 기록으로만, 자노비는 누구에게 부림받지 않음, 막간 글은 1막의 끝(칼집)에 기대지 않음, 끝을 본 판(죽음)을 그리지 않음 — "끝을 보는 판"은 자노비가 청한 말일 뿐이고 판은 칼을 떨구는 것으로 끝난다.

**11장 `chapter_11.tres`**
- 제목: "끝을 보지 않는 판"
- 형편(약 27자): "광장 가운데에 판관석과 입회인 의자가 나란히 놓였다."
- 열림(약 75자): "문을 닫을 무렵 자노비가 봉한 도전장을 제 손으로 들고 왔다. 칙령의 날 전 마지막 옛 판이고, 판관 이레네가 광장에서 지켜본다고 적혀 있었다."
- 다시 청함(`retry_text`, 약 50자): "자노비는 떨어지지 않은 칼을 칼집에 넣지 않았다. 도전장을 다시 써 %d일차에 들고 온다고 한다."
- 해낸 끝(약 85자): "자노비의 칼이 광장 돌바닥에 떨어졌다. 그는 칼을 주워 들고, 도전장의 끝까지에 줄을 긋고 처음으로 첫 피까지를 물었다. 판관 이레네가 그 줄을 적었다."
- 못 해낸 끝(약 80자): "자노비의 칼은 끝내 떨어지지 않았다. 그래도 그는 도전장의 끝까지에 그은 줄을 지우지 않았다. 판관 이레네는 그 판을 끝을 보지 않은 판으로 적었다."
- 거절한 끝(약 82자): "가게는 끝내 자노비의 도전장을 받지 않았다. 그는 광장에서 끝을 보지 않는 칼은 제 칼 앞에 서지 못했다고 했다. 판관 이레네는 장부의 그 칸을 비워 두었다."
- 갈래 `inked`(`after_chapter` draft · `after_end` kept, 약 55자): "칙령 초안에 끝을 보지 않는 판의 예외 한 줄이 남았다 들었소. 그 한 줄에 내 아버지의 판이 들 자리는 없소."
- 갈래 `marked`(`after_chapter` league · `after_end` kept, 약 52자): "본보기 날 이 가게가 내 칼 든 팔에 낸 줄은 아직 남았소. 그 줄 하나로 멈춘 판을 아버지는 몰랐소."
- 갈래 `base`(약 57자): "아버지는 조례의 판에서 졌고, 공증 장부엔 진 쪽 이름만 남았소. 끝까지 가야 그 줄이 지워진다 믿소."
- 다시 청함 문단 ①(약 63자 — 놀라움): "도전장을 다시 쓰오. 끝까지라는 말엔 내 손으로 줄을 그었소. 칙령의 날엔 첫 피까지로 서면 어떻겠소. 오늘 판은 그대로요."
- 다시 청함 문단 ②(약 42자): "마지막 도전장이오. 이번에도 칼이 떨어지지 않으면 옛 판은 내 이름으로 끝나오."
- 증인 줄 `letter_kept`(약 33자): "프루덴차는 판관석 뒤에 서서 집안 청원서를 끝까지 접지 않았다."
- 증인 줄 `widow_kept`(약 36자): "통 공방 과부 리차르다가 맨 앞줄에서 칼이 멈추는 데까지 지켜보았다."
- 증인 줄 `story.end.circuit.kept`(declined, 약 31자): "견습 공증인 아델레가 그날의 칸을 비운 채 펜을 내려놓았다."
- 막간 제목: "판관의 장부" · 작은 글: "이야기는 다음 막에서 이어진다."
- 막간 본문 해냄(약 83자): "자노비의 칼이 떨어진 다음 날 아침, 판관 이레네가 장부를 묶었다고 한다. 맨 앞 장은 끝을 보지 않은 판들이라나.\n칙령의 날은 아직이다. 손님은 내일도 온다."
- 막간 본문 못 해냄(약 80자): "자노비의 칼은 끝내 남았다. 판관 이레네는 그래도 장부를 묶었고, 마지막 장에 그 판을 적었다고 한다.\n칙령의 날은 아직이다. 가게 문은 오늘도 연다."
- 막간 본문 거절(약 70자): "가게는 마지막 옛 판을 받지 않았다. 판관 이레네의 장부 마지막 장은 빈칸이라고 한다.\n칙령의 날은 아직이다. 가게 문은 오늘도 연다."
- 막간 형편 해냄(약 27자): "광장의 판관석은 치워지고 입회인 의자 하나만 남았다."
- 막간 형편 못 해냄(약 26자): "광장에서는 자노비의 칼이 끝내 남았다는 말이 돈다."
- 막간 형편 거절(약 29자): "광장에서는 이 가게가 마지막 옛 판을 피했다는 말이 돈다."
- 막간 줄 L1 `story.end.draft.kept`(ends 빔, 약 32자): "필경사 니노가 예외 한 줄을 베낀 사본을 카운터에 두고 갔다."
- 막간 줄 L2 `lamberto_met`(ends kept, 약 33자): "람베르토 노인이 입회인 명부의 마지막 쪽을 접어 두었다고 한다."
- 막간 줄 L3 `story.act.2`(ends failed · declined, 약 27자): "광장 건너에서 자노비가 도전장 끝을 접었다 폈다 했다."

**열쇠 `unended_zanobi.tres`**(사연 한 문단, 약 164자 — 가장 긴 갈래 `base`를 끼워 약 222자)
- 사연: "자노비요. 칙령의 날 전에 내 이름으로 마지막 옛 판을 청하오. 끝까지 가는, 끝을 보는 판이고, 판관이 지켜보오. 이 가게 칼이 끝을 보지 않는다면 받아넘긴 틈에 내 손을 쳐 칼을 세 번 떨어뜨려 보시오. 피를 낼 때마다 판관 장부에 흠이 적히오. 두 번 물러서 내 칼을 헛치게 하면 나는 곧장 다시 든다오."
- 해냄: "칼만 떨어졌소. 판관이 그대로 적었소. 약조한 값이오."
- 돌려보냄: "알겠소. 이 도전장은 광장 게시판에 그대로 두겠소."
- 못 해냄: "칼은 내 손에 남았소. 판관은 그것도 적었소. 값은 없소."
- 부분: "칼은 떨어졌으나 셈이 덜 맞소. 판관 장부엔 그대로 적히오. 덜겠소."

**소식**
- `zanobi_last_writ`(약 52자): "젊은 귀족 자노비가 칙령의 날 전에 마지막 옛 판을 청하겠다고 한다. 받을 가게는 아직 안 밝혔다나."
- `irene_binding`(약 48자): "판관 이레네가 이 도시의 판들을 장부 한 권으로 묶는다고 한다. 칙령의 날이 머지않았다나."

## 작업 목록

구현은 Sonnet 구현자가 한다(묶음 하나에 새로 하나 — 경로 · 계획 버전 · 앞 묶음의 diff 요약을 넘긴다). 메인은 diff를 본다. **이 세션의 메인은 check를 직접 돌리지 않는다** — verifier가 PowerShell 도구로 한 명령씩 돌린다.

- **확인 한 줄**(verifier, 전경): `Set-Location C:\godot\bravi-story120d; powershell -ExecutionPolicy Bypass -File C:\godot\bravi-story120d\tests\check.ps1 -Turn story120d -Budget 300`(필요하면 `-Long` · 끝에 `-Full -Long`). `CHECK: PARTIAL`이면 같은 명령을 다시. 출력은 스크래치패드의 UTF-8 파일, 요약만 메인에게.
- **차례가 필요한 다른 도구**(`run_story_walk.ps1 -WriteGolden` · `-Mode only11` · `golden_day_diff.ps1`): 메인이 먼저 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-story120d\tests\wait_turn.ps1 -Name story120d -MaxWaitSec 0`을 백그라운드로 걸어 TURN을 받고 같은 이름을 verifier에 넘긴다. 그 묶음이 끝나면(실패해도) `-Release` 뒤에 check. 폴링 · `sleep` 금지, 스크립트는 `C:\godot\bravi-story120d\tests\…` 절대 경로.
- **구현자에게 줄 것**: 불러온 자원은 고치지 않는다. 새 이름은 Grep해 겹치지 않게. `.tres`의 `load_steps`와 ext · sub id를 맞추고 1행 띄어쓰기를 지킨다. 새 파일은 본뜰 파일(아래)의 칸 차례를 따른다. 편집은 파일 하나 · 몇 줄씩, Edit로 고친 뒤 다시 Read하지 않는다. 작업 나무는 세션 폴더 밖이라 고칠 범위를 먼저 한 번 Read한다(Grep은 Read로 치지 않는다). 떨어진 단언은 고치지 말고 보고한다. 글은 "글의 초안"을 글자 그대로. 찍는 줄(`walk,` · `walksum` · `digest,` · `stat,` 등)의 기존 칸은 바꾸지 않는다. 범위 밖은 보고만. 30KB 넘는 파일(`tests/ui_shots.gd` · `tests/verify.ps1` · `tests/story_tests.gd` · `tests/chain_tests.gd` · `tests/chapter_tests.gd` · `tests/story_walk.gd`)은 이 계획이 적은 줄 · 함수 이름으로 Grep해 그 범위만 읽는다.
- 눈 판정은 새 `sonnet` 하위 에이전트가 장 경로를 받아 판정 줄만 돌려준다(메인은 장을 Read하지 않는다).

### 작업 0 — 바탕(메인)

| # | 할 일 | 결과 |
|---|---|---|
| ① | 작업 나무 `git status`가 깨끗하고 가지가 `story-120d`인지, 다른 가지 · 작업 폴더에 129(옛 121 — 11장)의 진행분이 없는지(`git branch -a --list "*129*"` · `"*121*"` — 손맛 갈래 121은 제외) 보고 가지 `story-129`를 낸 뒤 바탕 커밋 `<B>`를 적는다 | `<B>` |
| ② | Grep(`docs/` · `tests/golden/` 밖): 결정 3166~3176(`docs/DECISIONS.md`), `"T479"` · `"T480"`, `unended` · `unended_zanobi` · `zanobi_last_writ` · `irene_binding` · `only11` · `ELEVEN_HANDS` · `ch11lose` · `ch11worst` · `CH11_` · `ch11limit` · `_final_chapter` · `_target_chapter` · `_act_last_of` · `ACT2_WINDOW_END` · `판관의 장부` · `unended11` · `counter-ch11-` · `closing-ch11-` · `interlude2` · `CH11_ID` · `chapter_11`. **`"ch11"`은 `tests/story_walk.gd` 808 · 811행 · `story_fixture.gd` 19 · 20행의 시험용 장 id로 이미 있다** — 실제 장 id `unended`와 다른 사전임을 본다. 갈래 id `inked` · `marked`. 조합: `opponent_15`를 가리키는 의뢰 가운데 무장 해제 0(T404 `_combo_key` · `stage6_tests.gd` `_w2_key` · `sequel_tests.gd` · `chain_tests.gd`의 열쇠 모두 — 계획을 쓸 때 0) | 모두 0. 조합이 0이 아니면 멈추고 메인이 3166을 다시 고른다 |
| ③ | 고칠 테스트의 닫힌 목록: Grep(`tests/*.gd` · `*.ps1` · `*.psd1`) `chapters.size() == 10` · `real.size() == 10` · `"draft"`(장 id로 쓰는 표) · `draft_nino` · `REAL_ORDER` · `REAL_GATES` · `REAL_REQUIRES` · `KNOT_TARGET` · `CHAPTER_IDS` · `MIN_DAYS` · `MIN_DONES` · `PORTRAITS` · `NO_PORTRAIT` · `CROSSOVER` · `ROW_COUNT` · `== 252` · `grave` · `CH10_ID` · `2막 5장` · `T530_FILES` · `opponent_15`(상대별 의뢰 목록 — 115의 `rite_lamberto`를 더한 자리) · `interlude_title` · `act_last(` · `finished(` · `story.interlude.2`. 118이 고친 자리(`story_tests.gd` 장 수 · `chapter_of` · 1259~1274, `story_save.gd`, `long_frame_tests.gd` 179 · T418 · 235, `story_screen_tests.gd` T441, `counter_art_tests.gd`, `stage_tests.gd`, `audio_tests.gd` T6173, `score_script_tests.gd`, `provoke_tests.gd` · `sequence_tests.gd` · `timed_tests.gd`의 의뢰 트리 수)를 이번 수로 다시 센다. **막간**: T450 [②](`story_screen_tests.gd` 1198~1204 — "막간 칸을 가진 장이 edict 하나")와 마지막 장 · 막간을 전제하는 단언(실제 일정의 마지막 장이 끝난 뒤 카드 · 이름이 비는지 보는 줄 — `finished(` · `interlude_now(`를 Grep)을 닫힌 목록에. **act2 도구**: `long_frame_tests.gd` 471~494(실제 장 뒤에 시험용 여섯 − k)와 `story_fixture.gd`의 `with_act2`가 실제 2막 장 여섯(k = 6 → 시험용 0)에서 도는지 읽는다 — 안 돌면 C1b가 그 단언만 고친다(시험용 0개의 갈래). T238 `_recurring`(`story_tests.gd` 1000행 둘레)이 `unended_zanobi`(× 15)를 되풀이 상대로 잡는지 — 잡으면 `CROSSOVER` 줄 하나(`rite_lamberto`의 꼴). T422~T425가 `client_name` "젊은 귀족 자노비"를 노트 `## zanobi`로 잇는지 | C1에서 고칠 줄의 닫힌 목록 · `CROSSOVER` 기대 · `PAIRED` 그대로 |
| ④ | UI: `ui_shots.gd`에서 실제 일정으로 10장 끝 뒤 상태를 짓는 장(`closing-ch10-*`)이 11장이 들면 진행 줄이 서는지 세고, 1막 막간 장(`counter-interlude-kept` · `closing-interlude-kept` — 2779 · 2809행 둘레)의 표시 사슬 이름을 적는다. `_ch10_prior_flags` 사슬에 `knot.marketday` · `letter_kept` · `widow_kept` · `knot.widow` · `lamberto_met`이 있는지 본다. `cameo_problems` ②가 `story.end.circuit.kept`(6장 — 앞 장의 끝 표시)를 받는지, `interlude_problems`가 `lamberto_met` · `story.end.draft.kept` · `story.act.2`를 받는지 읽는다(받지 않으면 그 줄을 빼고 보고서에 적음 — 계획 버전은 올리지 않음) | C1 · C2 UI DIFF 기대의 장 이름 · 증인 줄 셋 · 막간 줄 셋 |
| ⑤ | 읽기: `data/day_schedule.tres`의 1행(`load_steps`), `s_ch10` · `t_draft_oddone` · `n_market_quiet` 자리와 배열 세 줄의 끝. `tests/verify.ps1`의 `edict5` · `draft10` 네 곳(머리 25 · 39행 · 단계 목록 · 표 250 · 431행 둘레 · `$extra`)과 거름(630 · 658행), 봇 단계만 돌리는 인자(`-Stats -StatsOnly -Only …`). `-Habits`가 `-Guard parry` · `-Counter disarm`과 함께 도는지(`run_duel_stats.ps1` 33 · 41행). 머리 날 파일 · 꼬리 세트에서 220일차 목록에 `opponent_15`(`dance_dawn` 등)가 서는지(`walk,always,220` 줄은 C1 W에서 다시 봄) | 3167 · 3171의 자리, C2의 명령, R6 어림 |
| ⑥ | `tests/impact.psd1`: 새 데이터 파일(`chapter_11` · `tales/unended_zanobi` · `commissions/story/unended_zanobi` · `news/zanobi_last_writ` · `irene_binding`)과 `scripts/economy/day_state.gd`가 기존 글롭 · 접두로 고르는 단계와 `chapter_tests.gd` · `long_frame_tests.gd`의 조각, `tests/story_walk.gd` · `story_walk_main.gd`가 고르는 단계(걷기 골든 · `long_frame_tests`) | C1 · C2의 `impact.psd1` 줄(0이면 0) |
| ⑦ | 글: 갈래 셋 · 다시 청함 문단 둘의 길이를 세어 `counter-ch11-key`에 쓸 가장 긴 갈래를 적는다. 열쇠 + 가장 긴 문단이 280자 안인지 | 3175의 갈래 |

### C1 — 11장 데이터 · 소식 · 표 · T490 · 걷기 도구 · T480 · 골든(구현자 A + 구현자 B + verifier)

| # | 누가 | 파일 | 할 일 |
|---|---|---|---|
| C1a | 구현자 A | `data/story/chapter_11.tres`(새 — `chapter_10.tres`의 꼴에 `chapter_05.tres`의 다시 청함 칸 넷 · 막간 칸 아홉 · `interlude_lines`, 갈래 셋 · 증인 줄 셋 · 막간 줄 셋은 작업 0 ④의 수) · `data/tales/unended_zanobi.tres`(새 — `edict_anselmo.tres`의 꼴) · `data/commissions/story/unended_zanobi.tres`(새 — `edict_anselmo.tres`의 칸 차례에 조건 서브 자원은 `chains/lastsheath_3.tres`의 `DisarmCondition` 칸(`short_penalty 10` 한 줄 더 — `leaflet_4.tres`의 줄 차례), 자세 칸 둘, **`client_portrait` 줄과 그 ext_resource 없음**, 상대 `opponent_15` · 무대 `piazza`) · `data/story/news/zanobi_last_writ.tres` · `irene_binding.tres`(새 — `nino_pen.tres`의 꼴) · `data/day_schedule.tres`(장 한 줄 · 이야기 한 줄 · 소식 두 줄 · 배열 셋 · `load_steps` +4 · 1행 띄어쓰기) | 3166 · 3167 · 3169 · 3171의 칸, "글의 초안" |
| C1b | 구현자 B(새로) | `tests/story_save.gd`(`CHAPTER_IDS`에 `"unended"` · `MIN_DAYS` 220 · `MIN_DONES` 12) · `tests/story_tests.gd`(장 열 · `chapters[10].id == &"unended"` · `chapter_of` · `REAL_GATES` `"unended": [20, 12, 220, 22, 262, 4],  # 계획 129 3167: 2막 6장` · `REAL_REQUIRES` `"unended": ["letter", "inn", "leaflet", "marketday"]` · `KNOT_TARGET` `"unended": 4` · `REAL_ORDER` · `ACT2_WINDOW_END` · T407 [④] 한 줄 — 3176) · `tests/long_frame_tests.gd`(179 `== 11` · T418에 `chapter_tag(10, real) == " · 이야기 2막 6장"` 한 줄 · 235 목록에 `"unended"` · 작업 0 ③의 act2 도구 단언 · **T480** — 3176, 목록 끝 · 새 함수) · `tests/story_screen_tests.gd`(T441 `"unended"` 줄 — `"draft"`의 꼴 · T450 [②] 막간 칸을 가진 장 `["edict", "unended"]` · `act_last(…, 1) == edict` · `edict.unties_scabbard` · `act_last(…, 2) == unended` · `not unended.unties_scabbard`) · `tests/counter_art_tests.gd`(`NO_PORTRAIT`에 `unended_zanobi.tres`) · `tests/stage_tests.gd`(`unended_zanobi` → `piazza`) · 상대 15의 의뢰 목록(작업 0 ③) · `tests/audio_tests.gd`(T6173 `grave`에 `unended_zanobi.tres`) · `tests/disarm_tests.gd`(978행 `T530_FILES` 끝에 `"unended_zanobi.tres"`) · `tests/score_script_tests.gd`(T490 두 줄 · `ROW_COUNT` 406 → 408) · 의뢰 트리 252 → 253(셋) · `tests/story_tables.gd`(`CROSSOVER` — 작업 0 ③이 기대하면) · `tests/impact.psd1`(작업 0 ⑥) · 작업 0 ③의 나머지 | 아래 T490 줄 |
| C1c | 구현자 B(같은 호출) | `tests/story_walk.gd` · `tests/story_walk_main.gd` · `tests/run_story_walk.ps1` | 3172 — `ELEVEN_HANDS`(19행 뒤) · `CH11_SPAN_LIMIT` · `CH11_STOOD_LIMIT`(38행 뒤) · `is_score_hand`(83행) · `_fight`(223행) · `_final_chapter` · `_target_chapter`(242행 뒤) · `_declines_now`(274~278행) · 313행의 부름 · `only11_schedule`(514행 뒤) · `_act_last_of`(1563행 뒤) · `frame_summary`(1669~1687행 — 맨 끝 칸 둘 · 머리 주석 1643행에 한 구절) / 러너 2 · 4 · 76~77 · 105~106 · 165~166행 / ps1 17 · 28행 |
| C1d | verifier | `tests/golden/` 넷 | 아래 "골든 다시 쓰기" + "도구 재기" |

- **T490 두 줄**(`score_script_tests.gd` 1001행 `giovanna_inlaw` 둘째 줄 뒤. 주석 "129의 11장 열쇠(결정 3166): unended_zanobi는 giovanna_inlaw의 무장 해제 세 번 대본 그대로 — 피 먼저 -40."): `unended_zanobi` 해냄 `disarm_one` · `win` → 100 · 100 · 참 / "피 먼저" `disarm_one_hit` · `win` → 60 · 60 · 참(`_row`의 칸은 `giovanna_inlaw` 줄 그대로, 경로 접두 `STORY`). 3174의 사다리가 수를 옮기면 C2에서 대본의 `_gap` 수를 같은 수로(메인이 줄을 고름). 띠가 다르면 구현자는 고치지 말고 보고한다.
- **골든 다시 쓰기**(첫 check 앞 — 메인이 TURN을 받은 뒤 verifier, 한 번에 하나, 모두 `C:\godot\bravi-story120d\tests\` 절대 경로): ⓐ `tests\golden\`의 `story_walk_100.txt` · `tale_walk_100.txt` · `tale_walk_100_nostory.txt` · `story_walk_500.txt`를 스크래치패드 `gold129\before\`에 베낌 ⓑ `run_story_walk.ps1 -Mode base -WriteGolden` ⓒ `-Mode base -NoStory -WriteGolden` ⓓ `-Mode base -Hands always -WriteGolden` ⓔ `-Mode base -Long -Hands always -WriteGolden` ⓕ `golden_day_diff.ps1 -Before <스크래치패드>\gold129\before -After C:\godot\bravi-story120d\tests\golden -MinDay 202 -SkipFrame` → `golddays` 줄 넷과 `RESULT` 줄. 기대: 100일 셋 SAME, `story_walk_500`은 202일차 앞 다름 0(frame 칸 밖 — 10장 끝 카드의 진행 줄은 frame 칸). **202일차 앞에서 frame 칸 밖이 다르면** 멈추고 메인이 까닭을 찾는다(소식의 날 · 일정 자리 — 위험 R4). 보고에 `story_walk_500`의 바뀐 날 범위.
- **도구 재기**(같은 TURN, 골든 뒤): ⓖ `run_story_walk.ps1 -Mode only11 -Hands ch11lose,ch11losedecline,ch11worst` → `walksum` 셋과 `walk,ch11worst,` 2~25일차 줄을 파일로 ⓗ `run_story_walk.ps1 -Mode base -Long -Hands ch11worst` → `walksum`의 `ch11=` · `ch11limit=`(보고만 — 실제 일정의 값, 2778의 꼴). 그 뒤 `-Release`.
  - ⓖ 기대: 셋 모두 `ch11limit=OK`, `ch11worst`는 `ch11=2/<끝>/21/19/9/3` 안팎. **OVER면** 2778의 법으로 `walk,` 줄에서 열쇠가 설 차례인데 서지 못한 날과 그 자리를 가져간 판을 적는다 — 뺏긴 날 0(기다림의 합만으로 넘음)이면 메인이 `CH11_SPAN_LIMIT`을 실측값으로 고르되 T407 [④](262 + 한도 ≤ 290)를 지키는지 보고 결정 줄에 적는다(계획 버전은 올리지 않음), 뺏긴 날이 있으면 멈추고 메인이 고른다(그 판의 자리 · 받아들임 + BACKLOG).
- **확인**: 확인 한 줄에 `-Long`을 더해 한 번 → `CHECK: OK`. 기대: tests +1(T480) ALL PASS, `INFO T441`의 증인 줄 장마다 끝에 하나 더, `INFO T424`에 zanobi · prudenza · ricciarda · adele · irene · nino · lamberto 판 수가 늚, `INFO T404` 둘인 열쇠 바탕과 같음, 걷기 골든 넷 SAME, OLD14 골든 SAME, UI DIFF는 작업 0 ④의 장뿐(받음), `storylong` 로그를 메인이 W에 쓴다. `git diff --stat <B> -- scripts/ data/opponents/ data/days/` → 빈다. 커밋 C1(골든 넷 포함).

**W — 걷기**(메인, C1 확인의 `-Long` `storylong` 로그에서 줄 읽기만 — 다시 돌리지 않는다):

| 줄 | 판정 |
|---|---|
| `walkchap` · `walksum`의 손마다 11장(`unended`) 첫날 · 끝 · 끝난 날 · `walkvia` | 기대 always 220 · declinekey · half · halfb 220~232 · 문(`gates`), fail · failhurt 262 · `latest`. 늘 해냄 · 반반이 262로 열면 위험 R1 |
| `bandact,<손>,2,…`의 끝 줄 | 손 여섯 모두 `OK`(목표 2) — 늘 해냄 220~240 · 반반 220~270 · 열쇠 거절 220~250 · 못 해냄 220~290. `LATE`면 위험 R1 · R3 |
| `walksum`의 `ch11=` · `ch11limit=` | 손 여섯 모두 `OK`(실제 일정 — 보고만) |
| `bandact,<손>,1,…` · `bandend` · `ending=` · `ch5=` · 6~10장 첫날 · `walkknot` | 129 앞과 같음 |
| `walkinterlude,<손>,<11장 끝난 날 + 1>,…`(막 2) | 늘 해냄 `story.end.draft.kept|lamberto_met`, 열쇠 거절 · 못 해냄 `story.act.2` 포함. 줄 L1 ~ L3이 손 하나 이상에 섬(2647) |
| `walknews` · `walkcameo` | 소식 둘 늘 해냄 202 · 210 / 못 해냄 242 · 250, 11장 증인 줄이 손의 표시대로 |
| `walkratio2,<손>,211-240` · `walkgap2,<손>,211-240` | 늘 해냄 · 반반 · 반반b 10 → 11/90(3173), 열쇠 거절 · 못 해냄 · 다친 손 그대로. 다르면 까닭을 적음(막지 않음 — 몫은 130) |
| `walk,always,220`의 목록 | 꼬리 판에 `opponent_15`가 서면 R6으로 적음(막지 않음) |

### C2 — 봇 띠 · T479 · `day_state.gd` 한 줄 · UI 장 여섯(구현자 C + verifier + 구현자 D)

| # | 누가 | 파일 | 할 일 |
|---|---|---|---|
| ① | 구현자 C(새로) | `tests/verify.ps1` | 3174 — 단계 셋 `unended11` · `unended11wrong` · `unended11naive`를 네 곳(머리 주석 한 줄(ASCII, 39행 꼴 — "plan 129 decision 3174; unended_zanobi.tres disarm three vs Zanobi tier 5, -Guard parry -Jitter 0.15 -Counter disarm -Finisher off -Habits, wrong adds -Miss 0.1, naive = -Counter disarm_naive; opening 3") · `-Stats` 단계 목록 · 단계 → 스크립트 표 `run_duel_stats.ps1` · `$extra` — `draft10rash` 뒤, 주석 한 줄 "Plan 129 decision 3174")에, 출력 거름 둘(3174의 거름) |
| ② | verifier | — | `Set-Location C:\godot\bravi-story120d` 뒤 `tests\check.ps1 -Turn story120d -Bots unended11,unended11wrong,unended11naive -Budget 300 -LogDir <스크래치패드>`(T1 — check가 차례를 스스로 받고 놓는다. `verify.ps1 -Stats`를 바로 부르지 않는다 — 차례를 안 받는다). 봇 줄은 로그 폴더의 파일에서. 메인이 3174의 띠와 견준다. ③의 다시 돌리기도 이 명령 그대로 |
| ③ | 구현자 C(사다리를 밟을 때만 — 같은 호출 또는 새로) | `data/commissions/story/unended_zanobi.tres` · `tests/score_script_tests.gd` | 3174 사다리 한 걸음(`disarms_needed`만 — 사연의 "세 번"을 같은 우리말 수로, T490 대본의 `_gap` 수도). ②의 `unended11`을 다시. 띠 밖이면 값을 두고 BACKLOG 129-4로 |
| ④ | 구현자 D(새로 — ③ 뒤의 값 · C1 diff 요약을 넘긴다) | `scripts/economy/day_state.gd` · `tests/chapter_tests.gd` · `tests/impact.psd1`(작업 0 ⑥의 조각) | 3170의 한 줄(267~269행 — 고친 뒤 다른 줄 0) · T479(3176) — 목록의 T472 줄 뒤에 한 줄, 상수 `UNENDED_*`(`DRAFT_*`의 꼴), ④ ⑤의 수는 C2 ③ 뒤의 값 |
| ⑤ | 구현자 D(같은 호출) | `tests/ui_shots.gd` · `tests/run_ui_shots.ps1` · `tests/impact.psd1` | 3175의 새 장 여섯 — 장 목록(215행 뒤)에 줄, 10장 열 뒤에 11장 열(`CH11_ID := "unended"` · `CH11_KEY_ID := &"unended_zanobi"` · `CH11_FIRST_DAY := 220` · `CH11_OPEN_DONE` · `_ch11_prior_flags` · `_ch11_day` · `_counter_ch11_key` · `_counter_ch11_retry1`(5장 `counter-ch5-retry1`의 꼴) · `_closing_ch11_open` · `_closing_ch11_kept` — 10장 열을 이름만 바꿔, 캐시 변수 `_ch11_scheds`는 `_ch10_scheds` 옆에)과 2막 막간 장 둘(1막 막간 장 2779 · 2809행 둘레의 꼴 — `_counter_interlude2_kept` · `_closing_interlude2_kept`. **다만 `_closing_interlude2_kept`의 카드 단언은 `card.size() != 2` · head · mood뿐**(T2, 3175 — progress · news 없음), 벽 칼집은 `SCABBARD_UNTIED_PATH`), storyfit 접두에 `or shot.begins_with("closing-ch11-")`, 3158행 둘레의 판 글 맞춤 목록에 `counter-interlude2-kept`, `$count` 192 → 198과 머리 주석 한 줄, `impact.psd1`의 11장 파일 · 이야기 · 의뢰 · `day_state.gd`에 여섯 장 이름(작업 0 ⑥이 0줄이면 0) |

- **확인**: 확인 한 줄 → `CHECK: OK`. 기대: tests +1(T479) ALL PASS(T449 ⑦ · T450 그대로 지남), 걷기 골든 SAME, UI 묶음 208장 · 오류 줄 0 · NEW 여섯 · 기존 장 DIFF 0(C1에서 받음 — `counter-interlude-*` 1막 장은 3170 뒤에도 같음). verify.ps1이 Full 목록이라 넓게 돈다.
- **눈 판정**(새 `sonnet` — check의 UI 출력 폴더에서 새 장 여섯): (가) `counter-ch11-key`의 꼬리표가 "이야기 2막 6장"이고 사연 둘째 문단이 말풍선에서 잘리지 않음 (나) `counter-ch11-retry1`의 꼬리표에 "다시 청해 왔다"와 다시 청함 문단 (다) `closing-ch11-open`의 머리가 "2막 6장 「끝을 보지 않는 판」"이고 글이 잘리지 않음 (라) `closing-ch11-kept`에 끝 글과 증인 줄 둘(프루덴차 · 리차르다)이 서고 겹치지 않음 (마) `counter-interlude2-kept`의 판에 본문 + 줄 둘이 잘리지 않고 **칼집이 끈 없는 그림** (바) `closing-interlude2-kept`의 머리 "막간 — 「판관의 장부」 뒤". 판정 줄만.
- 봇 띠 표(단계 · 단 · 해냄 · 평균 초 · 시간 초과 · 평균 점수 · 0점 판 · `disarm,` 줄 · 사다리 걸음)를 C3 보고서에. 커밋 C2.

### C3 — 문서(메인)

- `docs/DECISIONS.md` 3166~3176 한 줄씩(실행 줄: W의 손마다 11장 첫날 · 끝난 날 · `walkvia` · `bandact` 막 2 끝 · `walkratio2` 211-240, 도구 재기 ⓖ ⓗ의 `ch11=` · `ch11limit=`, 봇 띠 · 사다리 걸음, 증인 줄 · 막간 줄 수, `CROSSOVER` 줄, 골든 바뀐 날 범위).
- `docs/rules/commissions.md` 장의 손님 단락(118이 10장 구절을 넣은 자리)에 "실제 일정에 2막 6장(11장): 「끝을 보지 않는 판」 · id `unended` · `act = 2` · 열쇠 젊은 귀족 자노비 제 도전장의 무장 해제(세 번) × 자노비(광장 — 의뢰인이 곧 상대) · 다시 청함 2 · 사흘 · 곁 없음 · 문 20 · 12 · 220 · 22 · 262 · 매듭 ㉠ ㉡ ㉢ ㉣(`requires_knots ["letter", "inn", "leaflet", "marketday"]` · `min_knots 4`) · 갈래 `inked` → `marked` → `base` · 증인 줄 프루덴차 · 리차르다 · 아델레(거절) · 10장 뒤 소식 둘", `DISARM` 판 목록에 "11장 열쇠 `story/unended_zanobi`(세 번 × 15 — 계획 129)". 걷기 도구 한 줄("`-Mode only11` · 손 `ch11lose` · `ch11losedecline` · `ch11worst` · 한도 19일 · 아홉 번")은 그 장 구절 끝에.
- `docs/rules/day-and-reputation.md` 16행(막간)에 "2막의 막간(계획 129): 11장이 끝난 다음 날 — 「판관의 장부」, 1막에서 칼집을 푼 가게는 2막 막간 판도 풀린 칼집 그림이다(3170)".
- `docs/story/characters.md`: `## zanobi` S2의 11장 → 〔판〕(열쇠 의뢰인 · 다시 청함 문단 · 끝 글 · 소식 `zanobi_last_writ` · 막간 줄 L3), 놀라움 → 〔판〕(3168 — 첫 다시 청함 문단 · 해낸 끝 · 못 해낸 끝), 나오는 판, `## irene` S2에 11장 끝 글 · 소식 `irene_binding` · 막간 본문 한 줄, `## prudenza` S2의 "11장 증인 후보 줄은 129로"를 〔판〕으로, `## ricciarda`(노트의 절 이름 철자 그대로) · `## adele`(증인 줄 — 072-2), `## nino` · `## lamberto`(막간 줄). 수는 C1 check의 `INFO T424`.
- `docs/story/characters-audit.md`: zanobi · irene · prudenza · ricciarda · adele · nino · lamberto 줄, 배정 줄 "129 — 끝".
- `docs/BACKLOG.md`: 118-2 닫음(11장이 들어 10장 끝 카드에 진행 줄 · 10장 뒤 소식 둘), 073-1 닫음(`ch11worst` 실측 · 한도 19 — 3172), 072-2 닫음(아델레 — 11장 거절 끝 증인 줄), 119-3 닫음(㉧은 증인 줄만 · 문에 넣지 않음), 119-1에 "129가 1을 짐(11/90) — 130이 8", 새 줄 129-1(자노비 의뢰인 그림 — 100b에 있으면 합칠 때 한 칸 · `NO_PORTRAIT` → `PORTRAITS`, 없으면 곁 129b), 129-2(창 211-240 남은 몫 8 → 130), 129-3(127 · 128을 합치면 자노비의 반격 부위가 바뀔 수 있음 — `unended11` 봇 띠를 다시 잰다), 129-4(사다리 뒤에도 띠 밖이면 — 없으면 줄 안 만듦), 129-5(220일차 꼬리에 자노비가 섰으면 — W, 없으면 안 만듦).
- `docs/plans/097-act2-roadmap.md` 317행 129 줄에 "끝(…)" 한 구절(열쇠 자노비 제 도전장 · 무장 해제 세 번 × 15 · 다시 청함 2 · 사흘 3166 · 놀라움 3168 · 막간 「판관의 장부」 3169 · 소식 둘 3171 · 도구 `only11` · 한도 19 · 9 3172 · 창 211-240 11/90 · 130에 +8 3173).
- `docs/HANDOFF_BOARDS.md`: 판 S-L-6 덧물음(118의 덧물음 뒤 다음 글자로) — 무장 해제 세 번 × 자노비 5단(11장 열쇠): 다 연 어깨의 단발 · 이어 찌르기의 끝 가운데 찌르기를 받아넘긴 틈에 손을 치는 판이 5장 `edict_anselmo`(여섯 번 × 바스티아노)와 다르게 느껴지는가 · 다시 청함(사흘) 뒤의 둘째 판이 "다시 붙는다"로 읽히는가 / 자노비의 놀라움(끝까지에 줄 · 첫 피까지)이 첫 판에 이긴 손(해낸 끝 글)과 진 뒤 다시 청함 문단에서 같은 무게로 읽히는가 / 2막 막간 「판관의 장부」가 3막을 기다리게 하는가(2770 ② — 막간 손님 판은 130 뒤) / 211일차 `widow_4`(자노비 첫 피)가 아흐레 뒤 11장을 무디게 하는가(119-2 ④와 같은 물음이면 합침).
- `docs/PROGRESS.md` 끝 · 보고서 `docs/reports/129-chapter11-unended.md`(check 요약 · 골든 날 견줌 · W 표 · 도구 재기 ⓖ ⓗ · 봇 띠 표 · UI 눈 판정 · 알림 ①~③ · 075c-2 열쇠 단(늦어도 262도 5단) · "알릴 파일" · "넘기는 것").
- `CLAUDE.md` 9장 진행 중 ① 줄에 "129(2막 6장 — 11장 `unended`, 자노비 무장 해제 · 2막 막간 「판관의 장부」) 끝, 다음은 130".
- **번호가 바뀌는 커밋 앞**: 확인 한 줄에 `-Full -Long`(verifier)을 OK까지(PARTIAL이면 다시). 그 뒤 `docs/HANDOFF.md` 1번 "다음은 130" 커밋, 멈춰 `/clear`를 청한다(CLAUDE.md 11장).

## 완료 기준

- 목표와 범위 1~11이 모두 확인됨: 끝의 `check.ps1 -Full -Long` `CHECK: OK`(tests +2 ALL PASS · 걷기 골든 넷 SAME · OLD14 SAME · UI 208장 DIFF 0), W 표의 판정이 모두 맞음(손 여섯 11장 첫날 · 문 / 늦어도 · `bandact` 막 2 끝 줄 여섯 모두 `OK` · 6~10장 · 막 1 줄 그대로 · 늘 해냄 `walkratio2` 211-240이 11/90), 도구 재기 ⓖ의 `walksum`이 셋 모두 `ch11limit=OK`(또는 ⓖ의 OVER 규칙대로 고른 한도가 결정 줄에), C2 봇 띠가 맞거나 사다리 · BACKLOG 129-4로 넘김, `golden_day_diff -MinDay 202 -SkipFrame`의 202일차 앞 다름 0, `git diff --stat <B> -- data/opponents/ data/days/` 빈다 · `git diff --stat <B> -- scripts/`가 `scripts/economy/day_state.gd` 한 파일.

## 위험

- **R1 — 11장이 늦어도로 열림**: 문 값은 098 시험용 11장과 같은 칸이고 매듭 넷은 171일차까지 모든 손이 맺는다. 해낸 수 12는 10장이 끝난 뒤 28일 안에 찬다(10장의 꼴). 늘 해냄 · 반반이 262로 열면 문 칸을 고치지 말고 멈춰 사용자에게(문 값은 098의 사용자 답).
- **R2 — 무장 해제 × 자노비 5단**: 다 연 어깨의 단발은 "막기를 뗐다 다시 올려야" 받아내고, 이어 찌르기는 늘 가운데 찌르기로 끝난다 — 받아넘긴 틈의 여유(`min_margin` 0.5)가 섰는지는 봇의 `disarm,` 줄이 보인다. 아는 손 띠 밖이면 3174의 사다리(수 하나). naive가 아는 손만큼 해내면 읽기의 값이 서지 않는 것이니 보고서 · 판 S-L-6으로.
- **R3 — `ch11worst`가 한도를 넘음**: only5와 같은 셈이면 19일 · 아홉 번이다. 2일차 둘레의 판(1막 판 · 다시 온 이야기)이 열쇠의 차례를 뺏으면 넘는다 — C1d ⓖ의 OVER 규칙. 실제 일정에서 못 해냄 손의 2막 끝은 262 + 6 안팎이라 띠(290)는 멀다.
- **R4 — 10장 창에 새는 판**: 새 이야기는 장 이야기라 11장 전에는 서지 않는다. 소식 ①은 10장 첫날 + 10(늘 해냄 202) — 그 앞에서 골든이 frame 칸 밖으로 다르면 일정 자리(작업 0 ⑤)나 소식 칸을 의심한다.
- **R5 — 막간을 전제한 테스트**: T450 [②]가 "막간 칸을 가진 장은 edict 하나"를 본다(C1b가 고침 — `story_screen_tests.gd` 1200~1203의 가드 `holders.size() != 1`을 2로 바꾸고 `holders[0]` 대신 edict · unended를 id로 찾는다). 실제 일정의 마지막 장이 끝난 뒤를 보는 다른 단언이 있으면 작업 0 ③이 닫힌 목록에 넣는다 — 목록 밖에서 떨어지면 구현자는 고치지 말고 보고한다.
- **R6 — 같은 날의 같은 상대**: 220일차 꼬리 판에 자노비(`dance_dawn`)가 서면 한 날에 같은 상대가 둘이다. 막지 않고 W에 적어 BACKLOG 129-5 · 130이 본다.
- **R7 — 글자 수 · 낱말 표**: 열쇠 + `base` 약 222자(여유 58). T572(떨어뜨 · 세 번 · 받아넘 · 피를)는 `T530_FILES`에 든 뒤 훑는다. 걸리면 메인이 글만 고친다(조건 · 귀띔 낱말은 남김).
- **R8 — `day_state.gd`는 규칙 갈래와 함께 쓰는 파일**: 한 줄이고 새 칸이 없으면 같지만, 규칙 갈래가 같은 함수를 고쳤으면 합칠 때 손으로 맞춘다(알릴 파일).
- **R9 — `day_schedule.tres` 1행**: 띄어쓰기를 지키고, Godot가 1행을 달리 읽어 무엇이든 떨어지면 멈추고 메인이 본다.
- **R10 — act2 도구가 실제 2막 장 여섯에서 도는가**: `-Mode act2` · `act2leak`(098)은 실제 장 뒤에 시험용 여섯 − k를 붙인다. k = 6이면 시험용 0 — `with_act2`가 빈 표로 돌지 않으면 작업 0 ③ · C1b가 그 갈래만 고친다(두 모드는 check 묶음에 들지 않으면 보고만).

## 알릴 파일 — 규칙 갈래 · 곁 세션 · 손맛 갈래

규칙 갈래(작업 폴더 `bravi-r02b`)가 이 가지를 받을 때(또는 이 가지가 공용을 받을 때) 부딪칠 곳. C3 보고서와 HANDOFF에 이 목록을 적는다.

- **코드**: `scripts/economy/day_state.gd` `interlude_untied()`(3170 — 한 줄 · 까닭 주석 한 줄).
- **골든**: `tests/golden/story_walk_500.txt`(202일차부터) · `story_walk_100.txt`(frame 칸 — 장 상태 열이 열한 칸), UI 장(`closing-ch10-kept`의 진행 줄 · 새 여섯, `tests/ui_shots.gd`의 11장 열 · 2막 막간 장, `run_ui_shots.ps1`의 `$count` 198).
- **표**: `tests/disarm_tests.gd`(`T530_FILES`에 `unended_zanobi.tres` — 규칙 갈래의 표, T572가 함께 훑음), `tests/score_script_tests.gd`(T490 두 줄 · `ROW_COUNT` 408 — 합칠 때 수를 더한다), 의뢰 트리의 수 253(`provoke_tests.gd` · `sequence_tests.gd` · `timed_tests.gd`), `tests/audio_tests.gd`(T6173 `grave` 하나 더), `tests/counter_art_tests.gd`(`NO_PORTRAIT`), 상대 15의 의뢰 목록(작업 0 ③), `tests/stage_tests.gd`, `tests/story_tests.gd` · `story_save.gd` · `long_frame_tests.gd` · `story_screen_tests.gd`(장 목록 · T450 · T480), `tests/chapter_tests.gd`(T479), `tests/verify.ps1`(봇 단계 셋 — 네 곳 + 거름), `tests/story_tables.gd`(`CROSSOVER` — T238이 요구했으면).
- **걷기 도구**: `tests/story_walk.gd`(`ELEVEN_HANDS` · `CH11_*` · `_final_chapter` · `_target_chapter` · `_act_last_of` · `only11_schedule` · `walksum` 끝 칸 둘) · `story_walk_main.gd` · `run_story_walk.ps1`(`ValidateSet`).
- **데이터**: `data/day_schedule.tres`(장 · 이야기 · 소식 · 1행 — 손으로 합침).
- **그 밖**: `tests/impact.psd1`(11장 파일 · 새 장 이름) · `docs/rules/commissions.md` · `docs/rules/day-and-reputation.md`(C3의 규칙 문서 줄).
- **조합 · 종류**: (무장 해제, −, 15)가 이제 하나. 덤 주문 · 시간 창 · 덧조건 0 — 규칙 갈래의 띠와 부딪히지 않는다. 사연은 T572(5297)를 이 가지에서 지난다.
- **곁 세션(그림)**: 자노비 의뢰인 그림(BACKLOG 129-1 — 100b 또는 129b), 그가 처음 의뢰인으로 서는 날은 늘 해냄 220일차. 그림이 들면 `unended_zanobi.tres`의 `client_portrait` 한 칸 · `NO_PORTRAIT` → `PORTRAITS` 한 줄.
- **손맛 갈래(127 · 128 · 126을 이 가지에 합칠 때)**: `data/opponents/opponent_15.tres`는 고치지 않았다(겹침 0). 다만 128의 `pose_openings`가 자노비의 반격 부위를 바꾸면 무장 해제 판의 받아넘긴 틈이 달라질 수 있다 — 합친 뒤 `unended11` 봇 띠를 다시 잰다(BACKLOG 129-3).

## 넘기는 것

- **130**(2막 막간): 창 211-240의 남은 몫 **8**(3173 — 늘 해냄 11/90 → 목표 19/90), 막간 손님 판 `story.end.unended.*` 사본 셋(2758 · 2653의 꼴 — 끝 표시는 `story.end.unended.kept` · `failed` · `declined`), 막간 연계 둘. 11장이 쓴 날 220(늘 해냄)과 다시 청한 날(+3 · +6), 10장 뒤 소식 날 202 · 210(늘 해냄). 막간 판의 줄 L1 ~ L3(3169)과 겹치지 않는 사람을 막간 손님 판에. `lastsheath_kept`(도메니코)는 이 계획이 쓰지 않았다.
- **131**(2막 점검): 판 S-L-6 덧물음(C3), 075c-2 — 늦어도 262로 연 손의 열쇠 단도 5단, BACKLOG 129-3 · 129-4.
- **3막 로드맵(124)**: 2막의 두 끝(11장 `kept` / `failed` · `declined`)과 막간 제목 「판관의 장부」, 자노비가 다시 청함 문단 · 해낸 끝에서 물은 "칙령의 날엔 첫 피까지"(노트 S3의 앞자리), 칼집은 1막의 끝 그대로(3170 — 2막이 끈을 풀지 않음), 자노비 6단은 없음.
- **곁 세션**: 129-1(자노비 의뢰인 그림).
