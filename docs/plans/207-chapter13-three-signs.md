# 계획 207 — 3막 2장 「세 간판」(13장 `signs` — 열쇠 인쇄공 모데스토의 관중 앞에서 × 키멘티 첫 얼굴 · 곁 빈첸차 × 세라피나 · 12장 뒤 소식 넷 · `NEW_FACES` 20 · 저장 날 셋)

- 계획 번호: 207 · 버전 **v1.1** · 2026-12-29
- 고침 v1 → v1.1(메인, 1회차 design APPROVE · tech REVISE T1): T1 — C1b의 `long_frame_tests.gd` 항목에 T421 ④ 기대 목록(489행)의 표시 셋을 더하고, 작업 0 ③의 낱말을 새 소식의 requires · excluded에 든 장 끝 표시로 바꿈. 비차단 — C1 기대 요약에 `INFO T542` 줄을 보고서에 적기(tech), 218에 넘기는 것에 해낸 끝과 못 해낸 끝의 차이(design).
- 개발 단계: 6단계 뒤의 메인 스토리 묶음(진행 중 ①, 3막 뼈대 — 로드맵 `docs/plans/124-act3-roadmap.md` 305행). 새 단계가 아니다. 그림 0장(키멘티는 빌린 몸 로렌초 그대로, 빈첸차 · 모데스토 의뢰인 그림은 이 가지에 없어 `NO_PORTRAIT` — 곁 207b · 받기). 메인이 대신 고르는 묶음이라 고름은 결정 번호로 적는다.
- 작업 나무: `C:\godot\bravi-story120d`(가지 `story-130`). 모든 경로는 그 나무 아래. **`C:\godot\bravi`의 파일은 읽지도 고치지도 않는다.** 공용 main에만 있는 기능(R12 · R13 — 첫 피의 첫 닿음 · 뜻 · 문밖 줄 등)에 기대지 않는다 — 이 계획이 쓰는 조건 종류(관중 앞에서 · 첫 피 · 덧조건 금지)는 모두 이 가지에 있다(3210).
- 번호: 결정 **3299~3306**(실행 줄은 3307부터), 테스트 **T653**(13장 데이터 — `tests/chapter_tests.gd`). 작업 0 ②가 다시 Grep하고 겹치면 다음 빈 번호. 곁 세션의 띠(8200~8399 · T850~T899)는 쓰지 않는다.
- `scripts/` **0줄**, `data/opponents/` 0줄, 판정 · 채점 · 평판 · 버릇 규칙 코드 0줄. 고치는 것은 데이터 · 테스트 · 도구 · 문서뿐.
- 믿는 바탕: 206 끝 `check -Full -Long` `CHECK: OK` 열쇠 k1-3195ba4(그 뒤 문서 커밋뿐). 합친 수: tests 517 · `ROW_COUNT` 458 · 의뢰 트리 280 · 상대 20 · UI 214 · 이벤트 골든 80 · 장 12 · `ONE_OFFS` 54 · `load_steps` 463 · `NEW_FACES` 9 · `SAVE_DAYS` 27 · 져 주기 판 12.
- 이 계획은 **203의 꼴을 그대로 본뜬다** — 실행 규칙(구현자에게 줄 것 · TURN 묶음의 차례 · 눈 판정 · 위험 R3~R7의 처리)은 `docs/plans/203-chapter12-posted.md`의 그 절을 가리키고, 여기에는 다른 것만 적는다.

## 알림(사용자 결정 아님 — 막지 않음, 보고서 4번에)

- **① 13장 `min_day`는 280**(로드맵 3207의 276과 다름 — 3300): 늘 해냄 손의 500일 골든에서 로렌초(`opponent_03` — `first_blood_usurer_s3`)가 277 · 278일차에 선다. 276이면 키멘티(로렌초의 빌린 몸)의 첫 얼굴 바로 다음 날에 같은 얼굴이 선다. 280은 279 · 281이 비어 있다. 206b가 들면 되돌릴 수 있다(장 칸 하나 · 표 셋).
- **② 키멘티의 첫 얼굴은 빌린 몸(로렌초)으로 선다**(보고서 206 4번 ②): 206b는 아직 없다. 207의 파일은 상대 그림을 가리키지 않아 206b가 언제 들어와도 고칠 것이 0이다(3303).
- **③ 이레네 S0은 12장 뒤 소식으로**(로드맵 3215의 "13장 뒤 소식 하나"와 다름 — 3302): 이 계획 뒤 13장이 데이터의 마지막 장이라 `StoryText.news_problems` ④가 13장 뒤 소식을 막는다(203 3256과 같은 까닭). 칙령 초안을 모으던 도시들과 키멘티의 S0을 한 소식에 묶었다.
- **④ 열쇠 사연은 한 문단 약 207자**(203-5와 같은 까닭 — 갈래 있는 장 열쇠는 한 문단, 관중 앞에서의 말 규칙 · 버릇 귀띔을 한 문단에). 3막 새 문단 110자 권고 밖이고 `pagestat` 줄을 보고서에 적는다. 12장 216자보다 짧다.
- **⑤ 곁의 덧조건은 시간 창이 아니라 "멀리로 물러섬 금지"**(3301): "물때 종 전에"가 빈첸차에게 더 맞지만 T573(`difficulty_path_tests.gd` `_days_of`)이 장의 곁 이야기(`tale.chapter != ""`)의 첫날을 셈하지 못해 "첫날을 못 찾음"으로 떨어진다 — 고치면 규칙 갈래의 테스트 코드다. BACKLOG 207-4로 규칙 · 도구 갈래에 제안.
- **⑥ 열쇠의 봇 판은 1 · 3단**(3304): 13장을 280일차에 여는 손은 키멘티 1단, 늦어도(338)로 여는 못 해냄 손은 3단(328일차부터).

## 근거

- **로드맵 124**: 305행(207 — `chapter_13` · 열쇠 관중 앞에서 × 20 · 곁 빈첸차 × 세라피나 · `NEW_FACES` 20 · 완료 기준은 203과 같음 · 곁 207b · 골든 알림), 87행(13장 `signs` · 「세 간판」 — 마지막 철의 끝 판 손님을 세 가게가 어떻게 받는지 · 20이 광장에 구경꾼을 모음 · 갈래 "12장 끝"), 102행 · 3207(문 20 · 12 · 276 · 22 · 338 · 매듭 0 — 값은 임시), 3208(갈래 있는 장 열쇠는 한 문단), 3210(조건의 몫 — 새 종류 · 덧조건 3할, 장 열쇠에 덤 없음), 3214(04 세라피나 늦은 단은 13장 곁 뒤 — 217), 3215(이레네 S0은 13장 뒤 소식 · 소식 장마다 2~4 · 증인 줄 끝마다 둘 이하), 3218(새 무대 0 — 있는 무대), 3219(500일 골든만 움직임 · `MIN_DONES` · T407 · T239 · T441 · T411 · `pagestat`), 222 · 391행(207b — 빈첸차 의뢰인 그림, 114b의 몸), 328행(새 상대는 처음 서는 장 바로 앞), 363행(BACKLOG 119-7 → 207 · 217).
- **결정 · 계획**: 203 전부(꼴 · 3254 한 문단 열쇠의 테스트 예외 · 3256 12장 뒤 소식은 207 · 3258 봇 사다리 · 3259 저장 날 · 3261 골든을 첫 check 앞에), 보고서 203(실제 결과 — 받아낼 수 1 · 띠 (가) 밖 · 계획과 다르게 한 것 2~4: T233 · `$scripts` 표 · `$storyShots` · storyfit 종류 표), 206 3285(키멘티 단 276 · 302 · 328 · 354 · 380), 3287(버릇 「한 바퀴 더」 — 머리 스침 2), 3288(`ines_crowd`), 3290(봇 `chicrowd` · `chiguild`의 인자), 3293(일정 · `NEW_FACES` · 문 자리는 207), 206 "넘기는 것" 413행(재주 고름 · S1 〔판〕 · `NEW_FACES` · 203-6 낱말 · **`ines_crowd`의 문은 13장 첫 얼굴 뒤에만**), "실행 중 고름" 13(머리 위의 칼과 큰 베기 — 판 S-L-7 ⑥ (가) 물음을 207 첫 얼굴 판에서도 받음).
- **보고서 206** 2절의 봇 표: `chicrowd` 1 · 4단 100점 36 · 33/60(받아넘김 1.00 · 머리 0.90 · 0.92 · 런지 0.85 · 0.90, 버릇 0.47 · 0.35), `chiguild` 1 · 4단 100점 36 · 33/60(맞받음 0.98 · 1.00 · 버릇 받아냄 0.67 · 0.57 · 받아넘김 1.00), 평균 43.5 · 48.5초 / 58.0 · 66.1초. **BACKLOG 206-4의 "진 판 24 · 27/60"은 1단 · 4단의 값이고 두 봇이 같다**(100점 36 + 진 판 24 = 60, 33 + 27 = 60 — 100점이 아닌 판이 모두 진 판). 지시문의 "`chicrowd` 진 판 24 · `chiguild` 27"은 이 짝을 읽은 것이라 작업 0 ⑨가 봇 로그에서 다시 본다.
- **인물 노트**(`docs/story/characters.md`): `## chimenti` 780~793(겉 〔노트만 → 207〕 — 모데스토에게 "이름은 크게, 판은 작게" · 장점이 곧 약점 〔노트만 → 207〕 — 구경꾼은 끝을 보러 온다 · S0 〔노트만 → 207〕 — 칙령 초안이 붙는 도시마다 한 철 먼저 떠남 · S1 〔비침〕 — 끝 판이 남은 도시만 돈다 · S2 〔노트만 → 207〕 — 항구 의뢰소가 끝까지를 지웠다는 말에 마지막 철을 이 도시로 · S3 첫 얼굴 207 / 16장 218 · 놀라움 218 — 복선 "이름은 크게, 판은 작게"는 207이 세움), `## modesto` 681~693(S3 〔노트만 → 207〕 — 마지막 끝 판 낱장을 미리 찍지 않고 판이 끝난 것을 본 뒤에야 활자를 짬 · 말씨 하오체), `## vincenza` 623~636(S3 〔노트만 → 207〕 — 의뢰인으로 처음 카운터에, 항구의 끝 판 손님 하나를 건너편에 보내지 않고 첫 피로 · 상대는 세라피나 · 말씨 반말 섞인 항구 말), `## serafina` 321~334(S3 〔노트만 → 207〕 — 빈첸차가 맡긴 판의 상대로 서서 건너편 간판의 첫 피를 칼로 보인다 · 버릇 "물러서면 파고든다"), `## irene` 638~651(S0 〔노트만 → 207〕 — 다른 도시들에서 칙령의 초안을 모았다), `## gemma` 771(S0의 "칼은 어머니의 옛 동무에게 배웠다" 〔노트만 → 207〕).
- **자리 표** `docs/story/characters-audit.md` 142행(207의 칸 여덟 — serafina · vincenza · modesto S3 · irene S0 · chimenti 겉 · 장점 · S0 · S2), 86 · 87행(gemma · chimenti), 141행(206 끝 — chimenti S1 〔판〕은 207이 덤으로).
- **BACKLOG**: 203-1(12장 뒤 소식 — 10장 끝의 빈 짝 둘 · 젬마 S0 옛 동무), 203-2(봇 띠 밖을 받는 꼴), 203-5(한 문단 열쇠의 길이), 203-6(Grep 낱말 `chapters.size() ==` · `chapter_of` · `schedule.chapters[`), 204-4(본뜬 파일 이름 · 새 플래그를 `tests/` 전체에서), 205-4(자리 표 칸 전부 대조), 206-1(첫 자세 줄은 받기), 206-2(읽는 손 32~33초), 206-3(빌린 몸 — 206b), 206-4(재주 고름 · 진 판), 206-6(`flourish,` 줄이 verify 출력에 안 보임 — 봇 로그에는 있음), 119-7(세라피나의 걸음 → 207 · 217).
- **규칙**: `docs/rules/commissions.md` 38행(`FLOURISH` — 칸 · 셈 · 판마다의 재주 `recipe` · `labels` · 위주 규칙 T551 "판만의 둘 이상 · 기본 셋은 합쳐 하나까지 · `per_kind` 1 · 모든 단에서 할 수 있음" · 말 규칙 T551 ④ "둘째 문단에 재주마다의 말 · 박수를 세 번 · 한 번까지, 그 판에 없는 머리 · 런지의 말은 쓰지 않음" · 짝 표 관중 앞에서는 덧조건 ✕), 41 · 44행(덧조건 금지 — 멀리로 물러섬 `kind = 1` · 25 · 사연 둘째 문단에 "물러서" · `R08E_FILES`에 한 줄), 51행(T573 — 시간 창은 길 표에 줄 · L 재기).
- **데이터에서 읽은 것**: `data/story/chapter_12.tres`(갈래 · 증인 줄 칸 · `act = 3`), `data/commissions/story/posted_nino.tres`(장 열쇠의 칸 차례 · grave · 55 · 25 · 평판 1/3/−1/1 · 흥정 0 · `sets_flags`), `data/trials/r09e_crowd_guild.tres`(`FlourishCondition`의 `recipe` · `labels` 칸 — 자세 칸 0 = 상대 제 값), `data/commissions/story/draft_oddone.tres` · `data/tales/draft_oddone.tres`(장 곁 — `chapter_wait_days 2` · `decline_returns 0` · 빈첸차의 말씨), `data/commissions/chains/widow_4.tres`(첫 피 + `ForbidCondition kind 1` · `load_steps 9`), `data/story/news/irene_binding.tres`(소식 칸), `data/day_schedule.tres`(1행 `load_steps=463` · 265 `s_ch12` · 275 `t_posted_nino` · 303 `n_irene_binding` · 470 tales · 472 chapters · 473 news 배열), `data/stages/`(alley · court · piazza뿐 — 부두 무대 0).
- **코드 · 테스트에서 읽은 것**: `scripts/story/story_text.gd` 330~364(`text_problems`), 368~433(`news_problems` — ④ 마지막 장 · 방 `next.min_day − min_day − 2` · 열쇠가 다시 오는 날 · ⑦ 같은 자리 배타), 281~310(`news_for` — 첫날 + `wait_days`, 장 일이 있는 날엔 안 섬, `needs_end` "done"은 거절도 받음), 33 · 35 · 39(소식 60자 · 끝 낱말 · 증인 줄 60자). `tests/flourish_tests.gd` 601~607(`R09I_RECIPES`) · 609(`KIND_WORDS` meet "맞받아" · habit "받아내" · parry "받아넘기" · head "머리" · lunge "뛰어들") · 657~667(`_tier_can`) · 670~720(`_check_recipe` — 701 · 702행 둘째 문단) · 759(`filled.size() == R09I_RECIPES.size()`) · 257~259(T541 ② ④는 recipe 빈 판만). `tests/habit_tests.gd` 595(`HINT_WORDS` 4 "물러" · 20 "한 바퀴") · 628~668(열쇠 한 문단 · 곁은 문단 둘). `tests/difficulty_path_tests.gd` 122~136(`_days_of` — 장 이야기를 세지 않음). `tests/overlay_tests.gd` 17 · 39(`R08E_FILES` · `widow_4` 줄). `tests/twentieth_opponent_tests.gd` 571(`ines_crowd`의 플래그가 비어야 함). `tests/chapter_tests.gd` 1794~1803(장 뒤 소식 넷의 단언 꼴) · 1826~(`POSTED_*`) · 2052 · 2053(**T486이 "3막의 마지막 장이 posted"를 단언 — 13장이 들면 떨어진다**) · 2077(`NEW_FACES` 단언 꼴). `tests/story_tables.gd` 217(`NEW_FACES`의 opponent_19 줄). `tests/counter_art_tests.gd` 85(`NO_PORTRAIT` — `modesto_playbill.tres` · `draft_oddone.tres`가 이미 든다). `tests/score_script_tests.gd` 19 · 525~530(`r09e_crowd_guild` 줄) · 999~1002(`widow_4` 줄) · 1036~1040(`posted_nino` 줄). `tests/swap_tests.gd` 17~42 · 113~122(T526은 차례 · 끌어내기만). `tests/story_screen_tests.gd` 699~721(`_news_flags`가 장 끝 표시를 넣음 · T411). `tests/long_frame_tests.gd` 656~685(T482 — 실제 3막 장 k, 시험용은 `ACT3_GATES`로만 본다). `tests/story_walk.gd` 892~899(`ACT3_GATES`). `tests/verify.ps1` 137(`$scripts`) · 432 · 433(`chicrowd` · `chiguild` 인자) · 456~458(`posted12*`) · 564 · 565(`r09iguild*`) · 685(거름). `tests/golden/story_walk_500.txt` 273~282행(늘 해냄 273~282일차의 판 — 277 · 278에 `opponent_03`).

## 목표와 범위

이번 작업으로 확인할 결과:

1. **실제 일정에 3막 2장이 선다**: `data/story/chapter_13.tres`(id `signs` · 「세 간판」 · `act = 3` · 문 20 / 12 / **280** / 22 / 338 · 매듭 0 · 곁 `signs_vincenza` 하나 · 다시 청함 없음 · 증인 줄 0). 화면의 이름 "3막 2장".
2. **손 여섯이 13장을 연다**: `walkchap`의 13장 첫날 — always · half · halfb · declinekey 280 안팎(`gates`), fail · failhurt 338 이하(`latest`이면 338). 1 · 2막 줄 · 1~12장 · `bandact` 막 3 첫 줄 · `walkknot`은 206 앞과 같다. `-Mode act3 -Long`(실제 12 · 13장 + 시험용 14~17장)에서 `bandact` 막 3 두 줄 · `bandfinal`이 OK.
3. **13장 사연이 12장의 끝으로 갈린다**: 갈래 `answered`(12장 `kept` — 젬마 도전장 끝 칸의 날짜) → `base`(`failed` · `declined` — 끝 칸이 빈 도전장).
4. **키멘티의 첫 얼굴이 관중 앞에서로 선다**: 열쇠 `signs_modesto`(인쇄공 모데스토 × 20 키멘티 1단 · 광장 · 재주 맞받아 찌름 · 받아넘김 · 「한 바퀴 더」 받아냄 · 박수 셋)를 맡아 정산하면 `chimenti_met`이 남고, `Tables.NEW_FACES`의 `opponent_20` 줄이 그것을 문으로 갖는다. `ines_crowd`(일정 밖)도 같은 문을 요구한다.
5. **세 간판의 곁이 선다**: `signs_vincenza`(항구 의뢰소 빈첸차 × 04 세라피나 · 골목 · 첫 피 + 멀리로 물러섬 금지), 13장 첫날 + 2.
6. **12장 뒤 소식 넷**: 이레네 S0 + 키멘티 S0 · 젬마 S0 옛 동무 · 10장 끝의 빈 짝 둘(203-1).
7. **봇 띠**: 열쇠 × 키멘티 1단 — 아는 손 100점 ≥ 30/60 · 재주마다 판당 박수 ≥ 0.5 · 평균 30~180초, 모르는 손 100점 ≤ 20/60, 3단은 보고만. 곁 × 세라피나 — 평균 30~120초 · 진 판 ≤ 20/60(3304).
8. **저장 날 셋**: `tools/play-story-ch1.ps1 -Day 279 · 280 · 338 -NoPlay` 모두 `STORY SAVE OK`(280 · 338은 `STORY SAVE ACTSHOP … signs_first=<날>`), 판 S-L-7 ⑧의 글이 `docs/HANDOFF_BOARDS.md`에.
9. **골든은 12장 뒤 첫 소식 날부터만 다르다**: `story_walk_500`은 `golden_day_diff -MinDay 258 -SkipFrame` OK(258 = 늘 해냄 12장 첫날 250 + 첫 소식 8), 100일 골든 셋 · OLD14 SAME(`story_walk_100`의 frame 칸은 장 상태 열이 열세 칸이라 다시 씀).
10. **자리 표 207 행의 칸 여덟이 모두 〔판〕**(아래 "자리 표 대조"), 덤으로 chimenti S1 〔비침〕 → 〔판〕 · gemma S0의 옛 동무 구절 〔판〕.
11. **장 밖은 그대로**: `scripts/` · `data/opponents/` · `data/days/` 0줄, 기존 의뢰는 `ines_crowd`의 문 한 칸뿐. 이벤트 골든은 상대 파일이 그대로라 돌리지 않는다.

**범위 밖**: 키멘티 · 빈첸차 · 모데스토의 그림(곁 206b · 207b · 받기 — 이 가지에 `modesto.png` 없음), 키멘티 · 세라피나의 판정 값과 첫 자세 표(받기 `NNNa` — 206-1), 세라피나 늦은 단(217), 13장 뒤 소식(211 — 14장이 서야 둘 수 있다), 16장의 키멘티(218), `ines_crowd`의 꼬리 자리(222), `T573`의 장 곁 날 셈(207-4), 판 S-L-7의 답.

## 설계 결정

### 3299. 13장 열쇠 = 인쇄공 모데스토 · 관중 앞에서(맞받아 찌름 · 받아넘김 · 한 바퀴 받아냄) × 20 키멘티(1단 — 첫 얼굴) · 광장(**메인이 대신 고름** — 로드맵 87행 · 노트 modesto S3 · chimenti 겉)

- **판의 뜻**: 마지막 철의 끝 판을 사러 온 키멘티가 광장에 구경꾼을 모으고 모데스토에게 "이름은 크게, 판은 작게" 찍은 마지막 끝 판 낱장을 맡긴다. 모데스토는 미리 찍지 않고 그 판을 이 가게에 맡겨, 끝을 보러 온 구경꾼 앞에서 끝 없이 끝나는 판을 보인 뒤에야 활자를 짠다. 관중 앞에서(박수 셋 뒤 유효타)가 "끝을 보러 온 구경꾼에게 끝 대신 칼의 읽기를 보이는 판"이 된다. 원칙 3(비살상) · 4(박수를 부르는 재주가 모두 키멘티의 예비를 읽는 손 — 돌림의 방향 · 버릇).
- **재주 묶음 고름 — {맞받아 찌름 · 받아넘김 · 「한 바퀴 더」 받아냄}**(`chiguild`의 꼴). 견줌:

| 묶음 | 봇(206) | 100점 1 · 4단 | 진 판 1 · 4단 | 평균 | 말 규칙 · 위주 규칙 | 뜻 |
|---|---|---|---|---|---|---|
| {받아넘김 · 머리 · 런지} — `recipe` 빔(기본 셋) | `chicrowd` | 36 · 33/60 | 24 · 27/60 | 43.5 · 48.5초 | T551 밖(빈 recipe — T541 ② ④). 사용자 2026-12-13 "퀘스트마다 그 퀘스트만의 재주 위주로"(R09i) 뒤 진짜 판은 모두 `recipe`를 채웠다(`R09I_RECIPES` 다섯) — 빈 판은 연습의 `r09e_crowd_ball`뿐 | 누구에게나 서는 재주 셋 — 키멘티만의 판이 아니다 |
| **{맞받아 찌름 · 받아넘김 · 한 바퀴 받아냄}** — `recipe` 참 | `chiguild` | 36 · 33/60 | 24 · 27/60 | 58.0 · 66.1초 | T551 ② 공통 1(받아넘김) · 그 판만 2 — 통과, ③ 모든 단에서 맞받음(`meet_after > 0`인 D) · 버릇 있음(206 T650 ⑧) | 셋이 모두 키멘티 읽기 — 내려오는 칼은 맞받아 끊고(D), 오르는 칼은 끝까지 보고 받아넘기고(U), 구경꾼이 청하는 한 바퀴를 끝까지 받아낸다(버릇) |

  - **까닭**: 100점 · 진 판이 같아 수로는 갈리지 않는다. 고른 묶음은 사용자 방향(판만의 재주 위주)을 지키고, 206 3283의 두 갈래(도는 방향)와 3287의 버릇을 그대로 박수로 만든다 — 첫 얼굴 판이 "키멘티를 어떻게 읽는가"를 가르친다. 머리 스침 둘은 버릇을 부르는 손이지 박수가 아니다(`recipe`에 없는 재주 — "박수 없음", 깎지 않음). 평균이 길다(58초) — 206-2(읽는 손 32~33초가 싱겁다)의 반대쪽이라 첫 얼굴 판으로는 낫다.
  - **12장(끌어내기)과 겹침**: 버릇을 받아내는 손이 12장 열쇠의 끌어내기와 같은 손이다. 박수 셋 가운데 하나뿐이고 부르는 법이 다르다(12장은 붙어 버팀, 13장은 얼굴을 두 번 스침 — 공격). 판 S-L-7 ⑤의 답("같다")이 오면 214/218이 근거로 쓴다. design 검토가 본다.
  - **버린 것**: 기본 셋(위), {맞받음 · 받아넘김 · 머리}(버릇이 박수에서 빠지면 3287의 "머리 → 버릇의 이음"이 판에 서지 않고 머리는 공통 재주라 위주 규칙상 공통 둘 — T551 ② 떨어짐).
- **`FlourishCondition` 칸**: `recipe = Dictionary[String, int]({"meet": 1, "parry": 1, "habit": 1})`(글의 차례 — 사연이 맞받아 · 받아넘기 · 받아내 차례로 말함) · `labels = Dictionary[String, String]({"habit": "한 바퀴 받아냄"})`(7자 — T551 ① 1~10자) · `claps_needed` · `per_kind` · `short_penalty`는 클래스 기본값(3 · 1 · 25 — `R09I_RECIPES` ⑤가 기본값을 단언) · `clap_part` 기본(−1).
- `data/commissions/story/signs_modesto.tres`(`posted_nino.tres`의 칸 차례, 조건 서브 자원은 `r09e_crowd_guild.tres`의 `FlourishCondition` 칸): `client_name = "인쇄공 모데스토"` · **`client_portrait` 없음**(이 가지에 `modesto.png`가 없다 — `modesto_playbill` · `leaflet_*`과 같음, `NO_PORTRAIT`) · `opponent_20` · `piazza` · `duel_music = &"mus_duel_grave"`(장 열쇠의 관례 — 열하나가 grave) · **자세 칸 줄 없음**(0 = 키멘티 제 값 9 — `chiguild`가 잰 값과 같게. 사다리 3304) · 보수 55 · 팁 25 · 평판 `{"accept": 1, "success": 3, "fail": -1, "win": 1}` · `haggle_min_stars = 0` · **`sets_flags = PackedStringArray("chimenti_met")`** · 나머지 플래그 · 짝 · 덤 · 덧조건 없음. `load_steps = 7`(ext 다섯 — commission · condition · flourish · opponent_20 · piazza, sub 하나).
- `data/tales/signs_modesto.tres`(`data/tales/posted_nino.tres`의 꼴): `id = &"signs_modesto"` · `from_day = 1` · `decline_returns = 2` · `decline_wait_days = 2` · `chapter = &"signs"` · `chapter_wait_days = 0`.
- **사연은 한 문단**(3208 · `story_text.gd` 360행). 그 문단에 버릇 귀띔("한 바퀴" — T349 ④)과 관중 앞에서의 말("구경" · "박수" · "박수를 세 번" · "한 번까지" · "맞받아" · "받아넘기" · "받아내")이 다 들고, **"머리" · "뛰어들"은 쓰지 않는다**(T551 ④ — 한 문단을 읽으면 사연 전체가 검사 대상. 키멘티의 U는 "오르는 칼", 버릇 트리거는 "얼굴"로 말한다 — `ines_crowd`의 "얼굴을 두 번 스치면"과 같음).
- **T551 ④ 한 파일 예외(3076 · 3254의 꼴)**: `tests/flourish_tests.gd` 702행을 `var second: String = paragraphs[1] if paragraphs.size() >= 2 else (paragraphs[0] if name == "signs_modesto.tres" else "")`로(그 위에 주석 한 줄 "갈래 있는 장 열쇠는 사연이 한 문단이다(story_text.gd 360행 · 계획 207 결정 3299 — 3076 · 3254의 꼴)"). `name`은 671행의 `c.resource_path.get_file()`. 두 문단 판은 한 줄도 다르게 돌지 않는다. T541 ④는 `recipe`가 찬 판을 건너뛰어(258 · 259행) 고칠 것 0.
- `R09I_RECIPES`(601~607행) 끝에 `"res://data/commissions/story/signs_modesto.tres": {"recipe": {"meet": 1, "parry": 1, "habit": 1}, "part": -1, "labels": {"habit": "한 바퀴 받아냄"}},  # 207(3299)` — ⑤의 `filled.size()`가 여섯.
- 단: 280일차의 키멘티는 1단(276~301). 늦어도 338은 3단(328~353 — 기본에 겹찌르기).
- 되돌리기: 쉽다(의뢰 · 이야기 한 벌 · 표 한 줄 · 테스트 예외 한 줄).

### 3300. 13장 데이터와 일정(**메인이 대신 고름**)

- `data/story/chapter_13.tres`(`chapter_12.tres`의 꼴, 증인 줄 없음): `id = &"signs"` · `title = "세 간판"` · `key_tale = &"signs_modesto"` · `side_tales = Array[StringName]([&"signs_vincenza"])` · `min_reputation = 20` · `min_done = 12` · **`min_day = 280`** · `gap_days = 22` · `latest_day = 338` · `min_knots = 0` · `requires_knots = []` · `requires_flags` 빔 · `retry_limit = 0` · `act = 3`. **`cameos` 줄 없음**(그래서 `story_cameo.gd` ext 없음). `load_steps = 5`(ext 둘 · sub 둘).
- **`min_day` 280의 까닭**(알림 ①): 500일 골든 늘 해냄 273~282일차 — 로렌초(`first_blood_usurer_s3`)가 277 · 278(7일 주기로 284 · 285 …). 276이면 다음 날 같은 몸. 280은 앞뒤 279 · 281에 03이 없다. 걷기 W가 손마다 확인한다(어긋나면 R2). 14장(시험용) 302 = 280 + 22 그대로, 12장 뒤 소식의 방 280 − 250 − 2 = 28. `ACT3_GATES`의 시험용 `ch13`(276)은 그대로(실제 13장이 서면 시험용 13장은 붙지 않는다 — 3227 · T482 ①).
- **갈래 둘**(첫 맞음 차례 — 3208): `answered`(`after_chapter = &"posted"` · `after_end = "kept"`) → `base`(입력 없음 — `failed` · `declined`). 12장 끝 글과 맞춘다: kept — 젬마가 도전장 끝 칸에 오늘 날짜를 적음 / failed — 도전장 곁에 이 가게 이름 / declined — 도전장이 그대로. 그래서 `base`는 "끝 칸이 빈 도전장"(failed · declined 둘 다 참).
- **증인 줄 0**: 자리 표 207 행의 칸 여덟에 증인 줄 자리가 없고, 3215 ⓑ의 몫은 이 장에 배정되지 않았다. T523에 `"signs": cameos.size() == 0`.
- 일정 `data/day_schedule.tres` — ext_resource 일곱 줄: `[ext_resource type="Resource" path="res://data/story/chapter_13.tres" id="s_ch13"]`를 265행 `s_ch12` 바로 뒤, `t_signs_modesto` · `t_signs_vincenza`(경로 `res://data/tales/signs_modesto.tres` · `signs_vincenza.tres`)를 275행 `t_posted_nino` 바로 뒤, 소식 넷(`n_chimenti_season` · `n_gemma_teacher` · `n_tomaso_dot` · `n_tomaso_bracket` — 3302)을 303행 `n_irene_binding` 바로 뒤. `chapters` 배열 끝에 `, ExtResource("s_ch13")`, `tales` 배열의 `ExtResource("t_posted_nino")` 바로 뒤에 `, ExtResource("t_signs_modesto"), ExtResource("t_signs_vincenza")`, `news` 배열의 `ExtResource("n_irene_binding")` 바로 뒤에 소식 넷(차례 그대로), 1행 `load_steps=463` → **`load_steps=470`**.
- 되돌리기: 쉽다(새 파일 · 일정 넷). 276으로 되돌리면 `REAL_GATES` · `MIN_DAYS` · 저장 날 · T653 상수를 함께.

### 3301. 곁 = 항구 의뢰소 빈첸차 × 04 세라피나 · 골목 · 첫 피 + 멀리로 물러섬 금지(**메인이 대신 고름** — 로드맵 87행 · 노트 vincenza · serafina S3 · BACKLOG 119-7)

- **판의 뜻**: 간판의 끝까지를 지운 빈첸차(㉥ · 10장 곁 "끝까지는 이제 안 받는다나")가 끝 판을 청하러 온 뱃사람을 건너편에 보내지 않고 이 가게에 첫 피로 맡긴다. 상대 쪽은 건너편 의뢰소를 샀고, 세라피나가 제 간판의 첫 피를 칼로 보이겠다며 직접 선다 — 세 간판이 같은 손님을 두고 갈린다. 덧조건은 부두의 셈("물러서는 칼은 칼로 안 쳐 준다" — 10장 곁 "먼저 칼을 대면 부두에선 겁쟁이 칼"의 결)이자 세라피나의 버릇 "물러서면 파고든다"와 맞물린다(물러서지 않으면 버릇을 덜 부른다). 3막 몫(3210 — 덧조건 3할)에 든다.
- **덧조건이 시간 창이 아닌 까닭**: 알림 ⑤ · BACKLOG 207-4.
- `data/commissions/story/signs_vincenza.tres`(`widow_4.tres`의 칸 차례에 장 곁의 칸 — 플래그 없음): `client_name = "항구 의뢰소 빈첸차"`(`건너편 의뢰소 세라피나`의 꼴) · **`client_portrait` 없음**(207b — `NO_PORTRAIT`) · `opponent_04` · `alley` · `duel_music` 없음(장 곁의 관례 — `draft_oddone`) · `opponent_posture_max = 7` · `opponent_recover_posture = 3`(사다리 3304) · 본 조건 `FirstBloodCondition` · 덧조건 `ForbidCondition` `kind = 1` · `penalty_per = 25` · 보수 50 · 팁 25 · 평판 `{"accept": 0, "success": 2, "fail": -1, "win": 1}` · `haggle_min_stars = 2` · 플래그 · 짝 · 덤 없음. `load_steps = 9`(ext 여섯 · sub 둘).
- `data/tales/signs_vincenza.tres`(`draft_oddone.tres`의 꼴): `id = &"signs_vincenza"` · `from_day = 1` · `decline_returns = 0` · `decline_wait_days = 0` · `chapter = &"signs"` · `chapter_wait_days = 2`.
- 사연 두 문단(곁은 장 열쇠가 아니라 둘 — `habit_tests` 662행). 첫 문단에 세라피나의 귀띔 "물러"(T349 ④) · "크게 휘두" 없음(`NO_COMMON_HINT`), 둘째 문단에 "물러서"(T523 ③) · 숫자 없음.
- `R08E_FILES`(`tests/overlay_tests.gd` 17행 표) 끝에 `"signs_vincenza": {"main": "first_blood", "mod": "forbid", "kind": 1},  # 207(3301)`.
- 같은 상대 · 같은 덧조건 종류 둘까지(T559 ⑥)와 조합(T404 — 둘까지)은 작업 0 ④가 센다.
- **버린 것**: 시간 창(위), 덧조건 없는 첫 피(14장 열쇠가 첫 피 — 같은 꼴이 26일 사이 둘), 대련(세라피나의 "첫 피를 칼로 보인다"와 안 맞음), 부두 무대(이 가지에 없음 — 3218), 세라피나가 의뢰인(그녀는 이 판에서 상대 쪽 가게).
- 되돌리기: 쉽다(의뢰 · 이야기 한 벌 · 표 한 줄).

### 3302. 12장 뒤 소식 넷(**메인이 대신 고름** — BACKLOG 203-1 · 3256이 넘긴 몫, 로드맵 3215와 다른 자리는 알림 ③)

| # | id(파일 `data/story/news/<id>.tres`) | `wait_days` | `needs_end` | `requires_flags` | `excluded_flags` | 받는 것 |
|---|---|---|---|---|---|---|
| N1 | `chimenti_season` | 8 | "" | — | — | 이레네 S0 · 키멘티 S0 |
| N2 | `gemma_teacher` | 14 | "" | — | — | 젬마 S0의 옛 동무 |
| N3 | `tomaso_dot` | 18 | "declined" | `story.end.draft.failed` | — | 빈 짝 ① 10장 `failed` × 12장 `declined` |
| N4 | `tomaso_bracket` | 20 | "done" | `story.end.draft.declined` | `story.end.posted.declined` | 빈 짝 ② 10장 `declined` × 12장 `kept` · `failed` |

- 모두 `after_chapter = &"posted"`. `wait_days`는 1~28 안 · 열쇠가 다시 오는 날(2 · 4) 아님 · 거절 손의 12장 끝(254 = 첫날 + 4) 뒤 · 서로 다른 날(⑦ 배타 검사가 필요 없음). 장 끝 표시는 `_news_flags`가 표시로 인정한다(T411 — 앞 장 · 같은 장의 끝만).
- N3 · N4는 걷기 손 여섯에 서지 않는다(손마다 10장 · 12장 끝의 짝이 다르다 — 203 보고 `walkcameo`). 정적 검사(T411 · T653 ⑦)만 지킨다 — BACKLOG 207-6.
- 되돌리기: 쉽다(파일 넷 · 일정 줄).

### 3303. `NEW_FACES` 20 · `ines_crowd`의 문 · 206b가 들어올 꼴(**메인이 대신 고름** — 3293 · 2849 · 3257의 꼴)

- `tests/story_tables.gd` `NEW_FACES`(217행 뒤)에 `"opponent_20": {"first_tale": "signs_modesto", "gate": "chimenti_met", "decision": 3303},`. 열쇠가 장 이야기라 `_face_errors`의 장 갈래 · T239 ③을 지난다(테스트 코드 0줄 — 3257과 같음).
- `data/commissions/variants/ines_crowd.tres`에 `requires_flags = PackedStringArray("chimenti_met")` 한 줄(`milliner_sleeve.tres`의 그 칸 자리). **13장 첫 얼굴 뒤에만**(206 413행) — 사연이 키멘티를 아는 사람의 말이다. 일정 밖이라 걷기 · 골든 그대로, 연습 화면은 `requires_flags`를 읽지 않는다. `tests/twentieth_opponent_tests.gd` 571행의 `not com.requires_flags.is_empty()` → `com.requires_flags != PackedStringArray(["chimenti_met"])`, 572행 글 "(일정 밖 — 문 자리는 207)" → "(일정 밖 — 문은 chimenti_met, 207)".
- **206b의 꼴**: 이 계획의 파일은 `lorenzo_art.tres` · 상대 그림을 가리키지 않고, T653은 상대 그림을 단언하지 않으며, 새 UI 장 셋은 카운터 · 폐점 장이라 상대 그림이 서지 않는다. 206b는 `opponent_20.tres`의 그림 칸 · `ART_PENDING` · `impact.psd1`의 `opponent_20` 줄만 고치면 된다(207과 충돌 0).
- 되돌리기: 쉽다.

### 3304. 봇 단계 넷 · 띠 · 사다리 · 진 판의 처리(**메인이 대신 고름** — 3258 · 3290의 꼴)

- **단계 넷**(`tests/verify.ps1` — 203 보고 3번 3의 세 자리: 137행 `$scripts` 표에 `signs13 = 'run_duel_stats.ps1'` 꼴 넷, `$extra` 표의 458행 `posted12naive` 바로 뒤에 주석 한 줄 "# Plan 207 decision 3304: chapter 13 key FLOURISH bots vs Chimenti (signs13 = chiguild's hand on the real key, t3 = the late hand's tier, naive = read guard without -Meet or -Provoke) and the side vs Serafina; run with -Bots ...; not in the -Stats list." 과 넷, 685행 거름 줄 뒤에 거름 한 줄):
  - `signs13 = @('-Commission', 'res://data/commissions/story/signs_modesto.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '1', '-Guard', 'read', '-Jitter', '0.15', '-Provoke', 'bighead', '-Meet', 'mid', '-Habits')`(433행 `chiguild`의 인자에서 `-Opponent` · `-Tier 1,4`만 바꿈)
  - `signs13t3` = 위에서 `'-Tier', '3'`
  - `signs13naive = @('-Commission', 'res://data/commissions/story/signs_modesto.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '1', '-Guard', 'read', '-Jitter', '0.15', '-Habits')`
  - `signs13side = @('-Commission', 'res://data/commissions/story/signs_vincenza.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '<T>')` — `<T>`는 작업 0 ⑥이 읽은 `opponent_04.tres`의 `tier_for_day(282) + 1`
  - 거름: `if (@('signs13', 'signs13t3', 'signs13naive') -contains $step) { $out | Where-Object { $_ -match '^(stat|score|flourish|habit|meet),' } | ForEach-Object { Write-Output "  $_" } }` · `if ($step -eq 'signs13side') { $out | Where-Object { $_ -match '^(stat|score|modscore),' } | ForEach-Object { Write-Output "  $_" } }`. `-Stats` 목록 · 머리 주석 · `impact.psd1`에는 넣지 않는다(장 열쇠 봇의 관례).
  - **`flourish,` 줄**은 verify 출력에 안 보일 수 있다(BACKLOG 206-6) — verifier는 로그 폴더의 `godot-main-bot-*.log`에서 고른다.
- **띠**(60판): (가) `signs13` 100점 ≥ 30/60(5219 · 5194 — 관중 앞에서 진짜 판의 띠) · 재주마다 판당 박수 ≥ 0.5 · 평균 30~180초 · 시간 초과 ≤ 6 (나) `signs13naive` 100점 ≤ 20/60 (다) `signs13t3` 보고만 (라) `signs13side` 평균 30~120초 · 진 판 ≤ 20/60(`modscore`는 보고만 — 봇은 덧조건을 모른다).
- **진 판의 처리(206-4)**: `chiguild` 1단의 진 판 24/60은 띠로 막지 않는다. ① 이야기 — 13장의 못 해낸 끝은 판을 이어 가는 끝이다(키멘티가 구경꾼의 박수를 가져가고 모데스토가 그의 낱장을 찍는다 — "글의 초안"). 14장의 문은 13장 끝의 셋을 다 받는다(로드맵 88행 "13장 끝"). ② 부상 — 진 판은 하루 규칙대로(치료비 · 남은 결투 하나). 장 열쇠라 더 깎지 않는다. ③ 수는 보고서의 봇 표에 진 판 칸으로 적고 판 S-L-7 ⑧ (다)로 묻는다.
- **사다리**(한 걸음씩, 걸음 뒤 그 단계만 다시):
  1. (가)가 떨어지면(100점 < 30 또는 박수 하나라도 < 0.5 또는 평균 > 180) 열쇠에 `opponent_posture_max = 7` · `opponent_recover_posture = 3`(`posted_nino`의 값 — 키멘티 제 값 9보다 판이 짧다) — T653의 `SIGNS_POSTURE` 상수와 함께. 한 걸음 뒤에도 밖이면 값을 되돌리지 않고 BACKLOG 207-2 · 판 S-L-7 ⑧ 덧물음(멈추지 않음 — 203-2의 꼴). `recipe` · 감점 · 키멘티의 값은 사다리로 바꾸지 않는다.
  2. (나)가 넘으면(모르는 손이 해냄) 값을 두고 보고서 · BACKLOG 207-2(재주가 이름뿐이라는 뜻 — 판 S-L-7 ⑤).
  3. (라)의 평균 < 30이면 곁의 자세 칸 7 → 9(회복 3), 평균 > 120 또는 진 판 > 20이면 7 → 5. 한 걸음 뒤에도 밖이면 값을 두고 BACKLOG 207-2.
- 되돌리기: 쉽다.

### 3305. 저장 날 셋 · 판 S-L-7 ⑧(**메인이 대신 고름** — 3259의 꼴)

- `tests/story_save.gd`: `CHAPTER_IDS` 끝에 `"signs"`, `MIN_DAYS` 끝에 `280`, `MIN_DONES` 끝에 `12`, `SAVE_DAYS` 끝에 `279, 280, 338`, `SHOP_SAVE_HANDS`에 `279: ["half", ""], 280: ["always", "signs"], 338: ["fail", "signs"]`(주석 끝에 "207 3305의 279 · 280 · 338"). `tools/play-story-ch1.ps1` 35행 `ValidateSet`에 `279, 280, 338`(오름차순 자리).
- S1 `-Day 280`(늘 해냄 · 12장 해냄 — 갈래 `answered` · 키멘티 1단 · 282일차에 곁), S2 `-Day 338`(못 해냄 · 늦어도 · 12장 못 해냄 — `base` · 키멘티 3단), S3 `-Day 279`(반반 손 · 12장 못 해냄 — 그날 폐점에 13장이 열린다).
- W의 실제 첫날이 280 · 338과 다르면 메인이 저장 날을 W의 값으로 고친다(결정 줄 — 계획 버전 안 올림). `half`가 279에 13장을 열지 않으면 S3을 빼고 보고(203 R5의 꼴).
- 판 S-L-7 ⑧의 글(아래 절)은 C3이 `docs/HANDOFF_BOARDS.md`의 "판 S-L-7" 절 끝에 덧물음으로 붙인다(새 판을 세우지 않는다 — S-L-8은 212).

### 3306. 테스트 하나 · 한 문단 열쇠의 예외 · T486 · 골든 · 커밋 셋(**메인이 대신 고름**)

- **T653**(`tests/chapter_tests.gd`, T486의 꼴 — 목록의 T486 줄 뒤, 함수는 T486 함수 뒤, 상수 `SIGNS_*`는 `POSTED_*` 뒤):
  - ① 장(id `signs` · 제목 · 열쇠 `signs_modesto` · 곁 `[signs_vincenza]` · `act` 3 · `retry_limit` 0 · 문 칸 `[20, 12, 280, 22, 338]` · `min_knots` 0 · `requires_knots` · `requires_flags` 빔 · 갈래 `answered`(`posted` · `kept`) · `base`(빈 입력) · 증인 줄 0 · 끝 글 셋에 "키멘티" · kept · failed에 "모데스토" · 열림 글에 "끝 판이 남은 도시" · "항구" · 형편 글에 "세 간판" · `interlude_title` 빔 · `unties_scabbard` 거짓 · `text_problems` · `cameo_problems` · `interlude_problems` 빔 · 아라비아 숫자 · 큰따옴표 없음 · `StoryLine.act_last(chapters, 3)`이 이 장)
  - ② 이야기 칸(열쇠 2 · 2 · 0 · `until_day` 0 · `chapter` signs / 곁 0 · 0 · `chapter` signs · `chapter_wait_days` 2)
  - ③ 열쇠 의뢰(`FlourishCondition` 하나 · `recipe` 열쇠 `["meet", "parry", "habit"]` 모두 1 · `labels == {"habit": "한 바퀴 받아냄"}` · 3 · 1 · 25 · −1 · `opponent_20` · `piazza` · 그림 null · grave · 자세 칸 `SIGNS_POSTURE`(C2 ③ 뒤의 값 — `[0, 0]` 또는 `[7, 3]`) · `sets_flags == ["chimenti_met"]` · 나머지 플래그 셋 빔 · 짝 · 덤 · 덧조건 없음 · 55 · 25)
  - ④ 열쇠 사연(한 문단 · "모데스토" · "키멘티" · "구경" · "박수를 세 번" · "한 번까지" · "맞받아" · "받아넘기" · "받아내" · "한 바퀴" · "이름은 크게, 판은 작게" · "활자" · **"머리" · "뛰어들" 없음** · 열쇠 + 가장 긴 갈래 280자 안)
  - ⑤ 곁 의뢰(`FirstBloodCondition` 하나 · 덧조건 `ForbidCondition` 하나 `kind` 1 · 25 · `opponent_04` · `alley` · 그림 null · 곡 빔 · 자세 칸 `SIDE_POSTURE`(C2 ③ 뒤) · 플래그 넷 빔 · 50 · 25 · 사연 두 문단 · 첫 문단에 "빈첸차" · "세라피나" · "물러" · 둘째 문단에 "첫 피" · "물러서" · "세 간판" · 280자 안)
  - ⑥ 새 얼굴(`Tables.NEW_FACES["opponent_20"]`의 `first_tale` `signs_modesto` · `gate` `chimenti_met` · `ines_crowd.tres`의 `requires_flags == ["chimenti_met"]`)
  - ⑦ 12장 뒤 소식 넷(3302 표의 id · `after_chapter` posted · `wait_days` · `needs_end` · `requires_flags` · `excluded_flags` · 글의 낱말 N1 "이레네" · "키멘티" / N2 "옛 동무" / N3 "점" / N4 "괄호" — 1794~1803행의 꼴)
  - ⑧ 조합은 T404 꼴(열쇠 · 곁 각각 둘까지 — 1805~1812행의 꼴)
- **T486 한 단언**(`tests/chapter_tests.gd` 2052 · 2053행): "3막의 마지막 장이 posted" → "실제 일정에서 `act == 3`인 첫 장이 posted"(`sched.chapters`를 차례로 돌아 첫 3막 장, 실패 글 "[①] 3막의 첫 장이 posted가 아니다"). 13장이 들면 떨어지는 단언이다.
- **T551 ④ 예외 한 줄**: 3299.
- 나머지는 기존 테스트의 표 · 단언 고침(작업 0 ③의 닫힌 목록).
- **골든**: 걷기 골든 다시 쓰기를 **첫 check 앞에**(203 3261). 커밋 셋: C1(데이터 · 표 · 대본 · 저장 날 · 도구 · 노트 · 골든), C2(봇 띠 · 사다리 · T653 · UI 장 셋), C3(문서).

## 글의 초안

구현자가 글자 그대로 넣는다. 길이는 손으로 센 어림(공백 · 문장부호 포함)이고 한도(`StoryText` — 제목 12 · 형편 40 · 사건 글 120 · 사연 280 · 문단 둘 · 소식 60 · 한마디는 작업 0 ⑦이 기존 판의 한도를 Grep)와 T117 · T349 ④ · T551 ④ · T523 ③ · T653이 잰다. 넘치거나 걸리면 메인이 줄인다 — **남길 것**: 조건 · 귀띔의 낱말(구경 · 박수를 세 번 · 한 번까지 · 맞받아 · 받아넘기 · 받아내 · 한 바퀴 · 얼굴 · 물러 · 물러서 · 첫 피), 복선 "이름은 크게, 판은 작게"(218의 놀라움), 노트 칸의 사실(끝 판이 남은 도시만 · 항구 간판의 끝까지 · 초안을 모으던 도시마다 한 철 먼저 · 옛 동무 · 끝을 보러 온 구경꾼 · 건너편에 안 보내고 첫 피로 · 제 간판의 첫 피를 칼로). **줄일 차례**: 열쇠의 "같은 재주는" → "같은 건", 곁 첫 문단의 "직접"류 덧말, N1의 "이번엔 이 도시로 온다나" → "이번엔 여기로 온다나". 모데스토는 하오체, 빈첸차는 반말 섞인 항구 말, 키멘티 · 세라피나는 직접 말하지 않는다. **지킬 것**: 큰따옴표 · 아라비아 숫자 · 화면의 말 없음, 피와 죽음을 그리지 않음(끝 판은 바라는 말일 뿐), 이레네는 소식으로만, 칙령을 내린 "위"는 이름 없이, 키멘티는 누구의 칼도 아님(3209 — 그는 판을 사는 쪽).

**13장 `chapter_13.tres`**
- 제목: "세 간판"
- 형편(약 39자): "세 간판이 다 첫 피를 거는 철, 광장엔 끝 판을 산다는 외침이 돈다."
- 열림(약 79자): "끝 판이 남은 도시만 돌던 떠돌이 키멘티가, 항구 간판에서도 끝까지가 지워졌다는 말에 마지막 철을 이 도시로 잡았다. 광장에 구경꾼이 모인다."
- 해낸 끝(약 98자): "박수 셋 뒤의 한 줄에 키멘티가 칼을 내렸다. 끝을 보러 온 구경꾼은 끝 없이 끝난 판에도 흩어지지 않았다. 모데스토는 그제야 활자를 짰다, 이름은 크게, 판은 작게."
- 못 해낸 끝(약 78자): "박수는 키멘티의 돌림에만 쏟아졌다. 끝을 보러 온 구경꾼은 그 이름만 외며 흩어졌고, 모데스토는 판이 끝난 것을 보고서야 그 낱장을 찍었다."
- 거절한 끝(약 74자): "가게는 모데스토의 청을 돌려보냈다. 판을 보지 못한 모데스토는 활자를 짜지 않았고, 키멘티는 제 손으로 쓴 낱장을 광장 벽에 붙였다."
- 갈래 `answered`(`after_chapter` posted · `after_end` kept, 약 51자): "젬마의 도전장 끝 칸엔 날짜가 적혔소. 키멘티는 그걸 보고 끝 판이 하나 줄었다며 웃더이다."
- 갈래 `base`(약 50자): "칙령 곁 젬마의 도전장 끝 칸은 아직 비었소. 키멘티는 그 곁에 제 낱장을 붙이겠다 하오."

**열쇠 `signs_modesto.tres`**(사연 한 문단 약 207자 — 가장 긴 갈래 `answered`를 끼워 약 259자)
- 사연: "인쇄공 모데스토요. 떠돌이 키멘티가 광장에 구경꾼을 모으고 마지막 끝 판 낱장을 맡겼소. 이름은 크게, 판은 작게 찍으라더이다. 그자는 얼굴을 두 번 스치면 한 바퀴 더 돌리오. 내려오는 칼은 맞받아 찌르고, 오르는 칼은 받아넘기고, 더 도는 칼은 끝까지 받아내면 박수가 터지오. 같은 재주는 한 번까지, 박수를 세 번 받고 끝내 주시오. 끝난 걸 보고서야 활자를 짜겠소."
- 해냄: "박수 셋 뒤에 판이 끝났소. 끝난 걸 봤으니 이제 활자를 짜겠소. 약조한 값이오."
- 돌려보냄: "알겠소. 그 낱장은 찍지 않고 서랍에 두겠소."
- 못 해냄: "박수가 모자랐소. 구경꾼은 키멘티 이름만 외고 갔소. 드릴 값은 없소."
- 부분: "판은 끝났는데 박수가 모자랐소. 찍을 줄이 짧아졌으니 덜겠소."
- 조건 글(화면)은 `FlourishCondition`이 `labels`로 짓는다(데이터 칸 0).

**곁 `signs_vincenza.tres`**(두 문단 약 110 + 73 = 184자)
- 사연 첫 문단: "항구 의뢰소 빈첸차야. 끝 판을 청한 뱃사람을 건너편에 안 보내고 첫 피로 여기 맡긴다. 상대 쪽은 건너편을 샀는데, 세라피나가 제 간판의 첫 피를 칼로 보인다고 선대. 그 여잔 물러서면 파고든대."
- 사연 둘째 문단: "첫 피 한 줄이면 돼. 부두에선 물러서는 칼은 칼로 안 쳐 주니까, 멀리 물러서진 마. 세 간판이 손님 하나를 두고 갈리는 판이야."
- 해냄: "첫 피로 끝났어. 뱃사람은 제 배에 올랐고, 세라피나는 장부에 진 판을 적더라."
- 돌려보냄: "그래, 건너편엔 안 보내. 내 간판으로 어떻게든 하지."
- 못 해냄: "첫 피는 세라피나 쪽이야. 뱃사람은 끝 없이 배에 올랐으니 됐어. 값은 못 줘."
- 부분: "피는 났는데 물러선 칼이 셈에 들었어. 부두 셈대로 덜게."
- 흥정 받음: "배삯 한 번 값을 얹지." · 흥정 거절: "항구 셈은 거기까지야."

**12장 뒤 소식**(`data/story/news/`, 60자 안 · 한 문단)
- N1 `chimenti_season`(약 59자): "판관 이레네가 초안을 모으던 도시마다 떠돌이 키멘티는 한 철 먼저 떠났다 한다. 이번엔 이 도시로 온다나."
- N2 `gemma_teacher`(약 41자): "젬마의 곧은 칼은 외가의 도시에서 어머니의 옛 동무에게 배운 것이라 한다."
- N3 `tomaso_dot`(약 47자): "품팔이 토마소는 지금도 칙령을 읽어 줄 때 예외 한 줄 곁의 점에서 말을 멈춘다더라."
- N4 `tomaso_bracket`(약 44자): "품팔이 토마소는 칙령을 읽어 줄 때 괄호에 묶인 예외 한 줄을 늘 건너뛴다더라."

## 자리 표 대조(BACKLOG 205-4 — `characters-audit.md` 142행 칸 여덟 + 덤)

| 칸 | 노트의 방향 | 받는 글 | 〔판〕의 경로(노트 S 줄에 백틱으로) |
|---|---|---|---|
| serafina S3 | 빈첸차가 맡긴 판의 상대로 서서 건너편 간판의 첫 피를 칼로 보인다 | 곁 사연 첫 문단 "세라피나가 제 간판의 첫 피를 칼로 보인다고 선대" · 해냄 한마디 | `data/commissions/story/signs_vincenza.tres` |
| vincenza S3 | 의뢰인으로 처음, 항구의 끝 판 손님을 건너편에 안 보내고 첫 피로 | 곁 사연 · 둘째 문단 "세 간판이 손님 하나를 두고 갈리는" | `data/commissions/story/signs_vincenza.tres` |
| modesto S3 | 마지막 끝 판 낱장을 미리 찍지 않고 판이 끝난 것을 본 뒤에야 활자 | 열쇠 사연 "끝난 걸 보고서야 활자를 짜겠소" · 끝 글 셋 | `data/commissions/story/signs_modesto.tres` · `data/story/chapter_13.tres` |
| irene S0 | 다른 도시들에서 칙령의 초안을 모았다 | N1 "판관 이레네가 초안을 모으던 도시마다" | `data/story/news/chimenti_season.tres` |
| chimenti 겉 | 끝 판의 마지막 수를 제 이름에 · 모데스토에게 "이름은 크게, 판은 작게" | 열쇠 사연 · 해낸 끝 글 | `data/commissions/story/signs_modesto.tres` |
| chimenti 장점이 곧 약점 | 보여 주는 솜씨가 끝 판에만 묶는다 — 구경꾼은 끝을 보러 온다 | 해낸 · 못 해낸 끝 글 "끝을 보러 온 구경꾼" · 형편 글 | `data/story/chapter_13.tres` |
| chimenti S0 | 칙령 초안이 붙는 도시마다 한 철 먼저 떠났다 | N1 "한 철 먼저 떠났다" | `data/story/news/chimenti_season.tres` |
| chimenti S2 | 항구 의뢰소가 끝까지를 지웠다는 말에 마지막 철을 이 도시로 | 열림 글 "항구 간판에서도 끝까지가 지워졌다는 말에" | `data/story/chapter_13.tres` |
| (덤) chimenti S1 〔비침〕 → 〔판〕 | 끝 판이 남은 도시만 돈다 | 열림 글 "끝 판이 남은 도시만 돌던" | `data/story/chapter_13.tres` |
| (덤) gemma S0 옛 동무 | 칼은 어머니의 옛 동무에게 배웠다 | N2 | `data/story/news/gemma_teacher.tres` |

- 못 받는 칸 0. chimenti S3은 13장 몫(첫 얼굴)만 판에 서고 16장 몫은 〔노트만 → 218〕 그대로 — S3 줄 전체의 표시는 바꾸지 않고 "13장 열쇠 `signs_modesto`(207)"를 그 줄에 덧붙인다. chimenti 놀라움의 복선 "13장 열쇠의 '이름은 크게, 판은 작게'(207이 세움)"를 `signs_modesto` 사연으로 적는다.

## 작업 목록

구현은 Sonnet 구현자(묶음 하나에 새로 하나 — 경로 · 계획 버전 · 앞 묶음의 diff 요약). 메인은 diff를 본다. **구현자에게 줄 것은 203 "작업 목록" 머리 셋째 항목 그대로**(불러온 자원 안 고침 · 새 이름 Grep · `load_steps` · Edit 뒤 다시 Read 안 함 · 작업 나무는 고칠 범위를 먼저 한 번 Read · 떨어진 단언은 고치지 말고 보고 · 글은 글자 그대로 · 30KB 넘는 파일은 줄 · 함수 이름으로 그 범위만).

- **확인 한 줄**(메인이 전경으로): `Set-Location C:\godot\bravi-story120d; powershell -ExecutionPolicy Bypass -File C:\godot\bravi-story120d\tests\check.ps1 -Turn story207 -Budget 450`(묶음마다 덧붙임은 아래). `CHECK: PARTIAL`이면 같은 명령을 다시. 요약만 읽는다.
- **차례가 필요한 다른 도구**(골든 다시 쓰기 · `golden_day_diff` · 걷기 `act3` · 저장 도구): 메인이 먼저 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-story120d\tests\wait_turn.ps1 -Name story207 -MaxWaitSec 0`을 **백그라운드로** 걸어 TURN을 받고 같은 이름을 verifier에 넘긴다. 끝나면(실패해도) `-Release`. 폴링 · `sleep` 금지, 스크립트는 절대 경로. `<S>`는 verifier의 스크래치패드 폴더.

### 작업 0 — 바탕(메인 또는 `sonnet`, 읽기만 — 결과는 스크래치패드의 표 하나)

| # | 할 일 | 결과 |
|---|---|---|
| ① | 작업 나무 `git status`가 깨끗하고 가지가 `story-130`인지, 다른 가지에 207의 진행분이 없는지(`git branch -a --list "*207*"`), 206b가 이 가지에 들었는지 보고 바탕 커밋 `<B>`를 적는다 | `<B>` · 206b 유무 |
| ② | Grep(`docs/` · `tests/golden/` 밖): 결정 3299~3306(`docs/DECISIONS.md`), `"T653"`, `signs` · `signs_modesto` · `signs_vincenza` · `chapter_13` · `chimenti_met` · `answered`(갈래 id — 다른 장의 같은 id는 장마다 따로라 괜찮다, 있으면 적기만) · `chimenti_season` · `gemma_teacher` · `tomaso_dot` · `tomaso_bracket` · `signs13` · `CH13_` · `SIGNS_` · `counter-ch13-` · `closing-ch13-`. **`"ch13"`은 시험용 장 id로 이미 있다**(`story_fixture.gd` · `story_walk.gd`) — 실제 장 id `signs`와 다름을 본다 | 모두 0(시험용 `ch13` 빼고) |
| ③ | **고칠 테스트의 닫힌 목록**(`tests/*.gd` · `*.ps1` · `*.psd1` · `tools/*.ps1` 전체): 203 작업 0 ③의 낱말을 12 → 13으로 옮긴 것(`real.size() == 12` · `chapters.size() == 12` · `== 280` · `280)` · `REAL_ORDER` · `REAL_GATES` · `KNOT_TARGET` · `CHAPTER_IDS` · `MIN_DAYS` · `MIN_DONES` · `SAVE_DAYS` · `SHOP_SAVE_HANDS` · `ROW_COUNT` · `NEW_FACES` · `want_act` · `act_last` · `act == 3` · `act >= 3` · `INFO T541` · `R09I_RECIPES` · `R08E_FILES` · `NO_PORTRAIT`) **+ 203-6의 `chapters.size() ==` · `chapter_of` · `schedule.chapters[`**(T233의 장 이름 열 · 이야기 → 장 표 — 보고서 203 3번 2) **+ 204-4: 본뜬 파일 이름** `posted_nino` · `draft_oddone` · `r09e_crowd_guild` · `widow_4` · `irene_binding` · `chapter_12` · `ines_crowd` · `league_serafina`(세라피나 장 판의 상대별 목록) **과 새 플래그** `chimenti_met`과 **새 소식(N3 · N4)의 requires · excluded에 든 장 끝 표시** `story.end.draft.failed` · `story.end.draft.declined` · `story.end.posted.declined`(T421 ④의 끝 표시 목록 — `story_fixture.gd` `story_mark_flags`가 소식의 두 칸도 모은다)를 `tests/` 전체에서. 그리고 — **T238 `_recurring`**이 `signs_modesto`(× 20) · `signs_vincenza`(× 04, 의뢰인이 상대 18)를 잡는지(잡으면 `tests/story_tables.gd` `CROSSOVER`에 `{"who": [...], "decision": 3299 · 3301}` 줄), **T422~T425 · T483**이 "인쇄공 모데스토" · "항구 의뢰소 빈첸차"를 노트 `## modesto` · `## vincenza`의 "나오는 판"과 단언으로 잇는지(C1c가 그 줄에 파일을 더한다), **T542**(관중 앞에서 진짜 판의 머리 여유)가 `recipe`에 머리 없는 판도 보는지, `swap_tests.gd`의 `_is_swap_cond`가 관중 앞에서를 세지 않는지, `audio_tests.gd` T6173 grave 목록, `second_opponent_tests.gd`의 상대별 목록(opponent_20 · opponent_04 갈래), `stage_tests.gd` 무대 표, `ui_shots.gd` · `run_ui_shots.ps1`의 `$storyShots` · storyfit 종류 표 · `$count` | C1b · C2 ④⑤가 고칠 줄의 닫힌 목록 · `CROSSOVER` 기대 |
| ④ | 조합 · 몫: (관중 앞에서, recipe {meet · parry · habit}, 20) · (첫 피 + 물러섬 금지, 04)가 T404 `_combo_key` · `stage6_tests.gd` `_w2_key` · `sequel_tests.gd` · `chain_tests.gd`의 열쇠로 몇인지(둘까지), 04에 물러섬 금지가 이미 몇 판인지(T559 ⑥ — 둘까지) | 0 또는 1. 넘으면 멈추고 메인이 3301을 다시 고른다(후보 — 찌르기 금지) |
| ⑤ | UI: 12장이 끝난 뒤 상태로 짓는 장(`closing-ch12-kept` · `closing-ch12-open` · 그 밖에 `_ch12_prior_flags`를 쓰는 장)이 13장이 들면 진행 줄 · 카드가 바뀌는지 `StoryLine.progress`를 읽어 C1의 DIFF 기대 장 이름을 적는다(203 보고 "12장 끝 카드의 다음 장 진행 줄") | C1 UI DIFF 기대 |
| ⑥ | `opponent_04.tres`의 단 수 · `tier_for_day(282)`(곁 봇의 `-Tier`), `opponent_20.tres`의 1 · 3단 날(276 · 328), `tests/impact.psd1`이 새 데이터 파일 · `ines_crowd` · `story_walk.gd` · `story_save.gd` · `play-story-ch1.ps1`을 기존 글롭으로 고르는지 | `<T>` · `impact.psd1` 줄(0이면 0) |
| ⑦ | 글: PowerShell `.Length`로 "글의 초안"의 모든 글을 재고(열쇠 + 줄바꿈 + 가장 긴 갈래 ≤ 280, 곁 ≤ 280, 소식 ≤ 60, 형편 ≤ 40, 사건 글 ≤ 120), 한마디의 한도를 기존 테스트에서 Grep(`success_line.length()` 등)해 견준다. 넘치면 "줄일 차례"대로 메인이 고친다(결정 줄 — 버전 안 올림). 열쇠 사연에 "머리" · "뛰어들"이 없는지 | 실제 길이 표 |
| ⑧ | **로렌초 이웃 날**(3300): 지금 바탕의 `storylong` 로그(가장 최근 check의 로그 폴더 — 없으면 C1 TURN ⓖ 뒤로 미룸)에서 손 여섯의 `walk,<손>,<d>` — d = 278~286 · 330~342 — 에 `opponent_03`이 서는 날 | 손마다 03의 날. 280이 판 손 넷(always · half · halfb · declinekey)의 앞뒤 하루에 걸리면 멈추고 메인이 `min_day`를 281 · 282 가운데 고른다 |
| ⑨ | 206 봇 로그(있으면)에서 `chicrowd` · `chiguild`의 단마다 100점 · 진 판 · `flourish,` 줄을 다시 읽어 3299 표의 수와 견준다 | 같음 / 다름(다르면 3299 표의 수만 고침 — 고름은 그대로) |
| ⑩ | 읽기: `tests/verify.ps1` 137행(`$scripts`) · 456~458행(`$extra` 끝 자리) · 685행(거름)의 모양 | C2 ①의 자리 |

### C1 — 13장 데이터 · 표 · 대본 · 저장 날 · 도구 · 노트 · 골든(구현자 A + 구현자 B + 메인 + verifier)

| # | 누가 | 파일(이 묶음에서 그 사람만 고침) | 할 일 |
|---|---|---|---|
| C1a | 구현자 A | 새 `data/story/chapter_13.tres` · `data/tales/signs_modesto.tres` · `data/tales/signs_vincenza.tres` · `data/commissions/story/signs_modesto.tres` · `data/commissions/story/signs_vincenza.tres` · `data/story/news/chimenti_season.tres` · `gemma_teacher.tres` · `tomaso_dot.tres` · `tomaso_bracket.tres`, 고침 `data/commissions/variants/ines_crowd.tres`(문 한 줄) · `data/day_schedule.tres`(3300의 일곱 ext · 배열 셋 · 1행) | 3299 · 3300 · 3301 · 3302 · 3303의 칸, "글의 초안" 글자 그대로. 끝에 `Grep "signs"`로 파일 · 일정의 id가 맞는지 |
| C1b | 구현자 B(새로) | `tests/story_save.gd` · `tools/play-story-ch1.ps1`(3305) · `tests/story_tests.gd`(`REAL_GATES`에 `"signs": [20, 12, 280, 22, 338, 0],  # 계획 207 3300: 3막 2장` · `KNOT_TARGET`에 `"signs": 0` · `REAL_ORDER` 끝에 `"signs"` · T233의 장 이름 열 · 이야기 → 장 표 — 작업 0 ③) · `tests/long_frame_tests.gd`(`real.size() == 13` · 실패 글 "열셋" · `want_act`에 `signs` → 3 · T418에 `chapter_tag(12, real) == " · 이야기 3막 2장"` · **T421 ④ 489행의 기대 목록에 표시 셋** — `"story.end.draft.declined", "story.end.draft.failed"`를 `"story.end.circuit.kept"`와 `"story.end.draft.kept"` 사이에, `"story.end.posted.declined"`를 `"story.end.hearing.kept"`와 `"story.end.rite.declined"` 사이에, 485행 주석 끝에 " + 207 3302의 12장 뒤 소식 둘이 쓰는 10장 · 12장 끝 표시 셋") · `tests/story_screen_tests.gd`(T523 `"signs": cameos.size() == 0`) · `tests/story_tables.gd`(`NEW_FACES` 줄 — 3303, `CROSSOVER`는 작업 0 ③이 기대하면) · `tests/counter_art_tests.gd`(`NO_PORTRAIT` 끝에 `"signs_modesto.tres", "signs_vincenza.tres"` · 주석 끝 "207 둘") · `tests/stage_tests.gd`(`"signs_modesto.tres": "piazza.tres"` · `"signs_vincenza.tres": "alley.tres"`) · `tests/audio_tests.gd`(T6173 grave 목록에 `signs_modesto`) · `tests/second_opponent_tests.gd`(opponent_20 갈래에 `signs_modesto.tres`, opponent_04 목록에 `signs_vincenza.tres` — 작업 0 ③) · `tests/score_script_tests.gd`(T490 넷 · `ROW_COUNT` 458 → 462) · `tests/flourish_tests.gd`(3299의 예외 한 줄 · `R09I_RECIPES` 한 줄) · `tests/overlay_tests.gd`(`R08E_FILES` 한 줄 — 3301) · `tests/twentieth_opponent_tests.gd`(571 · 572 — 3303) · `tests/chapter_tests.gd`(**T486 2052 · 2053행만** — 3306) · 의뢰 트리 280 → 282(`provoke_tests.gd` 333 · `sequence_tests.gd` 194 · `timed_tests.gd` 240 · 작업 0 ③의 나머지) · `tests/impact.psd1`(작업 0 ⑥ — 0이면 0) · 작업 0 ③의 나머지 | 아래 T490 넷 |
| C1c | 메인 | `docs/story/characters.md` · `docs/story/characters-audit.md`(테스트 입력 — check 앞에) | "자리 표 대조"의 열 칸을 〔판〕으로(경로 백틱), 나오는 판 줄에 새 파일(chimenti · modesto · vincenza · serafina · irene · gemma), chimenti S3 줄에 13장 구절, 놀라움 복선 줄. 자리 표 87행 · 142행 "207 — 끝(날짜, 3299~3306) \| 8 → 0" |
| C1d | verifier | — | TURN 묶음 ⓐ~ⓘ |

- **T490 넷**(`score_script_tests.gd`): ① `posted_nino` 두 줄(1040행) 바로 뒤에 주석 "# 207의 13장 열쇠(결정 3299): signs_modesto는 r09e_crowd_guild 줄의 꼴 — 맞받음 · 받아넘김 · 한 바퀴 받아냄(키멘티 버릇은 두 타) 한 번씩, 하나 모자라면 -25." 과 `rows.append(_row(STORY + "signs_modesto.tres", "박수 참", [_strike(4.0, SR.PARRIED), _attack(10.0, AR.GRAZE, PART.TORSO, {"meet": &"hit"}), _habit_tell(14.0), _strike(15.0, SR.BLOCKED, {"next_strike": 15.8}), _strike(15.8, SR.BLOCKED), _attack(30.0, AR.HIT, PART.TORSO)], win, 100, 100, true))` · `rows.append(_row(STORY + "signs_modesto.tres", "박수 둘", [_strike(4.0, SR.PARRIED), _attack(10.0, AR.GRAZE, PART.TORSO, {"meet": &"hit"}), _attack(30.0, AR.HIT, PART.TORSO)], win, 75, 75, true))` ② 그 뒤 주석 "# 207의 13장 곁(결정 3301): signs_vincenza는 widow_4 줄 그대로 — 첫 피 + 멀리로 물러섬 금지 -25." 과 `widow_4` 두 줄(999~1002행)을 경로만 `STORY + "signs_vincenza.tres"`로 바꾼 두 줄(100 · 75). 기대가 다르면 구현자는 고치지 말고 보고한다.
- **TURN 묶음**(첫 check 앞 — 203 C1 TURN ⓐ~ⓘ의 명령 그대로, 이름만 `gold207` · `w207` · `story207`):
  - ⓐ 골든 넷을 `<S>\gold207\before`에 복사 · ⓑ~ⓔ `run_story_walk.ps1 -Mode base -WriteGolden` · `-NoStory` · `-Hands always` · `-Long -Hands always`
  - ⓕ `golden_day_diff.ps1 -Before <S>\gold207\before -After C:\godot\bravi-story120d\tests\golden -MinDay 258 -SkipFrame` → 기대: 100일 셋 `golddays` 줄 `keys 0`, `story_walk_500`은 258일차 앞 다름 0. **258일차 앞에서 frame 칸 밖이 다르면** 멈추고 메인이 까닭을 찾는다(R4). 보고에 바뀐 날 범위.
  - ⓖ `run_story_walk.ps1 -Mode act3 -Long | Out-File -Encoding utf8 <S>\w207\act3.txt` → 손 여섯의 `walkchap` 12~17장 · `walkvia` · `bandact,<손>,3` 두 줄 · `bandfinal`만 메인에게
  - ⓗ `tools\play-story-ch1.ps1 -Day 280 -NoPlay` · `-Day 338 -NoPlay` · `-Day 279 -NoPlay` → 셋 모두 `STORY SAVE OK`, 280 · 338은 `STORY SAVE ACTSHOP hand=always signs_first=280` · `hand=fail signs_first=338`(338이 아니면 3305대로 고침)
  - ⓘ `wait_turn.ps1 -Name story207 -Release`
- **확인**: 확인 한 줄에 `-Long`(PARTIAL이면 같은 명령) → **기대 요약**: `CHECK: OK` · tests 고른 몫 ALL PASS(T653은 C2) · storygold 42 · 100 · 500 same · storylong OK · UI 214 · 오류 줄 0 · DIFF는 작업 0 ⑤의 장뿐(받음) · `INFO T424 chimenti recurring_opponent 판 1/4` · `INFO T441 증인 줄 — 장마다 …/4/0` · `INFO T541 ⑤ 의뢰 트리의 관중 앞에서 판`이 하나 늚 · `INFO T404` 둘인 열쇠 바탕과 같음 · `INFO T542 키멘티 n단`(머리 여유 — 보고서에) · `pagestat,…`(보고서에). `git diff --stat <B> -- scripts/ data/opponents/ data/days/` → 빈다. 커밋 C1(골든 넷 포함).

**W — 걷기**(메인, C1 확인의 `storylong` 로그와 ⓖ에서 줄 읽기만):

| 줄 | 판정 |
|---|---|
| `walkchap` · `walkvia`의 손마다 13장(`signs`) 첫날 · 끝 · 끝난 날 | 기대 always · half · halfb · declinekey 280 안팎 · `gates`, fail · failhurt 338 이하. 늘 해냄 · 반반이 `latest`로 열면 R1 |
| `walk,<손>,<13장 첫날 − 1 ~ + 1>` · 거절 손의 다시 오는 날(+ 2 · + 4) | `opponent_03`이 없음(3300). 있으면 보고서 · BACKLOG 207-1(206b가 푼다 — 데이터는 그대로) |
| `walk,<손>,<13장 첫날>` · `<첫날 + 2>` | 열쇠 `signs_modesto`(20) · 곁 `signs_vincenza`(04)가 섬 |
| `bandact,<손>,1` · `,2` · `,3`의 첫 줄 · `ending=` · `ch5=` · `ch11=` · 1~12장 첫날 · `walkknot` | 206 앞과 같음 |
| `walkratio2,<손>,271-300` · `walkgap2` | 보고만(늘 해냄 · 반반 · 반반b · 열쇠 거절 · 못 해냄 · 다친 손) — 남은 몫은 208 · 208c |
| ⓖ `act3`(실제 12 · 13장 + 시험용 14~17장) | 손 여섯의 `bandact` 막 3 두 줄 · `bandfinal`이 OK. 하나라도 LATE · EARLY면 보고서 · BACKLOG 207-5(`ACT3_GATES`는 고치지 않는다 — 3228 임시) |

### C2 — 봇 띠 · 사다리 · T653 · UI 장 셋(구현자 C + 메인 + 구현자 D)

| # | 누가 | 파일 | 할 일 |
|---|---|---|---|
| ① | 구현자 C(새로) | `tests/verify.ps1` | 3304 — `$scripts` 넷 · `$extra` 넷(주석 한 줄 포함, `<T>`는 작업 0 ⑥의 값) · 거름 둘. 다른 줄 0 |
| ② | 메인 | — | `Set-Location C:\godot\bravi-story120d; powershell -ExecutionPolicy Bypass -File C:\godot\bravi-story120d\tests\check.ps1 -Turn story207 -Bots signs13,signs13t3,signs13naive,signs13side -Budget 450`. 봇 줄(`stat,` · `score,` · `flourish,` · `habit,` · `meet,` · `modscore,`)은 출력과 로그 폴더의 `godot-main-bot-*.log`에서. 3304의 띠와 견준다. ③의 다시 돌리기도 이 명령(바뀐 단계만) |
| ③ | 구현자 C(사다리를 밟을 때만 — 새로) | `data/commissions/story/signs_modesto.tres` · `signs_vincenza.tres` | 3304 사다리 한 걸음(자세 칸만). ②의 다시 돌리기. 띠 밖이면 값을 두고 BACKLOG 207-2 |
| ④ | 구현자 D(새로 — ③ 뒤의 값 · C1 diff 요약) | `tests/chapter_tests.gd`(T653만 — C1b가 고친 T486 줄은 건드리지 않음) | T653(3306) — 목록의 T486 줄 뒤에 `{"id": "T653", "name": "13장 데이터(3막 2장): 장의 칸 · 문 칸 · 갈래 둘 · 끝 글 셋 · 글의 한도 · 이야기 칸 · 열쇠 의뢰(관중 앞에서 × 키멘티, chimenti_met) · 한 문단 사연의 재주 말 · 곁(첫 피 + 물러섬 금지 × 세라피나) · 새 얼굴 문 · 12장 뒤 소식 넷 · 조합", "fn": t653_chapter_thirteen_data}`, 상수 `SIGNS_CHAPTER_PATH` · `SIGNS_KEY_PATH` · `SIGNS_SIDE_PATH` · `SIGNS_FIRST_DAY` · `SIGNS_POSTURE` · `SIDE_POSTURE`(③ 뒤의 값)는 `POSTED_*` 뒤 |
| ⑤ | 구현자 D(같은 호출) | `tests/ui_shots.gd` · `tests/run_ui_shots.ps1` · `tests/impact.psd1` | 새 장 셋(아래) — 장 목록의 12장 줄 뒤에 주석 "# 계획 207 C2: 실제 13장(signs) — 3막 둘째 장(결정 3306)."과 한 줄, 12장 열 뒤에 13장 열(`CH13_ID := "signs"` · `CH13_KEY_ID := &"signs_modesto"` · `CH13_FIRST_DAY := 280` · `CH13_OPEN_DONE := CH12_OPEN_DONE + 1 + 12` · `_ch13_prior_flags()` · `_ch13_day(day_number, opened, score := -1)` · `_counter_ch13_key` · `_closing_ch13_open` · `_closing_ch13_kept` — 12장 열을 이름만 바꿔, 캐시 변수는 `_ch12_scheds` 옆), storyfit 접두에 `or shot.begins_with("closing-ch13-")`, `run_ui_shots.ps1`의 `$count = 214` → `217` · `$storyShots` 목록 · storyfit 종류 표(203 보고 3번 4의 두 자리), `impact.psd1`(작업 0 ⑥이 0줄이면 0) |

- **새 장 셋**: `_ch13_prior_flags()` = `_ch12_prior_flags()` + `StoryLine.open_flag(CH12_ID, CH12_FIRST_DAY, "fallen")` + `StoryLine.done_flag(CH12_ID, CH12_FIRST_DAY, "kept", CH12_OPEN_DONE + 1)` + `"story.end.posted.kept"` + `"gemma_met"`(사슬에 이미 있으면 더하지 않음). `_ch13_day`는 열렸으면 `StoryLine.open_flag(CH13_ID, day_number, "answered")`.
  - `counter-ch13-key`(280일차 카운터 — 꼬리표 " · 이야기 3막 2장", 갈래 `answered`의 둘째 문단 · 의뢰인 모데스토 · 그림 없음)
  - `closing-ch13-open`(279일차 폐점 — 머리 "이야기 — 3막 2장 「세 간판」", 열림 글. `story_opened`가 `signs`가 아니면 push_error)
  - `closing-ch13-kept`(280일차 해낸 끝 — 끝 글, 증인 줄 없음. `story_ended`가 비면 push_error)
- **확인**: 확인 한 줄 한 번 → **기대 요약**: `CHECK: OK` · tests 고른 몫 ALL PASS(+T653) · storygold 42 · 100 · 500 same · UI 217 · 오류 줄 0 · NEW 셋 · 기존 장 DIFF 0(C1에서 받음).
- **눈 판정**(새 `sonnet` — check의 UI 출력 폴더에서 새 장 셋): (가) `counter-ch13-key`의 꼬리표가 "이야기 3막 2장"이고 사연(한 문단 + 갈래 문단)과 조건 줄이 말풍선에서 잘리지 않고 쪽 넘김이 셋 안 (나) `closing-ch13-open`의 머리 · 열림 글이 잘리지 않음 (다) `closing-ch13-kept`의 끝 글이 잘리지 않음 · 겹침 없음. 판정 줄만.
- 봇 띠 표(단계 · 단 · 100점 · 박수 셋의 판당 · 버릇 · 평균 초 · 시간 초과 · 진 판 · 사다리 걸음)를 C3 보고서에. 커밋 C2.

### C3 — 문서(메인)

- `docs/DECISIONS.md` 3299~3306 한 줄씩 + 실행 줄 3307~(W의 손마다 13장 첫날 · 로렌초 이웃 날 결과 · `bandact` · ⓖ `act3` · ⓗ 저장 줄 · 봇 띠 · 사다리 · 진 판 · `CROSSOVER` 유무 · 골든 바뀐 날 범위 · `pagestat` · 글 실제 길이).
- `docs/rules/commissions.md`: 112행 장의 손님 단락(12장 구절 뒤)에 "실제 일정에 3막 2장(13장, 계획 207, 결정 3299~3306 — `data/story/chapter_13.tres` 「세 간판」, id `signs`, `act = 3`, 열쇠는 인쇄공 모데스토의 관중 앞에서(맞받아 찌름 · 받아넘김 · 한 바퀴 받아냄) × 키멘티(광장 — 첫 얼굴, 표시 `chimenti_met`), 곁은 항구 의뢰소 빈첸차 × 세라피나(골목 — 첫 피 + 멀리로 물러섬 금지), 문 20 · 12 · 280 · 22 · 338 · 매듭 0, 갈래 `answered`(12장 `kept`) → `base`, 증인 줄 없음, 12장 뒤 소식 넷)", 114행 2807 예외의 보기에 "열쇠 `signs_modesto`의 `chimenti_met`(계획 207)", 38행 판마다의 재주 "네 판" 목록 뒤에 "207이 13장 열쇠 `story/signs_modesto`(20 키멘티 1단 — 맞받아 찌름 · 받아넘김 · 한 바퀴 받아냄, 한 문단 사연이라 T551 ④를 그 문단에서 봄 — 3076의 꼴, 봇 `signs13` · `signs13t3` · `signs13naive` — `-Bots`로만)", 41행 `R08E_FILES` 목록에 "207부터 `signs_vincenza`(첫 피 + 멀리로 물러섬 금지)".
- `docs/story/characters.md` · `characters-audit.md`는 C1c에서 끝 — 수만 C2 check의 `INFO T424`로 맞춘다.
- `docs/BACKLOG.md`: 닫음 — 203-1(12장 뒤 소식 넷 · 빈 짝 둘 · 옛 동무), 203-6(작업 0 ③이 받음 — T233을 목록에), 205-4(자리 표 대조 절), 206-4(재주 고름 3299 · 진 판의 처리 3304), 119-7의 207 몫(217 몫은 남김). 새 줄 — 207-1(로렌초 이웃 날 — W에서 걸린 손이 있으면, 206b가 푼다), 207-2(봇 띠 밖 — 없으면 안 만듦), 207-3(218에 — 13장 거절 손은 모데스토가 낱장을 찍지 않았다. 키멘티 놀라움 "모데스토에게 다시 찍게"는 그 손에서 "처음 찍게"로 갈려야 한다), 207-4(규칙 · 도구 갈래 제안 — T573 `_days_of`가 장 이야기의 첫날(장 `min_day` + `chapter_wait_days`)을 세면 장 곁에도 시간 창을 쓸 수 있다), 207-5(`act3` 걷기에서 막 3 줄이 OK가 아니면 — 없으면 안 만듦), 207-6(N3 · N4는 걷기 손 여섯에 서지 않는다 — 정적 검사만), 207-7(열쇠 사연 한 문단 약 207자 — 110자 권고 밖, `pagestat`).
- `docs/plans/124-act3-roadmap.md` 305행 207 줄에 "**(끝 날짜 — 3299~3306: 열쇠 모데스토 · 관중 앞에서 {맞받음 · 받아넘김 · 한 바퀴} × 키멘티 1단 · `chimenti_met` · 13장 `min_day` 280(로렌초 이웃 날) · 곁 빈첸차 × 세라피나 첫 피 + 물러섬 금지 · 12장 뒤 소식 넷 · 이레네 S0은 12장 뒤 · 저장 279 · 280 · 338)**".
- `docs/HANDOFF_BOARDS.md`: 아래 "판 S-L-7 ⑧의 글"을 "판 S-L-7" 절 끝에.
- `docs/PROGRESS.md` 끝 · 보고서 `docs/reports/207-chapter13-three-signs.md`(check 요약 · 골든 날 견줌 · W 표 · 로렌초 이웃 날 · ⓖ · ⓗ · 봇 띠 표 · UI 눈 판정 · `pagestat` · 글 실제 길이 · 알림 ①~⑥ · "알릴 파일" · "넘기는 것").
- `CLAUDE.md` 9장 진행 중 ① 줄에 "207(3막 2장 — 13장 `signs`, 키멘티 첫 얼굴 · 관중 앞에서) 끝, 다음은 208 · 곁 206b · 207b".
- **번호가 바뀌는 커밋 앞**: 확인 한 줄에 `-Full -Long`을 OK까지(PARTIAL이면 같은 명령) → **기대 요약**: `CHECK: OK` · tests **518** ALL PASS · smoke · counter 30 · storygold 42 · 100 · 500 · storylong · opponent 57 · pattern 181 · UI **217**, 실패 0. 그 뒤 `docs/HANDOFF.md` 1번 "다음은 208" 커밋, 멈춰 `/clear`를 청한다.

## 판 S-L-7 ⑧의 글(C3이 `docs/HANDOFF_BOARDS.md`의 판 S-L-7 절 끝에 옮김)

> ### 판 S-L-7 ⑧ — 13장 첫 얼굴(계획 207 — 덧물음, **막지 않는다**)
>
> - **저장**(`powershell -ExecutionPolicy Bypass -File tools\play-story-ch1.ps1 -Day N`, 작업 폴더 `C:\godot\bravi-story120d`): **S1** `-Day 280`(늘 해냄 · 12장 해냄 — 갈래 "끝 칸엔 날짜가 적혔소" · 키멘티 1단, 282일차에 곁 빈첸차 × 세라피나) · **S2** `-Day 338`(못 해냄 · 늦어도 — "끝 칸은 아직 비었소" · 키멘티 3단) · **S3** `-Day 279`(반반 손 — 그날 폐점에 13장이 열림). 앞 셋 목록은 메인이 W의 `walk,` 줄로 채운다.
> - **물음**: (가) 머리 위에서 내려오는 칼을 큰 베기와 헷갈렸는가(206 실행 중 고름 13 · 판 S-L-7 ⑥ (가)) (나) 박수 셋(내려오는 칼 맞받아 찌름 · 오르는 칼 받아넘김 · 한 바퀴 더 받아냄)을 사연만 보고 찾았는가 — 머리 스침 둘이 "박수 없음"으로 뜨는 것이 헷갈렸나 (다) 지는 판이 잦았나(봇은 1단에서 60판에 24를 진다) — 졌을 때 13장 못 해낸 끝이 이야기로 받아졌나 (라) 곁이 "세 간판"으로 읽혔나 — 빈첸차가 의뢰인으로, 세라피나가 상대로 선 것 (마) 빌린 몸(로렌초)의 키멘티가 다른 사람으로 읽혔나 · 이웃 날에 같은 얼굴이 보였나 (바) 12장 끌어내기와 버릇 받아내기가 같은 판으로 느껴졌나.
> - **답의 갈래**: (가) 예 → 206b와 206 3284 대체 ㄴ/ㄱ을 먼저 / (나) 아니오 → 열쇠 사연 글(작은 고침) / (다) 잦다 → 3304 사다리 1(자세 칸 7 · 3) / (라) 아니오 → 곁 글 / (마) 아니오 → 206b를 208 앞에 / (바) 같다 → 214 · 218의 열쇠 종류를 고를 때 근거로.
> - **짧은 길**(20분 안): S1 하나로 (가) (나) (다) (라).

## 완료 기준

- 목표와 범위 1~11이 모두 확인됨: 끝의 `check.ps1 -Full -Long` `CHECK: OK`(tests 518 ALL PASS · 걷기 골든 넷 SAME · OLD14 SAME · UI 217 · 기존 장 DIFF 0), W 표의 판정이 맞음(손 여섯 13장 첫날 · `walkvia` · 1 · 2막과 1~12장 그대로 · 로렌초 이웃 날은 맞거나 207-1로), ⓕ의 258일차 앞 다름 0, ⓖ `act3` OK, ⓗ 저장 줄 셋, C2 봇 띠가 맞거나 사다리 · 207-2로 넘김, 자리 표 207 행 8 → 0, `git diff --stat <B> -- scripts/ data/opponents/ data/days/`가 빈다, 판 S-L-7 ⑧이 `docs/HANDOFF_BOARDS.md`에 섰다.

## 위험

- **R1 — 13장이 늦어도로 열림**: 해낸 수 12가 12장 끝(250~254) 뒤 26일 안에 찬다고 본다. 늘 해냄 · 반반이 338로 열면 문 칸을 고치지 말고 멈춰 메인이 본다(203 R1과 같음).
- **R2 — 로렌초 이웃 날**: 골든은 늘 해냄 손만 있어 다른 손의 꼬리가 다를 수 있다. 작업 0 ⑧ · W가 본다 — 판 손 넷의 첫날에 걸리면 작업 0 단계에서 281 · 282로, C1 뒤에 걸리면 데이터는 그대로 두고 207-1(206b가 푼다).
- **R3 — 글자 수**: 열쇠 + `answered` 약 259자(여유 21), 소식 N1 약 59자(여유 1). 작업 0 ⑦이 먼저 센다.
- **R4 — 258일차 앞에 새는 판**: 새 이야기는 장 이야기라 13장 전에 서지 않고 소식의 첫날은 258이다. 그 앞에서 다르면 일정 자리나 `ines_crowd`(일정 밖이어야 함)를 의심한다.
- **R5 — 한 문단 열쇠의 다른 단언**: 관중 앞에서의 둘째 문단을 읽는 단언이 T551 ④ 밖에도 있으면(작업 0 ③) 같은 꼴의 한 파일 예외를 메인이 결정 줄로 더한다. 규칙 갈래의 테스트라 알릴 파일에.
- **R6 — 봇 띠**: `signs13`은 `chiguild`와 같은 손 · 같은 상대 · 같은 자세 칸이라 36/60 안팎이어야 한다. 크게 다르면 `recipe`의 차례(meet · parry · habit)나 의뢰의 칸을 의심하고 메인이 본다 — 사다리 전에.
- **R7 — 곁의 세라피나 단**: 04의 단이 15일차에 머물러 3막의 곁이 쉬울 수 있다(평균 < 30). 사다리 3. 늦은 단은 217.
- **R8 — 거절 손의 다시 오는 날**: 열쇠가 282 · 284에 다시 온다 — 곁(282)과 같은 날, 284는 늘 해냄 꼬리의 로렌초 날. 판 손이 아니라 207-1에 적기만.
- **R9 — 닫힌 목록 밖의 단언**(203 R6): 실제 일정의 장 수 · 3막 장이 하나라는 전제가 목록 밖에서 떨어지면 구현자는 고치지 말고 보고, 메인이 그 줄만 고치고 결정 줄에.
- **R10 — 노트와 테스트**: C1c의 〔판〕 줄에 경로가 빠지거나 그 파일이 아직 없으면 T424 · `stage_path_gaps`가 떨어진다 — C1c는 C1a 뒤, check 앞.

## 알릴 파일 — 규칙 갈래 · 손맛 갈래 · 도구 · 곁 세션 · 받기

- **규칙 갈래의 테스트**: `tests/flourish_tests.gd`(T551 ④ — `signs_modesto.tres`만 첫 문단에서 · `R09I_RECIPES` 여섯), `tests/overlay_tests.gd`(`R08E_FILES` + `signs_vincenza`), `tests/score_script_tests.gd`(T490 넷 · `ROW_COUNT` 462 — 합칠 때 수를 더한다), 의뢰 트리의 수 282(`provoke_tests.gd` · `sequence_tests.gd` · `timed_tests.gd` 등), `tests/verify.ps1`(`$scripts` · `$extra`의 봇 넷 · 거름 둘), BACKLOG 207-4(T573의 장 곁 날 셈 — 제안).
- **걷기 · 찍기 도구**: `tests/long_frame_tests.gd`, `tests/story_tests.gd`(T233 · T407), `tests/ui_shots.gd`(13장 열), `tests/run_ui_shots.ps1`(`$count` 217 · `$storyShots` · storyfit 종류), `tests/story_save.gd` · `tools/play-story-ch1.ps1`(저장 날 셋).
- **골든**: `tests/golden/story_walk_500.txt`(258일차부터) · `story_walk_100.txt`(frame 칸), UI 장(12장 뒤 상태의 DIFF · 새 셋).
- **데이터**: `data/day_schedule.tres`(장 · 이야기 둘 · 소식 넷 · 1행 — 손으로 합침), `data/commissions/variants/ines_crowd.tres`(`requires_flags`), `tests/twentieth_opponent_tests.gd` 571.
- **표**: `tests/story_tables.gd`(`NEW_FACES` 열 · `CROSSOVER`), `tests/story_screen_tests.gd`(T523), `tests/counter_art_tests.gd`(`NO_PORTRAIT` 마흔) · `stage_tests.gd` · `audio_tests.gd` · `second_opponent_tests.gd`, `tests/chapter_tests.gd`(T486 한 단언 · T653), `tests/impact.psd1`.
- **조합 · 종류**: (관중 앞에서 {meet · parry · habit}, 20)이 진짜 판에 처음 · (첫 피 + 멀리로 물러섬 금지, 04)가 하나. 덤 · 시간 창 0.
- **손맛 갈래 · 받기 `NNNa`**: `opponent_20.tres` · `opponent_04.tres`를 고치지 않았다. 받기가 키멘티의 첫 자세 줄(206-1)을 채우거나 맞받음 · 받아넘김 · 버릇 판정 · `-Meet` · `-Provoke` 봇을 바꾸면 `signs13*` 띠를 다시 잰다(BACKLOG 207-2에 한 줄).
- **곁 세션(그림)**: 206b(키멘티 제 몸 — 실제 일정에 처음 서는 날은 늘 해냄 280일차, 207 파일과 충돌 0 — 3303) · 207b(빈첸차 의뢰인 그림 — `signs_vincenza.tres`의 `client_portrait`와 `counter_art_tests.gd`의 `NO_PORTRAIT` → `PORTRAITS` 한 줄 · `counter-ch13-*` 장 DIFF 없음(곁 장은 찍지 않음)). 모데스토 그림은 그림 갈래 `art-111b`에 있다 — 받기에서 `signs_modesto` · `modesto_playbill` · `leaflet_*`을 함께 `PORTRAITS`로(`counter-ch13-key`가 DIFF).

## 합친 수

| 수 | 앞(206 끝) | 뒤(207 끝) |
|---|---|---|
| tests | 517 | **518**(T653) |
| `ROW_COUNT` | 458 | **462** |
| 의뢰 트리 | 280 | **282** |
| 상대 | 20 | 20 |
| UI | 214 | **217** |
| 이벤트 골든 | 80줄 | 80줄(돌리지 않음) |
| 장 | 12 | **13** |
| `ONE_OFFS` | 54 | 54 |
| 일정 `load_steps` | 463 | **470** |
| 소식(`sched.news`) | n | **n + 4** |
| `NEW_FACES` | 9 | **10** |
| `SAVE_DAYS` | 27 | **30**(279 · 280 · 338) |
| `R09I_RECIPES` | 5 | **6** |
| `R08E_FILES` | m | **m + 1** |
| `NO_PORTRAIT` | 38 | **40** |
| 져 주기 판 | 12 | 12 |
| `R08F_SWAPPED` | 22 | 22 |
| 다음 결정 · 테스트 | 3299 · T653 | **3307~(실행 줄) · T654** |

## 넘기는 것

- **208 · 208c**: 창 271-300의 몫(W의 `walkratio2` 줄). 13장 열쇠 280 · 곁 282가 그 창의 두 자리.
- **211**(14장 — 첫 피 × 젬마): 13장 뒤 소식(이 계획 뒤 13장이 마지막 장이 아니게 되면). 14장 문의 "13장 끝" — 해냄 · 못 해냄 · 거절의 끝 글이 모두 키멘티의 낱장이 광장에 붙은 것으로 끝난다(해냄 — 모데스토가 찍음 · 못 해냄 — 모데스토가 찍음 · 거절 — 키멘티의 손글씨).
- **217**(04 세라피나 늦은 단): 13장 곁(282일차) 뒤.
- **218**(16장 — 키멘티): 놀라움의 복선 "이름은 크게, 판은 작게"(`signs_modesto` 사연 · 해낸 끝 글). BACKLOG 207-3(거절 손은 모데스토가 찍지 않았다). 해낸 끝과 못 해낸 끝 모두 모데스토가 결국 찍는다 — 해냈을 때 달라진 것(구경꾼이 끝 대신 본 칼의 읽기)을 218이 놀라움의 갈래에서 또렷이 한다(design 1회차 권고).
- **222**: `ines_crowd`의 꼬리 자리(문 `chimenti_met`).
- **받기 `NNNa`**: 206-1 · 207-2의 한 줄 · 모데스토 그림.
- **곁 206b · 207b**: 위 "알릴 파일".

## 메인이 대신 고름

| 결정 | 고른 것 | 되돌리기 |
|---|---|---|
| 3299 | 모데스토 · 관중 앞에서 {맞받음 · 받아넘김 · 한 바퀴 받아냄} × 키멘티 1단 · 광장 · 자세 칸 제 값 | 쉬움(의뢰 · 표 한 줄 · 예외 한 줄) |
| 3300 | `min_day` 280(로드맵 276) · 갈래 `answered` → `base` · 증인 줄 0 | 쉬움(칸 하나 · 표 셋) |
| 3301 | 빈첸차 × 세라피나 · 골목 · 첫 피 + 멀리로 물러섬 금지 · 7 · 3 | 쉬움(의뢰 한 벌 · 표 한 줄) |
| 3302 | 12장 뒤 소식 넷(이레네 + 키멘티 S0 · 젬마 옛 동무 · 빈 짝 둘) | 쉬움(파일 넷) |
| 3303 | `NEW_FACES` 20 · `ines_crowd` 문 `chimenti_met` | 쉬움 |
| 3304 | 봇 넷 · 띠 · 사다리(자세 칸만) · 진 판은 띠로 막지 않음 | 쉬움 |
| 3305 | 저장 279 · 280 · 338 · 판 S-L-7 ⑧ | 쉬움 |
| 3306 | T653 · T486 한 단언 · 골든 먼저 · 커밋 셋 | — |

## 사용자 결정 필요

없음 — 단계 · 범위를 넘는 것이 없다. 보류하는 것은 "알림" ①~⑥과 판 S-L-7 ⑧(막지 않음).

## 검토자에게

판정 · 규칙 · 조건 · 일정이 걸리니 둘 다. **design**은 3299(재주 묶음 고름의 까닭 · 12장 끌어내기와의 겹침 · 진 판의 처리 3304) · 3301(곁의 뜻 — 세 간판 · 물러섬 금지가 부두의 셈 · 세라피나의 버릇과 맞는가) · 3302(소식 넷 — 이레네 S0을 12장 뒤에) · "글의 초안"(사연만으로 조건 전부 5297 · 귀띔 첫 문단 · 한 문단 열쇠에 "머리" 없이 키멘티의 두 칼을 말함 · 끝 글 셋이 218의 놀라움과 맞는가 · 울타리 3209 — 키멘티는 누구의 칼도 아님) · "자리 표 대조"(칸 여덟 전부 · 덤 둘) · 판 S-L-7 ⑧. **tech**는 3299의 T551 ④ 예외 한 줄(3076 · 3254의 꼴인가 · `name` 변수) · `R09I_RECIPES`의 열쇠 차례 단언(`got_keys == want_recipe.keys()` — 데이터의 `recipe` 차례와 같아야 함) · 3300(`min_day` 280 · `cameos` 없는 장 파일의 `load_steps` · 일정 일곱 줄) · 3302(`news_problems` ③~⑦ — 방 28 · 다시 오는 날 · 장 끝 표시를 requires/excluded에) · 3303(`twentieth_opponent_tests.gd` 571 · 206b와 충돌 0) · 3304(봇 인자 · `$scripts` · `$extra` · 거름 · `flourish,` 줄의 자리) · 3306(T486 2052 · 2053의 고침 · T653) · 작업 0 ③의 닫힌 목록(203-6 · 204-4 낱말) · ⑧ 로렌초 이웃 날의 읽기 · C1 TURN ⓕ의 `-MinDay 258` · 기대 요약 줄.
