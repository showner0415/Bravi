# 계획 200: 3막의 띠 — 시험용 장 여섯으로 3막 · 엔딩 판의 문을 걸어 고르고, 엔딩 판의 "그날" 줄 상한을 잰다

- 계획 번호 200 · **버전 v1.1**(2026-12-24) · 개발 단계: 6단계(콘텐츠) 안의 메인 스토리 묶음(로드맵 124의 첫 계획). 단계를 넘지 않는다.
- 고침(v1.1 — 메인, 검토 1회차 design APPROVE · tech REVISE): **T1**(새 찍기가 counterfit의 far edge에서 FAIL) → 3230 끝 줄 · 작업 4의 `run_ui_shots.ps1` 칸에 길 (a)(그 장만 far edge 판정을 건너뜀). 비차단: `$count`는 "+1"이 아니라 목록 길이 209 · `endingfit` 줄은 판이 놓인 뒤의 갈고리에서 · 커밋 표 C1 / C3의 `long_frame_tests.gd` 맞춤(tech), 결정 줄 꼴에 잰 바탕(110자 · 40자) · "메인이 대신 고를 것" 4 · 5 · 6 · 8의 뒤집으면 바뀌는 것(design).
- 작업 나무 **`C:\godot\bravi-story120d`** · 가지 `story-130`(HEAD 066aa9f9, 작업 트리 깨끗함). 모든 경로는 이 폴더 기준. 세션 폴더 `C:\godot\bravi`는 읽지도 고치지도 않는다(다른 가지 — 커밋 안 된 판정 작업이 있다). 공용 `origin/main`(5커밋 앞)은 받지 않는다(받기 `NNNa`의 몫 — 3226).
- 차례표 이름 `story200`(`-Turn story200`). 이 세션의 메인은 check를 직접 돌리지 않고 걸음마다 verifier에게 아래 "확인"의 한 명령을 넘긴다.
- 이 계획의 결정 번호는 **3227~3231**, 테스트 번호는 **T482**(T483~T489는 남김 — 3219). 다음 계획은 3232 · T483부터.

## 근거

- **로드맵 124 v2.1** 차례표 297행(범위 · 완료 기준의 원본), 3206(장 여섯 · 곁의 수 · 17장 다시 청함 2 · 사흘), **3207**(날의 띠와 문 — 첫날 250 · 276 · 302 · 328 · 354 · 380, 늦어도 310 · 338 · 366 · 394 · 422 · 450, 뜸 22, 해낸 수 8~12는 200이 고름, 평판 20은 자격만, 매듭 문 2773 꼴 — 14장 1 · 15장 2 · 16장 3 · 17장 4, 12 · 13장 0, 12장 250의 까닭 BACKLOG 130-8), **3208**(막간 손님 판 `adele_agostino_*` 사본 셋에 `excluded_flags ["story.act.3"]`), 3215(ⓒ의 자리 수가 200의 N을 기다림 · 088-4), 3217(3막 비율 목표 · 30일 창 다섯), **3219**(골든 · T236 다시 셈 · 테스트 띠 · `bandfinal` · 203~218의 `bandact` EARLY는 무시), **3223**(엔딩 판 = 17장의 막간 칸 · "그날" 줄 상한의 찍기 — `ProloguePanel.open`에 직접 지은 글, `scripts/` 0줄), 닿는 곳 407행(UI 찍기 — 도구 갈래 알림), 위험 R5.
- **본보기 098**(`docs/plans/098-act2-band.md` 2775 · 2776 · 작업 1~4 · 완료 기준)의 꼴을 3막에 옮긴다. 098이 세운 2막 모드(`act2` · `act2leak`)는 실제 2막 장 여섯이 든 지금 시험용 장을 하나도 붙이지 않는다(`Fixture.with_act2`의 2811 — 실제 장 k개만큼 앞에서 뺌). 3막 모드는 같은 꼴로 따로 세운다.
- **지금 있는 것**(이 나무에서 읽음):
  - `tests/story_walk.gd`: `ACT_BANDS`(33~38행)에 **3막 띠가 이미 있다** — always 첫 장 240~258 · 끝 380~420, half 240~290 · 380~470, declinekey 240~270 · 380~435, fail 240~310 · 380~495(092 2187). `bandact_lines`(756~794행)는 막마다 첫 장 첫날 · 마지막 장 끝 날 줄을 낸다. `ACT2_GATES` · `ACT2_LEAK_KNOTS` · `ACT2_MARK_WINDOW`(844~856행), `act2_gates_table`(860~882행), `act2_schedule`(886~888행), `actslot_lines`(892~922행), `ACT2_RATIO_WINDOWS`(738행 — 마지막 창 241-270), `act2_window_lines`(1109~1144행 — `walkratio2` · `walkgap2`), `act_ratio_lines`(1148~1171행 — `walkratioact`), `band_verdict`(1606행 — 0이면 NEVER), `_act_end_day_of`(1627행).
  - `tests/story_walk_main.gd`: 모드 검사 76~87행, 기본 손 100~111행, 일정 짓기 165~178행, `bandact`는 `-Long`일 때만 222~224행, 비율 창 267~270행.
  - `tests/story_fixture.gd`: `ACT2_CHAPTER_IDS` · `ACT2_SIDE_WAITS` · `ACT2_RETRY`(19~21행), `act2_chapters` · `act2_tales` · `with_act2`(114~183행), `_tale`(318행).
  - `tests/run_story_walk.ps1`: 예 21행, `ValidateSet` 29행, `$Act2Gates` 36 · 78행, 거름 정규식 85행(`band`는 `band,`만 지나므로 `bandfinal`은 따로 넣어야 한다 — 098 T1의 교훈).
  - 막간 손님 판: `data/commissions/variants/adele_agostino_{kept,failed,declined}.tres` 46행 `excluded_flags`(다른 두 11장 끝 표시). 표 `tests/story_tables.gd` 151~153행 `ACT_END_TALES`의 adele · `unended` 줄(`extra_excluded` 없음 — 칸을 단언하는 `tests/chain_tests.gd` 1235~1245행 `_act_end_errors` [②]는 그 칸을 이미 읽는다). 실제 데이터의 표시 목록 단언 `tests/long_frame_tests.gd` 466~469행 T421 ④.
  - T236: `tests/story_tests.gd` 741~868행(① 810~817행의 `marks` — 장 표시 다섯 · `story.act.3`, ④ 860~867행의 실제 셈 — `+ acts.size() + 4 + 1`).
  - 막간 판: `scripts/story/prologue_panel.gd` — `open(parent, text, sign_text)`(28행, 정적 · sign이 비면 day의 작은 글을 가져옴), `PANEL_RECT` 800×520 · `TEXT_FONT` 22 · `SIGN_FONT` 18 · `TEXT_WIDTH` 586 · `SIGN_Y` 340 · `GO_RECT` (476, 412, 280×64) · 글은 판 안 무대(`PrologueStage`, 756×488)의 y 0부터. `scripts/story/story_text.gd`의 `PARAGRAPH_GAP` "\n"(7행) · `INTERLUDE_LINE_LIMIT` 2(48행) · `interlude_text`(84~90행 — 본문 + 줄마다 `PARAGRAPH_GAP`).
  - UI 찍기: `tests/ui_shots.gd` 목록 끝 220~222행(`counter-dice-extra`가 끝), 2막 막간 찍기 `_counter_interlude2_kept`(3209행) · `_ch11_after_day(seen)`(3197행), `_text_bottom`(3228행), `storyfit` 줄 `_story_lines`(3260행~). `tests/run_ui_shots.ps1` 103행 `$count`, storyfit 판정 351~405행.
- **12장 250의 틈**(130-8): 2막 막간 연계 ㉩ `fair_1~3`(233 · 239 · 246) · ㉨ `debt_1~4`(229 · 236 · 243 · 248)의 판이 손의 12장 첫날 앞에 끝나야 한다(3207 — 240이면 두 끝 판이 3막 날에 선다).
- **믿는 바탕**: 131의 `check -Full -Long -UntilDone` `CHECK: OK` **k1-9547545**. 124는 문서뿐이라 check를 돌리지 않았다 — 작업 0의 V0가 다시 잰다. 131의 걷기 · 저장 출력은 `C:\godot\bravi-131-gold\`(나무 밖)에 있다.

## 목표와 범위

이 계획이 끝나면 다음이 확인되어 있다.

1. **3막의 문 표가 걷기로 골라져 결정 줄(3228)이 되었다.** 실제 일정(1 · 2막 열한 장 그대로) 뒤에 붙인 시험용 장 여섯(`ch12`~`ch17`, `act = 3`)으로 손 여섯(`always` · `half` · `halfb` · `fail` · `failhurt` · `declinekey`)의 `bandact` 막 3 줄 둘(첫 장 첫날 · 끝)과 새 엔딩 줄 `bandfinal`이 `ACT_BANDS` 3막 띠 안이다.
2. **3막 매듭 문(2773 꼴)이 1 · 2막 매듭을 새지 않는다.** 3막 매듭이 0인 손이 매듭 칸을 단 14~17장을 `latest`로만 연다(`walkvia`), 첫날은 늦어도의 사슬이다.
3. **2막 막간 손님 판이 3막 첫 장에서 끝난다**(3208). 사본 셋에 `excluded ["story.act.3"]`, 시험용 3막 걷기에서 손 여섯 모두 12장 첫날 앞에 그 판을 만나고 그 뒤에는 서지 않는다. 실제 일정에는 3막 장이 없으므로 100일 · 500일 골든은 **SAME이 기대**다(로드맵의 "막간 손님 판 칸만 다름"보다 좁다 — 다르면 그 세 판의 칸만이어야 한다).
4. **12장 250의 틈**(130-8): 손 여섯 모두 ㉨ ㉩의 판이 12장 첫날 앞에 섰다(3229).
5. **T236이 3막을 센다**(3219): 장 17 · 막 셋 · 막간 표시 셋 · 3막 어림을 더한 최악 무리가 상한 안 — PASS.
6. **3막 30일 창의 바탕**(3217): 지금 일정(3막 판 0)의 창 241-270 · 271-300 · 301-330 · 331-360 · 361-390 `walkratio2` · `walkgap2`와 시험용 걷기의 `walkratioact` 막 3이 손마다 재어져 결정 줄(3231)이 되었다 — 3막 계획들이 이 바탕 위에 판을 더한다.
7. **엔딩 판의 "그날" 줄 상한 N(2~8)과 화면 자리**(3223)가 막간 판 UI 찍기 하나로 재어져 결정 줄(3230)이 되었다. 찍은 판의 글에 줄 여덟이 다 들었다는 단언이 통과했다. 201의 ⓒ 배정과 BACKLOG 088-4의 닫음이 이 N을 받는다.
8. `OLD14` 42일 골든 셋 · 100일 골든 셋 SAME.

**범위 밖**: 실제 장 파일(`chapter_12`~`chapter_17`)과 그 글(203부터), `prologue_panel.gd` · `story_text.gd`의 상한 · 자리 고침(221 — 이 계획은 재기만), `-Mode only17` · `ch17limit`(220), 3막 꼬리(204), 3막 연계 id(208 · 213 · 216 — 이 계획의 매듭 id는 판 없는 시험용 `t3a`~`t3d`뿐, fixture에만), 걷기의 `walksum` `ch5=` · `ch11` 끝 칸 · `ending=` · `bandend` · `band,<손>,end`(3막 모드에서는 목록의 마지막 장 17장을 앞 막 한도에 대므로 **읽지 않는다** — 098 2775와 같다), 3막의 `walkactslot`(표시 문 달린 판의 몫은 3막 연계 계획이 제 걷기로 잰다).

## 설계 결정

**3227. 3막 걷기의 길 — 실제 1 · 2막 뒤에 시험용 장 여섯**(**메인이 대신 고름**, 되돌리기 쉬움 — 도구 · fixture만)
- 새 모드 둘: `-Mode act3`(띠 재기 — 문은 평판 · 해낸 수 · 날만), `-Mode act3leak`(새는지 재기 — 14~17장의 `requires_knots`에 **판 없는 시험용 연계 id**, `min_knots` = 그 수). 둘 다 실제 일정 그대로(실제 열한 장 · 이야기 · 연계 · 2막 막간을 다 든 채) 그 뒤에 시험용 장을 붙인다. 실제 3막 장이 k개 들면 시험용 앞 k개를 뺀다(2811 꼴 — 203부터 장 계획이 같은 모드로 잰다).
- 시험용 장은 `tests/story_fixture.gd`에만 있다(실제 `data/`에 안 들어 T403을 거치지 않는다 — 097 T3). id `ch12`~`ch17`, `act = 3`, 열쇠 `key12`~`key17`(이름만 있는 상대), 곁은 3206의 "0~1" · "+1"을 **위 끝**으로 — `ch12`~`ch16` 곁 하나씩(`chapter_wait_days` 2), `ch17` 곁 없음(1579). `ch17`만 다시 청함 2 · 사흘(3206), 막간 제목 `interlude_title = "시험 엔딩"`(엔딩 판 = 17장의 막간 칸 — 3223, 걷기의 `walkinterlude` 줄이 막 3 끝에도 서게).
- 문 표는 `tests/story_walk.gd`의 상수 `ACT3_GATES`, 매듭 id는 `ACT3_LEAK_KNOTS`(`ch14` `[t3a]` · `ch15` `[t3a, t3b]` · `ch16` `[t3a, t3b, t3c]` · `ch17` `[t3a, t3b, t3c, t3d]`). 고르는 동안 `-Act3Gates 'ch12=20/12/250/22/310,…'`(칸 차례 rep/done/day/gap/latest, N 12~17)로 덮어쓴다.
- 두 모드는 `-Long`과만 돈다. `-WriteGolden` · `-CheckGolden` · `-NoStory` · `-Gates` · `-Old14` · `--act2-gates`와 함께 못 쓴다. 기본 손은 frame과 같은 여섯.
- **엔딩 줄 `bandfinal,<손>,<날>,<아래>-<위>,OK|EARLY|LATE|NEVER`**(골든 밖, `-Long`일 때 모든 모드): 상수 `FINAL_ACT := 3`. 일정에 `act == FINAL_ACT`인 장이 없으면 줄이 없다(그래서 base · act2의 출력은 한 줄도 늘지 않는다). 날 = 그 막의 마지막 장이 끝난 날 + 1(엔딩 판이 서는 아침 — 3223), 안 끝났으면 0(NEVER). 띠 = `ACT_BANDS[<손 열쇠>][3]["end"]`(2163의 엔딩 380~420 · 470 · 435 · 495). 3219의 꼴에 `bandend`처럼 띠 칸 하나를 더했다(기존 줄의 칸은 0 변경). 203~218 사이에는 마지막 3막 장이 17장이 아니라 EARLY로 찍힌다 — `bandact`와 같이 무시(3219), 엔딩 띠는 221부터 본다.
- **3막 30일 창**: 상수 `ACT3_RATIO_WINDOWS := [["271-300", 271, 300], ["301-330", 301, 330], ["331-360", 331, 360], ["361-390", 361, 390]]`를 `ACT2_RATIO_WINDOWS` 줄 다음에 같은 함수(`act2_window_lines`)로 낸다(241-270은 이미 있다 — 3217의 "다섯"). 창 끝이 걸은 마지막 날 뒤면 줄이 없으니 42일 · 100일 걷기의 출력은 그대로다.

**3228. 3막 장의 문 표**(3207의 값을 걷기로 굳힘 — **값은 작업 4가 채운다**, 출발값은 아래)

| 장 | 평판 | 해낸 수(앞 장이 끝난 뒤) | `min_day` | `gap_days` | `latest_day` | 매듭(2773 꼴 — `ACT3_LEAK_KNOTS`의 수) |
|---|---|---|---|---|---|---|
| 12장 | 20 | 12 | 250 | 22 | 310 | 0 |
| 13장 | 20 | 12 | 276 | 22 | 338 | 0 |
| 14장 | 20 | 12 | 302 | 22 | 366 | 1 |
| 15장 | 20 | 12 | 328 | 22 | 394 | 2 |
| 16장 | 20 | 12 | 354 | 22 | 422 | 3 |
| 17장 | 20 | 12 | 380 | 22 | 450 | 4 · 다시 청함 2 · 사흘 |

- 해낸 수 출발값 12는 2막이 고른 값(2776 — 10과 장 첫날이 같았다)이고 3207 범위 8~12의 위 끝이다.
- 고르는 규칙(차례대로 — 2776의 꼴): ① 날 칸은 3207 그대로 두고 해낸 수만 고른다. ② 출발값으로 손 여섯의 `bandact` 막 3 줄 둘과 `bandfinal`이 모두 OK이고 `always` · `declinekey`의 12~17장 `walkvia`가 모두 `gates`면 그대로 둔다. ③ `half`나 `halfb`가 12~17장 가운데 하나라도 `latest`로 열거나 LATE면 10, 그래도면 8로 내린다. ④ 날 칸을 고쳐야만 띠에 드는 손이 있으면 그 장의 `min_day`를 ±4 안에서 옮기고 까닭을 결정 줄에 적는다. ±4로도 안 되면 가장 가까운 표를 적고 위험 R3로(값은 임시 — 장 계획 203~220이 제 걷기로 다시 고친다). 띠 자체(`ACT_BANDS`)는 고치지 않는다.
- 매듭 칸은 실제 장 계획(211 · 215 · 218 · 220)이 3막 연계 id를 적는다.

**3229. 2막의 끝을 3막 첫 장에서 닫음 — 막간 손님 판 · 12장 250의 틈**(3208 · BACKLOG 130-8, 값은 작업 4가 채운다)
- 막간 손님 판 사본 셋의 `excluded_flags` 끝에 `"story.act.3"`(앞의 두 11장 끝 표시는 그대로 — 2758 · 098 C1의 꼴). 표의 adele · `unended` 줄에 `"extra_excluded": ["story.act.3"]` — `_act_end_errors` [②]가 이미 읽는 칸이라 테스트 코드는 0줄.
- 시험용 3막 걷기(W1)에서 잰다: 손마다 그 판이 `front` 칸에 선 날(12장 첫날 앞에 하나 이상, 첫날부터 0), ㉨ ㉩의 판(`fair_1~3` · `debt_1~4`)이 `front`에 선 마지막 날과 12장 첫날의 틈, `walkchain`의 `fair` · `debt` 매듭 날. 결정 줄의 꼴: "손마다 12장 첫날 · 막간 손님 판의 날 수 · ㉨ ㉩ 마지막 날 · 틈".
- **틈이 0 이하인 손**(그 판이 12장 첫날 이후에도 섬): 메인이 대신 고른다 — 12장 `min_day` +4(254)로 한 번 다시 재고(3228 ④와 같은 재기 안에서), 그래도 남으면 250 그대로 두고 BACKLOG 200-1 "㉨ ㉩의 끝 판 글이 3막 날에도 맞게(막에 기대지 않는 글) — 209가 끝 표시 판과 함께 본다". 되돌리기 쉽다(장 파일 칸 하나).

**3230. 엔딩 판의 "그날" 줄 상한 N과 화면 자리**(3223 — **값은 작업 4가 채운다**, 이미지 판정은 하위 에이전트)
- **찍기** `counter-ending-lines`(UI 목록 끝, 찍기 수 +1): `_ch11_after_day(true)`(2막 막간 판을 이미 본 카운터 — 제 판이 서지 않음)를 띄운 뒤 `ProloguePanel.open(<카운터 루트>, <글>, <작은 글>)`에 **직접 지은 글**을 넘긴다. 글 = 본문 3문단(각 110자) + `PARAGRAPH_GAP` + "그날" 줄 여덟(각 40자, 줄마다 `PARAGRAPH_GAP`) — `interlude_text`와 같은 이음. 작은 글 = 실제 11장(`unended`)의 `interlude_sign`(지금 가장 뒤 막간의 작은 글). `StoryText.interlude_text` · `interlude_lines_for` · 카운터 흐름은 타지 않는다(상한 2에서 잘려 둘만 그리고도 통과한다 — 124 T4). 실제 장 파일 0 · `scripts/` 0줄.
- **단언(T4)**: `PrologueText`의 글에 줄 여덟과 본문 세 문단이 모두 들었는가 — 하나라도 없으면 `push_error`(러너 FAIL). 찍기 전에 화면에 `ProloguePanel`이 이미 있으면 `push_error`(겹친 판).
- **재기 — `endingfit` 줄 여섯**(러너가 수 · 꼴만 보고 맞음은 판정하지 않는다 — 겹침이 재려는 값이라서): 무대 좌표(글 위 y 0), 높이는 `Ui.add_wrapped`와 같은 글꼴 · 폭 586의 줄바꿈 높이(구현은 `font.get_multiline_string_size` 또는 판 밖의 보이지 않는 잴 칸 — 아래 check 줄로 맞는지 스스로 견준다).
  - `endingfit,body,<본문 3문단 높이>,<본문 2문단 높이>`
  - `endingfit,<A|B|C|D>,<본문 3문단일 때 드는 N 최대(0~8)>,<본문 2문단일 때 N 최대>,<한도 px>,<본문 3문단 + 줄 여덟의 높이>` — 자리 넷:
    - **A 지금**: 본문 + 줄이 한 글(22), 작은 글은 `SIGN_Y` 340 — 한도 = 340 − 8.
    - **B 작은 글을 아래로**: A와 같되 작은 글을 버튼 바로 위로 — 한도 = `GO_RECT` 위 412 − 8 − 작은 글 높이 − 8.
    - **C 줄 글꼴을 줄임**: B의 자리에 줄만 `SIGN_FONT` 18의 둘째 칸으로(본문 22 높이 + 줄 18 높이).
    - **D 두 쪽**: 첫 쪽 본문(A의 한도), 둘째 쪽 줄만(22, A의 한도) — N은 둘째 쪽에 드는 수, 본문이 첫 쪽에 안 들면 0.
    - "드는 N"은 본문 + 앞 N줄의 높이 ≤ 한도인 가장 큰 N(본문만으로 넘으면 0).
  - `endingfit,check,<A의 셈으로 본 줄 여덟 높이>,<실제 PrologueText의 _text_bottom − 글 위>` — 둘의 차가 줄 높이 하나(22 글꼴의 줄 높이)를 넘으면 B~D의 셈은 믿지 않는다(아래 ⑦).
- **이미지 판정**: verifier가 창 모드로 그 한 장을 찍어(작업 4 W4) 새 하위 에이전트(`sonnet`)가 본다 — 본문 · 줄 · 작은 글 · 버튼 · 칼집이 겹치는 곳, 판 밖으로 나간 글, 몇째 "그날" 줄부터 작은 글 · 버튼 · 판 끝에 닿는지. 메인은 판정 줄만 받는다.
- **고르는 규칙**(**메인이 대신 고름** — 앞에서부터 처음 맞는 것): ① A의 3문단 N = 8 → N 8 · 자리 A(221은 상수 하나). ② B, C 차례로 3문단 N = 8 → 그 자리(221의 코드 몇 줄 — 작은 글의 자리 · 둘째 칸). ③ A, B, C 차례로 2문단 N = 8 → 그 자리 + **엔딩 판 본문 2문단 상한**(221이 글을 2문단으로 쓰고 단언). ④ D의 3문단 N = 8 → 두 쪽(221의 코드 몇 줄 — 새 칸 · 새 화면 0의 울타리 3209 안에서, 같은 판의 "다음" 단추 하나). ⑤ 그 밖: 여덟 후보(A3 · B3 · C3 · A2 · B2 · C2 · D3 · D2 차례) 가운데 N이 가장 큰 것(같으면 앞의 것), N ≥ 3일 때. ⑥ 가장 큰 N ≤ 2 → **N 2 그대로**(지금 틀), 그날의 사람은 ⓐ · ⓑ · ⓓ · 후일담 · S4로(3223), 088-4는 열어 두고 221로. ⑦ check 줄이 어긋났거나 이미지 판정이 A의 수와 둘 이상 다르면 B~D는 "재지 못함"으로 두고 A만으로 ①~⑥을 고른다(A의 N은 이미지가 본 수).
- 결정 줄의 꼴: "N = n · 자리 X(본문 문단 상한 m) · **잰 바탕 = 본문 문단 110자 · 줄 40자 — 221의 글 상한이다(문단 · 줄이 이보다 길면 N을 다시 잰다)** · 3215 ⓒ의 자리 수 = 17장 증인 줄 끝마다 2 + n · 088-4 닫음(n ≥ 3) / 열어 둠(n = 2) · 221은 이 상한 · 자리로 짓고 다시 찍는다(B~D는 셈뿐이라 221의 찍기가 첫 눈 확인)".
- **storyfit 표에 넣지 않는다**(124 차례표의 "storyfit 표"와 다름): 이 찍기는 줄 여덟을 일부러 다 넣어 넘침을 재는 장이라, prologue storyfit 판정(글 바닥 ≤ 작은 글 위 − 8)에 넣으면 재려는 값이 곧 FAIL이 된다. `$knownFit`(오늘 넘치는 장 — 판정을 늦추지 않음)도 뜻이 달라 쓰지 않는다. 대신 러너가 `endingfit` 줄 수(여섯) · 꼴만 판정한다. 221이 고른 자리로 다시 찍는 장은 storyfit에 넣는다.
- **counterfit의 far edge 판정도 이 장만 건너뛴다**(v1.1 — tech T1): 러너(`run_ui_shots.ps1` 327~347행)는 `counter-*` 장마다 counterfit 줄 하나를 요구하고 9번째 칸(`_far_edge` — 루트 아래 모든 Label · Button의 바닥)이 720을 넘으면 "far edge"로 FAIL한다. `PrologueText`는 컨테이너 밖의 줄바꿈 Label이라 줄 여덟을 다 넣으면 바닥이 720을 넘는다 — 재려는 넘침이 곧 FAIL이 된다. 그래서 러너가 `counter-ending-lines`의 counterfit 줄은 **그대로 세되**(줄 수 판정 330행은 그대로 — 이름을 `counter-` 밖으로 바꾸지 않는다) far edge 판정 한 칸만 건너뛴다(그 줄에 까닭 주석 — "plan 200: overflow is what this shot measures", 그 장의 다른 칸 판정은 그대로). `ui_shots.gd`의 `_far_edge`는 고치지 않는다. 221이 다시 찍는 장에는 이 건너뜀을 쓰지 않는다.
- `endingfit` 줄은 판이 놓인 뒤의 갈고리(`_story_lines`가 도는 자리 — `ui_shots.gd` 319행 근처)에서 찍는다(레이아웃이 끝난 뒤의 값 — check 줄의 견줌이 덜 흔들린다).

**3231. T236의 3막 셈 · 3막 30일 창의 바탕**(3219 · 3217 — 값은 작업 4가 채운다)
- T236 ①의 최악 무리: 장 표시(가장 긴 꼴의 `story.done.…` · `story.end.….declined`)를 다섯에서 **열일곱**(1~17장)으로, 막 표시 `story.act.1` · `.2` · `.3`(지금은 `.3` 하나). 막간 표시 셋은 `_budget_group`에 이미 있다.
- T236 ④의 실제 셈: `+ acts.size() + 4 + 1`의 4(story. 넷 — tally · prologue · oath_bent + 막간 하나일 때의 셈)를 `3 + acts.size()`(막마다 막간 하나)로. 지금 막 둘이면 합이 1 는다.
- T236 ⑤(새 — 3막 어림): ④의 합 + 장 6 × 2 + 막 1 + 막간 1 + 3막 이야기 어림 160 × 2 + 3막 의뢰 표시 어림 160 ≤ 상한의 절반(2048). 어림 160은 3217의 손으로 짠 판 ~80~87 + 꼬리 `tail_e*` · `tail_f*` 열넷 + 장 이야기 · 사본 · 연계 표시를 넉넉히(지금 일정의 이야기 206은 1 · 2막 합). 줄 `T236 ACT3,<합>,<절반>`을 `T236 FLAGS` 다음에.
- 30일 창의 바탕: W3(base `-Long`)의 창 다섯 `walkratio2` · `walkgap2`(손마다)와 W1의 `walkratioact,<손>,3`을 결정 줄에 적는다 — 3막 판 0인 지금의 값이다. 3217의 목표(3막 창 20% · 30일 창 18/90 · `walkgap2` 4 이하)는 3막 계획들의 몫이고 이 계획은 재기만.

## 작업 목록

차례: 작업 0 → 1 · 2 · 3 · 4(구현자 한 번) → V1 → 커밋 C1~C4 → 작업 5(걷기 · 찍기 · 고름) → 작업 6(값 · 문서) → V3 → C5. 구현자(Sonnet)는 Edit로만 고치고 다시 읽지 않으며, 이 나무는 세션 폴더 밖이라 **고칠 범위를 먼저 한 번 Read**한다. 30KB 넘는 파일(`story_walk.gd` · `ui_shots.gd` · `story_tests.gd` · `long_frame_tests.gd`)은 아래 줄 범위 · 함수 이름만 읽는다. 적힌 파일 밖은 고치지 않고 보고만 한다. Godot · 커밋은 하지 않는다.

### 작업 0 — 번호 · 바탕(메인 · verifier)

1. Grep 한 줄씩(보고서 2번에): `docs/DECISIONS.md`에 3227~3231이 비었는가 · `tests/`에 `"T482"`가 없는가 · `tests/`에 T650~T699가 0건인가(BACKLOG 116a-5를 이 줄로 닫음 — 3219) · `tests/run_ui_shots.ps1` 103행 `$count`(198)와 check 요약의 `UI 208`이 어떻게 맞물리는지(구현자가 +1을 어느 수에 둘지 — 작업 4).
2. **V0**(verifier — 아래 "확인" V0). 기대 `CHECK: OK` · `godot runs 0`(131 뒤 문서만 바뀜). `godot runs`가 0이 아니면 까닭(바뀐 파일 목록)을 받아 보고서 2번에 적고, OK면 그 열쇠를 200의 바탕으로 삼는다.
- 완료: V0 `CHECK: OK`, Grep 넷.

### 작업 1 — 막간 손님 판의 끝(3229 · 3208) → C1 · 구현자

| 파일 | 고칠 것 |
|---|---|
| `data/commissions/variants/adele_agostino_kept.tres` · `_failed.tres` · `_declined.tres` 46행 | `excluded_flags`의 끝에 `"story.act.3"`. 다른 줄 0 |
| `tests/story_tables.gd` 151~153행(adele · `unended` 줄) | `"extra_excluded": ["story.act.3"]`. 136행 머리 주석은 그대로(이미 칸을 설명함) |
| `tests/long_frame_tests.gd` 466~469행 T421 ④ | 기대 목록의 `"story.act.2"` 다음에 `"story.act.3"`, 466행 주석 끝에 "+ 200 3229의 2막 막간 손님 판 `story.act.3`" |

- 완료: V1 — T440 · T421 · T192 PASS, `storygold100` · `storygold500` SAME(실제 일정에는 `story.act.3`이 서지 않는다).

### 작업 2 — T236 3막 셈(3231) → C2 · 구현자

`tests/story_tests.gd` 741~868행만.
- 743행 근처에 상수 `PLANNED_CHAPTERS := 17` · `PLANNED_ACTS := 3` · `ACT3_TALE_GUESS := 160` · `ACT3_FLAG_GUESS := 160`(한 줄 주석 "3231 — 124의 3막 장 여섯 · 손으로 짠 판 어림").
- ① 811 · 815행의 `for i in 5` → `for i in PLANNED_CHAPTERS`, 817행 `marks.append("story.act.3")` → 1~`PLANNED_ACTS`의 `StoryLine.act_flag(n)`(또는 같은 글). 819행 주석의 "장 표시 5"를 "장 표시 17"로.
- ④ 863행의 `+ acts.size() + 4 + 1` → `+ acts.size() + (3 + acts.size()) + 1`, 848행 주석을 "story. 셋 + 막마다 막간"으로.
- ⑤ ④ 다음: `var total3 := total + (PLANNED_CHAPTERS - schedule.chapters.size()) * 2 + (PLANNED_ACTS - acts.size()) * 2 + ACT3_TALE_GUESS * 2 + ACT3_FLAG_GUESS`(장 open|done + end · 막마다 act + 막간), `print("T236 ACT3,%d,%d" % [total3, half])`, `_expect(errs, total3 <= half, "[⑤] 3막 어림 %d가 상한의 절반 %d를 넘는다" …)`. 실제 장이 17이 되면 앞 두 항이 0이 되어 ④와 같아진다.
- `print("T236 FLAGS …")`의 칸 차례는 그대로.
- 완료: V1 — T236 PASS, `T236 FLAGS` · `T236 ACT3` 두 줄(값은 결정 3231에).

### 작업 3 — 3막 걷기의 길(3227) + T482 → C3 · 구현자

| 파일 | 고칠 것 |
|---|---|
| `tests/story_fixture.gd` 19~21행 · 114~183행 뒤 | 상수 `ACT3_CHAPTER_IDS`(`ch12`~`ch17`) · `ACT3_SIDE_WAITS`(`ch12`~`ch16` `[2]`, `ch17` `[]`) · `ACT3_RETRY`(2 · 3) · `ACT3_FINAL_TITLE := "시험 엔딩"`. `static func act3_chapters(gates: Dictionary, knots: Dictionary) -> Array[StoryChapter]`(`act2_chapters`와 같은 꼴, `act = 3`, 제목 "시험 %d장", 열쇠 `key%d` · 곁 `side%d_%d`, 마지막 장만 다시 청함 칸 · `retry_paragraphs` · `interlude_title = ACT3_FINAL_TITLE`), `static func act3_tales(chapter_list) -> Array[TaleData]`(`act2_tales` 꼴, 의뢰인 "의뢰인 %d"), `static func with_act3(base, gates, knots) -> DaySchedule`(`with_act2` 꼴 — 실제 3막 장이 k개면 시험용 앞 k개를 뺌, 받은 일정은 고치지 않음). 시험용 연계 id(`t3a`~`t3d`)의 판은 짓지 않는다. 2막 함수 · 상수는 0줄 |
| `tests/story_walk.gd` | ① 856행 뒤: `ACT3_GATES`(3228 출발값, `ACT2_GATES`와 같은 칸 차례) · `ACT3_LEAK_KNOTS`(3227) · `FINAL_ACT := 3`. ② 922행(`actslot_lines` 끝) 뒤: `static func act3_gates_table(spec, errs) -> Dictionary`(`act2_gates_table` 꼴, N 12~17, 틀린 낱말은 "틀린 3막 문 덮어쓰기 … (chN=a/b/c/d/e, N 12~17)"), `static func act3_schedule(base, leak, spec, errs) -> DaySchedule`(`Fixture.with_act3`에 표와 leak이면 `ACT3_LEAK_KNOTS`). ③ 794행(`bandact_lines` 끝) 뒤: `static func bandfinal_lines(hand: String, summary: Array[Dictionary], chapters: Array) -> PackedStringArray`(3227의 꼴 — `band_key`가 빈 손 · 막 3 장 없음 · 빈 요약은 줄 없음, 날 = `_act_end_day_of(summary, FINAL_ACT)` + 1(0이면 0), 판정 `band_verdict`). ④ 738행 다음: `ACT3_RATIO_WINDOWS`(3227) |
| `tests/story_walk_main.gd` | 2~5행 머리 주석에 `act3` · `act3leak` · `-Act3Gates` · `bandfinal` 한 줄. 인자 `--act3-gates=`(41 · 64행 꼴). 76~77행 모드 목록에 둘, `act3_mode` — `-Long`만 · `-Old14` 금지 · `--act3-gates`는 두 모드에서만 · `--act2-gates`와 함께 못 씀(79~87행 꼴, `_fail` 한 줄씩). 100~111행 기본 손: `mode == "frame" or act2_mode or act3_mode`. 171~178행 뒤에 `elif act3_mode:` — `Walk.act3_schedule(real, mode == "act3leak", act3_gates, errs)`(errs면 `_fail`), 덮어쓰기면 `INFO,act3gates,<명세>`. 222~224행 `if long_walk:` 안 `bandact_lines` 다음에 `bandfinal_lines`. 269~270행 다음에 `Walk.act2_window_lines(hand, rows, Walk.ACT3_RATIO_WINDOWS)` |
| `tests/run_story_walk.ps1` | 29행 `ValidateSet`에 `act3` · `act3leak`, 매개 `[string]$Act3Gates = ''` → `--act3-gates=<값>`(빈 값이면 안 넘김, 78행 꼴), 85행 정규식의 `bandact` 다음에 `bandfinal`, 21행 아래 예 두 줄(`-Mode act3 -Long` · `-Mode act3leak -Long -Hands always,half`) |
| `tests/long_frame_tests.gd` | 25행(T480) 다음 등록에 **T482** "3막 걷기의 길(200 3227): act3_schedule · 새는지 재기의 매듭 · act3_gates_table · bandfinal_lines", 함수는 `t480_only11_walk` 뒤. ① `Walk.act3_schedule(real, false, "", errs)` — 장 = 실제 열한(같은 객체) + 여섯(`ch12`~`ch17`, `act` 3, 문 칸 = `ACT3_GATES`, 곁 수 = `ACT3_SIDE_WAITS`, `ch17`만 다시 청함 2 · 3 · `interlude_title` 비지 않음), `StoryLine.act_problems` 빔, 받은 일정의 장 · 이야기 수 그대로 ② leak 사본 — 14~17장 `requires_knots` = `ACT3_LEAK_KNOTS` · `min_knots` = 그 수, 12 · 13장 빔, 일정의 어느 이야기도 `chain`이 `t3a`~`t3d`가 아님 ③ `StoryLine._knots_toward(16장, <실제 일정 이야기의 연계 id 전부>)`.x == 0(1 · 2막 매듭이 새지 않음), 그 목록에 `t3a`~`t3c`를 더하면 x == M ④ `act3_gates_table("ch12=20/8/250/22/310")`가 12장만 바꿈 · `"ch11=…"` · `"ch12=1/2/3"`은 errs ⑤ `bandfinal_lines` — 막 3 마지막 장 `end_day` 390인 지은 요약의 `always`는 `bandfinal,always,391,380-420,OK`, `end_day` 0이면 `NEVER`, 막 3 장이 없는 요약 · 손 `calm`은 줄 없음 ⑥ 막 3 장 하나를 더한 지은 바탕에 `with_act3`를 대면 시험용 장이 다섯(`ch13`~`ch17`) |

- base · frame · only5 · only11 · act2 · act2leak의 줄은 바뀌지 않는다 — 다만 `-Long` 걷기에 `walkratio2` · `walkgap2` 창 넷의 줄이 손마다 늘어난다(골든 밖).
- 완료: V1 — T482 · T452 · T480 PASS, `storygold` · `storygold100` SAME.

### 작업 4 — 막간 판 UI 찍기(3230) → C4 · 구현자

| 파일 | 고칠 것 |
|---|---|
| `tests/ui_shots.gd` | 목록 끝(222행 `counter-dice-extra` 다음)에 주석 "계획 200 C4: 엔딩 판 '그날' 줄 상한 재기(결정 3230) — 목록 끝" + `["counter-ending-lines", _counter_ending_lines]`. 함수는 3224행(`_closing_interlude2_kept` 끝) 뒤에: `_counter_ending_lines()` — `_ch11_after_day(true)` · `_screen(Session.COUNTER_PATH, day)`, 화면에 `ProloguePanel`이 있으면 `push_error`, 글 짓기(아래), `ProloguePanel.open(<_screen이 띄운 카운터 루트 Control>, text, sign)`, 단언(3230), `endingfit` 여섯 줄, 설명 글 "카운터: 엔딩 판 재기 — 본문 3문단 × 110자 + '그날' 줄 8 × 40자를 직접 지어 넘김(200 3230)". 글 짓는 도움 함수 `_ending_body(paragraphs: int) -> PackedStringArray`(문단마다 정확히 110자 — 띄어쓰기 든 한국어 문장을 되풀이해 자름, 문단마다 머리 낱말을 달리 함) · `_ending_lines() -> PackedStringArray`(줄마다 정확히 40자, 머리 "그날 %d —"로 서로 다름). 높이 셈 도움 함수 하나(3230 — 22 · 18 글꼴, 폭 `ProloguePanel.TEXT_WIDTH`, 상수는 `ProloguePanel`의 것을 읽고 숫자를 다시 적지 않음). `_story_lines`(3260행)의 장 목록에는 **넣지 않는다**(3230 끝) |
| `tests/run_ui_shots.ps1` | 31행 다음에 머리 주석 한 줄("Plan 200 C4 added one counter shot: counter-ending-lines (… shots in all; not a storyfit shot — it prints six endingfit lines that are counted, not judged)"). 103행 `$count`를 **목록 길이 209**(지금 목록 208장 + 1 — 적힌 198은 낡은 값이라 "+1"로 199를 만들지 않는다. `-Filter` 없는 직접 실행까지 맞게)로. **counterfit 판정(327~347행)에서 장 이름이 `counter-ending-lines`이면 far edge 칸(`[int]$cp[8] -gt 720`) 판정만 건너뜀**(3230 끝 — 까닭 주석 한 줄, counterfit 줄 수 · 다른 칸은 그대로). storyfit 판정 뒤(405행 근처)에: `-Filter`가 없거나 그 장이 돈 실행이면 `^endingfit,` 줄이 여섯 · 첫 칸 차례 `body` · `A` · `B` · `C` · `D` · `check` · 칸이 모두 정수인지 판정(어기면 `$reasons`), `RESULT` 줄의 노트에 "endingfit 6 lines" |

- 바뀌는 파일은 이 둘뿐 — `scripts/` 0줄(`prologue_panel.gd` · `story_text.gd` 그대로).
- 완료: V1 — UI 단계 OK(ERROR 0 — 줄 여덟 단언 통과, `endingfit` 여섯), UI 수 +1(208 → 209).

### 작업 5 — 걷기 · 찍기 재기와 고름(verifier가 돌리고 메인이 고름) → C5의 값

메인이 차례를 받은 뒤 verifier 한 번에 아래 넷(명령 하나씩, 출력은 UTF-8 파일로 `C:\godot\bravi-200-walk\`, 돌려줄 것은 적힌 줄만 — 명령은 "확인" W1~W4):

| 걸음 | 돌려줄 줄 |
|---|---|
| W1 띠(`act3`) | 손마다 `walkchap` 12~17장 · `walkvia` 12~17장 · `bandact` 막 3 줄 둘 · `bandfinal` · `walkknot` 마지막 줄 · `walkinterlude` 막 3(17장 뒤) · `walkratioact,<손>,3` · `walkchain` 줄 가운데 `fair` · `debt` · `walk,` 줄 가운데 **9번째 칸(`front`)**에 `adele_agostino_`가 든 날(손마다 날 목록과 수 — 0이면 0) · 9번째 칸에 `fair_1`~`fair_3` · `debt_1`~`debt_4`가 든 마지막 날(손마다) |
| W2 새는지(`act3leak`, always · half) | `walkchap` 12~17장 · `walkvia` 12~17장 · `walkknot` 마지막 줄 |
| W3 바탕(`base -Long`) | 손마다 `walkchap` 1~11장 · `bandact` 막 1 · 2 · 창 241-270 · 271-300 · 301-330 · 331-360 · 361-390의 `walkratio2` · `walkgap2` · 그리고 `C:\godot\bravi-131-gold\`에 131의 base `-Long` 출력이 있으면 새 창 줄을 뺀 나머지가 같은지(SAME / 다른 줄 수) |
| W4 찍기(창 모드) | `RESULT` 줄 · `endingfit,` 여섯 줄 · PNG 경로 |

- 9번째 칸 Grep 꼴(098 T2): `^walk,([^,]+),(\d+),(?:[^,]*,){5}([^,]*)` 의 셋째 무리에서 `adele_agostino_` / `(?:^|\|)(?:fair_[1-3]|debt_[1-4])/`. 뒤의 `returned` · `pushed` · `deferred` 칸은 세지 않는다.
- **이미지 판정**: W4의 PNG 경로를 새 하위 에이전트(`sonnet`)에 주고 묻는다 — "① 본문 세 문단 · '그날' 줄 · 작은 글 · '문을 연다' 단추 · 칼집이 서로 겹치는 곳(무엇과 무엇이, 어느 줄부터) ② 판(800×520) 밖으로 나간 글 ③ 작은 글 · 단추에 닿지 않고 다 읽히는 '그날' 줄이 몇째까지인가(0~8) ④ 글자가 잘리거나 한 줄로 늘어난 곳". 판정 줄 넷만 받는다. 메인은 PNG를 Read하지 않는다.
- 메인이 3228 · 3229 · 3230의 규칙으로 고른다. 문 표를 바꿔 볼 것이 있으면 verifier를 한 번 더(5분 안이면 SendMessage, 아니면 새로) — `-Mode act3 -Long -Act3Gates '<명세>'`를 표마다 하나, 많아야 셋. 재기는 두 번까지, 그 뒤에도 띠 밖이면 위험 R3.
- 완료: 아래 "완료 기준"의 W 줄이 모두 맞고 3228~3231의 값이 정해졌다.

### 작업 6 — 값 · 문서(값은 구현자, 문서는 메인) → C5

- 문 표가 출발값과 다르면 구현자가 `tests/story_walk.gd`의 `ACT3_GATES` 칸만(다른 줄 0).
- `docs/DECISIONS.md` 끝에 3227~3231 한 줄씩(값 포함).
- `docs/BACKLOG.md`: 130-8의 200 몫(2막 막간의 길이 · 12장 250의 틈) 닫음 표시 — 끝 표시 넷은 209 · 216에 남김, 088-4(N ≥ 3이면 닫음 · 2면 "→ 221"), 116a-5 닫음(작업 0 1의 Grep), 생기면 200-1(3229)·200-2("B~D 자리는 셈뿐 — 221의 다시 찍기가 첫 눈 확인").
- `docs/rules/workflow.md` 41행: `-Mode act3` · `act3leak`(실제 1 · 2막 + 시험용 3막 여섯, `-Long`만) · `-Act3Gates` · `bandfinal`(막 3 끝 + 1, 띠 = `ACT_BANDS` 막 3 끝, 203~218은 EARLY 무시) · "두 모드의 `ch5=` · `ch11` 칸 · `bandend` · `band,<손>,end`는 17장 — 읽지 않음" 한 구절.
- 알림(124 닿는 곳 407행): 보고서 4번과 `docs/HANDOFF_BOARDS.md`에 "도구 갈래 — `tests/ui_shots.gd` · `run_ui_shots.ps1`에 찍기 하나(`counter-ending-lines`, UI 수 +1, `endingfit` 줄 여섯은 수만 판정), `tests/story_walk*.gd` · `story_fixture.gd` · `run_story_walk.ps1`에 3막 모드 · `bandfinal` · 창 넷 — 공용을 받을 때 함께 실림, 기존 모드의 줄은 그대로(창 넷의 줄만 `-Long`에 늚)" 한 줄.
- `docs/PROGRESS.md` 끝 · 보고서 `docs/reports/200-act3-band.md`(3번에 3230의 "storyfit 표에 넣지 않음" · `bandfinal`의 띠 칸) · `docs/HANDOFF.md` 1번("다음은 201 — 3230의 N을 ⓒ에").
- 완료: V3 `CHECK: OK` 뒤 C5 커밋(계획 번호가 바뀌는 커밋 — 11장 `/clear` 줄).

### 커밋 묶음

| 묶음 | 담는 것 | 커밋 앞 확인 |
|---|---|---|
| C1 | 작업 1 — `.tres` 셋 · `story_tables.gd`(T421 ④의 기대 목록 줄은 `long_frame_tests.gd`라 C3에 실린다) | V1 |
| C2 | 작업 2 — `story_tests.gd` T236 | V1 |
| C3 | 작업 3 — `story_fixture.gd` · `story_walk.gd` · `story_walk_main.gd` · `run_story_walk.ps1` · `long_frame_tests.gd` T482 | V1 |
| C4 | 작업 4 — `ui_shots.gd` · `run_ui_shots.ps1` | V1 |
| C5 | 작업 6 — `ACT3_GATES`(바뀌었으면) · 문서 | V3 |

구현자는 작업 1~4를 한 번에 한다(파일이 겹치지 않는다 — `long_frame_tests.gd`만 C1의 466~469행과 C3의 등록 · 새 함수로 나뉨). 메인은 V1 하나 뒤 C1~C4를 파일로 나눠 차례로 커밋한다(`long_frame_tests.gd`는 C3에 함께 — C1의 줄이 C3에 실려도 뜻이 같다).

## 확인

메인은 걸음마다 verifier에게 PowerShell 한 명령을 넘긴다(전경 · `PARTIAL`이면 같은 명령을 다시 — 캐시에서 이어 감, 메모리가 모자라 꺼져도 같은 명령). Godot 창이 필요한 W4는 메인이 먼저 차례를 받는다.

| 걸음 | verifier에게 넘길 한 명령 | 읽을 요약 줄 |
|---|---|---|
| **V0** 바탕(작업 0) | `Set-Location C:\godot\bravi-story120d; powershell -ExecutionPolicy Bypass -File .\tests\check.ps1 -Turn story200 -Budget 300 -Full -Long -UntilDone` | `CHECK: OK` · 열쇠 `k1-…` · `godot runs 0`(아니면 바뀐 파일 목록) |
| **V1** C1~C4 앞 | `Set-Location C:\godot\bravi-story120d; powershell -ExecutionPolicy Bypass -File .\tests\check.ps1 -Turn story200 -Budget 300 -Long` | `CHECK: OK` · 실패한 테스트 id(없음이 기대) · `storygold` · `storygold100` · `storygold500` same · UI 수(209) · 테스트 출력에서 `^T236 ` 두 줄(`FLAGS` · `ACT3`) |
| **W1** 띠 | `Set-Location C:\godot\bravi-story120d; New-Item -ItemType Directory -Force C:\godot\bravi-200-walk | Out-Null; powershell -ExecutionPolicy Bypass -File .\tests\run_story_walk.ps1 -Mode act3 -Long | Out-File -Encoding utf8 C:\godot\bravi-200-walk\w1-act3.txt` | 작업 5 W1의 줄 |
| **W2** 새는지 | `Set-Location C:\godot\bravi-story120d; powershell -ExecutionPolicy Bypass -File .\tests\run_story_walk.ps1 -Mode act3leak -Long -Hands always,half | Out-File -Encoding utf8 C:\godot\bravi-200-walk\w2-leak.txt` | 작업 5 W2의 줄 |
| **W3** 바탕 | `Set-Location C:\godot\bravi-story120d; powershell -ExecutionPolicy Bypass -File .\tests\run_story_walk.ps1 -Mode base -Long | Out-File -Encoding utf8 C:\godot\bravi-200-walk\w3-base.txt` | 작업 5 W3의 줄 |
| **W4** 찍기 | `Set-Location C:\godot\bravi-story120d; powershell -ExecutionPolicy Bypass -File .\tests\run_ui_shots.ps1 -Shots C:\godot\bravi-200-ui -Filter counter-ending-lines` | `RESULT: OK` · `endingfit,` 여섯 줄 · `C:\godot\bravi-200-ui\counter-ending-lines.png` |
| W1b 다시 재기(있을 때만) | W1의 명령에 `-Act3Gates '<명세>'`, 출력 `w1b-<n>.txt` | W1과 같은 줄 |
| **V3** C5 앞(계획 번호가 바뀌는 커밋) | `Set-Location C:\godot\bravi-story120d; powershell -ExecutionPolicy Bypass -File .\tests\check.ps1 -Turn story200 -Budget 300 -Full -Long -UntilDone` | `CHECK: OK` · 열쇠 · tests 507 ALL PASS · UI 209 · `storygold` 42 · 100 · 500 same |

- 새 의뢰 · 판이 없어 봇 단계와 대본 채점 줄은 없다.
- 걷기는 한 모드가 손 여섯 × 500일이라 길다 — W1~W3를 한 verifier 부름에 차례로(같은 차례 안에서).

### 완료 기준

| 줄 | 기대 |
|---|---|
| V0 | `CHECK: OK`, `godot runs 0`(아니면 까닭이 보고서에) |
| T421 · T440 · T192 · T236 · T482 · T452 · T480 | PASS(V1 · V3) |
| T236 | `T236 FLAGS` · `T236 ACT3` 두 줄, ⑤ ≤ 2048 |
| 골든 | `storygold`(`OLD14` 42일) SAME · `storygold100` SAME · `storygold500` SAME(다르면 막간 손님 판 세 판의 칸만 — 그 밖이면 멈춤) |
| W1 `bandact` 막 3 | 손 여섯의 두 줄(`ch12` 첫날 · `ch17` 끝)이 모두 OK — 띠는 `ACT_BANDS` 막 3(always 240~258 · 380~420, half · halfb 240~290 · 380~470, declinekey 240~270 · 380~435, fail · failhurt 240~310 · 380~495) |
| W1 `bandfinal` | 손 여섯 모두 줄 하나 · OK(날 = `ch17` 끝 + 1) |
| W1 `walkvia` | `always` · `declinekey`의 `ch12`~`ch17`이 모두 `gates` |
| W1 막간 손님 판 | 손 여섯 모두 9번째 칸에 `adele_agostino_`가 든 `walk,` 줄이 하나 이상, 그 날이 모두 그 손의 `ch12` 첫날 앞, 첫날부터는 0. 줄이 0인 손이 나오면 멈추지 않고 위험 R6 · 사용자 결정 ①로 |
| W1 ㉨ ㉩ | 손마다 `fair_*` · `debt_*`가 9번째 칸에 선 마지막 날 < `ch12` 첫날(아니면 3229의 고름) |
| W1 · W3 | 손마다 `walkchap` 1~11장이 두 걷기에서 같다(시험용 3막이 1 · 2막을 건드리지 않음), W3의 나머지 줄은 131 출력과 같다(새 창 줄 뺌 — 파일이 있을 때) |
| W2 `walkvia` | `always` · `half`의 `ch14`~`ch17`이 모두 `latest`, `ch12` · `ch13`은 W1과 같은 길 |
| W2 `walkchap` | `ch14`~`ch17` 첫날이 늦어도의 사슬 — 출발값이면 366 · 394 · 422 · 450(`_latest_need` = max(`latest_day`, 앞 장 첫날 + `gap_days`)), 표를 바꿨으면 바뀐 값의 사슬 |
| W2 `walkknot` | `always`의 마지막 줄 매듭 수 = W1의 같은 손 |
| W3 창 | 손마다 창 다섯의 `walkratio2` · `walkgap2`(결정 3231에) |
| W4 · 이미지 | `RESULT: OK`(줄 여덟 단언 통과 · `endingfit` 여섯), 판정 줄 넷, 3230의 규칙으로 고른 N(2~8) · 자리 · 본문 문단 상한이 결정 줄로 |
| 수 | tests 506 → **507**(T482), UI 208 → **209**, 나머지 그대로(`ROW_COUNT` 434 · 의뢰 트리 266 · 상대 18 · 장 11 · `ONE_OFFS` 54 · `load_steps` 454 · `R08F_SWAPPED` 21) |
| 문서 | 3227~3231 · BACKLOG(130-8 · 088-4 · 116a-5 · 200-1 · 200-2 있을 때) · `workflow.md` 41행 · 보고서 · HANDOFF 201 줄 · HANDOFF_BOARDS 알림 |

## 검토자

design · tech 둘(일정 · 문 · 엔딩 판의 자리가 걸림). **design**은 3228(해낸 수 고르기 · 띠)·3229(막간 손님 판을 3막 첫 장에서 닫음 · ㉨ ㉩의 틈의 고름)·**3230**(N · 자리의 고르는 규칙 ①~⑦ — 본문 2문단 상한 · 두 쪽이 3209의 "새 칸 · 새 화면 0" 울타리 안인가)과 범위 밖. **tech**는 3227(모드 · fixture · `bandfinal`의 날과 띠 · 창 넷 · base 출력 불변)·3230의 찍기 꼴(직접 지은 글 · 단언 · `endingfit` 셈과 check 줄 · storyfit 표에 넣지 않은 까닭)·3231(T236 ①④⑤의 셈)·작업 1~4의 파일 범위 · T482 · 완료 기준의 줄. **도구 갈래 알림**: `tests/ui_shots.gd` · `tests/run_ui_shots.ps1`에 찍기 하나(UI 수 +1)와 걷기 도구의 3막 모드(작업 6의 알림 줄).

## 위험

- **R1 V0이 `godot runs 0`이 아니다**: 131 뒤 문서만 바뀌었는데 Godot가 돌면 캐시 열쇠가 문서를 세거나 다른 파일이 바뀐 것이다. 바뀐 파일 목록을 보고서에 적고 `CHECK: OK`면 그대로 간다(OK가 아니면 멈추고 보고).
- **R2 `story.act.3` 표시가 갈래 검사를 늘린다**: 실제 데이터의 표시 목록에 `story.act.3`이 들면 T192 · T409 · 날 목록 테스트(T481 등)의 갈래가 늘어난다. 실제 3막 장이 없어 `_door_day`(`week2_frame_tests.gd` 845행)가 9999를 돌려 그 갈래는 서지 않는다 — 통과가 기대. 테스트 시간이 바탕 420초(BACKLOG 131-2)를 크게 넘거나 그 갈래 때문에 FAIL이면 구현자 한 번으로 그 테스트의 갈래 거르기만(파일 · 줄을 보고서에), 그래도 안 되면 C1을 빼고 보고.
- **R3 띠에 안 드는 손**: 3228 ④의 ±4로도 안 되면 그 손 · 장 · 날을 보고서 4번에 적고 가장 가까운 표로 C5를 마친다. 띠는 고치지 않는다.
- **R4 시험용 장과 실제 장의 차이**: 시험용 열쇠는 이름만 있는 상대 · 고정 점수라 실제 장의 판 길이 · 진 판과 다르다. 3228은 문 칸만 정하고, 실제 장이 든 뒤 203~220이 `-Long`의 `bandact` · `bandfinal`로 다시 본다.
- **R5 줄 상한의 셈과 눈이 어긋난다**: B~D는 화면에 세우지 않은 자리의 셈이다. check 줄 · 이미지 판정이 A와 어긋나면 3230 ⑦로 A만 쓴다. 221이 고른 자리로 다시 찍어 처음 눈으로 본다(그때 N이 줄면 221이 줄이고 ⓒ의 넘치는 사람은 ⓐ · ⓑ · ⓓ로 — 124 R5의 "배정을 다시 하지 않는다"는 N이 그대로일 때만이다. 201은 3230의 N을 위 한도로 받는다).
- **R6 2막 막간 손님 판을 못 만나는 손**(098 R6의 꼴): 11장 끝 → 12장 첫날의 틈이 짧은 손이 그 판을 만나기 전에 12장이 열리면 `story.act.3`으로 판이 영영 닫힌다. W1에서 줄이 0인 손이 나오면 그 손 · 11장 끝 날 · 12장 첫날을 보고서 4번에 올리고 사용자 결정 ①로. 200은 멈추지 않는다(C1은 실제 일정에 3막 장이 없어 203 전에는 어느 손에도 닿지 않는다 — 골든 SAME).
- **R7 T236 ⑤가 넘는다**: 3막 어림이 상한의 절반을 넘으면 C2에서 ⑤를 고치지 않고 멈춰 보고한다 — 상한 4096은 `scripts/` 쪽(`day_state.gd` — 규칙 갈래와 함께 씀)이라 제안으로만(사용자 결정 ②).

## 메인이 대신 고를 것

묶음은 멈추지 않고 메인이 고른다(권고를 앞에, 뒤집으면 바뀌는 것).

1. **3막 걷기의 꼴**(3227) — 2막 모드를 넓히지 않고 `act3` · `act3leak`을 따로. 뒤집으면(한 모드에 막 번호 인자) 098의 줄 · T452가 함께 바뀐다.
2. **곁의 수를 위 끝으로**(3227 — 12~16장 곁 하나씩) — 아래 끝이면 장이 하루 이틀 일찍 끝나 띠가 느슨해 보인다.
3. **`bandfinal`의 날 = 17장 끝 + 1, 띠 = 막 3 끝 띠**(3227) — 뒤집으면(따로 띠 표) `ACT_BANDS` 옆에 상수 하나가 는다.
4. **문 표**(3228) — 고르는 규칙 ①~④대로. 재기는 두 번까지. 뒤집으면(해낸 수를 12에 못 박음) half · halfb가 3막 장을 `latest`로만 열어 반쯤 해내는 가게의 엔딩이 못 해냄 손과 같은 날로 밀린다.
5. **㉨ ㉩의 틈이 0 이하인 손**(3229) — 254로 한 번, 그래도면 250 그대로 + BACKLOG 200-1. 뒤집으면(12장을 더 앞으로 — 240) ㉨ ㉩의 끝 판 글이 3막 날에 서고, 더 뒤로(260 이상) 밀면 3207의 장 첫날 여섯과 엔딩 381 안팎이 함께 밀린다.
6. **N과 자리**(3230) — 규칙 ①~⑦. 본문 2문단 상한 · 두 쪽은 221의 몫이 되는 길이라 결정 줄에 그 몫을 적는다. 뒤집으면(③과 ④의 차례를 바꿔 두 쪽을 먼저) 글은 3문단을 지키지만 221에 "다음" 단추의 코드가 들고 "새 화면 0"(3209)에서 한 걸음 멀어진다.
7. **storyfit 표에 넣지 않음**(3230 끝) — 뒤집으면 `$knownFit`에 그 장을 넣어야 하는데 그 표의 뜻(오늘 넘쳐 사용자에게 알린 장)과 다르다.
8. **T236 3막 어림 160 · 160**(3231) — 임시, 3막 중간 점검(212)이 실제 수로 다시 센다. 뒤집으면(어림을 더 크게 — 200 이상) ⑤가 2048을 넘어 사용자 결정 ②(상한 올림 / 표시 줄임)가 지금 선다.
9. **막간 손님 판을 못 만나는 손이 나왔을 때**(R6) — 메인이 고르지 않는다(사용자 결정 ①). 200은 끝까지 간다.

## 사용자 결정 필요

없음 — 이 계획은 9장의 단계를 넘지 않고 124의 범위 안이다(판 S-L-6은 답이 없어 124의 "답 없을 때" 값으로 선다). 조건부 둘만:
- ① (R6이 날 때만) **2막 막간 손님 판(`adele_agostino_*`)을 12장 전에 못 만나는 손이 있다** — ⓐ 3208 그대로(`story.act.3`으로 닫음)이고 203의 12장 첫 문단이 그 판의 몫을 받는다: C1 그대로, 203의 글에 한 문단. ⓑ 닫는 표시를 늦춘다(예: 12장의 끝 표시 — 값은 답과 함께): 203 작업 0 앞에 C1의 세 `.tres` 칸 · `ACT_END_TALES`의 `extra_excluded` · T421 ④ 기대를 바꾸는 작은 고침. 어느 답이든 200의 C2~C5는 그대로이고 답을 기다리는 동안 멈추지 않는다.
- ② (R7이 날 때만) **3막을 더하면 저장 표시가 읽는 상한의 절반을 넘는다는 어림** — 상한(`DayState.FLAG_READ_LIMIT` 4096)을 올릴지(규칙 갈래와 함께 쓰는 파일 — 받기 뒤), 3막 판의 표시를 줄일지. 답에 따라 C2의 ⑤ 어림 또는 3막 계획들의 표시 몫이 달라진다.
