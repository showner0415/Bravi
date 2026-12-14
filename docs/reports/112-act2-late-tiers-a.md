# 계획 112 — 2막 늦은 단 ㄱ: 바르톨로 9단 · 로렌초 8단 (2026-12-14)

계획 `docs/plans/112-act2-late-tiers-a.md` v1(검토 1회 — design APPROVE · tech APPROVE, 차단 0 · 라운드 1). 가지 `story-112`(`story-111`에서 냄), 작업 폴더 `C:\godot\bravi-096e2`. 결정 2924~2936, 새 번호 테스트 0(다음 빈 테스트 T467 그대로 — T427에 어김 단언 하나). 공용에 안 듦 · push 안 함. **최종 판정: 완료 기준 1~4 · 6 충족, 5(P1)는 "㉠ OK · ㉡㉢ 밖(뷰 — BACKLOG 112-4)".**

## 1. 한 일

- **계획 46b50ef**.
- **C1 4019a44 — 노트 · 데이터 · 표 · 골든(C1a + C1b + 골든 한 커밋)**: `data/opponents/opponent_01.tres`(새 sub_resource 넷 — `t9_keep_l` · `t9_keep_r` · `t9_regrip` · `tier_9`) · `data/opponents/opponent_03.tres`(다섯 — `step_dive_draw_b` · `attack_dive_twice` · `attack_dive_twice_copy` · `attack_dive_h3_v8` · `tier_8`), 의뢰 다섯 `data/commissions/chains/letter_1.tres` · `letter_2.tres`(정산 한마디 셋씩) · `data/commissions/variants/dandy_refusal.tres` · `data/commissions/chains/marketday_1.tres` · `data/commissions/variants/hive_verdict.tres`(첫 문단에 한 문장씩), `docs/story/characters.md`(바르톨로 · 로렌초 S2와 칼과 사연, 베아트리체 → 117, 로산나 → 112b, 콘체타 줄 → 117), 테스트 `tests/story_tables.gd`(`LATE_TIERS` 둘째 줄 둘) · `tests/character_tests.gd`(T427 — `opponent` 칸 · ③ 같은 상대의 다른 늦은 단을 뺌 · 어김 단언 하나) · `tests/week2_frame_tests.gd`(T409 ④ · T196) · `tests/style_tests.gd`(T113 날 표) · `tests/verify.ps1`(`ines1spar*` `-Tier 8` · `wed2*` · `town2*` `-Tier 7`), 골든 `tests/golden/story_walk_500.txt` · `tests/golden/event_digest.txt`.
- **C2(사다리) 없음** — 봇 띠 안.
- **C3 — 문서**: `docs/DECISIONS.md`(2924~2936 + 실행 줄) · `docs/rules/duel.md`(뛰어드는 찌르기 단락 끝 · 단 목록 줄 · 이어 베기 · 뛰어드는 찌르기의 단 사슬) · `docs/story/characters-audit.md`(112 배정 줄 · 콘체타 줄) · `docs/BACKLOG.md`(112-1~5, 111-4에 ㉮의 수, 093-6 · 096e3-1 · 096d2-2 · 102-3 · 103-2) · `docs/HANDOFF_BOARDS.md`(계획 112의 볼 거리) · `docs/plans/097-act2-roadmap.md`(112 · 120 줄) · `docs/PROGRESS.md` · `CLAUDE.md`(9장 한 구절) · `docs/HANDOFF.md`(1행 · 메인 스토리 문단 · 규칙 갈래 알림) · `docs/HANDOFF_HISTORY.md`(111 문단) · 이 보고서.

단 셈의 결과(사다리 안 씀):

| 상대 | 단 · 날 | 새 길 | 길이 | 타격 · 걸음 | 읽을 양 | 판당(뿌리를 고를 때) |
|---|---|---|---|---|---|---|
| 01 바르톨로 | 9단 "놓지 않는 베기" · 106일차(= `letter_1` 105 + 1) | 둘(`t9_keep_l` · `t9_keep_r` — 고쳐 쥐는 긴 박이 둘째 자리) | 3.2초 | 4타 · 1.0 · 0.65 · 0.65 | +28(계획대로) | 다섯 길 가운데 둘 |
| 03 로렌초 | 8단 "두 번 거두기" · 115일차(= `letter_2` 114 + 1) | 둘(`attack_dive_twice` · `_copy` — 거둔 칼이 두 번) | 3.2초 | 3타 · 1.0 · 1.0 | **+24**(계획 +26 — 3번 참고) | 여덟 길 가운데 둘 |

새 포즈 0 · 새 의뢰 0 · 새 걸음 하나(사본) · 막는 법 줄 0 · `scripts/` 0줄.

글자 수(구현자 `length()` 보고 — 대안 문장 안 씀, 옛 구절 인용 0건):

| 글 | 수 | 한도 |
|---|---|---|
| `letter_1` 정산 한마디 해냄 · 부분 · 못 해냄 | 55 · 54 · 53 | 56 |
| `letter_2` 정산 한마디 해냄 · 부분 · 못 해냄 | 54 · 48 · 55 | 56 |
| `dandy_refusal` 사연(첫 문단) | 252(144) | 280 · 문단 둘 |
| `marketday_1` 사연(첫 문단) | 267(165) | 280 · 문단 둘 |
| `hive_verdict` 사연(첫 문단) | 277(198) | 280 · 문단 둘 |

## 2. 확인한 것 · 확인 못 한 것

**확인한 것**

- **확인 ①** `check.ps1 -Turn story-112 -Budget 450 -Long -Bots tierclean,tierwrong,ines1spar,ines1sparwrong,wed2,wed2wrong,town2,town2wrong,town2naive,town2low` → OK(열쇠 k1-09182dd, 고름은 Full — 상대 01 · 03 · `verify.ps1`이 바뀌어서). 테스트 A 105 · B 112 · C 127 · D 94 · S1 5 · S2 4 ALL PASS, smoke · counter · storygold(42) · storygold100 · storylong OK, 상대 찍기 57 · 패턴 154 · UI 185 same, 봇 열 OK. `fail:`은 `storygold500`(골든을 다시 쓰기 전)뿐. 부름 셋 — 첫 부름은 T122 FAIL → 고침(3번 ①) → 둘.
- **V1 걷기**(`run_story_walk.ps1 -Mode act2 -Long`): walkfoe 488 · band 42 · walkchain 96 · walkknot 101줄 — 바탕(V0)과 다름 0.
- **골든 견줌**:

| 견줌 | 결과 |
|---|---|
| `story_walk_500` — `golden_day_diff -MinDay 106` | RESULT OK, 처음 다른 날 115(106~114일차에 바르톨로가 늘 해냄 손의 앞 셋에 서지 않는다) |
| 다른 칸 | 바뀐 줄 114 — 모두 `opponent_01/8 → /9` · `opponent_03/7 → /8` 치환뿐(밖 0) |
| OLD14 셋 · 100일 셋 | 그대로 |
| 이벤트 골든 | 01 · 03 여덟 줄만 다름 → 다시 씀 → `EVENT DIGEST OK 68 skipped 0` |
| `git status -- tests/golden` | 그 둘뿐 |

- **V2 봇**(같은 봇의 앞 단 V0 대 새 단 — 모두 띠 안: 평균 30~180초 · 앞 단 + 15초 이하 · 시간 초과 + 3 이하):

| 단계 | 상대 | 앞 단 | 새 단 | 판당 새 길 |
|---|---|---|---|---|
| tierclean | 01 | 8단 89.6초 · 시간 초과 1 | 9단 93.7초 · 1 | 놓지 않는 베기 1.00 |
| tierclean | 03 | 7단 72.0초 · 0 | 8단 80.2초 · 0 | 두 번 거두기 1.55 |
| tierwrong | 01 | 69.6초 | 69.3초 | 1.10 |
| tierwrong | 03 | 46.7초 | 46.5초 | 1.00 |

  단을 박은 여덟 단계(`ines1spar*` · `wed2*` · `town2*`)는 V0과 글자까지 같다.

- **V2b 한 번 재기**(60판씩, 커밋 없음 · 새 단계 0):

| | 판 | 앞 단 | 새 단 | 띠 |
|---|---|---|---|---|
| ㉮ | `letter_2` | 7단 60.2초 · 100점 25 · 평균 충족도 79.0 · 종 전 55초를 놓친 판(덧조건 감점이 든 판) 32 | 8단 65.3초 · 100점 20 · 75.3 · 36 | 안(20 ≥ 19) |
| ㉯ | `hive_verdict` | 7단 60.2초 · 100점 25 | 8단 65.3초 · 30 | 안 |
| ㉰ | `dandy_refusal` | 8단 64.5초 | 9단 65.5초 | 안(해냄은 안 봄) |
| ㉱ | `marketday_1`(`-Finisher low`) | 8단 64.5초 · 100점 0 | 9단 65.5초 · 0 | 안 — 다만 두 단 다 100점 0(BACKLOG 112-5) |

  ㉮의 종 전 수(32/60 · 36/60)는 BACKLOG 111-4에 붙였다 — 종 값은 안 고침, 113이 `inn_2`와 함께 고른다.

- **P1 패턴 찍기 눈 판정**(`run_pattern_shots.ps1 -Only opponent_01|03 -Tier last|8|7`, 142장, hint overlap 0):

| | 판정 |
|---|---|
| ㉠ 놓지 않는 베기 | OK — 고리 넷 · 상태 글 맞음, 8단과 한눈에 다름(1 · 3번이 같은 자리라 3이 1 안에 겹쳐 흐림) |
| ㉡ 두 번 거두기 | 고리 셋 · 상태 글 맞고 7단(고리 둘)과 수로 갈리나, **같은 칸의 2 · 3번 고리가 거의 포개져 둘로 갈려 읽히기 어렵다** — 밖(뷰) |
| ㉢ 로렌초 장의 큰 1번(뛰어들기) 고리 | 화면 위로 잘리고 HUD · 상태 글을 덮음 — 7단 장도 같음(이 계획 전부터) — 밖(뷰) |

  완료 기준 5의 P1은 **"㉠ OK · ㉡㉢ 밖(뷰 — BACKLOG 112-4)"**이다. 같은 칸 되풀이 고리의 36px 비킴은 지금 뷰 규칙이라 길은 빼지 않았다.

- 겹침(작업 0c): 공용 `main` 611a4cc는 이 가지보다 55커밋 앞(규칙 갈래 R09). `git diff HEAD...main`에서 상대 01 · 03 · 고친 의뢰 다섯 · `character_tests` · `week2_frame_tests` · `style_tests` · 골든은 안 겹침. `tests/story_tables.gd`(4줄) · `tests/verify.ps1`(78줄)은 main에서도 바뀜 — 합칠 때 손볼 수 있다(이 가지에 합치지 않음).
- 수: 의뢰 트리 189 · T490 `ROW_COUNT` 206 · `load_steps` 295 · UI 185 · fast 438(105 + 112 + 127 + 94) 그대로.

**확인 못 한 것**

- 손맛(`docs/HANDOFF_BOARDS.md` "계획 112의 볼 거리" ①~④) — 사용자 몫. playtester 0.
- `-Full`은 돌리지 않았다(2933 — 다음이 같은 번호의 덧계획 112b).
- C3(문서) 뒤의 확인 ③ `check.ps1 -Turn story-112 -Budget 450 -Long` → `CHECK: OK`(열쇠 k1-f6d3b30, 부름 둘 — 첫 부름은 예산에서 `PARTIAL`. 테스트 438 · 통계 9 ALL PASS, 골든 셋 · storylong OK, 찍기 · UI 185 same). 자리 표의 `INFO T424` 네 사람 줄은 요약에 안 떠 채우지 않았다(새 판 0이라 수는 그대로 — 확인 못 한 것).

## 3. 설계 문서와 다르게 구현한 부분과 이유

1. **`step_dive_draw_b`의 `heights`를 `[0, 1, 2]`가 아니라 `[1, 2]`로**(결정 2936 — 둘째 거둔 칼은 상단으로 오지 않는다). 첫 확인에서 T122(고리의 자리)가 떨어졌다 — "로렌초 두 번 거두기 높이 [0, 0, 0]의 3번째: 밀착에서 화면 (640.0, 248.4)이 칸 (1, 1) (기대 (1, 0))". 같은 칸에 고리 셋이 쌓이면 `opponent_view.gd`의 되풀이 비킴(36 × 되풀이)이 상단에서 72가 되어 밀착에서 아래 칸으로 넘는다. `scripts/` 0줄을 지키려 데이터로 풀었다. 그래서 03 8단의 읽을 양은 계획의 +26이 아니라 **+24**다(길이 3.2초 · 3타 · 걸음 1.0 · 1.0은 그대로).
2. **노트 `characters.md`의 콘체타 줄(베아트리체 판 둘레의 좌판)의 "〔노트만 → 112〕"도 "〔노트만 → 117〕"로** — 2932에 없던 줄이다. 베아트리체 판이 117로 가서 함께 옮겼다(자리 표의 콘체타 줄도 같이).
3. **완료 기준 5(P1 ㉠~㉣ OK)를 다 채우지 못했다** — ㉡㉢은 뷰(`opponent_view.gd`)의 일이라 이 계획의 칸(`scripts/` 0줄) 밖이다. 길을 빼지 않고 BACKLOG 112-4 · 볼 거리 ②로 넘겼다.
4. design 비차단 제안(㉠을 돌려보내고 `knot.appeal`도 없는 손을 위해 `first_blood_usurer_s2` 첫 문단에 "요즘 칼을 자주 거둔다더군" 류 한 문장 — 7단부터 참인 말)은 **하지 않았다** — BACKLOG 112-1에 붙였다.
5. BACKLOG 줄 번호: 계획이 이름만 든 112-3은 "112가 넘긴 몫(112b · 117 · 120)"으로 쓰고, 계획에 없던 112-4(뷰) · 112-5(㉱의 봇 손)를 더했다.

## 4. 사용자가 결정해야 할 것(모두 막지 않음 — 권고안으로 갔다)

1. **나눔(2924)**: 112 = 01 · 03, 11 로산나는 112b, 02 · 06 · 07은 120, 베아트리체 S2 판은 117. 되돌리기 쉬움.
2. **둘째 거둔 칼의 높이 `[1, 2]`(2936)**: 상단을 뺀 것을 그대로 둘지, 뷰의 비킴을 고친 뒤 되살릴지(112-4와 함께).
3. **P1의 포개짐을 뷰 BACKLOG로(112-4)**: 두 번 거두기의 같은 칸 2 · 3번 고리가 찍기에서 포개져 보인다. 손으로 보아 읽히지 않으면 뷰 계획을 앞당기거나 길을 뺀다(03 사다리 ① — `attack_dive_twice_copy` 빼기는 몫만 줄일 뿐 포개짐은 그대로다).
4. **design 제안을 미룸(112-1)**: 꼬리 사본 `first_blood_usurer_s2` 첫 문단의 한 문장.
5. `letter_2`의 종 전 55초(7단 32/60 · 8단 36/60이 놓침 — 111-4): 113이 `inn_2`와 함께 고른다.

## 5. 다음 작업 제안

- **112b**(같은 번호의 덧계획 — `/clear` 없이 가지 `story-112`에서, 200k 이상이면 끊는다): 11 로산나 6단(122일차 = `inn_3` 121 + 1), c7 문 자리 겹침(102-3 · 103-2 · 096d2-2), 2막 `clara_mask` 사본, 8장 뒤 소식 둘. 문 후보 `knot.inn` / `story.open.league`. 새 planner가 쓴다.
- **117**(인물을 잇는 판 ㄴ)에 넘김: 베아트리체 S2 판(끝을 보지 않는 판을 광장에 판다 — 콘체타의 좌판 구절과 함께), 112-1의 로렌초 첫 문단 한 문장(115 · 117 · 118 가운데 그가 서는 다음 판).
- **120**(2막 늦은 단 ㄴ)에 넘김: 02 브루노 · 06 베아트리체 · 07 굴리엘모의 2막 단(궤적 판 뒤 — 판이 안 서면 0). 몫이 일곱에서 열.
- **113**(2막 중간 점검)에 넘김: `letter_2` · `inn_2`의 종(111-4), ㉱의 봇 손(112-5), 새 길의 판당 수(112-2).
- 뷰 계획: 같은 칸 되풀이 고리의 비킴 · 뛰어들기 큰 고리의 HUD 가림(112-4).

## 규칙 갈래에 알릴 파일

- `data/opponents/opponent_01.tres` — 2막 늦은 단 `tier_9`(106일차): 새 길 둘 "놓지 않는 베기"(`t9_keep_l` · `t9_keep_r`) · 뿌리 `t9_regrip`. 버릇 · 1단 · 기본 공격 · 판정 칸 0줄. 한 상대에 늦은 단이 둘(`tier_8` 38 · `tier_9` 106) — 01을 고치면 두 단 모두 앞 단과 고유 하나만 다른 꼴(T427 ②)을 지킨다.
- `data/opponents/opponent_03.tres` — 2막 늦은 단 `tier_8`(115일차): 새 길 "두 번 거두기"(`attack_dive_twice` · `_copy`) · 새 걸음 `step_dive_draw_b`(사본 — 높이만 `[1, 2]`, 2936) · 뿌리 `attack_dive_h3_v8`. 버릇 · 판정 칸 0줄. 03을 `-Tier last`로 재는 봇은 새 단이 든다.
- 의뢰: `chains/letter_1.tres` · `chains/letter_2.tres`(정산 한마디 셋씩), `variants/dandy_refusal.tres` · `chains/marketday_1.tres` · `variants/hive_verdict.tres`(첫 문단에 한 문장 — 버릇 귀띔 문장은 그대로).
- 테스트: `tests/story_tables.gd`(`LATE_TIERS` 둘째 줄 꼴) · `tests/character_tests.gd`(T427) · `tests/week2_frame_tests.gd`(T409 ④ · T196) · `tests/style_tests.gd`(날 표) · `tests/verify.ps1`(`ines1spar*` `-Tier 8` · `wed2*` · `town2*` `-Tier 7`). **`story_tables.gd` · `verify.ps1`은 공용 `main`(611a4cc)에서도 바뀌었다.**
- 이벤트 골든의 01 · 03 줄, 골든 `story_walk_500`(OLD14 · 100일은 그대로).
- `docs/rules/duel.md`.
