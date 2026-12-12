# 보고서 098: 2막의 띠 — 시험용 장 여섯으로 2막의 문을 걸어 고름 (2026-12-12)

계획 `docs/plans/098-act2-band.md` v2.1 · 가지 `story-098`(작업 폴더 `C:\godot\bravi-096e2`, `story-097` 8960975에서 냄) · 결정 2774~2779 · 테스트 T452.
검토 2회: v1 design REVISE(D1 · D2) · tech REVISE(T1) → v2 design APPROVE · tech 신규 T2(통과 조건대로 메인이 v2.1로 반영, 셋째 검토 없음).

## 1. 한 일

- **C0 공용 받기**(ccdd029): `stage6-content` 2c67248(R08e~R08g · R07 · R07b · 판 R9 · Q02g~Q02i, 38커밋)을 합쳤다. 충돌 열하나 — 문서 여덟(`DECISIONS` · `PROGRESS` · `BACKLOG` · `HANDOFF_HISTORY`는 두 쪽 모두 남김, `CLAUDE.md` · `HANDOFF.md` · `docs/rules/duel.md` · `day-and-reputation.md`는 낱말 단위 세 갈래 합침), `tests/run_tests.gd`(네 줄 모두), `tests/impact.psd1`(공용의 `TestChunks`에 `shop_tests`는 A · `apprentice_tests`는 D), `tests/score_script_tests.gd`(`ROW_COUNT` 124 · 의뢰 쉰아홉). `scripts/`의 충돌 0.
  - 합친 뒤의 어긋남 하나: R08g의 T530이 "짧은 틈 감점을 가진 무장 해제 의뢰 = 일곱"을 단언하는데 이 가지에 무장 해제 의뢰가 넷 더 있었다(`matteo_signature_kept` · `_failed` · `_declined` · `silvio_band`). R08g의 규칙을 그대로 넷에 적용(`short_penalty = 10`)하고 T530의 목록을 열하나로.
- **C1 막간 손님 판의 끝**(c226361): `data/commissions/variants/anselmo_bastiano_{kept,failed,declined}.tres`의 `excluded_flags`에 `story.act.2`. `tests/story_tables.gd` `ACT_END_TALES`의 새 칸 `extra_excluded`, `tests/chain_tests.gd` `_act_end_errors` [②].
- **C2 T236 고침 셋**(773fcba): `tests/story_tests.gd` — 가장 긴 장 끝 표시 다섯 · `story.act.3`, 예산 셈 장 × 2 + 막 수, `_same_set`을 Dictionary로.
- **C3 2막 걷기의 길**(cf6cdc7): `tests/story_fixture.gd`(`ACT2_CHAPTER_IDS` · `ACT2_SIDE_WAITS` · `ACT2_RETRY` · `act2_chapters` · `act2_tales` · `with_act2`), `tests/story_walk.gd`(`ACT2_GATES` · `ACT2_LEAK_KNOTS` · `ACT2_MARK_WINDOW` · `act2_gates_table` · `act2_schedule` · `actslot_lines`), `tests/story_walk_main.gd`(모드 `act2` · `act2leak` · `--act2-gates=`), `tests/run_story_walk.ps1`(`-Mode act2|act2leak` · `-Act2Gates` · 거름에 `walkactslot`), `tests/long_frame_tests.gd`(T452 · T421 ④ 기대).
- **C4 문 표와 문서**: `tests/story_walk.gd`의 `ACT2_GATES` 해낸 수 10 → 12, `docs/DECISIONS.md` 2774~2779, `docs/BACKLOG.md`(072-1 · 092-4 · 088-4[틀] 닫음, 073-1 원인, 새 098-2), `docs/rules/workflow.md`(걷기 도구 줄), `docs/PROGRESS.md`, `docs/HANDOFF.md` · `HANDOFF_HISTORY.md` · `HANDOFF_BOARDS.md`, `CLAUDE.md` 9장, 이 보고서.

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

확인한 것:
- 합친 트리 `check.ps1 -Full -Long` OK(k1-294a379 — fast 423 · stats 9 · 스모크 · 카운터 · 상대 57 · 패턴 125 · UI 170). 걷기 골든 `storygold`(42) · `storygold100` · `storygold500` · `storylong`(3000) 모두 그대로 — **1막 장 첫날이 움직이지 않았다**(위험 R1 안 남, C0b 없음).
- 작업 0의 Grep: 결정 2774~2779 빔 · `"T452"` 없음 · R08e · R08f의 새 조건 종류가 의뢰 16판에 듦(2760의 문 열림 — 098은 쓰지 않음, 101부터 쓸 수 있음).
- C1~C3 트리 `check.ps1` OK(k1-3ebc2f9 — fast 355, T440 · T421 · T192 · T236 · T452 PASS, `storygold` · `storygold100` same).
- 걷기(verifier, 출력은 스크래치패드 `walk098\w1.txt` 등):

| 걸음 | 결과 |
|---|---|
| W1 `-Mode act2 -Long` `bandact` | 여섯 손 모두 막 2의 두 줄 OK — always 80 · 220, half 95 · 223, halfb 98 · 220, fail · failhurt 115 · 268, declinekey 82 · 224 |
| W1 `walkvia` | always · half · halfb · declinekey의 `ch6`~`ch11` 모두 `gates`, fail · failhurt는 모두 `latest` |
| W1 막간 손님 판 | 여섯 손 모두 앞 셋(9번째 칸)에 `anselmo_bastiano_` 한 번씩 — always 64 · declinekey 72 · half 81 · halfb 84 · fail · failhurt 90일차, 모두 그 손의 `ch6` 첫날(80 · 82 · 95 · 98 · 115) 앞. 다른 칸(`pushed` · `deferred`)에 든 날 0. **R6 안 남** |
| W1 · W3 | 손마다 `walkchap` 1~5장이 `-Mode base -Long`과 같음 |
| W2 `-Mode act2leak` | always · half의 `ch8`~`ch11` 모두 `latest`, 첫날 172 · 202 · 232 · 262, `ch6` · `ch7`은 W1과 같음(`gates` — 80 · 108 / 95 · 117). `walkknot` always 마지막 12 = W1 |
| W1 `walkactslot`(D, pre, free, busy) | always 80,0,33,3 · declinekey 82,2,27,7 · half 95,15,20,1 · halfb 98,18,17,1 · fail · failhurt 115,35,1,0 |
| 1막 끝 사본 넷이 80~115일차에 선 날 | always 0 · declinekey 0 · half 2(80 · 81) · halfb 4(81~84) · fail · failhurt 4(87~90) |
| W4 `ch5worst` | `only5`: `ch5=2/failed/21/19/9/3` `ch5limit=OVER`. 실제 일정(`base`): `ch5=60/failed/78/18/9/3` `ch5limit=OK` |
| 해낸 수 12(`-Act2Gates`) | 장 첫날 · 끝 · 길 · `walkactslot`이 10과 글자까지 같음 |

- C4 트리 `check.ps1 -Full -Long` OK(k1-c2b8e0a — fast 424 · stats 9 · 걷기 골든 넷 그대로 · UI 170, 다른 세션과 겹쳐 부름 여섯 번).

확인 못 한 것:
- 시험용 열쇠는 고정 점수의 이름만 있는 상대라 실제 장의 판 길이 · 진 판과 다르다(R4) — 문 표는 실제 장이 든 뒤 101~121이 `-Long`의 `bandact`로 다시 본다.
- 손맛 · 창에서 보는 것은 없다(도구 · 데이터 칸 · 테스트만).

## 3. 설계 문서(계획)와 다르게 한 것

- **구현자 두 번**: 계획의 갈림은 "구현자 한 번으로 `-Full`이 OK가 안 되면 `merge --abort`"였다. 첫 `-Full`이 T530 · T490 둘로 FAIL이었는데, 어긋남이 작고 뚜렷해(감점 칸 넷 · 상수 하나) 물리지 않고 한 번 더 고쳤다 — 물리면 같은 일이 101 작업 0으로 미뤄질 뿐이다.
- **R08g의 규칙을 이 가지의 무장 해제 의뢰 넷에 적용**: 계획의 충돌 표에는 없던 일(자동 합침은 깨끗했고 테스트가 잡음). 판정 코드는 0줄, 의뢰 데이터 넷의 `short_penalty` 칸만. 대본 채점 줄(`matteo_signature_kept` · `silvio_band`의 `disarm_ok` 100 · `disarm_bad` 20)은 그대로 PASS.
- **`ROW_COUNT`**: 첫 구현자가 124로 고쳤다고 보고했으나 파일에는 104가 남아 있어 메인이 고쳤다.
- **C1의 T421 ④ 기대**는 같은 파일의 T452와 함께 C3에 들었다(C1 커밋만 떼면 T421이 깨진다 — C3에서 맞음).
- **`with_act2`**: `chapters` · `tales`는 새 배열에 같은 객체를 담는다(받은 일정을 고치지 않으려고). `days` · `news`는 같은 객체.
- **해낸 수 12의 걷기**를 verifier가 한 번 다른 폴더(`C:\godot\bravi`)에서 돌려 실패했다(게임 · 저장에 닿지 않음 — 인자 검사에서 끝남). 폴더를 못 박아 다시 돌렸다.
- **2777의 공식**: 아래 4번 ②.

## 4. 사용자가 결정해야 할 것

막는 것은 없다. 조건부 둘(R1 · R6)은 서지 않았다.

- ① **메인이 대신 고른 것**(되돌리기 쉬움 — `docs/DECISIONS.md` 2774~2779): 공용을 098에서 합침 · R08g의 감점을 이 가지의 무장 해제 의뢰 넷에도 · 2막 문의 해낸 수 12(10과 장 첫날이 같아 규칙 ④대로 높은 쪽) · `ch5worst`의 원인 = 시험 일정의 열쇠 차례 셈(실제 일정은 한도 안).
- ② **2777(80~115일차 창의 표시 문 달린 판의 몫) — 임시 값**: 계획의 공식(여섯 손의 free 최소 − 2)은 못함 손이 D = 115라 free 1 → 0이 된다. 그 손에게는 창 전체가 6장 앞이라 그 판이 어차피 115일차 뒤에 다시 온 몫으로 선다. 그래서 창 안의 몫은 D ≤ 105인 네 손의 최소(halfb 17) − 2 = **15 이하**로 적고, 못함 손 몫으로 `until_day`를 115 + 그 판의 차례 뒤로 두는 조건을 달았다. 106 · 111이 제 걷기로 다시 본다.
- ③ **넘김 — BACKLOG 098-2**: 1막 끝 사본 셋(`notary_adele_*` · `redirect_serafina_*` · `matteo_signature_*` ×3)의 2막 막 표시는 099의 S2 배정 표가 판마다 정한다(`story.act.2` 닫음 / 이어 감). 지금은 모두 `until_day 0`이라 2막 창 내내 다시 설 수 있다.
- ④ 그대로 열린 것: 판 S-L-2 · `fathers_sword_1` 말씨(L-15) · 095c-2 · 판 R9(규칙 갈래).
- ⑤ **알림(도구)**: `tests/story_walk.gd` · `story_walk_main.gd` · `story_fixture.gd` · `run_story_walk.ps1`에 2막 모드가 들었다 — 규칙 갈래 · 도구 갈래가 다음에 공용을 받을 때 함께 실린다. base · frame · only5의 줄은 그대로. 이 가지(`story-098`)는 공용에 아직 안 들었고 push하지 않았다.

## 5. 다음 작업 제안

- **099 2막 인물 노트 · 그림 명세**(로드맵 097 차례표 288행) — 새 열셋의 노트, 1막 서른일곱의 S2 줄, BACKLOG 098-2의 S2 배정 표. 099 뒤에 곁 세션을 연다.
- 번호가 바뀌어 여기서 끊는다: `/clear` 뒤 "계획 계속 진행해줘".
