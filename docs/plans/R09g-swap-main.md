# 계획 R09g — 바꾸기 ㄴ: 본 조건을 갈음하는 판 (관중 앞에서 셋 · 끌어내기 하나, 끌어내기 판의 발동 조건 글 넓히기)

- 계획 번호: R09g (로드맵 `docs/plans/R09-second-bundle-roadmap.md` v2의 R09g 줄, R09f 뒤 · R09h 앞)
- 버전: **v1.1** (2026-12-13) — v1 → v1.1(메인이 고침, 결정 7110): tech T1 — C3 3-2 ③ T175 부분 줄의 타격 차례(다른 곳 유효타를 끝 부위 앞에), 권고 — C2 check 절에 UI 장이 다를 때의 길 · "다른 갈래에 알릴 것"의 테스트 목록에 `swap_tests.gd` · `flourish_tests.gd`. design APPROVE(권고: U1의 추천을 다로 — U1이 서면 메인이 선택창에 다를 추천으로 올린다)
- 개발 단계: CLAUDE.md 9장 단계 밖 갈래(규칙 갈래 R — 진행 중 ②). 어느 단계로도 넘어가지 않는다.
- 작업 나무: `C:/godot/bravi-r02b`, 가지 `R09g-swap-main`(바탕 478fe90 — R09f 끝, `check.ps1 -Full -Long` OK 트리 40e2b58). 아래 경로는 모두 이 폴더 기준. `C:/godot/bravi`는 읽지도 고치지도 않는다.
- 검토: 조건 · 사연 · 봇 띠가 걸린다 — design · tech 둘 다.
- **`scripts/`는 고치지 않는다**(조건 클래스 셋 — `FlourishCondition` · `ProvokeCondition`(`trigger_note` 칸 포함) — 이 다 있다). 데이터 · 테스트 · `tests/verify.ps1`만. 구현 중 `scripts/`를 고쳐야 할 것처럼 보이면 멈추고 보고.

## 근거

- **로드맵** 4절(65~88행): R09g 몫 = `chains/town_gown_3`(12 페루초 — "광장 판") · `chains/relic_3`(11 로산나 — "광장에서 … 행렬") · `chains/dojo_2`(06 베아트리체 — 도장 마루를 다투는 판) 관중 앞에서, `variants/customs_boots`(03 로렌초) 끌어내기("같은 상대 `after_hatter`가 N 2가 되니 모르는 손 해냄을 먼저 잰다 — 띠 밖이면 빼기, 5067 꼴"). 추천 폭 열 안팎(사용자 R9-0-2 가 — 5113), 메인의 맞바꿈 폭 8~12, 한 종류를 통째로 빼서 8 아래로 가면 사용자. 5절 118행 — R09g만 사연 · 이름 칸이 움직일 수 있다, 걷기 손은 `WalkScore`로 갈아 끼우니(5053) 점수 손 골든은 안 움직이고, **T231(기록 손)은 글자까지 같아야 한다 — 움직이면 빈 기록의 점수 때문인지 글 때문인지 가른다**. 작업 목록 162행 — D8, 부위 의뢰를 세는 단언(작업 0이 Grep), `_condition_sig`는 사본 묶음에 들 때만, 1절의 셈을 다시 세어 보고서에, 끌어내기 판은 봇 `habit,` 띠(5067).
- **판 R10의 답**(5156~5160): 관중 앞에서는 같은 재주 한 번까지 + 박수 소리(5157 → R09e2 5161 · 5164 — 클래스에 이미 들었다), 새 조건 넷 모두 진짜 판에(5160), 끌어내기는 "발동 조건을 더 들리게"(5158 → 5165 `trigger_note` · 5166 — `after_hatter` · `dance_booth` 둘만 채움).
- **R09f가 넘긴 것**: 5179 · BACKLOG R09e2-3(`bet_head*` · `r08d_*` 끌어내기 판에도 `trigger_note` — R09g가 끌어내기 판을 지을 때 함께). R09e2 계획 113~122행의 범위 표는 이 다섯을 "그대로"로 두었다(07은 밀착이 일부러 들어가야 서고, 02 · 04는 사연이 이미 또렷하다). R09f 보고서 2번: 덧조건 없는 부위 · 유효타만 **36파일**, 한 번뿐인 판 **0**(T546 ⑦ INFO). R09f 판 여섯(`veteran_1` · `dyers_1` · `dance_beat` · `raffaele_pond` · `draper_belt` · `appeal_2`).
- **조건 클래스**(이 계획을 쓸 때 읽음): `flourish_condition.gd` — 칸 `claps_needed` 3 · `per_kind` 1 · `short_penalty` 25, 끝 = 모자 밖 아무 부위의 유효타(끝 부위 칸 없음), 점수 100 − 25 × 모자란 박수(100 · 75 · 50 · 25, 못 끝내면 0). `provoke_condition.gd` — `count` 기본 2 · `short_penalty` 25 · `finish_part` · `hit_penalty` 30 · `trigger_note`(비면 옛 글), 받아냄 = 버릇 반응 패턴의 마지막 STRIKE가 막힘 · 패리(밀치기 아님), 물러서 헛치게 함은 안 셈.
- **데이터 규칙이 이미 두 트리를 본다**: T541(`flourish_tests.gd:225~300` — 본 조건 하나 · 덧조건 없음 · `claps_needed ≤ 3 × per_kind` · 상대 `complacent_time > 0` · 모든 단에 큰 공격 · 둘째 문단에 "구경" · "박수" · "받아넘기" · "머리" · "뛰어들" · "박수를 세 번" · "한 번까지" · 숫자 없음). T520(`provoke_tests.gd:275~323` — 본 조건 하나 · N 1~3 · 연속 막힘 상대 금지 · 둘째 문단에 N의 우리말 · "받아내" · 의뢰 트리 124). T545(`provoke_tests.gd:224~272` — 칸이 찬 판: 칸에 "%d번" · 트리거 말, 글 높이 ≤ 57.5, 첫 문단에 버릇 수의 우리말, 둘째 문단에 "일부러", ② 찬 판 == `after_hatter` · `dance_booth`). **T542(머리 스침 여유)는 시험 의뢰 둘의 상대만 본다**(`flourish_tests.gd:305~330`).
- **지금 나무에서 확인한 것**
  - 네 판: 모두 본 조건 `TargetPartCondition` 하나 · `graze_penalty 0` · `hit_penalty 30` · 덧조건 없음 · 사본 없음(`_s1_*` · `_pre_*` 0 — T426 · `_condition_sig` 무관). `town_gown_3` 다리 · 광장 · 자세 7/3, `relic_3` 몸통 · 광장 · 7/3, `dojo_2` 다리 · 안뜰(court) · 7/3, `customs_boots` 다리 · 광장 · 5/3 · 흥정 0.
  - 날 · 단(`tests/golden/story_walk_100.txt` always 줄): `customs_boots` 11일차(03 4단 · 앞 셋 `throw_match` · `feather_cut`) · `dojo_2` 21(06 6단 · 같은 날 `bet_head`) · `town_gown_3` 49(12 4단 · 같은 날 `bet_head`) · `relic_3` 73(11 5단).
  - 상대(T541 ②): 12 · 11 모두 `complacent_time 20`, 1단 · 모든 `tiers`의 `attacks`에 `attack_big_cut`(`is_big = true`) — 12는 589~604행, 11은 535~550행. 06은 시험 의뢰 `r09e_crowd_ball`의 상대라 이미 통과. 머리 열림은 모두 공용 `data/part_effects.tres`(`head_big_only` 참 · 0.9초) — 06 · 13은 모든 단 여유 0.25초(R09e).
  - 버릇: 12 칼 든 손 두 번 스침 → 교본 첫 장(큰 공격 아님), 11 가면(머리) 한 번 스침 → 가운데 위아래 찌름(머리 스침 박수가 버릇을 부른다), 06 소매 두 번 스침 → 챙 베기, 03 어디든 세 번 스침 → 성나 뛰어듦(연속 막힘이 아니라 끌어내기를 걸 수 있다 — T520).
  - **같은 판 · 쌍**: 네 판 모두 `PAIRED`(`story_tables.gd:53~59`)에 없다. 새 열쇠(`chain_tests.gd:455~476` `_combo_key`)는 `flourish_condition.gd | opponent_12/11/06` · `provoke_condition.gd:5 | opponent_03`(`after_hatter`는 `:4`) — 모두 혼자라 T404의 둘인 열쇠 수는 그대로. **그런데 T198 ②의 `_w2_key`(`stage6_tests.gd:208~234`)는 끌어내기의 끝 부위를 안 봐서 `customs_boots`(1주차 밖)와 `after_hatter`(WEEK1)가 같은 열쇠 `provoke_condition.gd+|—|opponent_03.tres`가 된다** — `PAIRED`에 넣으면 T404가 깨지므로 `_w2_key`가 끝 부위를 보게 고친다(R09f 5176의 꼴, 아래 5193). `chapter_tests.gd:585` · `sequel_tests.gd:226`의 열쇠는 이미 끝 부위를 본다.
  - **옛 조건을 단언하는 테스트**: `tests/sequel2_tests.gd` — T173 ①(167~171행 표의 `BOOTS_PATH` 다리 줄), T174 ③ K(325~336행 — 다리 봇이 100점으로 끝낸 판이 씨앗 1~5에 있다), T175 ① ②(`_rows()` 435행 — 해냄 `_rec([[H, LEGS]])` 100 · 부분 다리 + 몸통 70 · 못 해냄 0, 459행 평판 합 `[12, 2, -2]`). `tests/score_script_tests.gd` 147~151행(`relic_3` "해냄" · "실수" — 몸통 지정 셈). `tests/swap_tests.gd` T526 ①(96~105행 — 의뢰 트리의 차례 · 끌어내기 판 집합 == `R08F_SWAPPED`). `tests/provoke_tests.gd` T545 ②(260행 — 찬 판 == 둘). 그 밖에 네 판을 이름으로 부르는 테스트(`second_opponent_tests` · `third_opponent_tests` · `sixth_opponent_tests` · `counter_art_tests` · `stage_tests` · `story_tables` · `client_line_tests` · `reputation_tests` · `day_tests` · `week2_frame_tests` · `chain_tests:1210`)는 상대 · 무대 · 그림 · 날 · 한마디 칸만 본다 — 작업 0-4가 다시 본다.
  - **봇 걸음**(`tests/verify.ps1`, `-Bots`로만): 옛 조건의 걸음 `boot` · `bootwrong`(185~186) · `dojo2` · `dojo2wrong`(250~251) · `town3` · `town3wrong`(370~371)이 있다(relic_3은 없음). 끌어내기의 본은 `r08fhat` · `r08fhatwise` · `r08fhatflee`(434~436, 거름 541행 `^(stat|score|habit|dist),`), 관중 앞에서의 본은 `r09eball` · `r09eballall`(456 · 465, 거름 544행 `^(stat|score|flourish),`).
  - **UI 찍기**: `ui_shots.gd` `counter-customs-boots`(117 · 1154행), `client_shots.gd` `counter-cornelia`(22행 — `customs_boots`). 세 연계 판을 찍는 장은 없다. 연습 화면 `select*`은 시험 의뢰 카드(`r08d_*` 포함)를 찍는다.
  - **노트가 인용하는 글**(`docs/story/characters.md`): `dojo_2` "비토리오는 대리끼리 칼로 정하래요"(185행) · "마루가 놀면 빚도 안 줄어요"(171행), `town_gown_3` "방앗간 마을에 못 돌아갑니다"(487행), `relic_3` 사연의 "함 속이 성인의 것인지 모른다 · 마을 사람들이 함에 맡긴 기도"(551행 — 풀어 쓴 인용), `customs_boots` "검사관은 혐의자에게 먼저 칼을 들 수 없소. 그래서 대리인을 사러 왔소"(229행). 한마디(해냄 · 못 해냄 · 반쯤)를 인용하는 줄은 없다(Grep 0).
  - 번호 자리: `docs/DECISIONS.md`의 `^- 51(8[7-9]|9\d)\.` 0건, `tests/`의 `T54[89]` · `T55\d` 0건.

## 목표와 범위

이번 작업으로 확인할 결과:

1. 진짜 판 넷이 본 조건을 갈음한다 — **관중 앞에서**(박수 셋 · 같은 재주 한 번까지 · 모자라면 -25, 클래스 기본값) `chains/town_gown_3`(12 · 49일차) · `chains/relic_3`(11 · 73일차) · `chains/dojo_2`(06 · 21일차), **끌어내기** `variants/customs_boots`(03 · 11일차, 끝 부위 다리 · N 3에서 시작 · 발동 조건 글).
2. 판마다 사연 둘째 문단 · 한마디가 새 조건을 말하고(첫 문단 · 노트 인용 글 그대로, 280자 · 문단 둘), 대본 채점 줄(T490)과 봇 띠(관중 앞에서 — 세 재주 손 100점 ≥ 30/60 · 평균 30~180초, 끌어내기 — 5067의 띠)가 선다.
3. 끌어내기 판은 모두 조건 글에 발동 조건을 말한다 — `customs_boots`에 더해 `bet_head` · `bet_head_pre_hand` · 시험 `r08d_*` 셋(R09e2-3 닫음, 5179).
4. 1절의 셈을 다시 센다(새 T548 ⑥ INFO — 보고서 2번): 덧조건 없는 부위 · 유효타만 **파일 36 → 32**, 같은 판(사본을 한 판으로 — 규칙은 아래), 한 번뿐인 판 **0 그대로**.
5. 목록 밖 의뢰의 채점 · 이벤트 골든 · 걷기 골든(`story_walk_*` · `tale_walk_*` · T231 기록 손)이 글자까지 같다(D8).

범위 밖: 새 조건 종류 · 새 규칙 · 새 상대, 판정 · 뇌 · 날 · 일정 `.tres`, 덧조건(게이지 판에 얹지 않는다 — 5070 · E4), 막는 법 글(`habits[].description` — R09e2-4는 열린 채), `docs/story/characters.md`(인용 글을 지키므로 0줄), 옛 걸음 `boot*` · `dojo2*` · `town3*`의 옛 띠(남기되 뜻이 바뀐 것은 BACKLOG로).

## 설계 결정 (임시 — 모두 "메인이 대신 고름", 로드맵 4절 · 6절의 위임 폭 안. 번호는 작업 0이 다시 본다)

| 결정 | 내용 | 까닭 | 되돌리기 |
|---|---|---|---|
| 5187 | **바꿀 판 넷**: 관중 앞에서 `town_gown_3` · `relic_3` · `dojo_2`, 끌어내기 `customs_boots` — 로드맵 4절 표 그대로. R09f 여섯과 합쳐 **열**(위임 8~12 안). 새 종류의 진짜 판: 관중 앞에서 셋(5113 "둘 이상") | 사연 첫 문단이 이미 구경꾼 앞(광장 · 행렬 · 마루 다툼)을 말한다. 03은 스친 부위 상대라 끌어내기가 서고(T520), `customs_boots` 첫 문단이 이미 "칼이 세 번 스치면 그자는 성나서 뛰어드오"다 | 쉬움 — 판 단위 |
| 5188 | **관중 앞에서 판의 값**: 클래스 기본값(박수 3 · 한 번까지 · -25 — 5161), 무대 · 자세 칸 · 상대 그대로, `modifiers` 비움(5070 · E4). `.tres`는 `target_part_condition.gd` ext를 `flourish_condition.gd`로 갈고 sub_resource는 `script` 한 줄(본 `data/trials/r09e_crowd_ball.tres` 10~11행) | 시험 의뢰가 판 R10에서 값을 굳혔다(5157 · 5161). 진짜 판마다 값을 달리하면 판 R11의 물음이 흐려진다 | 쉬움 |
| 5189 | **끌어내기 판 `customs_boots`의 칸**: `count` **3에서 시작**(5067은 2에서 시작하나, 같은 상대 `after_hatter`가 N 2에서 모르는 손 49/60이었다 — 5067의 잰 수), `finish_part` 5(다리 — 옛 지정 부위, 5063 · 5064의 뜻: 판이 끝나는 이벤트가 옛 판과 같다), `short_penalty` 25 · `hit_penalty` 30, `trigger_note` "상대를 어디든 3번 스치면"(`after_hatter`와 같은 말 — T545 ①). 띠와 옮기기는 5194 | 5067 · 5165. 모르는 손이 저절로 해내면 옛 부위 의뢰와 같은 판이 된다(5067 갈래 ㄴ의 뜻) | 쉬움 — 칸 넷 |
| 5190 | **사연은 둘째 문단만**(아래 "판마다 바꾸는 것" — 첫 문단 · 플래그 · 값 · 무대 · 자세 칸 · 그림 · 흥정 · 거절 줄은 한 글자도 안 바꾼다). 관중 앞에서 판은 5148 말 규칙(T541 ④), 끌어내기 판은 T520 ③ · T545 ⑤ · 5065("피하지 말고")에 더해 다시 세움("한 번 뛰어들면 다시 세 번" — 5166의 뜻, 첫 문단을 안 건드리려 둘째 문단에). 노트 인용 글 그대로, 숫자 없음, 280자 · 문단 둘(T117) | 5148 · 5065 · 5166. 무엇이 박수를 부르는지 · 무엇을 받아내야 하는지를 의뢰인이 까닭과 함께 먼저 말한다 | 쉬움 — 글 |
| 5191 | **정산 한마디는 그 구간의 모든 판에서 참**(`commission.gd:39~41`): 팁 문턱 70이라 관중 앞에서는 **75(박수 하나 모자람)에도 해냄 줄**이 나온다 — 해냄 줄은 "박수 셋"을 말하지 않는다. 반쯤(25 · 50)은 "끝냈으나 박수가 모자랐다", 못 해냄(0)은 유효타 없이 끝난 판뿐(시간 끝 · 내 패배). 끌어내기는 반쯤(1~70 — 다리를 그은 판뿐)을 "부탁한 대로는 아니었다"(5066 꼴), 못 해냄(0)은 다리를 그었어도 감점이 다 깎은 판까지 덮는 말(다리가 멀쩡하다고 말하지 않는다). 옛 조건을 말하는 낱말(다리 · 절뚝 · 다른 데)은 한마디에서 뺀다(T548 ④) | 5058 · 5066 · 5175와 같은 뜻 | 쉬움 — 글 |
| 5192 | **끌어내기 판의 발동 조건 글을 모두 채운다**(R09e2-3 닫음, 5179): `bet_head` · `bet_head_pre_hand`(두 파일 글자까지 같게 — T426) "붙은 채 상대가 2번 치면", `r08d_baker_shove` 같은 말, `r08d_hive_raise` "상대 다리를 2번 스치면", `r08d_rival_dive` "물러서서 1번 헛치게 하면". 07 판 둘(`bet_head*` · `r08d_baker_shove`)은 둘째 문단에 "일부러 붙어서"를 넣는다(T545 ⑤). **T545 ⑤의 첫 문단 말은 붙어 있음 트리거만 `count + 1`의 서수("셋째")로 본다** — 07의 귀띔은 처음부터 "셋째에 밀치오"였고(R05a) 첫 문단을 안 건드린다. T545 ②는 "찬 판 == 둘"에서 "끌어내기 판은 모두 칸이 찼다(빈 판 0)"로 | R09e2는 07 · 02 · 04 판을 "이미 또렷하다"며 사연만 보고 그대로 두었다(R09e2 범위 표). 그러나 판 R10의 불만(5158)은 결투 중에 읽는 **조건 글**에서 발동 조건이 안 보인 것이었고, 끌어내기 판마다 조건 글의 꼴이 다르면 판 R11에서 견주기 어렵다. 글 높이는 T545 ③(≤ 57.5)이 본다 | 쉬움 — 칸 다섯 · 둘째 문단 셋 · 테스트 한 갈래 |
| 5193 | **테스트만 고치는 것**: T490 — `relic_3` 옛 두 줄을 관중 앞에서 두 줄로 갈고, 새 줄 여섯(`town_gown_3` · `dojo_2` 둘씩 · `customs_boots` 둘), `ROW_COUNT` 130 → **136**, `KIND_COUNT` 12 그대로, 이름의 "의뢰 마흔일곱"은 안 고침(R09f-3 — R09h). T526 ①은 `R08F_SWAPPED` 또는 새 `R09G_FILES`(끌어내기 줄)에 있으면 통과. T542는 시험 의뢰 상대에 더해 **의뢰 트리의 관중 앞에서 판의 상대**도 모든 단을 본다(단언 ≥ 0.25 그대로). `stage6_tests.gd` `_w2_key` — 끌어내기의 `finish_part ≥ 0`이면 부위 조각(slice 1)에 넣는다(slice 0 · 2는 그대로라 T198 ③ 0줄). `sequel2_tests.gd` T173 ① · T174 ③ K · T175 ①의 `customs_boots` 줄(아래 C3). T545 ② ⑤(5192) | R08f 5071 · R09f 5176 · 5180과 같은 꼴 — 테스트의 뜻은 그대로, 옛 조건의 점수 · 열쇠만 박혀 있었다 | 쉬움 |
| 5194 | **봇 띠**(60판, `-Bots`로만 — 아래 "봇 걸음"). 관중 앞에서(5163의 띠를 진짜 판에): 세 재주 손(`-Guard read -Jitter 0.15 -Lunge mid -Provoke bighead`) **100점 ≥ 30/60 · 평균 판 길이 30~180초**, 모르는 손 100점은 INFO(기대 0 — 런지를 안 하면 75가 상한). 밖이면: 평균만 30초 아래면 둔다(5153 · 5184의 꼴, 보고서 4번), 100점 < 30이면 그 판의 `opponent_posture_max`를 1 내려(5 아래로는 안 내림 — R09e R1의 위임 폭) 한 번 다시 재고, 그래도 밖이면 그 판을 되돌린다(`git checkout` — BACKLOG). 끌어내기(5067): 모르는 손(`-Habits`) 100점 ≤ 20 · 아는 손(`-Habits -Route late -Provoke on`) 100점 ≥ 36 · 아는 손 평균 ≤ 120초, 물러서기만 손(`-HabitDive retreat`)은 INFO(`after_hatter` 38도 받아들였다 — R08f-1). N 3에서: 띠 안 → 그대로 / 아는 손 평균만 120~150초 → N 3 그대로 · BACKLOG(5067 `dance_booth`의 꼴) / 아는 손 100점 < 36 → N 2로 한 번(둘째 문단 "세 번 받아내" → "두 번", T548 표 · T490 줄의 띠도) — N 2에서 모르는 손 ≤ 20 · 아는 손 ≥ 36이면 N 2, 아니면 되돌림 / 모르는 손 > 20 → 되돌림(N 2는 더 쉬워진다). 되돌리면 R09g 판 수 3(합 아홉 — 위임 안) | 5163 · 5067을 진짜 판에. 원칙 4(사람 손으로 서는가)를 봇이 먼저 본다 | 쉬움 — 시험 도구만 |
| 5195 | **한 날의 겹침(R08 W6)**: 21일차(`dojo_2` + `bet_head`) · 49일차(`town_gown_3` + `bet_head`)는 바꾼 판이 앞 셋에 둘 — 받아들인다. `bet_head`는 되풀이 판이고 한 번뿐인 판이 아니다(5073 · 5182의 뜻). 11 · 73일차는 하나뿐 | 5073 | — |
| 5196 | **커밋 나눔**: C1(테스트 틀 · `_w2_key` · 봇 걸음, 데이터 0) → C2(관중 앞에서 셋 — 재미 검증이 먼저, 새 종류의 진짜 판) → C3(`customs_boots` 끌어내기 · `sequel2_tests`) → C4(발동 조건 글 다섯) → C5(문서) | 판 R11이 가장 먼저 물을 것(관중 앞에서의 진짜 판)을 앞에 둔다. C4는 다른 판과 안 얽혀 막히면 혼자 빠질 수 있다 | 쉬움 |
| 5197 | 확인 — C5가 잰 수 · check 열쇠를 적는다(자리만 잡음) | — | — |

번호 5198 · 5199는 R09h 몫으로 남긴다(모자라면 R09h 작업 0이 다음 빈 띠를 Grep).

## 판마다 바꾸는 것 (5188~5192 — 구현자는 이 글을 그대로 쓴다)

**공통**: 첫 줄 `dialogue = "…`의 첫 문단은 그대로 두고 둘째 줄(둘째 문단)만 갈아 끼운다. 글의 빼기는 '-'(U+002D), 숫자 0~9 없음. 글자 수는 계획을 쓸 때 손으로 센 어림이다 — T117(280자)에 걸리면 각 판의 "줄일 곳"을 차례로 지우고 보고(인용 글 · 말 규칙 낱말은 남긴다). 관중 앞에서 판의 `.tres`: `[ext_resource … target_part_condition.gd" id="3_target_part"]` → `path="res://scripts/commission/flourish_condition.gd" id="3_flourish"`, sub_resource 머리 `id="condition_flourish"`에 `script = ExtResource("3_flourish")` 한 줄(칸 없음), `conditions = …([SubResource("condition_flourish")])`, `load_steps` 8 그대로.

### `chains/town_gown_3` — 도제 우두머리 산드로 × 페루초 12(4단), 다리 → 관중 앞에서 (C2)

- 둘째 문단(약 134자, 사연 약 276자): "다들 구경합니다. 받아넘기기, 큰 칼질 뒤 머리 스치기, 뛰어들어 찌르기에 박수가 나오고 같은 재주는 한 번까지요. 박수를 세 번 받고 끝내 주십시오. 피는 한 줄로 족합니다. 장터에서 창피를 당하면 그 녀석, 방앗간 마을에 못 돌아갑니다."
- 줄일 곳: "피는 한 줄로 족합니다." 지움.
- 해냄: "학생들이 한 달 길을 비킵니다. 녀석은 박수 속에 모자를 고쳐 쓰더군요."
- 반쯤: "길은 우리 몫인데 박수가 모자랐습니다. 그만큼 덜겠습니다."
- 못 해냄 · 거절: 그대로(0점은 유효타 없이 끝난 판뿐이라 "한 달은 우리 애들이 비킵니다"가 참).
- "피는 한 줄로 족합니다"는 규칙과 같다(관중 앞에서는 첫 유효타로 끝난다) — 옛 "얼굴은 베지 마십시오"(새 조건이 채점하지 않음)를 갈음한다.

### `chains/relic_3` — 순례자 베네데토 × 로산나 11(5단), 몸통 → 관중 앞에서 (C2)

- 둘째 문단(약 151자, 사연 약 277자): "함 속이 성인의 것인지는 저도 모릅니다. 마을 사람들이 함에 맡긴 기도가 진짜일 뿐이지요. 구경꾼의 박수를 받으면 함은 그냥 두겠답니다. 받아넘기기, 큰 칼질 뒤 머리 스치기, 뛰어들어 찌르기에 박수가 나오고 같은 재주는 한 번까지요. 박수를 세 번 받고 끝내 주십시오."
- 줄일 곳: ① "함은 그냥 두겠답니다" → "함은 두겠답니다" ② "마을 사람들이" → "마을이"(`PRESERVED`의 글은 "함에 맡긴 기도가 진짜일 뿐이지요"라 그대로 맞는다).
- 해냄: 그대로("놀이패가 나무로 깎은 함을 앞세운답니다. 가면이 웃더군요." — 75에서도 참).
- 반쯤: "함은 지켰는데 박수가 모자랐답니다. 그만큼 덜겠습니다."
- 못 해냄 · 거절: 그대로.
- 옛 "몸통 말고는 베지 마십시오. 가면은 놀이패의 얼굴이랍니다"는 지운다 — 관중 앞에서는 머리(가면) 스침이 박수다. 가면을 스치면 로산나의 버릇(가운데 위아래 찌름)이 나온다 — 첫 문단의 귀띔이 그것을 이미 말한다.

### `chains/dojo_2` — 무용 교사 오르솔라 × 베아트리체 06(6단), 다리 → 관중 앞에서 (C2)

- 둘째 문단(약 131자, 사연 약 270자): "마루 임자를 가리는 판이라 동네가 다 구경 와요. 받아넘기기, 큰 칼질 뒤 머리 스치기, 뛰어들어 찌르기에 박수가 나오고 같은 재주는 한 번까지예요. 박수를 세 번 받고 끝내 주세요. 사범님께는 미안하지만 마루가 놀면 빚도 안 줄어요."
- 해냄: "박수 소리에 마루 임자가 정해졌대요. 이번 달 마루는 제 무도회장이에요."
- 반쯤: "이기긴 했는데 박수가 모자랐대요. 그만큼 깎을게요."
- 못 해냄: "끝을 못 봤대요. 이래서는 값을 못 드려요." 거절: 그대로.
- 알림(보고서 4번): 연습의 시험 의뢰 `r09e_crowd_ball`이 이 판을 본떠 지어져(같은 의뢰인 · 상대 · 무대) 진짜 판이 연습과 거의 같다.

### `variants/customs_boots` — 세관 검사관 코르넬리아 × 로렌초 03(4단), 다리 → 끌어내기 다리 (C3)

- `.tres`: ext 3 → `path="res://scripts/commission/provoke_condition.gd" id="3_provoke"`, sub_resource(`id="condition_boots"` 그대로)에 `script = ExtResource("3_provoke")` · `count = 3` · `short_penalty = 25` · `finish_part = 5` · `hit_penalty = 30` · `trigger_note = "상대를 어디든 3번 스치면"`(본 `variants/after_hatter.tres` 10~15행).
- 둘째 문단(약 68자, 사연 약 259자): "일부러 스쳐서 성나게 하고, 뛰어드는 칼을 물러서 피하지 말고 막아서 세 번 받아내시오. 한 번 뛰어들면 다시 세 번이오."
- N 2로 옮기면(5194): "세 번 받아내시오" → "두 번 받아내시오"(다시 세움의 "다시 세 번"은 트리거 수라 그대로).
- 해냄: 그대로("밑창에서 신고 안 한 레이스가 나왔소. 규정대로 수당이오. 이상." — 다리를 그은 판에서만 끝난다).
- 반쯤: "밑창은 갈랐는데 부탁한 대로는 아니었소. 장부에 적어야 하니 수당에서 덜겠소."
- 못 해냄: "이래서는 규정에 맞지 않소. 수당은 없소."
- 옛 둘째 문단("그자는 물러섰다가 뛰어들어 찌르오. 막으면 바싹 붙어 오니 엉키기 전에 빠지시오.")은 지운다 — 물러서라는 말이 "피하지 말고"와 어긋난다(5068과 같은 까닭). 첫 문단의 "스치는 건 따지지 않겠소 · 마지막 한 칼로 장화 밑창만"은 새 조건에서도 참이라 그대로.

### 발동 조건 글 다섯 (C4 — 5192)

| 파일 | `trigger_note` | 사연 |
|---|---|---|
| `variants/bet_head.tres` · `bet_head_pre_hand.tres`(글자까지 같게) | "붙은 채 상대가 2번 치면" | 둘째 문단 "이번 판엔 단서가 붙었소. 그 밀치기를 두 번 받아내고 나서" → "이번 판엔 단서가 붙었소. 일부러 붙어서 그 밀치기를 두 번 받아내고 나서"(나머지 그대로 — "한 칸만 빠져서" T526 ③ · 인용 "크게 흔들린 뒤에야 머리가 열리니"). 첫 문단 0줄 |
| `trials/r08d_baker_shove.tres` | "붙은 채 상대가 2번 치면" | 둘째 문단 첫 문장 "그 밀치기를 두 번 받아내 보이게." → "일부러 붙어서 그 밀치기를 두 번 받아내 보이게." 첫 문단 0줄 |
| `trials/r08d_hive_raise.tres` | "상대 다리를 2번 스치면" | 0줄(첫 문단 "두 번" · 둘째 "일부러" 이미 있음) |
| `trials/r08d_rival_dive.tres` | "물러서서 1번 헛치게 하면" | 0줄(첫 문단 "한 번" · 둘째 "일부러" 이미 있음) |

`r08d_*`의 sub_resource는 지금 `script` 한 줄뿐이다 — 그 아래 `trigger_note = "…"` 한 줄을 더한다. 조건 글 높이가 57.5를 넘으면(T545 ③) 그 칸만 짧은 꼴("붙어서 2번 치면" · "다리를 2번 스치면" · "1번 헛치게 하면")로 갈고 보고.

## 사용자 결정 필요

- **U1 (조건부 — C2의 봇 띠에서 관중 앞에서 판이 둘 아래로 줄 때만. 둘 이상 남으면 묻지 않는다)** 5194의 자세 칸 한 번 옮기기 뒤에도 세 재주 손 100점 < 30/60인 판이 둘 이상이다.
  - **가 (추천)** 띠 밖 판은 되돌리고 남은 판으로 닫는다 — 관중 앞에서 진짜 판이 하나(5113 "새 종류마다 둘 이상"에 모자람). 판 R11에서 "관중 앞에서 판이 더 필요한가"를 묻는다. 묶음의 판 수 7~8(8 아래로 가면 아래 둘째 점).
  - 나 띠 밖이어도 싣고 판 R11에서 "너무 어려운가"를 묻는다 — 5113은 지키나 원칙 4(사연대로 해도 못 해내는 판)가 남는다.
  - 다 예비 판을 찾아 덧계획 R09g2로 채운다(사연에 구경꾼 실마리가 있는 덧조건 없는 부위 · 유효타만 판 — 작업 0-7이 후보를 적어 둔다, 새 글 · 새 봇 띠).
  - 답에 따라 달라지는 것: 가 · 다는 C3 · C4로 이어 가고(다는 R09h 앞에 R09g2), 나는 되돌린 판을 다시 싣는다.
- 판 수가 8 아래로 갈 때(관중 앞에서 둘 + `customs_boots`가 모두 되돌려질 때 — 로드맵 4절 "8 아래로 가면 사용자"): 같은 선택창에 "가 그대로 닫는다 / 나 R09g2로 예비를 채운다"를 묻는다(추천 가 — 판 R11이 진짜 판을 묻고 나서 더할지 정한다).
- **보고서 4번에 알릴 것(답 불필요)**: ① `dojo_2`는 연습의 `r09e_crowd_ball`과 의뢰인 · 상대 · 무대가 같다 ② `customs_boots`의 N(3에서 시작 — 같은 상대 `after_hatter`는 사용자 값 2) ③ 끌어내기 판 모두에 발동 조건 글(R09e2가 "그대로"로 둔 다섯을 채움 — 5192) ④ 1절의 셈(T548 ⑥).

## 작업 0 (구현 전, 메인)

| # | 할 일 | 기록 |
|---|---|---|
| 0-1 | `git -C C:/godot/bravi-r02b log --oneline -1`이 478fe90(또는 그 뒤 이 가지의 문서 커밋)인지. 번호 자리 다시: `^- 51(8[7-9]|9\d)\.` 0건, `tests/`의 `T54[89]` · `T55\d` 0건 | 보고서 1번 |
| 0-2 | 새 이름이 나무에 없는지 Grep(`*.gd` · `*.tres` · `*.ps1` · `*.psd1`): `swap_main_tests` · `R09G_FILES` · `SwapMain` · `STALE_WORDS` · `r09gtown` · `r09grelic` · `r09gdojo` · `r09gboot` · `_boots_rec` | 보고서 1번 |
| 0-3 | 스토리 갈래 겹침(읽기만): `git -C C:/godot/bravi-096e2 log --oneline -5 -- data/commissions/chains/town_gown_3.tres data/commissions/chains/relic_3.tres data/commissions/chains/dojo_2.tres data/commissions/variants/customs_boots.tres data/commissions/variants/bet_head.tres data/commissions/variants/bet_head_pre_hand.tres data/opponents/opponent_03.tres data/opponents/opponent_06.tres data/opponents/opponent_11.tres data/opponents/opponent_12.tres tests/score_script_tests.gd tests/stage6_tests.gd tests/sequel2_tests.gd tests/provoke_tests.gd tests/flourish_tests.gd`. 그쪽이 판 파일을 고쳤으면 그 판의 첫 문단 · 인용 글을 그쪽 글 위에서 다시 맞추고, 상대 파일(늦은 단)이면 아래 "다른 갈래에 알릴 것"에 적고 합칠 때 T541 ② · T542 · 봇 띠를 다시 본다, 테스트 파일만이면 합칠 때 행 수의 합(R08g-2) | HANDOFF 알림 줄 |
| 0-4 | 옛 조건을 단언하는 테스트를 다시 찾는다: `tests/`에서 `town_gown_3|relic_3|dojo_2|customs_boots|BOOTS_PATH|bet_head|r08d_` Grep → 조건 · 점수 · 한마디 · `conditions[0]`를 보는 줄만 추린다. "근거"의 목록(`sequel2_tests` T173 ① · T174 ③ · T175, `score_script_tests` 147~151, `swap_tests` T526 ①, `provoke_tests` T545 ②) 밖이 있으면 그 줄을 5193의 꼴로 이 계획의 C에 더하고 보고 | 보고서 3번 |
| 0-5 | 다시 세기 바탕: 마지막 check 기록의 `INFO T546 ⑦`(덧조건 없는 부위 · 유효타만 파일 — R09f 끝 36 · 한 번뿐인 판 0). C1 뒤 T548 ⑥ INFO(파일 · 같은 판 · 한 번뿐인 판)가 같은 파일 수를 내는지 견준다 | 보고서 2번 |
| 0-6 | `docs/story/characters.md`에서 네 판 이름을 Grep해 인용 글이 "근거"의 목록과 같은지 — 더 있으면 `PRESERVED`에 더하고 그 글을 지키도록 "판마다 바꾸는 것"을 고친다. 노트가 옛 조건(다리 · 몸통 · 밑창)을 판의 조건으로 말하는 줄이 있으면 고치지 말고 "다른 갈래에 알릴 것"에 적는다 | T548 ③ |
| 0-7 | U1 · 판 수 대비(쓰지 않으면 기록만): 덧조건 없는 부위 · 유효타만 판 가운데 바꾸지 않는 판(로드맵 1절 스물넷)을 빼고, 사연 둘째 문단까지(멀티라인) "구경 · 광장 · 사람들 앞 · 장터"가 드는 판을 둘 적는다 — 상대가 `complacent_time > 0`이고 모든 단에 큰 공격이 있는지(T541 ②)까지 | U1 다의 후보 |
| 0-8 | T542 바탕: `opponent_11` · `opponent_12`의 모든 단에서 `core.attack_windup(CENTER, HIGH)`(교전)가 06 · 13과 같은지 — 다르면 C1의 T542 확장이 여유 < 0.25를 낼 수 있다. C1의 check INFO로 보고, 0.25 아래 단이 있으면 C2 전에 멈춰 보고(머리 스침이 반응 싸움 — R09e R2) | 보고서 2번 |

구현자 지시문에 옮길 것(모든 C 공통): Edit로만 고치고 다시 읽지 않는다, 로드한 자원을 고치지 않는다(테스트는 `.duplicate(true)` 또는 `.new()`), 이벤트 키는 `ev.get(...)`, 주석은 "왜"만 한 줄, **`scripts/`는 고치지 않는다**, 세션 폴더 밖(`C:/godot/bravi-r02b`)의 파일은 고칠 범위를 한 번 Read한 뒤 Edit, 범위 밖을 고쳐야 할 것처럼 보이면 고치지 말고 보고. Godot는 돌리지 않는다. 30KB 넘는 파일은 이 계획이 적은 줄 범위만 읽는다(`tests/verify.ps1` — 걸음 표 430~470행 · 거름 줄 535~548행 둘레만).

## 작업 목록

### C1 — 테스트 틀 · `_w2_key` · 봇 걸음 (데이터 0)

| # | 대상 | 할 일 | 확인 |
|---|---|---|---|
| 1-1 | 새 `tests/swap_main_tests.gd` — **T548**(데이터) · **T549**(결투 화면). 머리 주석 "T548: 본 조건을 갈음한 판의 데이터(계획 R09g, 결정 5187~5193). R09G_FILES는 C2 · C3이 채운다(C1은 빈 표). / T549: 결투 화면의 갈음한 판(사본으로만)." 표 · 검사는 아래 "테스트". 본은 `tests/swap_mod_tests.gd`(`_by_stem` · `_result` · `ClientLines.SETTLE_MAX` · `SelectScript.condition_lines`) · `tests/swap_tests.gd` T527(182~219행 — `_spawn` · 게이지 · 조건 칸 줄 수) | T548 · T549 OK(빈 표) |
| 1-2 | `tests/run_tests.gd`(Grep `swap_mod_tests`) · `tests/impact.psd1`(규칙 `commissions`의 Tests와 `swap_mod_tests`가 든 조각 — Grep) | 새 파일을 같은 자리에 | check.ps1의 표 검사 OK |
| 1-3 | `tests/swap_tests.gd` T526 ①(102~105행) | `R08F_SWAPPED.has(stem) or SwapMain.R09G_FILES.has(stem)`(새 파일을 `const SwapMain := preload(...)`), 105행의 역방향 검사는 `R08F_SWAPPED`만 그대로. ②~⑥ 0줄 | T526 |
| 1-4 | `tests/flourish_tests.gd` T542(305~330행) · 37행 이름 | 도는 목록을 `CROWD_TRIALS` + 의뢰 트리(`COMMISSION_DIR`)에서 본 조건이 `FlourishCondition`인 판으로(상대 `seen`으로 겹침 거름 그대로). 이름 "머리 스침 여유: 시험 상대 · 진짜 판 상대 × 모든 단의 머리 열림 − (반응 + 예비)". C1에선 진짜 판이 없어 출력이 같다 | T542 |
| 1-5 | `tests/stage6_tests.gd` `_w2_key`(208~219행) | `elif cond is ProvokeCondition and (cond as ProvokeCondition).finish_part >= 0: part = str(int((cond as ProvokeCondition).finish_part))`. 주석 "끌어내기의 끝 부위도 조합을 가른다 — T404 `_combo_key`와 같은 뜻(R09g 5193)". slice 0 · 2는 그대로(T198 ③) | T198 |
| 1-6 | `tests/verify.ps1` 걸음 표(Grep `r09eguildall` 뒤) · 거름 줄(544행 뒤) | 아래 "봇 걸음"의 아홉과 거름 둘(새 줄 — 기존 목록에 끼우지 않는다), 주석 한 줄 영어 `# Plan R09g decision 5194: real crowd boards (plain / all three feats) and the provoke board customs_boots (plain / wise / flee); run with -Bots ...; not in the -Stats list.` | 통계 층 같음 |

**check**(메인): `check.ps1 -Turn r09g -Tests swap_main_tests,swap_tests,flourish_tests,stage6_tests -Budget 450` → OK. INFO T548 ⑥(0-5와 견줌) · T542(06 · 13 줄 그대로). 이어 **바탕 재기**: `check.ps1 -Turn r09g -Bots boot,bootwrong -Budget 450` → `stat,` 줄을 적는다(C3 뒤 같아야 한다 — 끝 부위 = 옛 부위, 5064).

### C2 — 관중 앞에서 셋 (`town_gown_3` · `relic_3` · `dojo_2`)

| # | 대상 | 할 일 | 확인 |
|---|---|---|---|
| 2-1 | `data/commissions/chains/town_gown_3.tres` · `relic_3.tres` · `dojo_2.tres` | "판마다 바꾸는 것" | T541 · T542 · T117 · T349 · T548 · T549 |
| 2-2 | `tests/score_script_tests.gd` | 147~151행(`relic_3` 두 줄 · 주석)을 지우고, 324행(`r09e_crowd_guild` "두 재주") 뒤에 주석 "R09g의 관중 앞에서 진짜 판 셋(결정 5188): 시험 의뢰와 같은 값." + 여섯 줄(아래 "T490 새 줄"), `ROW_COUNT` 130 → 134 | T490 |
| 2-3 | `tests/swap_main_tests.gd` `R09G_FILES` · `PRESERVED` · `STALE_WORDS` | 세 판의 줄 | T548 |

**check**(메인): `check.ps1 -Turn r09g -Tests swap_main_tests,flourish_tests,score_script_tests,practice_screen_tests,habit_tests,client_line_tests,manuscript_tests,character_tests,chain_tests,chapter_tests,sequel_tests,stage6_tests,week2_frame_tests,stage_tests,counter_art_tests,story_tests -Budget 450` → OK(T541 INFO 의뢰 트리의 관중 앞에서 판 3, T542 INFO 11 · 12 줄 — 모두 ≥ 0.25, T540 ⑦ · T549 줄 수, T404 · T198 그대로, T231 same). UI 장이 다르면(권고 — `select-story`는 가장 긴 사연의 판을 띄운다, `ui_shots.gd:664~672`): 다른 장이 `select-story` · `select-many` · `select-posture`뿐이면 새 `sonnet` 판정 뒤 그 장만 바탕을 다시 잡고, 그 밖의 장이 다르면 멈춘다(C3도 같다). 그 뒤 **잰다**: `check.ps1 -Turn r09g -Bots r09gtown,r09gtownall,r09grelic,r09grelicall,r09gdojo,r09gdojoall -Budget 450`.
- **문(5194)**: `*all` 셋 모두 100점 ≥ 30/60 · 평균 30~180초. 밖이면 5194의 길(자세 칸 −1 한 번 → 되돌림), 관중 앞에서 판이 둘 아래로 줄면 멈춰 U1을 선택창으로.
- 기대(INFO): 모르는 손 100점 0(75 상한), `flourish,` 줄의 판당 박수 받아넘김 · 머리 · 런지가 모두 > 0.5.

### C3 — 끌어내기 `customs_boots` (5189 · 5194)

| # | 대상 | 할 일 | 확인 |
|---|---|---|---|
| 3-1 | `data/commissions/variants/customs_boots.tres` | "판마다 바꾸는 것" | T520 · T545 · T117 · T349 · T548 · T549 |
| 3-2 | `tests/sequel2_tests.gd` | ① T173 ①(167행): 표에서 `BOOTS_PATH` 줄을 빼고 그 아래 한 덩이 — `customs_boots`의 조건이 `ProvokeCondition` 하나 · `finish_part == DT.Part.LEGS` · `count == SwapMain.R09G_FILES["customs_boots"]["count"]` · 감점 25 · 30(실패 글 "[① customs_boots.tres] 끌어내기 칸이 표와 다르다 — R09g 5189"). ② T174 ③ K(324~336행): 다리 봇의 셈을 "`reason == CONDITION`으로 끝낸 판"(점수는 안 봄 — 이 봇은 버릇을 받아내려 하지 않는다, 5071 꼴)으로, 주석을 "③ K: 다리 끝내기 봇은 다리 유효타로 끝낸 판이 있고(끌어내기 — 점수는 안 봄, R09g 5193), 가운데 끝내기 봇은 씨앗 1~3 모두 100점이 아니다"로. 가운데 봇 줄 그대로. ③ T175 `_rows()` 435행: 새 도우미 `_boots_rec(received, attacks, end_reason)`(본 `pair_tests.gd:175~188` `_provoke_rec`) — 해냄 `_boots_rec(N, [[H, LEGS]], cond)` 100, 부분 `_boots_rec(N, [[H, TORSO], [H, LEGS]], cond)` 70(T1 — 다른 곳 유효타는 끝 부위 유효타 **앞에**: `ProvokeCondition.walk()`는 끝 부위 유효타 뒤의 이벤트를 걷지 않으니 뒤에 두면 100이 된다), 못 해냄 `_rec([], up)` 0(N = 표의 `count`). 459행 평판 합 `[12, 2, -2]` 그대로 | T173 · T174 · T175 |
| 3-3 | `tests/score_script_tests.gd` | 386행(`after_hatter` "물러섬") 뒤에 두 줄(아래 "T490 새 줄"), `ROW_COUNT` 134 → 136 | T490 |
| 3-4 | `tests/swap_main_tests.gd` | `customs_boots` 줄 | T548 · T549 · T526 ① |
| 3-5 | `tests/provoke_tests.gd` T545 ② 260행 | 기대 목록을 `["after_hatter.tres", "customs_boots.tres", "dance_booth.tres"]`로(C4가 "모두 찬다"로 갈음 — C4가 빠지면 이 꼴로 남는다) | T545 |

`sequel2_tests.gd`는 표를 `const SwapMain := preload("res://tests/swap_main_tests.gd")`로 읽는다.

**check**(메인): `check.ps1 -Turn r09g -Tests swap_main_tests,swap_tests,provoke_tests,sequel2_tests,score_script_tests,stage6_tests,week2_frame_tests,practice_screen_tests,habit_tests,client_line_tests,reputation_tests,day_tests,third_opponent_tests,manuscript_tests,chain_tests,story_tests -Ui counter-customs-boots,counter-cornelia -Budget 450` → OK(T520 INFO 의뢰 트리의 끌어내기 판 5, T545 ② INFO 빈 판 다섯(`bet_head*` · `r08d_*` — C4), T198 — `customs_boots` · `after_hatter`가 다른 열쇠, T231 same). UI 두 장은 조건 글이 바뀌어 다를 수 있다 — 새 하위 에이전트(`sonnet`)에게 "카운터 말풍선 안에서 조건 글이 잘리지 않는가 · 발동 조건 말('어디든 3번 스치면')이 보이는가"로 판정받고 그 장만 바탕을 다시 잡는다(`counter-cornelia`가 `-Ui`로 안 골리면 기록만). 다른 장이 다르면 멈춤. 그 뒤 **잰다**: `check.ps1 -Turn r09g -Bots boot,bootwrong,r09gboot,r09gbootwise,r09gbootflee -Budget 450`.
- **흐름 불변(5064)**: `boot` · `bootwrong`의 `stat,` 줄이 C1의 바탕 재기와 글자까지 같다(끝 부위 = 옛 부위). 다르면 멈춤(끌어내기가 판의 끝을 바꾼 것).
- **문(5194)**: `r09gboot` 100점 ≤ 20 · `r09gbootwise` 100점 ≥ 36 · 평균 ≤ 120초. 밖이면 5194의 길(N 2 한 번 — `.tres` · 둘째 문단 · T548 표 · T490 "물러섬" 줄의 띠 50 · 3-2의 N은 표에서 읽으니 0줄). 되돌리면 3-2 · 3-3도 되돌리고 R09G_FILES에서 그 줄을 뺀다.
- INFO: `r09gbootflee` 100점(기대 ≤ 20 — 밖이어도 그대로, BACKLOG), `habit,` 줄의 판당 반응 수.

### C4 — 발동 조건 글 다섯 (5192)

| # | 대상 | 할 일 | 확인 |
|---|---|---|---|
| 4-1 | `data/commissions/variants/bet_head.tres` · `bet_head_pre_hand.tres` · `data/trials/r08d_baker_shove.tres` · `r08d_hive_raise.tres` · `r08d_rival_dive.tres` | "발동 조건 글 다섯" 표 | T545 · T520 · T526 ③ · T426 · T117 · T349 · T510 |
| 4-2 | `tests/provoke_tests.gd` T545 | ② 260행 → `print("INFO T545 ② 찬 판 %s" % str(filled))` 뒤 `_expect(errs, empty.is_empty(), "[②] 칸이 빈 끌어내기 판 %s — 끌어내기 판은 모두 발동 조건을 말한다(R09g 5192)" % str(empty))`(237행의 INFO 자리에서 빈 판을 `empty`에 모은다). ⑤ 257행 → 붙어 있음 트리거면 첫 문단에 `ORDINALS.get(habit.count + 1, "?")`(새 상수 `ORDINALS := {2: "둘째", 3: "셋째", 4: "넷째"}`), 그 밖은 지금 그대로. 주석 "붙어 있음은 귀띔이 처음부터 '셋째에 밀친다'였다 — 첫 문단을 안 건드린다(R09g 5192)". 41행 이름 끝에 " · 모두 찬다" | T545 |
| 4-3 | `tests/swap_main_tests.gd` T548 ⑤ | 끌어내기 판 가운데 칸이 찬 판(두 트리)의 카드 조건 줄 수 ≤ `COND_LINES`(이미 C1에서 그렇게 쓰면 0줄) | T548 |

**check**(메인): `check.ps1 -Turn r09g -Tests provoke_tests,swap_tests,swap_main_tests,character_tests,modifier_tests,practice_screen_tests,habit_tests,chain_tests,story_tests -Ui select,select-many -Budget 450` → OK(T545 ③ INFO 다섯의 글 높이 ≤ 57.5, T426 — `bet_head` 사본 묶음 같음, T231 same). `select*`이 다르면 시험 카드 글뿐인지 새 하위 에이전트(`sonnet`)에게 "카드 조건 글이 세 줄 안인가 · 잘린 글이 없는가"로 판정받고 그 장만 바탕을 다시 잡는다. **막히면**(280자 · T526 ③ · 높이를 짧은 꼴로도 못 맞춤): C4를 되돌리고 BACKLOG(R09e2-3을 열린 채) — 다른 C와 안 얽힌다.

### C5 — 문서 (메인)

- `docs/DECISIONS.md` 5187~5197(실제로 고른 것 — N · 자세 칸 · 되돌린 판 · K 짧은 꼴), `docs/rules/commissions.md`의 `PROVOKE` · `FLOURISH` 단락(37 · 38행 둘레 — Grep으로 시험 의뢰 · 진짜 판 · `trigger_note` 구절을 찾아 한 구절씩: 관중 앞에서 진짜 판 셋, 끌어내기 진짜 판 다섯 파일, "끌어내기 판은 모두 발동 조건을 말한다", 붙어 있음의 첫 문단 서수), `docs/BACKLOG.md`(R09e2-3 닫음 · 새 R09g-n — 옛 걸음 `boot*` · `dojo2*` · `town3*`의 띠가 옛 조건의 것, 판 R11의 물음, `r09gbootflee` 띠 밖이면 그 수, 되돌린 판), 보고서 `docs/reports/R09g-swap-main.md`(2번에 **1절의 셈** — T548 ⑥ INFO의 파일 · 같은 판 · 한 번뿐인 판과 그 규칙, R09f 끝 36과의 차, 봇 수 표), `docs/PROGRESS.md` 끝, `docs/HANDOFF.md`(규칙 갈래 문단 — 다음은 R09h, 앞 문단은 `HANDOFF_HISTORY.md` 머리로), CLAUDE.md 9장 진행 중 ② 한 구절(R09g 끝).
- 계획 끝: `check.ps1 -Turn r09g -Full -Long -Budget 450`.

## 테스트 (`tests/swap_main_tests.gd` — T548 · T549)

표(파일 머리):

```
## 줄기 이름 → {"kind": "flourish" | "provoke", "opp": 상대 파일 이름, (provoke만) "finish": 부위, "count": N, "note": trigger_note}
const R09G_FILES := {
	"town_gown_3": {"kind": "flourish", "opp": "opponent_12.tres"},
	"relic_3": {"kind": "flourish", "opp": "opponent_11.tres"},
	"dojo_2": {"kind": "flourish", "opp": "opponent_06.tres"},
	"customs_boots": {"kind": "provoke", "opp": "opponent_03.tres", "finish": PART.LEGS, "count": 3, "note": "상대를 어디든 3번 스치면"},
}
## 노트가 인용하는 글(dialogue · success_line · partial_line 가운데 하나에 그대로)
const PRESERVED := {
	"town_gown_3": ["방앗간 마을에 못 돌아갑니다"],
	"relic_3": ["성인의 것인지는 저도 모릅니다", "함에 맡긴 기도가 진짜일 뿐이지요"],
	"dojo_2": ["비토리오는 대리끼리 칼로 정하래요", "마루가 놀면 빚도 안 줄어요"],
	"customs_boots": ["검사관은 혐의자에게 먼저 칼을 들 수 없소. 그래서 대리인을 사러 왔소"],
}
## 옛 조건을 말하는 낱말 — 한마디 셋(해냄 · 반쯤 · 못 해냄)에 없어야 한다(5191)
const STALE_WORDS := {
	"town_gown_3": ["다리"], "dojo_2": ["다리", "절뚝"], "relic_3": ["다른 데"], "customs_boots": ["다른 데도", "멀쩡"],
}
```

C1은 세 표 모두 빈 사전, C2가 셋 · C3가 하나를 채운다(판을 되돌리면 그 줄을 뺀다).

- **T548 갈음한 판의 데이터**(`load_tree(COMMISSION_DIR)`, 표의 판마다):
  - ① 본 조건 하나 · `modifiers` 빔 · 상대 파일 == `opp`. flourish — `FlourishCondition`, `claps_needed` 3 · `per_kind` 1 · `short_penalty` 25. provoke — `ProvokeCondition`, `count` · `finish_part` · `trigger_note`가 표와 같고 `short_penalty` 25 · `hit_penalty` 30.
  - ② 사연 ≤ 280자 · `count("\n") == 1` · 숫자 없음. provoke는 둘째 문단에 "피하지 말고"(5065)와 "다시"(다시 세움 — 5190).
  - ③ `PRESERVED`의 글이 dialogue · success_line · partial_line 가운데 하나에 든다.
  - ④ 한마디 넷 ≤ `ClientLines.SETTLE_MAX`, `STALE_WORDS`의 낱말이 success · partial · fail 줄에 없다.
  - ⑤ 카드 조건 줄 수 ≤ `SelectScript.COND_LINES` — 표의 판과, 두 트리에서 `trigger_note`가 찬 모든 끌어내기 판.
  - ⑥ INFO(단언 없음 — 보고서 2번의 바탕): 의뢰 트리에서 덧조건 없는 부위 · 유효타만(본 조건이 `TargetPartCondition` 하나 · `graze_penalty ≤ 0` · `modifiers` 빔 — T546 ⑥과 같은 규칙) **파일 수**, 그 줄기를 `_s1_` · `_pre_`가 처음 나오는 자리 앞까지로 자른 이름의 집합 크기(**같은 판 수**), `ChainTests.ONE_OFFS` · `GATED_ONE_OFFS`에 든 줄기(**한 번뿐인 판**). 한 줄: `print("INFO T548 ⑥ 덧조건 없는 부위 · 유효타만 파일 %d · 같은 판 %d · 한 번뿐인 판 %d(%s)")`. 그리고 `INFO T548 ⑥ 관중 앞에서 %d · 끌어내기 %d(파일)`.
- **T549 결투 화면의 갈음한 판**(T527 182~219행의 꼴 — 표의 판마다 `.duplicate(true)` 사본을 띄움): ① 코어의 조건이 표의 클래스 하나 ② 게이지가 보이고 글이 flourish "박수 0/3" · provoke "버릇 받아냄 0/N"을 담는다 ③ 조건 칸 줄 수가 보이는 줄 안(헤드리스면 폭으로 잰 높이 ≤ 칸 높이). `print("INFO T549 %d판")`.

## T490 새 줄 (`tests/score_script_tests.gd` — `lunge_far`는 312행 것, `_habit_tell`은 447행 것)

관중 앞에서 셋(C2 — 판마다 같은 두 줄, `relic_3`은 147~151행의 옛 두 줄을 이것으로):

```
rows.append(_row(CHAINS + "<판>.tres", "박수 참",
	[_strike(4.0, SR.PARRIED), _attack(12.0, AR.GRAZE, PART.HEAD), _attack(22.0, AR.GRAZE, PART.TORSO, lunge_far), _attack(30.0, AR.HIT, PART.TORSO)], win, 100, 100, true))
rows.append(_row(CHAINS + "<판>.tres", "모자람",
	[_strike(4.0, SR.PARRIED), _attack(12.0, AR.HIT, PART.LEGS)], win, 50, 50, true))
```

`<판>` = `town_gown_3` · `relic_3` · `dojo_2`(여섯 줄 — 옛 `relic_3` 두 줄을 지웠으니 순증 넷, 130 → 134).

끌어내기(C3, 386행 뒤):

```
rows.append(_row(VARIANTS + "customs_boots.tres", "해냄",
	[_habit_tell(5.0), _strike(6.0, SR.BLOCKED), _habit_tell(10.0), _strike(11.0, SR.BLOCKED), _habit_tell(15.0), _strike(16.0, SR.PARRIED),
	_attack(20.0, AR.HIT, PART.LEGS)], win, 100, 100, true))
rows.append(_row(VARIANTS + "customs_boots.tres", "물러섬",
	[_habit_tell(5.0), _strike(6.0, SR.WHIFF), _habit_tell(10.0), _strike(11.0, SR.WHIFF), _habit_tell(15.0), _strike(16.0, SR.WHIFF),
	_attack(20.0, AR.HIT, PART.LEGS)], win, 25, 25, true))
```

N 2로 옮기면 "물러섬" 줄의 띠 50 · 50. 주석 한 줄 "R09g의 끌어내기 진짜 판(결정 5189): 다리로 끝내고, 물러서 헛치게 한 반응은 안 센다."

## 봇 걸음 (`tests/verify.ps1`, `-Bots`로만 — `-Stats` 목록 밖)

```
r09gtown = @('-Commission', 'res://data/commissions/chains/town_gown_3.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '4')
r09gtownall = @('-Commission', 'res://data/commissions/chains/town_gown_3.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '4', '-Guard', 'read', '-Jitter', '0.15', '-Lunge', 'mid', '-Provoke', 'bighead')
r09grelic / r09grelicall = 같은 꼴, relic_3.tres · '-Tier', '5'
r09gdojo / r09gdojoall = 같은 꼴, dojo_2.tres · '-Tier', '6'
r09gboot = @('-Commission', 'res://data/commissions/variants/customs_boots.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '4', '-Finisher', 'low', '-Habits')
r09gbootwise = r09gboot + '-Route', 'late', '-Provoke', 'on'
r09gbootflee = r09gboot + '-Route', 'late', '-HabitDive', 'retreat', '-Provoke', 'on'
```

거름(새 줄 둘): `@('r09gtown', 'r09gtownall', 'r09grelic', 'r09grelicall', 'r09gdojo', 'r09gdojoall')` → `'^(stat|score|flourish),'`, `@('r09gboot', 'r09gbootwise', 'r09gbootflee')` → `'^(stat|score|habit|dist),'`(옆 줄 541 · 544행과 같은 꼴). 단은 그 판이 서는 날의 단(always 줄 — `-Tier`). 봇 코드 0줄.

## 확인

믿는 바탕: 478fe90(R09f 끝 `-Full -Long` OK 트리 40e2b58). 모든 명령은 `C:/godot/bravi-r02b`에서 메인이 **전경으로**, `PARTIAL`이면 같은 명령을 다시.

- **C마다**: 그 C의 절에 적은 `-Tests`(데이터 고침은 `impact.psd1`의 `commissions` 규칙이 다 고르지 않는다) · `-Ui` · `-Bots`. 모든 C에서 **걷기 골든(`story_walk_*` · `tale_walk_*` · `tale_walk_42`(T231) · `_nostory`) same**, 이벤트 골든 same. T231이 움직이면 멈추고 `golden_day_diff`로 칸을 보아 **빈 기록의 점수 때문인지**(기록 손은 실제 조건이 채점 — 관중 앞에서 · 끌어내기 모두 빈 기록 0점이라 옛 부위 조건과 같아야 한다) **글 때문인지**(결과 줄 `explain` · `check_end`가 골든에 들면) 가른다 — 글이면 그 칸만 바탕을 다시 쓰고 까닭을 보고서 3번에, 점수면 멈추고 보고.
- 통계 층이 다르면(`sequel2_tests` T174가 통계 층이면) 다른 줄이 `customs_boots` 줄뿐인지 본다.
- **계획 끝**: `check.ps1 -Turn r09g -Full -Long -Budget 450`(데이터 · UI 바탕이 바뀌었다). 메모리 부족으로 꺼지면 같은 명령을 다시(캐시에서 이어 감) — 그래도 못 돌리면 HANDOFF 맨 앞에 "남은 것: -Full -Long"(R09f의 꼴).
- playtester는 부르지 않는다 — 새 표시가 없다(조건 · 게이지 · 박수 소리는 R09e · R09e2가 창에서 지은 것 그대로). 손맛은 판 R11.

## 다른 갈래에 알릴 것 (스토리 갈래 `C:/godot/bravi-096e2`, 가지 story-100 — 읽기만 했다)

- `data/commissions/chains/town_gown_3.tres`(연계 ⑧ 셋째 판) · `relic_3.tres`(⑪ 셋째 판) · `dojo_2.tres`(① 둘째 판) — 본 조건(관중 앞에서) · 사연 둘째 문단 · 해냄 · 반쯤 · 못 해냄 한마디. 첫 문단 · 플래그 · 노트 인용 글은 그대로. 스토리가 이 파일을 고치기 전에 HANDOFF 알림 줄로(로드맵 5절).
- `data/commissions/variants/customs_boots.tres`(끌어내기) · `bet_head.tres` · `bet_head_pre_hand.tres`(발동 조건 글 · 둘째 문단 "일부러 붙어서") — 스토리가 `bet_head*`의 사본을 더 지으면 같은 글자로(T426).
- **늦은 단**: 그쪽의 06 7단(096d2) · 12 6단(096e2) 등이 공용에 들면 T541 ②(모든 단에 큰 공격) · T542(머리 여유 ≥ 0.25)가 새 단을 본다 — 새 단에 큰 공격이 없으면 그 상대의 관중 앞에서 판이 데이터 규칙에 걸린다. `town_gown_3`(49일차)의 단이 바뀌면 `r09gtown*`의 `-Tier`와 봇 띠를 다시 잰다.
- 새 판에 관중 앞에서 · 끌어내기를 쓰면: 관중 앞에서는 5147 · 5148(T541), 끌어내기는 `trigger_note`를 반드시 채운다(T545 ② — 빈 판 0), 끌어내기 진짜 판을 더하면 `swap_tests.gd` `R08F_SWAPPED` 또는 `swap_main_tests.gd` `R09G_FILES`에 한 줄(T526 ①).
- 테스트 행 수: `score_script_tests.gd` `ROW_COUNT` 130 → 136, `verify.ps1` 걸음 아홉 · 거름 줄 둘, 새 `swap_main_tests.gd`(`run_tests.gd` · `impact.psd1`), `stage6_tests.gd` `_w2_key`(끌어내기 끝 부위), `sequel2_tests.gd`, `swap_tests.gd`(T526 ① — `SwapMain` preload), `flourish_tests.gd`(T542 넓힘), `provoke_tests.gd` T545 — 합칠 때 행 수의 합(R08g-2).

## 커밋 단위

- C0: 이 계획(검토 통과 뒤, 메인).
- C1 · C2 · C3 · C4: 위 각 절, check OK와 그 C의 "잰다"가 문을 지난 뒤 하나씩(잰 수는 C5 보고서). U1이 서면 C2는 띠 안의 판만 남긴 채 커밋하지 않고 멈춘다. C4가 막히면 C4 없이 C5로.
- C5: 문서, 이어 계획 끝의 `-Full -Long`(OK면 결정 5197 · 보고서 2번 · HANDOFF에 적는 작은 커밋).

## 위험

- **R1 관중 앞에서 진짜 판이 시험 판보다 어렵다** — 12 4단 · 11 5단은 시험 의뢰(06 · 13 기본 단)보다 예비 · 패턴이 늘었다. 마르치아 시험 판은 세 재주 손 패배 25/60이었다(5163). 5194의 자세 칸 한 번 옮기기 → 되돌림 → U1.
- **R2 로산나의 머리 스침이 버릇을 부름** — 11은 가면을 한 번 스치면 곧 가운데 위아래 찌름이 온다. 머리 스침 박수 뒤 반응이 붙어 판이 거칠어질 수 있다(사연 첫 문단이 이미 말한다). `r09grelicall`의 패배 · 평균으로 본다 — 100점 띠만 문이다.
- **R3 끌어내기 N 3의 판 길이** — `after_hatter` N 3(2단)은 아는 손 평균 84.6초, `dance_booth` N 3은 120.5초였다. 4단 로렌초는 더 길 수 있다 — 5194의 120~150초 갈래.
- **R4 T231 기록 손** — 빈 기록의 점수는 셋 모두 0이라 안 움직일 것으로 본다. 결과 글이 골든에 들면 움직인다 — "확인"의 가름.
- **R5 글자 수 어림** — 세 연계 판의 사연이 276 · 277 · 270자 어림이다. 줄일 곳을 판마다 적었다.

## 넘기는 것

- R09h 점검: 묶음의 규칙 문서, BACKLOG의 R09 줄, R09f-3(T490 이름의 의뢰 수), R09f-5(한 날 앞 셋의 덧조건 판).
- 판 R11의 물음(BACKLOG로): 관중 앞에서 진짜 판 셋의 손맛(연습과 같은 판 `dojo_2`가 지루한가), `customs_boots` 끌어내기가 사연 · 조건 글로 읽혔나(N), 끌어내기 판의 조건 글이 모두 발동 조건을 말해 결투 중에 읽혔나.
