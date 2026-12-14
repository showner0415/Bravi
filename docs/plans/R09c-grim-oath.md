# 계획 R09c — 궂은일 반쯤의 맹세

- 계획 번호: R09c (로드맵 `docs/plans/R09-second-bundle-roadmap.md` v2의 첫 걸음 셋째)
- 버전: **v1** (2026-12-11)
- 개발 단계: CLAUDE.md 9장의 단계 밖 갈래(규칙 갈래 R). 어느 단계로도 넘어가지 않는다.
- 작업 나무: `C:/godot/bravi-r02b`, 가지 `R09c-grim-oath`(바탕 `R09b-throw-idle` abf9095). 아래 경로는 모두 이 폴더 기준.
- 검토: 정산의 플래그 · 3장 갈래(일정)가 걸린다 — design · tech 둘 다(로드맵 156행).
- **사용자 결정 필요: 없음.** 5110 ⑤ · 5114 · 로드맵 E5로 정해졌다. 메인이 대신 고를 것 하나(D1의 도우미 함수 vs 줄 안의 셈 — 추천 도우미).

## 근거

- 결정 5110 ⑤(사용자, 판 R9-11 ⓑ ㄴ): 평판은 깎이는데 맹세가 안 굽는 것이 어색하다 → 궂은일은 반쯤 해내도 `story.oath_bent`. 5114: **맹세만** — 해낸 일 수 · 장 문턱은 그대로가 기본안. 로드맵 E5(147행): 해냄 값이 음수인 의뢰의 `success_flags`만 충족도 > 0, `StoryLine.tally` · `StoryLine.on_settle`의 해냄은 팁 문턱 그대로. 임시 5106을 갈음한다.
- "해냄 값"은 평판의 **`reputation_effect.success`**다(`win`이 아니다 — `win`은 이김 값). 음수인 의뢰는 데이터 전체에 셋(Grep `"success": -`): `variants/noble_baker.tres`(−4) · `variants/noble_ledger.tres`(−3) · `variants/dun_master.tres`(−2). 사본(S1 등)은 없다. `success_flags`를 가진 것은 앞의 둘뿐(`story.oath_bent`), `dun_master`는 `sets_flags = ["dunned_master"]`만 — 정산이면 점수와 상관없이 적히니 이 계획으로 안 움직인다.
- 지금 셈: `scripts/economy/day_state.gd:769~780` — `var success := int(result["score"]) > economy.tip_floor` 하나가 `success_flags`(775~778) · 해낸 일 수(779~780) · `StoryLine.on_settle`(787)을 함께 가른다. 평판은 R07b가 `reputation_rules.gd:115`에서 `score > (0 if success < 0 else tip_floor)`로 이미 갈랐다(5105). `result["success"]`를 읽는 화면 코드는 없다(Grep `["success"]` — `day_state.gd:771`뿐).
- `noble_*`의 조건은 `TargetPartCondition`(유효타만, `graze_penalty 0`, 다른 부위 유효타 감점 baker 15 · ledger 30)이라 **충족도 > 0은 지정 부위 유효타가 들었다는 뜻**이다. 70점 = 지정 부위 + 다른 곳 유효타 둘(baker) · 하나(ledger).
- 3장(`data/story/chapter_03.tres`) 갈래 `bent`는 `requires_flags = ["story.oath_bent"]`, 그 밖에 이 플래그를 읽는 곳은 도시 소식 `appeal_count_bent` · `appeal_count_plain` 둘(`data/story/news/`).
- 테스트: T258 ⑧(`tests/chapter_tests.gd:1562~1572` — `_noble_record`의 full · partial · failed와 돌려보냄, "부분이면 없다"), T532 ③(`tests/court_noble_tests.gd:530~565` — 557행 `not success`, 메시지가 "플래그 · 해낸 일 수는 팁 문턱 그대로"), `tests/story_tests.gd:304~307`(데이터의 `success_flags` 칸만 본다 — 안 움직임).
- 걷기: 점수 손은 100 · 90 · 0뿐(5107), 기록 손(T231)은 R07b가 평판 문턱을 0으로 내렸을 때 골든이 안 움직였다 → 어느 기록 손도 궂은일에서 1~70점을 내지 않는다. 같은 문턱을 플래그에 쓰는 이 계획도 골든을 못 움직인다.

## 목표와 범위

1. `noble_baker` · `noble_ledger`를 1~70점으로 정산하면 `story.oath_bent`가 선다. 0점 · 돌려보냄이면 안 선다.
2. 그 판의 해낸 일 수(`story.tally.<n>`) · `result["success"]` · `StoryLine.on_settle`의 해냄은 지금 그대로(팁 문턱).
3. 해냄 값 ≥ 0인 의뢰의 `success_flags`(되풀이 사본의 `*_kept` 여덟 등)는 글자까지 그대로 팁 문턱.
4. 맹세의 문턱과 평판 "궂은일을 해냈다"의 문턱이 **같은 함수 하나**에서 나온다(사용자가 짚은 어긋남이 다시 생기지 않게).
5. 3장 `bent` 갈래가 70점 정산의 플래그로 열린다(W6). 이벤트 · 걷기 골든과 T231은 안 움직인다.
6. 정산 글 · 한마디 · 3장 문단 · 소식 글은 고치지 않는다(D3).

## 설계 결정

### D1 맹세의 문턱 (결정 5126)

`ReputationRules`에 정적 함수 하나를 더한다.

```
## 해냄의 문턱(결정 5105 · 5126): 해냄 값이 음수인 궂은일은 0, 나머지는 팁 문턱.
static func success_floor(effect: Dictionary, tip_floor: int) -> int:
	return 0 if int(effect.get("success", 0)) < 0 else tip_floor
```

- `settle_items`의 115행을 `if score > success_floor(effect, tip_floor):`로(뜻 같음 — T532 ②가 옛 셈 사본과 견준다).
- `day_state.gd`의 `success_flags` 줄만 이 문턱을 쓴다:
  - 770행 `success`(팁 문턱)는 그대로 두고 그 아래에 `var oath_floor := ReputationRules.success_floor(commission.reputation_effect, economy.tip_floor)`.
  - 775~778의 `success_flags` 줄을 `if int(result["score"]) > oath_floor:` 블록으로 떼어 내고, 779~780의 해낸 일 수는 `if success:` 블록에 남긴다.
  - 769행 주석을 "의뢰의 해낸 일 수 · 장의 해냄은 팁 문턱, `success_flags`는 평판과 같은 문턱(궂은일 0 — 결정 5105 · 5126)."으로.
- 메인이 대신 고름: 도우미 대신 `day_state.gd` 안에 `int(commission.reputation_effect.get("success", 0)) < 0`을 바로 써도 동작은 같다. 도우미를 추천하는 까닭: 사용자의 불만이 바로 "평판과 맹세의 문턱이 따로 논다"였다 — 한 함수면 다시 갈라질 수 없다. 되돌리기 쉬움(함수 하나 · 줄 넷).

### D2 해낸 일 수 · 장의 해냄은 그대로 (결정 5127 — 5106 갈음)

E5 그대로. 해낸 일 수를 움직이면 장 문턱(3장 `min_done 24` 등)과 진행 카드의 셈이 함께 움직이고 사용자 결정은 맹세 하나를 짚었다. 그 결과 70점 궂은일은 "궂은일을 해냈다(평판) · 맹세를 굽힘(플래그) · 해낸 일 수 +0"이 된다 — W2.

### D3 글은 그대로 (결정 5128)

- 부분 한마디 `partial_line` 둘: baker "다리 말고도 여기저기 베었다지. 시끄러워질 일을 만들었으니 그만큼 덜어 내겠네.", ledger "손은 베었는데 다른 데도 피를 냈다지. 동정이 그 여자에게 가겠군. 덜어 내겠네." — 둘 다 **지정 부위를 벴다(일은 됐다)**를 먼저 말하고 돈을 덜어 낸다. "맹세를 굽혔다"와 어긋나지 않는다(5105가 같은 까닭으로 평판에서 그대로 둠). 정산 화면은 R07b부터 70점에 "궂은일을 해냈다"를 이미 띄운다 — 이 계획은 화면이 말하던 것을 플래그가 따라가게 할 뿐이다.
- 3장 `bent` 문단 "당신 가게도 끝을 보는 판을 받았잖아요. 백작 댁 일 말이에요." — 받고 해낸 판을 말할 뿐 깔끔함을 말하지 않는다. 소식 `appeal_count_bent`는 레안드로 쪽 이야기라 점수와 무관.
- design 검토에 묻는 것: 위 셋이 "반쯤 해낸 궂은일"을 맹세를 굽힌 일로 읽기에 충분한가. 고쳐야 한다면 `partial_line` 한 구절(예: 일은 됐다는 말을 더 또렷이)만이고, 글 폭은 같은 칸(정산 한마디)이라 v2에서 한 줄로 더한다.

## 작업 0 (구현 전, 메인)

| # | 할 일 | 기록 |
|---|---|---|
| 0-1 | `git -C C:/godot/bravi-r02b fetch` 뒤 `git -C C:/godot/bravi-r02b log --oneline abf9095..stage6-content -- scripts/economy/day_state.gd scripts/economy/reputation_rules.gd tests/chapter_tests.gd tests/court_noble_tests.gd data/commissions/variants/noble_baker.tres data/commissions/variants/noble_ledger.tres data/story/chapter_03.tres` — 새 커밋이 있으면 먼저 합치고 아래 줄 번호를 다시 본다 | 보고서 1번 |
| 0-2 | 해냄 값이 음수인 의뢰를 다시 센다(`Grep '"success": -' data/`) — 셋 그대로면 넘어감. 늘었으면 그 파일의 `success_flags`를 보고 T534 ④의 목록에 더한다 | 보고서 1번 |
| 0-3 | 스토리 갈래와의 겹침은 아래 "스토리 갈래에 알릴 파일"에 이미 봤다 — `git -C C:/godot/bravi-096e2 log --oneline -3 -- scripts/economy/day_state.gd`로 story-090 뒤 새 커밋만 확인 | HANDOFF 알림 줄 |

## C1 고칠 줄 (구현자 — 한 커밋)

| # | 파일 | 고침 | 확인 |
|---|---|---|---|
| 1 | `scripts/economy/reputation_rules.gd` | D1의 `success_floor` 정적 함수(`settle_items` 바로 위), 115행이 그것을 부른다. 114행 주석은 그대로 | T532 ①② 그대로 OK |
| 2 | `scripts/economy/day_state.gd:769~780` | D1의 셋(주석 · `oath_floor` · `success_flags` 블록 떼어 냄). 해낸 일 수 · `result["success"]` · 787행 `on_settle`의 `success` 인자는 손대지 않는다 | T258 ⑧ · T534 |
| 3 | `tests/chapter_tests.gd:1562~1571` | T258 ⑧ 뒤집기: 주석 "해냄 · 부분이면 flags에 story.oath_bent, 못 해냄 · 돌려보냄이면 없다(R09c 5126)", 단언 `flags.has(OATH_FLAG) == (kind != "failed")`, 메시지의 "없다/있다"도 같은 조건으로. 32행 이름 끝 "궂은일 둘의 oath_bent"는 그대로 | T258 OK |
| 4 | `tests/court_noble_tests.gd:557` | 메시지만: "(D2: 플래그 · 해낸 일 수는 팁 문턱 그대로)" → "(5127: 해낸 일 수는 팁 문턱 그대로)". 단언은 그대로 | T532 OK |
| 5 | `tests/chapter_tests.gd` 새 **T534** "궂은일 반쯤의 맹세(R09c 5126 · 5127): 70점에 oath_bent · 해낸 일 수 그대로 · 3장 bent · 문턱 함수" (표에 한 줄, 함수 `t534_grim_oath`) | 아래 ①~⑤ | T534 OK |

**T534의 단언**

- ① 장이 도는 하루(`_story_on()` 참 — `_make_day(_base_schedule, 7, 30, …)`, 줄을 돌려보내며 `noble_baker`가 설 때까지 가서 맡음, `from_day = 7`)에서 `_noble_record(noble, "partial")`로 정산: `day.flags`에 `story.oath_bent`가 있고, `StoryLine.tally(day.flags)`가 맡기 전과 같고, `day.last_result()["success"]`가 거짓, 평판 항목에 "궂은일을 해냈다"가 있다. 같은 하루를 새로 만들어 `"full"`이면 플래그가 있고 해낸 일 수가 +1, `"failed"`면 플래그가 없고 해낸 일 수가 같다. `noble_ledger`도 같은 셋(`from_day`를 그 파일에서 읽는다 — 하드코딩하지 않음). 7일차 줄에 `noble_baker`가 안 서면(대기 · 앞 이야기) 구현자는 날을 늘리지 말고 멈춰 그 날의 줄을 INFO로 보고 — 메인이 `DayData` 하나짜리 + `_base_schedule`의 장 · 이야기를 쓰는 하루로 바꿀지 가른다.
- ② ①의 70점 뒤 flags로 `StoryLine.pick_branch(3장, flags) == "bent"`, 플래그를 뺀 flags로 `"base"`(W6 — 걷기 손에 70점이 없어 걷기 대신 이 단언으로 본다).
- ③ `dun_master`를 1~70점으로 정산(T532 ③의 `few` 꼴 기록)하면 `dunned_master`는 있고 `story.oath_bent`는 없다.
- ④ 데이터의 모든 의뢰(`CommissionLibrary.load_tree` — `story_tests.gd:305`와 같은 뿌리)에서 `ReputationRules.success_floor(c.reputation_effect, 70)`이 해냄 값 < 0인 셋(baker · ledger · dun_master)만 0, 나머지는 모두 70. 셋의 이름을 INFO로 찍는다(5107 꼴).
- ⑤ `success_flags`가 비지 않은 해냄 값 ≥ 0 의뢰가 하나 이상 있고(되풀이 `*_kept`), 그 하나(`variants`가 아닌 `sister_sword.tres` 등 — 구현자가 `story_tests.gd:309`의 목록에서 조건이 단순한 것 하나를 고름)를 70점 이하 기록으로 정산하면 그 플래그가 **없다**(③ 목표의 회귀 막이). 70점 기록을 쉽게 못 만드는 조건뿐이면 ④로 갈음하고 보고서 3번.

**자동 확인**(메인이 전경으로, 작업 나무에서):

```
powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r09c -Budget 450
```

`PARTIAL`이면 같은 명령을 다시. 기대 요약:
- `CHECK: OK`. 고른 테스트에 T258 · T534 · T532 · T231이 들어 있고 모두 OK(chapter · court_noble이 고름에 없으면 같은 명령에 `-Tests chapter,court_noble`을 더해 한 번).
- 이벤트 골든 · 걷기 골든(`story_walk_*` · `tale_walk_*` · T231 `tale_walk_42` · `_nostory`) **같음**. 움직이면 멈추고 `golden_day_diff`로 칸을 본다 — 근거의 걷기 줄대로 움직일 수 없으니 움직인 칸이 `story.oath_bent` · 3장 갈래면 1~70점 궂은일을 낸 손이 생긴 것(합친 공용 커밋 등 다른 원인), 그 밖이면 이 계획 밖의 고침 — 어느 쪽이든 골든을 다시 굳히지 않고 메인에게.
- 실패한 테스트가 위 표 밖의 단언이면: `story.oath_bent`를 부분 정산에서 "없다"로 단언하는 줄이면 뒤집고 한 줄 주석 · 보고서 3번. 해낸 일 수 · 평판 · 돈의 수가 움직였으면 D2를 어긴 것 — 멈추고 메인에게.
- `-Full`은 없음(R09c → R09d는 같은 번호의 덧계획).

## C2 끝의 문서 (메인 또는 구현자 — 한 커밋)

| 파일 | 고침 |
|---|---|
| `docs/DECISIONS.md` | "계획 R09c" 머리 한 줄(계획 · 검토 · 커밋) 뒤: **5126** D1(`ReputationRules.success_floor` — 맹세와 평판이 한 문턱, `success_flags`만) · **5127** D2(해낸 일 수 · `result.success` · `on_settle`은 팁 문턱 — 임시 5106을 갈음) · **5128** D3(글 그대로 — `partial_line` 둘 · 3장 문단 · 소식) · **5129** 확인(T534 · T258 ⑧ 뒤집음 · T532 메시지 · 골든 같음). D1의 도우미는 "메인이 대신 고름" 꼬리 |
| `docs/rules/day-and-reputation.md:28` | 끝 문장 "3장 갈래의 `story.oath_bent`와 해낸 일 수는 그대로 팁 문턱이다(5106)." → "3장 갈래의 `story.oath_bent`도 같은 문턱(충족도 > 0 — 반쯤 해내도 맹세를 굽힌 것, 계획 R09c · 결정 5126)이고, 해낸 일 수만 팁 문턱이다(5127)." |
| `docs/rules/commissions.md:60` | "궂은일 `noble_baker` · `noble_ledger`를 해내면 남는" → "궂은일 `noble_baker` · `noble_ledger`를 해내면(충족도 > 0 — R09c) 남는", "`Commission.success_flags`(해냄에만 남는 플래그)" → "(해냄에만 남는 플래그 — 해냄 값이 음수인 궂은일은 충족도 > 0, 나머지는 팁 문턱)" |
| `docs/BACKLOG.md` | 판 R10 물음 한 줄: "궂은일을 반쯤(70점) 해낸 판으로 3장의 백작 댁 문단(`bent`)이 열리는 것이 자연스러운가 — 정산은 '궂은일을 해냈다'인데 진행 카드의 해낸 일 수는 안 오른다(5127)도 함께 본다. 어색하면 해낸 일 수도 0 문턱으로(장 문턱 · 3장 진행 카드가 움직임 — 새 계획)" |
| `docs/reports/R09c-grim-oath.md` | 보고 형식 다섯. 1번에 작업 0(음수 의뢰 셋 그대로 · 스토리 갈래 겹침), 2번에 T534 · T258 · 골든 같음, 4번에 판 R10 물음 |
| `docs/PROGRESS.md` | 끝에 R09c 한 문단 |
| `docs/HANDOFF.md` | 규칙 갈래 문단을 "R09c 끝 — 다음은 R09d"로(앞 문단은 `docs/HANDOFF_HISTORY.md` 머리로). 같은 번호 R09의 덧계획이라 `/clear`는 컨텍스트 200k 이상일 때만. 아래 스토리 갈래 알림 줄 |

## 스토리 갈래에 알릴 파일

`C:/godot/bravi-096e2`(가지 story-090)의 `scripts/economy/day_state.gd`를 Grep · 읽기로 봤다(그 폴더는 고치지 않음).

- **`finish_duel`(그쪽 796~837행)은 story-090이 고치지 않았다** — 본문이 이 나무의 747~788행과 같고, 다른 줄은 818행 주석 하나("평판의 '해냄'과 같은 셈이다(충족도 > tip_floor, 결정 1587)")뿐이며 그것은 R07b가 이쪽에서 고친 줄이다. 그쪽의 +105 −7줄은 맨 위 머리 주석(12행) · 폐점 요약 주석(512행) · `apprentice_takes` · `apprentice_roll` · `_apprentice_day`(951~990행) · `_enter_closing`의 견습 몫(1027~1055행) — R09c가 고치는 769~780행과 겹치는 줄이 없다. 합칠 때 문자 충돌은 없을 것이고 줄 번호만 +49쯤 밀린다.
- **뜻의 겹침 하나**: 그쪽 `apprentice_takes`(957~958행)가 궂은일을 `reputation_effect.get("success", 0) < 0`으로 따로 가린다. R09c의 `ReputationRules.success_floor`와 같은 뜻이라 합친 뒤 그 줄을 바꿀 필요는 없다(되면 좋음 — 스토리 갈래의 몫, 이 계획은 안 고침).
- `tests/chapter_tests.gd:1562` T258 ⑧은 그쪽에도 같은 꼴로 있다 — 스토리가 이 줄을 고치기 전에 이 계획의 뒤집기가 들어간다는 것을 HANDOFF 알림 줄에. 그쪽에는 T532 · `court_noble_tests`의 R07b 줄이 아직 없다(합칠 때 이쪽 것이 들어감).
- 스토리가 새 궂은일(해냄 값 < 0)에 `success_flags`를 달면 그 플래그는 충족도 > 0에서 선다 — 알림 줄 한 줄.

## 커밋 단위

- C0: 이 계획(검토 통과 뒤, 메인).
- C1: `reputation_rules.gd` · `day_state.gd` · `chapter_tests.gd`(T258 ⑧ · T534) · `court_noble_tests.gd`(메시지) — 한 커밋, check OK 뒤.
- C2: 문서 일곱.

## 위험

- **W1 3장 갈래를 처음 보는 손이 늘어남(로드맵 W6)**: 70점 궂은일 한 번이면 3장 열쇠 손님이 `bent` 문단을 말한다. 해낸 일 수를 안 움직이니 장이 열리는 날은 그대로이고 문단 하나가 바뀔 뿐이다. 맞는지는 판 R10 물음(C2 BACKLOG).
- **W2 "궂은일을 해냈다"인데 해낸 일 수 +0**: 정산 화면의 항목과 진행 카드의 셈이 70점 궂은일에서 다르게 말한다(R07b부터 있던 차이를 E5가 일부러 남김). 플레이어가 해낸 수를 하나하나 세지 않으면 안 보인다 — 판 R10 물음에 함께 싣는다.
- **W3 맡고 일부러 넘치게 베어 0점**(5107의 남은 위험): 0점이면 맹세도 안 굽는다. 평판 · 돈은 돌려보내기보다 나쁘고(5107) 맹세는 돌려보내기와 같다 — 맹세를 피하려면 돌려보내면 되니 새 유인이 아니다.

## 로드맵과 다른 점

- 로드맵 172행 W6은 "3장 갈래의 걷기 한 판"으로 확인한다고 적었으나 걷기 손에 70점 손이 없어(5107) 걷기로는 볼 수 없다 → T534 ②의 `pick_branch` 단언으로 갈음. 새 걷기 손을 만드는 값보다 단언 하나가 싸고 같은 것을 본다.
- 로드맵 156행이 `tests/story_tests.gd:304` 둘레를 고칠 곳으로 적었으나 그 줄은 데이터의 `success_flags` 칸만 보니 그대로다(확인만).
- 지시문의 "해냄 값(평판 `win` 값)"은 `reputation_effect.success`다(근거 둘째 줄).
