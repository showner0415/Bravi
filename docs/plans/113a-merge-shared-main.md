# 계획 113a — 공용 `main` 받기: 규칙 갈래 둘째 · 셋째 묶음을 이 가지에 합친다

- 계획 번호: 113a · 버전 v1.1 (2026-12-15)
- 고침 v1.1(검토 1회차 — design REVISE D1 · D2, tech REVISE T1. 메인이 고침): **D1 = T1** — 2967 (다) · 작업 0-7의 "만날 수 없음"을 데이터 규칙으로만 판정(걸음 기록은 참고), 세 판은 `until_day = 0`이라 뿌리가 빠진 단이 하나라도 있으면 좁힘이 아니라 막힘. **D2** — 작업 0-10(공용이 조건을 바꾼 1막 판 열하나 × 이 가지 글의 어긋남 재기) · 완료 기준 4의 예외 · BACKLOG 113a-3. tech 권고 넷(골든 checkout · `$count` · `--name-status -M` · C0 문)과 design 권고(져 주기 사본 넷의 채점 변화를 보고서에 따로)를 작업 표 아래에 적음.
- 개발 단계: 6단계(콘텐츠) — 메인 스토리 「칼집의 끈」 2막(로드맵 `docs/plans/097-act2-roadmap.md`), 113의 덧계획
- 작업 자리: 작업 나무 `C:\godot\bravi-096e2`, 가지 `story-113`(끝 **1a8f512** — 113 끝, 트리 깨끗). 모든 경로는 이 나무 기준. `C:\godot\bravi`(공용 `main`이 체크아웃된 다른 나무)는 읽기만 — 두 나무는 같은 저장소라 이 가지에서 `main`이 보인다.
- 알릴 것: 합친 뒤에도 **공용 `main`에 넣지 않고 push하지 않는다**(사용자가 시킬 때만). 다음은 113b(같은 번호 — `/clear` 없이, 컨텍스트 200k 이상이면 끊음).

## 근거

- **113 2961**(161~167행): 받을 몫(공용 `main`의 2c67248 뒤 — R09a~R09i · R10a~R10e, 끝 567e5be, R11이 들었으면 그 끝까지), 때(113 바로 뒤 · 113b 앞), 틀(작업 0에서 이 가지 쪽 고침을 셈 · 표의 합을 손으로 · `-Full -Long` · **2막 판의 조건은 바꾸지 않음**), 알려진 위험 T601, 막힐 때의 길(검토 2회 뒤 차단 · 합친 뒤 `-Full -Long` 두 번 못 넘김 → 합치지 않고 113b, 받기는 118 앞 따로 걸음, 사용자에게 보고). **2963 표**(192행 113a = 2961, 120행 ② 113c · d가 쓸 "113a 종류" — 관중 앞에서 · 밀착에서 끝내기 · 버릇을 부름 금지 · 덤 주문, 201행 120은 T551이 06 · 11 · 12의 새 단을 봄).
- **113 "규칙 갈래에 알릴 파일"**(253~257행) · 이 가지 `docs/HANDOFF.md` 18~38행의 "규칙 갈래에게" 문단(113 · 112b · 111 · 110 · 109 · 101 · 072 · 090 · 089 · 088c · 088b · 088): 이 가지가 건드린 공용 파일과 "합칠 때 다시 셈" — 의뢰 트리 수 192 · T490 `ROW_COUNT` 208 · `day_schedule.tres` `load_steps` 297 · UI 185, `R08E_FILES`(16) · `PAIRED` · `_w2_key` · 112b의 excluded가 겹칠 수 있는 사본 다섯.
- **공용 쪽 알림**: `C:\godot\bravi\docs\HANDOFF.md` 83~89행(R10 묶음 — 의뢰 파일 ①, 코드 ② `day_state.gd`가 가장 큰 겹침, 표 ③ `ROW_COUNT` 167 · `PAIRED` 11(`[lace_2, rival_milliner]` 빠짐) · T523 ① 네 표, 새 판의 규칙 ④ T553 · T557 · T559 ⑥, ⑤ T601 · 걷기 골든 안 움직임) · 115~120행(R09 묶음 — 의뢰 파일 ① 열여섯 + 져 주기 일곱의 `wrong_guard_suspicion = 0`, 코드 ②, 표 ③ `KIND_COUNT` 12 · `R08E_FILES` 8 + `R09F_FILES` 6 · `PAIRED` 12, ④ T551 "06 · 11 · 12의 늦은 단이 들면 새 단도 본다" · T545 ② `trigger_note` 빈 판 0, ⑤ 연습 목록의 시험 줄 15 → R10에서 20, 걷기 골든 안 움직임).
- **T601**(공용 · 이 가지 모두 `tests/counter_pages_tests.gd` 213~263행, 같은 꼴): 의뢰 · 이야기의 모든 사연을 `DialoguePages`(`scripts/commission/dialogue_pages.gd` `SOFT_MAX` 110 · `MAX_PAGES` 4)로 쪽을 나눠 **평균 넘김(쪽 수 − 1의 평균) 1.0~2.0**을 단언하고 `pagestat,한 쪽,두 쪽,세 쪽,네 쪽,평균`을 찍는다. 범위의 원본 결정 6012(110은 226개에서 평균 1.898로 굳음 — "범위 밖이면 `SOFT_MAX`를 10씩 옮겨 다시 잰다"), 공용 BACKLOG R10c-7(평균 2.000 — "사연을 늘리는 계획은 문단 길이를 먼저 세고, 자주 걸리면 6012대로").
- **꼴**: `docs/plans/098-act2-band.md` 2774 · 작업 0(82~88행 — `merge --no-commit --no-ff`, 문서는 메인 · 코드 칸은 구현자 · 골든은 `--ours`, 갈림), 보고서 `docs/reports/098-act2-band.md` 8~9 · 43~45행(충돌 열하나 · `scripts/` 충돌 0 · **자동 합침은 깨끗했는데 R08g T530이 이 가지의 무장 해제 판 넷을 잡음 → 공용 규칙의 값을 넷에 줌** · 구현자 두 번 · `ROW_COUNT`를 고쳤다는 보고와 파일이 달랐음), `docs/plans/073b-merge-095b-ottavia.md`.
- **바탕**: 113 마지막 트리 `check.ps1 -Full -Long` OK(k1-e9294ed — tests A 105 · B 112 · C 127 · D 94 · S1 5 · S2 4 = 447 ALL PASS, `storygold` · `storygold100` · `storygold500` same, storylong OK 3000, 상대 57 · 패턴 154 · UI 185). 공용 R10e 묶음 `-Full -Long` OK(k1-22961da — 상대 57 · 패턴 125 · UI 160).
- **이 계획을 쓰며 본 것**(이 가지 · 공용의 파일을 Grep): ① 공용이 바꾼 1막 의뢰 스물둘(위 ①의 열여섯 + R10c 다섯 + `bet_falls`)의 머리 줄 · 플래그 칸은 이 가지에서 2c67248 꼴 그대로다(`load_steps` 8, 사본 `_s1` · `_s2` 없음) — 이 가지 쪽 고침은 작업 0의 `git diff`로 다시 세지만 0에 가깝다. ② **이 가지에는 관중 앞에서 판 셋의 상대에 공용에 없는 늦은 단이 이미 있다**: `dojo_2` × 06의 `tier_7`(57일차) · `town_gown_3` × 12의 `tier_6`(55일차) · `relic_3` × 11의 `tier_6`(122일차, `sp6`에 `sweep = true`). T551 ③ · T542 · T541 ②가 "모든 단"을 돌므로 113a의 첫 `-Full`이 이 단들을 본다(2963 201행이 120의 몫으로 둔 것이 113a로 당겨짐). ③ 공용의 `chains/appeal_2` · `variants/draper_belt` · `raffaele_pond` 1행은 `load_steps=10format=3`(빈칸 빠짐) — 공용 check가 OK이니 Godot는 읽는다. 113a는 고치지 않고 알림에 한 줄.

## 목표와 범위

1. `story-113`이 공용 `main`의 끝(567e5be, 작업 0에서 다시 봄)을 merge commit 하나로 받는다 — 둘째 · 셋째 묶음의 조건 종류(관중 앞에서 · 밀착에서 끝내기 · 버릇을 부름 금지) · 게이지 판의 덧조건 · 덤 주문 · `success_flags` 문턱 · 연습 목록 시험 줄이 이 가지에서 돈다.
2. 두 갈래가 따로 늘린 수(ROW_COUNT · 의뢰 트리 수 · 표 · UI 장 수 · 테스트 목록)가 셈식대로 맞고, 합친 트리의 `check.ps1 -Full -Long`이 `CHECK: OK`다.
3. 1막 · 2막 장 첫날과 걷기 골든이 움직이지 않는다(움직이면 2970의 규칙).

범위 밖: **2막 판의 조건**(종류 · 과녁 · 덧조건 · 덤 주문 — 새 종류를 쓰는 판 0, `letter_4` · `boar_ribbon`의 금지도 그대로), 새 판 · 상대 · 단 · 사연 · 이야기, 새 번호 테스트(T467 그대로 — 0 기대), 공용 `main`에 넣기 · push. 고치는 것은 충돌 풀이 · 수 맞춤 · 2967 · 2969가 시키는 것뿐이다.

## 설계 결정

**2965. 113a의 꼴**(**메인이 대신 고름**, 되돌리기 쉬움 — 로컬 가지라 1a8f512로 돌아가면 끝): 공용 `main`의 끝을 `story-113`에 **merge**한다(rebase 아님 — 098 ccdd029 · 073b와 같은 꼴, 두 갈래의 커밋이 그대로 남아 뒤에 공용이 이 가지를 받을 때 같은 merge-base를 쓴다). 바탕은 1a8f512(113 끝, k1-e9294ed OK). 새 가지를 만들지 않고 `story-113`에서 하며, 공용 `main`과 공용 나무 `C:\godot\bravi`는 건드리지 않는다. 새 번호 테스트 0, 다음 빈 테스트 번호 T467 그대로.

**2966. 겹침의 지도와 푸는 규칙**(**메인이 대신 고름** — 예상 근거는 "근거"의 알림 문단들. 작업 0-4의 실제 목록이 이 표에 붙고, 붙지 않는 파일은 같은 종류의 줄을 따른다):

| # | 파일 | 이 가지 쪽 | 공용 쪽(2c67248 뒤) | 푸는 규칙 | 누가 |
|---|---|---|---|---|---|
| 1 | `docs/DECISIONS.md` | 2950~2964 등 끝에 더함 | 5144~5295 등 끝에 더함 | 두 덩이 모두 · 섞지 않음(공용 덩이 → 이 가지 덩이). 번호 겹침 Grep 0 | 메인 |
| 2 | `docs/PROGRESS.md` · `BACKLOG.md` · `HANDOFF_HISTORY.md` · `HANDOFF_BOARDS.md` | 끝 · 머리에 더함 | 끝 · 머리에 더함 | 두 쪽 모두. 같은 줄을 두 쪽이 고쳤으면(닫음 `~~` · 옮김) 두 고침을 한 줄에 | 메인 |
| 3 | `docs/HANDOFF.md` | 1행 머리 · "메인 스토리 묶음" 문단 · "규칙 갈래에게" 문단 | 1행 머리 · "규칙 갈래" 문단 · "스토리 갈래에게" 문단 | 1행은 두 머리를 한 줄로. 갈래 문단은 제 쪽 그대로, 알림 문단은 모두 남김 | 메인 |
| 4 | `CLAUDE.md` | 9장 ①(113까지) | 4장 · 9장 ② · 그 밖 | 공용의 요약 꼴 + 9장 ①만 이 가지 쪽. 작업 0-3에서 이 가지가 9장 ① 밖을 고쳤으면 그 줄만 낱말 단위로 | 메인 |
| 5 | `docs/rules/*.md`(`commissions` · `duel` · `day-and-reputation` · `workflow`) | 112b · 109 · 089 · 090 · 113의 구절 | R09 · R10의 구절 | 낱말 단위 세 갈래 합침(098 꼴) — 두 쪽 문장 모두 | 메인 |
| 6 | 그 밖의 문서(`assets/MANIFEST.md` 등) | | | 두 쪽 모두 | 메인 |
| 7 | `scripts/economy/day_state.gd` | 072 막간 · 089 `_expire_daily` · `_enter_closing` · 090 `_begin_day` 견습 덩이 · 견습 셈 | R09 `finish_duel` · R10 필드 둘 · `_begin_day` 두 줄 · 새 함수 여섯 · `finish_duel` 결과 사전 · `extra_state` | 두 쪽 모두. 같은 함수 안은 원래 자리 차례 그대로, 같은 이름의 새 함수 · 필드가 두 쪽에 있으면 멈추고 메인에게 | 구현자 ㄱ |
| 8 | `scripts/commission/commission_select.gd` | 109 `help_text`의 `elif` +3줄(2903) | R09 · R10(짧은 꼴 · 덤) | 두 쪽 모두. 109의 갈래는 "바탕이 `HELP_LINES`를 넘을 때만"이라 공용이 바꾼 줄 위에서 그대로 셈 | 구현자 ㄱ |
| 9 | `scripts/ui/help_book.gd` | 089 · 090 "가게" 줄 | R09 | 두 쪽 모두 | 구현자 ㄱ |
| 10 | `closing.gd` · `settlement.gd` · `counter.gd` · `reputation_rules.gd` · `economy_rules.gd` · `scripts/story/*` | 한쪽만 고친 것이 대부분 | | 충돌이 나면 7의 규칙 | 구현자 ㄱ |
| 11 | 위에 없는 `scripts/` 충돌 | | | 메인이 먼저 본다: 다른 함수 · 다른 줄이면 구현자 ㄱ, 같은 줄의 뜻이 부딪히면(한쪽 판정을 다른 쪽이 지움) 실제 합치기 전에 멈춤 → 2971 | 메인 |
| 12 | `tests/run_tests.gd` `TEST_FILES` · `tests/impact.psd1`(`TestChunks` · `Rules`) | 089 · 090 · 109 등 새 파일 | R09 다섯 · R10 셋 새 파일 | 줄 모두. `TestChunks`는 공용 표의 꼴에 각 파일을 제 쪽이 둔 조각으로 | 구현자 ㄴ |
| 13 | `tests/verify.ps1` · `run_duel_stats.ps1` · `duel_stats.gd` · `check.ps1` | 109 · 110 · 112b의 봇 걸음 · `-Long` | `r09*` · `r09i*` · `r10*` · `betx` · `--extra` | 인자 표 · `$scripts` 표 · 거름 · 선택 인자 모두 | 구현자 ㄴ |
| 14 | `tests/ui_shots.gd` · `run_ui_shots.ps1` | 장 목록 끝 · 머리 주석 · `$count` 175 | 장 목록 끝 · `$count` 160 | 공용 덩이 뒤에 이 가지 덩이, `$count`는 2968 ④ | 구현자 ㄴ |
| 15 | `tests/score_script_tests.gd` | 행 · `ROW_COUNT` 208 | 행 · `ROW_COUNT` 167 · `KIND_COUNT` 12 | 행 모두. 같은 의뢰의 행이 두 쪽에 다르게 있으면 공용 행(조건이 공용 쪽이다). 수는 2968 ① | 구현자 ㄴ |
| 16 | `tests/overlay_tests.gd` · `swap_mod_tests` · `swap_main_tests` · `pool_mod_tests` | `R08E_FILES` 16(111) | `R08E_FILES` 8 · `R09F_FILES` 6 · `R09G_FILES` · T523 ① 네 표 | 표 줄 모두, 이 가지 줄은 이 가지가 둔 표에. 수는 2968 ③ | 구현자 ㄴ |
| 17 | `tests/story_tables.gd` | `PAIRED` · `NEW_FACES` · `CROSSOVER` · `ACT_END_TALES` · `LATE_TIERS` · `DOOR_SLOTS` | `PAIRED` 12 → 11(`[lace_2, rival_milliner]`을 뺌) | 공용이 뺀 줄은 빼고 나머지는 모두 | 구현자 ㄴ |
| 18 | `tests/stage6_tests.gd`(`_w2_key` · `_w2_flags` · `_w2_rep`) | 101 · 111(차례 판은 첫 단계의 부위로) | R09f 5176 | 같은 함수 — 두 쪽 갈래를 한 함수에(공용 갈래 먼저, 이 가지 갈래는 공용이 다루지 않는 종류에만). T198이 판정 | 구현자 ㄴ |
| 19 | 나머지 테스트(`provoke_` · `sequence_` · `timed_tests`의 트리 수, `second_` · `counter_art_` · `stage_` · `audio_` · `chain_tests`의 이름 표, `practice_screen_` · `pattern_cell_` · `habit_` · `close_avoid_` · `flourish_` · `manuscript_` · `long_frame_` · `story_*`) | 각자 | 각자 | 목록 줄 모두, 수는 2968 ② | 구현자 ㄴ |
| 20 | `tests/golden/*.txt` | 이 가지 | (있으면) | `git checkout --ours` 뒤 2970 | 메인(명령) |
| 21 | `data/day_schedule.tres` | 날 · 장 · 이야기 · 소식 · `load_steps` 297 | (작업 0-3에서 봄 — 0 기대) | 두 쪽 줄 모두, `load_steps`는 2968 ⑤ | 구현자 ㄷ |
| 22 | 공용이 바꾼 1막 의뢰(R09 열여섯 · 져 주기 일곱 · R10c 다섯 · `bet_hand` · `bet_falls`) | 작업 0-3의 `git diff`(0에 가까움) | 조건 하위 자원 · 덧조건 · 덤 · 둘째 문단 · `partial_line` · `fail_line` · `load_steps` | **칸마다**: 조건 · 덧조건 · 덤 · 둘째 문단 · `partial_line` · `fail_line`은 공용, 이 가지가 고친 칸(첫 문단 · 해냄 줄 · 정산 한마디)은 이 가지, `requires_flags` · `excluded_flags`는 합집합, `load_steps`는 2968 ⑤ | 구현자 ㄷ |
| 23 | 112b의 excluded 사본 다섯(`milliner_hold_pre_mask` · `first_blood_usurer_pre_exam` · `clara_mask` · `clara_mask_s1_kept` · `_failed`) | excluded 더함 | (있으면) | 배열 합집합 | 구현자 ㄷ |
| 24 | `data/opponents/*.tres` | 늦은 단 · 15~17 | (R09의 상대 칸이 있으면) | sub_resource 모두, id가 겹치면 이 가지 쪽 id를 바꿈(쓰는 줄도), `load_steps`는 2968 ⑤ | 구현자 ㄷ |

까닭: 문서는 두 갈래의 기록이 모두 원본이라 고르지 않는다(098 · 073b의 꼴). 코드 · 표는 "두 쪽 모두 남김"이 기본이고, 같은 의뢰의 조건이 다르면 공용이 이긴다 — 공용의 조건 바꿈은 판 R10 · R11의 답을 거쳐 굳었고(공용 HANDOFF 116 · 119행), 이 가지는 그 1막 판의 조건을 고친 적이 없다(근거의 "본 것" ①).

**2967. 공용의 불변식이 이 가지의 판에 걸릴 때**(**메인이 대신 고름** — 자동 합침이 깨끗해도 테스트가 잡는 의미 겹침, 098의 T530 꼴. 두 트리를 도는 단언 — T517 ① · T523 ① · T530 · T537 ① · T541 · T542 · T545 ② · T551 · T553 · T557 · T559 ⑥ — 이 이제 이 가지의 2막 판 · 늦은 단을 본다):
- **(가) 값 칸 맞춤** — 공용 결정이 "그 종류의 판 모두"에 준 값(098의 `short_penalty`, R09b 져 주기의 `wrong_guard_suspicion = 0`, 끌어내기의 `trigger_note` 빈 판 0 같은 칸)을 이 가지의 같은 종류 판에도 준다. 조건의 종류 · 과녁 · 덧조건 · 문턱은 그대로라 "2막 판의 조건을 바꾸지 않음"(2961)에 들지 않는다. 글 칸(`trigger_note`)은 메인이 그 판 사연의 말로 쓴다. 파일마다 결정 줄에 한 줄 · 알림.
- **(나) 목록 · 표 단언**(이 가지의 판이 공용의 표에 없어서 실패) — 이 가지의 판을 그 표에 더한다(2968의 수에 든다).
- **(다) 조합 · 빈도 · 검술 단언**(T551 ③ · T542 · T541 ② · T553 · T557 · T559 ⑥ — 판의 조건이나 상대의 단을 바꿔야 풀림) — **데이터를 고치지 않는다.** 먼저 그 단언이 이 가지의 판이 만날 수 없는 경우까지 보는지 잰다 — **"만날 수 없음"은 데이터 규칙으로만 판정한다(v1.1 D1 · T1)**: 그 판의 이야기 `until_day`가 0보다 크고 걸린 단의 `from_day`보다 앞이거나, `until_day`가 0이면 그 판을 닫는 다른 규칙(`excluded_flags`가 막 끝에서 섬 · `ACT_END_TALES`가 닫음)을 이름으로 댈 수 있을 때만이다. 그런 규칙이 없으면 "만날 수 있음"이다(못 만난 이야기는 마감 없이 다시 선다 — `tale_line.gd` `is_unfinished`, commissions.md 51 · 55행). 113 storylong 로그의 최댓값은 보고서에 참고로만 적는다. **지금의 세 판 `dojo_2` · `town_gown_3` · `relic_3`은 모두 `until_day = 0`이라 만날 수 있음이다 — 셋 가운데 재주의 뿌리가 빠진 단이 하나라도 있으면 테스트를 좁히지 않고 2971 ②의 막힘이다.** 데이터 규칙으로 만날 수 없음이 서면 그 판은 그 단을 만나지 않는다 → 단언의 범위를 "그 판이 설 수 있는 날까지의 단"으로 좁히는 테스트 고침(공용 테스트 — 결정 한 줄 · 규칙 갈래 알림, 단언의 뜻은 그대로). 만날 수 있으면(예: 06 `tier_7` 57일차 × `dojo_2`) 113a는 고치지 않고 2971의 막힘 — 사용자 보고에 "그 단에 재주의 뿌리를 되살릴지(120의 몫을 당김) · 그 판의 recipe를 바꿀지(규칙 갈래)". 작업 0-7이 이것을 합치기 전에 미리 본다.

까닭: (가) · (나)는 공용 규칙을 이 가지의 같은 종류에 그대로 펴는 일이라 합치기의 몫이다(098이 같은 일을 했다). (다)는 판의 재미 · 검술을 바꾸는 일이라 113a의 폭(2961)을 넘는다.

**2968. 수의 셈식**(**메인이 대신 고름**): 두 갈래가 따로 늘린 수 v는 `v합 = v이 가지 + (v공용 − v바탕)`이다. v바탕은 `git show 2c67248:<파일>`, v공용은 `git show main:<파일>`에서 작업 0-5가 읽는다(공용이 지운 줄이 이 가지에 남아 있으면 그만큼 뺀다 — 17의 `PAIRED` 줄). 구현자가 고쳤다고 보고한 수는 메인이 파일을 Grep해 확인한다(098 보고서 45행 — 보고와 파일이 달랐다).
- ① `ROW_COUNT` = 208 + (167 − r바탕). `KIND_COUNT` = 공용 12(이 가지 행이 공용에 없는 종류를 더했으면 그 수만큼 — 작업 0-5에서 이 가지의 `KIND_COUNT`가 바탕과 같은지 봄).
- ② 의뢰 트리 수(`provoke_tests` · `sequence_tests` · `timed_tests` 각각, 그 밖에 같은 단언이 있으면 그것도) = 192 + (t공용 − t바탕).
- ③ `PAIRED` = p이 가지 + (11 − p바탕)(이 가지에 `[lace_2, rival_milliner]` 줄이 있으면 빼고 셈), `R08E_FILES` = 16 + (8 − e바탕), `R09F_FILES` · `R09G_FILES` · T523 ①의 나머지 표 = 공용 그대로(이 가지 줄 0 — 2967 (나)가 더하면 그만큼).
- ④ `run_ui_shots.ps1` `$count` = 175 + (160 − u바탕). check 요약의 UI 장 수 = 185 + (160 − u바탕)(이 가지의 175 · 185가 다른 까닭은 작업 0-5에서 한 줄로 적는다 — 요약의 수가 판정 기준).
- ⑤ `.tres` 1행 `load_steps` = ext_resource 수 + sub_resource 수 + 1(Godot 4 꼴 — 줄을 Grep으로 셈). `day_schedule.tres`는 297 + (공용 Δ — 0 기대).
- ⑥ 테스트 수 = 447 + (n공용 − n바탕), n = `git grep -c "\"id\": \"T" <커밋> -- tests`의 합. check 요약의 조각 수는 공용 `TestChunks` 꼴을 따르므로 조각마다가 아니라 합으로 견준다.
- ⑦ 상대 찍기 57 그대로, 패턴 = 154 + (125 − 패턴바탕)(0 기대). 연습 목록의 시험 줄은 공용 20 그대로(이 가지는 시험을 더하지 않음 — 이 가지의 연습 테스트는 `CommissionPick` 번호를 시험 수에서 셈한다).

**2969. T601의 고름 — 표인가 글인가**(**메인이 대신 고름**, 2961의 알려진 위험):
- **통과하면** 아무것도 고치지 않고 `pagestat,` 줄을 보고서에 옮긴다. 평균이 1.980을 넘으면 BACKLOG 113a-2 "113b~d · 116 · 117 · 119 · 122의 새 사연은 문단 110자 안 — 넘기는 계획은 이 결정을 다시"를 둔다.
- **실패하면** 넘친 넘김 수 E = (두 쪽 수 + 2 × 세 쪽 수 + 3 × 네 쪽 수) − 2 × 사연 수(평균 ≤ 2.0 ⇔ E ≤ 0)를 `pagestat,`에서 센다.
  - **(가) E ≤ 5 → 글 쪽**: 이 가지만 가진 2막 판(2막 장 · 연계 · 한 번뿐인 판 — 공용이 바꾼 1막 판 · 공용에도 있는 파일은 아님)의 문단 가운데 111~125자인 것 E개를 110자 안으로 줄인다. 넉 쪽 상한에 거둬진 글(문단 셋 이상)은 줄여도 쪽이 줄지 않으니 고르지 않는다. 덜어 내는 것은 꾸밈 · 되풀이 낱말뿐 — 뜻, 첫 문단의 버릇 귀띔, 조건 · 덧조건을 말하는 구절, 이름, T117(280자 · 문단 둘)은 그대로. **메인이 쓴다**(글이라 구현자에게 주지 않음), 판마다 전후 글자 수를 보고서에. C1b.
  - **(나) E > 5 → 표 쪽**: 6012가 적어 둔 절차 — `scripts/commission/dialogue_pages.gd` `SOFT_MAX` 110 → 120(평균이 1.0~2.0에 들 때까지 10씩, 한 번 기대). `counterfit` · `storyfit`이 OK여야 하고, 사연이 긴 카운터 장 셋을 sonnet 하위 에이전트로 눈 판정(말풍선이 넘치지 않음). UI 갈래 · 공용 파일이라 결정 한 줄 · 규칙 갈래 알림. 130에서도 범위 밖이면 2971의 막힘.
- 까닭: 넘친 몫이 작으면 이 가지 글이 상한을 넘긴 만큼만 되돌리는 것이 R10c-7이 스토리에 청한 길("문단 길이를 먼저 센다")이고 공용 화면 값을 건드리지 않는다. 몫이 크면 데이터 전체의 꼴이 바뀐 것이라 6012가 정해 둔 절차가 맞다. 둘 다 되돌리기 쉽다(글 커밋 하나 · 상수 하나). 5의 문턱은 메인이 한 자리에서 고칠 수 있는 글 수다.

**2970. 골든과 찍기**(**메인이 대신 고름**):
- **걷기 골든**(`storygold` · `storygold100` · `storygold500` · `storylong`): same 기대 — 공용은 두 묶음 모두 걷기 골든이 안 움직였고(걷기는 덧조건을 비우고 덤 주문을 고르지 않음), 이 가지의 2막 판은 공용의 새 칸을 쓰지 않는다. DIFF면 `tests/golden_day_diff.ps1`로 날 · 칸을 본다: 1막 · 2막 장 첫날(`walkchap` · `band,` · `bandact`)과 30일 창 줄(`walkratio2` · `walkgap2`)이 113과 같고, 다름이 평판 · 돈 · 플래그 칸뿐이며 공용 결정(R09e2 `success_flags` 문턱 5167 · R10 덤의 셈 등 — 번호를 댈 수 있어야)으로 설명되면 골든을 다시 쓴다(C2, 결정 한 줄). 장 첫날이 하나라도 움직이면 2971의 막힘(098 2774 · R1과 같은 선).
- **이벤트 골든**(`event_digest` — 상대 열일곱): same 기대(공용의 결투 코드는 새 칸이 없으면 한 줄도 다르게 돌지 않는다 — CLAUDE.md 3장의 관례). DIFF면 다시 쓰기 전에 다른 줄의 상대 · 단을 본다 — 공용 결정 번호로 설명되면 다시 쓰고(C2), 아니면 막힘.
- **찍기**(상대 57 · 패턴 · UI): 바탕 해시 견줌은 보고일 뿐(`run_ui_shots.ps1` 398행). 판정은 장 수(2968 ④ ⑦)와 `counterfit` · `storyfit` · `helpfit`이다. UI의 다른 장은 공용 화면 고침(덧조건 · 덤 · 관중 앞에서 HUD · 연습 목록 시험 줄)이 비친 것이라 받는다. 눈 판정은 2969 (나) 때만.

**2971. 커밋 · 갈림 · 되돌림**(**메인이 대신 고름**):
- 커밋: **C0** merge commit(충돌 풀이만 — 표시 0 · `git diff --check` 깨끗 · 첫 check에 Godot 파싱 오류 줄 0) → **C1** 수 맞춤 · 2967 (가) (나) → (**C1b** 2969 · 2967 (다)의 테스트 좁힘, 있을 때) → (**C2** 골든, 있을 때) → **C3** 문서. 메시지는 "113a C0: merge main 567e5be(R09a~R10e …)" 꼴.
- **막힘 → 되돌림**(2961 끝 줄): ① 합친 뒤 `-Full -Long`이 두 번 OK가 아님(C1 뒤 첫 번 · 구현자가 한 번 더 고친 뒤 두 번째 — 셋째는 없다) ② 2967 (다)에서 만날 수 있는 단이 걸림 ③ 2970에서 장 첫날이 움직이거나 설명 못 하는 이벤트 골든 다름 ④ 2966 11의 뜻이 부딪히는 `scripts/` 충돌 ⑤ 2969 (나)가 130에서도 범위 밖. 그때 `git log --oneline 1a8f512..HEAD`와 실패 줄을 보고서에 옮기고 `git reset --hard 1a8f512`(로컬 가지 · push 안 함 — ④는 시험 합치기에서 걸리니 `merge --abort`만), BACKLOG 113a-1 "공용 받기를 118 앞 따로 걸음으로 — 겹침 지도 · 실패 줄"(이 계획을 다시 쓰는 바탕), 113b는 이 가지의 새 종류 넷으로, 사용자에게 보고.
- 098처럼 어긋남이 작고 뚜렷하면(상수 · 표 줄 · 값 칸) ①의 두 번째 구현자를 부른다.

## 작업 목록

커밋 차례: 계획 → 작업 0(커밋 없음) → 작업 1(C0) → 작업 2(C1 · C1b) → 작업 3(`-Full -Long`, C2) → 작업 4(C3) → 끝. Godot를 돌리는 확인은 메인이 전경으로 돌리는 `check.ps1`뿐이다(verifier · playtester 없음 — 2969 (나)의 눈 판정만 sonnet 하위 에이전트, 장 경로를 넘김). 작업 0의 출력은 메인의 스크래치패드 `113a\`에 파일로 두고 요약만 읽는다.

| 작업 | 누가 | 대상 | 완료 확인 |
|---|---|---|---|
| **0-1** 바탕 | 메인 | `git -C C:\godot\bravi-096e2 status --short` · `rev-parse --abbrev-ref HEAD` · `rev-parse HEAD` | 빈 줄 · `story-113` · 1a8f512… |
| **0-2** 받을 끝 | 메인 | `git rev-parse main` · `git merge-base story-113 main` · `git log --oneline 2c67248..main` | 끝 = 567e5be(더 갔으면 `567e5be..main`을 적고 그 끝을 받음 — 새 커밋이 `scripts/` · `data/` · `tests/`를 고쳤으면 0-3~0-5를 그 끝으로) · merge-base = 2c67248(다르면 멈춤 — 셈식의 바탕이 틀림) |
| **0-3** 두 쪽이 고친 파일 | 메인 | `git diff --name-only 2c67248 main` > `theirs.txt`, `git diff --name-only 2c67248 story-113` > `ours.txt`, 교집합 `both.txt`. `git diff --stat 2c67248 story-113 -- <공용이 바꾼 1막 의뢰 · 2966 7~9 · 12~19 · 21>` | `both.txt`의 줄 수 · 이 가지 쪽 고침의 줄 수(2961 틀). 113 "알릴 파일"(253~257행)과 HANDOFF 18~38행의 파일이 `ours.txt`에 있음. `CLAUDE.md`의 이 가지 쪽 고침이 9장 ① 밖에도 있는지 |
| **0-4** 시험 합치기 | 메인 | `git merge --no-commit --no-ff main` → `git diff --name-only --diff-filter=U` > `conflicts.txt` → `git merge --abort` | `git status --short` 빈 줄. 충돌 파일마다 2966의 행 번호를 붙인 표 — 붙지 않는 `scripts/`는 2966 11로 판단(뜻이 부딪히면 여기서 멈춤 → 2971 ④) |
| **0-5** 바탕 수 | 메인 | 2968의 상수를 `git show 2c67248:<파일>` · `git show main:<파일>` · 이 가지 파일에서 Select-String — `ROW_COUNT` · `KIND_COUNT` · 트리 수 셋 · `PAIRED` 줄 · `R08E_FILES` 줄 · `$count` · 패턴 수 · 테스트 수 n | 셈식 표(값 · 합) — 작업 2의 기대값. 이 가지의 `$count` 175와 요약 UI 185가 다른 까닭 한 줄 |
| **0-6** 테스트 번호 | 메인 | `git grep -h -o "\"id\": \"T[0-9]*\"" <커밋> -- tests`를 main · story-113 · 2c67248에서 | 바탕에 없던 번호 가운데 두 쪽에 다 있는 것 0(있으면 이 가지 쪽을 T467부터로 — 088b의 T523 → T441 꼴, 결정 한 줄) |
| **0-7** 늦은 단 미리 보기(2967 (다)) | 메인 | 이 가지 `data/opponents/opponent_06.tres` `tier_7` · `opponent_12.tres` `tier_6` · `opponent_11.tres` `tier_6`의 `attacks`에 든 뿌리를 Grep — 06(`dojo_2` recipe `feint` · `habit` · `head`): `feint = true`(뿌리 또는 `chain` 걸음) · `is_big = true`, 12(`town_gown_3` `part` · `cover` · `lunge`): `cover_columns` · 방심(공용 `flourish_tests.gd`의 `_tier_can` `lunge` 갈래), 11(`relic_3` `sweep` · `head` · `habit`): `sp6`의 `sweep` · `is_big`(이 계획을 쓰며 봄 — 있음). 버릇은 상대 단위 | 세 단 모두 뿌리가 있음 → 진행. 빠진 것이 하나라도 있으면 — 세 판은 `until_day = 0`이라 "만날 수 있음"(2967 (다), v1.1) — 테스트를 좁히지 않고 작업 1 전에 멈춤(2971 ②). storylong의 날은 보고서에 참고로만 |
| **0-10** 바뀐 1막 판 × 이 가지의 글(v1.1 D2) | 메인(재기는 sonnet 하위 에이전트에 맡겨 표만 받음) | 공용이 조건 · 둘째 문단을 바꾼 1막 연계 판 열하나(공용 HANDOFF 85 · 116 · 119행 — `veteran_1` · `dyers_1` · `appeal_2` · `town_gown_3` · `relic_3` · `dojo_2` 등)마다 `git show 2c67248:<판>` / `git show main:<판>`으로 조건의 바뀜(종류 · 과녁) 표. 그다음 `ours.txt`에서 이 가지에만 있는 의뢰 · 이야기 · 소식 글(2막 사본 S1 / S2 · `requires_flags`로 그 판의 `knot.*` · 연계 표시를 무는 뒷판 · 2막 소식)과 2966 22가 이 가지 쪽으로 남기는 칸(첫 문단 · 해냄 줄 · 정산 한마디)에서 그 판을 떠올리는 구절(상대 이름 · 의뢰인 이름 + 옛 조건의 말)을 Grep | 어긋남 표. 0이면 보고서에 "0". 있으면 **113a에서는 글을 고치지 않고** BACKLOG 113a-3("어긋난 글 목록 · 맡을 계획 113b~d 또는 120")에 올리고 보고서 · 사용자 보고에 적음. 2966 22의 이 가지 쪽 칸이 새 조건과 맞지 않으면 그 칸만 공용 쪽을 따름(완료 기준 4의 예외로 적음). 이 걸음은 합치기를 막지 않는다 |
| **0-8** T601 바탕 | 메인 | 113 마지막 check(k1-e9294ed)의 tests 로그(`%TEMP%\bravi-check\` 아래 — 113 계획 12행의 로그 폴더 꼴)에서 `pagestat,` Grep, 공용 R10e(k1-22961da)도 있으면 | 두 줄(없으면 "없음" — 합친 뒤 첫 check에서) |
| **0-9** 불변식 후보(2967 (가) (나)) | 메인 | `ours.txt`의 새 의뢰 가운데 끌어내기 판(`provoke_condition`)의 `trigger_note`, 져 주기 판의 `wrong_guard_suspicion`, 덧조건 판이 2966 16의 표에 있는지 Grep | 후보 목록(작업 2에서 실패 줄과 견줌) |
| **1** 합치기 · 충돌 풀이 → **C0** | 메인 + 구현자 ㄱ · ㄴ · ㄷ | `git merge --no-ff --no-commit main`. 문서(2966 1~6)는 메인. 코드(ㄱ: 7~11) · 테스트 · 도구(ㄴ: 12~19) · 데이터(ㄷ: 21~24)는 구현자를 묶음마다 새로(Sonnet) — 지시문에 파일 · 충돌 표시 줄의 범위(`^<<<<<<<` · `^=======` · `^>>>>>>>`를 메인이 Grep한 줄 번호) · 그 행의 규칙만 넘기고, Edit로만 고치고 다시 읽지 않으며 git · Godot는 돌리지 않는다. 수(2968)는 이 단계에서 맞추지 않아도 됨. 골든(20)은 `git checkout 1a8f512 -- tests/golden/` | 충돌 표시 Grep 0 · `git diff --check` 깨끗 · `git status`에 `U` 0 → `check.ps1 -Turn story113 -Budget 450`(고른 것) 한 번 — Godot 파싱 · 로드 오류 줄 0이면 C0 커밋(테스트 실패 줄은 작업 2로) |
| **2** 수 맞춤 → **C1**(· **C1b**) | 구현자 ㄴ(· ㄷ) + 메인 | 작업 1 check의 `fail:` 줄마다: 2968의 수(0-5의 표), 2967 (가) (나). 2967 (다) · T601은 메인이 2967 · 2969대로 | 메인이 상수를 Grep해 0-5의 합과 같음 → `check.ps1 -Turn story113 -Budget 450` `CHECK: OK` → C1. 2969 · 2967 (다)의 고침은 C1b |
| **3** 전체 확인(· **C2**) | 메인 | `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-096e2\tests\check.ps1 -Turn story113 -Full -Long -Budget 450`(`PARTIAL`이면 같은 명령) | 완료 기준 1~3. 골든 DIFF는 2970, 실패는 구현자 한 번 더(2971 ①) |
| **4** 문서 → **C3** | 메인 | `docs/DECISIONS.md` 2965~2971(+ 실행 줄), `docs/PROGRESS.md` 끝, `docs/BACKLOG.md`(113a-1 · 113a-2는 날 때만, 2967 (다)의 남은 것), `docs/HANDOFF.md`(스토리 문단 "113a 끝 — 다음 113b" · "규칙 갈래에게" 새 문단 — 아래 절, 앞 문단은 `HANDOFF_HISTORY.md` 머리로), `CLAUDE.md` 9장 ①에 "113a(공용 `main` 567e5be 받기) 끝" 한 구절, 로드맵 097의 113a 줄에 "끝", 보고서 `docs/reports/113a-merge-shared-main.md`(충돌 표 · 셈식 표 · `pagestat` · 2967의 고침 목록 · 골든) | Grep으로 각 줄이 섬 |
| **끝** | 메인 | 작업 3과 같은 명령 | `CHECK: OK`(문서만 바뀐 트리면 작업 3의 열쇠 그대로 · 바뀐 경로 0). 커밋 뒤 HANDOFF 1번 "다음은 113b" |

- **검토 권고(v1.1 — 차단 아님, 실행에서 따름)**: ① 골든은 `git checkout --ours`가 아니라 `git checkout 1a8f512 -- tests/golden/`(공용만 바꾼 골든도 이 가지 판으로) ② `run_ui_shots.ps1`의 `$count`(이 가지 175 · 요약 185)가 0-5에서 낡은 값으로 드러나면 셈식을 잇지 말고 요약의 수로 맞춤(완료 기준 2의 `$count`는 그 값) ③ 0-3에 `git diff --name-status -M 2c67248 main` — 공용이 지우거나 이름을 바꾼 의뢰 · 상대 파일을 이 가지의 `day_schedule.tres` · tales · story 표가 가리키는지 ④ C0의 문에 check.ps1 표 검사 통과(exit 2 아님)와 첫 check 뒤 추적 안 된 `.uid` · `.import` 0(있으면 C0에 넣음) ⑤ 2966 18의 공용 쪽 `_w2_key` 갈래는 R09g 5193 ⑥ 보고서의 "2967 고침 목록"에 (가)로 바뀌는 2막 져 주기 사본 넷(`throw_bet_pre_act2` · `throw_bet_s2` · `throw_match_pre_act2` · `throw_match_s2` — `wrong_guard_suspicion` 5 → 0, 결정 5121)의 채점 변화를 "2막 판의 플레이가 바뀌는 유일한 곳"으로 따로 적음.

## 완료 기준

1. **합친 트리 `check.ps1 -Full -Long` → `CHECK: OK`**: tests 합 = 447 + (n공용 − n바탕)(2968 ⑥) ALL PASS, 새 번호 테스트 0. `storygold` · `storygold100` · `storygold500` "(vs base: same)"(또는 2970의 C2 뒤 same), `storylong: OK (STORY WALK OK 3000, error lines 0)`. 상대 찍기 57 · 패턴 154 + Δ(2968 ⑦) · UI 185 + (160 − u바탕)(2968 ④) OK.
2. **수가 셈식과 같다**: `ROW_COUNT` · `KIND_COUNT` · 트리 수 셋 · `PAIRED` · `R08E_FILES` · `$count` · `day_schedule.tres` `load_steps`가 0-5의 합과 글자까지 같다(메인 Grep).
3. **merge가 섰다**: `git log --merges -1`이 C0이고 부모 둘이 1a8f512 · main 끝. `git merge-base story-113 main` = main 끝. `git diff main story-113 -- data/commissions/chains/<공용이 바꾼 1막 판>`에 조건 하위 자원의 다름 0(2966 22 — 공용이 이김).
4. **2막 판의 조건이 그대로**: `git diff 1a8f512 story-113 -- data/commissions`에서 이 가지만의 2막 판 파일의 다름이 2967 (가)의 값 칸 · 2969 (가)의 글뿐(조건 종류 · 과녁 · 덧조건 · `extra_order` 줄 0). 예외(v1.1 D2): 0-10이 찾은 2966 22의 칸을 공용 쪽으로 따른 것 — 보고서에 칸마다 적음. 0-10의 어긋남 표가 보고서에 있다(0이면 "0").
5. **`pagestat`** 줄이 보고서에 있고 평균 ≤ 2.000.
6. **공용 `main` · 원격은 그대로**: `git rev-parse main` = 0-2의 값, push 0.

## 규칙 갈래에 알릴 파일

- 113a는 공용 `main`(0-2의 끝)을 `story-113`에 merge했다 — 공용이 이 가지를 받을 때 merge-base가 그 끝이 되어 R09 · R10의 겹침은 다시 풀지 않는다. 합친 트리의 수(2968 — `ROW_COUNT` · 트리 수 · `PAIRED` · `R08E_FILES` · UI 장 수 · 테스트 수)가 다음 합침의 바탕이다.
- 이 가지가 공용 파일에 남긴 것(있을 때만 — 보고서가 원본): 2967 (가)의 값 칸을 준 이 가지의 판(공용 판 0), 2967 (다)로 범위를 좁힌 공용 테스트, 2969 (나)의 `SOFT_MAX`, 2966 18의 `_w2_key` 한 함수.
- 공용 쪽에서 본 것: `chains/appeal_2` · `variants/draper_belt` · `raffaele_pond` 1행 `load_steps=10format=3`(빈칸 빠짐 — 113a는 고치지 않음). 06 `tier_7` · 12 `tier_6` · 11 `tier_6`이 T551 · T542 · T541 ②에 든다(0-7의 결과).
- HANDOFF의 "규칙 갈래에게" 새 문단 하나(위 셋).

## 위험

- **R1 의미 겹침**(098 T530 꼴): 자동 합침이 깨끗해도 두 트리를 도는 단언이 이 가지의 판을 잡는다 → 2967. (다)가 나면 막힘이라 0-7 · 0-9로 미리 본다.
- **R2 `day_state.gd`**: 공용이 "가장 큰 겹침"이라 한 파일이고, 이 가지도 072 · 089 · 090에서 같은 함수(`_begin_day` · `_enter_closing`)를 고쳤다. 공용 쪽 "겹치는 줄 0"은 2c67248 기준이라 이 가지 줄과의 겹침은 모른다. `apprentice_tests` · `extra_order_tests` · `day_tests`가 판정한다.
- **R3 골든이 움직인다**: `success_flags` 문턱(5167)이 이 가지 2막의 반반 손 플래그를 바꿀 수 있다 → 2970.
- **R4 T601**: → 2969.
- **R5 공용이 더 갔다**(R11이 들면): 0-2가 끝을 다시 정하고 0-3~0-5를 그 끝으로. 새 커밋이 큰 코드면 겹침 지도가 커진다 — 표에 안 붙는 `scripts/` 충돌은 2966 11.
- **R6 테스트 시간**: tests가 늘어 `tests wall`(113 95초)이 오른다. `-Budget 450`이 모자라 `PARTIAL`이면 같은 명령으로 잇는다(캐시).

## 사용자 결정 필요

없음 — 막는 것이 없다. 2971의 막힘이 나면 그때 보고한다(합치기를 되돌리고 113b로).
