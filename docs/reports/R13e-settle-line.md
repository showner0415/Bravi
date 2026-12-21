# 보고서 R13e — 정산의 한마디가 그 순간을 짚기 (2026-12-21)

계획 `docs/plans/R13e-settle-line.md` v1.1 · 가지 `R13e-settle-line` · 결정 5426~5430 · T592 · T593 · T594 · 커밋 계획 bf3819d → C1 77130f6

## 1. 한 일

- **틀**: 새 `scripts/commission/moment_line.gd`(`MomentLine` — 열쇠 여덟 · 구간 둘 · 칸 `key` · `band` · `part` · `count` · `line`)와 `Commission.moment_lines` · `Commission.moment_words`. 칸이 빈 판은 한 줄도 다르게 돌지 않는다.
- **정산**: `DayState.finish_duel`이 가산 블록 뒤에서 결과 사전에 `moment_key` · `moment_line`을 싣고(칸이 빈 판은 열쇠 0, 덤을 놓쳐 반쯤이 된 판은 안 실음, 0점은 `fail_line` 그대로), `Settlement.reaction_words`가 `moment_line`을 먼저 쓴다. 돈 · 충족도 · 평판 · 해냄 플래그 0줄.
- **연습 결과판**: 순간 줄이 섰을 때만 내역 끝 "결투 시간" 앞에 「…」 한 줄(`ResultPanel.show_client_words`, 하루 모드는 `duel_scene`이 끔).
- **줄을 얹은 판 일곱**: `feather_cut` · `first_blood` · `variants/first_blood_pre_gown`(first_blood와 같은 둘) · `throw_match` · 시험 판 `r13d_intent_hat` · `r13d_intent_spread` · `r13d_intent_big`. 글꼴 셈 높이는 일곱 판 모두 23(한 줄, 상한 64).
- **줄 열둘**(35~49자, 상한 56):

| 판 | 열쇠 | 글자 수 | 글 |
|---|---|---|---|
| `feather_cut` | ONLY_PART(모자) | 44 | 정말 모자 말고는 한 군데도 안 건드리셨다면서요? 그 사람 체면만 구겨졌겠어요. |
| `feather_cut` | BIG_FINISH | 42 | 크게 휘두른 틈에 깃털을 잘랐다면서요? 그때를 노리라던 말, 들어 주셨네요. |
| `first_blood`(사본 같음) | UNTOUCHED(3) | 42 | 그자 칼이 당신 옷깃 하나 못 스쳤다더군. 그런 솜씨면 장날에 또 부르겠소. |
| `first_blood`(사본 같음) | PARRIED(1) | 41 | 그자 칼을 받아넘기는 걸 장터 사람들이 봤다더군. 한동안 그 얘기뿐이겠소. |
| `throw_match` | FELL_GUARDING | 43 | 막다가 밀려 맞으신 걸로 다들 봤대요. 오라버니는 제 힘으로 이긴 줄 알아요. |
| `throw_match` | FELL_ATTACKING | 40 | 같이 칼을 내다 한발 늦으신 걸로 보였대요. 오라버니는 그 얘기만 해요. |
| `r13d_intent_hat` | INTENT_DONE | 49 | 칼끝이 거의 모자에만 닿았다면서요. 그 사람 체면만 구겨졌겠네요. 약속대로 더 얹었어요. |
| `r13d_intent_hat` | BIG_FINISH | 38 | 크게 휘두른 틈에 깃털을 잘랐다면서요? 그 사람 얼굴이 볼만했겠어요. |
| `r13d_intent_spread` | INTENT_DONE | 49 | 세 군데를 스치고서야 피를 냈다더군. 구경꾼들이 혀를 내둘렀소. 약속대로 더 쳐 드렸소. |
| `r13d_intent_spread` | UNTOUCHED(3) | 35 | 그자 칼끝이 옷깃 하나 못 건드리고 피만 흘렸다더군. 깔끔하오. |
| `r13d_intent_spread` | INTENT_KEPT_LOW(반쯤) | 44 | 세 군데를 스쳤다는 얘긴 들었소. 허나 얼굴은 건드리지 말랬잖소. 값은 깎겠소. |
| `r13d_intent_big` | INTENT_DONE | 44 | 그 큰 칼질이 헛돈 틈에 무너뜨리셨다고요. 아껴 두라던 대로예요. 더 얹었어요. |

- **시험**: 새 `tests/moment_tests.gd` — T592(틀: 칸이 비면 그대로 · 열쇠 여덟 · 같은 100점 다른 말 · 돈 0줄) · T593(데이터 · 말 규칙 · 반증 넷) · T594(화면: 정산 말풍선 · 연습 결과판 · 하루 모드는 끔). T591은 칸 지운 사본으로. UI 장 `settle-moment-feather` · `settle-moment-first`.
- **바뀐 파일**(`git show --stat 77130f6`, 20개, +902 −10): `data/commissions/{feather_cut,first_blood,throw_match}.tres` · `data/commissions/variants/first_blood_pre_gown.tres` · `data/trials/r13d_intent_{big,hat,spread}.tres` · `scripts/commission/commission.gd` · `scripts/commission/moment_line.gd`(+`.uid`) · `scripts/duel/duel_scene.gd` · `scripts/duel/result_panel.gd` · `scripts/economy/day_state.gd` · `scripts/economy/settlement.gd` · `tests/impact.psd1` · `tests/intent_tests.gd` · `tests/moment_tests.gd`(+`.uid`) · `tests/run_tests.gd` · `tests/ui_shots.gd`.
- **합칠 때**: 스토리 가지(`story-120`)는 갈림점 뒤로 첫날 셋 `.tres` · `duel_scene.gd` · `result_panel.gd` · `settlement.gd`를 안 고쳤다 — 칸 · 블록 · 줄 더하기라 줄 단위로, `moment_tests.gd`의 표와 `impact.psd1` 두 줄.
- **판 R17에 넘길 것**: ④ 연습에서 첫날 깃털을 모자만 스쳐 / 팔을 스쳐 / 큰 칼질 틈에 끝내 보고 결과판 끝 「…」 줄이 갈리는지, hat 시험 판에서 뜻대로 해냈을 때 그 줄이 "왜 더 받는지"를 알렸는지(순간 줄이 안 서는 길은 결과판에 손님 말이 없다 — 물음 글에 적는다).
- 문서: `docs/DECISIONS.md`(5426~5430) · `docs/rules/commissions.md`("순간의 한마디" 절) · `docs/BACKLOG.md`(R13e-1~3) · `docs/PROGRESS.md` · 이 보고서.
- 검토 2회(1회차 design REVISE D1 · tech APPROVE → 메인이 고침 → 2회차) · 최종 design APPROVE · tech APPROVE.

## 2. 확인한 것 / 못 한 것

- `check.ps1` OK `k1-f671d59` — 테스트 480 전부 PASS · 걷기 골든 same · UI 173 same + 새 장 둘. 덤 놓침 단언을 고친 뒤 `-Full` OK `k1-0f94b34`(R13f의 믿는 바탕).
- PNG 넷(`settle-moment-feather` · `settle-moment-first` · `settle-intent` · `duel-intent-result`) sonnet 눈 판정 통과 — 말풍선은 모두 한 줄, 겹침 없음.
- 봇 걸음 · `-Long`은 안 돌림(판정 · 날 목록 · 돈 0줄).
- 못 한 것: 창에서의 손맛(줄이 실제 손을 짚었는지 — 판 R17 ④), 열쇠가 실제 플레이에서 얼마나 자주 서는지(봇으로 안 잼).

## 3. 설계 문서와 다르게 구현한 부분과 이유

1. 열쇠 enum의 이름이 계획의 `Key`가 아니라 `MomentLine.Moment` — `Key`는 엔진 전역 enum이라 파스 오류.
2. 계획은 UI에서 `settle-intent` · `duel-intent-result` 둘이 "다름"이라 했으나 UI 찍기의 글 기록은 same으로 나왔다 — 말풍선 · 결과판 내역 글이 기록 줄에 안 실리기 때문. 바뀐 화면은 PNG 눈 판정으로 확인(BACKLOG R13e-2).
3. `.tres`의 `moment_lines` 줄은 `[resource]`의 끝이 아니라 `script` 줄 바로 뒤.
4. T592 ④의 덤 놓침 단언은 구현자가 조건부(상태가 안 만들어지면 통과)로 써서, 메인이 사본의 덤을 맞음 금지 -40으로 바꿔 반쯤 구간을 실제로 만들고 단언하게 고쳤다. T594 ④(하루 모드 결투 씬)는 빼지 않고 넣었다.

## 4. 사용자가 결정해야 할 것

없음. (판 R17 ④의 손맛 물음은 R13f 뒤 판이 열릴 때 묻는다.)

## 5. 다음 작업 제안

R13f(첫 닿음 틀 — T595~T597). 그 뒤 판 R17이 열린다. 로드맵 E3의 "첫 닿음이 어긋난 75점 판의 아쉬움"은 이 틀에 열쇠 하나(가칭 `OPENING_MISSED`, SUCCESS 구간)를 더하는 길이 있어 R13f가 고른다. R13g는 `throw_match`의 줄을 지키고, R13k는 진짜 판에 가산을 얹을 때 INTENT_DONE 줄을 첫 해냄 줄로 함께 쓴다.
