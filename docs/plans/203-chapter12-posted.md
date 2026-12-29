# 계획 203 — 3막 1장 「날짜가 붙은 칙령」(12장 `posted` — 열쇠 필경사 니노의 끌어내기 × 젬마 첫 얼굴 · 갈래 둘 · 증인 줄 넷 · `NEW_FACES` 19 · 저장 날 셋 · 판 S-L-7)

- 계획 번호: 203 · 버전 **v1.1** · 2026-12-29
- 고침 v1.1(검토 1회차 design REVISE D1 · tech REVISE T1 — 메인이 그 절만 고침, 결정 7110): **D1** 열쇠 사연의 "그 두 찌름을 … 두 번 받아내"가 두 뜻으로 읽힘 → 반응을 이름("그 청")으로, 권고(“대답 없이 버티면”)도 함께 — "글의 초안"의 열쇠 사연 · 사다리 줄. **T1** 3254의 테스트 예외 셋을 바뀐 식 글자 그대로 — "결정" 절의 3254 줄(`provoke_tests.gd`는 `"posted_nino.tres"`, `swap_tests.gd`는 `"posted_nino"`). 비차단 권고: C1 TURN ⓕ의 기대를 `golddays` 줄의 `keys 0`으로.
- 개발 단계: 6단계 뒤의 메인 스토리 묶음(진행 중 ①, 3막 뼈대 — 로드맵 `docs/plans/124-act3-roadmap.md` 301행)이고 새 단계가 아니다. 그림 0장(젬마는 빌린 몸 세라피나 그대로). 메인이 대신 고르는 묶음이라 고름은 결정 번호로 적는다.
- 작업 나무: `C:\godot\bravi-story120d`(가지 `story-130`). 이 계획의 모든 경로는 그 나무 아래다. **`C:\godot\bravi`의 파일은 읽지도 고치지도 않는다**(가지 `story-120`에 Codex의 127 · 128 · 132 WIP).
- 번호: 결정 **3254~3261**, 테스트 **T486**(12장 데이터 — `tests/chapter_tests.gd`). 작업 0 ②가 다시 Grep하고 겹치면 다음 빈 번호를 쓴다(3219 — T486~T489 뒤는 T650~T699).
- `scripts/` **0줄**, `data/opponents/` 0줄(젬마의 판정 값 그대로 — 판 S-L-7 ③ · 띠 ④는 사용자를 기다린다), 판정 · 채점 · 평판 · 버릇 규칙 코드 0줄. 고치는 것은 데이터 · 테스트 · 도구 · 문서뿐.
- 믿는 바탕: 202 끝 `check -Full -Long` `CHECK: OK` 열쇠 k1-acbf6f5(그 뒤 문서 커밋뿐 — 바탕 재기는 따로 하지 않는다). 합친 수: tests 510 · `ROW_COUNT` 436 · 의뢰 트리 267 · 상대 19 · UI 210 · 장 11 · `ONE_OFFS` 54 · `load_steps` 454 · `R08F_SWAPPED` 21 · 노트 머리 56 · 이벤트 골든 76줄.

## 알림(사용자 결정 아님 — 막지 않음, 보고서 4번에)

- **① 젬마의 첫 얼굴은 빌린 몸(세라피나 — 둥근 안경 · 장부 소품)으로 선다**(보고서 202 ㉢ — 메인이 대신 고름): 자노비 · 디아만테 · 람베르토 · 빈첸차의 첫 얼굴도 빌린 몸으로 섰고 202b는 받기 ③ 뒤의 곁 계획이다(3226). 3247 · BACKLOG 202-3의 "202b를 203이 일정에 서기 전에"는 권고였고, 이 계획이 젬마를 실제 일정(늘 해냄 250일차)에 처음 세운다. 판 S-L-7 (사)가 그 몸으로 읽히는지 묻는다.
- **② "12장 뒤 소식"은 207이 짓는다**(3256): 로드맵 301행의 범위에 있으나 `StoryText.news_problems` ④가 일정의 마지막 장 뒤 소식을 막는다(12장이 데이터의 마지막 장). 118 → 129(10장 뒤 소식을 11장 계획이 지음)와 같은 꼴로 넘긴다. 10장의 끝(예외 한 줄 — 지우지 않음 / 점 / 괄호)은 이 계획에서 증인 줄 넷이 받는다.
- **③ 열쇠의 봇 판은 1 · 3단**(3258 — 보고서 202가 넘긴 "1 · 2단"과 다름): 12장을 250일차에 여는 손 넷은 젬마 1단, 늦어도(310)로 여는 못 해냄 손은 3단(302일차부터)이다. 2단(276~301)으로 12장 열쇠를 치는 손은 없다.
- **④ 열쇠 사연은 한 문단 약 213자**(3254): 갈래 있는 장의 열쇠는 한 문단이어야 하고(`story_text.gd` 360행) 그 문단에 버릇 귀띔과 끌어내기의 말 규칙(T520 ③ · T545 ⑤ · T526 ③)을 다 담는다 — 3219의 "3막 새 사연은 문단 110자 안"(T601 평균 넘김의 몫, BACKLOG 113a-2)보다 길다. 11장 열쇠(164자)와 같은 까닭이고 `pagestat` 줄을 보고서에 적는다.

## 근거

- **로드맵 124**: 301행(203의 범위 · 완료 기준 · 판 S-L-7 · 알림 골든), 86행(12장 `chapter_12` · `posted` · 「날짜가 붙은 칙령」 — 묶인 장부가 칙령의 첫 장 · 칙령이 날짜를 달고 광장에 붙음 · 19가 끝 판을 청하고 다님 · 필경사 니노 · 끌어내기 × 19 첫 얼굴 · 광장 · 곁 0~1 · 갈래 11장 `kept` / `failed` · `declined`), 196행(창 241-270은 12장 열쇠 · ㉪ ㉫ · 208c가 채움), 243행(판 S-L-7 물음 ①~⑤), 326 · 328행(재미 검증이 먼저 · 새 상대는 그가 처음 서는 장 바로 앞), 236행 · 3219(203~218의 `bandact` 3막 끝 줄 · `bandfinal`은 EARLY — 무시, 3막 판은 500일 골든만 움직임, 장마다 `MIN_DONES` · T407 · T239 · T441 · T411, 저장 도구의 3막 날은 손맛 판을 여는 계획이).
- **결정**: 3207 · 3228(12장 문 20 · 12 · 250 · 22 · 310 · 매듭 0 — 임시, 장 계획이 제 걷기로 다시 봄), 3208(11장 끝 셋 → 12장 열쇠 사연 둘째 문단의 갈래 둘 · 10장 끝은 증인 줄 · 소식으로만 · 막간 「판관의 장부」 → 12장 열림 글 첫 줄 · 막간 손님 판은 `story.act.3`으로 닫힘), 3229(막간 손님 판이 손 여섯 모두 12장 앞에 섬 — always 221 · fail 269), 3227(걷기 `act3` — 실제 3막 장 k개면 시험용 앞 k개를 뺌), 3240~3253(젬마 — 특히 3245 버릇 "끝 청하기" 붙어 있음 2 · 귀띔 낱말 "끝을 청", 3249 S1 〔비침〕, 3251 일정 · `NEW_FACES` · 문 자리는 203, 3252 `openings` 빔, 3253 띠 ④), 2849(새 얼굴의 첫 판인 장 열쇠는 `sets_flags`에 문 하나 — `purse_nella`의 `diamante_met`), 3076(갈래 있는 장 열쇠는 한 문단이라 둘째 문단의 말 규칙을 그 파일 이름일 때만 그 문단에서 봄 — `draft_nino`), 3226(받기 전 상대의 첫 자세 표는 받기 몫).
- **보고서 202** 95~103행(203에 넘김 — `NEW_FACES` · 열쇠 `sets_flags` · `milliner_sleeve`의 문 · 봇 판 · BACKLOG 202-5 · S1 · T424 셈), 83~87행(사용자 결정 셋 — 모두 막지 않음). BACKLOG 202-5(`gemclose` — 버릇 반응 판당 2.1, 받아낸 것 약 1.0 · 맞은 것 1.1~1.3, 40판에 27~29판 짐), 202-1(T424 gemma `판 0/4`).
- **인물 노트**(`docs/story/characters.md`): `## gemma` 765~778(겉 · 장점 · S0 · S2 〔노트만 → 203〕, S1 〔비침〕, 놀라움의 복선 "숨기지 않고 붙였소 — 거둘 때도 그럴 거요"는 203이 세움, 말씨 낮고 곧은 하오체), `## nino` 388(S3 — 붙은 칙령을 베끼다 곁의 젬마 도전장을 함께 베끼고 그 끝을 끌어내기로 맡김 〔노트만 → 203〕), `## tomaso` 274(S3 — 12장 증인 줄, 칙령 앞에 품팔이들을 모아 날짜를 읽어 줌 · 끝마다 한 줄 〔노트만 → 203〕). 자리 표 `docs/story/characters-audit.md` 138행(203의 칸 여섯: nino · tomaso S3 · gemma 겉 · 장점 · S0 · S2).
- **규칙**: `docs/rules/commissions.md` 37행(`PROVOKE` — 칸 `count` · `short_penalty` 25 · `finish_part` · `hit_penalty` 30 · `trigger_note`, 연속 막힘 버릇 금지, T520 ③ 둘째 문단의 우리말 수 · "받아내" · 숫자 없음, T545 ① 칸 말 · ⑤ 붙어 있음은 첫 문단에 서수 `count + 1` · 둘째 문단에 "일부러", T526 ③ "피하지 말고", 봇 띠 60판 — 모르는 손 100점 ≤ 20 · 아는 손 ≥ 36 · 평균 ≤ 120초, N은 판마다 한 번 옮김), 114행(장 데이터 규칙 ③의 예외 — 2807 · 2849), 5297(사연만으로 조건 전부 · 귀띔은 첫 문단). `docs/rules/duel.md`의 젬마 절(곧은 칼 · 끝 청하기).
- **데이터에서 읽은 것**: `data/story/chapter_11.tres`(갈래 · 증인 줄 칸 꼴), `data/story/chapter_06.tres`(막의 첫 장 · 갈래 둘 `after_chapter` · `after_end`), `data/story/chapter_10.tres`(끝 글 — 지우지 않음 / 점 / 괄호), `data/commissions/story/draft_nino.tres`(니노 의뢰인 — 해요체 · 칸 차례 · 그림 `nino.png` · grave · 55 · 25 · 평판 1/3/−1/1 · 흥정 0), `data/tales/draft_nino.tres`(2 · 2 · 0), `data/commissions/variants/bet_head.tres`(붙어 있음 끌어내기 — `trigger_note "붙은 채 상대가 2번 치면"` · 첫 문단 "셋째에" · 둘째 "일부러 · 두 번 받아내"), `data/commissions/variants/milliner_sleeve.tres`(젬마 귀띔의 말 — "붙어서 두 번 버티면 끝을 청한대요"), `data/commissions/variants/dance_dawn.tres`(새 얼굴 되풀이 판의 문 `requires_flags` 칸 자리), `data/opponents/opponent_19.tres`(버릇 `trigger = 2` · `count = 2`, 단 `from_day` 276 · 302 · 328 · 354), `data/day_schedule.tres`(1행 `load_steps=454` · 257 `s_ch11` · 266 `t_unended_zanobi` · 463 `chapters` 배열 · 461 · 464 긴 배열).
- **코드 · 테스트에서 읽은 것**: `scripts/story/story_text.gd` 330~364(`text_problems` — 갈래가 있으면 열쇠 사연 한 문단 · 사연 + 갈래 문단 280자 · 문단 둘), 368~433(`news_problems` ④ — 마지막 장 뒤 소식 금지), 436~482(`cameo_problems` — 60자 · 앞 장 끝 표시 허용 · 같은 flag의 끝 겹침 금지), 130(`"%d막 %d장"`). `tests/provoke_tests.gd` 24 · 25(`PROVOKE_COUNT_WORDS` · `ORDINALS`) · 259~263(T545 ⑤) · 317~321(T520 ③) · 330(의뢰 트리 267), `tests/swap_tests.gd` 17~41(`PLANNED_SWAPS` · `R08F_SWAPPED`) · 112~121(T526 ① 닫힌 목록) · 155~162(T526 ③ "피하지 말고"), `tests/sequence_tests.gd` 173~175(3076의 꼴 — `draft_nino.tres`만 한 문단에서 봄), `tests/habit_tests.gd` 595(`HINT_WORDS` 19 "끝을 청") · 628~668(열쇠는 한 문단 · 첫 문단 귀띔), `tests/story_screen_tests.gd` 898~946(T523 — 증인 줄마다 이름 든 인물 · **2막 이상의 장은 끝마다 정적으로 둘 이하(끝이 빈 줄은 모든 끝에 셈)** · 장마다 줄 수), `tests/chain_tests.gd` 1362~1415(`_face_errors` — 첫 판이 장 이야기면 문 = `sets_flags`의 유일한 값), `tests/story_tables.gd` 188~197(`NEW_FACES`) · 30~80(`CROSSOVER`), `tests/story_tests.gd` 1273~1330(T407 — `REAL_GATES` · `REAL_REQUIRES` · `KNOT_TARGET` · `REAL_ORDER` · `StorySave.MIN_DAYS` · `MIN_DONES` 대조), `tests/story_save.gd` 14~17 · 161 · 168(`CHAPTER_IDS` · `MIN_DAYS` · `MIN_DONES` · `SAVE_DAYS` · `SHOP_SAVE_HANDS`), `tests/story_save_main.gd` 80~164(`-Day` — 장 id가 있으면 그 장 첫날 = 저장 날을 단언, `STORY SAVE ACTSHOP`), `tools/play-story-ch1.ps1` 35(`ValidateSet`) · 22(`-NoPlay`), `tests/long_frame_tests.gd` 181(`real.size() == 11`) · 240(`want_act` 목록) · 634~663(T482 — 실제 3막 장 k를 이미 셈), `tests/story_walk.gd` 21 · 241~259(`ELEVEN_HANDS` · `_last_chapter` · `_final_chapter` · `_target_chapter`), `tests/score_script_tests.gd` 19(`ROW_COUNT 436`) · 824~828(`bruno_yard_kept` 끌어내기 대본 두 줄) · 1012~1013(`unended_zanobi` 줄), `tests/second_opponent_tests.gd` 194(`milliner_sleeve.tres` → 19), `tests/ui_shots.gd` 216~220(장 목록) · 3161~3256(11장 열 · `_closing_interlude2_kept`의 카드 단언 `card.size() != 2`) · 2844(1막 막간 폐점 카드 단언 — head · mood · progress) · 3420(storyfit 접두), `tests/run_ui_shots.ps1` 105(`$count = 210`), `tests/verify.ps1` 442~445(장 열쇠 봇 줄 · `$extra` 표 안) · 488~495(끌어내기 진짜 판 봇 — `-Bots`로만) · 670~671 · 695(출력 거름).

## 목표와 범위

이번 작업으로 확인할 결과:

1. **실제 일정에 3막 1장이 선다**: `data/story/chapter_12.tres`(id `posted` · 「날짜가 붙은 칙령」 · `act = 3` · 문 20 / 12 / 250 / 22 / 310 · 매듭 0 · 곁 없음 · 다시 청함 없음 · 막간 칸 없음). 화면의 이름 "3막 1장", 12장이 열리는 폐점에 막의 곡 `sting_act`(데이터 칸 `act`만 — 코드 0줄). 2막 막간은 그 폐점에 끝나고 막간 손님 판 셋은 `story.act.3`으로 닫힌다(3229 그대로).
2. **손 여섯이 3막 첫 장을 띠 안에서 연다**: `bandact,<손>,3`의 첫 줄(12장 첫날)이 `ACT_BANDS` 3막 띠 안 — always · half · halfb 250(240~258 · 240~290), declinekey 250(240~270), fail · failhurt 310(240~310, `latest`). 3막 끝 줄 · `bandfinal`은 EARLY(무시 — 3219). 1 · 2막 줄 · 1~11장 `walkchap` · `walkknot`은 202 앞과 같다. `-Mode act3 -Long`(실제 12장 + 시험용 13~17장)에서 손 여섯의 `bandact` 막 3 두 줄 · `bandfinal`이 3228처럼 OK인지 다시 본다.
3. **12장 사연이 11장의 끝으로 갈린다**: 열쇠 사연의 둘째 문단이 갈래 둘(`fallen` — 11장 `kept` / `base` — `failed` · `declined`). 열림 글 첫 줄이 막간 「판관의 장부」를 받는다("묶인 장부가 칙령의 첫 장이 되어").
4. **젬마의 첫 얼굴이 끌어내기로 선다**: 열쇠 `posted_nino`(필경사 니노 × 19 젬마 · 광장 · 끌어내기 받아낼 수 2 · 끝 부위 어디든)를 맡아 정산하면 `gemma_met`이 남고, `Tables.NEW_FACES`의 `opponent_19` 줄이 그 표시를 문으로 갖는다(T428 ② · T239 ③ — 2849의 꼴). `milliner_sleeve`(일정 밖)도 같은 문을 요구한다.
5. **10장의 끝 · 토마소 S3이 증인 줄로 선다**: 증인 줄 넷(토마소 — 10장 끝 표시 셋으로 갈림, 끝마다 둘 이하 T523 [③]).
6. **봇 띠**: 열쇠 × 젬마 1단 — 아는 손(붙어서 버릇을 부르고 받아냄) 100점 ≥ 36/60 · 평균 ≤ 120초, 모르는 손 100점 ≤ 20/60, 3단은 보고만(3258).
7. **저장 날 셋**: `tools/play-story-ch1.ps1 -Day 249 · 250 · 310 -NoPlay` 모두 `STORY SAVE OK`(250 · 310은 `STORY SAVE ACTSHOP … posted_first=<날>`), 판 S-L-7의 글이 `docs/HANDOFF_BOARDS.md`에 선다.
8. **골든은 12장이 열리는 날부터만 다르다**: `story_walk_500`은 `golden_day_diff -MinDay 249 -SkipFrame` OK(249 = 늘 해냄 12장이 열리는 폐점), `story_walk_100` · `tale_walk_100` · `tale_walk_100_nostory` · OLD14 골든 SAME(`-SkipFrame` — `story_walk_100`의 frame 칸은 장 상태 열이 열두 칸이라 다시 쓴다).
9. **장 밖은 그대로**: `scripts/` · `data/opponents/` · `data/days/` 0줄, 기존 의뢰는 `milliner_sleeve`의 문 한 칸뿐. 이벤트 골든은 상대 파일이 그대로라 돌리지 않는다.

**범위 밖**: 12장 뒤 소식(207 — 알림 ②), 12장 곁(곁 0 — 3255), 젬마의 제 몸 그림(곁 202b), 젬마의 판정 값 · 첫 자세 표(판 S-L-7 ③ · 받기 `NNNa`), 3막 꼬리 · `walkfoe` 3막 창(204), 창 241-270의 나머지 몫(208 · 208c), `milliner_sleeve`의 꼬리 자리(222), 판 S-L-7의 답.

## 설계 결정

### 3254. 12장 열쇠 = 필경사 니노 · 끌어내기 × 19 젬마(1단 — 첫 얼굴) · 광장 · 곁 없음(**메인이 대신 고름** — 로드맵 86행 · 노트 nino S3 · gemma 겉)

- **판의 뜻**: 칙령이 날짜를 달고 붙은 날, 그 곁에 젬마가 "칙령 전에 그 판의 끝"을 청하는 도전장을 숨김없이 붙인다. 칙령을 베끼던 니노가 그 도전장까지 베껴 이 가게에 판을 맡긴다 — 그녀가 끝을 청하면(버릇 "끝 청하기") 피하지 말고 그 자리에서 받아내 대답한 뒤, 끝이 아니라 한 줄(유효타)로 판을 닫아 달라는 것. 끌어내기(버릇의 반응을 받아낸 뒤 유효타)가 "끝을 청하는 칼에 끝 대신 대답을 주는 판"이 된다. 원칙 3(비살상) · 4(귀띔이 첫 문단, 반응은 예비 1.8의 곧은 두 찌름)를 지킨다.
- **조건 값**: `ProvokeCondition` — `count = 2` · `short_penalty = 25` · `finish_part = -1`(어디든 — 첫 얼굴 판은 끌어내기 하나만 배우게) · `hit_penalty = 30` · `trigger_note = "붙은 채 상대가 2번 치면"`(`bet_head`와 같은 트리거의 말 — T545 ① "2번" · "붙"). 조건 글은 "버릇 끌어내기 — 붙은 채 상대가 2번 치면 나오는 반응을 2번 막거나 받아넘긴 뒤 유효타. 모자라면 -25씩, 피하면 안 셈."(T545 ③ · T526 ④ 높이는 `bruno_yard_*`와 같은 꼴). 받아낼 수는 3258의 사다리가 한 번 옮길 수 있다.
- `data/commissions/story/posted_nino.tres`(`draft_nino.tres`의 칸 차례에 조건 서브 자원은 `bet_head.tres`의 `ProvokeCondition` 칸): `client_name = "필경사 니노"` · 그림 `res://assets/art/clients/nino.png` · `opponent_19` · `piazza` · `duel_music = &"mus_duel_grave"` · `opponent_posture_max = 7` · `opponent_recover_posture = 3` · 보수 55 · 팁 25 · 평판 `{"accept": 1, "success": 3, "fail": -1, "win": 1}` · `haggle_min_stars = 0` · **`sets_flags = PackedStringArray("gemma_met")`**(3257) · `requires_flags` · `excluded_flags` · `success_flags` 빔 · 짝 · 덤 · 덧조건 없음. `load_steps = 8`(ext 여섯 · sub 하나).
- `data/tales/posted_nino.tres`(`data/tales/draft_nino.tres`의 꼴): `id = &"posted_nino"` · `from_day = 1` · `decline_returns = 2` · `decline_wait_days = 2` · `chapter = &"posted"` · `chapter_wait_days = 0`.
- **사연은 한 문단**(갈래가 있으면 한 문단 — `story_text.gd` 360행). 그 문단 하나에 버릇 귀띔("끝을 청" — T349 ④, 서수 "셋째" — T545 ⑤)과 끌어내기의 말("일부러" · "두 번" · "받아내" · "피하지 말고" — T545 ⑤ · T520 ③ · T526 ③)이 다 든다. **3076의 꼴로 테스트 셋을 한 파일만 넓힌다**(`tests/`만, 두 문단 판은 한 줄도 다르게 돌지 않음): T520 ③(`provoke_tests.gd` 317~321) · T545 ⑤(같은 파일 259~263) · T526 ③(`swap_tests.gd` 155~162)에서 **`posted_nino`일 때만** 둘째 문단 대신 첫 문단(`paragraphs[0]`)을 읽는다. **바뀐 식은 아래 글자 그대로다(v1.1 — T1: 파일마다 변수에 든 값이 다르다. `provoke_tests.gd`의 `stem`(237행) · `name`(290행)은 `c.resource_path.get_file()`이라 `"posted_nino.tres"`, `swap_tests.gd`의 `stem`은 확장자 없는 `"posted_nino"` — `== "posted_nino"`로 통일하면 provoke 쪽 둘이 안 맞는다)**:
  - **T545 ⑤**(`provoke_tests.gd` 262 · 263행 — 262행은 이미 첫 문단을 읽으면서 문단 둘 이상을 요구하니 **두 줄 다** 고친다): 261행 뒤에 `var one_para := stem == "posted_nino.tres"`를 두고, 262행의 조건을 `(one_para or paras.size() >= 2) and String(paras[0]).contains(first_word)`로, 263행의 조건을 `(String(paras[0]) if one_para else (String(paras[1]) if paras.size() >= 2 else "")).contains("일부러")`로(오류 글은 그대로 — 두 문단 판의 판정은 전과 같다: 문단이 하나면 둘 다 떨어지고 둘이면 `paras[0]` · `paras[1]`을 읽는다).
  - **T520 ③**(`provoke_tests.gd` 318행): `var second: String = paragraphs[1] if paragraphs.size() >= 2 else (paragraphs[0] if name == "posted_nino.tres" else "")`.
  - **T526 ③**(`swap_tests.gd` 157행): `var second: String = paragraphs[1] if paragraphs.size() >= 2 else (paragraphs[0] if stem == "posted_nino" else "")`.
  - 세 자리마다 그 줄 위에 주석 한 줄 "갈래 있는 장 열쇠는 사연이 한 문단이다(story_text.gd 360행 · 계획 203 결정 3254 — 3076의 꼴)". 규칙 갈래의 테스트라 알릴 파일에 적는다.
- `R08F_SWAPPED`에 `"posted_nino"`, `PLANNED_SWAPS`에 `"posted_nino": {"kind": "provoke", "finish": -1, "count": 2}`(118의 `draft_nino`가 들어간 꼴 — T526 ① 닫힌 목록), 주석 끝에 "203의 posted_nino(3254)가 스물둘.".
- 단: 250일차의 젬마는 1단(첫 단은 276일차부터). 늦어도 310은 3단(302일차부터 — 3단 기본에 겹찌르기).
- **버린 것**: 곁 하나(12장 곁 0~1 — 첫 얼굴 판과 첫 끌어내기 열쇠의 손맛을 S-L-7에서 따로 보려고. 창 241-270의 몫은 208 · 208c가 진다 — 로드맵 196행), 끝 부위 지정(머리 · 칼 든 팔 — 첫 판에 두 가지를 배우게 됨), 받아낼 수 3(BACKLOG 202-5 — 붙는 손이 판당 받아내는 반응이 약 1.0), 덧조건 · 덤(열쇠 한 문단 + 갈래가 약 272자라 말 자리가 없다 — 3071 ②와 같음), 젬마가 의뢰인(그녀는 끝을 "청하는" 쪽 — 상대로만 선다, 노트 S3).
- 되돌리기: 쉽다(의뢰 · 이야기 한 벌 · 테스트 예외 셋은 파일 이름 한 줄씩).

### 3255. 12장 데이터와 일정(**메인이 대신 고름**)

- `data/story/chapter_12.tres`(`chapter_06.tres`의 꼴 — 막의 첫 장, 다시 청함 · 막간 칸 없음): `id = &"posted"` · `title = "날짜가 붙은 칙령"` · `key_tale = &"posted_nino"` · `side_tales = []` · `min_reputation = 20` · `min_done = 12` · `min_day = 250` · `gap_days = 22` · `latest_day = 310` · `min_knots = 0` · `requires_knots = []` · `requires_flags` 빔 · `retry_limit = 0` · `act = 3`(3228 그대로 — 로드맵의 문 표). `unties_scabbard` · 막간 칸 줄 없음. `load_steps = 10`(ext 셋 · sub 여섯).
- **갈래 둘**(첫 맞음 차례 — 3208): `fallen`(`after_chapter = &"unended"` · `after_end = "kept"`) → `base`(입력 없음 — `failed` · `declined`). 글은 11장의 끝(자노비의 칼이 떨어졌는가)만 말하고 10장의 끝(예외 한 줄)은 말하지 않는다 — 10장과 11장의 끝은 손마다 따로라 갈래에 섞으면 어긋난다(3208).
- **증인 줄 넷**(토마소 S3 — 10장의 끝 표시로 갈림, T523 [③]의 "2막 이상의 장은 끝마다 정적으로 둘 이하 · 끝이 빈 줄은 모든 끝에 셈"을 지키는 짝):

| # | flag | ends | 뜻 |
|---|---|---|---|
| W1 | `story.end.draft.kept` | `["kept", "failed"]` | 예외 한 줄이 지워지지 않은 칙령을 읽어 줌 |
| W2 | `story.end.draft.failed` | `["kept", "failed"]` | 예외 한 줄 곁의 점에서 말을 멈춤 |
| W3 | `story.end.draft.declined` | `["declined"]` | 괄호에 묶인 예외 한 줄을 건너뜀 |
| W4 | `story.end.draft.kept` | `["declined"]` | 날짜를 읽고 도전장 앞에서 입을 다묾 |

  - 끝마다 정적 줄 수: kept 2(W1 · W2) · failed 2(W1 · W2) · declined 2(W3 · W4). W1 · W4는 같은 flag이고 ends가 겹치지 않는다(`cameo_problems` ④). 손마다 10장 끝 표시는 하나라 실제로 서는 줄은 하나다.
  - 빈 짝 둘: 10장 `failed` × 12장 `declined`, 10장 `declined` × 12장 `kept` · `failed` — 줄이 서지 않는다(드문 짝 — 10장을 거절한 손은 대개 12장도 거절한다). 207의 12장 뒤 소식이 받는다(3256).
- 일정: `data/day_schedule.tres` — ext_resource 두 줄(`[ext_resource type="Resource" path="res://data/story/chapter_12.tres" id="s_ch12"]`를 257행 `s_ch11` 바로 뒤, `[ext_resource type="Resource" path="res://data/tales/posted_nino.tres" id="t_posted_nino"]`를 266행 `t_unended_zanobi` 바로 뒤), `chapters` 배열(463행) 끝에 `, ExtResource("s_ch12")`, `tales` 배열(긴 줄 — `ExtResource("t_unended_zanobi")`를 찾아) 그 바로 뒤에 `, ExtResource("t_posted_nino")`, 1행 `load_steps=454` → `load_steps=456`(띄어쓰기 그대로 — `load_steps=456 format=3`). 소식 0줄.
- 되돌리기: 쉽다(새 파일 셋 · 일정 넷).

### 3256. 12장 뒤 소식은 207로(**메인이 대신 고름** — 로드맵 301행과 다름)

- `StoryText.news_problems` ④가 일정의 마지막 장 뒤 소식을 막는다(12장이 마지막 장인 동안). 11장 뒤 소식도 막혀 있다(③ 다시 청하는 장 · ④). 118(10장) → 129(10장 뒤 소식 둘)의 꼴로 **207이 13장을 지을 때 12장 뒤 소식을 짓는다**. 넘기는 몫: 10장 끝의 빈 짝 둘(3255), 젬마 S0의 "어머니의 옛 동무에게 배운 칼"(이 계획의 글에 자리가 없음 — 노트는 〔노트만 → 207〕로).
- `news_problems`를 고치는 길(마지막 장 뒤 소식 허용)은 버린다 — 게임 코드이고 2118 ④의 까닭(다음 장 첫날이 없으면 `wait_days`의 위 끝이 없다)이 그대로다.
- BACKLOG 203-1. 되돌리기: 쉽다(207의 몫).

### 3257. `NEW_FACES` 19 · `milliner_sleeve`의 문(**메인이 대신 고름** — 3251 · 2849의 꼴)

- `tests/story_tables.gd` `NEW_FACES`(188~197행) 끝에 `"opponent_19": {"first_tale": "posted_nino", "gate": "gemma_met", "decision": 3257},`. 열쇠가 장 이야기라 `_face_errors`의 장 갈래(문 = `sets_flags`의 유일한 값)와 T239 ③ `_chain_flags_only`의 `first_tale` 갈래를 지난다 — 테스트 코드 0줄(2849와 같음).
- `data/commissions/variants/milliner_sleeve.tres`에 `requires_flags = PackedStringArray("gemma_met")` 한 줄(`dance_dawn.tres`의 칸 자리 — `reputation_effect` · `haggle_min_stars` 둘레, 구현자가 `dance_dawn.tres`를 읽고 같은 차례에). 일정 밖이라 걷기 · 골든은 그대로이고, 연습 화면은 `requires_flags`를 읽지 않는다(`scripts/ui/` Grep 0). 꼬리 자리는 222.
- 되돌리기: 쉽다(표 한 줄 · 칸 한 줄).

### 3258. 봇 단계 셋 · 띠 · 사다리(**메인이 대신 고름** — R08f 5067 · 5110의 꼴, 202 3248)

- **봇 단계 셋**(`tests/verify.ps1`의 `$extra = @{` 표 안, 445행 `unended11naive` 바로 뒤 — 주석 한 줄 "# Plan 203 decision 3258: chapter 12 key provoke bots vs Gemma; wise = close route + read guard + -Provoke on (steps on the close trigger and waits), t3 = the late hand's tier, naive = read guard without the route or -Provoke; run with -Bots ...; not in the -Stats list."):
  - `posted12 = @('-Commission', 'res://data/commissions/story/posted_nino.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '1', '-Habits', '-Route', 'close', '-Guard', 'read', '-Jitter', '0.15', '-Provoke', 'on')`
  - `posted12t3` = 위에서 `'-Tier', '3'`
  - `posted12naive = @('-Commission', 'res://data/commissions/story/posted_nino.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '1', '-Habits', '-Guard', 'read', '-Jitter', '0.15')`
  - 출력 거름 한 줄(671행 뒤): `if (@('posted12', 'posted12t3', 'posted12naive') -contains $step) { $out | Where-Object { $_ -match '^(stat|score|habit|dist),' } | ForEach-Object { Write-Output "  $_" } }`. `-Stats` 목록 · 머리 주석 · `impact.psd1`에는 넣지 않는다(끌어내기 진짜 판 봇의 관례 — `-Bots`로만).
- **띠**(60판): (가) `posted12` 100점 판 ≥ 36 · 평균 30~120초 · 시간 초과 ≤ 6 (나) `posted12naive` 100점 판 ≤ 20 (다) `posted12t3`은 보고만(늦어도 손의 단 — 075c-2의 꼴).
- **사다리**(한 걸음, 걸음 뒤 `posted12` · `posted12naive`를 다시): (가)가 떨어지면(100점 < 36 또는 평균 > 120초) `count` 2 → 1 — 사연의 "두 번 받아내" → "한 번 받아내", `PLANNED_SWAPS`의 `count`, T490 대본의 받아낸 반응 수, T486 ③ ④의 상수를 함께. 한 걸음 뒤에도 (가) 밖이거나 (나)가 넘으면 값을 두고 BACKLOG 203-2 · 판 S-L-7 ④ 덧물음으로(멈추지 않음). `trigger_note` · 감점 · 자세 칸 · 젬마의 값은 사다리로 바꾸지 않는다.
- 202가 넘긴 "1 · 2단"과 다른 까닭은 알림 ③.

### 3259. 저장 날 셋 · 판 S-L-7(**메인이 대신 고름** — 로드맵 243행, 108 2888의 꼴)

- `tests/story_save.gd`: `CHAPTER_IDS` 끝에 `"posted"`, `MIN_DAYS` 끝에 `250`, `MIN_DONES` 끝에 `12`, `SAVE_DAYS` 끝에 `249, 250, 310`, `SHOP_SAVE_HANDS`에 `249: ["declinekey", ""], 250: ["always", "posted"], 310: ["fail", "posted"]`(160행 주석 끝에 "203 3259의 249 · 250 · 310" 한 구절). `tools/play-story-ch1.ps1` 35행 `ValidateSet`에 `249, 250, 310`(오름차순 자리).
- S1 `-Day 250`(늘 해냄 · 11장 `kept` · 갈래 `fallen` · 젬마 1단 — `STORY SAVE ACTSHOP hand=always posted_first=250`), S2 `-Day 310`(못 해냄 · 늦어도 · 11장 `failed` · `base` · 젬마 3단 — `hand=fail posted_first=310`), S3 `-Day 249`(열쇠 거절 손 · 11장 `declined` — 12장이 그 폐점에 열리고 250일차에 `base`. 장 id를 비워 걷는 날 = 249 − 1, 열림 단언은 없다).
- W의 실제 첫날이 250 · 310과 다르면 메인이 저장 날을 W의 값으로 고친다(계획 버전은 올리지 않음 — 결정 줄에). `declinekey`가 저장 도구에서 걷지 못하면 S3을 빼고 보고(위험 R5).
- 판 S-L-7의 글은 C3이 `docs/HANDOFF_BOARDS.md`에 쓴다("판 S-L-7" 절 — 아래 "판 S-L-7의 글").

### 3260. 걷기 도구의 11장 손 · 2막 막간 카드 단언(**메인이 대신 고름** — 129 3172 · 3175를 이 계획이 고침)

- **`_target_chapter`**(`tests/story_walk.gd` 258~259행): 11장 손(`ELEVEN_HANDS`)의 대상을 `_final_chapter(schedule)`(일정의 마지막 장)에서 **막 2의 마지막 장**으로 — 새 함수 `_act2_last_chapter(schedule)`(`_last_chapter`의 꼴, 조건 `int(act) <= 2`, 주석 "11장 손의 대상 — 3막 장이 들어도 막 2의 마지막 장(계획 203 결정 3260)")를 `_final_chapter` 바로 뒤에 두고 259행이 그것을 부른다. 까닭: 12장이 들면 `-Mode base -Hands ch11worst`(129 ⓗ)가 12장 열쇠를 지게 된다. `only11`(장 하나)과 기존 손은 한 줄도 다르게 돌지 않는다. `_final_chapter`는 지우지 않는다(220의 `only17`이 쓸 수 있음).
- **2막 막간 폐점 카드**(`tests/ui_shots.gd` 3253~3256 `_closing_interlude2_kept`): 3막 장이 데이터에 들어 `StoryLine.progress`가 12장으로 서므로 카드 열쇠가 head · mood · progress 셋이 된다. 단언을 1막 막간 장(2844행)의 꼴 `card.size() != 3 or not card.has("head") or not card.has("mood") or not card.has("progress")`로, push_error 글 "head · mood · progress뿐이 아니다", 반환 글 "카드 head · mood · progress"로. 129 3175(T2)가 "3막 장이 없어 progress가 없다"고 적은 그 전제가 바뀐 것이다.
- 되돌리기: 쉽다(테스트 · 도구만).

### 3261. 테스트 하나 · 골든 · 커밋 셋(**메인이 대신 고름**)

- **T486**(`tests/chapter_tests.gd`, T479의 꼴 — 목록의 T479 줄(41행) 뒤, 상수 `POSTED_*`는 `UNENDED_*` 뒤): ① 장(id `posted` · 제목 · 열쇠 `posted_nino` · 곁 0 · `act` 3 · `retry_limit` 0 · 문 칸 `[20, 12, 250, 22, 310]` · `min_knots` 0 · `requires_knots` · `requires_flags` 빔 · 갈래 둘의 id `fallen` · `base`와 입력(`unended` · `kept` / 빈) · 증인 줄 넷의 flag · ends(3255 표) · 끝 글 셋에 "젬마"가 들고 kept · failed에 "니노" · 열림 글에 "묶인 장부" · "칙령의 첫 장" · `interlude_title` 빔 · `unties_scabbard` 거짓 · `text_problems` · `cameo_problems` · `interlude_problems` 빔 · 아라비아 숫자 · 큰따옴표 없음 · `StoryLine.act_last(chapters, 3)`이 이 장) ② 이야기 칸(2 · 2 · 0 · `until_day` 0 · `chapter` posted) ③ 의뢰(`ProvokeCondition` 하나 · `count`(C2 뒤의 값 — 상수 `POSTED_COUNT`) · 25 · −1 · 30 · `trigger_note` · `opponent_19` · `piazza` · 그림 `nino.png` · grave · 자세 7 · 3 · `sets_flags == ["gemma_met"]` · 나머지 플래그 셋 빔 · 짝 · 덤 · 덧조건 없음 · 55 · 25) ④ 사연(한 문단 · "니노" · "젬마" · "끝을 청" · "셋째" · "일부러" · 수 낱말(`POSTED_COUNT`의 우리말) · "받아내" · "피하지 말고" · "숨기지 않고" · "거둘 때도" · 열쇠 + 가장 긴 갈래 280자 안) ⑤ 새 얼굴(`Tables.NEW_FACES["opponent_19"]`의 `first_tale` `posted_nino` · `gate` `gemma_met` · `milliner_sleeve.tres`의 `requires_flags == ["gemma_met"]`) ⑥ 조합은 T404 꼴(둘까지).
- **T480 한 줄**(`tests/long_frame_tests.gd` T480 함수 끝 — `return` 앞): 실제 일정으로 `Walk._target_chapter("ch11worst", real) == "unended"`(3260).
- 나머지는 기존 테스트의 표 · 단언 고침이다(작업 0 ③의 닫힌 목록).
- **골든**: 걷기 골든 다시 쓰기를 **첫 check 앞에** 둔다(BACKLOG 120d2-3). 커밋 셋: C1(데이터 · 표 · 대본 · 저장 날 · 도구 · 골든), C2(봇 띠 · 사다리 · T486 · UI 장 셋), C3(문서).

## 글의 초안

구현자가 글자 그대로 넣는다. 길이는 손으로 센 어림이고 한도(`StoryText` — 제목 12 · 형편 40 · 사건 글 120 · 사연 280 · 문단 둘 · 증인 줄 60)와 T117 · T349 ④ · T520 ③ · T545 ⑤ · T526 ③ · T486이 잰다. 넘치거나 걸리면 메인이 줄인다 — 남길 것: 조건 · 귀띔의 낱말(끝을 청 · 셋째 · 일부러 · 두 번 · 받아내 · 피하지 말고 · 깊이), 복선(숨기지 않고 · 거둘 때도), 막간을 받는 첫 줄(묶인 장부 · 칙령의 첫 장), 노트 칸의 사실(장부에서 지워진 진 쪽 줄 · 외가의 도시 · 칙령이 붙는 날을 기다림). 줄일 차례: 열쇠의 "칙령 전에 그 끝을 청한대요" → 갈래의 둘째 문장. 니노는 해요체, 젬마는 이 장에서 직접 말하지 않는다(니노가 전함). 지킬 것: 큰따옴표 · 아라비아 숫자 · 화면의 말 없음, 피와 죽음을 그리지 않음 — "끝을 본 판"은 지난 일의 말일 뿐, 판관 이레네는 말 · 기록으로만, 칙령을 내린 "위"는 이름 없이, 칙령의 날 그 자리는 그리지 않음(붙은 것은 날짜를 단 칙령이다 — 3209).

**12장 `chapter_12.tres`**
- 제목: "날짜가 붙은 칙령"
- 형편(약 31자): "광장 벽에 날짜가 적힌 칙령과 도전장 한 장이 나란히 붙었다."
- 열림(약 84자): "판관의 묶인 장부가 칙령의 첫 장이 되어, 칙령이 날짜를 달고 광장 벽에 붙었다. 그날을 기다려 외가의 도시에서 온 칼잡이 젬마가 그 곁에 도전장을 붙였다."
- 해낸 끝(약 88자): "끝을 청한 찌름이 그 자리에서 막히고, 한 줄을 받은 젬마가 칼을 내렸다. 그녀는 도전장을 떼지 않고 끝 칸에 오늘 날짜만 적었다. 니노가 그 칸까지 베꼈다."
- 못 해낸 끝(약 72자): "젬마가 끝을 청한 찌름은 대답을 받지 못했다. 그녀는 칼을 거두고 도전장 곁에 이 가게 이름을 적었다. 니노는 그 줄도 그대로 베꼈다."
- 거절한 끝(약 76자): "가게는 니노의 청을 돌려보냈다. 젬마의 도전장은 칙령 곁에 그대로 붙었고, 광장에서는 끝을 받아 줄 칼을 찾는 그녀의 이야기가 돈다."
- 갈래 `fallen`(`after_chapter` unended · `after_end` kept, 약 48자): "판관이 칙령 첫 장에 자노비 나리의 떨어진 칼을 적었대요. 그걸 보고도 여기로 왔대요."
- 갈래 `base`(약 58자): "자노비 나리의 칼은 이 가게 앞에서 떨어지지 않았지요. 그래서 여기 칼이라면 끝을 내 줄 거라 믿는대요."
- 증인 줄 W1 `story.end.draft.kept` · ends kept · failed(약 39자): "품팔이 토마소가 칙령 앞에 동무들을 모아 날짜와 예외 한 줄을 읽어 주었다."
- 증인 줄 W2 `story.end.draft.failed` · ends kept · failed(약 41자): "품팔이 토마소가 칙령을 읽어 주다 예외 한 줄 곁의 점 하나에서 말을 멈추었다."
- 증인 줄 W3 `story.end.draft.declined` · ends declined(약 41자): "품팔이 토마소가 칙령의 날짜를 읽어 주고, 괄호에 묶인 예외 한 줄은 건너뛰었다."
- 증인 줄 W4 `story.end.draft.kept` · ends declined(약 41자): "품팔이 토마소가 칙령의 날짜를 읽어 주고, 곁의 도전장 앞에서는 입을 다물었다."

**열쇠 `posted_nino.tres`**(사연 한 문단, 216자 — 가장 긴 갈래 `base`를 끼워 약 275자. v1.1 — D1: 받아낼 것은 반응 「끝 청하기」이고 그것을 두 번이다. 반응을 수가 아닌 이름 "그 청"으로 가리켜 "두 번"이 받아낼 수 하나로만 읽히게 했고, 반응이 두 찌름이라는 것은 버릇 귀띔 쪽에서 먼저 말한다. "대답 없이 버티면"은 막고만 있는 손을 만들어 상대가 하는 일 "두 번 치고 나면"으로 바꿨다 — 붙어 있음 버릇은 밀착에서 시작한 예비만 세고 되받아쳐도 셈이 안 지워진다, `trigger_note` "붙은 채 상대가 2번 치면"과 같은 말)
- 사연: "니노예요. 제가 베끼는 칙령 곁에 젬마라는 칼잡이가 도전장을 붙였어요. 숨기지 않고 붙였으니 거둘 때도 그러겠대요. 어머니가 여기서 끝을 본 판에 졌는데 장부엔 진 쪽 줄이 지워졌대요. 칙령 전에 그 끝을 청한대요. 그 여자는 붙은 채 두 번 치고 나면 셋째에 곧은 두 찌름으로 끝을 청해요. 일부러 붙어서 그 청을 피하지 말고 두 번 받아내 주세요. 그 뒤 한 줄 깊이 베면 끝이에요."
- 해냄: "끝을 청한 칼이 대답을 받았어요. 젬마가 도전장 끝에 오늘 날짜를 적었어요. 약조한 값이에요."
- 돌려보냄: "알겠어요. 그 도전장은 칙령 곁에 그대로 둘게요."
- 못 해냄: "끝을 청한 칼이 대답을 못 받았어요. 젬마는 도전장을 떼지 않았어요. 드릴 값은 없어요."
- 부분: "한 줄은 났는데 받아낸 게 모자라요. 그 셈도 제가 베껴요. 덜어 드릴게요."
- 사다리로 `count`가 1이 되면 사연의 "그 청을 피하지 말고 두 번 받아내" → "그 청을 피하지 말고 한 번 받아내"(다른 글은 그대로 — "두 번 치고 나면" · "곧은 두 찌름"은 버릇의 말이라 안 바뀐다).

## 작업 목록

구현은 Sonnet 구현자가 한다(묶음 하나에 새로 하나 — 경로 · 계획 버전 · 앞 묶음의 diff 요약을 넘긴다). 메인은 diff를 본다. **이 세션의 메인은 check를 직접 돌리지 않는다** — verifier가 PowerShell 도구로 한 명령씩 돌린다(이 컴퓨터는 느리다 — `-Budget 300`, `-Full -Long`은 여러 부름).

- **확인 한 줄**(verifier, 전경): `Set-Location C:\godot\bravi-story120d; powershell -ExecutionPolicy Bypass -File C:\godot\bravi-story120d\tests\check.ps1 -Turn story203 -Budget 300`(묶음마다 덧붙임은 아래). `CHECK: PARTIAL`이면 같은 명령을 다시(캐시에서 이어 감). 출력은 스크래치패드의 UTF-8 파일, 메인에게는 요약 25줄만.
- **차례가 필요한 다른 도구**(골든 다시 쓰기 · `golden_day_diff` · 걷기 `act3` · 저장 도구): 메인이 먼저 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-story120d\tests\wait_turn.ps1 -Name story203 -MaxWaitSec 0`을 **백그라운드로** 걸어 TURN을 받고 같은 이름을 verifier에 넘긴다. 그 묶음이 끝나면(실패해도) `... wait_turn.ps1 -Name story203 -Release` 뒤에 check. 폴링 · `sleep` 금지, 스크립트는 `C:\godot\bravi-story120d\tests\…` · `C:\godot\bravi-story120d\tools\…` 절대 경로. 아래 `<S>`는 verifier가 받은 스크래치패드 폴더.
- **구현자에게 줄 것**: 불러온 자원은 고치지 않는다. 새 이름은 Grep해 겹치지 않게. `.tres`의 `load_steps`와 ext · sub id를 맞추고 1행 띄어쓰기를 지킨다. 새 파일은 본뜰 파일의 칸 차례를 따른다. 편집은 파일 하나 · 몇 줄씩, Edit로 고친 뒤 다시 Read하지 않는다. 작업 나무는 세션 폴더 밖이라 고칠 범위를 먼저 한 번 Read한다(Grep은 Read로 치지 않는다). 떨어진 단언은 고치지 말고 보고한다. 글은 "글의 초안"을 글자 그대로. 찍는 줄(`walk,` · `walksum` · `stat,` 등)의 기존 칸은 바꾸지 않는다. 범위 밖은 보고만. 30KB 넘는 파일(`tests/ui_shots.gd` · `tests/verify.ps1` · `tests/story_tests.gd` · `tests/chain_tests.gd` · `tests/chapter_tests.gd` · `tests/story_walk.gd` · `tests/score_script_tests.gd`)은 이 계획이 적은 줄 · 함수 이름으로 Grep해 그 범위만 읽는다.
- 눈 판정은 새 `sonnet` 하위 에이전트가 장 경로를 받아 판정 줄만 돌려준다(메인은 장을 Read하지 않는다).

### 작업 0 — 바탕(메인)

| # | 할 일 | 결과 |
|---|---|---|
| ① | 작업 나무 `git status`가 깨끗하고 가지가 `story-130`인지, 다른 가지에 203의 진행분이 없는지(`git branch -a --list "*203*"`) 보고 바탕 커밋 `<B>`를 적는다 | `<B>` |
| ② | Grep(`docs/` · `tests/golden/` 밖): 결정 3254~3261(`docs/DECISIONS.md`), `"T486"`, `posted` · `posted_nino` · `chapter_12` · `gemma_met` · `fallen`(갈래 id) · `posted12` · `CH12_` · `counter-ch12-` · `closing-ch12-` · `_act2_last_chapter` · `POSTED_`. **`"ch12"`는 `tests/story_fixture.gd` · `tests/story_walk.gd`의 시험용 장 id로 이미 있다** — 실제 장 id `posted`와 다른 사전임을 본다 | 모두 0(시험용 `ch12` 빼고) |
| ③ | 고칠 테스트의 닫힌 목록: Grep(`tests/*.gd` · `*.ps1` · `*.psd1`) `== 267` · `267)` · `real.size() == 11` · `chapters.size() == 11` · `REAL_ORDER` · `REAL_GATES` · `KNOT_TARGET` · `CHAPTER_IDS` · `MIN_DAYS` · `MIN_DONES` · `SAVE_DAYS` · `SHOP_SAVE_HANDS` · `"draft_nino.tres"`(의뢰 파일 이름의 표 — `counter_art_tests.gd` 그림 표 · `stage_tests.gd` · `audio_tests.gd` T6173 grave · `second_opponent_tests.gd`) · `"milliner_sleeve.tres"` · `R08F_SWAPPED` · `PLANNED_SWAPS` · `ROW_COUNT` · `NEW_FACES` · `want_act` · `act >= 2` · `act <= 2` · `act == 2`(실제 일정의 장이 막 2까지라는 전제) · `interlude2` · `head · mood` · `INFO T545` · `PROVOKE_`. **T238 `_recurring`**(`story_tests.gd`)이 `posted_nino`(× 19)를 되풀이 상대로 잡는지(19의 되풀이 판 `milliner_sleeve`는 아직 꼬리에 없다) — 잡으면 `tests/story_tables.gd` `CROSSOVER`에 `"posted_nino": {"who": ["opponent_19.tres"], "decision": 3254},` 한 줄. T523 [②]의 `Tables.CHARACTERS`에 "토마소"가 이름으로 드는지. T422~T425 · T483이 의뢰의 `client_name` "필경사 니노" · 상대 19를 노트 `## nino` · `## gemma`의 "나오는 판"과 단언으로 잇는지(잇는다면 C1b가 그 노트 줄에 파일 하나씩 더한다 — 문서지만 테스트 입력) | C1에서 고칠 줄의 닫힌 목록 · `CROSSOVER` 기대 |
| ④ | 조합: (끌어내기, 끝 부위 −1, 19)가 T404 `_combo_key` · `stage6_tests.gd` `_w2_key` · `sequel_tests.gd` · `chain_tests.gd`의 열쇠로 0인지(계획을 쓸 때 19를 가리키는 의뢰는 `milliner_sleeve` 하나 — 부위 스침도) | 0. 0이 아니면 멈추고 메인이 3254를 다시 고른다 |
| ⑤ | UI: 11장이 끝난 뒤 상태로 짓는 장(`closing-ch11-kept` · `counter-interlude2-kept` · `closing-interlude2-kept` · `counter-ending-lines`)이 12장이 들면 진행 줄 · 카드가 바뀌는지 `StoryLine.progress`(Grep)를 읽어 C1의 DIFF 기대 장 이름을 적는다. `ui_shots.gd`의 `_ch11_prior_flags` 사슬에 `story.end.draft.kept`가 있음(3175 — 있다)과 `StoryLine.interlude_flag` 이름을 적는다 | C1 UI DIFF 기대의 장 이름 · C2의 사슬 |
| ⑥ | `tests/impact.psd1`: 새 데이터 파일(`data/story/chapter_12.tres` · `data/tales/posted_nino.tres` · `data/commissions/story/posted_nino.tres`)과 `milliner_sleeve.tres` · `tests/story_walk.gd` · `tests/story_save.gd` · `tools/play-story-ch1.ps1`이 기존 글롭 · 접두로 고르는 단계 | C1 · C2의 `impact.psd1` 줄(0이면 0) |
| ⑦ | 글: PowerShell 문자열 `.Length`로 열쇠 사연 · 갈래 둘 · 끝 글 셋 · 열림 · 증인 줄 넷의 길이를 세어 "글의 초안"의 어림과 견주고, 열쇠 + 줄바꿈 + 가장 긴 갈래 ≤ 280인지(넘으면 "글의 초안"의 줄일 차례대로 메인이 고친다 — 계획 버전은 올리지 않고 결정 줄에) | 실제 길이 · 가장 긴 갈래 |
| ⑧ | 읽기: `tests/verify.ps1` 442~445행(장 열쇠 봇 줄)과 670~671행(거름), `$extra = @{` 표가 끝나는 줄, `-Bots`로 부르는 단계가 `$extra`의 키를 받는지 | C2 ①의 자리 |

### C1 — 12장 데이터 · 표 · 대본 · 저장 날 · 도구 · 골든(구현자 A + 구현자 B + verifier)

| # | 누가 | 파일 | 할 일 |
|---|---|---|---|
| C1a | 구현자 A | `data/story/chapter_12.tres`(새 — `chapter_06.tres`의 꼴, 갈래 둘 · 증인 줄 넷, 칸은 3255) · `data/tales/posted_nino.tres`(새 — `data/tales/draft_nino.tres`의 꼴) · `data/commissions/story/posted_nino.tres`(새 — `draft_nino.tres`의 칸 차례, 조건 서브 자원은 `variants/bet_head.tres`의 `ProvokeCondition` 칸에 `finish_part = -1`, 칸은 3254) · `data/commissions/variants/milliner_sleeve.tres`(`requires_flags` 한 줄 — 3257) · `data/day_schedule.tres`(3255의 넷) | "글의 초안" 글자 그대로. 끝에 `Grep "posted"`로 세 파일 · 일정의 id가 맞는지 |
| C1b | 구현자 B(새로) | `tests/story_save.gd` · `tools/play-story-ch1.ps1`(3259) · `tests/story_tests.gd`(`REAL_GATES`에 `"posted": [20, 12, 250, 22, 310, 0],  # 계획 203 3255: 3막 1장` · `KNOT_TARGET`에 `"posted": 0` · `REAL_ORDER` 끝에 `"posted"`, `REAL_REQUIRES`는 그대로(빈 줄 없음 — 기본 `[]`) · T407의 첫 실패 글 "여섯이 아니다"는 그대로) · `tests/long_frame_tests.gd`(181 `== 12` · 실패 글 "열둘" · 240 `want_act`를 `3 if id == "posted" else (2 if … else 1)` · T418에 `chapter_tag(11, real) == " · 이야기 3막 1장"` 한 줄(T418의 `chapter_tag(10, real)` 줄 꼴) · T480 한 줄 — 3261) · `tests/story_walk.gd`(3260 `_act2_last_chapter` · `_target_chapter`) · `tests/story_screen_tests.gd`(T523 `match`에 `"posted": cameos.size() == 4`) · `tests/story_tables.gd`(`NEW_FACES` 줄 — 3257, `CROSSOVER`는 작업 0 ③이 기대하면) · `tests/counter_art_tests.gd`(그림 표에 `"posted_nino.tres": "nino.png"` — `draft_nino.tres` 줄 곁) · `tests/stage_tests.gd`(`"posted_nino.tres": "piazza.tres"`) · `tests/audio_tests.gd`(T6173 grave 목록 1360행 둘레에 `"res://data/commissions/story/posted_nino.tres",`) · `tests/second_opponent_tests.gd`(194행 `== "milliner_sleeve.tres"` → `in ["milliner_sleeve.tres", "posted_nino.tres"]`) · `tests/score_script_tests.gd`(T490 두 줄 · `ROW_COUNT` 436 → 438) · `tests/swap_tests.gd`(3254 — `PLANNED_SWAPS` · `R08F_SWAPPED` · 주석 · T526 ③ 예외) · `tests/provoke_tests.gd`(3254 — T520 ③ · T545 ⑤ 예외, ④ 의뢰 트리 267 → 268) · 의뢰 트리 267 → 268의 나머지 자리(작업 0 ③) · `tests/ui_shots.gd`(3260 `_closing_interlude2_kept` 단언) · `tests/impact.psd1`(작업 0 ⑥) · 작업 0 ③의 나머지 | 아래 T490 줄 |
| C1c | verifier | — | 아래 "TURN 묶음 ⓐ~ⓘ" |

- **T490 두 줄**(`score_script_tests.gd` 1013행 `unended_zanobi` "피 먼저" 줄 바로 뒤. 주석 "# 203의 12장 열쇠(결정 3254): posted_nino는 bruno_yard_kept 줄 그대로 — 받아낸 반응 둘(끝 부위 어디든), 물러서 헛치게 하면 안 센다 -25 x 2."): `rows.append(_row(STORY + "posted_nino.tres", "해냄", [_habit_tell(5.0), _strike(6.0, SR.BLOCKED), _habit_tell(10.0), _strike(11.0, SR.PARRIED), _attack(20.0, AR.HIT, PART.TORSO)], win, 100, 100, true))` · `rows.append(_row(STORY + "posted_nino.tres", "물러섬", [_habit_tell(5.0), _strike(6.0, SR.WHIFF), _habit_tell(10.0), _strike(11.0, SR.WHIFF), _attack(20.0, AR.HIT, PART.TORSO)], win, 50, 50, true))`(825~828행의 꼴). 3258 사다리가 `count`를 1로 옮기면 C2에서 해냄 줄의 반응을 하나로, 물러섬 줄의 기대를 75 · 75로(메인이 줄을 고름). 띠가 다르면 구현자는 고치지 말고 보고한다.
- **TURN 묶음**(첫 check 앞 — 메인이 TURN을 받은 뒤 verifier, 한 번에 하나, 모든 명령은 `Set-Location C:\godot\bravi-story120d` 뒤):
  - ⓐ `New-Item -ItemType Directory -Force <S>\gold203\before | Out-Null; Copy-Item C:\godot\bravi-story120d\tests\golden\story_walk_100.txt, C:\godot\bravi-story120d\tests\golden\tale_walk_100.txt, C:\godot\bravi-story120d\tests\golden\tale_walk_100_nostory.txt, C:\godot\bravi-story120d\tests\golden\story_walk_500.txt -Destination <S>\gold203\before\`
  - ⓑ `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-story120d\tests\run_story_walk.ps1 -Mode base -WriteGolden`
  - ⓒ 같은 스크립트 `-Mode base -NoStory -WriteGolden`
  - ⓓ 같은 스크립트 `-Mode base -Hands always -WriteGolden`
  - ⓔ 같은 스크립트 `-Mode base -Long -Hands always -WriteGolden`
  - ⓕ `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-story120d\tests\golden_day_diff.ps1 -Before <S>\gold203\before -After C:\godot\bravi-story120d\tests\golden -MinDay 249 -SkipFrame` → `golddays` 줄 넷과 `RESULT` 줄. 기대: 100일 셋은 `golddays` 줄의 **`keys 0`**(v1.1 — `RESULT`는 요약 줄을 안 본다: `walkchap` 같은 요약 줄은 `other`로 수만 세니 `other`의 값은 보고만 하고 판정은 `keys 0`으로), `story_walk_500`은 249일차 앞 다름 0. **249일차 앞에서 frame 칸 밖이 다르면** 멈추고 메인이 까닭을 찾는다(위험 R4). 보고에 `story_walk_500`의 바뀐 날 범위.
  - ⓖ `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-story120d\tests\run_story_walk.ps1 -Mode act3 -Long | Out-File -Encoding utf8 <S>\w203\act3.txt`(폴더는 먼저 `New-Item`) → 손 여섯의 `walkchap` 12~17장 · `walkvia` · `bandact,<손>,3` 두 줄 · `bandfinal` 줄만 메인에게.
  - ⓗ `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-story120d\tools\play-story-ch1.ps1 -Day 250 -NoPlay` · 같은 스크립트 `-Day 310 -NoPlay` · `-Day 249 -NoPlay` → 셋 모두 `STORY SAVE OK`, 250 · 310은 `STORY SAVE ACTSHOP hand=always posted_first=250` · `hand=fail posted_first=310`. 줄을 그대로 메인에게.
  - ⓘ `... wait_turn.ps1 -Name story203 -Release`.
- **확인**: 확인 한 줄에 `-Long`을 더해 한 번(PARTIAL이면 같은 명령) → **기대 요약**: `CHECK: OK` · tests 510 ALL PASS(T486은 C2) · storygold 42 · 100 · 500 same · storylong OK · UI 210 · 오류 줄 0 · DIFF는 작업 0 ⑤의 장뿐(받음) · `INFO T424 gemma recurring_opponent 판 1/4` · `INFO T441 증인 줄 — 장마다 …/3/4` · `INFO T520 의뢰 트리의 끌어내기 판`이 하나 늚 · `INFO T545 ② 찬 판`에 `posted_nino.tres` · `INFO T404` 둘인 열쇠 바탕과 같음 · `pagestat,…` 줄(평균 2.000 이하 — 보고서에). `storylong` 로그를 메인이 W에 쓴다. `git diff --stat <B> -- scripts/ data/opponents/ data/days/` → 빈다. 커밋 C1(골든 넷 포함).

**W — 걷기**(메인, C1 확인의 `-Long` `storylong` 로그와 ⓖ에서 줄 읽기만 — 다시 돌리지 않는다):

| 줄 | 판정 |
|---|---|
| `walkchap` · `walkvia`의 손마다 12장(`posted`) 첫날 · 끝 · 끝난 날 | 기대 always · half · halfb · declinekey 250 · `gates`, fail · failhurt 310 · `latest`. 늘 해냄 · 반반이 늦어도로 열면 위험 R1 |
| `bandact,<손>,3,…`의 첫 줄 | 손 여섯 모두 `OK`(목표 2 — always 240~258 · half · halfb 240~290 · declinekey 240~270 · fail · failhurt 240~310). 끝 줄 · `bandfinal`은 EARLY(무시 — 3219) |
| `bandact,<손>,1` · `,2` · `ending=` · `ch5=` · `ch11=` · 1~11장 첫날 · `walkknot` | 202 앞과 같음 |
| `walkcameo`(12장 끝) | 손의 10장 끝 표시대로 W1 ~ W4 가운데 하나 이하(빈 짝은 0줄) |
| `walk,<손>,<12장 첫날>`의 목록 | `posted_nino`가 서고 같은 날 꼬리 판에 `opponent_19`가 없음(없다 — 19의 되풀이 판은 꼬리 밖) |
| `walkratio2,<손>,241-270` · `walkgap2` | 늘 해냄 · 반반 · 반반b 3 → 4/90(열쇠 하나), 열쇠 거절은 그대로일 수 있음, 못 해냄 · 다친 손 그대로(12장 310). 보고만 — 남은 몫은 208 · 208c |
| ⓖ `act3`(실제 12장 + 시험용 13~17장) | 손 여섯의 `bandact` 막 3 두 줄 · `bandfinal`이 OK(3228의 표와 견줌). 하나라도 LATE · EARLY면 보고서 · BACKLOG 203-3(이 계획은 `ACT3_GATES`를 고치지 않는다 — 3228 임시, 207부터의 장 계획이 다시 봄) |

### C2 — 봇 띠 · 사다리 · T486 · UI 장 셋(구현자 C + verifier + 구현자 D)

| # | 누가 | 파일 | 할 일 |
|---|---|---|---|
| ① | 구현자 C(새로) | `tests/verify.ps1` | 3258 — 단계 셋을 `$extra` 표 안 445행 뒤에(주석 한 줄 포함), 출력 거름 한 줄을 671행 뒤에. 다른 줄 0 |
| ② | verifier | — | `Set-Location C:\godot\bravi-story120d; powershell -ExecutionPolicy Bypass -File C:\godot\bravi-story120d\tests\check.ps1 -Turn story203 -Bots posted12,posted12t3,posted12naive -Budget 300 -LogDir <S>\bots203`(check가 차례를 스스로 받고 놓는다 — `verify.ps1`을 바로 부르지 않는다). 봇 줄(`stat,` · `score,` · `habit,` · `dist,`)은 로그 폴더의 파일에서 골라 메인에게. 메인이 3258의 띠와 견준다. ③의 다시 돌리기도 이 명령 그대로(`-Bots posted12,posted12naive`) |
| ③ | 구현자 C(사다리를 밟을 때만 — 같은 호출 또는 새로) | `data/commissions/story/posted_nino.tres` · `tests/swap_tests.gd` · `tests/score_script_tests.gd` | 3258 사다리 한 걸음(`count`만 — 사연의 수 낱말 · `PLANNED_SWAPS`의 `count` · T490 두 줄). ②의 다시 돌리기. 띠 밖이면 값을 두고 BACKLOG 203-2로 |
| ④ | 구현자 D(새로 — ③ 뒤의 값 · C1 diff 요약을 넘긴다) | `tests/chapter_tests.gd` · `tests/impact.psd1`(작업 0 ⑥의 조각) | T486(3261) — 목록의 T479 줄 뒤에 한 줄 `{"id": "T486", "name": "12장 데이터(3막 1장): 장의 칸 · 문 칸 · 갈래 둘 · 끝 글 셋 · 증인 줄 넷 · 글의 한도 · 이야기 칸 · 열쇠 의뢰(끌어내기 × 젬마, gemma_met) · 사연의 귀띔과 끌어내기 말 · 새 얼굴 문 · 조합", "fn": t486_chapter_twelve_data}`, 함수는 T479 함수 뒤, 상수 `POSTED_CHAPTER_ID` · `POSTED_KEY_PATH` · `POSTED_COMMISSION_PATH` · `POSTED_COUNT`(③ 뒤의 값) 등은 `UNENDED_*` 뒤 |
| ⑤ | 구현자 D(같은 호출) | `tests/ui_shots.gd` · `tests/run_ui_shots.ps1` · `tests/impact.psd1` | 새 장 셋(아래) — 장 목록(220행 뒤)에 주석 "# 계획 203 C2: 실제 12장(posted) — 3막 첫 장(결정 3261)."과 한 줄, 11장 열 뒤에 12장 열(`CH12_ID := "posted"` · `CH12_KEY_ID := &"posted_nino"` · `CH12_FIRST_DAY := 250` · `CH12_OPEN_DONE := CH11_OPEN_DONE + 1 + 12` · `_ch12_prior_flags()` · `_ch12_day(day_number, opened, score := -1)` · `_counter_ch12_key` · `_closing_ch12_open` · `_closing_ch12_kept` — 11장 열(3163~3225)을 이름만 바꿔, 캐시 변수 `_ch12_scheds`는 `_ch11_scheds`(2596행) 옆), storyfit 접두(3420행)에 `or shot.begins_with("closing-ch12-")`, `run_ui_shots.ps1` 105행 `$count = 210` → `213`, `impact.psd1`의 12장 파일 · 이야기 · 의뢰에 세 장 이름(작업 0 ⑥이 0줄이면 0) |

- **새 장 셋**: `_ch12_prior_flags()` = `_ch11_prior_flags()` + `StoryLine.open_flag(CH11_ID, CH11_FIRST_DAY, "inked")` + `StoryLine.done_flag(CH11_ID, CH11_FIRST_DAY, "kept", CH11_OPEN_DONE + 1)` + `"story.end.unended.kept"` + `StoryLine.interlude_flag(2)`(사슬에 이미 있으면 더하지 않음). `_ch12_day`는 열렸으면 `StoryLine.open_flag(CH12_ID, day_number, "fallen")`.
  - `counter-ch12-key`(250일차 카운터 — 꼬리표 " · 이야기 3막 1장", 갈래 `fallen`의 둘째 문단 · 의뢰인 니노)
  - `closing-ch12-open`(249일차 폐점 — 머리 "이야기 — 3막 1장 「날짜가 붙은 칙령」", 열림 글. `story_opened`가 `posted`가 아니면 push_error — 11장의 꼴)
  - `closing-ch12-kept`(250일차 해낸 끝 — 끝 글 + 증인 줄 W1 하나. `story_ended`가 비면 push_error)
- **확인**: 확인 한 줄 한 번 → **기대 요약**: `CHECK: OK` · tests 511 ALL PASS(+T486) · storygold 42 · 100 · 500 same · UI 213 · 오류 줄 0 · NEW 셋 · 기존 장 DIFF 0(C1에서 받음).
- **눈 판정**(새 `sonnet` — check의 UI 출력 폴더에서 새 장 셋): (가) `counter-ch12-key`의 꼬리표가 "이야기 3막 1장"이고 사연(한 문단 + 갈래 문단)이 말풍선에서 잘리지 않고 쪽 넘김이 셋 안 (나) `closing-ch12-open`의 머리가 "3막 1장 「날짜가 붙은 칙령」"이고 열림 글이 잘리지 않음 (다) `closing-ch12-kept`에 끝 글과 토마소의 증인 줄 하나가 서고 겹치지 않음. 판정 줄만.
- 봇 띠 표(단계 · 단 · 100점 판 · 평균 초 · 시간 초과 · 진 판 · 버릇 반응 · 받아냄 · 사다리 걸음)를 C3 보고서에. 커밋 C2.

### C3 — 문서(메인)

- `docs/DECISIONS.md` 3254~3261 한 줄씩(실행 줄: W의 손마다 12장 첫날 · `walkvia` · `bandact` 막 3 첫 줄, ⓖ `act3`의 막 3 두 줄 · `bandfinal`, ⓗ 저장 줄 셋, 봇 띠 · 사다리 걸음, 증인 줄 실제 수, `CROSSOVER` 줄 유무, 골든 바뀐 날 범위, `pagestat`).
- `docs/rules/commissions.md` 112행(장의 손님 단락 — 11장 구절 뒤)에 "실제 일정에 3막 1장(12장, 계획 203, 결정 3254~3261 — `data/story/chapter_12.tres` 「날짜가 붙은 칙령」, id `posted`, `act = 3`, 열쇠는 필경사 니노의 끌어내기(받아낼 수 N · 끝 부위 어디든) × 젬마(광장 — 첫 얼굴, 표시 `gemma_met`), 곁 없음, 문 20 · 12 · 250 · 22 · 310 · 매듭 0, 갈래 `fallen`(11장 `kept`) → `base`, 증인 줄은 토마소 넷(10장 끝 표시로 갈림), 12장 뒤 소식은 207)", 114행 2807 예외의 보기에 "열쇠 `posted_nino`의 `gemma_met`(계획 203)", 37행 끌어내기 진짜 판 목록 끝에 "203이 12장 열쇠 `story/posted_nino`(19 젬마 1단 — 붙어 있음, N, 끝 부위 어디든, 한 문단 사연이라 T520 ③ · T545 ⑤ · T526 ③을 그 문단에서 봄 — 3076의 꼴, 봇 `posted12` · `posted12t3` · `posted12naive` — `-Bots`로만)".
- `docs/story/characters.md`: `## gemma` 겉 · 장점 · S2 → 〔판〕(열쇠 사연 · 열림 글), S0 → 〔판〕(열림 글의 외가 — "어머니의 옛 동무에게 배운 칼"은 〔노트만 → 207〕로 그 구절만 남김), S1 〔비침〕 → 〔판〕(열림 글 "그날을 기다려" — 3249), 놀라움의 복선 "203이 세움"을 `posted_nino` 사연으로, 나오는 판에 `chapter_12` · `posted_nino`. `## nino` S3의 12장 → 〔판〕(17장 증인 줄 구절은 〔노트만 → 220〕 그대로), 나오는 판. `## tomaso` S3 → 〔판〕(증인 줄 넷), 나오는 판. 수는 C2 check의 `INFO T424`.
- `docs/story/characters-audit.md`: gemma · nino · tomaso 줄, 138행 "203 — 끝"(칸 여섯 가운데 S0의 한 구절은 207로).
- `docs/BACKLOG.md`: 202-5 닫음(붙는 손의 수로 N을 골랐다 — 봇 띠), 202-1에 "203이 T424 gemma를 1/4로(열쇠가 상대 판으로 섬)", 새 줄 203-1(12장 뒤 소식 → 207: 10장 끝의 빈 짝 둘 · 젬마 S0의 옛 동무), 203-2(봇 띠 밖이면 — 없으면 안 만듦), 203-3(`act3` 걷기에서 막 3 줄이 OK가 아니면 — 없으면 안 만듦), 203-4(받기 `NNNa`가 첫 자세 표의 젬마 줄을 채운 뒤 `posted12` 봇 띠를 다시 잰다), 203-5(열쇠 사연 한 문단 약 213자 — 110자 권고 밖, `pagestat`).
- `docs/plans/124-act3-roadmap.md` 301행 203 줄에 "**(끝 2026-12-29 — 3254~3261: 열쇠 니노 · 끌어내기 N × 젬마 1단 · `gemma_met` · 갈래 `fallen` → `base` · 증인 줄 토마소 넷 · 12장 뒤 소식은 207 · 저장 249 · 250 · 310 · 판 S-L-7)**" 한 구절.
- `docs/HANDOFF_BOARDS.md`: 아래 "판 S-L-7의 글"을 새 절로(202의 "판 S-L-7 ③의 덧물음" 절 바로 앞).
- `docs/PROGRESS.md` 끝 · 보고서 `docs/reports/203-chapter12-posted.md`(check 요약 · 골든 날 견줌 · W 표 · ⓖ · ⓗ · 봇 띠 표 · UI 눈 판정 · `pagestat` · 알림 ①~④ · "알릴 파일" · "넘기는 것").
- `CLAUDE.md` 9장 진행 중 ① 줄에 "203(3막 1장 — 12장 `posted`, 젬마 첫 얼굴 · 끌어내기) 끝, 다음은 204 · 곁 202b".
- **번호가 바뀌는 커밋 앞**: 확인 한 줄에 `-Full -Long`(verifier)을 OK까지(PARTIAL이면 같은 명령을 다시 — 여러 부름) → **기대 요약**: `CHECK: OK` · tests 511 ALL PASS · smoke · counter · storygold 42 · 100 · 500 · storylong · opponent · pattern · UI 213, 실패 0. 그 뒤 `docs/HANDOFF.md` 1번 "다음은 204" 커밋, 멈춰 `/clear`를 청한다(CLAUDE.md 11장).

## 판 S-L-7의 글(C3이 `docs/HANDOFF_BOARDS.md`에 옮김)

> ### 판 S-L-7 — 3막 첫 재미 판(계획 203, 2026-12-29 — 사용자가 직접 치르는 판. **막지 않는다** — 204는 답을 기다리지 않고, 답은 그때의 다음 계획이 받는다)
>
> - **저장**(`powershell -ExecutionPolicy Bypass -File tools\play-story-ch1.ps1 -Day N` — 셋 모두 `STORY SAVE OK`, 사는 손의 걷기 그대로 돈 · 산 물건까지. 작업 폴더 `C:\godot\bravi-story120d`에서):
>   - **S1** `-Day 250`(늘 해냄 · 12장 첫날 아침 · 11장 해냄 — 둘째 문단 "떨어진 칼" · 젬마 1단) 앞 셋: `posted_nino`(19 젬마 1단 — 끌어내기) · <W의 `walk,always,250` 목록 — 메인이 채움>.
>   - **S2** `-Day 310`(못 해냄 · 늦어도로 연 12장 · 11장 못 해냄 — 둘째 문단 "떨어지지 않았지요" · 젬마 3단 — 겹찌르기) 앞 셋: <메인이 채움>.
>   - **S3** `-Day 249`(열쇠 거절 손 · 11장 거절 — 그날 폐점에 12장이 열리고 막의 곡, 250일차에 둘째 문단 "떨어지지 않았지요").
>   - **연습 화면**: 젬마 1 · 4 · 5단과 되풀이 판 `milliner_sleeve` 한 번(202 덧물음).
> - **물음**(로드맵 124 243행의 ①~⑤ + ⑥):
>   - ① 3막이 "칙령의 날을 향한다"로 읽히는가 — 2막 막간 30일(221~249)이 길었나(S1 · S3 — 249 폐점의 열림 글과 막의 곡, 250 카운터).
>   - ② 11장의 끝에서 12장 둘째 문단이 다르게 읽히는가(S1 "그걸 보고도 여기로" / S2 · S3 "끝을 내 줄 거라 믿는대요").
>   - ③ 젬마의 예비 동작 · 버릇이 관찰로 풀리는가 — 끌어내기가 박자 맞추기가 되지 않는가(원칙 4). 202의 덧물음 (가)~(아)가 붙는다(아래 "판 S-L-7 ③의 덧물음" 절).
>   - ④ 끌어내기 열쇠의 손맛 — 붙어서 두 번 버티는 동안 할 일이 있었나, 받아낸 뒤 한 줄로 닫는 것이 "끝 대신 대답"으로 느껴졌나, 받아낼 수 N이 많은가(봇 수: 보고서 203의 봇 띠 표).
>   - ⑤ 같은 꼴 조건의 되풀이 — 이 판이 `bet_head`(굴리엘모 밀치기) · `bruno_yard_*`(람베르토)의 끌어내기와 같은 판으로 느껴지는가.
>   - ⑥ 토마소의 증인 줄이 10장의 끝(예외 한 줄 — 지우지 않음 / 점 / 괄호)을 떠올리게 하는가, 빌린 몸(세라피나)의 젬마가 다른 사람으로 읽혔는가(202 (사)와 합침).
> - **답의 갈래**: ① "길다" → 12장 `min_day` 250 → 240(3207 — ㉨ ㉩의 끝 판 246 · 248이 3막 날에 서므로 계획 하나) / ② "안 갈린다" → 갈래 글만(작은 고침) / ③ → 202 덧물음 절의 갈래 그대로(3242 대체 ① · ②) / ④ "많다" → N 2 → 1(작은 고침 — 사연의 수 낱말 · `PLANNED_SWAPS` · T490 · T486 상수), "할 일이 없다" → BACKLOG 202-5와 3242 대체를 함께 본다(계획) / ⑤ "같다" → 207 이후 장의 열쇠 종류를 고를 때 근거로 / ⑥ "몸이 안 갈린다" → 202b를 204 앞에.
> - **짧은 길**(40분 안): S1 → S3 → S2 순으로 ① ② ④, 그리고 **③은 연습 화면의 젬마 1단 한두 번(5~10분)**(새 상대의 관찰 확인 자리는 짧은 길에서도 빠지지 않는다 — 원칙 4). 나머지는 이어 치를 때.
> - **곁 물음의 자리**: 201 "판 S-L-7의 곁 물음"(새 이름 · 이레네의 옛 판) · 202 "판 S-L-7 ③의 덧물음".

## 완료 기준

- 목표와 범위 1~9가 모두 확인됨: 끝의 `check.ps1 -Full -Long` `CHECK: OK`(tests 511 ALL PASS · 걷기 골든 넷 SAME · OLD14 SAME · UI 213 · 기존 장 DIFF 0), W 표의 판정이 모두 맞음(손 여섯 12장 첫날 · `walkvia` · `bandact` 막 3 첫 줄 여섯 모두 `OK` · 1 · 2막 줄과 1~11장 그대로), ⓕ `golden_day_diff -MinDay 249 -SkipFrame`의 249일차 앞 다름 0, ⓗ 저장 줄 셋, C2 봇 띠가 맞거나 사다리 · BACKLOG 203-2로 넘김, `git diff --stat <B> -- scripts/ data/opponents/ data/days/`가 빈다, 판 S-L-7의 절이 `docs/HANDOFF_BOARDS.md`에 섰다.

## 위험

- **R1 — 12장이 늦어도로 열림**: 문 칸은 3228이 시험용 12장으로 고른 값이고 실제 장도 같은 칸이다(해낸 수 12는 11장 끝 뒤 30일 안에 찬다). 늘 해냄 · 반반이 310으로 열면 문 칸을 고치지 말고 멈춰 메인이 본다(3228 — 해낸 수 10 · 8의 고르는 규칙 ③을 이 장에 쓸지).
- **R2 — 끌어내기 × 젬마 1단의 봇 띠**: 붙는 읽는 손(`gemclose`)이 40판에 27~29판을 지고 버릇 반응 판당 받아낸 것이 약 1.0이다(BACKLOG 202-5) — N 2에서 (가)가 떨어질 수 있다. 사다리 한 걸음(N 1) 뒤에도 밖이면 값을 두고 판 S-L-7 ④로(봇은 사람이 아니다 — 끌어내기 진짜 판의 관례 5110). 모르는 손이 해내면(나) 끌어내기가 이름뿐이라는 뜻이니 보고서 · S-L-7 ⑤.
- **R3 — 글자 수**: 열쇠 + `base` 약 272자(여유 8). 작업 0 ⑦이 먼저 세고, 넘치면 "글의 초안"의 줄일 차례대로.
- **R4 — 249일차 앞에 새는 판**: 새 이야기는 장 이야기라 12장 전에는 서지 않고 소식은 0이다. 249 앞에서 골든이 frame 칸 밖으로 다르면 일정 자리(3255)나 `milliner_sleeve`의 칸(일정 밖이어야 함)을 의심한다.
- **R5 — 저장 도구의 `declinekey`**: `SHOP_SAVE_HANDS`의 손은 지금까지 always · half · fail뿐이었다. 249가 걷지 못하거나 그 손의 12장 첫날이 250이 아니면 S3을 빼고(`SAVE_DAYS` · `SHOP_SAVE_HANDS` · `ValidateSet`에서 249를 지움) 보고한다 — 판 S-L-7의 ②는 S2로 본다.
- **R6 — 닫힌 목록 밖의 단언**: 실제 일정의 장이 막 2까지라는 전제(작업 0 ③의 `act` Grep)가 목록 밖에서 떨어지면 구현자는 고치지 말고 보고한다. 메인이 그 줄만 고치고 결정 줄에 적는다.
- **R7 — 11장 뒤 상태의 UI 장**: 진행 줄이 12장을 가리켜 `closing-ch11-kept` · `closing-interlude2-kept` 등이 DIFF가 된다 — 작업 0 ⑤의 장 이름만 받는다. 목록 밖의 DIFF는 멈추고 본다.
- **R8 — `act3` 걷기의 k = 1**: T482가 실제 3막 장 수를 이미 센다(시험용 13~17장). ⓖ에서 막 3 줄이 OK가 아니면 이 계획은 `ACT3_GATES`를 고치지 않고 BACKLOG 203-3(3228 임시).
- **R9 — 테스트 셋의 파일 이름 예외**(3254): 규칙 갈래가 T520 · T545 · T526을 따로 고쳤으면 합칠 때 손으로 맞춘다(알릴 파일).

## 알릴 파일 — 규칙 갈래 · 손맛 갈래 · 곁 세션 · 받기

규칙 갈래(작업 폴더 `bravi-r02b`)가 이 가지를 받을 때(또는 이 가지가 공용을 받을 때) 부딪칠 곳. C3 보고서와 HANDOFF에 이 목록을 적는다.

- **규칙 갈래의 테스트**: `tests/provoke_tests.gd`(T520 ③ · T545 ⑤ — `posted_nino`만 첫 문단에서, T520 ④ 의뢰 트리 268), `tests/swap_tests.gd`(`PLANNED_SWAPS` · `R08F_SWAPPED` 22 · T526 ③ — `posted_nino`만 첫 문단에서), `tests/score_script_tests.gd`(T490 두 줄 · `ROW_COUNT` 438 — 합칠 때 수를 더한다), 의뢰 트리의 수 268(`sequence_tests.gd` · `timed_tests.gd` 등 작업 0 ③의 자리), `tests/verify.ps1`(`$extra`의 봇 셋 · 거름 한 줄).
- **걷기 · 찍기 도구(도구 갈래)**: `tests/story_walk.gd`(`_act2_last_chapter` · `_target_chapter` — 3260), `tests/long_frame_tests.gd`(181 · 240 · T418 · T480), `tests/ui_shots.gd`(12장 열 · `_closing_interlude2_kept` 단언), `tests/run_ui_shots.ps1`(`$count` 213), `tests/story_save.gd` · `tools/play-story-ch1.ps1`(저장 날 셋).
- **골든**: `tests/golden/story_walk_500.txt`(249일차부터) · `story_walk_100.txt`(frame 칸 — 장 상태 열이 열두 칸), UI 장(11장 뒤 상태의 DIFF · 새 셋).
- **데이터**: `data/day_schedule.tres`(장 · 이야기 · 1행 — 손으로 합침), `data/commissions/variants/milliner_sleeve.tres`(`requires_flags`).
- **표**: `tests/story_tables.gd`(`NEW_FACES` 아홉 · `CROSSOVER`), `tests/story_tests.gd`(T407 표), `tests/story_screen_tests.gd`(T523), `tests/counter_art_tests.gd` · `stage_tests.gd` · `audio_tests.gd` · `second_opponent_tests.gd`, `tests/chapter_tests.gd`(T486), `tests/impact.psd1`.
- **조합 · 종류**: (끌어내기, −, 19)가 이제 하나. 덤 주문 · 시간 창 · 덧조건 0 — 규칙 갈래의 짝 표와 부딪히지 않는다.
- **손맛 갈래 · 받기 `NNNa`**: `data/opponents/opponent_19.tres`는 고치지 않았다. 받기가 첫 자세 표의 젬마 줄을 채우거나 3242 대체 ① · ②를 고르면 `posted12` 봇 띠를 다시 잰다(BACKLOG 203-4). 휩쓸기 · 패리 · 받아넘김의 덤 · 엉킴 판정이나 `read` · `-Provoke` 봇을 바꾸면 이 띠가 바뀐다.
- **곁 세션(그림)**: 202b(젬마 제 몸) — 젬마가 실제 일정에 처음 서는 날은 늘 해냄 250일차. 니노의 의뢰인 그림은 있는 `nino.png` 그대로.

## 합친 수

| 수 | 앞(202 끝) | 뒤(203 끝) |
|---|---|---|
| tests | 510 | **511**(T486) |
| `ROW_COUNT` | 436 | **438** |
| 의뢰 트리 | 267 | **268** |
| 상대 | 19 | 19 |
| UI | 210 | **213** |
| 장 | 11 | **12** |
| `ONE_OFFS` | 54 | 54 |
| 일정 `load_steps` | 454 | **456** |
| `R08F_SWAPPED` | 21 | **22** |
| `NEW_FACES` | 8 | **9** |
| `SAVE_DAYS` | n(작업 0 ③이 셈) | **n + 3**(249 · 250 · 310) |
| 노트 머리 | 56 | 56 |
| 이벤트 골든 | 76줄 | 76줄(돌리지 않음) |
| 다음 결정 · 테스트 | 3254 · T486 | **3262 · T487** |

## 넘기는 것

- **204**(3막 꼬리 · S3 ㄱ): 12장이 쓴 날 249(열림) · 250(늘 해냄 열쇠) · 310(늦어도). `tail_e*`는 250일차부터 12장 열쇠와 같은 날에 선다 — 머리 판 자리는 장 열쇠가 먼저.
- **207**(13장): 12장 뒤 소식(3256 — 10장 끝의 빈 짝 둘 · 젬마 S0의 옛 동무), 12장 끝 카드의 다음 장 진행 줄.
- **208 · 208c**: 창 241-270의 남은 몫(늘 해냄 4/90 안팎 → 18/90).
- **211**(14장): 젬마 3단(302일차). 그녀의 도전장은 12장 끝 글에서 떼지 않은 채다(해냄 — 끝 칸에 날짜 / 못 해냄 — 이 가게 이름).
- **213**(㉬): 놀라움의 복선 "숨기지 않고 붙였으니 거둘 때도 그러겠대요"(`posted_nino` 사연).
- **222**: `milliner_sleeve`의 꼬리 자리(문 `gemma_met`).
- **받기 `NNNa`**: BACKLOG 203-4.
- **곁 202b**: 젬마의 제 몸.

## 검토자에게

판정 · 규칙 · 조건 · 일정이 걸리니 둘 다. **design**은 3254(끌어내기의 뜻 · N 2 · 끝 부위 어디든 · 곁 없음)·3255(갈래 둘의 글이 11장만 말함 · 증인 줄 넷의 짝과 빈 짝 둘)·3256(12장 뒤 소식을 207로 — 로드맵 301행과 다름)·"글의 초안"(사연만으로 조건 전부 5297 · 귀띔 첫 문단 · 노트 칸 여섯의 자리 · 울타리 3209)·판 S-L-7의 글. **tech**는 3254의 테스트 예외 셋(3076의 꼴인가)·3257(`_face_errors` 장 갈래)·3258(봇 인자 · `$extra` 자리 · 띠 · 사다리)·3259(`declinekey` 저장 · R5)·3260(`_target_chapter` · 2막 막간 카드 단언)·작업 0 ③의 닫힌 목록 · C1 TURN 묶음의 차례 · 기대 요약 줄.

