# R08f — 바꾸기 ㄴ: 본 조건 갈음 (차례 넷 · 끌어내기 넷, 판 여덟 · 파일 아홉)

- 계획 번호: R08f (로드맵 `docs/plans/R08-quest-variety-roadmap.md` v4의 여섯째 덧계획, R08e 뒤)
- 버전: v2 (2026-12-11 — 1회차 검토의 차단 넷 · 비차단 둘)
  - D1: 차례 판 넷의 `partial_line`을 "부탁한 대로는 아니었다" 꼴로(판마다 절 `draper_gown` · `dyers_2` · `easter_feud` · `hive_pipe`), 5066의 설명 줄.
  - D2: 5067에 "N 3이 띠를 못 맞추면 옛 부위 조건으로 둔다" 갈래, C3 3-7(되돌리는 차례), 확인 C3 뒤 4, 위험 R2, 사용자 결정 필요.
  - 2회차(design APPROVE · tech APPROVE) 뒤 메인이 tech 비차단 하나만 반영: 3-7 머리에 `git checkout`은 메인이 한다는 표시.
  - T1: C3 3-5에 `$scripts` 표(123행) 아홉.
  - T2: 봇 걸음 `r08fhatwise` · `r08fhatflee`에 `'-Route', 'late'`(`r08ddivewise` · `r08ddiveflee` 꼴), 3-5 주석.
  - 비차단: `bet_head*` 둘째 문단(정답 손을 한 갈래로, 5065에 이 판 예외), C3 3-3 ④ 부분 줄을 N 1~3 어디서나 부분 구간으로.
- 개발 단계: 6단계 뒤 규칙 갈래 · 퀘스트 다양화(CLAUDE.md 9장 "진행 중 ②"). 단계를 넘지 않는다.
- 작업 나무: `C:\godot\bravi-r02b`, 가지 `R08f-swap`(공용 `stage6-content` `ac5a365`에서 냄). 모든 경로는 이 폴더 기준. `C:\godot\bravi`는 읽지도 고치지도 않는다.
- 근거
  - 로드맵 5-2 R08f 줄(148~155행) · 예비(158행) · 5-4 걸리는 것(170~181행) · 작업 목록 R08f 줄(251행) · 결정 2207 · 2210 · D8(237행) · 2회차 design 권고(288행 — 앞 단계는 스침도).
  - 판 R8의 답은 R08e가 닫았다(결정 5047~5052): 차례 값 25 · 50 · 30 · 글 그대로(5049), 끌어내기 N 2 · 25 그대로(5052), 바꿀 목록 5-2 그대로 — **예비와의 맞바꿈 · 값 · 사연 글은 위임**(메인이 대신 고름).
  - 앞 덧계획의 규칙: 차례 `SequenceCondition`(5011~5018 — 단계 채움 · 어김 · 건너뜀 · 다른 곳 유효타, 판은 마지막 부위 유효타로 끝), 차례 사연 말 규칙 5021(둘째 문단 "먼저 … 그다음 …", 뒤 부위에 "칼끝도" · "스치지도" · "스쳐도" 중 하나, "다른 데는 건드리지 마라" 꼴 금지), 끌어내기 `ProvokeCondition`(5034~5038 — 받아냄 = 버릇 반응의 마지막 STRIKE가 막힘 · 패리이고 밀려나지 않음, 헛침은 모든 버릇에서 안 셈, `finish_part` ≥ 0이면 그 부위 유효타만 끝냄 · 다른 곳 유효타 -30), 데이터 규칙 5039(연속 막힘 버릇 상대 금지), 끌어내기 사연 말 규칙 5040(둘째 문단에 우리말 수 · "받아내", 사연에 숫자 없음, 물러서 피하기 쉬운 판은 "피하지 말고"), 봇 띠 5044, 정산 한마디가 그 구간의 모든 판에서 참(5058의 뜻).
  - BACKLOG R08d-3(903행 — 자연 끌어냄: 03 1.97 · 08 2.00 · 13 2.72, "N을 그 위로 두거나 `finish_part`를 갈음 전 부위로"), R08b-5(893행 — 차례를 아는 봇 없음), R08e-2(906행 — 합침 뒤 다시 잼), R08e-5(909행 — 조건 글 4줄이 게이지 y 128과 겹침, 게이지 판에 덧조건을 얹기 전에).
  - 지금 나무에서 확인한 것(이 계획을 쓸 때 읽음)
    - **바꿀 판의 지금 조건**: 모두 `TargetPartCondition` 하나, `load_steps=8`, ext id `1_commission` · `2_condition` · `3_target_part` · `4_opponent` · `5_stage` · `6_portrait`(5행이 `3_target_part`). 유효타만(`graze_penalty` 0 · `hit_penalty` 30): `bet_head` · `bet_head_pre_hand` 머리(0) · `draper_gown` 칼 든 손(4) · `chains/dyers_2` 머리 · `easter_feud` 머리 · `after_hatter` 칼 든 손 · `dance_booth` 몸통(2) · `dance_shove` 칼 든 팔(3) · `hive_pipe` 칼 든 손. 스침도: `chains/masterpiece_1` 몸통(`graze_penalty` 10). 조건 블록의 id는 판마다 다르다(`condition_x` · `condition_head` · `condition_hand` · `condition_torso`).
    - **`dance_shove`는 갈음할 수 없다**: `tests/story_tables.gd` 96~98행의 되풀이 묶음이 S1 `dance_shove_s1_done`을 `foe` `opponent_05`로 묶고, `tests/character_tests.gd` `same_problems`(711~733행)는 `foe`가 있으면 S0과 사본의 `_conditions_sig`가 같아야 한다(T426 ④ · 결정 2535). S1의 상대 05 아고스티노는 연속 막힘 버릇(`opponent_05.tres` 149행 `trigger = 0`)이라 끌어내기를 걸 수 없다(5039). 그래서 S0만 끌어내기로 바꾸면 T426 ④가, 둘 다 바꾸면 T520이 깨진다 → **맞바꿈**(결정 5061).
    - **버릇 트리거**(`data/opponents/*.tres`의 `trigger` · `count` · `part`): 02 브루노 다리 2 · 03 로렌초 어디든 3(반응은 성난 뛰어들기, 글 "물러서거나 막아라") · 06 베아트리체 칼 든 팔 2 · 07 굴리엘모 붙어 있음 2(셋째에 밀침) · 08 코르넬리아 몸통 3 · 12 페루초 칼 든 손 2 · 13 마르치아 몸통 2. 붙어 있음 트리거는 07뿐이다.
    - **`bet_head_pre_hand`는 `bet_head`의 문 자리 before다**(`story_tables.gd` 125행): `door_problems`가 사연 · 한마디 · 흥정 글 · 조건 서명이 글자까지 같기를 본다. `_condition_sig`(`character_tests.gd` 692~699행)는 스크립트 변수를 `str()`로 적어서 `SequenceCondition.steps`(자원 배열)는 파일마다 객체 번호가 달라 **같은 판 사본끼리 절대 같지 않다** — 끌어내기 칸은 정수뿐이라 같다.
    - **날과 단**(골든 `tests/golden/story_walk_100.txt`의 always 줄): `after_hatter` 7일차(03 2단) · `bet_head` 19 · 21 · 26 · 28 · 33 · 35 · 40 · 49 · 54 · 56 · 61 · 63 · 68 · 70 · 75 · 77 · 84 · 91 · 98일차(07 6단) · `hive_pipe` 26(02 7단) · `dyers_2` 27(03 6단) · `dance_booth` 29(08 6단) · `easter_feud` 34(06 6단) · `masterpiece_1` 46(13 1단) · `draper_gown` 83 · 85 · 90 · 92 · 97 · 99(12 5단). 바꾼 판(R08e · R08f)이 한 날 앞 셋에 둘 서는 날: 19(`draper_silk` R08e + `bet_head`) · 26(`hive_pipe` + `bet_head`) · 27(`dojo_3` R08e + `dyers_2`).
    - **판의 흐름은 그대로다**: 옛 지정 부위 = 차례의 마지막 부위 = 끌어내기의 끝 부위로 고르면, 세 조건 모두 그 부위의 유효타 이벤트에서 처음 `check_end`가 선다(부위 — `_count(HIT, true) > 0`, 차례 — 마지막 부위 유효타는 건너뜀이어도 끝, 끌어내기 — `finish_part` 유효타). 다른 곳 유효타는 셋 다 끝내지 않는다. 그래서 같은 손 · 같은 씨앗이면 판이 한 이벤트도 다르지 않고 점수 · 결과 글 · HUD만 다르다.
    - **걷기**: `tests/story_walk.gd` `install_hand`가 점수 손의 본 조건을 `WalkScore`로 갈고 덧조건을 비운다(5053). 기록 손(calm · hurt · decline)은 유효타 없이 끝나 세 조건 모두 0점이다. 골든 줄에는 사연 · 조건 글이 없다 → 걷기 골든(42 · 100 · 500 · `tale_walk_*`)은 **글자까지 같아야** 한다.
    - **옛 조건을 단언하는 테스트**: `tests/pair_tests.gd` T151 ①(602~605행 — `after_hatter`가 `TargetPartCondition` 칼 든 손), T152 ③(`_check_hand_duel` 777~788행 — 윗줄 봇이 100점으로 끝낸 판), T152 ⑤(825행 — `_rec([[H, 손]])`가 해냄 구간), `tests/score_script_tests.gd` 83~87행(`masterpiece_1`의 "해냄" · "실수" 두 줄이 부위 · 스침도 셈). UI: `tests/ui_shots.gd` `counter-after-hatter`(1024행), `tests/client_shots.gd` `counter-lucia`(33행 — `masterpiece_1`). 그 밖의 테스트는 파일 이름 목록만 쓴다(상대 테스트의 거는 의뢰 표 · 무대 · 그림 · 날).
    - **이미 진짜 트리를 보는 데이터 규칙**: T514(`sequence_tests.gd` 146~194행 — 단계 둘 이상 · 부위 다름 · 마지막 유효타 · 둘째 문단 "먼저" · "그다음" · 금지 낱말), T520(`provoke_tests.gd` 225~271행 — 끌어내기 하나뿐 · 수 1~3 · 감점 · 끝 부위 · 연속 막힘 상대 아님 · 둘째 문단 우리말 수와 "받아내" · 숫자 없음), T75(`manuscript_tests.gd` 248~253행 — 덧조건 없는 판의 HUD 조건 글 높이 ≤ 74, 곧 셋째 줄까지. **시험 의뢰는 잰 적이 없다**), T404(`chain_tests.gd` 455~476행 — 차례는 첫 단계 부위, 끌어내기는 `finish_part`를 열쇠에 붙임). 아홉 파일은 짝 표 `PAIRED`(`story_tables.gd` 53~59행)에 없다 → 옛 열쇠는 모두 단위 하나였고, 새 열쇠도 트리에 차례 · 끌어내기 판이 없으니 모두 단위 하나다(둘인 열쇠 수 그대로).
    - **고름**: `tests/impact.psd1` 35행의 규칙 `commissions`는 `overlay_tests` · `score_script_tests` · `timed_tests`만 고른다 — T514 · T520 · T75 · T426 · T404 · T151은 데이터 고침으로 안 골린다(확인 절에서 `-Tests`로 따로).
    - **봇 걸음**(`tests/verify.ps1`): 옛 걸음 `afterhand`(150행) · `widehead*`(264~265) · `dyers2*`(279~280) · `oncepipe*`(289~290) · `oncebooth*`(291~292) · `oncefeud*`(295~296) · `gown*`(349~351) · `mast1*`(386~387)는 줄을 찍기만 한다(띠 단언 없음). R08d 걸음 418~426행, 출력 거름 484행(`stat|score|habit|dist`).
    - **노트가 인용하는 글**(`docs/story/characters.md`): `after_hatter` "값은 제가 치릅죠, 이웃이니까"(127행, 첫 문단) · `dyers_2` "한철은 거울 앞에서 나오지 않으실 겁니다"(274행, **둘째 문단**) · `masterpiece_1` "제 스승이 베틀집 과부 마님인데"(508행, 첫 문단) · `draper_gown` "나머지는 학위 날이라나"(472행, 해냄 한마디) · "교본 첫 장"(첫 문단) · "얼굴을 두라"(149행) · `hive_pipe` "벌보다 제가 먼저 욕을 먹습니다"(308행, **둘째 문단**) · "덮개를 하나 더"(309행, 거절 한마디). **이 글들은 한 글자도 바꾸지 않는다.**
    - 번호 자리: `docs/DECISIONS.md`의 `^- 5(06[1-9]|0[7-9]\d|1\d\d)\.` 0건, `tests/`의 `T52[6-9]` · `T53\d` 0건.

## 목표와 범위

이번 작업으로 확인할 결과:

1. 실제 일정의 판 여덟(파일 아홉)이 **부위 조건을 차례 넷 · 끌어내기 넷으로 갈음**한다 — 차례 `draper_gown`(칼 든 팔 스침 → 칼 든 손) · `chains/dyers_2`(칼 든 팔 스침 → 머리) · `easter_feud`(칼 든 팔 스침 → 머리) · `hive_pipe`(다리 스침 → 칼 든 손), 끌어내기 `bet_head` + `bet_head_pre_hand`(07, 끝 부위 머리) · `after_hatter`(03, 칼 든 손) · `dance_booth`(08, 몸통) · `chains/masterpiece_1`(13, 몸통). `dance_shove`는 그대로다(결정 5061).
2. **판의 흐름이 한 이벤트도 다르지 않다**(결정 5064): 목록 밖 의뢰의 채점 · 이벤트 골든 · 걷기 골든(42 · 100 · 500 · `tale_walk_*`)이 글자까지 같고, 바꾼 판의 봇 `stat,` 줄도 바꾸기 전과 같다(`score,`만 다르다).
3. 끌어내기 넷은 봇 `habit,` · `score,` 줄로 모르는 손 · 아는 손이 띠 안이거나 N을 한 번 옮긴 뒤의 수를 보고서에 남긴다(결정 5067). 버릇을 모르는 손이 N 3에서도 띠 위로 해내는 판은 끌어내기로 남기지 않고 옛 부위 조건으로 둔다(5067 · C3 3-7 — 그러면 판 수가 줄고 보고서 4번에 사용자 결정). 차례 넷은 봇이 차례를 모르니 바탕 줄만(R08b-5).
4. 게이지가 서는 판이라 덧조건을 얹지 않고, 결투 화면의 조건 글이 셋째 줄 안(T75 ≤ 74)이라 게이지(y 128)와 겹치지 않는다(R08e-5의 조건을 이 여덟에서 지킴 — 결정 5070).
5. 덧조건 없는 부위 · 유효타만 파일 48 → 40, 한 번뿐인 판 5 → 2(R08e 뒤의 수에서 — 로드맵의 "9 → 3"보다 하나 더 준다: `hive_pipe`가 들어와서). 같은 판 수(로드맵 "47 → 32")는 셈의 바탕이 로드맵과 다를 수 있어 보고서가 T526 ⑥의 줄로 다시 센다(통과 조건 아님).

범위 밖: 무장 해제의 짧은 틈(R08g), 날 파일 · 이야기 · 장 · 상대 `.tres`(일정 그대로), 플래그 · 문 칸, 첫 문단(버릇 귀띔), 결투 화면 코드(조건의 가상 함수만으로 선다 — 5017 · 5037). `scripts/`는 0줄이 기본이고, 조건 글이 셋째 줄을 넘을 때만 C1의 K1 · K2 한 줄(결정 5069).

## 설계 결정 (임시 — 모두 위임 안, "메인이 대신 고름". 번호는 작업 0 ①이 5061~5199 자리를 다시 본다)

| 결정 | 내용 | 까닭 | 되돌리기 |
|---|---|---|---|
| 5061 | **맞바꿈**: `dance_shove`(07, 끌어내기 자리)는 그대로 두고, 끌어내기 자리를 `bet_head` + `bet_head_pre_hand`가 맡으며, 그 판이 비운 차례 자리를 로드맵이 정한 예비 `hive_pipe`(02, 한 번뿐 26일차)가 맡는다. 판 여덟 · 파일 아홉 · 종류마다 넷은 그대로 | `dance_shove`는 foe 묶음이라 S0과 S1의 조건이 같아야 하고(2535 · T426 ④), S1의 상대 05는 연속 막힘이라 끌어내기를 못 건다(5039) — 바꾸면 어느 한 규칙이 깨진다("근거"). `bet_head`는 같은 07 굴리엘모라 끌어내기의 붙어 있음 트리거(07만 가짐)를 진짜 판에 남기고, 사연이 이미 버릇("붙어 있으면 셋째에 밀치오")과 "크게 흔들린 뒤에야 머리가 열리니"를 말한다. 차례 자리의 예비는 로드맵 158행이 `bet_head*`의 대신으로 적어 둔 `hive_pipe`다. 같은 상대 예비(`customs_boots` · `lace_3` — 로렌초)는 R08d-3이 피하라 했다 | 쉬움 — 판 단위. 사용자가 `dance_shove`를 꼭 원하면 2535(foe 사본의 조건이 같음)를 다시 정하는 일이라 규칙 갈래의 새 물음 |
| 5062 | **차례 넷의 단계**: 모두 두 단계 — 앞 단계 스침(`need_hit` 거짓), 마지막 유효타. `draper_gown` 칼 든 팔 → 칼 든 손(가운 소매 → 서명한 손등), `dyers_2` 칼 든 팔 → 머리(사용자 예시), `easter_feud` 칼 든 팔 → 머리, `hive_pipe` 다리 → 칼 든 손(언덕을 오르는 다리 → 담뱃대 쥐는 손등). 마지막 부위는 옛 지정 부위다. 감점은 클래스 기본값 25 · 50 · 30(5049) | 2회차 design 권고(로드맵 288행): 앞 단계가 유효타면 무너짐을 두 번 써야 해 판이 길어진다. 첫 부위 셋이 팔이라 `hive_pipe`는 다리로 둔다(로드맵 148행 "다른 차례 셋과 겹치지 않게"를 이 판이 맡음 — 높이가 하단 → 상단으로 크게 바뀐다). 두 판에서 앞 부위가 그 상대의 버릇 트리거다(`easter_feud` 팔 2 · `hive_pipe` 다리 2): 한 번 스치면 단계, 두 번이면 버릇 — 귀띔을 읽은 손에 맛이 하나 더 선다. `draper_gown`은 반대로 뒤 부위(손)가 트리거라, 소매 전에 손을 스치면 어김이다 | 쉬움 — `.tres`의 `part` 칸 |
| 5063 | **끌어내기 넷**: N 2 · 모자람 25 · 다른 곳 유효타 30(클래스 기본값, 5052), `finish_part` = 옛 지정 부위(`bet_head*` 머리 0 · `after_hatter` 칼 든 손 4 · `dance_booth` 몸통 2 · `masterpiece_1` 몸통 2). `count` 줄은 N이 2가 아닐 때만 적는다 | R08d-3: 03 · 08 · 13은 모르고 쳐도 판당 약 둘이 저절로 나온다 — 끝 부위를 옛 부위로 묶으면 "치지 마라"를 참는 손 위에 부위를 노리는 손이 하나 더 얹히고, 의뢰인의 청(구긴 손 · 가슴께 · 허리 · 머리)이 그대로 남으며, 판이 끝나는 이벤트가 옛 판과 같다(5064). N은 봇 띠로 판마다 한 번 옮길 수 있다(5067) | 쉬움 — `.tres` 칸 하나 |
| 5064 | **흐름 불변을 통과 조건으로**(D8보다 좁게): 목록 밖 채점 · 이벤트 골든 · 걷기 골든 글자까지 같음, 그리고 바꾼 판의 봇 `stat,` 줄이 바꾸기 전과 같음(C1에서 `oncepipe` · `afterhand`를 바탕으로 찍고 C2 · C3에서 다시) | 옛 부위 = 새 끝 부위라 `check_end`가 같은 이벤트에서 선다("근거"). 이 줄이 다르면 갈음이 판정에 샌 것이다 | — |
| 5065 | **사연은 둘째 문단만**: `.tres`의 `dialogue = "…` 첫 줄(첫 문단 — 버릇 귀띔 · 노트 인용)은 한 글자도 안 바꾸고, 둘째 줄만 갈아 끼운다. 차례 판은 5021, 끌어내기 판은 5040을 따르고 끌어내기 판은 둘째 문단에 물러서 피하면 안 센다는 말(5035)을 넣는다 — `after_hatter` · `dance_booth` · `masterpiece_1`은 "피하지 말고", **`bet_head*`만 "밀려나거나 달아나면 셈에 안 드니 한 칸만 빠져서 막으시오"**(시험 판 `r08d_baker_shove`의 꼴). 사연에 숫자 없음. 노트 인용 글("근거")은 그대로 남긴다 | 5040은 "물러서 피하기 쉬운 판"만 말하라 했으나, 셋의 반응(뛰어들기 · 빗금 · 되묻기)이 모두 물러서면 헛칠 수 있고 판마다 가르는 근거를 잴 수 없다 — 한 줄로 같게 둔다. 밀치기는 설계된 답이 "한 칸 빠져서 막기"라(굴리엘모 — 5035) "피하지 말라"와 "빠지라"를 함께 쓰면 정답 손이 흐려진다(v2 design 제안) | 쉬움 — 글 |
| 5066 | **정산 한마디**: 부분(`partial_line`)은 여덟 모두 "끝 부위에 긋긴 했는데 부탁한 대로는 아니었다" 꼴(차례 — 어김 · 건너뜀 · 다른 곳 유효타만 있는 판, 끌어내기 — 모자람 · 다른 곳 유효타만 있는 판을 모두 덮는다. 차례 판에서 "차례가 아니었다"는 차례를 지키고 다른 곳 유효타 하나로 70점인 판에서 거짓이라 쓰지 않는다 — `sequence_condition.gd` 32행. 부분 구간의 판은 늘 끝 부위 유효타로 끝났다 — 30행)로, `SETTLE_MAX` 56 안, 못 해냄(`fail_line`)은 부위가 멀쩡하다고 말하지 않는 글로 고친다(끝 부위를 맞혀도 감점이 다 깎은 0점이 있다 — 차례 건너뜀 50 + 어김 둘, 끌어내기 모자람 둘 + 다른 곳 둘). 해냄 · 거절 · 흥정 줄은 그대로(75점 — 어김 · 모자람 하나 — 도 해냄 구간이고 해냄 줄은 그 판에서도 참이다) | 5058과 같은 뜻 — 한마디는 그 구간의 모든 판에서 참이어야 한다(`commission.gd:39~41`) | 쉬움 — 글 |
| 5067 | **끌어내기 봇 띠와 N 한 번 옮기기**(5044의 띠를 진짜 판에): 걸음은 판마다 모르는 손(`-Habits`, 그날 단 · 끝 부위 마무리)과 아는 손(`-Provoke on`, 굴리엘모는 `-Route close -ShoveStep`도, 로렌초는 `-Route late`도), 로렌초만 물러서기만 손(아는 손과 같은 `-Route late`에 `-HabitDive retreat` — 둘은 반응을 막느냐 물러서느냐만 다르다, `r08ddivewise` · `r08ddiveflee` 꼴. `-HabitDive`는 `-Route`가 있을 때만 읽힌다 — `duel_stats.gd` 475~476행). 띠: 모르는 손 100점 ≤ 20/60, 아는 손 100점 ≥ 36/60 · 평균 판 길이 ≤ 120초, 물러서기만 100점 ≤ 20/60. 밖이면 판마다 한 번: 모르는 손만 밖 → N 3, 아는 손이 밖 → N 1(둘째 문단의 "두 번"을 "세 번" / "한 번"으로, `count` 줄, T526 표). **갈래 ㄱ(N 1)**: 옮겨도 밖이면 2로 되돌리고 BACKLOG R08f-1(아는 손이 띠 밖일 뿐 버릇을 모르는 손과는 갈린다). **갈래 ㄴ(N 3)**: N 3에서도 띠를 다 맞추지 못하면(모르는 손 100점 > 20/60, 또는 모르는 손은 안인데 아는 손이 밖) **2로 되돌리지 않고 그 판을 옛 부위 조건으로 둔다**(C3 3-7) — 2로 돌아가면 버릇을 모르는 손이 띠 위로 해내 옛 부위 의뢰와 같은 플레이가 남는다(BACKLOG R08d-3: 08 2.00 · 13 2.72 — 트리거 부위와 끝 부위가 같은 `dance_booth` · `masterpiece_1`이 가장 걸리기 쉽다. `masterpiece_1`은 다음 판 `masterpiece_2`가 HOLD라 끌어내기가 이름뿐이면 연이은 두 판의 차이도 사라진다). 그 판을 예비와 바꿀지는 새 사연이 들어 이 계획 밖 — 보고서 4번에 사용자 결정. `bet_head` · `bet_head_pre_hand`는 함께 옮기고 함께 되돌린다 | 시험 판에서 판 R8이 "N 2 · 25 그대로"를 맡겼고, 진짜 판은 단 · 상대가 달라 R08e 5054처럼 판마다 고른다. 아는 손의 평균 ≤ 120초는 원칙 1(30~180초, 제한 150초) | 쉬움 — `.tres` 한 칸 · 낱말 하나 |
| 5068 | **로렌초의 "물러서거나 막는다"**(5035가 R08f에 넘긴 것): 끌어내기는 상대를 안 읽는 채 그대로 — 로렌초의 성난 뛰어들기도 물러서 헛치게 하면 안 센다. `after_hatter`의 옛 둘째 문단("그때 같이 물러서면 헛칩니다")은 지우고 "성난 칼을 물러서 피하지 말고 막아서"로. 결투 화면의 뛰어들기 귀띔(상대 데이터 "물러서거나 막아라")은 0줄 — 상대의 일반 귀띔이라 살아남는 데는 참이고, 받아내지 못한 까닭은 결과 줄("물러서 헛치게 한 반응 N — 세지 않음", 5038)이 말한다. playtester가 귀띔 글을 한 줄로 적어 오고, 헷갈리면 BACKLOG R08f-4(조건이 귀띔을 고르는 길 — 코드)로 | 5035가 세운 "헛침은 모든 버릇에서 같다"를 판 하나 때문에 가르지 않는다. 귀띔을 바꾸는 길은 R08a 5010(`forbids_retreat`)처럼 화면 코드가 들어 데이터만인 이 계획 밖이다 | 쉬움 — 글 |
| 5069 | **조건 글이 셋째 줄을 넘으면**(C1의 T526 ④가 잰다): 끝 부위가 있는 끌어내기 글("버릇 끌어내기 — 버릇의 반응을 2번 막거나 받아넘긴 뒤 칼 든 손에 유효타. 모자라면 하나에 -25, 다른 곳 유효타는 -30.")이 이 계획에서 처음 진짜 판의 결투 화면에 선다(시험 판은 끝 부위 없음 · T75가 시험 폴더를 안 잰다). 74를 넘으면 **K1**: `scripts/commission/provoke_condition.gd` `describe()`의 끝 부위 갈래(15행)에서 앞의 "버릇의 "를 지워 "버릇 끌어내기 — 반응을 %d번 막거나 받아넘긴 뒤 %s에 유효타. 모자라면 하나에 -%d, 다른 곳 유효타는 -%d."로, `tests/provoke_tests.gd` 175행의 기대 글도 같게. 차례 글이 넘으면(어림으로는 안 넘음) **K2**: `sequence_condition.gd` 16행의 뒤 문장을 "뒤 부위를 먼저 스치거나 건너뛰면 감점."으로, `sequence_tests.gd` 123행 기대 글도 같게. K1 · K2를 해도 넘으면 멈추고 보고 | 데이터만으로 줄일 수 없는 글이다(부위 이름 · 수는 클래스가 짓는다). 끝 부위 갈래는 진짜 판에만 쓰이고 시험 판(-1 갈래)은 0글자 바뀐다 | 쉬움 — 문자열 하나 · 테스트 한 줄 |
| 5070 | **게이지 판에는 덧조건을 얹지 않는다**: 여덟의 `modifiers`는 비어 있다(T526 ②). T75의 덧조건 없는 판 한도 74(셋째 줄)가 그대로 게이지와의 틈을 지킨다 | R08e-5 — 넷째 줄은 게이지(y 128)와 겹친다 | — |
| 5071 | **테스트만 고치는 것**: `pair_tests.gd` T151 ①은 `after_hatter`의 조건을 `ProvokeCondition` 칼 든 손으로 보고, T152 ③은 "윗줄 봇이 칼 든 손 유효타 하나로 끝낸 판이 있다"(점수는 안 봄 — 이 봇은 반응을 물러서 피하니 50점이 맞다), T152 ⑤는 해냄 구간 기록에 받아낸 반응 둘을 앞세운다(새 도우미 `_provoke_rec`). `score_script_tests.gd`의 `masterpiece_1` 두 줄은 끌어내기 줄로 갈아 끼운다(부위 · 스침도 종류는 `physician_2` 줄이 계속 덮는다 — `KIND_COUNT` 10 그대로) | 그 테스트들의 뜻(칼 든 손 판이 윗줄로 끝난다 · 세 구간의 한마디 · 대본 채점)은 그대로이고, 옛 조건의 점수만 단언에 박혀 있었다 | 쉬움 |
| 5072 | **커밋 나눔**: C1(테스트 틀 · 필요하면 K1/K2, 데이터 0) → C2(차례 넷) → C3(끌어내기 넷 · 파일 다섯 · `pair_tests` · 봇 걸음) → C4(문서, 메인) | 차례 판은 봇 단계가 없어 가볍고, 끌어내기 판은 N을 옮길 수 있어 봇 단계와 함께 한 커밋에 둔다. 스토리 가지가 아홉 파일을 안 고쳐(작업 0 ③) 06 · 07을 맨 뒤로 미룰 까닭이 없다 | 쉬움 — 커밋 단위 |
| 5073 | **한 날의 겹침(W6)**: 바꾼 판(R08e · R08f)이 한 날 앞 셋에 둘 서는 날 19 · 26 · 27은 받아들인다 — 둘 다 한 번뿐인 판이면서 결과가 플래그를 가르는 날만 예비와 바꾼다. 19 · 26은 `bet_head`가 되풀이 판이고, 27의 `dojo_3` · `dyers_2`는 연계 중간 판이라 결과와 상관없이 표시가 선다 | 로드맵 W6의 뜻은 "다시 오지 않는 판이 한 날에 겹쳐 하루 점수가 운에 기우는 것"이다. 로드맵 목록 그대로도 19 · 27은 겹쳤다 | — |

### 메인이 대신 고름 (위 표의 모든 줄)

로드맵 5-1 · 결정 2207의 위임("예비와의 맞바꿈 · 수 14~18은 메인이 대신 고른다")과 판 R8의 위임 답(5052) 안이다. 사용자에게 물을 것은 없다. 5061(목록의 `dance_shove`를 `hive_pipe`로, `bet_head*`를 차례에서 끌어내기로)은 위임 폭 안이지만 로드맵 표를 바꾸므로 보고서 4번에 한 줄로 알린다.

## 판마다 바꾸는 것 (5062 · 5063 · 5065 · 5066 — 구현자는 이 글을 그대로 쓴다)

**공통**
- **첫 문단 줄(`dialogue = "…`로 시작하는 줄) · 해냄 · 거절 · 흥정 · 플래그 · 값 · 무대 · 자세 칸 · 그림은 한 글자도 바꾸지 않는다.** 사연은 둘째 문단 줄(그다음 줄, `"`로 끝남)만 갈아 끼운다. `partial_line` · `fail_line`은 아래 글로.
- 빼기는 '-'(U+002D). 사연에 숫자(0~9)를 쓰지 않는다. 글자 수는 셈이 아니라 테스트(T117 280자 · `SETTLE_MAX` 56)가 본다. 넘으면 그 판의 "넘으면" 칸대로만 줄인다.
- 끌어내기 판의 둘째 문단에 "두 번"과 "받아내"(글자 그대로 — "받아낸"은 "받아내"를 품지 않는다)와 "피하지 말고"가 든다. 차례 판의 둘째 문단에 "먼저" · "그다음" · "칼끝도"가 든다.

**차례 판의 `.tres` 꼴**(`data/trials/r08b_arm_head.tres` 5 · 6 · 11~22행을 본뜸):
- 5행 `[ext_resource type="Script" path="res://scripts/commission/target_part_condition.gd" id="3_target_part"]`를 `[ext_resource type="Script" uid="uid://7kjmsboxuwl5" path="res://scripts/commission/sequence_condition.gd" id="3_seq"]`로 바꾸고, `6_portrait` 줄 바로 뒤에 `[ext_resource type="Script" uid="uid://bhipl725v5v8b" path="res://scripts/commission/sequence_step.gd" id="7_step"]`. 다른 ext id는 고치지 않는다. `load_steps=8` → `11`.
- 옛 `[sub_resource …]` 블록(조건 하나, 4줄)을 지우고 그 자리에 아래 세 블록(블록 사이 빈 줄 하나):
  ```
  [sub_resource type="Resource" id="step_first"]
  script = ExtResource("7_step")
  part = <앞 부위>

  [sub_resource type="Resource" id="step_last"]
  script = ExtResource("7_step")
  part = <뒤 부위>
  need_hit = true

  [sub_resource type="Resource" id="condition_sequence"]
  script = ExtResource("3_seq")
  steps = Array[ExtResource("7_step")]([SubResource("step_first"), SubResource("step_last")])
  ```
- `conditions = …` 줄을 `conditions = Array[ExtResource("2_condition")]([SubResource("condition_sequence")])`로.

**끌어내기 판의 `.tres` 꼴**(`data/trials/r08d_baker_shove.tres` 5 · 10~11행을 본뜸):
- 5행을 `[ext_resource type="Script" path="res://scripts/commission/provoke_condition.gd" id="3_provoke"]`로. `load_steps=8` 그대로.
- 옛 조건 블록을 `[sub_resource type="Resource" id="condition_provoke"]` + `script = ExtResource("3_provoke")` + `finish_part = <끝 부위>`로(N이 2가 아니면 `count = <N>` 줄을 `finish_part` 앞에 — 5067).
- `conditions = …` 줄을 `conditions = Array[ExtResource("2_condition")]([SubResource("condition_provoke")])`로.

| 판 | 커밋 | 조건 칸 | 사연 길이(이 계획을 쓸 때 어림, 첫 문단 + 둘째) |
|---|---|---|---|
| `variants/draper_gown` | C2 | 차례 · 앞 `part = 3` · 뒤 `part = 4` | 125 + 135 ≈ 261 |
| `chains/dyers_2` | C2 | 차례 · 앞 `part = 3` · 뒤 `part = 0` | 119 + 110 ≈ 230 |
| `variants/easter_feud` | C2 | 차례 · 앞 `part = 3` · 뒤 `part = 0` | 118 + 110 ≈ 229 |
| `variants/hive_pipe` | C2 | 차례 · 앞 `part = 5` · 뒤 `part = 4` | 121 + 120 ≈ 242 |
| `variants/bet_head` · `bet_head_pre_hand` | C3 | 끌어내기 · `finish_part = 0` | 82 + 135 ≈ 218 |
| `variants/after_hatter` | C3 | 끌어내기 · `finish_part = 4` | 187 + 71 ≈ 259 |
| `variants/dance_booth` | C3 | 끌어내기 · `finish_part = 2` | 115 + 108 ≈ 224 |
| `chains/masterpiece_1` | C3 | 끌어내기 · `finish_part = 2` | 166 + 95 ≈ 262 |

### `draper_gown` — 포목상 에밀리오 × 페루초, 차례 칼 든 팔 → 칼 든 손 (C2)
- 둘째 문단 전: 학칙을 들이대며 내 장부에 서명한 그 손등에 한 줄이면 족하오. 그 학생이 휘청여 무너진 뒤에 그으시오. 다른 데를 베면 값을 깎겠소. 다음 장날에도 가운 감을 사 갈 학생들이니 얼굴은 두시오.
- 둘째 문단 후: 먼저 가운 소매를 스쳐 두고, 그다음 학칙을 들이대며 내 장부에 서명한 그 손등에 한 줄이면 족하오. 소매보다 먼저 손등엔 칼끝도 대지 마시오. 그 학생이 휘청여 무너진 뒤에 그으시오. 다음 장날에도 가운 감을 사 갈 학생들이니 얼굴은 두시오.
- `partial_line` 후: 손등에 긋긴 했는데 부탁한 대로는 아니었소. 그만큼 깎겠소.
- `fail_line` 후: 학칙만 한 번 더 읽어 주고 갔소. 이래서는 보수가 없소.
- 넘으면: "그 학생이 휘청여 무너진 뒤에 그으시오. "를 지운다.

### `dyers_2` — 품팔이 토마소 × 로렌초, 차례 칼 든 팔 → 머리 (C2)
- 둘째 문단 전: 나리 머리에 한 줄이면 한철은 거울 앞에서 나오지 않으실 겁니다. 머리는 쉽게 내주지 않는 분이니 서두르지 마십시오. 가진 건 이것뿐입니다.
- 둘째 문단 후: 먼저 칼 든 팔을 스쳐 두시고, 그다음 나리 머리에 한 줄 그어 주십시오. 그 줄이면 한철은 거울 앞에서 나오지 않으실 겁니다. 팔보다 먼저 머리엔 칼끝도 대지 마십시오. 가진 건 이것뿐입니다.
- `partial_line` 후: 머리에 줄은 갔는데 부탁드린 대로는 아니었습니다. 그만큼 덜어 주십시오.
- `fail_line` 후: 나리가 콧방귀만 뀌십니다. 이래서는 값을 못 치릅니다.

### `easter_feud` — 제빵사 굴리엘모 × 베아트리체, 차례 칼 든 팔 → 머리 (C2)
- 둘째 문단 전: 그 여자 머리에 한 줄만 그어 주십쇼. 단단히 흔들어 놓은 뒤에야 머리에 닿는답니다. 서두르진 마십쇼. 간판만 내리면 빵은 제가 굽습죠.
- 둘째 문단 후: 먼저 칼 든 팔을 스쳐 놓고, 그다음 그 여자 머리에 한 줄만 그어 주십쇼. 팔보다 먼저 머리엔 칼끝도 대지 마십쇼. 단단히 흔들어 놓은 뒤에야 머리에 닿는답니다. 간판만 내리면 빵은 제가 굽습죠.
- `partial_line` 후: 머리에 긋긴 했는데 부탁한 대로는 아니었답니다. 그만큼 깎습죠.
- `fail_line` 후: 간판은 아직 그대로입죠. 오늘 일로는 값을 못 드립죠.

### `hive_pipe` — 양봉가 체칠리아 × 브루노, 차례 다리 → 칼 든 손 (C2)
- 둘째 문단 전: 칼 쥔 그 손등에 한 줄이면 됩니다. 담뱃대도 그 손으로 쥐니까요. 다른 데를 베면 벌보다 제가 먼저 욕을 먹습니다.
- 둘째 문단 후: 먼저 언덕을 오르내리는 그 다리를 스쳐 두시고, 그다음 칼 쥔 손등에 한 줄 그어 주십시오. 담뱃대도 그 손으로 쥐니까요. 다리보다 먼저 손등엔 칼끝도 대지 마십시오. 다른 데를 베면 벌보다 제가 먼저 욕을 먹습니다.
- `partial_line` 후: 손등에 긋긴 했는데 부탁드린 대로는 아니었지요. 그만큼 덜겠습니다.
- `fail_line` 후: 연기는 오늘 밤도 오르겠지요. 이래서는 값을 못 드립니다.
- 끝 문장 "다른 데를 베면"은 노트 인용이라 남긴다 — 베면(유효타)만 말해 5021이 막는 "건드리지 마라"(스침까지 금함)와 다르고, 다른 곳 유효타는 실제로 -30이다.

### `bet_head` · `bet_head_pre_hand` — 노름꾼 가스파로 × 굴리엘모, 끌어내기 붙어 있음 → 머리 (C3, 두 파일 글자까지 같게)
- 둘째 문단 전: 그 양반은 얼굴을 쉽게 내주지 않소. 크게 흔들린 뒤에야 머리가 열리니 서두르지 마시오. 다른 데를 먼저 베면 값을 깎겠소.
- 둘째 문단 후: 이번 판엔 단서가 붙었소. 그 밀치기를 두 번 받아내고 나서 머리에 줄이 서야 배당이 나오오. 밀려나거나 달아나면 셈에 안 드니 한 칸만 빠져서 막으시오. 크게 흔들린 뒤에야 머리가 열리니 서두르지 마시오. 다른 데를 베면 값을 깎겠소.
  (v2: "피하지 말고"를 뺐다 — 5065의 이 판 예외. 정답 손은 "한 칸만 빠져서 막기" 하나. 글이 v1보다 짧아 T117 280자 안.)
- `partial_line` 후: 머리에 줄은 섰는데 판돈 걸린 대로는 아니었소. 배당이 줄었으니 깎겠소.
- `fail_line` 후: 판이 다 흐려졌소. 배당이 날아갔으니 보수도 없소.
- `bet_head_pre_hand`의 `excluded_flags` 줄은 그대로. 문 자리 규칙(T426 ⑧ 가)이 두 파일의 글 · 조건 서명이 같기를 본다.

### `after_hatter` — 제빵사 굴리엘모 × 로렌초, 끌어내기 어디든 세 번 스침 → 칼 든 손 (C3)
- 둘째 문단 전: 그 멋쟁이는 몸을 뒤로 빼면 뛰어듭죠. 그때 같이 물러서면 헛칩니다. 구긴 손은 아주 무너뜨린 뒤 칼 쪽 위를 베야 닿습죠.
- 둘째 문단 후: 그 성난 칼을 물러서 피하지 말고 막아서 두 번 받아내 주십쇼. 그다음 구긴 손을 아주 무너뜨린 뒤 칼 쪽 위를 베야 닿습죠.
- `partial_line` 후: 손에 한 줄은 그었는데 부탁한 대로는 아니었답니다. 그만큼만 덜어 드립죠.
- `fail_line` 후: 일이 영 틀어졌답니다. 구겨진 모자는 제가 다려 볼 수밖에요. 값은 못 드립죠.
- 흥정 두 줄("그 손만입니다, 그 손만" 등)은 그대로. 넘으면: "아주 "를 지운다.

### `dance_booth` — 무용 교사 오르솔라 × 코르넬리아, 끌어내기 몸통 세 번 스침 → 몸통 (C3)
- 둘째 문단 전: 그 제복 가슴께에 한 줄만 그어 주세요. 관리 팔다리를 베면 천막이 하나 더 늘 거예요. 다른 데는 베지 마세요.
- 둘째 문단 후: 그 빗금을 물러서 피하지 말고 두 번 받아내 주세요. 검사가 끝났으니 천막을 걷으라고 우길 수 있게요. 그다음 제복 가슴께에 한 줄이면 돼요. 관리 팔다리를 베면 천막이 하나 더 늘 거예요.
- `partial_line` 후: 가슴께는 그었는데 부탁한 대로는 아니었어요. 그만큼은 덜어 낼게요.
- `fail_line` 후: 일이 틀어졌대요. 천막은 그대로고요.

### `masterpiece_1` — 견직 길드 도제 루치아 × 마르치아, 끌어내기 몸통 두 번 스침 → 몸통 (C3)
- 둘째 문단 전: 칼로 묻는 사람에겐 답한다는 소문을 들었어요. 허리에 한 줄이면 걸작을 펼쳐 보겠대요. 시험관 앞에선 허리 말고 다른 데를 스치기만 해도 흠이래요.
- 둘째 문단 후: 칼로 묻는 사람에겐 답한다는 소문을 들었어요. 그 되묻는 칼을 물러서 피하지 말고 두 번 받아내고 나서 허리에 한 줄이면 걸작을 펼쳐 보겠대요. 다른 데를 베면 흠이래요.
- `partial_line` 후: 펼쳐 보긴 했는데 흠이 남았대요. 그만큼 덜게요.
- `fail_line`은 그대로("펼쳐 보지도 않았어요. 규칙은 규칙이래요." — 0점 판 모두에서 참).
- 옛 판의 "스치기만 해도 흠"(스침 감점 10)은 끌어내기에 스침 감점이 없어 지운다. 넘으면: "물러서 "를 지운다(5065의 "피하지 말고"는 남김).
- 연계 ⑨의 다음 판 `masterpiece_2`의 첫 문단이 첫 판의 셈 꼴("스치기만 해도 흠")을 되받는지는 이 계획을 쓸 때 읽지 않았다 — 작업 0 ⑥이 Grep하고 design 검토가 함께 읽는다(W7). `dyers_1` · `dyers_3`도 같다.

## 작업 0 (구현 전 — 메인)

1. 번호 자리: `docs/DECISIONS.md`에서 `^- 5(06[1-9]|07\d)\.`가 0건, `tests/`에서 `T52[6-9]`가 0건(이 계획을 쓸 때 둘 다 0).
2. 공용 `stage6-content`에 `ac5a365` 뒤 새 커밋이 있으면 아홉 판 · `dance_shove*` · `tests/pair_tests.gd` · `score_script_tests.gd` · `character_tests.gd` · `story_tables.gd` · `verify.ps1` · `run_tests.gd` · `impact.psd1` · `scripts/commission/provoke_condition.gd` · `sequence_condition.gd` 겹침만 본다.
3. **스토리 가지 겹침**: 메인이 이미 여덟 판(로드맵 목록)은 0줄로 확인했다. 맞바꿈으로 새로 든 `hive_pipe`와 테스트 파일만 더 본다 — `git -C C:\godot\bravi-r02b branch --list "story-*"`의 가지마다 `git -C C:\godot\bravi-r02b diff --stat stage6-content...<가지> -- data/commissions/variants/hive_pipe.tres data/commissions/variants/dance_shove.tres data/commissions/variants/dance_shove_s1_done.tres tests/pair_tests.gd tests/score_script_tests.gd tests/character_tests.gd tests/story_tables.gd tests/verify.ps1 docs/story/characters.md`. 갈림:
   - (가) `hive_pipe` 0줄 → 계획 그대로.
   - (나) `hive_pipe`의 첫 문단 · 플래그 · 값만 바뀜 → 계획 그대로(합칠 때 `load_steps` · ext 줄이 겹친다고 "스토리 갈래에 알릴 파일"에).
   - (다) `hive_pipe`의 둘째 문단 · `partial_line` · `fail_line`이 바뀜 → `hive_pipe`를 빼고 7판(차례 셋)으로 간다(5-1 수 14~18 안). 메인이 보고.
   - 테스트 · 표 파일이 바뀌었으면 줄 단위로 겹치는지만 적는다(`score_script_tests.gd`의 `ROW_COUNT` · 이름 줄은 R08e 때부터 겹침 — BACKLOG R08e-2).
4. 새 이름이 나무에 없는지 Grep: `swap_tests` · `R08F_` · `PLANNED_SWAPS` · `_provoke_rec` · `r08f`(`tests/verify.ps1`) · `id="3_seq"` · `id="7_step"` · `id="3_provoke"`(`data/commissions` 안). 이 계획을 쓸 때 문서 밖 0.
5. `tests/`에서 아홉 파일 이름을 다시 Grep해 "근거"의 "옛 조건을 단언하는 테스트" 밖의 단언(조건 클래스 · 지정 부위 · 점수)이 생겼는지 본다. 생겼으면 C2 · C3의 테스트 고침 줄에 더한다(5071과 같은 꼴).
6. `docs/story/characters.md`에서 아홉 판의 줄이 그 판의 조건(어느 부위 · 무엇을 하지 말 것 · "스치기만 해도")을 말하는 곳, 그리고 `data/commissions/chains/masterpiece_2.tres` · `dyers_1.tres` · `dyers_3.tres`의 사연이 앞 · 뒤 판의 셈 꼴을 되받는 곳을 Grep(`스치기만|흠이|손등|머리에 한 줄|가슴께|차례|받아`)으로 본다 — 있으면 C4 4-7이 노트 구절만 고치고, 연계 판의 글이 어긋나면 그 판을 고치지 않고 이 계획의 둘째 문단을 맞춘다(메인이 고르고 design 재검토 몫으로 적음).
7. UI 바탕을 다시 잡는 길은 R08e 작업 0 ⑦과 같다(새 `sonnet` 하위 에이전트의 판정 줄 → 바탕 다시 잡기).

## 작업 목록

새 테스트 파일은 `tests/swap_tests.gd` 하나(T526 · T527).

구현자 지시문에 옮길 것(C1 · C2 · C3 공통): Edit로만 고치고 다시 읽지 않는다, 작업 나무(`C:\godot\bravi-r02b`)의 파일은 Edit 전에 고칠 범위를 한 번 Read한다, 로드한 자원을 고치지 않는다(테스트는 `.duplicate(true)`나 `.new()`의 메모리 객체), 새 이름은 작업 0 ④로 Grep했다, `.tres`의 글은 이 계획의 글을 글자 그대로(첫 문단 줄은 건드리지 않음), 빼기는 '-'(U+002D), 주석은 "왜"만 한 줄, `duel_hud.gd` · `opponent_view.gd` · `duel_core.gd`는 0줄. 범위 밖으로 보이는 고침은 하지 말고 보고.

### C1 — 테스트 틀 · 글 높이 재기 (데이터 0)

| # | 대상 | 할 일 | 완료 확인 |
|---|---|---|---|
| 1-1 | 새 `tests/swap_tests.gd` | T526 · T527(아래 "테스트"). `PLANNED_SWAPS`는 아홉 줄 모두, `R08F_SWAPPED`는 빈 배열(C2 · C3가 채움). 꼴은 `tests/overlay_tests.gd`(list · cleanup · `_expect` · `_result`)와 `tests/sequence_tests.gd`의 `_spawn` · `_free_live_nodes`(252행 둘레)를 본뜬다 | T526 · T527 OK |
| 1-2 | `tests/run_tests.gd` · `tests/impact.psd1` | `run_tests.gd` `TEST_FILES`의 `"res://tests/overlay_tests.gd",`(100행) 다음 줄에 `"res://tests/swap_tests.gd",`. `impact.psd1` `TestChunks.D`(84행) 끝에 `'swap_tests'`, 규칙 `commissions`(35행) `Tests`에 `'swap_tests'` | check.ps1의 표 검사 OK |
| 1-3 | (메인) 바탕 봇 | `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn R08f -Bots oncepipe,afterhand -Budget 450` — 두 걸음의 `stat,` 줄을 보고서용으로 적어 둔다(5064의 바탕) | 보고서에 두 줄 |
| 1-4 | (조건부) `scripts/commission/provoke_condition.gd` 15행 · `tests/provoke_tests.gd` 175행 / `scripts/commission/sequence_condition.gd` 16행 · `tests/sequence_tests.gd` 123행 | T526 ④가 74를 넘는 계획 조건을 찍으면 그 종류만 5069의 K1 / K2. 넘지 않으면 0줄 | T526 ④ · T519(끌어내기 글) · T513(차례 글) OK |

### C2 — 차례 넷 · 대본 줄

| # | 대상 | 할 일 | 완료 확인 |
|---|---|---|---|
| 2-1 | `data/commissions/variants/draper_gown.tres` · `hive_pipe.tres` · `easter_feud.tres`, `data/commissions/chains/dyers_2.tres` | "판마다 바꾸는 것"의 차례 꼴 + 그 판의 절 | T514 · T526 · T117 · T75 · T404 |
| 2-2 | `tests/score_script_tests.gd` | "T490 새 줄"의 C2 여덟, `ROW_COUNT` 88 → 96, 24행 이름 "의뢰 서른넷" → "의뢰 서른여덟"(나머지 글 그대로), 줄 묶음 머리 주석 한 줄 | T490 |
| 2-3 | `tests/swap_tests.gd` | `R08F_SWAPPED`에 `"draper_gown"`, `"dyers_2"`, `"easter_feud"`, `"hive_pipe"` | T526 · T527 |

### C3 — 끌어내기 넷(파일 다섯) · 옛 단언 · 봇

| # | 대상 | 할 일 | 완료 확인 |
|---|---|---|---|
| 3-1 | `data/commissions/variants/bet_head.tres` · `bet_head_pre_hand.tres` · `after_hatter.tres` · `dance_booth.tres`, `data/commissions/chains/masterpiece_1.tres` | "판마다 바꾸는 것"의 끌어내기 꼴 + 그 판의 절. `bet_head` 두 파일은 같은 커밋에 글자까지 같게(T426 ④ · ⑧) | T520 · T526 · T426 · T117 · T75 · T404 |
| 3-2 | `tests/score_script_tests.gd` | 83~87행의 `masterpiece_1` 두 줄(과 82행 머리 주석)을 "T490 새 줄"의 C3 `masterpiece_1` 두 줄로 갈아 끼우고, C3의 나머지 여섯을 C2 줄 뒤에. `ROW_COUNT` 96 → 102, 이름 "의뢰 서른여덟" → "의뢰 마흔하나" | T490 |
| 3-3 | `tests/pair_tests.gd` | 5071: ① 602~605행 — `after_hatter.conditions[0] is ProvokeCondition`(메시지 "…ProvokeCondition 하나가 아니다"), 그 안에서 `finish_part == DT.Part.SWORD_HAND and short_penalty == 25 and hit_penalty == 30`(`count`는 5067이 옮길 수 있어 안 봄). ② `_check_hand_duel`(777~788행) — `done`은 `reason == CONDITION`이고 `hits == [DT.Part.SWORD_HAND]`인 판(점수 조건 `score == 100`을 이 조건으로 갈음하고, 787행의 판마다 단언은 지운다 — 옛 100점 판은 곧 유효타가 손 하나인 판이었고, 판의 흐름이 같아(5064) 그 씨앗이 그대로 선다), 맨 끝 메시지 "[③] 윗줄 봇이 씨앗 1~5에서 칼 든 손으로 끝낸 판이 없다", INFO 줄은 그대로(점수가 찍힘), 함수 머리에 주석 한 줄 "점수는 끌어내기 셈이라 보지 않는다 — 이 봇은 반응을 물러서 피한다(R08f 5071)". ③ 새 도우미 `_provoke_rec(received: int, attacks: Array, end_reason: int) -> DuelRecord`(`_rec` 162행 바로 뒤): t 1.0부터 받아낸 수만큼 `{"type": DuelRecord.TELL_START, "t": t, "is_habit": true, "attack": null, "strike_time": t + 1.0, "duration": 1.0, "height": -1, "heights": []}`와 `{"type": DuelRecord.STRIKE, "t": t + 1.0, "result": DT.StrikeResult.BLOCKED, "situation": DT.Situation.UNGUARDED, "recovery": 0.0}`를 넣고 t += 2.0, 그 뒤 `attacks`를 `_rec`과 같은 꼴(t는 이어서 1초씩)로, 끝 칸은 `_rec`과 같게. ④ 825행의 `after_hatter` 줄을 `[AFTER_HATTER_PATH, 7, _provoke_rec(2, [[H, DT.Part.SWORD_HAND]], DT.EndReason.CONDITION), _provoke_rec(2, [[H, DT.Part.TORSO], [H, DT.Part.LEGS], [H, DT.Part.SWORD_HAND]], DT.EndReason.CONDITION), _rec([], DT.EndReason.TIME_UP)]`로 — N 2에서 100 · 40 · 0, N 1이면 100 · 40 · 0, N 3이면 75 · 15 · 0이라 5067이 N을 어디로 옮겨도 해냄(> `tip_floor` 70) · 부분(1~70) · 못 해냄 구간이 그대로 선다(v2 tech 제안 — 받아낸 둘 · 다른 곳 유효타 둘로 70 문턱에 기대지 않음). `after_hatter`가 3-7로 옛 조건에 돌아가면 3-3 전체가 0줄 | T151 · T152 OK |
| 3-4 | `tests/swap_tests.gd` | `R08F_SWAPPED`에 C3의 다섯 | T526 · T527 |
| 3-5 | `tests/verify.ps1` | 세 곳. ① 걸음 → 스크립트 표 `$scripts`의 123행(`r08dleg = 'run_duel_stats.ps1'; …`가 든 줄) 끝에 `; r08fbet = 'run_duel_stats.ps1'; r08fbetwise = 'run_duel_stats.ps1'; r08fhat = 'run_duel_stats.ps1'; r08fhatwise = 'run_duel_stats.ps1'; r08fhatflee = 'run_duel_stats.ps1'; r08fbooth = 'run_duel_stats.ps1'; r08fboothwise = 'run_duel_stats.ps1'; r08fmast = 'run_duel_stats.ps1'; r08fmastwise = 'run_duel_stats.ps1'` 아홉(빠지면 429~434행이 "unknown step"으로 FAIL). ② 끌어내기 걸음 아홉의 인자(아래 "봇 걸음")를 `r08dnatural`(426행) 줄 바로 뒤에 같은 꼴로, 그 위에 주석 한 줄(`# Plan R08f decision 5067: provoke real boards - plain bot (does not know the habit), wise bot (-Provoke; Lorenzo also -Route late), and r08fhatflee takes the same late route but backs away from Lorenzo's reaction (dodges never count); run with -Bots ...; not in the -Stats list.`). ③ 출력 거름 484행의 배열에 아홉 이름을 더한다(`stat|score|habit|dist`) | `check.ps1 -Bots r08fbet,r08fhatflee`가 걸음마다 네 줄 꼴을 찍음("unknown step" 없음) |
| 3-6 | (메인) 봇 · 띠 · N | "봇 걸음"과 5067 | 보고서에 판마다 줄 · 판단 |
| 3-7 | (조건부 — 5067 갈래 ㄴ. ① · ④의 `git checkout`은 메인이 구현자를 부르기 전에, ② · ③ · ⑤는 구현자) 옛 부위 조건으로 두기 | 그 판(이하 X — `bet_head`면 두 파일 함께)마다 이 차례로. ① `.tres`: `git -C C:\godot\bravi-r02b checkout <C2 커밋> -- <X 경로>`(파일째 — 사연 · 한마디도 옛 조건에 맞는 옛 글로 돌아간다. C2는 이 파일들을 안 고쳤다). ② `tests/swap_tests.gd`: `PLANNED_SWAPS` · `R08F_SWAPPED` · `PRESERVED`에서 X의 줄을 지운다(T526 ①의 집합 · ⑥ INFO의 기대는 그만큼 준다 — 보고서에 수). ③ `tests/score_script_tests.gd`: X가 `bet_head` · `after_hatter` · `dance_booth`면 그 판의 C3 두 줄과 `ROW_COUNT` −2, 이름의 의뢰 수 −1(예: `dance_booth`만 → 100 · "의뢰 마흔"). X가 `masterpiece_1`이면 82~87행을 C2 커밋의 옛 두 줄 · 주석으로 되돌리고 `ROW_COUNT` · 이름은 그대로(갈아 끼운 줄이라 수가 안 바뀐다). C3 머리 주석의 "판 넷"은 남은 수로. ④ `tests/pair_tests.gd`: X가 `after_hatter`일 때만 3-3 전체를 되돌린다(`git checkout <C2 커밋> -- tests/pair_tests.gd`). ⑤ `tests/verify.ps1`: X의 걸음 두(로렌초는 셋) 줄을 `$scripts` · 인자 · 484행 거름에서 지운다(잰 줄은 보고서에 남김). ⑥ 확인 "C3 뒤" 1 · 2를 다시. 메인은 보고서 4번에 "X — N 2 · 3 모두 모르는 손이 띠 위(수), 옛 부위 조건으로 둠. 예비와 바꿀지(새 사연 · 다음 계획) / 이대로 둘지"를 사용자 결정으로, BACKLOG R08f-1에 같은 줄, DECISIONS 5067 줄 · 4-2 · 4-4의 판 수를 남은 판으로 | T526(남은 판) · T490(줄 수) · T151 · T152 · "unknown step" 없음 |

C2 · C3에서 `scripts/` · `scenes/`는 0줄이다. 목록 밖 의뢰를 보는 테스트가 깨지면 데이터를 되돌리지 말고 보고한다. 아홉 판의 옛 조건 · 점수를 단언하는 테스트가 더 나오면(작업 0 ⑤가 놓친 것) 5071과 같은 꼴(뜻은 그대로, 새 조건으로)로 고치고 보고한다.

### C4 — 문서 (메인)

| # | 대상 | 할 일 |
|---|---|---|
| 4-1 | `docs/DECISIONS.md` | 5061~5073 한 줄씩("내용" 칸을 줄여서, "메인이 대신 고름"). N을 옮겼으면 5067 줄에 판과 값, K1 · K2를 했으면 5069 줄에 |
| 4-2 | `docs/rules/commissions.md` 조건 타입 절의 차례 · 끌어내기 단락 | 진짜 판 여덟(이름 · 단계 / 끝 부위 · N), 앞 단계는 스침(5062), 끝 부위 = 갈음 전 부위(5063), 게이지 판에 덧조건 없음(5070), 사연 · 한마디 규칙(5065 · 5066), 로렌초의 헛침(5068) |
| 4-3 | `CLAUDE.md` 9장 진행 중 ② | "R08f 끝 · 다음은 R08g". 4장은 그대로 |
| 4-4 | `docs/plans/R08-quest-variety-roadmap.md` | v5: 5-2 표 — `bet_head*` 줄을 끌어내기(07 붙어 있음 · 머리, 5061)로, `dance_shove` 줄에 "그대로 — foe 묶음(5061)", 예비 `hive_pipe`를 차례(다리 → 손)로 올린 줄, 157행의 셈을 보고서가 다시 센 수(파일 48 → 40 · 한 번뿐 5 → 2 · 같은 판 수)로 |
| 4-5 | `docs/reports/R08f-swap.md`, `docs/PROGRESS.md` 끝, `docs/HANDOFF.md`(규칙 갈래 문단 — 다음은 R08g, 앞 문단은 `HANDOFF_HISTORY.md` 머리로) | 보고서에 봇 줄(1-3 · 3-6)과 판단, `stat,` 같음(5064), T526 ④ · ⑥의 INFO(글 높이 · 파일 셈), 작업 0 ③ · ⑥의 갈림, 맞바꿈(5061), "스토리 갈래에 알릴 파일" |
| 4-6 | `docs/BACKLOG.md` | R08d-3 닫음(→ 5063 · 5067의 봇 줄 — 3-7로 옛 조건에 둔 판이 있으면 닫지 않고 그 판을 R08f-1로 넘긴다고 적음). 새 줄은 생긴 것만: R08f-1(띠 밖 N · 3-7로 옛 조건에 둔 판과 사용자 결정), R08f-2 **[합침]** 늦은 단(02 · 03 · 06 · 07 · 08 · 12 · 13)이 공용에 든 뒤 `r08f*` 걸음을 다시 잰다(R08e-2 꼴 — 이 계획의 N은 `ac5a365`의 단, 스토리 가지는 아홉 판을 안 고쳐 파일은 안 겹치고 `score_script_tests.gd`의 `ROW_COUNT` · 이름 줄 · `verify.ps1`의 걸음 줄만 겹칠 수 있다), R08f-3 **[테스트]** `_condition_sig`(`character_tests.gd` 692행)는 자원 배열을 `str()`로 적어 차례 판이 같은 판 사본 · foe 묶음에 들면 T426 ④가 늘 어긋난다 — 그런 판이 서기 전에 서명이 단계 자원을 풀어 적게, R08f-4(5068 — playtester가 귀띔이 헷갈린다고 하면). R08e-4(다음 손맛 판)에 "R08f의 진짜 판 — 7일차 `after_hatter`의 끌어내기가 이른가 · 되풀이 `bet_head`의 끌어내기가 잦은가 · 26일차 `hive_pipe` 다리 → 손 차례" 한 줄을 더한다. R08e-5는 열어 둔다(스토리가 게이지 판에 덧조건을 얹을 때의 줄) |
| 4-7 | `docs/story/characters.md` | 작업 0 ⑥이 0이면 0줄 |

## 테스트 (T526 · T527 — `tests/swap_tests.gd`, 남는 번호 T528 · T529)

머리의 상수(`DT := preload("res://scripts/duel/duel_types.gd")`, 파일 이름은 `resource_path.get_file().get_basename()`):
- `PLANNED_SWAPS`: 줄기 이름 → 칸. 차례 `{"kind": "seq", "steps": [[앞 부위, false], [뒤 부위, true]]}` — `draper_gown` [[SWORD_ARM, false], [SWORD_HAND, true]] · `dyers_2` [[SWORD_ARM, false], [HEAD, true]] · `easter_feud` [[SWORD_ARM, false], [HEAD, true]] · `hive_pipe` [[LEGS, false], [SWORD_HAND, true]]. 끌어내기 `{"kind": "provoke", "finish": 부위, "count": 2}` — `bet_head` · `bet_head_pre_hand` HEAD · `after_hatter` SWORD_HAND · `dance_booth` TORSO · `masterpiece_1` TORSO. (5067로 N을 옮기면 그 판의 `count`만 고친다.)
- `R08F_SWAPPED: Array[String]` — C1 빈 배열, C2 넷, C3 아홉.
- `PRESERVED`: 줄기 이름 → 글 목록 — `after_hatter` "값은 제가 치릅죠, 이웃이니까" · `dyers_2` "한철은 거울 앞에서 나오지 않으실 겁니다" · `masterpiece_1` "제 스승이 베틀집 과부 마님인데" · `draper_gown` "교본 첫 장" · "얼굴은 두시오" · "나머지는 학위 날이라나" · `hive_pipe` "벌보다 제가 먼저 욕을 먹습니다" · `bet_head`와 `bet_head_pre_hand` "머리에 먼저 줄이 서느냐" · "크게 흔들린 뒤에야 머리가 열리니" · `easter_feud` "단단히 흔들어 놓은 뒤에야 머리에 닿는답니다" · `dance_booth` "관리 팔다리를 베면 천막이 하나 더 늘 거예요".

**T526 갈음한 판의 데이터**(5061~5063 · 5065 · 5070).
- ① `CommissionLibrary.load_tree("res://data/commissions")`에서 본 조건에 `SequenceCondition` 또는 `ProvokeCondition`이 든 판의 줄기 집합 == `R08F_SWAPPED` 집합(C1 빈 · C2 넷 · C3 아홉).
- ② `R08F_SWAPPED`의 판마다: 본 조건 하나 · `PLANNED_SWAPS`의 종류와 같은 클래스. 차례면 단계 수 · 단계마다 `part` · `need_hit`이 표와 같고 `order_penalty` 25 · `skip_penalty` 50 · `hit_penalty` 30. 끌어내기면 `count` == 표 · `short_penalty` 25 · `hit_penalty` 30 · `finish_part` == 표. **`modifiers`가 비었다**(5070).
- ③ 글: `R08F_SWAPPED`의 판마다 사연에 '0'~'9'가 없고, 끌어내기 판은 둘째 문단(`dialogue.split("\n")[1]`)에 "피하지 말고"가 든다 — `bet_head` · `bet_head_pre_hand`만 "한 칸만 빠져서"(5065). `PRESERVED`의 글이 그 판의 `dialogue` 또는 `success_line`에 그대로 든다.
- ④ **글 높이**(5069 · 5070): `PLANNED_SWAPS`의 아홉 모두(데이터를 읽지 않고) 메모리 조건을 짓는다 — 차례는 `SequenceCondition.new()`에 `SequenceStep.new()`(`part` · `need_hit`)를 표대로, 끌어내기는 `ProvokeCondition.new()`에 `count` · `finish_part`. T75와 같은 잣대(`ThemeDB.get_project_theme().default_font.get_multiline_string_size(cond.describe(), HORIZONTAL_ALIGNMENT_LEFT, 310, 16).y` — `manuscript_tests.gd` 105 · 126 · 250행)로 잰 높이 ≤ 74. 판마다 "INFO T526 ④ <줄기> 조건 글 높이 N"도 찍는다. 이 단언이 C1에서 깨지면 5069의 K1 / K2다(데이터를 넣기 전에 안다).
- ⑤ `dance_shove` · `dance_shove_s1_done`은 본 조건이 `TargetPartCondition` 하나 · `target_part` 칼 든 팔(3)이다 — 메시지 "foe 묶음은 S0 · S1의 조건이 같아야 해 바꾸지 않았다(R08f 5061)".
- ⑥ INFO: 트리에서 덧조건 없는 `TargetPartCondition` · `graze_penalty` ≤ 0 판의 파일 수, 그 가운데 `preload("res://tests/chain_tests.gd").ONE_OFFS`의 열쇠인 줄기 수를 "INFO T526 ⑥ 부위 · 유효타만 파일 N · 한 번뿐인 판 M (줄기들)"로 찍는다. 단언은 하지 않는다 — 보고서 셈의 바탕이고, 기대는 C1 대비 C2 파일 −4 · 한 번뿐 −2(`hive_pipe` · `easter_feud`), C3 파일 −8 · 한 번뿐 −3(+`dance_booth`). C1의 파일 수가 48이 아니면 보고서에 그 수와 까닭(로드맵의 셈과 다른 판)을 적는다. `ONE_OFFS`는 로드맵의 "한 번뿐인 판 9"와 줄기 몇이 다를 수 있다(`raffaele_pond` · `draper_belt` 없음, `draper_awning` 있음) — 보고서는 로드맵 셈(5 → 2)과 이 줄을 함께 적는다. `ONE_OFFS`를 preload로 못 읽으면 그 열한 줄기를 이 파일의 상수로 옮기고 보고.

**T527 결투 화면의 갈음한 판**(5017 · 5037 · 5070 — T515 · T522의 꼴을 진짜 판에). `R08F_SWAPPED`의 판마다 `load(path).duplicate(true)`로 결투 장면을 띄워(`sequence_tests.gd` `_spawn` — `mouse_aim_enabled` 거짓, `rng_seed` 1) 한 프레임(`advance(1.0 / 60.0)`) 뒤:
- ① `core.conditions`가 하나이고 표의 클래스다.
- ② 게이지(`hud.get("_meter")`)가 보이고, 차례면 `meter.call("shown_text") == "0/2 다음 %s 스침" % DT.PART_NAMES[앞 부위]`, 끌어내기면 `str(meter.get("text")).contains("버릇 받아냄 0/%d" % count)`.
- ③ 조건 칸(`hud.get("_condition_label")`)의 줄 수가 보이는 줄 수 안(`sequence_tests.gd` 238~247행의 두 갈래를 그대로).
- 판마다 장면을 지운다(`_free_live_nodes`). C1(빈 표)에서는 "INFO T527 0판"만 찍고 OK.

## T490 새 줄 (`tests/score_script_tests.gd`, 경로는 `VARIANTS` · `CHAINS` 상수)

모든 줄의 `ends`는 참(마지막 이벤트에서 `check_end`가 처음 선다 — 스침 · 막힘 · 다른 곳 유효타 · 반응 이벤트는 판을 끝내지 않는다), 끝 사유는 `win`(= `EndReason.CONDITION`). `HAND`는 파일 머리의 `DT.Part.SWORD_HAND`. 끌어내기 줄은 R08d 줄과 같이 받아낸 수를 3 또는 0으로 둬 N 1~3 어디서나 띠 안이다(5067로 N을 옮겨도 줄은 그대로).

| 커밋 | 의뢰 | 대본 | 이벤트 | 손셈 | 띠 |
|---|---|---|---|---|---|
| C2 | variants/draper_gown | 해냄 | `_attack(4, GRAZE, TORSO)` → `_attack(8, GRAZE, SWORD_ARM)` → `_attack(12, HIT, HAND)` | 몸통 스침 공짜 · 팔 단계 · 손 끝 | 100 |
| C2 | variants/draper_gown | 거꾸로 | `_attack(4, GRAZE, HAND)` → `_attack(8, GRAZE, SWORD_ARM)` → `_attack(12, HIT, HAND)` | 뒤 부위 먼저 스침 -25 | 75 |
| C2 | chains/dyers_2 | 해냄 | `_attack(4, GRAZE, TORSO)` → `_attack(8, GRAZE, SWORD_ARM)` → `_attack(12, HIT, HEAD)` | | 100 |
| C2 | chains/dyers_2 | 앞 단계 빠짐 | `_attack(4, GRAZE, TORSO)` → `_attack(8, HIT, HEAD)` | 건너뜀 -50 | 50 |
| C2 | variants/easter_feud | 해냄 | `_attack(4, GRAZE, SWORD_ARM)` → `_attack(8, GRAZE, SWORD_ARM)` → `_attack(12, HIT, HEAD)` | 팔 둘째 스침은 지난 단계라 공짜 | 100 |
| C2 | variants/easter_feud | 거꾸로 | `_attack(4, GRAZE, HEAD)` → `_attack(8, GRAZE, SWORD_ARM)` → `_attack(12, HIT, HEAD)` | -25 | 75 |
| C2 | variants/hive_pipe | 해냄 | `_attack(4, GRAZE, TORSO)` → `_attack(8, GRAZE, LEGS)` → `_attack(12, HIT, HAND)` | | 100 |
| C2 | variants/hive_pipe | 다른 곳 | `_attack(4, GRAZE, LEGS)` → `_attack(8, HIT, TORSO)` → `_attack(12, HIT, HAND)` | 다른 곳 유효타 -30 | 70 |
| C3 | chains/masterpiece_1 | 해냄 | `_attack(2, GRAZE, TORSO)` → `_attack(3, GRAZE, TORSO)` → `_habit_tell(4)` → `_strike(5, BLOCKED)` → `_attack(7, GRAZE, TORSO)` → `_attack(8, GRAZE, TORSO)` → `_habit_tell(9)` → `_strike(10, PARRIED)` → `_attack(12, GRAZE, TORSO)` → `_attack(13, GRAZE, TORSO)` → `_habit_tell(14)` → `_strike(15, BLOCKED)` → `_attack(19, HIT, TORSO)` | 받아냄 3 | 100 |
| C3 | chains/masterpiece_1 | 일찍 | `_attack(3, GRAZE, TORSO)` → `_attack(5, GRAZE, TORSO)` → `_attack(8, HIT, TORSO)` | 받아냄 0 → 100 − 25N | 25~75 |
| C3 | variants/bet_head | 해냄 | `_habit_tell(4)` → `_strike(5, BLOCKED, {"shove": true})` → `_habit_tell(9)` → `_strike(10, BLOCKED)` → `_habit_tell(14)` → `_strike(15, PARRIED)` → `_habit_tell(19)` → `_strike(20, BLOCKED)` → `_attack(24, HIT, HEAD)` | 밀려난 하나는 안 셈, 받아냄 3 | 100 |
| C3 | variants/bet_head | 밀려남 | `_habit_tell(4)` → `_strike(5, BLOCKED, {"shove": true})` → `_habit_tell(9)` → `_strike(10, BLOCKED, {"shove": true})` → `_attack(14, HIT, HEAD)` | 받아냄 0 | 25~75 |
| C3 | variants/after_hatter | 해냄 | `_habit_tell(5)` → `_strike(6, BLOCKED)` → `_habit_tell(10)` → `_strike(11, BLOCKED)` → `_habit_tell(15)` → `_strike(16, PARRIED)` → `_attack(20, HIT, HAND)` | 받아냄 3 | 100 |
| C3 | variants/after_hatter | 물러섬 | `_habit_tell(5)` → `_strike(6, WHIFF)` → `_habit_tell(10)` → `_strike(11, WHIFF)` → `_habit_tell(15)` → `_strike(16, WHIFF)` → `_attack(20, HIT, HAND)` | 헛침은 안 셈(5068) | 25~75 |
| C3 | variants/dance_booth | 해냄 | `_habit_tell(4)` → `_strike(5, BLOCKED)` → `_habit_tell(9)` → `_strike(10, PARRIED)` → `_habit_tell(14)` → `_strike(15, BLOCKED)` → `_attack(19, HIT, TORSO)` | 받아냄 3 | 100 |
| C3 | variants/dance_booth | 다른 곳 | `_habit_tell(4)` → `_strike(5, BLOCKED)` → `_habit_tell(9)` → `_strike(10, BLOCKED)` → `_habit_tell(14)` → `_strike(15, BLOCKED)` → `_attack(18, HIT, SWORD_ARM)` → `_attack(22, HIT, TORSO)` | 팔 유효타는 끝내지 않고 -30 | 70 |

(이벤트 표기의 `GRAZE` · `HIT` · `BLOCKED` 등은 파일의 `AR.` · `SR.`, 부위는 `PART.`, 시각은 실수 `4.0` 꼴.) 머리 주석 두 줄: C2 "R08f의 차례 판 넷(결정 5062): 앞 단계 스침 → 마지막 유효타, 어김 -25 · 건너뜀 -50 · 다른 곳 유효타 -30(R08b 줄과 같은 셈)." · C3 "R08f의 끌어내기 판 넷(결정 5063): 끝 부위는 갈음 전 지정 부위. 받아낸 수가 3 또는 0이라 N 1~3 어디서나 띠 안, 다른 곳 유효타 -30." `KIND_COUNT` 10 그대로(부위 종류는 `physician_2` 줄 등이 계속 덮는다).

## 봇 걸음 (C3 3-5 · 3-6, `tests/verify.ps1` — `r08dnatural` 줄 뒤, `-Bots`로만)

| 걸음 | 인자 | 손 |
|---|---|---|
| `r08fbet` | `'-Commission', 'res://data/commissions/variants/bet_head.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Finisher', 'head', '-Habits'` | 모르는 손 |
| `r08fbetwise` | 위 + `'-Route', 'close', '-ShoveStep', '-Provoke', 'on'` | 아는 손(`r08dshovewise` 꼴) |
| `r08fhat` | `'-Commission', 'res://data/commissions/variants/after_hatter.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '2', '-Finisher', 'top', '-Habits'` | 모르는 손 |
| `r08fhatwise` | 위 + `'-Route', 'late', '-Provoke', 'on'` | 아는 손(`r08ddivewise` 꼴) |
| `r08fhatflee` | 위(`r08fhat`) + `'-Route', 'late', '-HabitDive', 'retreat', '-Provoke', 'on'` | 물러서기만(`r08ddiveflee` 꼴 — 5068). 아는 손과 길이 같아 둘은 반응을 막느냐 물러서느냐만 다르다(`-HabitDive`는 `-Route`가 있어야 읽힌다 — `duel_stats.gd` 475~476 · 837 · 859행) |
| `r08fbooth` | `'-Commission', 'res://data/commissions/variants/dance_booth.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Habits'` | 모르는 손(마무리 기본 = 가운데 중단 = 몸통) |
| `r08fboothwise` | 위 + `'-Provoke', 'on'` | 아는 손 |
| `r08fmast` | `'-Commission', 'res://data/commissions/chains/masterpiece_1.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '1', '-Meet', 'mid', '-Counter', 'thrust', '-Habits'` | 모르는 손(`mast1` 꼴) |
| `r08fmastwise` | 위 + `'-Provoke', 'on'` | 아는 손 |

단은 그날의 단("근거"의 날과 단). 메인이 `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn R08f -Bots r08fbet,r08fbetwise,r08fhat,r08fhatwise,r08fhatflee,r08fbooth,r08fboothwise,r08fmast,r08fmastwise -Budget 450`(`PARTIAL`이면 같은 명령). 판마다 `score,` 줄의 100점 판 수 · `stat,` 평균 판 길이 · `habit,` 줄을 5067의 띠와 견주고, 옮긴 판은 그 판의 걸음만 다시. 차례 넷은 바탕만: `-Bots dyers2,oncefeud,oncepipe,gown`(옛 걸음 — `stat,`은 바꾸기 전과 같은 꼴, `score,`는 차례를 모르는 봇의 바닥. 통과 조건 아님, 보고서 한 줄씩).

## 확인

믿는 바탕: `ac5a365`의 트리(공용 `stage6-content`). 모든 명령은 `C:\godot\bravi-r02b`에서 메인이 **전경으로**, `PARTIAL`이면 같은 명령을 다시. 데이터 커밋 뒤의 "따로 고름" 줄은 규칙 `commissions`가 안 고르는 데이터 규칙 테스트를 부르는 것이다("근거"의 고름).

**C1 뒤**
1. `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn R08f -Budget 450`
   - 고름: **Full**(`tests/run_tests.gd` · `tests/impact.psd1`이 바뀜 — R08e C1과 같은 까닭).
   - 기대 요약: `OK` — 새 T526(① 빈 집합 · ④ 아홉 모두 ≤ 74 · ⑤ · ⑥ INFO) · T527(0판), 그 밖 모두 그대로(T490 88줄 · T514 · T520 · T75 · 이벤트 골든 · 걷기 골든 SAME · UI 바탕과 같음).
   - **T526 ④가 깨지면**: 1-4(5069의 K1 / K2)를 같은 C1에 넣고 다시. K를 넣은 뒤 UI가 다르면 시험 의뢰 카드가 아니라(시험 판은 끝 부위 갈래를 안 씀) 새어 나간 것 — 멈추고 보고.
2. 작업 1-3(바탕 봇 둘).
3. `git diff --stat ac5a365 -- data scenes`가 빈 줄, `git diff --stat ac5a365 -- scripts`가 빈 줄(K를 넣었으면 그 파일 하나 · 한 줄).

**C2 뒤**
1. `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn R08f -Budget 450`
   - 고름: 규칙 `commissions`(이제 `swap_tests` 포함 + storygold · storygold100 · UI `select-many` · `select-story` · `select-posture`) + 되짚는 색인.
   - 기대 요약: `OK`, T526 · T527(넷) · T490(96줄), **걷기 골든 SAME**, 이벤트 골든 같음. UI: `select*`는 T523 ⑦의 "select-story 고른 판"이 C1 줄과 같고 그 판이 아홉 밖이면 바탕과 같다. 달라졌거나 고른 판이 아홉 안이면 `select-story`가 다르다(정상) — 새 하위 에이전트(`sonnet`)에게 장 경로를 주고 "사연이 칸 안에 들고 스크롤이 없는가 · 조건 줄이 잘리지 않는가"의 판정 줄만 받아 바탕을 다시 잡는다(작업 0 ⑦). 그 밖의 장이 다르면 새어 나간 것.
2. 따로 고름: `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn R08f -Tests sequence_tests,manuscript_tests,character_tests,chain_tests,chapter_tests,sequel_tests,client_line_tests,stage6_tests,week2_frame_tests,commission_tests -Budget 450` → `OK`(T514 INFO 차례 판 2 + 4 · T75 · T426 · T404 둘인 열쇠 수 그대로 · T429 그대로).
3. 바탕 봇: `-Bots oncepipe` → `stat,` 줄이 C1 1-3의 줄과 글자까지 같다(5064). 다르면 멈추고 보고. 이어 `-Bots dyers2,oncefeud,gown`(바탕, 보고서 한 줄씩).
4. `git diff --stat <C1 커밋> -- scripts scenes data/days data/tales data/story data/opponents data/trials`가 빈 줄. `git diff <C1 커밋> -- data/commissions | Select-String '^[-+]dialogue = '`가 0줄(첫 문단 그대로 — 5065).

**C3 뒤**
1. `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn R08f -Budget 450` → `OK`, T526 · T527(아홉) · T490(102줄), 걷기 골든 SAME, 이벤트 골든 같음. UI: `counter-after-hatter`는 다르다(정상 — 사연 둘째 문단 · 조건 줄) — `sonnet` 판정("사연이 말풍선 안에서 잘리거나 넘치지 않는가 · 조건 줄 '버릇 끌어내기 — …칼 든 손에 유효타…'가 다 보이는가 · 글이 겹치지 않는가") 뒤 바탕을 다시 잡는다. `client_shots`의 `counter-lucia`(`masterpiece_1`)가 고름에 들어 다르면 같은 판정. `select-story`는 C2와 같은 규칙.
2. 따로 고름: `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn R08f -Tests provoke_tests,pair_tests,manuscript_tests,character_tests,chain_tests,chapter_tests,sequel_tests,client_line_tests,reputation_tests,day_tests,counter_art_tests,stage6_tests,week2_frame_tests -Budget 450` → `OK`(T520 INFO 끌어내기 판 5 · T151 · T152 · T426 ④ ⑧ · T75 · T404).
3. 바탕 봇: `-Bots afterhand` → `stat,` 줄이 C1 1-3의 줄과 글자까지 같다(5064).
4. 작업 3-6(봇 아홉 · 띠 · N). N을 옮겼으면 그 판의 `.tres` · 둘째 문단의 낱말 · `PLANNED_SWAPS`의 `count`를 고친 뒤 1의 명령을 한 번 더(T520 ③ · T526 ②). N 3에서도 띠를 못 맞춘 판은 작업 3-7(옛 부위 조건) 뒤 1 · 2의 명령을 한 번 더 — T520 INFO의 끌어내기 판 수 · T526 ⑥ INFO가 그만큼 준다.
5. **playtester** 한 번(차례는 메인이 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi\tests\wait_turn.ps1 -Name R08f -MaxWaitSec 0` 백그라운드로 먼저, 끝나면 `-Release`). 연습 화면 의뢰 목록에서 진짜 판을 골라 결투를 연다 — 창에서만 보이는 것 넷:
   - ① `hive_pipe`(양봉가 체칠리아 × 브루노): 왼쪽 위 게이지가 "0/2 다음 다리 스침"이고 조건 글(차례 — …)이 게이지와 겹치지 않는다. 다리를 한 번 스치면 게이지가 "1/2 다음 칼 든 손 유효타"로 바뀐다.
   - ② `after_hatter`(제빵사 굴리엘모 × 로렌초): 게이지 "버릇 받아냄 0/2", 조건 글이 셋째 줄 안 · 게이지와 겹침 없음. 상대가 무너졌을 때 상태 글자 곁에 "치지 마라 — 버릇 0/2"가 선다.
   - ③ 같은 판에서 칼을 세 번 스쳐 로렌초의 성난 뛰어들기를 끌어냈을 때 그 예비 동작 곁의 귀띔 글을 그대로 한 줄로 적고, 의뢰의 "물러서 피하지 말고 막아서"와 엇갈려 보이는지 판정 한 줄(5068).
   - ④ `bet_head`(노름꾼 가스파로 × 굴리엘모): 게이지 "버릇 받아냄 0/2", 조건 글 끝 부위 "머리".
   - 연습 화면에서 진짜 판을 못 고르면(목록 쪽 넘김) 그 사실만 적고 ①~④를 시험 판 꼴로 대신하지 않는다.

**계획 끝**(C4 커밋 앞, HANDOFF "다음은 R08g" 앞): `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn R08f -Full -Long -Budget 450` → `OK`, **걷기 골든 500(`storygold500`)도 SAME**(5064 — 500일 골든은 `-Long`에서만 돈다).

손맛(차례 · 끌어내기가 진짜 판의 손을 바꾸는가)은 이 계획에서 묻지 않는다 — 판 R8에서 시험 판으로 받았고, 진짜 판의 느낌은 R07 끝의 물음이나 다음 손맛 판(BACKLOG R08e-4 줄에 더함)에 싣는다.

## 스토리 갈래에 알릴 파일 (`C:\godot\bravi` · `bravi-096e2` · `bravi-095` — R08f가 공용에 들 때 HANDOFF 알림 줄로)

- 판 아홉: `data/commissions/variants/bet_head.tres` · `bet_head_pre_hand.tres` · `after_hatter.tres` · `dance_booth.tres` · `draper_gown.tres` · `easter_feud.tres` · `hive_pipe.tres`, `data/commissions/chains/dyers_2.tres` · `masterpiece_1.tres` — 5행 ext · 조건 블록 · `conditions` 줄 · (차례 판) 7행 ext와 `load_steps` 11 · 사연 둘째 문단 줄 · `partial_line` · `fail_line`. 첫 문단 · 플래그 · 해냄 줄은 그대로라, 첫 문단(귀띔)이나 플래그를 고친 가지와는 `load_steps` · ext 줄만 겹친다(손으로 둘 다 살림).
- **`dance_shove`는 바꾸지 않았다**(5061 — foe 묶음). 로드맵 목록의 그 자리를 `hive_pipe`(26일차 한 번뿐인 판)가 차례로 맡았다.
- 새 판에 차례 · 끌어내기를 쓰는 스토리 글은 5021 · 5040 · 5065(끌어내기 둘째 문단에 "피하지 말고")를 따르고, 게이지 판에는 덧조건을 얹지 않는다(5070 — R08e-5). 차례 판을 같은 판 사본 · foe 묶음에 넣으려면 먼저 BACKLOG R08f-3(`_condition_sig`).
- 끌어내기의 끝 부위가 있는 조건 글이 결투 화면 셋째 줄 안에 드는지는 `tests/swap_tests.gd` T526 ④가 잰다(K1을 했으면 `provoke_condition.gd`의 그 글이 바뀌었다).
- 테스트: 새 `tests/swap_tests.gd`(T526 — **트리에서 차례 · 끌어내기 판은 `R08F_SWAPPED` 아홉뿐이어야 한다**: 스토리가 새 판에 차례 · 끌어내기를 쓰면 `PLANNED_SWAPS` · `R08F_SWAPPED`에 한 줄씩), `tests/score_script_tests.gd`(`ROW_COUNT` 102 · 이름 "의뢰 마흔하나" · `masterpiece_1` 줄이 끌어내기 줄), `tests/pair_tests.gd`(T151 ① · T152 ③ ⑤ · `_provoke_rec`), `tests/verify.ps1`(걸음 `r08f*` 아홉 · 484행 거름), `tests/run_tests.gd`, `tests/impact.psd1`(규칙 `commissions` · 조각 D).
- UI 바탕 `counter-after-hatter`(그리고 다르면 `counter-lucia` · `select-story`).
- 걷기 골든은 안 움직인다(5064). 늦은 단(02 · 03 · 06 · 07 · 08 · 12 · 13)이 공용에 들면 `r08f*` 걸음을 다시 잰다(BACKLOG R08f-2).

## 넘기는 것

- **R08g**(5051): 무장 해제의 짧은 틈. 이 계획은 판정 · 조건 코드를 건드리지 않는다(K1 · K2는 글 한 줄).
- **R07**: 로드맵의 "바꿀 판 16" 셈을 5061의 맞바꿈으로 다시 적은 표(4-4)를 점검의 바탕으로.
- 테스트 번호 T528 · T529는 비어 있다.

## 위험

- **R1 끝 부위가 있는 끌어내기 글이 넷째 줄로 넘침** — 이 갈래(진짜 판)는 처음 결투 화면에 선다. C1의 T526 ④가 데이터 전에 재고 5069의 K1로 줄인다. K1로도 넘으면 멈추고 보고(끝 부위를 -1로 두는 길은 `-1` 글도 비슷하게 길어 답이 아니다).
- **R2 N 2가 03 · 08 · 13에서 모르는 손에도 차는 판**(R08d-3 자연 끌어냄 약 둘) — 끝 부위로 손을 하나 더 얹었지만(5063), 봇 모르는 손이 띠(≤ 20/60) 밖이면 N 3으로 한 번 옮긴다(5067). N 3에서 로렌초 2단은 스침이 아홉 번 들어 판이 길어질 수 있다 — 아는 손 평균 ≤ 120초가 받친다. N 3에서도 띠를 못 맞추면 그 판은 옛 부위 조건으로 둔다(5067 갈래 ㄴ · 3-7) — 끌어내기 진짜 판이 넷보다 줄 수 있고(가장 걸리기 쉬운 것은 트리거 부위 = 끝 부위인 `dance_booth` · `masterpiece_1`), 예비와 바꾸는 것은 사용자 결정으로 다음 계획.
- **R3 로렌초의 귀띔 글과 의뢰 글의 엇갈림**(5068) — 화면의 귀띔은 "물러서거나 막아라", 의뢰는 "물러서 피하지 말고". playtester ③이 보고, 헷갈리면 R08f-4(코드 길)로. 판 R8에서 시험 판 `r08d_rival_dive`(세라피나 뛰어들기)도 같은 꼴이었고 물음이 오지 않았다.
- **R4 `bet_head`가 되풀이 판이라 끌어내기 판이 자주 선다**(100일 중 19번) — 같은 손이 잦으면 질릴 수 있다. 꼬리의 폭(T409)은 파일 단위라 그대로고, 다른 꼬리 판(`dance_shove` · `draper_apron` 등)은 부위 판으로 남는다. 손맛 판의 물음(R08e-4 줄)에 싣는다.
- **R5 `after_hatter`는 1주차(7일차)의 판이다** — 끌어내기가 처음 서는 진짜 판이 2단 로렌초다. 조건 글 · 게이지 · "치지 마라" 귀띔이 가르치고, 봇 아는 손 띠가 받친다. 손맛 판의 물음에 싣는다.
- **R6 데이터만 바뀐 커밋의 고름이 얇음** — 확인 절의 "따로 고름"과 계획 끝 `-Full -Long`이 받친다.
- **R7 한 날의 겹침**(5073) — 19 · 26 · 27일차. 받아들였고 보고서에 적는다.

## 사용자 결정 필요

지금은 없음. 맞바꿈(5061) · 단계 · 끝 부위 · N · 글은 위임 안(메인이 대신 고름)이고, 보고서 4번에 맞바꿈을 한 줄로 알린다.

**조건부(5067 갈래 ㄴ이 일어나면 — 보고서 4번)**: N 2 · 3 모두 버릇을 모르는 손이 띠 위로 해낸 판(옛 부위 조건으로 둠, 3-7)을 ① 예비 판과 바꿔 끌어내기를 새로 쓸지(새 사연 · 다음 계획 — 끌어내기 진짜 판 수를 넷으로 되돌림) ② 옛 부위 조건 그대로 둘지(끌어내기 진짜 판이 그만큼 적은 채 R08g · R07로). 답에 따라 R07 점검의 "바꿀 판 16" 셈과 로드맵 5-2 표가 달라진다. `dance_shove`를 꼭 끌어내기로 원하면 foe 사본의 조건 규칙(2535)을 다시 정하는 새 물음이 된다.
