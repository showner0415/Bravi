# 보고서 096c — 되풀이 입체화 ㄷ: 막간 꼬리 `tail_b*` · 일정 밖 판 셋의 문 자리 · 바르톨로 셋째 갈래 (2026-12-09)

계획 `docs/plans/096c-interlude-tail.md` v2, 결정 2557~2567. 가지 `story-096c`(096b 끝 `7b9e225` 위). 커밋: 계획 v2 `b35ab7b` · 작업 0c `4de033f` · C1 `e957732` · C3(이 문서).
검토 2라운드: design 1회 APPROVE(차단 0) · tech 1회차 REVISE(T1 — T189 ③ ㉱가 `tail_` 접두 파일 수 7을 박음) → v2 APPROVE. 최종 APPROVE.

## 1. 한 일

- **막간 꼬리 `tail_b1~7`**(새 `data/days/tail_b1.tres`~`tail_b7.tres`): `tail_K`의 사본에 갈아 끼움만. 날 목록 `data/day_schedule.tres`의 79~518번째 칸(440)이 같은 위상의 `tail_bK`(79일차 = `tail_b2`), ext `tb_1~7` · `load_steps` 177. 1~78칸 · `loop_from` · `tales` · `chapters` · `news` 0 변경.
- **일정 밖 되풀이 판 셋의 문 자리**(2560):
  - `draper_gown`(에밀리오 × 페루초) ← `knot.town_gown`, tail_b1 · b6의 첫날 판 자리
  - `usurer_exam`(비토리오 × 마르치아) ← `knot.masterpiece`, tail_b3 · b7의 로렌초 판 자리
  - `bet_hand`(가스파로 × 우고) ← `knot.relic`, tail_b2 · b5의 굴리엘모 판 자리
  - 문 없는 손은 같은 판 사본(새 `variants/first_blood_pre_gown` · `first_blood_usurer_pre_exam` · `bet_head_pre_hand`)으로 지금과 같은 판을 받는다.
- **바르톨로 셋째 갈래 · 거절 · 못 만난 손**(2561): 새 `variants/throw_match_s1_late.tres`(S0과 같은 판, 사연만 — "이어 베다가 막혀도 한 박을 더 이어요", 180자). tail_b*의 이네스 자리에서 S0을 잇는다.
- **표 · 테스트**(`scripts/` 0줄, 새 테스트 ID 0): `tests/story_tables.gd`(`TAIL_B_FROM` · `DOOR_SLOTS` 셋 · `late_base` · `CROSSOVER` 열하나 · `PAIRED` 2273 지움), `week2_frame_tests.gd`(T409 두 세트 · 어김 하나 · ⑤ `DOOR_SLOTS` 통과, T189 ③ ㉱ 두 접두, `_flag_sets` · `_flags_stand` 문 갈래), `long_frame_tests.gd`(T420), `chain_tests.gd`(T428 꼬리 열넷 · `_t429_days` · T404 접기 · 사본 단언), `stage6_tests.gd`(T198 접기), `character_tests.gd`(T426 `late_base` — 같은 판 · 자리 · 글 상한 · 어김 셋), 명단(`counter_art_tests` · `stage_tests` · `second_opponent_tests` · `third_opponent_tests` · `seventh_opponent_tests`).
- **골든**: `story_walk_100` · `tale_walk_100` · `tale_walk_100_nostory` · `story_walk_500` 다시 씀.
- **문서**: `docs/DECISIONS.md`(계획 096c 절), `docs/story/characters.md`(bartolo · ines · gasparo · emilio · vittorio · ferruccio · marzia · ugo), `docs/story/characters-audit.md`, `docs/rules/day-and-reputation.md`(날 목록), `docs/rules/commissions.md`(문 자리 · `late_base`), `docs/BACKLOG.md`(094-1 · 083-1 · 087-4 닫음, 096-1 → 096c2, 새 096c-1), 로드맵 091, PROGRESS, CLAUDE.md 9장, HANDOFF.

## 2. 확인한 것 / 못 한 것

- **확인 ①**(C1 뒤, 골든 전): `check.ps1 -Steps storygold500` → 기대한 골든 둘 말고 **T406 ④ 하나가 실제 데이터 문제를 잡음** — 85 · 92일차(`tail_b1`)에서 문 선 손의 `usurer_hand`와 `draper_gown`이 같은 틀(손 부위)로 이웃. `tail_b1`에서 `legs_only`를 두 판 사이로 옮겨 풂(3번).
- **V1 걷기**(verifier): RESULT OK 300. 096b 바탕과 다른 줄은 `walkfoe` 1-98 · 1-end 창뿐 — 15-34 · 35-54 · 55-74 창 · `band` · `walkchain` · `walkknot` 다름 0. 늘 해냄 1-98: 12 4 → 9 · 13 4 → 10 · 14 3 → 6 · 01 57 → 52 · 03 41 → 35 · 07 34 → 31(문 선 손에게 세 상대가 더해지고 원본 상대가 그만큼 빠짐 — 설계 그대로).
- **V1 골든**: 넷 모두 처음 다른 날 79, `golden_day_diff -MinDay 79` OK. 바뀐 줄 story_walk_100 37 · tale 둘 60 · 60 · story_walk_500 723. 새 이름은 `draper_gown` · `usurer_exam` · `bet_hand`뿐(story_walk_500에서 120 · 121 · 60줄), 사본 넷은 골든 손(늘 해냄)에 서지 않아 0줄.
- **확인 ②**: `CHECK: OK`(트리 `b4bb121` = C1, 빠른 층 A 40 · B 73 · C 77 · D 82, storygold 42 · 100 · 500 OK, UI 71 SAME — 연습 목록 장도 다름 0).
- **확인 ③**(노트 뒤): 처음 T423 ① FAIL — "나오는 판" 줄에 문 플래그를 백틱으로 써서 경로로 읽힘 → 백틱을 빼고 `CHECK: OK`. `INFO T424`: bartolo 6 · ines 9 · emilio 8 · vittorio 7 · gasparo 10 · ferruccio 6 · marzia 4 · ugo 4(모자람 0).
- **못 한 것**: 손맛(판 S-L-1 — 사용자), 창 확인 없음(새 화면 0). verifier가 걷기의 바뀐 줄을 방향을 거꾸로 적어 보냈다 — 메인이 두 파일을 직접 맞대 바로잡음(위 수가 맞는 쪽).

## 3. 설계 문서와 다르게 한 것

- **`tail_b1`의 차례**: 계획은 `tail_1`의 차례 그대로였으나 T406 ④(같은 틀 이웃) 때문에 `legs_only`를 `usurer_hand`와 첫날 판 자리 사이로 옮겼다. 앞 셋 상대 06 · 02 · 01/12. 문 없는 손의 79일차 뒤 `tail_b1`은 `tail_1`과 판은 같고 차례만 다르다.
- **C1b가 넓힌 것**: `_flags_stand`에도 문 날 검사(안 고치면 T406이 문이 서기 전 날에 문 갈래를 돎), `second_opponent_tests.gd` 상대 기대 표 두 줄(계획 명단 밖).
- **날 목록 넣기**: Edit 대신 PowerShell `ReadAllText`/`WriteAllText`(8KB 넘는 한 줄). diff로 바뀐 줄이 `load_steps` · ext 일곱 · `days` 한 줄뿐임을 확인.

## 4. 사용자가 결정할 것

- 없음(묶음 범위 안, 모두 메인이 대신 고름 · 임시). 판 S-L-1이 열리면 덧물음 ④(바르톨로 8단의 까닭이 첫 만남을 납득시키는가)에 096c-1(셋째 갈래 · 거절 손의 38~78일차 틈)이 걸린다.

## 5. 다음

- **096c2**: 놀라움 이야기 둘(에밀리오 — `chain.fathers_sword.3` 손의 칼띠 감 외상, 오르솔라 — 도장이 다시 열린 뒤 무도회장을 공개 시합 자리로), 79일차 뒤 머리 날 파일 둘(`tail_b*`에서 지음), 대본 채점 줄, 골든. 고를 것: `_gate_errors`가 문을 `knot.*`만 받음 — 에밀리오의 문을 `knot.fathers_sword`로 바꿀지 함수를 넓힐지.
- 그 뒤 096d · 096e(늦은 단), 096e의 문서 커밋 앞에 `-Full`, 그다음 088.
