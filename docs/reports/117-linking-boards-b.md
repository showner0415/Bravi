# 계획 117 — 인물을 잇는 판 ㄴ(창 181-210일차 판 일곱 + 장 끝 사본 셋) (2026-12-16)

계획 `docs/plans/117-linking-boards-b.md` v2(검토 라운드 2 — 1회차 design REVISE D1 · tech REVISE T1 · T2 → v2, 2회차 design APPROVE · tech APPROVE). 가지 `story-117`(작업 폴더 `C:\godot\bravi-096e2`, 바탕 `story-116` ff4034f, 공용에 안 듦 · push 안 함). 계획 v2 139306b · C1 45cc6ca · C2 a901106 · C3 문서(이번). 결정 3058~3067.

## 1. 한 일

- **C1 45cc6ca — 판 · 이야기 · 날 · 일정 · 표**: 새 의뢰 아홉(`data/commissions/variants/`), 이야기 아홉(`data/tales/`), 날 파일 여섯, `data/day_schedule.tres`(`load_steps` 379), T440 ① 한 줄, 테스트 표(`ONE_OFFS` · `GATED_ONE_OFFS` · `ACT_END_TALES` · `PAIRED` · `R08E_FILES` · `R09I_RECIPES` · `ROW_COUNT` · 의뢰 트리 · 카운터 그림 · 무대 · 상대 목록 · T490 열넷).
- **C2 a901106 — 봇 넷 · 걷기 골든**: 봇 `bruno_yard_kept` · `beatrice_show` · `sandro_gauntlet` · `silvio_pepper` 60판씩, `tests/golden/story_walk_500.txt`만 182일차부터 다시 씀. 사다리 · 대체는 돌리지 않음(값 고침 0).
- **C3 — 문서**: `docs/DECISIONS.md`(3058~3067 + 실행 줄) · `docs/rules/commissions.md`(117 줄 · 차례 · 끌어내기 · 관중 앞에서 단락의 진짜 판 · `R08E_FILES` 스물하나 · 장 끝 사본의 from_day 규칙) · `docs/story/characters.md`(노트 다섯 칸 〔판〕 · 의뢰인 · 상대 열넷과 클라라 · 비토리오의 "나오는 판" 줄에 새 경로) · `docs/story/characters-audit.md`(117 줄) · `docs/BACKLOG.md`(103-1 · 113-2 닫음 · 116-2 한 구절 · 117-1 · 117-2 · 117-3 · 117-4 · 117-6 · 117-7 · 117-8) · `docs/plans/097-act2-roadmap.md` 117 줄 · `docs/HANDOFF_BOARDS.md`(판 S-L-6 덧물음 (ㄱ) (ㄴ) (ㄷ)) · `docs/PROGRESS.md` · 이 보고서 · `CLAUDE.md` 9장 ① · `docs/HANDOFF.md` · `docs/HANDOFF_HISTORY.md`.

판 일곱 + 사본 셋:

| 날 | 판 | 의뢰인 × 상대 | 조건 |
|---|---|---|---|
| 182 | `sandro_gauntlet` | 산드로 × 15 자노비 5단 | 받아 주기 여덟 · 먼저 댐 35 |
| 184 | `modesto_playbill` | 모데스토 × 11 로산나 6단 | 칼 든 팔 스침도(그림 없음 `NO_PORTRAIT`) |
| 189 | `bruno_yard_kept` · `_failed` · `_declined` | 브루노 × 17 람베르토 2단 | 끌어내기 두 번 — 9장 `rite` 끝 표시로 첫 문단이 갈림(`from_day` 188 → 189부터 섬) |
| 191 | `raffaele_sluice` | 라파엘레 × 03 로렌초 8단 | 칼 든 손 스침도 + 찌르기 금지 25 |
| 196 | `silvio_pepper` | 실비오 × 01 바르톨로 9단 | 무장 해제 셋(자세 7 · 3) |
| 199 | `lucia_remeasure` | 루치아 × 10 바스티아노 | 차례 칼 든 팔 스침 → 몸통 유효타, 문 `knot.masterpiece` |
| 205 | `beatrice_show` | 베아트리체 × 07 굴리엘모 7단 | 관중 앞에서 — 버릇 · 허리 스침 · 받아넘김, 보수 55 |

`scripts/` 0줄 · 새 상대 0 · 새 이름 0 · 새 테스트 0.

수: tests 496 · 테스트 파일 106 · `ROW_COUNT` 363 · 의뢰 트리 231 · 상대 18 · UI 199 · `load_steps` 379 · `ONE_OFFS` 43 · `GATED_ONE_OFFS` 11 · `ACT_END_TALES` 5줄 · 사본 15 · `PAIRED` 21줄(`INFO T404` 둘인 열쇠 21) · `R08E_FILES` 21 · `R09I_RECIPES` 5 · `R08F_SWAPPED` 16 · `PATH_LEN` 16 · 장 9.

## 2. 확인한 것 · 확인 못 한 것

**확인한 것**

- C1 뒤 `check -Long` tests ALL PASS · UI 94 OK(골든 `story_walk_500`만 DIFF — 182일차부터, 기대). C2 뒤 `check.ps1 -Long` **CHECK: OK k1-49121f4**(tests A 95 · B 92 · C 143 · D 84 ALL PASS · 걷기 골든 넷 OK · UI 94 OK).
- `-Full -Long`: `CHECK: OK` `k1-70814e7`(tests A 108 · B 131 · C 153 · D 95 · 통계 S1 5 · S2 4 ALL PASS, smoke · counter OK, 걷기 골든 넷 OK · storylong OK, 상대 찍기 57 · 패턴 167 OK, UI 199 OK, 6분 40초)
- **걷기(W, V0 → 뒤)**:

| 줄 | 결과 |
|---|---|
| `walkratio2` 181-210 늘 해냄 · 반반 · 반반b · 열쇠 거절 | 2/90 → **9/90(10%)** |
| `walkratio2` 181-210 못 해냄 · 다친 손 | 4/90 → 11/90 · 4/60 → 11/60 |
| `walkratio2` 151-180 · 211-240 | V0 그대로(19/90 · 0/90) |
| `walkgap2` 181-210 | 23 → **5**(못 해냄 · 다친 손 14 → 5) |
| `walkchap` · `walkknot` · `bandact` · `bandend` · 엔딩 줄 · `delayed` · `deferred` | V0과 같음(9장 첫날 164, 못 해냄 · 다친 손 202 — 바뀐 것은 `walksum`의 소지금뿐) |
| `walkfoeweek2` | 최댓값 5 |

- 브루노 사본이 선 날: 늘 해냄 · 반반 · 반반b · 열쇠 거절 189, 못 해냄 · 다친 손 203. `lucia_remeasure`는 손 여섯 모두 199. 늘 해냄 189일차 앞 셋: `dance_shove_s1_done`(05) · `bruno_yard_kept`(17 2단) · `feather_cut`(01) — 02는 같이 안 섬. 바뀔 UI 장 0.
- **골든 날 견줌**: `golddays,story_walk_500.txt,first,182,last,500,keys,329,other,0` · 다른 골든 다름 0 · `RESULT: OK`.
- **봇 넷(60판씩, 값 고침 없음)**:
  - ⓐ `bruno_yard_kept`(17 2단): 모르는 손 평균 53.3초 · 시간 넘김 0 · 100점 **59/60**(띠 "모르는 손 ≤ 20" 밖). 아는 손(`r09gbootwise` 인자)은 시간 넘김 60/60 · 100점 0(3단도 같음).
  - ⓑ `beatrice_show`(07 7단): 재주 손 평균 **26.5초**(띠 하한 30에 모자람) · 100점 50/60 · 0점 10 · 평균 충족도 83.3, `flourish,` 줄이 출력에 안 나와 재주별 판당 박수는 못 읽음. 모르는 손 70.7초 · 100점 0/60 · 부분 60(평균 50).
  - ⓒ `sandro_gauntlet`(15 5단): 참는 손 87.8초 · 시간 넘김 1 · 100점 59/60(띠 안), 안 참는 손 75.6초 · 100점 24/60 · 평균 71.5.
  - ⓓ `silvio_pepper`(01 9단 무장 해제): 읽는 손 26.8초 · 100점 53/60 · 진 판 7(띠 안), 모르는 손 100점 6/60 · 평균 75.3.
- **못 해냄 손의 차례 대 보기**: 202 9장 → 203 `bruno_yard_failed`(람베르토가 상대) → 204 `rite_lamberto`(람베르토가 의뢰인) — `rite_lamberto` 첫 문단(람베르토가 입회인으로 자노비의 도전장을 말함)과 어긋나지 않았다. 글 고침 없음.

**확인 못 한 것**

- 손맛(판 S-L-6 덧물음 (ㄱ) (ㄴ) (ㄷ) — 사용자).
- 카운터 화면에서 새 사연 일곱의 눈 판정(UI 찍기 DIFF 0 — 실제 일정 181~210을 지나는 장 없음).
- 봇 ⓐ의 아는 손 / 읽는 손: 봇 인자가 람베르토의 "어디든 두 번 닿으면" 버릇에 안 맞아 끌어내기의 아는 손 띠(≥ 36)를 못 잼 — 아래 3번 · 4번.

## 3. 설계 문서와 다르게 구현한 부분과 이유

1. **`silvio_pepper`는 대련 세 번이 아니라 무장 해제 셋**(덧조건 없음, 자세 7 · 3 — `silvio_scale` · `sister_sword`의 값). 까닭: 열쇠 대련 × 01은 이미 단위 둘(`redirect_serafina_*` · `throw_match_s1_kept`)이라 셋째가 못 서고(T404 ①), 먼저 고른 대련 + 맞음 금지는 01 × 금지가 이미 셋(T559 ⑥ 미룸 표)이라 못 얹었다. 2회차 검토 뒤의 고침이라 재검토 없이 메인이 골랐다. 새 종류의 몫은 승인된 4/7 그대로. 실비오는 의뢰인으로 무장 해제 판이 셋(`silvio_scale` · `silvio_band` · `silvio_pepper`)이 된다.
2. `beatrice_show` 보수 60 → 55(T145 — 법정 대리 판의 보수가 다른 모든 의뢰보다 커야 한다).
3. T252(바스티아노는 하루의 일정에 서지 않는다)에 `BASTIANO_ONE_OFFS := ["lucia_remeasure.tres"]` 예외 — 문 달린 한 번뿐인 판은 이야기로 친다(`tests/tenth_opponent_tests.gd`).
4. 브루노 못 해냄 한마디가 58자라 끝을 "값은 없소."로 줄여 56자로 했다. 브루노 둘째 문단의 조건 구절은 "…두 번 다 받아내고 끝내 주시오"(T572 · T520 ③의 낱말 "받아내").
5. 계획 밖의 표: `swap_tests.gd`의 `R08F_SWAPPED` 12 → 16 · `PLANNED_SWAPS` +4(T526 ①), `second` · `third` · `seventh` · `tenth_opponent_tests.gd`의 상대 목록, `long_frame_tests.gd`의 장 끝 표시 목록에 `story.end.rite.*` 셋(T421), `disarm_tests.gd`의 `T530_FILES`에 `silvio_pepper`, `flourish_tests.gd`의 `_own_events`에 `beatrice_show` 가지(T552 — 이 판의 recipe에 meet가 없어 meet 없는 몸통 스침을 넣음).
6. T440 ①은 `from_day >= min_day`로 풀림(3061, `tests/chain_tests.gd`).
7. **완료 기준 9(봇 넷이 띠 안)를 ⓐ가 못 채웠다.** 봇 인자의 띠 "모르는 손 ≤ 20"은 특정 부위를 노려야 버릇이 서는 판(03의 다리)을 본뜬 것이고, 이 판은 평소대로 치면 버릇이 서고 막는 봇은 반응을 저절로 받아낸다. 판을 가르는 것은 "피하지 말고 막으시오"(물러서는 손 · 맞는 손)인데 그것을 재는 봇 손이 없다. 사다리(`count` 2 → 3)는 같은 까닭으로 수를 못 바꿔 돌리지 않았고, 대체(받아 주기 × 17)도 178 · 182에 받아 주기가 이미 둘이라 서지 않게 했다. BACKLOG 117-6.

## 4. 사용자가 결정해야 할 것(막는 것 없음 — 알림 아홉)

1. **새 종류가 일곱 가운데 넷**(3059 ②): 끌어내기 · 관중 앞에서 · 차례 · 찌르기 금지. 115~ 판의 새 종류 11/36(31%). 실비오 판이 무장 해제로 바뀌어도 몫은 4/7 그대로. 줄이려면 라파엘레의 금지를 빼면 된다.
2. **결과로 갈리는 둘째 사람은 브루노, 꼴은 장 끝 사본 셋**(3061): 오르솔라 꼴이 아니라 088b의 장 끝 사본. T440 ①을 `from_day >= min_day`로 한 줄 풀었다.
3. **루치아 S1의 갈림은 이 판의 해냄 · 부분 · 못 해냄 한마디**(3060 — 099 132행과 다름): 한 번뿐인 판의 문은 매듭 하나만 받아서(T410 ②) 1막 골든을 흔들지 않는다. 부분 한마디도 한 끝을 말한다.
4. **창 181-210은 2/90 → 9/90**(3058): 20%(18/90)까지 남은 9는 118 · 119가 진다(BACKLOG 117-1).
5. **모데스토는 그림이 없다**: `modesto_playbill`은 `client_portrait` 비움 · `NO_PORTRAIT` 한 줄. 111b를 합칠 때 옮긴다(BACKLOG 117-2).
6. **람베르토가 가깝게 다시 선다**: 180 `matteo_yard` 뒤 모든 손이 브루노 판에서 9일 만에 다시 본다(못 해냄 · 다친 손은 203 상대 → 204 의뢰인으로 이틀 사이). 판 S-L-6 덧물음 (ㄴ).
7. **브루노 판이 너무 쉬운가**(봇 ⓐ): 읽지 않아도 100점이 나는 끌어내기(모르는 손 59/60). 판 S-L-6 덧물음 (ㄴ)에 묶음. 고칠 길 — 자세 칸을 내려 두 번 받아내기 전에 무너지게 / 물러서는 손을 재는 봇 줄을 더함 / 받아 주기로 바꿈(BACKLOG 117-6).
8. **실비오 판이 무장 해제로 바뀜**(3번 1): 실비오의 무장 해제 판이 셋이다. 사연 · 값은 그에 맞춰 섰다.
9. **T252 예외**(3번 3): 바스티아노가 199일차 머리로 선다 — 문 달린 한 번뿐인 판은 이야기로 친다.

사용자 결정이 꼭 필요한 것은 없다.

## 5. 다음 작업 제안

**다음은 118**(로드맵 `docs/plans/097-act2-roadmap.md` 118 줄 — 2막 5장 「칙령의 초안」, 10장). planner부터, 검토는 둘 다. 다음 빈 결정 3068 · 다음 빈 테스트 T472. 계획 번호가 바뀌는 자리라 커밋 뒤 `/clear` 뒤 "메인 계획 계속".

## 규칙 갈래에 알릴 파일

규칙 갈래(작업 폴더 `bravi-r02b`)가 이 가지를 받을 때(또는 이 가지가 공용을 받을 때) 부딪칠 곳이다(`git diff --stat ff4034f -- tests data/day_schedule.tres`).

- **골든**: `tests/golden/story_walk_500.txt`(182일차부터).
- **테스트 틀**: `tests/chain_tests.gd`(T440 ① from_day 완화 — 3061 · `ONE_OFFS` 43 · `GATED_ONE_OFFS` 11), `tests/story_tables.gd`(`ACT_END_TALES` 다섯째 줄 · `PAIRED` 21줄), `tests/overlay_tests.gd`(`R08E_FILES` 스물하나), `tests/flourish_tests.gd`(`R09I_RECIPES` 다섯 · `_own_events` — 규칙 갈래가 관중 앞에서 판을 더했으면 손으로 합침), `tests/score_script_tests.gd`(T490 열넷 · `ROW_COUNT` 363), `tests/counter_art_tests.gd` · `tests/stage_tests.gd`, `tests/swap_tests.gd`(`R08F_SWAPPED` 16 · `PLANNED_SWAPS`), `tests/second_opponent_tests.gd` · `tests/third_opponent_tests.gd` · `tests/seventh_opponent_tests.gd` · `tests/tenth_opponent_tests.gd`(상대 목록 · T252 `BASTIANO_ONE_OFFS`), `tests/long_frame_tests.gd`(장 끝 표시 `story.end.rite.*`), `tests/disarm_tests.gd`(`T530_FILES`), `tests/provoke_tests.gd` · `sequence_tests.gd` · `timed_tests.gd`(의뢰 트리 231).
- **데이터**: `data/day_schedule.tres`(날 여섯 자리 · 이야기 아홉 · `load_steps` 379 — 손으로 합침), 새 날 파일 여섯, 새 의뢰 아홉(`data/commissions/variants/`), 새 이야기 아홉(`data/tales/`).
- **조합 · 덧조건**: 끌어내기 × 17 · 관중 앞에서 × 07(2막 첫 진짜 판) · 차례 × 10 · 찌르기 금지 × 03 · 무장 해제 × 01의 둘째가 새로 선다. **둘이 된 열쇠 둘**(칼 든 팔 × 11 · 무장 해제 × 01)에 규칙 갈래가 판을 더하면 T404가 떨어진다. 규칙 갈래의 덤 주문 · 판 R15 · R16 답이 이 판들의 조건을 바꾸면 사연 둘째 문단을 함께 고친다. `scripts/`는 0줄이다.

## 넘기는 것

- **118**(10장): 이 계획은 192 · 194를 비웠다. 반반 손의 192 앞 판은 넷(짝) — 브루노 사본이 밀리면 짝 · 홀이 깨진다(다시 온 이야기 길은 하루 하나). 9장 뒤 소식 · 니노 S2 · 디아만테 놀라움은 그대로 118. `walkratio2,<손>,181-210`(늘 해냄 9/90 — 남은 9 중 2)과 `walkgap2`(5)를 넘긴다.
- **119**(㉦ ㉧): 181-210의 남은 몫(118 뒤 어림 7), 이 계획이 쓴 날(182 · 184 · 189 · 191 · 196 · 199 · 205)을 피한다. 루치아 S2(㉧ — 과부의 도제 조항)는 `lucia_remeasure`(199)의 두 끝(명부에 오름 / 한 해 더)이 모두 참인 글로 그 뒤에. 마르치아 S2(㉦)는 13이 이 계획에 서지 않아 그대로.
- **120**(늦은 단 ㄴ): 02 · 06의 궤적 판은 섰다 — 브루노 사본 셋(189~ · 끝 단의 까닭 "떼어 놓는 칼")과 `beatrice_show`(205 · "제 칼도 구경꾼 앞에서 보여 줄래요"). 02 늦은 단은 189 뒤, 06은 205 뒤에 둔다. 한마디와 단의 꼴이 어긋나면 한마디를 고친다(BACKLOG 117-4).
- **새 판의 규칙 줄**: 같은 조건 · 상대의 셋째 판은 못 선다(T404) — 계획의 작업 0에서 열쇠를 먼저 센다. 같은 상대 × 금지 · 시간 창은 둘까지(T559 ⑥). 바스티아노를 날 파일 머리에 세우면 T252의 `BASTIANO_ONE_OFFS`에. 법정 대리 판보다 보수가 낮아야(T145 — 60 미만). 날 목록 밖 사본은 `from_day` 다음 날부터 선다.
- **111b 합침**: `modesto_playbill`의 `client_portrait`와 `NO_PORTRAIT` → `PORTRAITS` 한 줄(BACKLOG 117-2).
- **123**(판 S-L-6): HANDOFF_BOARDS의 덧물음 (ㄱ) (ㄴ) (ㄷ), BACKLOG 117-6 · 117-7.
