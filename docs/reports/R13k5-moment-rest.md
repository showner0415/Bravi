# 보고서 R13k5 — 순간 줄 넓히기 ㄴ 뒤 몫 (2026-12-24)

- 계획: `docs/plans/R13k5-moment-rest.md` v1.1 · 가지 `R13k5-moment-rest`(바탕 `R13k4-moment-wide` 끝 77e7d6a7)
- 커밋: 계획 5e94dd7d → C1 2db49681(데이터 · 시험 · 봇 걸음) → C2(문서)
- 검토: 2회 — 1회차 design REVISE(D1 · D2) / tech APPROVE → 메인이 v1.1로 고침 → 2회차 design APPROVE(tech 이전 승인 유지). 최종 판정: 둘 다 APPROVE.
- 결정 5547~5551, 새 T 번호 없음(T593 · T598 안 — 다음은 T639~).

## 1. 한 일

12~29일차 규칙 판 열과 `sister_hat`의 기억 사본 둘에 순간 줄을 둘씩 얹었다(`moment_lines`만 — 사연 · 한마디 · 값 · 조건 0줄, `scripts/` 0줄). 이로써 계획 R13k3 D4 표의 ㄴ 판이 모두 줄을 가졌다(`REAL_TABLE` 스물셋 → 서른다섯).

| 판(의뢰인) | 줄 1 | 줄 2 |
|---|---|---|
| `boar_drive`(마테오) | BIG_FINISH 「성나 치받고 숨 돌릴 새도 없이 리본이 끊겼다더군요. 아버지가 그 얘기만 두 번 물었어요.」 | UNTOUCHED 3 「저 같으면 엄니에 걸려 굴렀을 텐데, 당신은 그 엄니를 끝내 몸에 안 대셨다더군요.」 |
| `dance_beat`(오르솔라) | PARRIED 3 「받아넘기신 수만 세어도 춤 한 마디는 채웠대요. 그 사범, 발장난 소리는 이제 못 하겠죠.」 | UNTOUCHED 3 「그 사범 칼이 박을 아무리 바꿔 와도 한 박도 당신한테 못 떨어졌대요. 박자 타령하던 분이요.」 |
| `sister_hat` · `_topple` · `_fair`(이네스) | ONLY_PART(모자) 「소매는 그대로 두고 모자만 떨구셨대요. 망신은 고스란히 그 여자 몫이에요.」 | UNTOUCHED 3 「모자 가게 주인 칼끝이 당신 치수도 못 재 갔대요. 오라버니한테 꼭 들려줄 거예요.」 |
| `pair_busker`(풀비오) | PARRIED 3 「사범이라는 그 영감이 받아넘기는 법은 당신한테 배워 갔다죠. 꾸짖던 분이 수업을 받았네요.」 | UNTOUCHED 3 「그 영감 칼에 베인 데가 있어야 노랫말에 넣죠. 이번 노래엔 그 줄이 통째로 빠져요.」 |
| `pair_straw`(젬마) | PARRIED 4 「제가 참은 석 달보다 받아넘기신 수가 많대요. 장터에서 제 밀짚 흉보던 입도 다물겠어요.」 | UNTOUCHED 7 「그 여자 칼이 일곱 번을 와도 당신한테는 밀짚 한 오라기만큼도 못 걸렸대요.」 |
| `draper_silk`(에밀리오) | BIG_FINISH 「그 여자가 큰 베기를 거두기도 전에 끝을 보셨다 하오. 좀 슨 비단 얘기는 못 꺼내겠지.」 | UNTOUCHED 3 「그 여자 칼은 귀하에게 좀구멍만 한 자리도 못 냈다 하오. 좀은 그 창고에서나 스는 법이지.」 |
| `straw_stall`(젬마) | BIG_FINISH 「검사관이 큰 베기를 휘두른 뒤로는 다시 칼을 들 일이 없었대요. 노점에선 그 얘기부터 해요.」 | UNTOUCHED 3 「장터 사람들이 당신 걱정에 아이고 하는 소리는 끝내 안 나왔대요. 박수만 나왔죠.」 |
| `guild_hat`(마테오) | ONLY_PART(군모) 「아저씨가 군모만 잃고 성한 몸으로 연회에 앉으셨대요. 길드가 퇴역병을 벤 꼴은 면했어요.」 | UNTOUCHED 3 「회관 법도 안 지키던 아저씨 칼이 당신 앞에서는 끝내 선을 못 넘었대요. 연회상도 무사했고요.」 |
| `hive_pipe`(체칠리아) | PARRIED 3 「그 양반 칼이 세 번째로 받아넘겨진 뒤로는 칼집 두드리는 소리가 안 났답니다.」 | UNTOUCHED 3 「벌통 덮개도 그보다 단단하진 않을 겁니다. 그 양반 칼이 당신을 못 뚫었다지요.」 |
| `dance_booth`(오르솔라) | BIG_FINISH 「검사관 큰 베기 뒤에 이어진 당신 칼이 춤의 마무리였대요. 제자들이 그 동작부터 따라 해요.」 | UNTOUCHED 3 「당신 춤은 검사관 칼에 끊긴 데 없이 끝까지 갔대요. 광장도 다시 제자들 차지예요.」 |

변경한 파일(열넷 + 문서):

- `data/commissions/variants/` 열둘 — `boar_drive` · `dance_beat` · `sister_hat` · `sister_hat_topple` · `sister_hat_fair` · `pair_busker` · `pair_straw` · `draper_silk` · `straw_stall` · `guild_hat` · `hive_pipe` · `dance_booth`(`ext_resource` 하나 · `sub_resource` 둘 · `moment_lines` 줄 · `load_steps` +3)
- `tests/moment_tests.gd` — `REAL_TABLE` 서른다섯
- `tests/verify.ps1` — 봇 걸음 `r13k5*` 스물(스크립트 표 126~127 · 인자 표 631~651 · 출력 거름 771)
- 문서: `docs/plans/R13k5-moment-rest.md` · 이 보고서 · `docs/DECISIONS.md` · `docs/rules/commissions.md` · `docs/BACKLOG.md` · `docs/PROGRESS.md` · 로드맵 37행 · `docs/HANDOFF.md` · `docs/HANDOFF_HISTORY.md`

### 작업 0

1. 열둘 판 이름이 정산 글 단언(`success_line` 견줌 · `["words"] ==` · `["reaction"] ==` · `reaction_words`)과 같은 줄에 나오는 자리는 `tests/*.gd`에 0(한 줄 Grep — 파일 단위로 판을 로드해 견주는 자리까지 가린 것은 아니다. 확인 ①의 테스트 411개 ALL PASS가 그 몫을 덮는다).
2. `--big-finish`(`duel_stats.gd` 293~294)는 `--meet` · `--provoke` · `--counter`와 서로 거르는 갈래가 없다 — 짝 모두 받아짐. 캐시의 `bot.oncesilk.txt`는 없음.
3. A 인자 열한 걸음이 옮긴 걸음과 같고(`draper_silk`만 `-Counter arm` 더함) `-Tier`가 D1 표의 단과 같다.
4. `opponent_02.tres` 7단 `attacks` 여덟 가운데 is_big은 셋(`attack_big_cut` · `pattern_sweep_t7` · `pattern_sweep_back_t7`). 계획 D2가 근거로 든 "is_big 스물여섯"은 파일 전체의 수다 — 3절.
5. `git diff --stat 7a712c1b story-130`: 열네 파일 가운데 그쪽에서도 바뀐 것은 `tests/verify.ps1`(+113 −38) 하나. 판 열둘 · `tests/moment_tests.gd`는 그쪽 변경 0.

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

**확인(verifier — 메인은 요약과 로그 줄만)**: `check.ps1 -Turn rules -Budget 240 -TestJobs 2 -Bots <r13k5 스물>` — **`CHECK: OK`, 열쇠 `k1-17afcfd`**(작업 트리 = C1 트리). 네 부름(PARTIAL 4분 50초 · 7분 03초 · 4분 22초 → OK 2분 28초) + 캐시 확인 한 부름(OK 36초, `godot runs 0`). 곁 세션(`artG06e`)과 차례를 함께 썼다.

- tests A 89 · B 85 · C 127 · D 110 ALL PASS(바탕과 same) — T593 PASS · T598 PASS.
- smoke · counter · storygold 42 · storygold100 · opponent 57 · pattern 125 OK(same) · ui 191장 same(새 장 0).
- T593 INFO: 새 판의 가장 긴 줄 52자(`dance_beat` · `guild_hat`), 셈 높이 모두 23(두 줄 안).
- 끊는 조건(부름 여섯 초과)에 안 걸림 — `hive_pipe` · `dance_booth`를 R13k6으로 되돌리지 않았다.

**두 손 60판**(`moment,` 줄 — `fired`는 선 줄, `holds`는 열쇠가 참이었던 판):

| 판 | A 손(100점) `fired` | B 손(100점) `fired` | 줄 1 `holds` 합 | 줄 2 `holds` 합 | 갈림 | 돈 부름의 `logs:` |
|---|---|---|---|---|---|---|
| `boar_drive` | (60) untouched 37 · big_finish 23 | (60) A와 글자까지 같음 | 46 | 120 | **안 갈림** | 153029 |
| `dance_beat` | (17 · 부분 41) untouched 45 · none 15 | (45) parried 46 · none 14 | 60 | 70 | parried 0 대 46 | 153029 |
| `sister_hat` | (60) untouched 60 | (60) only_part 60 | 60 | 120 | only_part 0 대 60 | 153029 |
| `pair_busker` | (25 · 부분 30) untouched 49 · none 11 | (47) parried 48 · none 12 | 60 | 65 | parried 0 대 48 | 153029 |
| `pair_straw` | (60) untouched 60 | (52) parried 52 · none 8 | 60 | 68 | parried 0 대 52 | 153029 |
| `draper_silk` | (0 · 부분 60 — 75점) big_finish 32 · untouched 28 | (0 · 부분 60) big_finish 60 | 92 | 120 | big_finish 32 대 60 | 153029 |
| `straw_stall` | (46) untouched 6 · big_finish 5 · none 49 | (33) big_finish 33 · none 27 | 38 | **8** | big_finish 5 대 33 | A 153029 · B 153506 |
| `guild_hat` | (0 · 부분 54) none 60 | (41) only_part 41 · none 19 | 60 | 120 | only_part 0 대 41 | 153506 |
| `hive_pipe` | (0 · 0점 60) **none 60** | (0 · 0점 60) **none 60** | 57 | 82 | **선 줄 0** | 153506 |
| `dance_booth` | (57) untouched 35 · big_finish 22 · none 3 | (52) big_finish 52 · none 8 | 74 | 120 | big_finish 22 대 52 | 153506 |

`logs:` 폴더는 `%TEMP%\bravi-check\20261224-<칸>-…`(153029-22360 · 153506-6708).

- **닿음**(두 손 `holds` 합 ≥ 10): 줄 스물 가운데 열아홉. **`straw_stall` UNTOUCHED가 8**(관중 앞에서 판을 `-Guard read -Jitter 0.15`로 도는 두 손이 자주 맞는다).
- **갈림**(`fired` 차 ≥ 20): 판 열 가운데 여덟. 갈림이 `none`에서만 난 판은 없다.
- **`boar_drive` 안 갈림**: `-BigFinish` 손이 기본 손과 글자까지 같은 줄을 냈다 — 09 1단의 큰 칼질은 버릇 반응 "크게 치받기" 하나뿐이라 그 인자가 봇의 길을 바꾸지 못했다. 줄 둘은 다 닿았다(big_finish 23 · untouched 37).
- **`hive_pipe`는 잰 것이 없다**: 옮긴 걸음 `oncepipe`의 손(`-Counter hand -Finisher top`)이 차례(다리 → 손등)의 앞 단계를 안 밟고 끝내 두 손 모두 0점 60판이다. 열쇠는 참이 됐지만(parried 57 · untouched 82) SUCCESS에 닿은 판이 없어 줄이 한 번도 서지 않았다. 열쇠가 SUCCESS에서 설 수 있다는 것은 조건 코드(같은 차례 판 `pair_busker`는 섰다)와 T593으로만 확인했다.
- `guild_hat`의 UNTOUCHED는 `holds` 120이지만 선 판은 0이다(A는 SUCCESS에 못 닿고 B는 줄 1이 먼저 선다). 사람 손에서의 빈도는 판 R18.

**확인 못 한 것**

- 정산 화면에서 순간 줄이 선 모습을 사람 눈으로 본 적은 없다(말풍선 두 줄은 T593이 실제 글꼴로 잼 — R13k3 · R13k4와 같음). playtester 안 돌림. 창 손맛은 사용자.
- `hive_pipe`의 두 줄이 해낸 판에서 실제로 서는 모습(위).
- `-Full` · `-Long`은 안 돌렸다(묶음의 `-Full -Long`은 R13m).

## 3. 설계 문서와 다르게 구현한 부분과 이유

- **계획 v1 → v1.1(검토 반영, 메인이 직접 고침)**: `pair_busker` 줄 1(노래가 됐다 → 사범이 되레 배워 감) · `guild_hat` 줄 2(무용담 거리 → 회관 법 · 선을 못 넘다) · 비차단 셋(`boar_drive` 근거 문장 · `draper_silk` 줄 2 첫머리 · `straw_stall` 줄 2 첫 낱말) · verifier 부름 상한 9 → 6.
- **2회차 비차단 하나는 안 받음**: `guild_hat`의 두 줄이 모두 "연회"로 끝난다는 권고 — 한 정산에는 첫 참 줄 하나만 서고, 마지막 검토 뒤에 글을 바꾸면 검토 안 된 줄이 들어가서다. BACKLOG R13k5-1에 적음.
- **계획 D2의 "02 is_big 스물여섯"은 7단의 값이 아니다**: 7단 `attacks`는 여덟 가운데 셋이 is_big이다(작업 0 ④). "02 판에는 BIG_FINISH를 안 쓴다"(5549)는 그대로 두되 근거를 잰 값으로 적었다 — 02 판 둘(`guild_hat` · `hive_pipe`)은 BIG_FINISH를 쓰지 않으니 줄에는 영향이 없고, 규칙의 근거가 약해진 것은 R13m이 다시 본다(BACKLOG R13k5-1).
- **verifier 둘**: 첫 verifier가 넷째 부름(OK)까지 돌렸는데, 메인은 셋째 부름의 PARTIAL만 보고 verifier가 끝난 줄 알아 둘째 verifier를 불렀다. 그 부름은 넷째가 끝난 뒤에 떠서 캐시 적중으로 끝났다(Godot 0 — check 두 벌이 겹치지는 않았다). verifier의 뒤 보고는 메인에 한 번만 전달되니, 메인은 `%TEMP%\bravi-check\`의 가장 새 폴더 `summary.txt` 끝 줄을 먼저 본다(BACKLOG R13k5-3).
- 계획의 확인 ②는 안 돌렸다(인자를 거절한 B가 없다).

## 4. 사용자가 결정해야 할 것

- 없음(이 계획). 메인이 대신 고른 것 여섯은 계획 끝 절 — 끊지 않음 · `straw_credit` PARRIED `count` 3 그대로(5550) · R13k4 D1 표에서 열쇠를 바꾼 셋(`boar_drive` · `draper_silk` · `dance_booth` → BIG_FINISH) · 02 판에 BIG_FINISH 안 씀 · `draper_silk` A 손에 `-Counter arm` · `hive_pipe` B 손 `-Guard read`. 사용자가 뒤집을 수 있다.
- 앞에서 넘어온 것(그대로): `porter_bolt`를 그대로 둘지(R13k3-2) · 도전장 사연의 평판 말(R13k2-3) · 87일차 사본 · 가산 ③ · 판 R15 · R16.

## 5. 다음 작업 제안

- **R13m**(여섯째 묶음 점검 · 묶음의 `-Full -Long` · 공용 ff) → 판 R18. R13m에 넘긴 것(BACKLOG R13k5-1): `hive_pipe`를 해내는 손(다리부터 스치는 `-Counter low` 꼴)으로 두 걸음을 다시 잼 · `boar_drive`를 가르는 손 · `straw_stall` UNTOUCHED의 닿음 8 · `guild_hat` 두 줄의 "연회" · 02 BIG_FINISH 규칙의 근거와 T593 규칙 여부.
- 도구 갈래 후보(R13k5-2): 찌르지 않고 몸통을 베는 받아치기 · 끝내기 갈래(`draper_silk`의 ONLY_PART(몸통)를 잴 길).
