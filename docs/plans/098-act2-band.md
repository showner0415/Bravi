# 계획 098: 2막의 띠 — 시험용 장 여섯으로 2막의 문을 걸어 고른다

- 계획 번호 098 · **버전 v2.1**(2026-12-12, 1회차 검토의 차단 셋 반영 · 2회차 신규 T2를 통과 조건대로 메인이 고침) · 개발 단계: 6단계(콘텐츠) 안의 메인 스토리 묶음(로드맵 097의 첫 계획). 단계를 넘지 않는다.
- 검토 대응(v2):
  - **D1** — 완료 기준 "W1 막간 손님 판"을 "손 여섯 모두 줄 하나 이상 · 모두 `ch6` 첫날 앞"으로, 작업 4 W1의 돌려줄 줄에 손마다 줄 수(0 포함) · 5장 끝 → 6장 첫날 틈, 위험 R6 · 메인이 대신 고를 것 6 · 사용자 결정 필요 ②(ⓐ / ⓑ, C1은 되돌리지 않고 나머지 작업은 끝까지).
  - **D2** — 작업 5 BACKLOG에 098-2(1막 끝 사본 셋의 2막 막 표시 → 099 S2 배정 표), 보고서 4번 · HANDOFF 099 줄에 넘김, 범위 밖 · 완료 기준 "문서"에 098-2.
  - **T1** — 작업 3 `run_story_walk.ps1` 칸에 79행 거름 정규식에 `walkactslot` 더하기.
  - **T2**(2회차 신규, v2.1) — "만난 날"은 `walk,` 줄의 **9번째 칸(앞 셋 — `story_walk.gd` `_front`)**에 그 id가 든 줄만 센다(뒤의 `returned` · `pushed` · `deferred` 칸에 든 것은 밀리거나 미뤄진 날이라 세지 않는다 — Grep 꼴 `^walk,[^,]+,\d+,(?:[^,]*,){5}[^,]*anselmo_bastiano_`). 고친 자리: 2777 · 작업 4 W1 · 완료 기준 "W1 막간 손님 판" · "W1 `walkactslot`". W1은 `pushed` 칸에 든 날 수도 손마다 따로 돌려준다.
  - 비차단 받음 — 작업 0의 1번 `merge --no-commit --no-ff`, 2777 · 작업 4 W1에 1막 끝 사본 넷의 80~115일차 차지 날 수.
- 작업 나무 `C:\godot\bravi-096e2` · 가지 `story-098`(`story-097` 8960975에서 냄). 모든 경로는 이 폴더 기준. 차례표 이름 `story-096e2`.
- 이 계획의 결정 번호는 **2774~2779**, 테스트 번호는 **T452**. 다음 계획은 2780 · T453부터.

## 근거

- **로드맵 097 v2.1** 차례표 287행(이 계획의 범위 · 완료 기준의 원본), 2757(날의 띠와 문 — 값은 임시, 098이 걷기로 고름 · 해낸 수 8~12 · 평판 20 자격 · 클라이맥스 한도 · 고정 날의 판과 막 · 다시 온 몫), 2758(막간 손님 판 사본 셋에 `excluded ["story.act.2"]`), 2773(매듭 문 꼴 (a) — `requires_knots`에 2막 연계 id, `min_knots` = 그 수), T3(시험용 장은 fixture에만 — 판 없는 연계 id는 T403 [④] "일정의 연계가 아니다"에 걸린다), 2769(T236 고침 셋 · 골든의 자리), "넘겨받은 몫"(072-1 · 088-4[틀] · 092-4 · 073-1이 098), 2760(매 계획 작업 0에서 공용 fetch · Grep).
- **문의 셈**(`scripts/story/story_line.gd`): `_gates_pass`(379행) = 평판 · `_done_since`(앞 장이 끝난 뒤 해낸 수, 362행) · `_day_need`(min_day와 앞 장 첫날 + gap_days, 370행) · `requires_flags` · `_knots_toward`(387~397행 — M = max(min_knots, 꼭 맺을 수), 밖의 몫은 M − 꼭 맺을 수까지). `knotted()`(186행)는 일정의 `tale.chain`만 세므로 **판 없는 연계 id는 끝내 맺히지 않는다** — 새는지 재기의 바탕. `open_via`(206행)가 `gates` · `latest`를 가른다. `with_marks`(51행)가 장이 열리면 `story.act.<막>`을 단다.
- **걷기 도구**: `tests/story_walk_main.gd`(모드 base · frame · only5, 72행의 모드 검사 · 85~95행의 기본 손 · 149~154행의 일정 짓기 · 196행 `-Long`일 때만 `bandact`), `tests/story_walk.gd`(`ACT_BANDS` 29행 — 2막 first/end 띠 · `bandact_lines` 686행 · `via_lines` 740행 · `frame_schedule` 478행 · `only5_schedule` 483행 · `gates_schedule` 774행의 덮어쓰기 꼴 · `frame_summary` 1330행 — `ch5=` · `ch5limit=` · `ending=`은 **목록의 마지막 장**을 본다), `tests/story_fixture.gd`(`chapters` 26행 · `tales` 56행 · `_tale` 242행 · `_opponent` 236행 — 셋째 뒤는 이름만 있는 상대), `tests/run_story_walk.ps1`(25행 `ValidateSet` · 63~71행 인자). 설명은 `docs/rules/workflow.md` 41행.
- **T236**(`tests/story_tests.gd` 741~858행) · 고침 셋의 원본 `docs/plans/092-long-frame.md` 113~118행(2191).
- **막간 손님 판**: `data/commissions/variants/anselmo_bastiano_{kept,failed,declined}.tres`(지금 `excluded_flags`는 다른 두 5장 끝 표시). 이 칸을 정확히 단언하는 테스트 둘 — `tests/chain_tests.gd` 1203~1211행 `_act_end_errors` [②](`want_exc` = 다른 두 끝 표시, 표는 `tests/story_tables.gd` 85~96행 `ACT_END_TALES`의 anselmo 줄) · `tests/long_frame_tests.gd` 388행 T421 ④(실제 데이터의 막 · 장 끝 표시 = `edict` 끝 셋).
- **넘겨받은 상태**: 097 끝(문서만), 믿는 바탕은 073b의 트리 d2d714a(`-Full -Long` OK). 공용 `stage6-content`(로컬 2c67248)가 38커밋 앞(R08e · R08f · R08g · R07 · R07b · 판 R9 문서 · Q02g~Q02i, 75파일 +4306 −296 — `tests/story_walk.gd` 5줄 · `reputation_rules.gd` · `day_state.gd` 포함).

## 목표와 범위

이 계획이 끝나면 다음이 확인되어 있다.

1. **공용의 규칙 갈래 · 도구가 이 가지에 들었다**(작업 0 — 2774). 합친 트리의 `check.ps1 -Full -Long` OK가 098의 새 바탕이고, 그 뒤의 골든 견줌은 이 바탕에 댄다.
2. **2막의 문 표가 걷기로 골라져 결정 줄(2776)이 되었다.** 실제 일정 + 실제 1막 다섯 장 뒤에 붙인 시험용 장 여섯(`act = 2`)으로 손 여섯(`always` · `half` · `halfb` · `fail` · `failhurt` · `declinekey`)의 `bandact`가 2163의 띠(`ACT_BANDS`) 안이다.
3. **매듭 문 2773이 1막 매듭을 새지 않는다.** 2막 매듭이 0인 손(1막 매듭은 그대로 찬 `always`)이 매듭 칸을 단 장(8~11장)을 `gates`로 못 열고 `latest`로만 연다 — `walkvia`가 그 장에서 모두 `latest`, `walkchap` 첫날이 늦어도 날(사슬)이다. 매듭이 찬 손이 `gates`로 여는 쪽은 실제 연계가 든 뒤 110 · 115 · 118 · 121의 걷기가 본다.
4. **1막 막간 손님 판이 2막 첫 장에서 끝난다**(2758 · BACKLOG 072-1). 사본 셋에 `excluded ["story.act.2"]`, 시험용 2막 걷기에서 6장 첫날부터 그 판이 서지 않고, 손 여섯 모두 그 앞에 그 판을 만난다(못 만나는 손이 나오면 사용자 결정 ②). 실제 일정에는 2막 장이 없으므로 100일 · 500일 골든은 SAME이 기대다(로드맵의 "막간 손님 판 칸만 다름"보다 좁다 — 다르면 그 세 판의 칸만이어야 한다).
5. **T236 고침 셋**(092-4 · 2191) PASS.
6. **`ch5worst` 한도 밖의 원인**(073-1)이 재어져 결정 줄(2778)로 121에 넘어갔다. 값 · 한도는 고치지 않는다.
7. **표시 문 달린 판의 다시 온 몫**(2757 끝)이 손마다 재어져, 80~115일차 창에 둘 수 있는 그 판의 수가 결정 줄(2777)이 되었다.
8. **증인 줄 규칙**(BACKLOG 088-4[틀] · 2765)이 결정 줄(2779)이 되었다 — 코드 0줄.
9. `OLD14` 42일 골든 셋 SAME(합친 바탕에 대어).

**범위 밖**: 실제 장 파일(`chapter_06`~`chapter_11`)과 그 이야기 · 글(101부터), `ch11limit` · `-Mode only11`(121), 2막 꼬리 `tail_c*`(102), `bandend` · `band,<손>,end`의 뜻 고치기(시험용 2막 걷기에서는 그 두 줄이 11장 끝을 1막 한도에 대므로 **읽지 않는다** — `bandact`가 막마다 본다), 1막 끝 사본의 다른 셋(`notary_adele_*` · `redirect_serafina_*` · `matteo_signature_*`)의 막 표시(099의 S2 배정 표가 판마다 정한다 — 작업 5의 BACKLOG 098-2로 넘김).

## 설계 결정

**2774. 공용 받기는 098의 작업 0에서 합친다**(**메인이 대신 고름**, 되돌리기 쉬움 — 합침 커밋 하나를 되돌린다)
- 까닭 ① R07b(궂은일 평판 셈 `reputation_rules.gd`)가 걷기의 평판을 바꿀 수 있다. 2막 문의 평판 자격(20)과 띠를 옛 셈에서 고르면 합친 뒤 값이 흔들린다. ② 098이 `tests/story_walk.gd`를 크게 고치는데 공용도 그 파일을 5줄 고쳤다 — 먼저 받아야 뒤 충돌이 작다. ③ 2760: 2막에서 새 조건 종류를 쓰려면(101의 판 S-L-3 ⑤ · 118) 이 가지가 R08e · R08f를 받아야 한다.
- 예상 충돌과 풀이(앞선 합침의 꼴 "두 쪽 모두 남김"): `docs/DECISIONS.md` · `docs/PROGRESS.md` 끝 · `docs/HANDOFF.md`(갈래 문단 둘 다) · `docs/BACKLOG.md` · `tests/run_tests.gd`(테스트 파일 목록 — 둘 다) · `tests/impact.psd1`(공용의 새 조각 표 `TestChunks`의 꼴을 따르고, 이 가지의 테스트 파일을 그 표에 넣는다) · `CLAUDE.md`(공용 쪽 요약에 이 가지의 9장 "진행 중 ①" 줄) · R08g가 고친 의뢰 `.tres`(`lace_4` · `relic_4` · `town_gown_2` · `wedding_1` 등 — 이 가지가 그 뒤에 고친 칸이 있으면 두 칸 모두, `short_penalty`는 공용 쪽) · `tests/golden/*.txt`(이 가지 쪽을 두고 아래 골든 줄로 다시 잰다).
- 골든: 합친 트리의 `-Full -Long`에서 `storygold` · `storygold100` · `storygold500`이 DIFF면 `tests/golden_day_diff.ps1`로 다른 날 · 칸을 보고, **1막의 장 첫날(`walkchap` 1~5장 · `band,` 줄)이 이 가지의 골든과 같으면** 평판 · 돈 칸의 차이를 공용 규칙의 몫으로 받아 골든을 다시 쓴다(C0b). 장 첫날이 하나라도 움직이면 멈춘다(위험 R1).
- **버린 길**: Grep만 하고 합침을 미룸 — 2막 문을 옛 평판 셈 위에서 고르게 되고, 101 앞에서 같은 합침을 다시 해야 한다. 이 길은 합침이 막힐 때의 대체로만 둔다(작업 0의 갈림).

**2775. 2막 걷기의 길 — 실제 1막 뒤에 시험용 장 여섯**(**메인이 대신 고름**, 되돌리기 쉬움 — 도구 · fixture만)
- 새 모드 둘: `-Mode act2`(띠 재기 — 문은 평판 · 해낸 수 · 날만), `-Mode act2leak`(새는지 재기 — 8~11장의 `requires_knots`에 **판 없는 시험용 연계 id**, `min_knots` = 그 수). 둘 다 **실제 일정 그대로**(실제 1막 다섯 장 · 이야기 · 연계를 다 든 채) 그 뒤에 시험용 장 여섯을 붙인다 — frame(1막을 시험용 장으로 바꿈)과 다르다.
- 시험용 장은 `tests/story_fixture.gd`에만 있다(실제 `data/`에 안 들어 `_data_errors` · T403을 거치지 않는다 — 097 T3). 장 id `ch6`~`ch11`, `act = 2`, 열쇠 `key6`~`key11`(이름만 있는 상대), 곁은 2756 표의 "+N"을 `chapter_wait_days`로(6장 [2] · 7장 [2, 5] · 8장 [2] · 9장 [3] · 10장 [2] · 11장 없음), 11장만 다시 청함 2 · 사흘(5장의 꼴).
- 문 표는 `tests/story_walk.gd`의 상수 `ACT2_GATES`, 새는지 재기의 매듭 id는 `ACT2_LEAK_KNOTS`(8장 `[t2a]` · 9장 `[t2a, t2b]` · 10장 `[t2a, t2b, t2c]` · 11장 `[t2a, t2b, t2c, t2d]`). 고르는 동안 코드를 고치지 않게 `-Act2Gates 'ch6=20/10/80/18/115,…'`(칸 차례는 `gates_schedule`과 같은 rep/done/day/gap/latest, N은 6~11)로 덮어쓴다.
- 두 모드는 `-Long`과만 돈다(2막은 100일 안에 안 끝나고 `bandact`는 `-Long`에서만 나온다). `-WriteGolden` · `-CheckGolden` · `-NoStory` · `-Gates` · `-Old14`와 함께 못 쓴다. 기본 손은 frame과 같은 여섯.
- 새 머리 줄 `walkactslot,<손>,<2막 첫 장 첫날 D>,<pre>,<free>,<busy>`(골든 밖, 두 모드에서만): pre = 80..D−1의 날 수(D ≤ 80이면 0), free = D..115에서 그날 다시 온 이야기(`returned`)가 빈 날 수, busy = 같은 창에서 다시 온 이야기가 선 날 수. 창 80 · 115는 상수 `ACT2_MARK_WINDOW`.
- 이 두 모드에서 `walksum`의 `ch5=` · `ch5limit=` · `ending=`과 `band,<손>,end` · `bandend`는 목록의 마지막 장(11장)을 1막 한도에 댄다 — **읽지 않는다**. 막의 띠는 `bandact`가 본다. 11장 한도 칸은 121(`ch11limit`).

**2776. 2막 장의 문 표**(2757의 값을 걷기로 굳힘 — **값은 작업 4가 채운다**, 출발값은 아래)

| 장 | 평판 | 해낸 수(앞 장이 끝난 뒤) | `min_day` | `gap_days` | `latest_day` | 매듭(2773 꼴 (a)) |
|---|---|---|---|---|---|---|
| 6장 | 20 | 10 | 80 | 18 | 115 | 0 |
| 7장 | 20 | 10 | 108 | 22 | 142 | 0 |
| 8장 | 20 | 10 | 136 | 22 | 172 | 1 |
| 9장 | 20 | 10 | 164 | 22 | 202 | 2 |
| 10장 | 20 | 10 | 192 | 22 | 232 | 3 |
| 11장 | 20 | 10 | 220 | 22 | 262 | 4 · 다시 청함 2 · 사흘 |

- 고르는 규칙(차례대로): ① 날 칸(`min_day` · `gap_days` · `latest_day`)은 2757 그대로 두고, 해낸 수만 8~12 안에서 고른다(2163 "문은 날과 매듭 위주"). ② 출발값 10으로 손 여섯의 `bandact` 막 2 줄 둘(첫 장 첫날 · 끝)이 모두 OK이고 `always` · `declinekey`의 6~11장 `walkvia`가 모두 `gates`면 그대로 둔다. ③ `half`나 `halfb`가 `latest`로 열거나 LATE면 8로 내린다. ④ 모두 OK인데 `half` · `halfb`가 모든 장을 열흘 넘게 일찍 채우면(해낸 수가 문을 물지 않음) 12로 올려 본다 — OK면 12. ⑤ 날 칸을 고쳐야만 띠에 드는 손이 있으면 해낸 수 대신 그 장의 `min_day`를 ±4 안에서 옮기고 까닭을 결정 줄에 적는다. ±4로도 안 되면 가장 가까운 표를 적고 사용자 결정 필요로 올린다(위험 R3).
- 매듭 칸은 실제 장 계획(110 · 115 · 118 · 121)이 2막 연계 id를 적는다. 이 표의 수는 `ACT2_LEAK_KNOTS`의 길이와 같다.

**2777. 80~115일차 창의 표시 문 달린 판의 몫**(2757 끝 — 값은 작업 4가 채운다)
- 그 창의 `requires ["story.act.2"]` 판은 6장 첫날 D 전에는 "못 한 이야기"로 적히고 D부터 다시 온 몫(하루 하나)으로 선다. 한 창에 둘 수 있는 그 판의 수 = 손 여섯의 `walkactslot` free의 가장 작은 값에서 둘을 뺀 값(다시 온 몫을 1막 막간의 늦은 판과 나눌 여유). 결정 줄에는 W1에서 1막 끝 사본 넷(`anselmo_bastiano_` · `notary_adele_` · `redirect_serafina_` · `matteo_signature_`)이 80~115일차에 차지한 날 수(손마다 — `walk,` 줄의 9번째 칸 `front`에 든 날만, T2)도 함께 적는다 — 106 · 111이 여유를 다시 재지 않게. 연계 계획(106 · 111)과 인물을 잇는 판 계획은 이 수 안에서 판을 놓고, `until_day`를 D의 가장 늦은 손 + 그 판의 차례보다 뒤로 둔다.

**2778. `ch5worst` 한도 밖의 원인**(BACKLOG 073-1 — 값은 작업 4가 채운다, 코드 0줄)
- 재는 법: `-Mode only5 -Hands ch5worst`의 `walk,` 줄 2~21일차에서 열쇠가 설 차례(돌려보낸 뒤 이틀 · 진 뒤 사흘)인데 서지 못한 날마다 그 자리를 가져간 판(머리 · `returned` · `pushed` · `deferred` 칸)을 적고, 그 판의 id를 Grep으로 어느 계획의 판인지(`docs/plans/`) 짝짓는다. 같은 손을 `-Mode base -Hands ch5worst`(실제 5장 `edict`)로도 돌려 실제 일정의 `ch5=` · `ch5limit=`을 적는다.
- 결정 줄의 꼴: "원인 = (072 · 088의 판 / 그 밖의 판 <id> / 처음부터 — 열쇠 차례의 셈) · 실제 일정의 최악 손 값 · 121에 넘김". 줄 읽기로 가려지지 않으면 메인이 대체를 고른다(아래 "메인이 대신 고를 것" ④).

**2779. 2막 장의 증인 줄**(BACKLOG 088-4[틀] · 2697 · 2765를 결정 줄로 — 코드 0줄)
- 2막 장의 증인 줄은 장의 끝마다 **둘 이하**다. 둘 이하면 `story_text.gd` `cameos_for`의 돌려 뽑기가 필요 없으므로 088-4[틀]을 닫는다. 3막이 셋 이상을 원하면 그때 돌려 뽑기를 다시 연다. 막간 줄은 다른 칸 — 그대로(2697). T441에 "2막 장 끝마다 둘 이하" 단언을 더하는 것은 첫 2막 장을 넣는 101이 한다(2769 "장마다 — 증인 줄 규칙(T441)").

## 작업 목록

차례: 작업 0 → 1 → 2 → 3 → 4 → 5. 구현자(Sonnet)는 Edit로만 고치고 다시 읽지 않으며, 이 나무는 세션 폴더 밖이라 고칠 범위를 먼저 한 번 Read한다. 적힌 파일 밖은 고치지 않고 보고만 한다. Godot · 커밋은 하지 않는다.

### 작업 0 — 공용 받기(메인 · 충돌의 코드 칸만 구현자) → C0 (+ C0b)

1. `git -C C:\godot\bravi-096e2 merge --no-commit --no-ff stage6-content`(가지 `story-098`, 작업 트리 깨끗함 확인 뒤 — 자동 합침이 되어도 커밋 전에 멈추어 갈림의 `git merge --abort`가 늘 통한다. C0 커밋은 4의 `CHECK: OK` 뒤). 공용은 로컬 가지다 — 원격에서 더 올라온 것이 있으면 메인의 규칙대로 fetch로 먼저 올린다.
2. 충돌 풀이는 2774의 표대로. 문서(`DECISIONS` · `PROGRESS` · `HANDOFF` · `BACKLOG` · `CLAUDE.md`)는 메인. `tests/run_tests.gd` · `tests/impact.psd1` · 의뢰 `.tres`의 충돌은 구현자 한 번(범위: 충돌 표시가 있는 덩이만, "두 쪽 모두 남김" — `impact.psd1`은 공용의 `TestChunks` 꼴에 이 가지의 테스트 파일을 넣는다). 골든 `tests/golden/*.txt`는 이 가지 쪽(`git checkout --ours`).
3. Grep 한 줄씩(보고서 2번에): 합친 트리의 `docs/DECISIONS.md`에 2774~2779가 비었는가 · `tests/`에 `"T452"`가 없는가 · R08e · R08f의 새 조건 종류가 들었는가(2760의 문 — 098은 쓰지 않음, 101부터 쓸 수 있음을 적음).
4. `check.ps1 -Turn story-096e2 -Budget 450 -Full -Long`(아래 "확인" ①). 골든 걸음이 DIFF면 2774의 골든 줄대로: verifier가 합침 전 골든 폴더 사본(스크래치패드)과 합친 트리에서 새로 쓴 골든 폴더를 `tests/golden_day_diff.ps1 -Before <앞 폴더> -After <뒤 폴더> -MinDay 1`로 견줘 다른 날 · 칸을 돌려주고, 1막 장 첫날이 같으면 verifier가 골든 일곱(`-Old14 -Days 42` 셋 · 100일 셋 · 500일 하나 가운데 DIFF인 것만 — `workflow.md` 41행의 `-WriteGolden` 줄)을 다시 쓰고 C0b로 커밋.
- **갈림**: 충돌이 예상 목록 밖의 게임 코드(`scripts/`)에 나거나, 구현자 한 번으로 `-Full`이 OK가 안 되면 `git merge --abort`. 대체 걸음: 3의 Grep만 하고 보고서에 "공용 합침 미룸 — 2760의 문 닫힘(098은 새 조건 종류를 쓰지 않음)" 한 줄, BACKLOG 098-1 "공용 합침을 101 작업 0으로". 그 뒤 작업 1~5는 d2d714a 바탕에서 그대로 간다(2774의 까닭 ①은 위험 R2로 남김).
- 완료: `CHECK: OK`(`-Full -Long`), 합침 커밋 C0(+ 골든을 다시 썼으면 C0b).

### 작업 1 — 막간 손님 판의 끝(2758 · 072-1) → C1 · 구현자

| 파일 | 고칠 것 |
|---|---|
| `data/commissions/variants/anselmo_bastiano_kept.tres` · `_failed.tres` · `_declined.tres` | `excluded_flags`의 끝에 `"story.act.2"`를 더한다(앞의 두 5장 끝 표시는 그대로). 다른 줄 0 |
| `tests/story_tables.gd` 93~95행 `ACT_END_TALES`의 anselmo 줄 | 칸 `"extra_excluded": ["story.act.2"]`를 더하고 84행 머리 주석에 "줄에 `extra_excluded`가 있으면 그 표시도 `excluded_flags`의 끝에 든다(098 · 2758)" 한 구절 |
| `tests/chain_tests.gd` 1203~1207행 `_act_end_errors` [②] | `want_exc`를 다른 두 끝 표시로 지은 뒤 `row.get("extra_excluded", [])`를 차례대로 덧붙인다. 다른 세 줄(adele · serafina · matteo)은 칸이 없어 그대로 |
| `tests/long_frame_tests.gd` 385~388행 T421 ④ | 기대를 `["story.act.2", "story.end.edict.declined", "story.end.edict.failed", "story.end.edict.kept"]`로, 385행 주석에 "098 2758의 막간 손님 판 `story.act.2`" |

- 완료: 확인 ② `CHECK: OK` — T440 · T421 · T192(막 표시 갈래가 `story.act.2`를 갖게 됨) PASS, `storygold100` SAME(실제 일정에는 `story.act.2`가 서지 않는다).

### 작업 2 — T236 고침 셋(092-4 · 2191) → C2 · 구현자

`tests/story_tests.gd` 741~858행만.
- ① 807~810행 `marks`: 지금의 장 끝 다섯 뒤에 가장 긴 꼴의 장 끝 표시 다섯(`"story.end.%s.declined"` — id는 `"e" + "x".repeat(LONG_ID - 2) + str(i)`, 24자)과 `"story.act.3"`을 더한다.
- ④ 853행 셈: `schedule.chapters.size()` → `schedule.chapters.size() * 2 + <서로 다른 막 수>`(막 = `maxi(chapter.act, 1)`). 841행 주석을 "장마다 open|done + end, 막마다 act"로. `print("T236 FLAGS …")`의 칸 차례는 그대로.
- 793~799행 `_same_set`: b를 `Dictionary`(열쇠 = 표시)로 한 번 지어 찾는다. 크기 견줌은 그대로(뜻 같음 — 시간만).
- 완료: 확인 ② `CHECK: OK` — T236 PASS.

### 작업 3 — 2막 걷기의 길(2775) + T452 → C3 · 구현자

| 파일 | 고칠 것 |
|---|---|
| `tests/story_fixture.gd` | 상수 `ACT2_CHAPTER_IDS`(`ch6`~`ch11`) · `ACT2_SIDE_WAITS`(2775의 곁 표) · `ACT2_RETRY`(11장 2 · 사흘). `static func act2_chapters(gates: Dictionary, knots: Dictionary) -> Array[StoryChapter]`(새 자원, `act = 2`, 문 칸은 `chapters()`의 칸 읽기와 같은 꼴, knots의 장만 `requires_knots`와 `min_knots = requires_knots.size()`), `static func act2_tales(chapter_list) -> Array[TaleData]`(`_tale`로 열쇠 · 곁, 열쇠 `decline_returns` · `decline_wait_days`는 `KEY_RETURNS` · `KEY_WAIT`, 곁은 `chapter_wait_days` = 표의 값 · `decline_returns` 0, 상대는 `OpponentData.new()`), `static func with_act2(base: DaySchedule, gates, knots) -> DaySchedule`(새 `DaySchedule` — `days` · `loop_from` · `tales` · `news` · `chapters`는 받은 것의 같은 객체를 담고 뒤에 새 장 · 새 이야기를 더한다. 받은 일정은 고치지 않는다). 시험용 연계 id(`t2a`~`t2d`)의 판은 짓지 않는다 |
| `tests/story_walk.gd` | 상수 `ACT2_GATES`(2776 출발값 — 장 id → `min_reputation` · `min_done` · `min_day` · `gap_days` · `latest_day`), `ACT2_LEAK_KNOTS`(2775), `ACT2_MARK_WINDOW := [80, 115]`. `static func act2_gates_table(spec: String, errs: Array[String]) -> Dictionary`(`ACT2_GATES`의 사본에 `chN=a/b/c/d/e`(N 6~11)를 덮어씀 — 틀린 낱말은 errs, `gates_schedule` 789~804행과 같은 꼴), `static func act2_schedule(base: DaySchedule, leak: bool, spec: String, errs: Array[String]) -> DaySchedule`(`Fixture.with_act2`에 표와 leak이면 `ACT2_LEAK_KNOTS`), `static func actslot_lines(hand: String, rows: Array[Dictionary], chapters: Array) -> PackedStringArray`(2775의 `walkactslot` — 막 2의 첫 장을 `chapter.act`로 찾고 첫날은 `chapter_summary`와 같은 셈, 그 장이 안 열렸으면 D = 0 · 줄 `walkactslot,<손>,0,-,-,-`) |
| `tests/story_walk_main.gd` | 72~84행의 모드 검사에 `act2` · `act2leak`(2775의 금지 짝은 `_fail` 한 줄씩), 인자 `--act2-gates=`(두 모드 밖이면 `_fail`), 85~95행 기본 손은 frame과 같게, 149~154행에 `Walk.act2_schedule(real, mode == "act2leak", act2_gates, errs)`(errs가 차면 `_fail`), 덮어쓰기가 있으면 `INFO,act2gates,<명세>` 한 줄. `walkactslot` 줄은 203행 `via_lines` 다음에 두 모드에서만. 2~4행 머리 주석에 두 모드 한 줄 |
| `tests/run_story_walk.ps1` | 25행 `ValidateSet`에 `act2` · `act2leak`, 매개 `[string]$Act2Gates = ''` → `--act2-gates=<값>`(빈 값이면 안 넘김), 79행 거름 정규식(`^(walk|walksum|walkchap|band|…|INFO),`)의 다른 이름 사이에 `walkactslot`을 더한다(base · frame · only5에서는 이 줄이 나오지 않으니 그 출력은 그대로), 머리 주석에 예 두 줄(`-Mode act2 -Long` · `-Mode act2leak -Long -Hands always,half`) |
| `tests/long_frame_tests.gd` | **T452** "2막 걷기의 길(098 2775)": ① `Walk.act2_schedule(real, false, "", errs)` — 장 = 실제 다섯(같은 객체) + 여섯(`ch6`~`ch11`, `act` 2, 문 칸 = `ACT2_GATES`), `StoryLine.act_problems` 빔, 받은 일정의 장 · 이야기 수 그대로 ② leak 사본 — 8~11장의 `requires_knots` = `ACT2_LEAK_KNOTS` · `min_knots` = 그 수, 6 · 7장 빔, 일정의 어느 이야기도 `chain`이 `t2a`~`t2d`가 아님 ③ `StoryLine._knots_toward(9장, <실제 일정 이야기의 연계 id 전부>)`.x == 0(새지 않음), 같은 목록에 `t2a` · `t2b`를 더하면 x == M ④ `act2_gates_table("ch6=20/8/80/18/115")`가 6장만 바꿈 · `"ch5=…"` · `"ch6=1/2/3"`은 errs ⑤ `actslot_lines`가 지은 행 몇 줄(D = 90, 95 · 100일차에 `returned`)에서 pre 10 · free 24 · busy 2 |

- base · frame · only5의 줄과 골든은 한 글자도 바뀌지 않는다.
- 완료: 확인 ② `CHECK: OK` — T452 PASS, `storygold` · `storygold100` SAME.

### 작업 4 — 걷기 재기와 고름(verifier가 돌리고 메인이 고름) → C4의 상수 칸

메인이 `wait_turn.ps1 -Name story-096e2 -MaxWaitSec 0`을 백그라운드로 걸어 "TURN"을 받은 뒤 verifier 한 번에 아래 넷(명령 하나씩, 출력은 UTF-8 파일, 돌려줄 것은 적힌 줄만):

| 걸음 | 명령(`tests\run_story_walk.ps1` …) | 돌려줄 줄 |
|---|---|---|
| W1 띠 | `-Mode act2 -Long` | `walkchap` · `walkvia` · `bandact` · `walkactslot` · `walkknot`의 마지막 줄 · `walk,` 줄 가운데 **9번째 칸(앞 셋 `front`)에** `anselmo_bastiano_`가 든 줄의 손 · 날과 손마다 그 줄 수(0이면 0이라고 — Grep `^walk,[^,]+,\d+,(?:[^,]*,){5}[^,]*anselmo_bastiano_`, 뒤의 `returned` · `pushed` · `deferred` 칸은 세지 않는다, T2) · 손마다 `pushed` 칸에 `anselmo_bastiano_`가 든 날 수(따로) · 줄이 0인 손은 `bandact` 막 1의 끝 날과 `ch6` 첫날 · `walk,` 줄 가운데 9번째 칸에 1막 끝 사본 넷(`anselmo_bastiano_` · `notary_adele_` · `redirect_serafina_` · `matteo_signature_`)이 든 80~115일차 줄의 손마다 날 수(2777) |
| W2 새는지 | `-Mode act2leak -Long -Hands always,half` | `walkchap` · `walkvia` · `walkknot` |
| W3 1막 견줌 | `-Mode base -Long` | `walkchap` 1~5장 · `bandact` 막 1 |
| W4 최악 손 | `-Mode only5 -Hands ch5worst` · `-Mode base -Hands ch5worst` | 앞은 `walk,` 1~25일차 줄 전부와 `walksum`, 뒤는 `walksum` |

- 메인이 2776의 규칙으로 표를 고른다. 바꿔 볼 표가 있으면 verifier를 한 번 더(5분 안이면 SendMessage, 아니면 새로) — `-Mode act2 -Long -Act2Gates '<명세>'`를 표마다 하나씩, 많아야 셋. 재기는 두 번까지, 그 뒤에도 띠 밖이면 위험 R3.
- 표가 출발값과 다르면 구현자가 `tests/story_walk.gd`의 `ACT2_GATES` 칸만 고친다(다른 줄 0).
- 완료: 아래 "완료 기준" 표의 W 줄이 모두 맞고, 2776 · 2777 · 2778의 값이 정해졌다.

### 작업 5 — 문서(메인 — 코드 0줄) → C4

- `docs/DECISIONS.md` 끝에 2774~2779 한 줄씩(값 포함).
- `docs/BACKLOG.md`: 072-1 · 092-4 · 088-4[틀] 닫음(098), 073-1에 "098 원인 잼(2778) → 121", 새 줄 "098-2 1막 끝 사본 셋(아델레 · 세라피나 · 마테오 ×3)의 2막 막 표시 — 099의 S2 배정 표가 판마다 `story.act.2` 닫음 / 이어 감을 정함", 합침을 미뤘으면 098-1.
- 넘김(D2): 보고서 4번과 `docs/HANDOFF.md`의 099 줄에 "1막 끝 사본 셋의 2막 막 표시는 099의 S2 배정 표가 판마다 정함(BACKLOG 098-2, 지금은 모두 `until_day 0`이라 2막 창 내내 다시 섬)" 한 줄. 사용자 결정 ②가 섰으면 그 물음도 HANDOFF의 099 줄에.
- `docs/rules/workflow.md` 41행: `-Mode act2` · `act2leak`(실제 1막 + 시험용 2막 여섯, `-Long`만) · `-Act2Gates` · `walkactslot` · "두 모드에서 `ch5=` · `bandend` · `band,<손>,end`는 11장 — 읽지 않음" 한 구절.
- `docs/PROGRESS.md` 끝 · 보고서 `docs/reports/098-act2-band.md` · `docs/HANDOFF.md` 1번("다음은 099").
- 알림(차례표 287행 "알림(도구를 고치면)"): 보고서 4번과 `docs/HANDOFF_BOARDS.md`에 "`tests/story_walk.gd` · `story_walk_main.gd` · `story_fixture.gd` · `run_story_walk.ps1`에 2막 모드 — 규칙 갈래 · 도구 갈래가 다음에 공용을 받을 때 함께 실림, base · frame · only5의 줄은 그대로" 한 줄.
- 완료: 확인 ③ `-Full -Long` `CHECK: OK` 뒤 C4 커밋.

### 커밋 묶음

| 묶음 | 담는 것 | 커밋 앞 확인 |
|---|---|---|
| C0 (+C0b) | 공용 합침(+ 다시 쓴 골든) | ① |
| C1 | 작업 1 — 데이터 셋 · 표 · 테스트 둘 | ② |
| C2 | 작업 2 — T236 | ② |
| C3 | 작업 3 — 걷기 도구 · fixture · T452 | ② |
| C4 | 작업 4의 `ACT2_GATES`(바뀌었으면) · 작업 5 문서 | ③ |

## 확인

자동 확인은 메인이 전경으로(`PARTIAL`이면 같은 명령을 다시 — 캐시에서 이어 감):

- ① 합침 뒤: `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-096e2\tests\check.ps1 -Turn story-096e2 -Budget 450 -Full -Long` → `CHECK: OK`
- ② C1 · C2 · C3 앞: `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-096e2\tests\check.ps1 -Turn story-096e2 -Budget 450` → `CHECK: OK`
- ③ C4 앞(다음 커밋에서 계획 번호가 바뀌고 일정 · 걷기에 닿음): ①과 같은 명령 → `CHECK: OK`
- 걷기는 작업 4의 W1~W4(verifier, 메인이 차례를 먼저).

### 완료 기준

| 줄 | 기대 |
|---|---|
| 합침 | ① `CHECK: OK`, 합침이 막혔으면 대체 걸음의 보고서 줄과 BACKLOG 098-1 |
| T440 · T421 · T192 · T236 · T452 | PASS(①~③의 테스트 층) |
| 골든 | `storygold`(`OLD14` 42일) SAME · `storygold100` · `storygold500` SAME(C0b를 썼으면 그 골든에 대어) |
| W1 `bandact` | 손 여섯의 막 2 줄 둘(`ch6` 첫날 · `ch11` 끝)이 모두 `OK`(띠는 `ACT_BANDS` — always 78~86 · 220~240, half · halfb 78~105 · 220~270, declinekey 78~92 · 220~250, fail · failhurt 78~115 · 220~290). 막 1 줄은 W3와 같음 |
| W1 `walkvia` | `always` · `declinekey`의 `ch6`~`ch11`이 모두 `gates` |
| W1 막간 손님 판 | 손 여섯 모두 9번째 칸(앞 셋 `front`)에 `anselmo_bastiano_`가 든 `walk,` 줄이 하나 이상 있고(T2 — 다른 칸에만 든 줄은 세지 않는다), 그 날이 모두 그 손의 `ch6` 첫날 앞. 줄이 0인 손이 나오면 실패로 멈추지 않고 위험 R6 · 사용자 결정 ②로 올린다(그 줄만 열린 채 C4까지 간다) |
| W1 · W3 | 손마다 `walkchap` 1~5장(`sheath` ~ `edict`) 줄이 두 걷기에서 같다(시험용 2막이 1막을 건드리지 않음) |
| W2 `walkvia` | `always` · `half`의 `ch8`~`ch11`이 모두 `latest`(로드맵 287행의 9~11장을 품음), `ch6` · `ch7`은 W1과 같은 길 |
| W2 `walkchap` | `ch8`~`ch11` 첫날이 늦어도의 사슬 — 출발값이면 172 · 202 · 232 · 262(`_latest_need` = max(`latest_day`, 앞 장 첫날 + `gap_days`)). 표를 바꿨으면 바뀐 값의 사슬 |
| W2 `walkknot` | `always`의 마지막 줄 매듭 수 = W1의 같은 손(1막 매듭은 그대로 찬다) |
| W1 `walkactslot` | 손 여섯의 줄이 있고(T1 — 79행 거름을 지남) 2777의 값과 1막 끝 사본 넷의 80~115일차 차지 날 수(손마다 — 9번째 칸 `front`에 든 날만, T2)가 정해짐 |
| W4 | 2778의 원인 줄 · 실제 일정 `ch5worst`의 `ch5=` · `ch5limit=` |
| 문서 | 2774~2779 결정 줄 · BACKLOG 다섯(098-2 포함) · `workflow.md` 41행 · 보고서(4번에 098-2 넘김) · HANDOFF 099 줄의 넘김 |

## 검토자

design · tech 둘(일정 · 문이 걸림). design은 2776 · 2777 · 2779와 범위(막간 손님 판의 끝 · 1막 끝 사본 셋을 099로 미룸), tech는 2774(합침의 갈림 · 골든) · 2775 · 작업 1~3의 파일 범위 · T452 · 완료 기준의 줄.

## 위험

- **R1 합침이 1막 장 첫날을 움직인다**(R07b의 평판 셈이 1막 문의 평판 자격에 닿음): 2774의 골든 줄에서 `walkchap` 1~5장이나 `band,` 줄이 하나라도 바뀌면 C0에서 멈추고 사용자에게 올린다 — 1막 띠는 끝난 일이라 그 값을 고칠지는 이 묶음의 범위가 아니다(사용자 결정 필요 ①이 그때만 선다).
- **R2 합침을 미뤘을 때**: 2776의 표가 옛 평판 셈 위의 값이 된다. 101 작업 0이 합친 뒤 W1을 한 번 다시 돌려 표가 그대로인지 본다(BACKLOG 098-1에 적음).
- **R3 띠에 안 드는 손**: 2776 ⑤의 ±4로도 안 되면 그 손 · 장 · 날을 보고서 4번에 적고, 가장 가까운 표로 C4를 마친다(값은 임시 — 장 계획 101~121이 제 걷기로 다시 고침). 띠 자체(`ACT_BANDS` — 2163)는 고치지 않는다.
- **R4 시험용 장과 실제 장의 차이**: 시험용 열쇠는 이름만 있는 상대 · 고정 점수라 실제 장의 판 길이 · 진 판과 다르다. 2776은 문 칸만 정하고, 실제 장이 든 뒤 101~121이 `-Long`의 `bandact`로 다시 본다(2769).
- **R5 `walkactslot`의 뜻**: "다시 온 이야기가 빈 날"은 표시 문 달린 판의 몫의 위 한도일 뿐이다(같은 날 다른 머리와 겹치면 더 밀린다). 2777의 "둘을 뺀 값"은 그 여유이고 임시다 — 연계 계획이 제 걷기의 `walkqueue` · `deferred`로 다시 본다.
- **R6 막간 손님 판을 못 만나는 손**(D1): 손에 따라 5장 끝 → 6장 첫날의 틈이 며칠뿐이면, 같은 자리에 줄 선 1막 끝 사본 셋에 밀려 `anselmo_bastiano_`를 만나기 전에 6장이 열리고 `story.act.2`로 판이 영영 닫힌다("못 만나면 다시 선다"가 깨짐 — 잘한 손일수록 틈이 짧다). W1에서 줄이 0인 손이 나오면 그 손 · 5장 끝 날 · `ch6` 첫날 · 틈을 보고서 4번에 올리고 사용자 결정 ②로 넘긴다. 메인은 고르지 않는다.

## 메인이 대신 고를 것

묶음은 멈추지 않고 메인이 고른다(권고를 앞에).

1. **합침을 098에서 할지**(2774) — 권고: 한다. 막히면 작업 0의 갈림대로 `merge --abort`와 대체 걸음.
2. **골든 DIFF를 받을지**(2774) — 1막 장 첫날이 같으면 받는다(C0b). 장 첫날이 움직이면 R1(멈춤).
3. **문 표**(2776) — 고르는 규칙 ①~⑤대로. 재기는 두 번까지.
4. **`ch5worst` 원인이 줄 읽기로 안 가려질 때**(2778) — 권고: "가려지지 않음 — 열쇠 차례의 셈(돌려보냄 2 · 진 뒤 사흘 × 둘)만으로 N일, 나머지 M일은 다른 머리"까지 적고 121에 넘긴다. 대체(비쌈): 072 앞 커밋의 나무에서 `-Mode only5 -Hands ch5worst`를 한 번 더 — 가져오기 시간이 드니 121이 한도를 정할 때 필요하면 그때.
5. **2777의 여유 값**(free 최소에서 둘을 뺌) — 임시, 연계 계획이 고친다.
6. **막간 손님 판을 못 만나는 손이 나왔을 때**(R6) — 메인이 대신 고르지 않는다(사용자 결정 ②). 다만 098은 멈추지 않는다: C1은 되돌리지 않고 그대로 두고(실제 일정에는 2막 장이 없어 101 전에는 어느 손에도 닿지 않음 — 골든 SAME), 작업 2~5(문 표 고르기 · 2777 · 2778 · 문서)는 끝까지 간다. 기다리는 것은 C1 칸의 최종 꼴뿐이고, 그 답은 101 작업 0 앞에 받는다.

## 사용자 결정 필요

없음 — 이 계획은 9장의 단계를 넘지 않고 묶음 범위 안이다. 조건부 둘만:
- ① (R1이 날 때만) **공용 합침이 1막 장 첫날을 움직였다** — 1막 문의 값을 고쳐 띠에 되돌릴지, 움직인 첫날을 받을지. 답에 따라 C0b의 골든과 1막 장 파일(`data/story/chapter_0N.tres`의 평판 칸)이 달라진다. 그때까지 098은 C0에서 멈춘다.
- ② (R6이 날 때만) **막간 손님 판(`anselmo_bastiano_*`)을 6장 전에 못 만나는 손이 있다** — ⓐ 2758을 그대로 두고(`story.act.2`로 닫음) 101의 6장 첫 문단이 1막 매듭을 받는다: C1 그대로, 101의 6장 글에 한 문단이 는다. ⓑ 닫는 표시를 늦춘다(예: 6장의 끝 표시 — 값은 답과 함께): 101 작업 0 앞에 C1의 세 `.tres` 칸 · `ACT_END_TALES`의 `extra_excluded` · T421 ④ 기대를 바꾸는 작은 고침이 하나 선다. 어느 답이든 098의 C2~C4는 그대로이고, 답을 기다리는 동안 098은 멈추지 않는다(메인이 대신 고를 것 6).
- 열려 있는 판 S-L-2 · L-15 · 095c-2는 이 계획이 건드리지 않는다.
