# 보고서 096d — 늦은 단 ㄱ 첫째: 브루노 8단 · 로렌초 7단과 그 까닭 (2026-12-09)

계획 `docs/plans/096d-late-tiers-bruno-lorenzo.md` v2, 결정 2579~2592. 가지 `story-096d`(096c2 끝 위). 커밋: 계획 v2 `a2d19f5` · 0c `4afb5d4` · C1 `19313c3` · C3(이 문서).
검토 2라운드: design 1회 REVISE(D1 — 둘째 예비가 뛰어들기 포즈와 같아 배운 대응이 벌받음 · D2 — `legs_only_s1_failed` 첫 문단이 부분 손에 거짓) → v2 APPROVE, tech 1회 APPROVE(비차단 `town2naive` · `town2low` 받음) → v2 APPROVE(비차단 — routes 줄의 판 수는 앞 stat 줄, 받음). 최종 APPROVE/APPROVE. D1은 갈래 (b) — 새 포즈 `pose_draw_tell`, 길 이름 "거두어 찌르기".

## 1. 한 일

- **로렌초 7단**(`data/opponents/opponent_03.tres`, 33일차부터): 길 "거두어 찌르기"(`attack_dive_draw` · `_copy`), 걸음 `step_dive_draw`(예비 1.0), 새 포즈 `pose_draw_tell`(arm 60 · sword 20 · lean 0 — 칼을 가슴께로 거두어 세운 몸), 뿌리 `attack_dive_h3_v7`, `tier_7`.
- **브루노 8단**(`data/opponents/opponent_02.tres`, 53일차부터): 길 "둘레 휩쓸기"(`sweep_round` · `sweep_round_up`), 걸음 `sweep_return_top_mid` · `sweep_return_low_mid`, 뿌리 `pattern_sweep_t8`(무게 2), `tier_8`.
- **까닭**: `chains/veteran_4` · `chains/dojo_4` 정산 한마디 셋씩(`dojo_4`에 `success_flags ["dojo_kept"]`), `variants/legs_only` · `first_blood_usurer`에 `excluded_flags`, 새 사본 넷 `legs_only_s1_kept` · `_s1_failed` · `first_blood_usurer_s1_kept` · `_s1_failed`. 날 파일 서른일곱(꼬리 열셋 · 머리 스물넷, 사본 124칸).
- **표 · 명단**(테스트 함수 0줄 · `scripts/` 0줄): `tests/story_tables.gd`(`LATE_TIERS` · `RECURRING_STEPS`), `week2_frame_tests.gd` · `style_tests.gd`(`FROM_DAYS`), `chain_tests.gd`(`CHAIN_KEPT`), `story_tests.gd`(`kept_marks`), `score_script_tests.gd`(T490 50줄), 명단.
- **골든**: 100일 셋 · 500일 · OLD14 42일 셋 쓰기(`story_walk_42`만 바뀌고 `tale_walk_42` 둘은 그대로), 이벤트 골든 02 · 03 여덟 줄.
- **노트 넷**(`docs/story/characters.md`): 브루노 · 로렌초 S1 〔판〕, 오르솔라 · 비토리오 나오는 판.
- **문서(C3)**: `docs/DECISIONS.md`(계획 096d 절), `docs/story/characters-audit.md`, `docs/rules/duel.md`(59 · 106 · 108 · 118행), `docs/rules/commissions.md`, `docs/BACKLOG.md`(096d-1~5), `docs/HANDOFF_BOARDS.md`(볼 거리), `docs/plans/091-long-run-roadmap.md`, `docs/PROGRESS.md`, `CLAUDE.md` 9장, `docs/HANDOFF.md` · `docs/HANDOFF_HISTORY.md`.

## 2. 확인한 것 / 못 한 것

- **단 셈**(사다리 없음): 02 길이 2.8초 · 걸음 간격 0.6 · 타격 4 · 읽을 양 55 → 73. 03 길이 2.2초 · 간격 1.0 · 타격 2 · 읽을 양 33 → 51. T113 · T427 · T116 OK(고유 하나만 다름), 막는 법 칸 5줄 안. 끝 단을 박은 단언 0.
- **글자 수**: 사연 `legs_only_s1_kept` 214(132) · `_failed` 191(108) · `first_blood_usurer_s1_kept` 184(127) · `_failed` 173(129) — T117(280자 · 문단 둘) 안. 정산 한마디 `veteran_4` 48 · 46 · 51, `dojo_4` 51 · 52 · 52(한도 56).
- **확인 ①**(트리 `524f2dd`, `-Bots` 여덟, `opponent_03` 때문에 Full): fast 332 PASS(A 76 · B 86 · C 86 · D 84) · stats 9 PASS · smoke · counter · 상대 찍기 57 · 패턴 125 · UI 152 OK · 봇 여덟 OK. fail은 `storygold`(35째 줄) · `storygold100`(38째 줄) — 골든 쓰기 전, 기대대로.
- **V1 걷기**: RESULT OK, 바탕과 다름 0.
- **V1 골든**: 일곱 쓰기 OK. 처음 다른 날 — `story_walk_100` 32(키 106) · `tale_walk_100` · `_nostory` 33(114) · `story_walk_500` 32(791) · `story_walk_42` 35(4) · `tale_walk_42` 둘은 그대로. 다른 칸은 단 표기(03 6 → 7 33일차~, 02 7 → 8 53일차~) · 사본 이름(`first_blood_usurer` 33~ · `legs_only` 53~) · `dojo_kept`(32~)뿐, 돈 · 평판 · 싸운 수 같음. 이벤트 골든 쓰기 전 OK 56 skipped 8(02 · 03 여덟), 쓴 뒤 OK 56 skipped 0. `golden_day_diff.ps1`이 42일 셋을 이름 목록에 두지 않아 verifier가 일회용 사본으로 돌림(BACKLOG 096d-3).
- **V2 봇 표**(V0 → 새):

| 단계 | 줄 | 평균 판 길이(초) | 시간 초과 | 해냄 수 | 판당 수 |
|---|---|---|---|---|---|
| `tierclean` | 02 | 90.5 → 89.5 | 0 → 0 | — | 둘레 1.1 |
| `tierclean` | 03 | 71.3 → 72 | 0 → 0 | — | 거두어 1.8 |
| `tierwrong` | 02 | 68.8 → 59.8 | 0 → 0 | — | 둘레 0.95 |
| `tierwrong` | 03 | 51.7 → 46.7 | 0 → 0 | — | 거두어 1.45 |
| `town2` | 03 | 23 → 23.6 | 0 → 0 | 52 → 54 | 거두어 0.53 |
| `town2wrong` | 03 | 23 → 23.6 | 0 → 0 | 52 → 54 | 거두어 0.53 |
| `town2naive` | 03 | 21.5 → 23 | 0 → 0 | (52 → 52, 대조) | 거두어 0.5 |
| `town2low` | 03 | 22.3 → 22.8 | 0 → 0 | (55 → 53, 대조) | 거두어 0.53 |
| `wed2` | 03 | 55.8 → 60.2 | 0 → 0 | 54 → 57 | 거두어 1.65 |
| `wed2wrong` | 03 | 39.5 → 38.8 | 0 → 0 | 18 → 12(V0 − 6, 경계 안) | 거두어 1.05 |

  띠: ② ③ 모두 안, ①의 "V0 + 15초 이하"도 모두 안. ①의 절대 바닥 30초는 `town2` 계열 넷이 밖(21.5~23초)이나 V0도 같은 수준이라 이 계획이 만든 것이 아님 — 사다리(C2) 없음, BACKLOG 096d-4. 판당 수는 모두 0.5 이상(둘레는 02 줄에서 0.95~1.1이라 W3 덧걸음 불필요로 보이나 판당 1 안팎이니 볼 거리).
- **P1**(sonnet 눈 판정): 둘레 휩쓸기 고리 넷 · 마름모 길이 다 보이고 마지막 고리가 첫 고리 · HUD와 겹치지 않음(번호가 배너 글자에 살짝 닿음 — 경미). 거두어 찌르기 고리 둘 다 보임(첫 번호가 배너에 가림, 둘째 고리가 내 칼 가드와 반쯤 겹침 — 경미, 기존 찍기의 겹침 줄 55와 같은 종류).
- **확인 ③**: 트리 `47679f1`(문서 뒤, 자리 표 수 고치기 전)에서 `check.ps1 -Turn story-096d -Budget 450` → `CHECK: OK`(PARTIAL 한 번 뒤 캐시로 이어 감, opponent_03 때문에 전부 고름) — fast 332 · stats 9 · smoke · counter · storygold · storygold100 · 상대 찍기 57 · 패턴 125 · UI 152 OK. `INFO T424` bruno 9 · lorenzo 11 · orsola 9 · vittorio 9(오르솔라 · 비토리오는 사본 줄로 7 → 9, 자리 표에 옮김).
- **못 한 것**: **둘째 예비 포즈(㉠~㉣)는 확인 못 함** — 패턴 찍기는 첫 예비만 찍고 상대 찍기(57장)는 고정 상태라 둘째 예비 장이 없다(BACKLOG 096d-5). 손맛(33일차 로렌초 · 53일차 브루노 판, 뛰어들기를 막은 뒤 둘째가 "고리의 칸을 막아라"로 읽히는가 — 사용자가 직접). playtester 0.

## 3. 설계 문서와 다르게 한 것

- 없음에 가깝다. 계획의 v2 대로. 사다리(C2)는 쓰지 않았고(밖이던 것은 V0과 같은 수준의 `town2` 바닥 하나뿐 — 이 계획이 만든 것이 아님), 둘째 예비 포즈의 눈 판정은 찍기가 없어 못 했다(물러남 `pose_thrust_tell`은 쓰지 않음, 포즈는 값의 차이가 커 그대로).
- `golden_day_diff.ps1`이 OLD14 42일 셋을 이름 목록에 두지 않아 verifier가 일회용 사본으로 견줌.

## 4. 사용자가 결정할 것

- 없음(묶음 범위 안, 모두 메인이 대신 고름 · 임시). 손맛 판은 `docs/HANDOFF_BOARDS.md`의 볼 거리(둘레 휩쓸기 · 거두어 찌르기가 예비 동작으로 읽히는가, 둘째 예비 포즈가 뛰어들기와 헷갈리지 않는가, `town2` 계열 판 길이 30초 아래, 둘레가 판당 1 안팎이라 충분히 보이는가).

## 5. 다음

- **096d2**: 06 베아트리체 · 07 굴리엘모의 늦은 단 — 작업 0에서 판 R5c의 답이 났는지 · 공용에 든 06의 값을 읽고, 아직이면 07을 먼저 하거나 06을 096e 앞까지 미룬다. 그 뒤 096e(05 · 08 · 11~14), 096e의 문서 커밋 앞에 `-Full`.
