# 계획 113c 보고서 — 한 번뿐인 판 묶음 ㄱ(창 91-120일차, 판 일곱)

2026-12-15, 가지 `story-113`, 작업 폴더 `C:\godot\bravi-096e2`. 공용에 안 듦 · push 안 함. 계획 `docs/plans/113c-once-boards-91-120.md` v3. 결정 2979~2988(다음 빈 결정 2989 · 다음 빈 테스트 T468).

## 1. 한 일

- **커밋**: 계획 v2.1 69c7d81 · C1 c93dda5(데이터 · 테스트, 계획 v3 포함) · C2 b90ed7a(봇 · 골든) · C3 문서(이 묶음).
- **데이터**: 새 날 파일 일곱(`data/days/day_91 · 96 · 101 · 102 · 107 · 111 · 118`), 새 의뢰 일곱(`data/commissions/variants/`), 새 이야기 일곱(`data/tales/`), `data/day_schedule.tres`(날 일곱 자리 · `load_steps` 304 → 318).
- **`scripts/` 0줄.** 새 테스트 0(T468 비움, 477 그대로).
- **판 일곱**(모두 문 없는 고정 날):

| 날 | 꼬리 | id | 의뢰인 × 상대 | 조건 |
|---|---|---|---|---|
| 91 | b7 | `ines_mill` | 이네스 × 14 우고 | 받아 주기 여덟 |
| 96 | b5 | `draper_tent` | 에밀리오 × 02 브루노 | 첫 피 + 밀착에서 끝내기 |
| 101 | c3 | `tomaso_oven` | 토마소 × 07 굴리엘모 | 칼 든 손 · 스침도 |
| 102 | c4 | `dance_masque` | 오르솔라 × 11 로산나 | 몸통 · 스침도 |
| 107 | c2 | `giovanna_chest` | 조반나 × 08 코르넬리아 | 칼 든 팔 · 유효타만 + 멀리로 물러섬 금지 |
| 111 | c6 | `usurer_tavern` | 비토리오 × 02 브루노 | 칼 든 손 · 스침도(무장 해제 셋의 대체) |
| 118 | c6 | `hatter_apprentice` | 클라라 × 15 자노비 | 첫 피 |

- **테스트**: `tests/story_tests.gd`(T407 ③ 한 갈래 — 결정 2988), T490 `ROW_COUNT` 285 · `KIND_COUNT` 12, `tests/overlay_tests.gd`(`R08E_FILES` 열일곱), `tests/swap_mod_tests.gd`(`R09F_FILES` 일곱), `tests/chain_tests.gd`(`ONE_OFFS` +7), `tests/counter_art_tests.gd`(`PORTRAITS` +7), `tests/impact.psd1`, `stage_tests.gd` 무대 표 일곱 · `second_` · `seventh_` · `eighth_opponent_tests.gd`의 `users` 목록, 골든 넷(`tests/golden/story_walk_100` · `tale_walk_100` · `tale_walk_100_nostory` · `story_walk_500`, 모두 91일차부터).
- **문서**: `docs/DECISIONS.md`(2979~2988 + 실행 줄) · `docs/rules/commissions.md`(한 번뿐인 판 단락 · `R08E_FILES` 열일곱 · R09f 일곱째) · `docs/story/characters.md`(의뢰인 일곱 · 상대 여섯의 "나오는 판" 줄) · `docs/BACKLOG.md`(107-5 닫음, 113c-1 · 3 · 4 · 5 · 6) · `docs/plans/097-act2-roadmap.md`(113c 줄) · `docs/HANDOFF_BOARDS.md`(판 S-L-5 덧물음 ㄱ ㄴ ㄷ) · `docs/PROGRESS.md` · `docs/plans/113c-once-boards-91-120.md`(실행 줄) · `CLAUDE.md` 9장 ① 한 구절 · 이 보고서.

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

- C1 첫 check에서 T189 ③ ㉰ ㉱ · T420 ④ · T407 ③이 떨어졌고 v3로 고쳤다(아래 3번). C1 뒤 `-Long` tests ALL PASS(A 92 · B 87 · C 140 · D 84 = 403 — 고른 85파일) · UI 82 same · 골든 둘만 DIFF. C2 뒤 `check -Long` **OK**(k1-08f87ec — tests ALL PASS 403 · storygold · 100 · 500 · storylong OK · UI 82 same). 마지막 `check -Full -Long` **OK**(k1-4d0a7e6 — tests 477 ALL PASS · smoke · counter · 걸음 · 골든 넷 same · 상대 57 · 패턴 154 · UI 189, 부름 둘).
- **골든**: `golden_day_diff -MinDay 91` — `story_walk_100` · `tale_walk_100` · `tale_walk_100_nostory` first 91 last 100(열쇠 13 · 14 · 14), `story_walk_500` first 91 last 500(열쇠 419), other 0, RESULT OK.
- **걷기**(바탕 69c7d81 → 마지막): `walkratio2,<손>,91-120` always 11/90(12%) → **18/90(20%)** · half 14 → 20(22%) · halfb 13 → 20(22%) · fail 11 → 18(20%) · failhurt 11/60 → 18/60(30%) · declinekey 10 → 17(19%). `walkgap2,<손>,88-135`: always 3 → 2 · half 8 → **3**(108) · halfb 8 → **3**(108) · fail 11 → 3 · failhurt 11 → 3 · declinekey 4 → 2. 121-150 창(113d 바탕): `walkratio2` always 12/90 그대로 · half 12 → 13/90, `walkgap2,<손>,125-175` half 5 → 6(134) · halfb 6(134) 그대로. `walksum`의 `delayed` · `deferred` 바탕과 같음(always 1 · 0, half · halfb 2 · 1). `walkfoe,always,99-198`: 06 42 → 40 · 02 40 → 39 · 07 28 → 29 · 11 19 → 20 · 15 11 → 12 · 08 2 → 3. `walkfoeweek2` 최대 5(`fail` 02, 108일차 창).
- **빈 날 셈**(작업 0 ⑦, 새 판의 날을 채운 것으로 침): 반반 · 반반b 모두 88~135의 가장 긴 빈 날 3(108~110).
- **봇**(60판, `-Tier last`): ⓖ `ines_mill` 평균 80.8초 · 100점 60/60 · 시간 초과 0(띠 안 — 사다리 없음). ⓗ `draper_tent` 아는 손(`-CloseFinish`) 평균 70.0초 · 덧조건 감점 0인 판 60/60, 모르는 손 60판 모두 70점(감점 30). ⓘ 무장 해제 × 브루노 8단은 띠 밖(읽는 손 평균 25.1초 · 해냄 28/60 · 패배 32, 모르는 손 해냄 1/60) → 대체.
- **INFO**: `T410 한 번뿐인 판 27(표 27줄) · 문 달린 판 9 · 장 묶음 판 6`, `T404 둘인 열쇠 12`, `T407 ③ 첫 얼굴 곁 circuit_prudenza · 문 없는 판 처음 118일차 · 가장 늦은 곁 117일차`(여유 하루).
- **합친 수**(다음 판의 바탕): T490 `ROW_COUNT` 285 · `KIND_COUNT` 12 · 의뢰 트리 199 · `load_steps` 318 · `R08E_FILES` 17 · `R09F_FILES` 7 · 테스트 477.
- **확인 못 한 것**: 창에서의 손맛(일곱 판이 맛인가 답답한가 — 판 S-L-5 덧물음 ㄱ ㄴ ㄷ, 사용자). playtester는 돌리지 않았다.

## 3. 계획과 다르게 한 부분과 이유

1. **v3(실행 중 수정 — 검토 상한 뒤라 추가 검토 없이 테스트로 판정)**: C1의 첫 check가 T189 ③ ㉰ ㉱ · T420 ④(꼬리 파일 `tail_b1` · `tail_c6`이 일정에서 사라짐 — 92는 b1의 유일한 자리, 104 · 111 · 118은 c6의 남은 자리 전부)와 T407 ③(문 없는 15의 판이 6장 곁의 "상대를 먼저 만난다"에 걸림)에 걸렸다. `ines_mill` 92 → 91(b7), `dance_masque` 104 → 102(c4)로 옮기고, 새 결정 **2988**로 T407 ③ 단언의 한 갈래를 고쳤다(곁이 그 상대의 `NEW_FACES` `first_tale`이면 "먼저 만난다" 대신 "문 없는 판이 가장 늦은 곁 뒤"를 묻는다).
2. **`usurer_tavern`의 대체**(2985 ⓘ): 봇에서 무장 해제 × 브루노(8단)가 띠 밖이었다. 계획의 대체는 칼 든 팔 · 스침도였으나 111일차 꼬리 첫 판 `dance_shove`(칼 든 팔)와 같은 틀로 이웃해 T460 ④에 걸려 **메인이 칼 든 손 · 스침도로 골랐다**(열쇠 `target_part:4` × 02는 빔, 원래 사연의 "칼 든 손"과도 맞음). 같은 묶음의 `tomaso_oven`(× 07)과 조건 꼴이 겹친다(BACKLOG 113c-6). 둘째 문단 "브루노의 칼 든 손에 한 줄만 내 주시오. 다른 데는 스치지도 마시오. 문간에 피가 번지면 술집 손님이 끊기오." `T530_FILES`에는 안 든다. 이 묶음에 무장 해제 판은 0이 됐다.
3. 구현자가 `tests/story_tests.gd`의 2988 덩이에 탭을 하나씩 더 넣어 로드 검사가 떨어짐 → 메인이 들여쓰기를 고침.
4. 계획에 없던 표를 구현자가 찾아 고침: `stage_tests.gd` 무대 표 일곱 · `second_opponent_tests.gd` 상대 분기 여섯 · `seventh_` · `eighth_opponent_tests.gd`의 `users` 목록.
5. `data/day_schedule.tres` 1행이 `load_steps=304format=3`(빈칸 없음)이었던 것을 `load_steps=318 format=3`으로.
6. **W 표에서 띠 밖 하나(메인이 받아들임 — 알림)**: 반반 손(`half`)의 `walkchap` purse 117 kept → 120 failed · league 139 kept → 142 failed(±2일 밖 3일 · 결과 뒤집힘). 번갈아 해내는 걷기 손이라 판이 더해져 차례가 어긋난 것으로 메인은 보았으나 까닭은 확인하지 않았다(BACKLOG 113c-5). halfb · always · fail · failhurt · declinekey의 `walkchap`은 바탕과 같고 `bandact,half,2,league` 142도 바탕과 같은 EARLY다.

검토: 2회. 1회차 v1 — design REVISE(D1 자노비의 사연 · D2 브루노의 사연) · tech REVISE(T1 `draper_tent`에 "무너뜨린 뒤" · T2 가려진 빈 날) → v2(새 planner). 2회차 — design APPROVE · tech REVISE(T2 남음: 빈 날 셈의 규칙) → 메인이 통과 조건대로 반영(v2.1, 셋째 검토 없음). v3는 실행 중 수정이다.

## 4. 사용자가 결정해야 할 것

모두 막지 않는다(기본값으로 갔다).

1. **져 주기 판 0**(결정 2981): 한 번뿐인 판은 목록 첫째라 T409 ⑥에 걸려 져 주기를 세울 수 없다(2954 ③의 반쪽). 길 둘은 BACKLOG 113c-1(T409 ⑥에서 한 번뿐인 판 머리를 빼고 걷기 손 평판을 다시 재기 / 3막 로드맵에서 연계 판으로). **메인이 대신 골랐다**(받아들임).
2. **새 종류는 일곱 가운데 둘(29%)**: 밀착에서 끝내기와 물러섬 금지. 2954 ②의 "2할 안팎"보다 높아 113d는 새 종류를 하나까지만 쓴다(13판 가운데 셋, 23%).
3. **2988 — 기존 테스트 단언(T407 ③)을 고쳤다(검토 없이)**: 15 자노비 × 6장 곁은 곁이 첫 얼굴이라 "상대를 먼저 만난다"가 거꾸로다. 한 갈래 약 10줄이고 16 · 17은 그대로 건너뛴다. **메인이 대신 골랐다.**
4. **v3의 날 옮김 둘(92 → 91 · 104 → 102)과 `usurer_tavern`의 대체 부위 고름(칼 든 손)은 검토 상한 뒤라 검토 없이 테스트 통과로만 판정했다.**
5. **반반 손의 7 · 8장 첫날 +3일 · 결과 뒤집힘**(W 띠 밖 — 메인이 받아들임, 까닭 미확인 — 113d 작업 0에서 본다).
6. **이 묶음에 무장 해제 판은 0, 칼 든 손 스침도 둘**(`tomaso_oven` 101 · `usurer_tavern` 111, 열흘 사이) — 판 S-L-5 덧물음 ㄷ.
7. **늘 해냄 비율의 여유가 0**이다(18/90 = 꼭 20%). 뒤 계획이 판 하나를 걷어내면 17/90이 된다.
8. **계획 v1 "사용자 결정 필요" 절에 남은 것**: ① 져 주기 0(위 1) · ② 새 종류 29%(위 2) · ③ 10 바스티아노 · 16 디아만테 · 17 람베르토를 쓰지 않음(바스티아노는 4 · 5장 끝마다 처지가 갈려 한 번뿐인 판의 문으로 받을 수 없고, 16 · 17은 못 해내는 손의 첫 얼굴이 142 · 174일차라 이 창은 첫 얼굴보다 앞서며, 15 자노비는 모든 손이 6장 곁을 지난 118일차에 하나) · ④ 받아 주기 · 무장 해제의 수를 사연에 우리말로 적음(1막 결정 777과 다르게 — `purse_nella`의 꼴 · 사용자 2026-12-15의 "사연만 읽고 조건을 다 찾게"). 손맛 물음은 판 S-L-5의 덧물음 ㄱ ㄴ ㄷ(HANDOFF_BOARDS).

## 5. 다음 작업 제안

**113d**(창 121-150, 판 여섯 — 2987): 새 종류는 하나까지, 져 주기 0, 16 · 17은 쓰지 않음, 15는 써도 됨, 날은 꼬리 창 불변식의 남은 자리(`tail_c2` 135 · `tail_c6` 104는 불가, `tail_c7` 112 · 126 · `tail_c4` 109 · 123 · 137은 한 자리 이상 남김). 바탕은 위 `walkgap2,<손>,125-175`(half · halfb 6, 134일차)와 121-150 창 `walkratio2`(always 12/90 · half 13/90). 작업 0에서 BACKLOG 113c-5(반반 손의 +3일)도 본다. planner부터. 계획 번호가 같은 묶음의 덧계획이라 이어 가되 컨텍스트가 200k 이상이면 여기서 끊는다.

---

- **라운드 수**: 검토 2회(+ 실행 중 v3 수정 1회, 추가 검토 없음). **최종 판정**: `check -Long` OK(k1-08f87ec), 마지막 `check -Full -Long` **OK**(k1-4d0a7e6 — tests A 105 · B 118 · C 150 · D 95 · S1 5 · S2 4 = 477 ALL PASS, 걸음 · 골든 넷 same, 상대 57 · 패턴 154 · UI 189, 부름 둘).
- **규칙 갈래에 알릴 파일**: 골든 `tests/golden/story_walk_100.txt` · `tale_walk_100.txt` · `tale_walk_100_nostory.txt` · `story_walk_500.txt`(모두 91일차부터). 표 · 테스트 `tests/score_script_tests.gd`(T490 `ROW_COUNT` 285), 의뢰 트리 199, `tests/overlay_tests.gd`(`R08E_FILES` 열일곱), `tests/swap_mod_tests.gd`(`R09F_FILES` 일곱 — 규칙 갈래가 이 표에 줄을 더했으면 손으로 합침), `tests/chain_tests.gd`(`ONE_OFFS` +7), `tests/counter_art_tests.gd`(`PORTRAITS` +7), `tests/impact.psd1`, `tests/story_tests.gd`(T407 ③ 한 갈래 — 2988), `stage_tests.gd` · `second_` · `seventh_` · `eighth_opponent_tests.gd`의 표. 데이터 `data/day_schedule.tres`(`load_steps` 318 — 손으로 합침), 새 날 · 의뢰 · 이야기 각 일곱. 덧조건: 밀착에서 끝내기 × 02(첫 피 위) · 멀리로 물러섬 금지 × 08(칼 든 팔 유효타만 위, T559 ⑥ — 02 밀착 1 · 08 금지 1). 새 조건 타입 · `scripts/`는 0줄이다. R11r(사연 훑기)이 들어오면 일곱 사연을 그 도구로 다시 훑는다(받아 주기의 수를 우리말로 적었음 — 사용자 결정 ④).
- **넘기는 것**: 113d(위 5번). 115 · 116 · 117 · 119: S2가 그 계획의 몫인 사람은 의뢰인으로 세우지 않았다(2982). 117(인물을 잇는 판 ㄴ)이 브루노 S2를 지을 때 `draper_tent`(96, 제 자리라며 눌러앉는 1막의 그)와 `usurer_tavern`(111, "칼 든 사람은 다 물리겠다"는 그, 칙령의 판에서 말리는 쪽에 끝내 서는지는 말하지 않음)과 어긋나지 않게 한다. 121: `hatter_apprentice`(118)는 자노비의 첫 피를 조합 법도(대리의 판)로 두었고 그가 "첫 피까지"를 고르거나 묻지 않았다 — 11장의 한 번의 놀라움은 121의 몫이다. 3막 로드맵: 져 주기를 한 번뿐인 판으로 세우지 못하는 틀(BACKLOG 113c-1)을 연계 판 쪽에서 푼다.
