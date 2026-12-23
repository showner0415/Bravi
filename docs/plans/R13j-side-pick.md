# 계획 R13j — 편 고르기 하나 더: 거리 악사와 밀짚 장수

- 계획 번호: R13j (로드맵 R13의 덧계획 — 같은 번호 R13이라 `/clear` 자리 아님, 200k 규칙만)
- 버전: v2 (2026-12-23)
- v2 고침(검토 1회차 design D1 · D2 · tech T1 · T2, 두 사람 · 짝의 날은 그대로): **D1 · T2** — `busker_ballad`의 본 조건을 첫 피 + 종 전 → **무장 해제 둘**(× 로렌초 그대로, 시간 창 뺌)로 바꿔 19일차 `fbu`(첫 피 × 03)와 쌍둥이 0 · 게으른 손 만점 0(목표 2 · D1 표 · D3 · D4 19일차 · D5 · D6 T634 ① · 글 · 걸리는 시험 T404 · T582 · T530 · 작업 0 ⑥ ⑦ · 작업 1 · 5 · 6 ⑥ · 봇 표 · 노트 · W1 · 커밋 · 알림). **D2** — 16일차를 `pair_busker lo da uh mh tb`로(넷째가 평범한 `uh`라 door도 `da`를 안 돌려보냄 — D2 · D4 16일차 · W3), T634 ③에 두 갈래 앞 셋의 종류 단언. **T1** — T635를 두 길로(①~④ `_day_of` · 다음 방문은 `day_19.for_flags`, ⑤ 닫힘은 일정의 이야기로 `TaleLine` 순수 함수 — D6). 권고 ① `pair_straw` 정산 줄 · `busker_ballad` 첫 문단(글), ② T623 ⑤ 도우미(작업 4 ②).
- 개발 단계: 6단계 끝 뒤 규칙 갈래 · 퀘스트 다양화 — 여섯째 묶음 "의뢰 재미"(로드맵 `docs/plans/R13-commission-play-roadmap.md`). 단계를 넘지 않는다.
- 작업 나무: `C:\godot\bravi-r02b`, 가지 `R13j-side-pick`(바탕 `9bd2a785` = R13i2b 끝)
- 검토: 둘 다(조건 · 일정 · 사연 · 플래그가 걸림 — 로드맵 6절 319행)

## 근거

- 로드맵 6절 319행: 짝 손님 판 둘(`partner`) + 다음 방문 갈림 둘(플래그) · 15~30일 한 날 · 인물 노트. 완료 기준 ① 두 편의 상대 · 조건 · 보수가 다르고 양쪽 다 마음에 걸리는 사연 ② 다음 방문이 편에 따라 갈림 ③ 짝 판의 지킴(편 바꾸기 · 흥정 — 047). 확인 check · T490 · `-Long` · UI 장 `counter-pair-*`. 결정 5403(144행): 1~30일에 하나, 31일 뒤는 지킴 테스트만 뼈대에. 판 R18 ④(341행): "두 편 모두 마음에 걸렸나 / 한쪽이 뻔했나".
- 본보기 047(`docs/plans/047-two-at-the-counter.md` 60~72 · 749~761): 짝은 목록 쪽에만 적는다(짝의 `partner` · 거름 칸은 빔) · 흥정하면 그 편으로 굳는다 · 플래그는 맡은 것으로만 남고 결과로 갈리지 않는다(752) · **엇갈림** — 편을 못 얻은 쪽이 다음에 원망 없이 다른 얼굴로 온다(756) · 두 쪽의 사연은 상대방이 곁에 선 것을 말하고 뒷이야기는 지난 판의 결과를 말하지 않으며 "어제" 대신 "지난번"(761). 데이터 `variants/pair_hatter.tres`(목록 쪽, `door_hint` 있음, 이야기 `data/tales/pair_hatter.tres` from_day 6) · `pair_baker.tres`(짝, 낌새 없음). 지킴 T148~T152(`tests/pair_tests.gd` — T151은 모자 가게 넷에 묶임, 633~725행).
- 앞 덧계획이 넘긴 것: R13i2 303~306행(1~30일 무장 해제 1날 · 관중 앞에서 2날(always) · `milliner_hold` 6 · `throw_bet` 4, 바꾼 날도 R13i D5 2 · 2b · 3과 T627을 지킴), R13i 385행(`floor_pair`를 둘로 올릴지), R13g 328행 · T404(바르톨로 × 대련 · 무장 해제는 꽉 참), R13h 259행(짝은 2칸 카드 — 목록 쪽에 낌새, 짝 쪽은 셈 밖), BACKLOG R13i-1(1146 — 무장 해제 · 관중 앞에서 30일 몫 셋은 새 판이 더 들어올 때) · R13i2-2(1155 — 젬마 · 풀비오는 판 하나씩) · R13i2-4(1157 — 고침은 모으고 봇과 `-Long`은 한 check로).
- 까는 규칙: R13i D5(85~102행 — 1b 끼우기 · 2 앞 셋 · 2b 같은 틀 이웃 · 3 같은 의뢰인 하나 · 4 첫 피 이웃, **참값은 시험과 걷기의 문**), 6절 표(142~173행 — 16일차 `mh lo da uh tb` · 19일차 `draper_silk lo fbu bh fc fc2`, 앞 셋 16 `mh 버06 · lo 부스02 · da 부07 P` · 19 `draper_silk 부06+금 · lo 부스02 · fbu 피03 P`). T623 ⑤(`tests/relay_days_tests.gd` 136~147): 새 머리 날 16 · 20 · 28에 이야기 판 0. T627(150~171): 바닥 길 넷(요구 플래그 있는 이야기 판은 셈 밖). `tests/story_walk.gd` 1264행 `RELAY_FLOORS` pair 1, `relay_lines`(1294~)는 always가 목록 쪽 판의 종류만 센다.
- 말 규칙: T572 낱말(`tests/story_words_tests.gd` 33~45 · 133~172 — 받아 주기 "받아" · 수 · `NO_FIRST_HIT`, 차례 단계마다 부위 낱말 · "먼저" · "그다음", 관중 앞에서 "박수" · 수, 종 전 `BEFORE_WORDS`, 첫 피 `BLOOD_WORDS`), 귀띔 낱말 `HabitTests.HINT_WORDS`(`habit_tests.gd` 595 — 03 "스치" · 04 "물러" · 05 "꾸짖" · 08 "빗금", 첫 문단에 있어야 하고 T572는 그 낱말이 든 문장을 빼고 찾음), T551(`flourish_tests.gd` 601~720 — 위주 규칙 공통 ≤ 1 · 그 판 ≥ 2, 모든 단에서 재주 가능, 둘째 문단 낱말, `R09I_RECIPES` 표), T542(311~341 — 관중 앞에서 판 상대의 머리 여유), T117 · T601(280자 · 문단 둘 · 문단 110), 정산 줄 ≤ 56 · 흥정 ≤ 44(`client_line_tests.gd` 50 · 51), T621 낌새(8~20자 · 끝 "다" · `FORBIDDEN` 0 · 판마다 다른 글).
- 읽은 값(2026-12-23, `9bd2a785`): 그림 있는 의뢰인 — `tests/counter_art_tests.gd` `PORTRAITS` 9~48(젬마 · 풀비오 포함, `NO_PORTRAIT` 빔). 상대의 단 문턱 — 04 세라피나 7 · 9 · 11 · 13 · 15(16일차 6단), 05 아고스티노 6 · 8 · 10 · 12 · 14(16일차 6단), 08 코르넬리아 11 · 15 · 17 · 19 · 21(19일차 5단), 03 로렌초는 작업 0이 셈. 08은 모든 공격 묶음에 `cover_columns`가 있다(`opponent_08.tres` 421~604). `tests/score_script_tests.gd` `ROW_COUNT` 228 · `KIND_COUNT` 13. `tests/story_tables.gd` `PAIRED` 54~61 · `CHARACTERS` 64~84(젬마 · 풀비오 `guest`) · `CROSSOVER` 7~. 결정의 끝 5508(`docs/DECISIONS.md` 5135행), T의 끝 T633 — 로드맵 8절의 j 몫 T628~T629는 비어 있으나 메인 지시대로 **T634~**를 받는다(작업 0 ②가 다시 Grep).

## 목표와 범위

이 계획이 끝나면 확인할 결과:

1. **16일차의 짝 손님**: 머리에 `variants/pair_busker`(거리 악사 풀비오 — 목록 쪽)가 서고 짝 `variants/pair_straw`(밀짚 장수 젬마)가 뒤에 선다. 풀비오 편 = 아고스티노(05)와 **차례**(소매 → 다리 → 몸통), 젬마 편 = 세라피나(04)와 **받아 주기**(여섯), 보수 · 평판의 결이 다르다(풀비오 = 돈, 젬마 = 평판 — D2). 두 사연 다 상대방의 옳은 구석을 말한다(D1).
2. **19일차의 다음 방문 — 편에 따라 갈림**: 풀비오 편을 들었으면(`fulvio.side_taken`) 편을 못 얻은 젬마가 `variants/straw_stall`(코르넬리아(08) × **관중 앞에서** 박수 둘)로, 젬마 편이면(`gemma.side_taken`) 풀비오가 `variants/busker_ballad`(로렌초(03) × **무장 해제 둘**)로 온다. 둘 다 돌려보낸 손에는 아무도 안 온다. 두 판의 글은 지난 판의 결과를 말하지 않는다(047 752 · 761).
3. **짝 판의 지킴**(새 시험 T634 · T635): 실제 데이터로 편 바꾸기 · 흥정하면 굳음 · 짝 쪽 맡기 · 둘 다 돌려보내기(플래그 0 · 이야기 닫힘) · 다음 날의 거름 · 손님 수 셋 이상.
4. **1~30일 몫**: `floor_pair` 1 → **2**(6 · 16일차, 실패 문), 관중 앞에서 1~30일 2 → **3날**(always — 19일차 `straw_stall`), 무장 해제는 1날 그대로(까닭 D5). 바꾼 두 날이 R13i D5 2 · 2b · 3 · 4와 T627을 지킨다(실측 — `walkday3d` · `walkrelay` · INFO T627).
5. 네 판 모두: 사연 280자 · 문단 둘 · 문단 110 · 사연만으로 조건(T572) · 첫 문단에 상대 귀띔 · 낌새(목록 쪽과 다음 방문 둘) · 대본 채점 줄 둘씩(T490) · 봇 60판(아는 손 100점 ≥ 30 · 평균 30~150초) · 인물 노트(T423 · T425) · 카운터 장 넷.

범위 밖: `scripts/` 0줄(짝 손님 틀 · 플래그 거름 · 문밖 줄은 이미 있다). 새 의뢰인 · 새 그림 0(그림 덧계획 R13j2 없음 — D1). 15 · 17 · 18 · 20~30일차 목록과 31일 뒤 0줄. 가산 · 첫 닿음 칸(R13k). 무장 해제 30일 몫 셋(D5 — R13k · 뼈대).

## 설계 결정

### D1 — 두 사람과 두 칼 (5509, 위임된 고름 — "사용자에게 물을 것" ①)

| 판 | 의뢰인(그림) | 상대 · 그날 단 | 조건 | 날 · 자리 | 무대 |
|---|---|---|---|---|---|
| `variants/pair_busker` 목록 쪽 | 거리 악사 풀비오(`fulvio.png`) | 아고스티노(05) · 6단 — 젬마가 세우는 칼 | 차례 소매 → 다리 → 몸통(유효타) | 16일차 머리 | `piazza` |
| `variants/pair_straw` 짝 | 밀짚 장수 젬마(`gemma.png`) | 세라피나(04) · 6단 — 풀비오가 건너편에서 사는 칼 | 받아 주기 여섯 | (짝 — 목록 밖) | `piazza` |
| `variants/straw_stall` 다음 방문 | 젬마 | 코르넬리아(08) · 5단 | 관중 앞에서 박수 둘 | 19일차 둘째(`fulvio.side_taken`) | `piazza` |
| `variants/busker_ballad` 다음 방문 | 풀비오 | 로렌초(03) · 작업 0 | 무장 해제 둘 | 19일차 셋째(`gemma.side_taken`) | `alley` |

- **다툼**: 풀비오가 9일차 노래 뒤로 "외상으로 엮은 모자" 소절을 붙였다 — 석 달 외상을 떼인 젬마 편을 든다고 부른 노래다. 그런데 장터가 젬마의 밀짚을 "외상 밀짚"이라 부르기 시작해 정작 젬마의 장사가 기운다. 풀비오: 옳은 말을 노래했고 노래가 밥줄이다. 젬마: 고마운 뜻은 알지만 하나뿐인 손님 가게가 망하면 밀짚 살 데도 없다. **둘 다 상대를 위한다고 믿는 다툼**이라 어느 편도 악역이 아니다(완료 기준 ① · 판 R18 ④). 3 · 9일차 판의 결과를 몰라도 참인 말만 쓴다(석 달 외상 · 노래는 두 판의 사연에 있던 사실, 결과는 말하지 않음).
- **칼이 사람마다 다른 까닭**: 둘 다 칼을 못 쓰는 사람이라 047처럼 서로가 상대일 수 없다 — "편을 못 얻은 쪽이 칼을 세운다"로 바꾼다. 젬마 쪽은 아고스티노 — 남의 가게를 이름 대 놀리는 노래를 싫어하는 법도의 사람(노트 204~217 "법도"), 풀비오 쪽은 건너편 의뢰소의 세라피나 — "외상은 외상, 장부에 맞는 노래"(노트 320~333 "맞는 장부"). 두 칼 모두 제 노트의 성질로 편을 고른다.
- **사람을 고른 까닭**(다른 길을 버림): ① 그림이 있는 사람만(새 그림 덧계획 0 — 지시) ② 047처럼 서로가 상대인 두 사람(상대 겸 의뢰인)은 이 나무에서 아고스티노 · 코르넬리아 · 세라피나뿐인데, 세라피나는 건너편 주인이라 이 가게에 편을 청하지 않고, 아고스티노는 1~30일에 의뢰인 · 상대로 이미 잦다(`master_sweep` · 도장 연계). 브루노 · 로렌초는 "처음 의뢰인이 되는 판"(`veteran_1` · `lace_1`)이 노트의 놀라움이라 당기면 깨진다 ③ 젬마 · 풀비오는 판이 하나씩(BACKLOG R13i2-2 — 2169 판 셋 미만)이라 이 계획이 둘째 · 셋째 판을 주면 입체가 된다(겉의 바람은 그대로, 장점이 곧 약점이 서로 부딪친다 — 참을성 대 남을 웃기는 입) ④ 둘 다 베아트리체 가게에 얽힌 사람이라 사연이 이어지되 베아트리체(06 — 1~30일 앞 셋에 가장 잦음)를 상대로 세우지 않는다.
- **상대를 고른 까닭**: 15~30일 always 앞 셋에 거의 안 서는 상대(05 한 번 · 04 한 번 · 08 세 번 — R13i 6절 표), 그날 다른 앞 셋 판의 상대(16일차 02 · 07, 19일차 06 · 02)와 다름. 01 바르톨로는 쓰지 않는다(T404 — 대련 · 무장 해제가 꽉 찼고, 17 · 24 · 30일차 아버지 칼 연계의 사람). 03은 19일차 `fbu`의 상대지만 `busker_ballad`가 서는 갈래에서는 `fbu`가 넷째로 밀려 앞 셋의 로렌초 수가 그대로다(D4).
- **`busker_ballad`의 본 조건 = 무장 해제 둘(v2 — D1 · T2)**: 첫 피 + 종 전이면 같은 날 넷째 `fbu`(첫 피 × 03)와 본 조건 · 상대가 같아 별이 올라 넷째 카드가 보이는 손에 쌍둥이 판이 되고, 게으른 손 대본 A · B(`twin_scripts.gd` 73~94 — 스침 뒤 유효타, 끝 약 11초)가 종 전 첫 피로 둘 다 만점이라 T582 목록에 하나가 는다(쌍둥이를 줄이는 묶음에 거꾸로). 상대를 바꾸는 (가)는 둘째만 풀고 첫째가 남는다. 다른 종류를 버린 까닭: 지정 부위는 19일차에 다섯(`draper_silk` · `lo` · `bh`의 머리 · `fc` 둘), 끌어내기는 `bh`(× 07)가 같은 날, 관중 앞에서는 풀비오의 9일차 판 · 다른 갈래의 `straw_stall`, 차례 · 받아 주기는 16일차 짝의 두 종류. 무장 해제는 19일차 목록에 0이고, 대본 A · B에 받아넘김이 없어 만점이 안 나며(무장 해제 판 `straw_credit` · `town_gown_2`가 T582 목록 밖), 03의 버릇(세 번 스치면 성나 뛰어듦)이 받아넘길 칼을 내준다 — 노래 끝 소절 "멋쟁이 칼이 떨어지는 대목". 풀비오에게는 처음 주는 종류라 D5 ②의 "같은 사람에게 같은 사연"이 아니다. 무장 해제 × 03은 `town_gown_2`(셋, 덧조건 0) 하나가 있어 T404 `PAIRED` 한 줄(작업 0 ⑦). 되돌리기 쉽다(조건 sub 하나와 둘째 문단).

### D2 — 짝 두 판의 값 (5510)

- `pair_busker`: `SequenceCondition` 단계 셋 — `part 3`(소매) · `part 5`(다리) · `part 2` `need_hit = true`(몸통). 자세 7 · 3(`hive_pipe` 꼴), `base_reward 40 · tip_max 25 · reputation_effect {accept 0, success 1, fail -1, win 1} · haggle_min_stars 1`. 플래그 `sets_flags ["fulvio.side_taken"]` · `excluded_flags ["fulvio.side_taken", "gemma.side_taken"]`(047 754 꼴 — 한쪽 편을 들면 다시 안 옴), `partner = pair_straw`. 덧조건 · 덤 · `moment_lines` 0.
- `pair_straw`: `HoldCondition` — `blocks_needed 6 · early_touch_penalty 55`(`milliner_hold` 값 그대로 — 봇이 쟀던 띠), 자세 7 · 3, `base_reward 30 · tip_max 10 · reputation_effect {accept 0, success 3, fail -1} · haggle_min_stars 4`. `sets_flags ["gemma.side_taken"]`, `partner` · 거름 칸 빔(T151 ① — 짝의 칸은 읽지 않음).
- **보수의 결**(완료 기준 ①): 풀비오 편은 돈(보수 40 · 팁 25 — 구경꾼 모자 돌린 돈) · 평판 +1(놀림 노래 편), 젬마 편은 돈이 적고(30 · 10 — 셈이 바른 사람이라 덤이 작다) 평판 +3. 047(6일차)과 같은 크기로 갈리되 방향이 반대다 — 6일차는 쩨쩨한 쪽이 돈, 16일차는 떠들썩한 쪽이 돈. 값은 임시(판 R18 · R13r).
- **같은 날 같은 종류를 피함**(v2 — D2): 16일차 `milliner_hold`(받아 주기)를 앞 셋에서 **다섯째**로 내리고 넷째에 평범한 단골 `uh`를 둔다(D4) — 젬마 편을 든 손이 그날 받아 주기를 두 번 치르지 않게. always 앞 셋에 안 들고, door도 첫 흐린 카드 `uh`가 평범해 `da`를 돌려보내지 않으니(`story_walk.gd` `door_declines` 283~296 — 첫 흐린 카드가 평범하지 않을 때만 돌려보냄) 앞 셋이 always와 같다. T634 ③이 두 갈래의 앞 셋을 짝 쪽 조건까지 세어 같은 종류 0을 단언한다.
- 사연 · 한마디 · 낌새는 아래 "글" 절.

### D3 — 다음 방문 둘: 편을 못 얻은 쪽이 다른 얼굴로 (5511)

- 꼴: 047 756의 엇갈림 — 고르지 않은 사람이 원망 없이 와서 다른 일을 맡긴다. 여기서는 그 일이 **상대편의 방식을 배운 얼굴**이다(입체 — 노트 2169의 넷 가운데 "바뀜"):
  - `straw_stall`(풀비오 편을 든 손): 젬마가 "그 악사 말이 맞았어요, 사람들은 본 걸 믿어요"라며 장터에 노점을 냈고, 검사관 코르넬리아가 그 밀짚에 봉인을 붙였다 — 장터 사람들 앞에서 박수를 받고 끝내 달라. `FlourishCondition` — `claps_needed 2 · per_kind 1 · short_penalty 25 · recipe {"cover": 1, "habit": 1} · clap_part -1 · labels {"habit": "빗금 받아냄"}`(08의 송곳 가림 빈 줄 · 빗금 받아냄 — 그 판만의 재주 둘, 공통 0 → T551 ② 지남). 자세 7 · 3, `base_reward 35 · tip_max 20 · {accept 0, success 2, fail -1} · haggle_min_stars 4`. `requires_flags ["fulvio.side_taken"]` · `excluded_flags ["gemma.stall_taken"]` · `sets_flags ["gemma.stall_taken"]`(047 `after_*` 꼴).
  - `busker_ballad`(젬마 편을 든 손): 풀비오가 "그 뒤로 남의 가게 노래는 접고 의뢰소 노래만 지어요"(젬마의 방식을 배운 얼굴) — 노래 속 멋쟁이가 자기라며 로렌초가 결투장을 냈다 — 노래 끝 소절대로 멋쟁이 칼을 두 번 떨어뜨리되 피는 없이(v2 — D1 끝 bullet). `DisarmCondition` — `disarms_needed 2 · min_margin 0.5 · hit_penalty 40 · graze_penalty 0 · short_penalty 10 · short_penalty_max 25 · partial_scores (0, 30)`(`variants/straw_credit.tres` 10~18행 값 그대로 — T530 ①의 감점 칸), 덧조건 0. 자세 기본, `base_reward 35 · tip_max 25 · {accept 0, success 2, fail -1, win 1} · haggle_min_stars 1`. `requires_flags ["gemma.side_taken"]` · `excluded_flags ["fulvio.ballad_taken"]` · `sets_flags ["fulvio.ballad_taken"]`.
- **결과를 말하지 않음**: 플래그는 맡음으로만 선다(752). 두 글은 "지난번엔 ○○ 편이셨죠"(편)만 말하고, 노래가 멎었는지 · 이겼는지는 말하지 않는다 — 노점은 젬마가 스스로 낸 것, "남의 가게 노래는 접음"은 풀비오가 스스로 정한 것이라 판의 결과와 상관없이 참이다. 그래서 16일차 짝의 정산 줄도 노래가 멎는지를 결과에 묶지 않는다(v2 — `pair_straw` 해냄 · 못 함 줄, "글" 절).
- **둘 다 돌려보낸 손**: 플래그 0 → 19일차에 둘 다 걸러지고 짝 이야기는 닫힌다(`decline_returns 0`). "거절하면 끝"(메모리 — 이야기 손님).
- 이야기 셋(`data/tales/` — `pair_hatter.tres` 꼴): `pair_busker`(from_day 16) · `straw_stall`(19) · `busker_ballad`(19), `until_day 0` · `decline_returns 0` · 장 · 연계 칸 빔. 짝 `pair_straw`는 이야기가 없다(`pair_baker` 꼴).

### D4 — 날 자리 · 앞 셋의 규칙 (5512)

**16일차**(`data/days/day_16.tres`): `mh lo da uh tb` → **`pair_busker lo da uh mh tb`**(v2 — D2: `uh` · `mh` 자리를 v1과 맞바꿈).
- always 앞 셋 `pair_busker`(편 · 05, 짝 04) · `lo`(부스02) · `da`(부07 P): 평범 하나(`da`) · 브루노 하나 · 같은 열쇠 0(`PAIR` · `TARGET_PART:false:0`(스침도) · `TARGET_PART:true:0`) · 상대 넷(05 · 04 · 02 · 07)이 모두 다름 · 의뢰인 풀비오(+젬마) · 오르솔라 · 에밀리오.
- door(v2 다시 셈): 셋째 `da`(평범한 단골)에서 첫 흐린 카드가 넷째 `uh`(`usurer_hand` — 평범한 단골, R13i D5 2의 목록)라 `door_declines`(`story_walk.gd` 283~296)가 거짓 → `da`를 돌려보내지 않고 **앞 셋이 always와 같다**(`pair_busker · lo · da`). R13i D5 2의 door 조건 "넷째가 평범하거나"를 지킨다. 받아 주기 `mh`는 두 갈래 모두 앞 셋 밖(다섯째) — 짝 쪽 `pair_straw`(받아 주기)까지 세어도 앞 셋에 같은 종류 0(차례 · 받아 주기(짝) · 지정 부위 스침도 · 지정 부위 유효타만). 손셈 — 실측(`walkday3d` · T634 ③)이 참값.
- 2b(같은 틀 이웃 — 거른 줄, v2 다시 셈): 차례 · 부스(다리 5) · 부(몸통 2 — `da`) · 부(손 4 — `uh`) · 받아 주기 · 져 주기 — 지정 부위 셋이 이웃하나 부위가 모두 달라 같은 틀 0(`regulars_tests._class_key`는 부위까지). 편을 든 뒤(`pair_busker` 빠짐) `lo da uh mh tb`도 같음. 3(의뢰인): 풀비오(+젬마) · 오르솔라 · 에밀리오 · 비토리오 · 클라라 · 가스파로 — 하나씩. 4(첫 피 이웃): 첫 피 판 0.
- **T623 ⑤ 예외 한 줄**: 새 머리 날의 "이야기 판 0"에서 16일차의 `pair_busker` 하나를 뺀다(상수 `R13J_PAIR_DAY := {16: "pair_busker"}` · 주석 "R13j 짝 손님 — 5512"). 까닭: 15~30일에 다른 이야기 머리가 없는 날은 16 · 20 · 28뿐이고(20일차는 2장 열쇠가 앞에 선다), 짝 손님은 그날의 주인공이어야 판 R18 ④가 묻는 고름이 선다. 다른 길(17 · 19일차 둘째 자리 — T623 그대로)은 그날 이야기 둘이 되어 짝이 묻힌다. 되돌리기 쉽다(상수 하나).
- 바닥 길(T627): 16일차 5 → 6(짝 이야기는 요구 플래그가 없어 셈 안).

**19일차**(`data/days/day_19.tres`): `draper_silk lo fbu bh fc fc2` → **`draper_silk straw_stall busker_ballad lo fbu bh fc fc2`**(8일차 `spice_armband return_hatter return_baker` 꼴 — 한 갈래에 하나만 남음).
- `fulvio.side_taken`(always): 앞 셋 `draper_silk`(부06+금) · `straw_stall`(관08) · `lo`(부스02), `fbu`는 넷째. 평범 0 · 브루노 하나 · 같은 열쇠 0 · 상대 06 · 08 · 02. door는 앞 셋에 평범한 단골이 없어 always와 같다.
- `gemma.side_taken`: `draper_silk` · `busker_ballad`(해03) · `lo`. 상대 06 · 03 · 02(`fbu`의 03은 넷째 — 본 조건이 첫 피라 `busker_ballad`와 쌍둥이 아님, v2).
- 플래그 없음(둘 다 돌려보냄): 지금과 같음(`draper_silk · lo · fbu`).
- 쌍둥이 0(v2 — D1): 네 갈래 모두 거른 목록 전체(넷째 뒤 포함)에서 새 판과 (첫 조건 클래스 · 상대)가 같은 판 0 — 무장 해제는 19일차에 `busker_ballad` 하나, 관중 앞에서는 `straw_stall` 하나. T634 ①이 단언.
- 2b · 4: 셋째 · 넷째 이웃 `lo`(부스 다리) – `fbu`(첫 피) 그대로, 새 판 둘(관중 앞에서 · 무장 해제)은 첫 피가 아니라 4는 그대로. 같은 틀 이웃 — `draper_silk`(부) – 새 판 – `lo`(부스) – `fbu` – `bh`(끌어내기) – `fc` 묶음, 같은 틀 0. 3: 의뢰인 에밀리오 · 젬마 · 풀비오 · 오르솔라 · 비토리오 · 가스파로 · 클라라 — 하나씩.
- 바닥 길(T627): 새 둘은 요구 플래그가 있어 셈 밖 — 4 그대로.

`data/day_schedule.tres`: `tales`에 셋(ext_resource 셋 + 배열 끝), `days`는 0줄(16 · 19째 칸은 이미 `day_16` · `day_19`).

### D5 — 1~30일 몫: `floor_pair` 둘 · 관중 앞에서 셋째 · 무장 해제는 그대로 (5513)

- `tests/story_walk.gd` `RELAY_FLOORS`의 `["pair", 1]` → **`["pair", 2]`**(1-30만 실패 — 6 · 16일차, always · door 둘 다 짝을 맞붙음). 래칫: 짝 판이 1~30일에서 빠지면 실패한다.
- 관중 앞에서: always가 목록 쪽 편을 들어 19일차에 `straw_stall`을 만나 **9 · 19 · 21일차 = 3날**(R13i2의 30일 몫 "각 셋"에 닿음). 30일 몫을 실패 문으로 올리는 것은 이 계획이 하지 않는다(BACKLOG R13i-1 — 무장 해제가 아직 1이라 둘을 같이 올리는 것이 R13k · 뼈대의 몫). `walkrelay,*,1-30,info_flourish` 3을 보고서에.
- **무장 해제를 못 메운 까닭**(v2 고침): ① 걷기는 목록 쪽 편만 센다(always · door 둘 다 풀비오 편 → 19일차 `straw_stall`) — v2에서 무장 해제를 젬마 편 갈래의 `busker_ballad`에 두었으나(D1 끝 bullet — 쌍둥이 · 게으른 손 만점을 피한 까닭) 그 갈래는 걷기가 지나지 않아 `info_disarm`은 1 그대로다(셋에 못 닿음) ② 목록 쪽 판(`pair_busker`)이나 걷기가 만나는 `straw_stall`에 무장 해제를 주면 젬마에게는 3일차 `straw_credit`(무장 해제 × 06)의 되풀이, 풀비오의 목록 쪽 판은 짝의 고름(차례 대 받아 주기)이 먼저다. 남은 몫은 BACKLOG R13i-1에 "무장 해제 1날(R13j 뒤 그대로 — 젬마 편 갈래의 `busker_ballad`는 걷기 셈 밖)".

### D6 — 지킴 시험 T634 · T635와 표 (5514)

- **T634**(`tests/pair_tests.gd` 끝 — "R13j 짝 판 넷의 데이터와 자리"): ① 네 판의 칸 — 목록 쪽 `partner == pair_straw` · 짝의 `partner` · 거름 칸 빔 · 네 판의 상대 05 · 04 · 08 · 03 · 첫 조건 클래스 차례 · 받아 주기 · 관중 앞에서 · 무장 해제(네 판 모두 덧조건 0) · **쌍둥이 0**(v2 — D1: 새 판 넷 각각의 (첫 조건 클래스 — `Twin.kind_name` · 상대 경로)가 그 판이 서는 날(16 — 짝 `pair_straw`는 16일차에 넣어 셈 · 19)을 ③의 네 플래그로 거른 목록 **전체**(넷째 뒤 포함)의 다른 판과 같지 않음 — 기존 판끼리의 쌍(`fc` · `fc2` 등)은 셈 밖) · 두 편의 `base_reward` · `tip_max` · `reputation_effect`가 서로 다름 · 그림 `fulvio.png` · `gemma.png` · `gemma.png` · `fulvio.png` · 플래그 칸이 D2 · D3 그대로 · 낌새가 목록 쪽 · 다음 방문 둘에 있고 짝에 없음 · 사연 문단 둘 · 280자 안 ② 자리 — `day_16` 첫째가 `pair_busker`, `day_19`의 1 · 2번째가 `straw_stall` · `busker_ballad`, 이야기 셋의 `from_day` 16 · 19 · 19, 1~30일의 다른 날 목록에 네 판 0 · `pair_straw`는 어느 날 목록에도 0 ③ 거름 — 플래그 없음 / `fulvio.side_taken` / `gemma.side_taken` / 둘 다(+ 제 `*_taken`)로 `day_16` · `day_19`를 거르면 D4의 줄(16일차는 편을 든 뒤 `pair_busker`가 빠짐) · **앞 셋의 종류**(v2 — D2): 16일차를 플래그 없음으로 거른 줄(짝이 서는 갈래)에서 always 앞 셋(첫 셋)과 door 앞 셋(첫 셋 가운데 `Walk.door_declines(c, 거른 줄, 3, 일정)`이 참인 첫 판을 빼고 넷째를 넣은 셋 — `Walk` = `story_walk.gd`, 일정 = `load(day_schedule)`)이 둘 다 `pair_busker · legs_only · draper_apron`이고(넷째 `usurer_hand`가 평범해 door가 안 돌려보냄), 두 앞 셋 각각 `Twin.kind_name`을 짝이 있는 판은 짝의 조건까지 넣어 세었을 때 같은 종류 0(차례 · 받아 주기 · 지정 부위 둘은 `kind_name`의 갈래대로) ④ 손님 수 — 그 네 플래그 × 별 1~5에서 `ReputationRules.guest_count` ≥ 3(T151 ② 꼴, 690~707행) ⑤ 반증 — 짝의 사본에 `partner`를 넣은 가짜가 ①에 걸림 · `day_16` 목록 사본에서 `uh` · `mh`를 맞바꾼 줄(v1의 차례 — door가 `da`를 돌려보내 `mh`가 앞 셋에 듦)이 ③의 앞 셋 종류에 걸림 · `busker_ballad`의 사본에 첫 피 조건을 넣은 가짜가 ①의 쌍둥이 0에 걸림(③의 앞 셋 종류와 ①의 쌍둥이 셈은 목록 · 판을 받는 도우미로 두어 본 줄과 반증이 같이 부른다).
- **T635**(같은 파일 — "R13j 짝 판의 지킴: 편 바꾸기 · 흥정 · 짝 쪽 맡기 · 둘 다 돌려보내기"): 두 길로 나눈다(v2 — T1: `_day_of`(107~111행)는 일정이 null이라 `_current_tale()`(`day_state.gd` 348~351)이 이야기를 못 찾아 돌려보내도 닫힘이 안 적히고, 실제 일정을 실은 `_real_day()`(484행)는 16일차 아침에 못 끝낸 이야기(`pair_hatter` 등)가 끼워져 ①이 흔들린다).
  - **길 ㄱ — 카운터**(`_day_of(load(day_16).commissions, 16, true)` · `_take` · `_to_closing` 도우미 — 107~140행, 일정 없음): ① 처음엔 `pair_busker`가 말하고 `pair_straw`가 뒤 ② `switch_side()` 뒤 `current_commission() == pair_straw` ③ (새 하루에서) 흥정을 부르면(T149의 흥정 단언 꼴 — 별 · `roll` 고정 그대로) `can_switch_side()` 거짓 ④ (새 하루에서) 짝 쪽으로 바꿔 맡아 정산 → `flags`에 `gemma.side_taken`만(`fulvio.side_taken` 없음), **다음 방문**은 `(load(day_19) as DayData).for_flags(day.flags).commissions`에 `busker_ballad`가 있고 `straw_stall` 없음 ⑤ (새 하루에서) 둘 다 돌려보내기(`decline()` 한 번 — 한 자리 한 칸) → `flags`에 `*.side_taken` 0, `day_19.for_flags(day.flags)`에 둘 다 없음.
  - **길 ㄴ — 닫힘**(일정의 이야기, `DayState` 없음): ⑥ `TaleLine.find(load(day_schedule).tales, pair_busker)`가 id `pair_busker`의 이야기(`decline_returns 0`)이고 `pair_straw`로는 null(짝은 이야기가 없음) ⑦ 그 이야기로 `TaleLine.on_decline(PackedStringArray(), tale, 16, 1)` → `TaleLine.is_closed(flags, &"pair_busker")` 참 — 실제 하루의 `decline()`이 부르는 같은 함수(`day_state.gd` 740~742)라 ⑤ + ⑥ + ⑦이 "둘 다 돌려보내면 닫힘"을 덮는다.
  - 기존 T149(꾸민 짝)와 겹치는 단언은 실제 데이터로 한 번씩만.
- 표(작업 6): `PAIRED` · `CROSSOVER` · `PORTRAITS` · `ASSIGNED` · `R09I_RECIPES` · `ROW_COUNT` · 의뢰 트리 수 · 상대별 목록 · `MIX_PINS` — 칸마다 작업 목록에.

### D7 — 플래그 이름 · 인물 노트 (5515)

- 플래그는 R13g의 기억 꼴 `<인물 id>.<판 낱말>_taken`: `fulvio.side_taken` · `gemma.side_taken`(편) · `gemma.stall_taken` · `fulvio.ballad_taken`(다음 방문 — 제 판이 다시 서지 않게). 머리가 인물 id라 T198 ⑪의 셈 밖(R13g 321행). 새 플래그는 노트의 궤적 줄에 백틱으로 같이 적는다(T425).
- 노트(`docs/story/characters.md`): gemma · fulvio의 S0 · S1 · 나오는 판, agostino · serafina · cornelia · lorenzo의 나오는 판(상대로)과 S0 한 구절 — 작업 5의 글. 갈래는 `guest` 그대로(판 셋이 되지만 한쪽 다음 방문은 갈래마다 하나 — 문턱 칸을 바꾸지 않음).

## 글 (초안 — 작업 0 ⑤가 도구로 다시 셈)

계획이 손으로 센 수(띄어쓰기 · 부호 포함)를 괄호에. 문단 ≤ 110 · 사연 ≤ 280 · 정산 줄 ≤ 56 · 흥정 ≤ 44 · 낌새 8~20. 숫자 · 큰따옴표 · "어제" · "치료비" 0. 넘치면 메인이 뜻과 아래 "낱말" 줄을 지키며 줄여 지시문에 넘긴다.

### `pair_busker` — 풀비오("~죠 · ~거든요", "자,")

- 첫 문단(103): "밀짚 아가씨 떼인 외상을 노래로 불러 줬거든요. 그런데 같이 온 아가씨가 노래를 멈추래요. 편을 못 얻으면 아가씨 쪽엔 아고스티노 사범이 선대요. 그 영감은 막기만 하면 꾸짖듯 찌르죠."
- 둘째 문단(92): "자, 노래 세 소절처럼 해 주세요. 먼저 소매, 그다음 다리를 스치고, 끝 소절은 몸통에 한 칼이죠. 차례가 틀리면 노래도 틀려요. 몸통은 무너뜨린 뒤에야 닿아요."
- 낱말: 귀띔 "꾸짖"(첫 문단 넷째 문장) · 차례 "소매" · "다리를" · "몸통" · "먼저" · "그다음"(둘째 문단 — "꾸짖" 없음). 상대방이 곁에 섬 "같이 온 아가씨"(761).
- 한마디: 해냄 "세 소절이 차례 그대로였다죠. 노래는 오늘 밤에도 광장에 울릴 거예요." · 부분 "몸통엔 닿았는데 차례가 엉켰대요. 노래가 반쯤 틀렸으니 그만큼 덜게요." · 못 함 "끝 소절이 안 들어갔다니 노래를 접어야겠네요. 값은 못 드려요." · 거절(둘 다 돌려보냄) "둘 다 돌려보내요? 그럼 류트로 사범님 칼을 받아야겠네요." · 흥정 받음 "좋아요, 그 값에 하죠. 대신 차례는 꼭 지켜요." · 흥정 거절 "모자 돌린 돈이라 그건 과해요. 처음 값으로 하죠."
- 낌새(17): "류트 사내와 밀짚 처녀가 다툰다".

### `pair_straw` — 젬마("~어요 · ~네요", 셈을 수로)

- 첫 문단(95): "고마운 뜻인 건 알아요. 그런데 노래 뒤로 장터에서 제 밀짚을 외상 밀짚이라 불러요. 제 편이시면 저 사람은 건너편 세라피나를 산대요. 그 여자는 물러서면 파고든대요."
- 둘째 문단(92): "석 달을 참았으니 칼도 참아 주세요. 그 칼을 여섯 번 받아 낸 다음에 이겨 주세요. 다 받기 전엔 칼을 대지 마세요. 모자 가게가 망하면 제 밀짚 살 데도 없어요."
- 낱말: 귀띔 "물러"(첫 문단 넷째 문장만 — 둘째 문단에 "물러" 0) · 받아 주기 "받아" · "여섯 번" · `NO_FIRST_HIT` "칼을 대지" · 곁에 선 사람 "저 사람".
- 한마디(v2 — 노래가 멎는지를 결과에 묶지 않음, D3 "결과를 말하지 않음"): 해냄 "여섯 번을 다 받고 이기셨다네요. 장터에 얼굴 들고 나가겠어요." · 부분 "이기긴 했는데 다 받기 전에 칼을 댔다더라고요. 그만큼 덜게요." · 못 함 "끝내 못 이기셨다니 장터 나가기가 무섭네요. 보수는 어려워요." · 거절 "둘 다 돌려보내요? 그럼 사범님께 맡기는 수밖에요." · 흥정 받음 "그 값에 해요. 대신 먼저 치시면 안 돼요." · 흥정 거절 "밀짚 값으론 그건 어려워요. 처음 값으로 해요. 덤도 줄일게요."
- 낌새 없음(짝 — R13h D5).

### `straw_stall` — 젬마가 다시

- 첫 문단(98): "지난번엔 그 악사 편이셨죠. 그 말이 맞았거든요, 사람들은 본 걸 믿어요. 장터에 낸 제 노점을 검사관 코르넬리아가 봉인했어요. 그 여자는 제복을 세 번 스치면 빗금을 그어요."
- 둘째 문단(105): "장터 사람들을 구경꾼으로 모을게요. 송곳이 가린 줄 말고 빈 줄을 치면 박수가 나요. 제복을 스친 뒤 그 칼을 받아내도 박수예요. 저마다 한 번까지, 박수를 두 번 받은 다음 끝내 주세요."
- 낱말: 귀띔 "빗금"(첫 문단만) · T551 ④ "구경" · "박수" · "박수를 두 번" · "빈 줄"(cover) · "받아내"(habit) · 상한이 모두 1이라 "한 번까지" · "머리" · "뛰어들" 0 · T572 "박수" · "두 번".
- 한마디(해냄 줄은 박수 수를 말하지 않음 — R09g, 75점도 해냄): 해냄 "장터가 박수로 떠들썩했대요. 봉인은 떼어졌고 밀짚이 다 팔렸어요." · 부분(박수 없이 이김) "이기긴 했는데 박수가 없었대요. 손님이 반만 왔으니 그만큼 덜게요." · 못 함 "끝을 못 봤다니 봉인은 그대로네요. 보수는 어려워요." · 거절 "알겠어요. 밀짚은 성 밖에서 팔아 볼게요." · 흥정 받음 "그 값에 해요. 대신 박수는 꼭 받아 주세요." · 흥정 거절 "노점 값도 못 건졌어요. 처음 값으로 해요. 덤도 줄일게요."
- 낌새(17): "밀짚 다발에 붙은 봉인을 만진다".

### `busker_ballad` — 풀비오가 다시(v2 — 무장 해제 둘)

- 첫 문단(108): "지난번엔 밀짚 아가씨 편이셨죠. 그 뒤로 남의 가게 노래는 접고 의뢰소 노래만 지어요. 그런데 로렌초가 노래 속 멋쟁이가 자기라며 결투장을 냈죠. 그 사람은 칼이 세 번 스치면 성나 뛰어들어요." — 둘째 문장은 풀비오가 스스로 정한 일이라 16일차 판의 결과와 상관없이 참(권고 ①).
- 둘째 문단(90): "자, 노래 끝 소절은 멋쟁이 칼이 두 번 떨어지는 대목이죠. 칼을 받아넘긴 바로 뒤에 칼 든 손을 쳐서 떨어뜨려 주세요. 피는 안 돼요, 노래가 상스러워지거든요."
- 낱말: 귀띔 "스치"(첫 문단만 — 둘째 문단에 "스치" 0, 03은 `NO_COMMON_HINT`라 "크게 휘두" 0) · 무장 해제(T572 141~145) "떨어뜨" · "두 번" · "받아넘" · "피는"(모두 둘째 문단 — 귀띔 문장을 빼고 찾음). 첫 문단 "뛰어들어요"는 03의 장기 낱말 "뛰어드는 찌르기"가 아니라 R12b의 거짓 통과와 무관.
- 한마디: 해냄 "칼이 두 번 떨어졌다죠. 새 노래 끝 소절이 섰어요. 그 멋쟁이도 따라 부르더래요." · 부분 "칼은 떨궜는데 한 번뿐이었거나 피를 봤대요. 노래가 반쯤 틀렸으니 그만큼 덜게요." · 못 함 "칼이 그대로였다니, 그 멋쟁이가 제 노래를 고쳐 부르겠네요. 값은 못 드려요." · 거절 "그래요? 그럼 노래 끝을 바꿔 불러야겠네요." · 흥정 받음 "좋아요, 그 값에 하죠. 대신 피는 안 돼요." · 흥정 거절 "류트 줄값도 빠듯해요. 처음 값으로 하죠. 덤은 줄일게요."
- 낌새(14): "새 노래 가사를 중얼거린다".

## 걸리는 시험 (코드 · 데이터를 읽어 셈)

| 시험 | 보는 것 | 이 계획의 기대 | 닫는 법 |
|---|---|---|---|
| T623 ⑤(relay_days) | 새 머리 날에 이야기 판 0 | 16일차 `pair_busker` 하나만 예외(D4) | 손셈 |
| T627(relay_days) | 바닥 길 넷 | 16일차 6 · 19일차 4 · 다른 날 그대로 | 실측(INFO 줄) — 줄면 멈춤 |
| T151(pair) | 모자 가게 넷 · 짝은 한쪽에만 · 1~5일차에 짝 없음 | 그대로(새 짝도 한쪽에만, 16일차) | 실측 |
| T148~T150 · T152(pair) | 꾸민 짝 · 모자 가게 판 | 그대로 | 실측 |
| T404(chain) · `PAIRED` | 조합 열쇠 둘까지 | 차례 × 05 · 받아 주기 × 04 · 관중 앞에서 × 08 · 무장 해제 × 03(기존 `town_gown_2` 하나 — 손셈, `PAIRED` 한 줄) — 작업 0 ⑦이 셈. 둘이면 `PAIRED` 한 줄, 셋이면 멈춤 | 손셈 |
| T582(twin_alarm — `LAZY_A_PERFECT` · `LAZY_B_PERFECT` 16~37행) | 게으른 손 대본 A(팔 스침 → 칼 든 손 유효타) · B(몸통 스침 → 몸통 유효타)로 만점인 판의 목록(래칫) | **네 판 모두 들지 않음 — 두 목록 0줄**(v2 — T2, 손셈: 대본은 `twin_scripts.gd` 73~94 · 98~108). `pair_busker` 차례 소매 → 다리 → 몸통 — A는 팔만 · B는 몸통만 스쳐 다리 단계가 없음. `pair_straw` 받아 주기 여섯 — 첫 스침이 막힘 하나 뒤라 일찍 댐 −55(값이 같은 `milliner_hold`도 목록 밖). `straw_stall` 박수 둘 — 대본에 박수 0 → 짧음 감점. `busker_ballad` 무장 해제 둘 — 대본에 받아넘김 0(무장 해제 판 `straw_credit` · `town_gown_2`도 목록 밖). v1의 첫 피 + 종 전이었으면 끝 약 11초 < `bell_sec`라 A · B 둘 다 만점이었다(D1 끝 bullet) | 실측 — 늘면 그 판이 손셈과 다른 까닭을 보고하고 멈춤(목록을 넓히지 않음) |
| T530(disarm — `T530_FILES` 978행) | 짧은 틈 감점을 가진 무장 해제 의뢰의 집합 · 칸 값 | `busker_ballad.tres` 하나 더(`short_penalty 10` · `short_penalty_max 25` · `graze_penalty 0` — D3), 작업 6 ⑥ | 실측 |
| T541 · T542 · T551(flourish) | 관중 앞에서 판의 칸 · 08의 머리 여유 · 위주 규칙 · 모든 단의 재주 · 둘째 문단 · 표 | `R09I_RECIPES`에 `straw_stall` 줄(`"claps": 2`), 08 단 1~6에 `cover` · `habit` | 실측 — ③ · T542가 걸리면 W2 |
| T572(story_words) · T117 · T601 · T562 | 사연만으로 조건 · 길이 · 말풍선 여유 | 위 "글"의 낱말 줄 | 작업 0 ⑤ + 실측 |
| 귀띔(habit_tests) | 첫 문단에 `HINT_WORDS` · 03 · 04는 "크게 휘두" 0 | 위 "글" | 손셈 |
| T621 · T622 ⑨(door_preview) | 1~30일 판의 낌새 · 말풍선 높이 | 셋에 낌새, 짝 0 | 작업 0 ⑤(`FORBIDDEN`) |
| T490(score_script) | 대본 채점 줄 | 넷 × 둘 — `ROW_COUNT` 228 → 236 | 실측 |
| T406 · T588 · T409 ⑥ · T599 ⑥ · T598(week2 · regulars) | 앞 셋 같은 상대 · 의뢰인 · 15일 뒤 상대 모두 다름 · 같은 틀 이웃(모든 플래그 갈래) | D4 | 실측 — 걸리면 그날 안 차례만(R13i D5 7 (가)) |
| T422 · T423 · T424 · T425(character) | 이름 · 노트 꼴 · 판 셈 · 플래그 고아 | 노트 작업 5 · 플래그 넷 백틱 | 실측 |
| T77 · T167 · T198(counter_art · stage6) | 의뢰인 그림 | `PORTRAITS` 넷(그림 0장 새로) | 손셈 |
| T626(twin_alarm) | `relay_lines` 반증 | `["pair", 2]`에 맞춰 반증의 기대만(짝 하루면 FAIL) | 실측 |
| `CROSSOVER`(story_tables)를 읽는 시험 | 되풀이 인물이 선 이야기 | `pair_busker`(05 — 짝의 04도 셈이면 함께) · `busker_ballad`(03) 줄, 실패 글의 열쇠대로 | 실측 |
| 의뢰 트리 수 · 상대별 목록 · 경로 목록 | `sequence_tests` · `disarm_tests` · `flourish_tests` · `hold` 시험의 `== N`(v2 — 시간 창 판 0이라 `timed_tests`는 안 걸림), 03 · 04 · 05 · 08 상대의 판 목록, `client_line_tests` · `day_tests` · `reputation_tests`의 모든 의뢰 목록, `stage_tests` `ASSIGNED` | +4 · 같은 꼴로 줄만 | 실측 — 넓히는 고침이면 멈춤 |
| 걷기 골든 · 이벤트 골든 | 16일차부터 | 다시 씀(까닭: 16 · 19일차 목록) | 확인 ② |

## 작업 0 — 바탕 · 번호 · 실측 (메인, 코드 0줄)

1. **바탕**: `git -C C:\godot\bravi-r02b log -1 --format=%h`가 `9bd2a785`, 가지 `R13j-side-pick`, 나무가 깨끗(이 계획 파일만 새로).
2. **번호**: 세 나무(`C:\godot\bravi-r02b` · `C:\godot\bravi` · `C:\godot\bravi-duel126`)의 `docs` · `tests` · `scripts`를 `\b55(09|1[0-5])\b`와 `\bT63[4-9]\b`로 Grep(한 나무씩). 0이면 결정 **5509~5515** · 시험 **T634 · T635**. 차 있으면 다음 빈 번호로 이 파일과 지시문을 바꾼다(보고서에 한 줄).
3. **이름**: `pair_busker|pair_straw|straw_stall|busker_ballad|side_taken|stall_taken|ballad_taken|r13j` — 세 나무의 `data` · `tests` · `docs/story`에 0줄.
4. **스토리 나무 견줌**(읽기만): `git -C C:\godot\bravi-r02b merge-base R13j-side-pick story-120`(그때의 뼈대 가지 이름이 다르면 그 이름)로 바탕을 얻고 `diff --stat <바탕> story-120 -- data/days/day_16.tres data/days/day_19.tres data/day_schedule.tres docs/story/characters.md tests/story_tables.gd tests/pair_tests.gd tests/relay_days_tests.gd tests/story_walk.gd tests/score_script_tests.gd tests/flourish_tests.gd tests/counter_art_tests.gd tests/ui_shots.gd tests/verify.ps1` — 줄이 있으면 파일마다 한 줄씩 보고서 "합칠 때"에(이 계획은 그대로 간다).
5. **글자 수**: "글" 절의 문단 여덟 · 한마디 스물넷 · 낌새 셋을 PowerShell `("…").Length`로 센다. 넘으면 메인이 줄여 지시문에(낱말 줄은 지킴). `door_preview_tests.gd` T621의 `FORBIDDEN`을 읽어 낌새 셋이 안 걸리는지, 다른 판의 낌새와 같지 않은지(`door_hint =`를 `data`에서 Grep).
6. **단**: `opponent_03.tres`의 `from_day` 줄로 로렌초의 19일차 단을 센다(그 단이 봇 `-Tier`). v2 — 시간 창이 없어 띠 값은 읽지 않는다.
7. **열쇠 셈**(T404): `data/commissions`에서 차례 × `opponent_05` · 받아 주기 × `opponent_04` · 관중 앞에서 × `opponent_08` · 무장 해제 × `opponent_03`(손셈 — `chains/town_gown_2.tres` 하나)의 판 수(`_combo_key` — 본 조건 스크립트 + 부위 + 덧조건 + 상대, `chain_tests.gd` 455~476). 기존 하나면 `PAIRED` 한 줄을 작업 6에, 둘이면 멈추고 planner에게.
8. **차례 단계의 한도**: `sequence_tests.gd`를 `steps.size()`로 Grep — 셋이 막혀 있으면 `pair_busker`를 둘(다리 → 몸통)로 하고 둘째 문단 첫 두 문장을 "자, 노래 두 소절처럼 해 주세요. 먼저 다리를 스치고, 그다음 끝 소절은 몸통에 한 칼이죠."로(보고서에 한 줄).
9. **날에 박힌 이름**: `tests`를 `day_16|day_19|16:|19:`로 Grep해 16 · 19일차 목록이나 그날 앞 셋을 글자로 가진 줄(R13i 6절 표를 옮긴 상수 등)을 찾아 작업 4에 더한다.

## 작업 목록

구현자(Sonnet) 한 번 — 작업 1~7. Godot · 커밋 안 함. 30KB 넘는 파일은 줄 범위만. `scripts/` 0줄. 그 뒤 메인이 verifier에게 "확인" 절의 명령을 하나씩 맡기고, 잰 값이 있으면 작업 8(구현자 한 번 더, 값만).

| # | 대상 | 할 일 | 완료 확인 |
|---|---|---|---|
| 1 | `data/commissions/variants/pair_busker.tres` · `pair_straw.tres` · `straw_stall.tres` · `busker_ballad.tres`(새) | D2 · D3 · "글"의 값. 꼴: `pair_busker` ← `variants/hive_pipe.tres`(차례 칸 — 단계 sub 셋) + `pair_hatter.tres` 9 · 40~42행(짝 ext · `partner` · 플래그 두 칸) + `door_hint`. `pair_straw` ← `variants/milliner_hold.tres`(받아 주기 칸) + `pair_baker.tres` 38행(`sets_flags`만, 낌새 · `partner` · 거름 칸 0). `straw_stall` ← `variants/busker_song.tres`(관중 앞에서 칸 — `recipe` · `claps_needed`) + `chains/dojo_2.tres`의 `labels` 줄 꼴 + 플래그 세 칸. `busker_ballad` ← `variants/straw_credit.tres`(무장 해제 칸 — sub 하나, 10~18행 값 그대로 · 덧조건 0 — v2) + 플래그 세 칸 + `door_hint`. 그림 ext는 `res://assets/art/clients/fulvio.png` · `gemma.png`, `client_name`은 글자 그대로 "거리 악사 풀비오" · "밀짚 장수 젬마". 1행 `load_steps` = ext 수 + sub 수 + 1 | check `import:` · `load:` OK · T541 · T551 · T572 · T621 · T77 PASS |
| 2 | `data/tales/pair_busker.tres` · `straw_stall.tres` · `busker_ballad.tres`(새) · `data/day_schedule.tres` | `data/tales/pair_hatter.tres` 꼴(id · commission · from_day 16 · 19 · 19). 일정 파일은 ext_resource 셋(id `t_pair_busker` 등 — 59행 꼴)과 200행 `tales` 배열 끝에 셋, 1행 `load_steps` +3. `days` 0줄 | `git diff --numstat` 일정 파일 `5 2` 안팎 · T634 ② |
| 3 | `data/days/day_16.tres` · `day_19.tres` | D4의 목록 — ext_resource 줄과 배열만 | T634 ② · ③ |
| 4 | `tests/story_walk.gd` · `tests/relay_days_tests.gd` · `tests/twin_alarm_tests.gd` · `tests/pair_tests.gd` | ① `story_walk.gd` 1264행 `["pair", 1]` → `["pair", 2]`, 1259행 주석 끝에 " · R13j 짝 둘(5513)" ② `relay_days_tests.gd` T623 ⑤(136~147행): 상수 `R13J_PAIR_DAY := {16: "pair_busker"}`(주석 한 줄 — 5512)로 그 날 그 줄기만 "이야기 판" 단언에서 뺌, 반증 하나(그 날에 다른 이야기 판을 넣은 사본이 걸림) — ⑤의 본문을 도우미 `_head_day_errors(day: DayData, n: int, schedule: DaySchedule) -> Array[String]`로 옮겨 본 줄과 반증이 같은 도우미를 부른다(v2 권고 ②) ③ `twin_alarm_tests.gd` T626의 `relay_lines` 반증 가운데 `floor_pair`를 기대하는 줄을 한도 2에 맞춤(짝이 하루뿐인 가짜 → FAIL · 이틀 → OK) — 다른 줄 0 ④ `pair_tests.gd`: 머리 주석(2행)에 "T634 · T635: R13j 짝 판(결정 5509~5515)", `list()`에 두 줄, 끝에 D6의 두 함수(파일의 도우미를 씀 — 새 도우미는 T634의 앞 셋 종류 · 쌍둥이 셈 둘만, preload는 `story_walk.gd` · `twin_scripts.gd`가 없으면 더함. T635는 D6의 길 ㄱ · ㄴ 그대로 — `_real_day()`는 쓰지 않는다) ⑤ 작업 0 ⑨가 찾은 줄 | T623 · T626 · T634 · T635 PASS |
| 5 | `tests/score_script_tests.gd` | `return rows` 앞에 주석 한 줄(`# R13j 짝 판 넷(5510 · 5511)`) + 여덟 줄 — 판마다 "아는 손"(100) · "게으른 손"(100 아님): `pair_busker`(소매 스침 → 다리 스침 → 무너뜨린 뒤 몸통 유효타 → 100 / 몸통부터 → 부분) · `pair_straw`(받아냄 여섯 → 유효타 → 100 / 여섯 전에 스침 → 감점) · `straw_stall`(빈 줄 박수 · 빗금 받아냄 박수 → 유효타 → 100 / 박수 없이 유효타 → 50) · `busker_ballad`(받아넘김 → 칼 든 손 두 번 떨어뜨림 → 100 / 한 번만 떨어뜨리고 끝 → 부분 30, v2). 꼴은 같은 조건의 기존 줄(`hive_pipe` · `milliner_hold` · `busker_song` · `straw_credit` 줄을 Grep). `ROW_COUNT` 228 → 236 | T490 PASS |
| 6 | 표 | ① `tests/story_tables.gd` `PAIRED`(61행 끝)에 작업 0 ⑦의 줄 · `CROSSOVER`에 실패 글이 요구하는 줄(손셈: `pair_busker` `{"who": ["opponent_05.tres"], "decision": 5512}` · `busker_ballad` `{"who": ["opponent_03.tres"], "decision": 5512}`) ② `tests/counter_art_tests.gd` `PORTRAITS`(47행 다음)에 `"pair_busker.tres": "fulvio.png", "pair_straw.tres": "gemma.png", "straw_stall.tres": "gemma.png", "busker_ballad.tres": "fulvio.png",` 한 줄(`NO_PORTRAIT` · `NEW_THREE` 0줄) ③ `tests/flourish_tests.gd` `R09I_RECIPES`(606행 다음)에 `"res://data/commissions/variants/straw_stall.tres": {"recipe": {"cover": 1, "habit": 1}, "part": -1, "labels": {"habit": "빗금 받아냄"}, "claps": 2},`, T551 이름의 판 수 하나 더 ④ `tests/stage_tests.gd` `ASSIGNED` 넷 ⑤ 의뢰 트리 수를 박은 줄(`provoke_tests` · `sequence_tests` · `timed_tests`의 `== N`)과 모든 의뢰 · 상대별 목록(`client_line_tests` · `day_tests` · `reputation_tests` · 03 · 04 · 05 · 08의 상대 시험) — **값을 박은 줄만** 같은 꼴로 ⑥ `tests/disarm_tests.gd` 978행 `T530_FILES`에 `"busker_ballad.tres"`(`edict_anselmo.tres` 앞 — v2), T530 이름에 판 수가 박혀 있으면 하나 더. `tests/twin_alarm_tests.gd` `LAZY_A_PERFECT` · `LAZY_B_PERFECT`는 **0줄**(걸리는 시험 T582 — 네 판 모두 목록 밖) | T404 · T551 · T530 · T582 · T77 · T167 · T198 · `stage_tests` PASS. 다른 표가 실패하면 같은 꼴로 줄을 더하고 표 이름을 보고(넓히는 고침은 멈춤) |
| 7 | `docs/story/characters.md` · `tests/verify.ps1` · `tests/ui_shots.gd` · `tests/impact.psd1` | ① 노트 — 아래 "노트의 줄" ② 봇 걸음 넷(아래 표) — 이름 표 · 인자 표(`r13i2crowd` 뒤, ASCII 주석 `# Plan R13j decisions 5510 5511: side pick.`) · 출력 거름(`r13jstall`은 관중 앞에서 목록, 나머지 셋은 682행 목록) ③ 카운터 장 넷 — `counter-pair-busker`(16일차, 풀비오가 말하고 젬마가 뒤 — `_counter_pair` 꼴) · `counter-pair-busker-other`(편을 바꾼 화면 — `_counter_pair_other` 꼴) · `counter-straw-stall` · `counter-busker-ballad`(19일차, 플래그를 넣은 하루 — `_counter_after_hatter` 꼴), 찍기 목록(125행 둘레)에 등록 ④ `impact.psd1` `commissions` 규칙의 `Ui`에 새 장 이름의 머리, `Tests`에 `pair_tests` · `relay_days_tests` · `flourish_tests`가 없으면 더함 | `tests\check.ps1 -DryRun` 표 검사 OK · T423 · T425 PASS |
| 8 | (조건부 — 구현자 한 번 더, 메인이 값만 넘김) | ① `walkpin` UNDER 칸만 `tests/story_walk.gd` `MIX_PINS` ② 봇 되돌림(W1)의 데이터 한 칸 · 글 한 문장 · T490 줄 기대 ③ 장 눈 판정이 넘침이면 그 문단 · 한마디를 줄임 ④ 확인 ①에서 박힌 표가 실패하면 같은 꼴로 줄만. 다른 줄 0 | 확인 ③ |

### 봇 걸음 (작업 7 ② — `run_duel_stats.ps1`, 모두 `-Opening 3 -Nine -Runs 60`)

| 이름 | 의뢰 | 다른 인자(본) | 볼 것 |
|---|---|---|---|
| `r13jbusker` | `variants/pair_busker.tres` | `-Tier 6` + `oncepipe`(`verify.ps1` 297행) 꼴의 차례 인자 — 마지막 단계가 몸통이라 `-Counter` · `-Finisher` 값은 `run_duel_stats.ps1`의 값 표에서 몸통에 맞는 것(없으면 멈추고 planner에게) | 아는 손 100점 ≥ 30/60 · 평균 30~150초 |
| `r13jstraw` | `variants/pair_straw.tres` | `-Tier 6 -Patient`(`widehold` 278행 꼴) | 같음 |
| `r13jstall` | `variants/straw_stall.tres` | `-Tier 5 -Guard read -Jitter 0.15 -Provoke recipe -Habits`(`r09idojoall` 498행 꼴) | 같음 + `flourish,` 줄의 박수가 판당 ≥ 1 |
| `r13jballad` | `variants/busker_ballad.tres` | `-Tier <작업 0 ⑥> -Guard parry -Jitter 0.15 -Counter disarm -Finisher off`(v2 — `town2` 370행 꼴, 같은 03의 무장 해제) | 같음(출력 거름은 682행 목록 그대로 — 무장 해제 봇 `r13i2straw`와 같은 줄) |

- 새 짝(조건 × 상대) 넷의 문이다. 모르는 손 걸음은 두지 않는다 — 게으른 손이 100에 못 닿는 것은 T490 줄이 본다.

### 노트의 줄 (작업 7 ① — 백틱은 데이터의 경로 · 플래그만, 다른 칸 0줄)

- **gemma**: S0 끝에 "16일차 짝 판 `data/commissions/variants/pair_straw.tres`(풀비오의 짝 — × 세라피나, 받아 주기 여섯)에서 편이 갈린다(`gemma.side_taken` / `fulvio.side_taken`). 풀비오 편을 든 손에는 19일차 `data/commissions/variants/straw_stall.tres`(× 코르넬리아, 관중 앞에서 — 그 악사의 셈을 배워 장터에 노점을 냄, `gemma.stall_taken`)로 온다. 둘 다 돌려보내면 남는 플래그가 없다. 〔판〕" · S1을 "(방향) 노점이 자리를 잡아 베아트리체 말고도 사는 사람이 는다 — 노점이 없는 손에는 처음 연다. 〔노트만 → 3막〕" · 장점이 곧 약점 끝에 "같은 참을성이 `data/commissions/variants/pair_straw.tres`에서 '칼도 참아 주세요'가 된다." · 나오는 판에 두 경로.
- **fulvio**: S0 끝에 "16일차 짝 판 `data/commissions/variants/pair_busker.tres`(목록 쪽 — × 아고스티노, 차례)에서 편이 갈린다(`fulvio.side_taken` / `gemma.side_taken`). 젬마 편을 든 손에는 19일차 `data/commissions/variants/busker_ballad.tres`(× 로렌초, 무장 해제 둘 — 남의 가게 노래를 접고 의뢰소 노래만, 끝 소절은 멋쟁이 칼이 떨어지는 대목, `fulvio.ballad_taken`)로 온다. 둘 다 돌려보내면 남는 플래그가 없다. 〔판〕" · S1을 "(방향) 의뢰소의 판을 지은 노래가 광장에 퍼진다 — 젬마 편을 안 든 손에서는 그 노래를 처음 짓는다. 〔노트만 → 3막〕" · 장점이 곧 약점 끝에 "같은 입이 `data/commissions/variants/pair_busker.tres`에서 편을 들어 준 사람의 장사를 기울게 했다." · 나오는 판에 두 경로.
- **agostino** 나오는 판의 "상대" 줄에 `data/commissions/variants/pair_busker.tres`, S0 끝에 "짝 판에서 밀짚 장수 젬마의 칼로 선다(남의 가게를 이름 대 놀리는 노래를 싫어하는 법도 — 풀비오 편을 든 손의 상대). 〔판〕". **serafina** 나오는 판에 `data/commissions/variants/pair_straw.tres`, S0 끝에 "짝 판에서 건너편이 풀비오에게 내준 칼(외상은 외상이라는 장부의 셈). 〔판〕". **cornelia** 나오는 판의 "상대" 줄에 `data/commissions/variants/straw_stall.tres`. **lorenzo** 나오는 판("꼬리에서 상대로만" 앞)에 `data/commissions/variants/busker_ballad.tres`.

## 확인 (verifier에게 한 명령씩)

이 컴퓨터의 메인은 Godot 확인을 직접 돌리지 않는다 — 걸음마다 verifier(Haiku) 한 번에 **한 명령**으로 맡기고 요약 줄만 받는다. 명령은 모두 `C:\godot\bravi-r02b`에서. 백그라운드로 넘어가면 완료 알림마다 같은 명령을 다시(캐시에서 이어 감). 고침은 모아서 한 번에, 봇과 `-Long`은 한 check로(BACKLOG R13i2-4). 작업 7이 `Full` 목록의 `tests/verify.ps1` · `tests/impact.psd1`을 고치니 ① · ③은 전부 돈다 — `PARTIAL`이 여러 번 나는 것이 정상이라고 지시문에 적는다. 같은 번호 R13의 덧계획이라 `-Full` 인자는 따로 주지 않는다(앞 덧계획의 선례).

**check 명령**: `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-r02b\tests\check.ps1 -Turn rules -Budget 240`

| # | 언제 | verifier에게 | 기대 요약 | 어긋나면 |
|---|---|---|---|---|
| ① | 작업 1~7 뒤 | check 명령 | 표 검사 OK · `import:` · `load:` OK · tests는 **걷기 골든을 견주는 줄만 FAIL**(골든 셋과 T231 · T244 — R13i2 확인 ① 꼴) · 나머지 PASS(T623 · T626 · T627 · T634 · T635 · T148~T152 · T404 · T490 · T530 · T582 · T541 · T542 · T551 · T572 · T621 · T622 · T406 · T588 · T409 · T598 · T599 · T422~T425 · T77 · T167 · T198) · storygold DIFF(16일차부터) · ui는 ③의 허용 장만 DIFF | 다른 FAIL은 "걸리는 시험" 표의 마지막 칸 길. 박힌 표의 실패는 작업 8 ④로 셈. 단언을 넓혀야 할 때만 멈춤 |
| ② | ① 뒤 | 골든 일곱 쓰기 — 메인이 먼저 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-r02b\tests\wait_turn.ps1 -Name rules -MaxWaitSec 0`을 **백그라운드로** 걸어 "TURN"을 받고, verifier에게 이름 `rules`와 R13i 계획 "골든" 절(`docs/plans/R13i-relay-days.md` 286~296행)의 일곱 명령을 차례로 한 번에. 끝나면(실패해도) 메인이 `-Release` | 쓰기 전: 각 골든의 첫 차이가 **16일차 이후**, `story_walk_100`의 `walkday3d` 16 · 19일차 앞 셋이 D4와 같음 | 다르면 쓰지 않고 멈춤 — verifier가 첫 차이 줄을 돌려줌 |
| ③ | ② 뒤 | check 명령에 `-Long -Bots r13jbusker,r13jstraw,r13jstall,r13jballad` | tests 전부 PASS · storygold · storygold100 · storygold500 **same** · `walkpin` OVER 0 · `storygold100.log`의 `walkrelay,always,1-30,*` · `walkrelay,door,1-30,*` 모두 OK(`floor_pair 2` 포함) · `info_flourish` 3 · `INFO T627`의 16:6 · 19:4 · 이벤트 골든 same · 봇 넷이 띠 안(위 표) · ui DIFF는 `counter-*`(15~19일차 둘레 문밖) · `closing-*` · `select-*`(연습 목록에 새 판 넷)뿐, 새 장 넷은 처음 찍힘 | `duel-` · `settle-` · `title-` DIFF면 멈춤. 봇 띠 밖 → W1. `walkpin` UNDER → 작업 8 ① 뒤 ③ 다시 |
| ④ | (작업 8을 했으면) | ③과 같은 명령(골든이 바뀌는 고침이면 ②부터) | ③과 같음 | 두 번째도 어긋나면 멈춤 |

- `walkrelay` · `walkday3d` · `walkpin` 줄은 요약에 안 오른다 — verifier가 요약 끝 `logs:` 폴더의 `storygold100.log`를 그 셋으로 걸러 돌려준다. 메인은 `floor_pair` · `info_flourish` · `info_disarm`과 16 · 19일차 앞 셋을 보고서에.
- 새 장 넷은 메인이 PNG를 읽지 않고 새 하위 에이전트(`sonnet`)에게 경로와 볼 것(말풍선 넘침 · 둘째 문단이 보이는가 · 이름 글 · 그림이 풀비오 · 젬마인가 · 뒤에 선 사람이 말하는 쪽을 가리지 않는가 · `SwitchSide` 글이 "밀짚 장수 젬마의 말을 듣는다" / "거리 악사 풀비오의 말을 듣는다")을 주어 판정 줄만 받는다.
- **커밋**(셋): 계획(검토 통과 뒤 메인) · 코드/데이터 — ③ OK 뒤에만 "R13j: 편 고르기 — 16일차 짝 손님 pair_busker(거리 악사 풀비오 × 아고스티노, 차례) / pair_straw(밀짚 장수 젬마 × 세라피나, 받아 주기 6) · 19일차 다음 방문 straw_stall(젬마 × 코르넬리아, 박수 둘) / busker_ballad(풀비오 × 로렌초, 무장 해제 둘) · floor_pair 2 · T634 · T635 · 표 · 골든 일곱 다시 씀(까닭: 16 · 19일차 목록이 바뀜 — 이 나무의 골든)" · 문서(아래 절).

## 문서 (메인, 코드 0줄)

- `docs/DECISIONS.md` 5509~5515(D1~D7, 잰 값으로 — 봇 넷의 100점 수 · 평균 초, `walkrelay`의 `floor_pair` · `info_flourish`, T627 16 · 19일차, 되돌림을 했으면 그 값).
- `docs/rules/commissions.md`: `partner` 칸 줄(24행)에 "짝 판은 6일차 모자 가게 · 16일차 거리 악사 — 편을 못 얻은 쪽이 다음 방문으로 온다"를 한 구절, `FLOURISH` 줄의 판 목록에 `variants/straw_stall`(박수 둘 · 그 판 재주 둘). `docs/rules/day-and-reputation.md`의 만든 범위에 짝 손님 날이 적혀 있으면 16일차를 더함(없으면 0).
- `docs/BACKLOG.md`: R13i-1에 "관중 앞에서 1~30일 3날(R13j — 19일차 `straw_stall`, always) · 무장 해제 1날 그대로(D5 — 젬마 편 갈래의 `busker_ballad` 무장 해제는 걷기 셈 밖)" 한 구절, R13i2-2에 "R13j가 판 둘씩 더함(짝 · 다음 방문 — 갈래마다 하나)", 새 줄 R13j-1(판 R18 ④의 볼 판과 W4의 물음), 걸린 것이 있으면 그 줄.
- `docs/PROGRESS.md` 끝 · 보고서 `docs/reports/R13j-side-pick.md`(작업 0 ②의 번호 · ④의 스토리 나무 견줌 · ⑥ · ⑦의 값 · 확인의 수) · `docs/HANDOFF.md` 규칙 갈래 문단(다음은 R13k — planner부터, 같은 번호 R13이라 `/clear` 자리 아님) · 스토리 알림 블록에 아래 "스토리 나무에 알릴 것".
- CLAUDE.md 0줄(R13m이 묶어서).

## 위험

- **W1 봇이 띠 밖**(판마다 되돌림 한 번, 그래도면 멈춰 수를 보고): `r13jbusker` → 단계 셋을 둘로(작업 0 ⑧의 글) · `r13jstraw` → `blocks_needed` 6 → 5(둘째 문단 "여섯 번" → "다섯 번") · `r13jstall` → `recipe`에 `"parry": 1`(공통 하나 — 위주 규칙 안, 둘째 문단에 "받아넘기" 한 구절 · T551 표 한 칸) · `r13jballad` → `disarms_needed` 2 → 1(`partial_scores (0)`, 둘째 문단 "두 번" → "한 번", 해냄 줄 "칼이 떨어졌다죠", 부분 줄 "칼은 떨궜는데 피를 봤대요" — v2). 평균이 150초를 넘으면 원칙 1 — 값을 줄이는 쪽으로만.
- **W2 관중 앞에서 × 08이 안 됨**(T551 ③ — 어느 단에 `cover` · `habit` 불가, 또는 T542 머리 여유 미달): `straw_stall`을 대련 세 번(× 08 — `swarm_customs`와 `PAIRED`)으로 바꾸고 둘째 문단을 "피 없이 세 번 넘어뜨리기"로 다시(메인이 글을 지시문에). 관중 앞에서 30일 몫은 2 그대로 — 보고서 · BACKLOG R13i-1.
- **W3 손셈과 실측이 다름**: 시험 · 걷기가 16 · 19일차에서 걸리면 그날 안 차례만 한 번(R13i D5 7 (가) — 16일차는 `lo` · `da` 맞바꿈(v2 — `uh` · `mh`는 움직이지 않는다: `mh`가 넷째로 오면 door가 `da`를 돌려보내 받아 주기가 앞 셋에 든다, D2), 19일차는 새 둘의 자리를 셋째 · 넷째로), 그래도면 멈춤. 다른 날 목록은 손대지 않는다.
- **W4 판 R18 ④의 거름**: ① 젬마 · 풀비오가 제 첫 판과 닮게 읽히나(풀비오 = 노래, 젬마 = 참음) ② 아고스티노가 1~30일에 의뢰인 · 상대로 잦다(16일차 상대 · `master_sweep` 의뢰인 · 도장 연계) ③ 편을 고른 뒤 다음 방문이 "벌" 없이 다른 얼굴로만 오는 것이 심심한가 — R13m이 판 R18 물음에 셋을 적는다(BACKLOG R13j-1).
- **W5 짝을 놓친 손**: 16일차를 손님 없이 그만두면 짝 이야기가 17일차 뒤 둘째 자리로 다시 선다(D5 1b) — 걷기에는 없는 길이라 문에 안 걸린다. 31일 뒤까지 밀리면 뼈대 나무의 자리라 알림에 적는다.

## 스토리 나무에 알릴 것 (메인이 HANDOFF 스토리 알림 블록에)

"R13j가 1~30일에 짝 손님 하나를 더 깔았다 — 16일차 머리 `variants/pair_busker`(거리 악사 풀비오, 짝 `variants/pair_straw` 밀짚 장수 젬마) · 19일차 둘째 · 셋째 `variants/straw_stall` · `variants/busker_ballad`(편에 따라 하나만), 이야기 셋(`data/tales/` — from_day 16 · 19 · 19), 16일차 목록 `pair_busker lo da uh mh tb`(받아 주기 `mh`는 다섯째 — door가 `da`를 안 돌려보내게), `busker_ballad`는 무장 해제 둘(젬마 편 갈래라 걷기 `info_disarm` 셈 밖), 플래그 `fulvio.side_taken` · `gemma.side_taken` · `gemma.stall_taken` · `fulvio.ballad_taken`. 합칠 때: ① 그쪽 가지에 `day_16` · `day_19` · 일정 파일 `tales` 고침이 있으면 이쪽 줄 위에서 ② 표 — `ROW_COUNT` 236 · `PORTRAITS` 넷 · `R09I_RECIPES` `straw_stall` · `PAIRED`(무장 해제 × 03 — `town_gown_2`와 `busker_ballad`) · `T530_FILES` `busker_ballad` · `CROSSOVER` · `ASSIGNED` · 의뢰 트리 수 +4 · 03 · 04 · 05 · 08 상대별 목록은 행 수의 합으로(R08g-2) ③ `characters.md` — gemma · fulvio의 S0 · S1(〔노트만 → 3막〕 방향을 고침) · 장점이 곧 약점, agostino · serafina · cornelia · lorenzo의 나오는 판 ④ 걷기 문 `floor_pair`가 1-30에서 2 — 31일 뒤 창은 INFO, 그쪽이 2막에 짝 판을 깔면 같은 잣대로 올릴 수 있다(5403 — 31일 뒤는 지킴 테스트만 그쪽) ⑤ T623 ⑤에 16일차 예외 상수 `R13J_PAIR_DAY` ⑥ 젬마 · 풀비오가 판 셋(갈래마다 다음 방문 하나) — 그쪽이 S1 · S2를 제 계획 번호로 옮길 수 있다 ⑦ 합친 뒤 걷기 골든 · `run_event_digest.ps1 -Write`를 한 번."

## 다음 덧계획에 넘기는 것

- **R13k**(가산 · 첫 닿음 — planner부터): 무장 해제 1~30일 1날(D5)과 관중 앞에서 3날을 30일 몫 셋의 실패 문으로 올릴지 둘을 같이 본다. 몫 25%. 새 판 넷은 가산 · 첫 닿음 칸 0.
- **R13m**(점검): 판 R18 ④의 볼 판 — 16일차를 두 저장에서 서로 다른 편으로 치르고 19일차의 다음 방문을 본다(15~30일 날 저장 — 로드맵 342행). W4의 물음 셋.
- **뼈대**: 31일 뒤 `walkrelay` `floor_pair` INFO, 짝 판 지킴(T634 · T635의 꼴)을 2막 짝 판에 쓸 수 있다.

## 사용자 결정 필요

없다 — 아래 둘은 묶음 규칙대로 메인이 권고로 대신 고를 수 있다(답에 따라 달라지는 것을 적음).

## 사용자에게 물을 것 (권고 붙임 — 메인이 대신 고를 수 있음)

- **① 편 고르기의 두 사람**: 가(권고) 거리 악사 풀비오 · 밀짚 장수 젬마 — 둘 다 칼을 못 써 "편을 못 얻은 쪽이 칼을 세운다"(아고스티노 · 세라피나), 판 하나씩이던 새 얼굴에 깊이를 준다 / 나: 047처럼 서로가 상대인 두 사람(상대 겸 의뢰인 — 예: 코르넬리아 × 아고스티노) — 사연은 곧으나 아고스티노가 1~30일에 더 잦아지고, 세라피나 · 브루노 · 로렌초는 노트가 막는다(D1). 나면 D1 · D2 · D3 · "글" · 노트 · 봇 표를 다시 쓴다(planner).
- **② 짝의 날**: 가(권고) 16일차 머리(T623 ⑤에 예외 한 줄 — 그날의 주인공) / 나: 17 · 19일차 둘째 자리(T623 그대로 — 그날 이야기 둘, 다음 방문은 21 · 24일차). 나면 D4 · T634 ② · 작업 2~4를 고친다.
