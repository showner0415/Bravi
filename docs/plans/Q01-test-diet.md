# 계획 Q01 — 테스트 덜기

- 계획 번호 **Q01** · 버전 **v2.1** · 2026-12-08 (v1 → v2: tech-reviewer 1회차 REVISE T1~T4와 비차단 제안 하나. v2 → v2.1: 2회차의 신규 차단 T5 하나 — 통과 조건 그대로 반영, 셋째 검토 없음)
- 개발 단계: 단계 밖(작업 흐름 · 도구). 9장의 단계를 넘지 않는다. **판정 · 규칙 · 게임 코드(`scripts/`) · 데이터(`data/`) 0줄**, 기존 테스트를 지우거나 단언을 바꾸지 않는다(고르기만).
- 가지 · 나무: `tools-Q01` · `C:\godot\bravi-q01`(`story-086b` `1a9a271`에서 갈랐다). `C:\godot\bravi`(086b 세션)는 건드리지 않는다. 공용 가지에 합치는 자리는 메인이 정한다(086b가 끝난 뒤).
- 검토: tech-reviewer 하나(도구 · 테스트 · 작업 흐름만).
- 결정 번호: **2490~2499**(마지막 번호 2470 = 086, 086b가 2471~2486을 잡았다 — 2487~2489는 086b의 실행 줄 몫으로 비워 둔다).
- 사용자 지시(2026-12-08): "가면 갈수록 테스트가 길어진다. 낭비를 줄여라. 게임을 플레이하듯이 테스트할 필요 없다 — 꼭 필요한 부분만." 메인의 추천 열 갈래를 사용자가 "지금, 추천대로 진행"으로 승인.

## v2 · v2.1 변경 요약 · 검토 대응

v2.1(2회차 — T1~T4 해결, 신규 T5):
- D2 `Opponents`: 상대 판정 파일 `data/opponents/opponent_NN.tres`가 바뀌면 의뢰 · 일정 폴더(`commissions` · `days` · `tales` · `story`, `day_schedule.tres`)를 싣는 테스트의 빠른 층과 걸음 `storygold` · `storygold100`(작업 0 ⑦이 닿음을 확인)을 더 고른다. 그림 경로는 그대로(넓히지 않음).
- D2b "데이터 → 데이터는 따라가지 않는다 … 수십 개가 골린다" → 역색인은 그림만 따라가고, 상대 판정 파일의 의뢰 · 일정 독자는 `Opponents`가 더한다.
- R1 ㉢ "상대만 바뀐 커밋은 의뢰 · 날 폴더 테스트를 고르지 않는다" → "고른다(느려질 뿐), 남는 것은 통계 층뿐(㉡)".
- V2a ⑥ 새로: `opponent_14.tres` 하나 → 의뢰 폴더 독자가 까닭 줄에 나옴, `ugo_art.tres` 하나 → 나오지 않음. V2e는 상대 판정 커밋에서 4분을 넘어도 R8대로 보고만.
- 작업 0 ⑦에 걷기의 닿음 확인을 더함. "미룬 것" 절 새로(ext_resource 역조회로 좁히기 — BACKLOG 후보).

v2:

- 테스트 고름을 손 표에서 **역색인(D2b)**으로 바꿨다. check.ps1이 돌 때마다 테스트 파일과 그 도우미의 `res://` 글자를 훑어 "경로 → 그것을 싣는 테스트 파일"을 짓는다. 손 표(`Rules` · `Opponents`)에는 저절로 지을 수 없는 것만 남긴다(걸음 · UI 장 · 찍기 거르개 · 형식 문자열 경로 · 판정 → 통계 층).
- 앞섬: `Full` → `FullFast` → (역색인 · `Rules` · `Opponents` · 테스트 파일 자체) → `Ignore` → 모름. 역색인이 `Ignore`보다 앞선다.
- 그림 경로는 그 그림을 쓰는 상대 **모두**를 고르게 했다(역방향 조회 — 비차단 제안). 역색인은 데이터 `.tres` 안의 그림 참조까지만 따라간다.
- 확인이 걸린 뒤 다시 하는 차례를 "마지막 트리에서 `-Full`부터"로 바꿨다. V3의 기대도 거기에 맞췄다.

| 차단 | 대응한 위치 |
|---|---|
| T1 `StatsOpponents`의 정의 | D2 `Full` 줄 끝(경로 상수로 직접 싣는 것만 셈, 의뢰 · 날 폴더를 거친 것은 세지 않음) · 작업 0 ⑤ · R1에 "상대 데이터 → T205 · T20은 `-Full`까지 모른다" 한 줄 |
| T2 상대 · 의뢰 줄의 의존 누락 | 새 절 D2b(역색인 — 메인의 고름: 저절로 짓는 쪽) · D2 `Rules` 표 · `Opponents`(`Tests` 열쇠를 뺌) · 검사 ⑥(형식 문자열 · 이어 붙인 `res://`가 있는 파일은 손 줄에 있어야 함) · 작업 0 ⑥ · 작업 5 · 6 · V2a ① · ②의 기대(역색인의 결과로 적음) · R8 |
| T3 `Ignore`가 테스트가 읽는 파일을 덮음 | D2b(역색인이 `Ignore`보다 앞섬 — `docs/story/characters.md` → `character_tests`, `assets/MANIFEST.md` → `ninth_opponent_tests`) · D2 앞섬 · V2a ⑤(새로 넣음) |
| T4 다시 하는 길이 D7과 어긋남 | "확인" 절 끝의 다시 하는 줄 · V3의 기대 · 작업 8 |
| T5 (2회차 신규 — 통과 조건 그대로 반영, 셋째 검토 없음) 상대 판정 파일만 바뀐 커밋이 의뢰 · 일정 폴더를 읽는 테스트를 안 고름 | D2 `Opponents`의 판정 파일 줄 · D2b "데이터의 그림 한 단계" 끝 · R1 ㉢ · 작업 0 ⑦ · V2a ⑥ · V2e · "미룬 것"(비차단 — ext_resource 역조회) |

## 근거 (메인이 잰 것, 12-01~12-08)

- verify 로그 466회(`%TEMP%\bravi-verify\`): Godot 6.4시간. UI 찍기 47회 · 중앙 245초 = 50%. 가져오기 466회 × 12.5초 = 27% — 401회가 걸음 한두 개만 돌렸다(`verify.ps1 -Only <한 걸음>`을 걸음마다 따로 → 매번 `--import` 두 번, `verify.ps1` 75~77행).
- verifier: 12-05~08에 99회 · 약 12시간 · Haiku 8,200만 토큰, 계획 하나에 6~8회(V0 · V1 · V2 · 다시 · V4). 180초 넘는 명령이 백그라운드로 넘어가 sleep 20회 넘게. 메인 토큰의 약 13%가 차례 · 지시문 · 결과 읽기.
- 테스트 한 벌(`BRAVI_TEST_TIMES=1`, 092 T2): 318개 390초, 1초 넘는 99개가 333초. 봇 결투 한 벌 약 3,200판. 테스트별 시간 `C:\Users\shown\AppData\Local\Temp\claude\s\624173294121\scratchpad\named.txt`.
- 그림 계획(086b)도 판정 0줄인데 테스트 전부 · UI 152장 · 바탕 · 커밋 뒤 확인을 다 돈다.
- 코드에서 확인한 것: 채점은 `DuelRecord`의 순수 함수다 — `Commission.evaluate`(`scripts/commission/commission.gd` 63행)는 조건의 `evaluate(record)` 평균이고, `CommissionCondition`(4~5행)은 "내부 상태를 갖지 않는다. 판단 근거는 전부 record에서 읽는다". `DuelRecord`는 `events` · `elapsed` · `ended` · `end_reason` · `end_detail`뿐(`scripts/duel/duel_record.gd` 55~61행). 테스트 23개 파일이 이미 `DuelRecord.new()`로 기록을 손으로 짓는다.
- 이미 있는 거르개: `run_opponent_shots.ps1 -Opponent <res 경로>`(56~57행), `run_pattern_shots.ps1 -Only <상대 줄기>`(26 · 57행), `run_tests.ps1 -Only <파일 조각>`(17 · 47~49행). 없는 것: UI 찍기의 거르개, 테스트의 층, verify의 가져오기 건너뛰기.

## 목표와 범위

이번 작업으로 확인할 결과(완료 기준 — 확인은 "확인" 절의 V2 · V3):

- (a) `tests/check.ps1 -DryRun`이 예시 다섯에 맞는 목록을 내고 Godot를 띄우지 않는다: ① 086b C2(`-Base 0643c0d -Head 1565eb5`) ② 085 같은 의뢰 계획 ③ `scripts/duel/` 한 줄 ④ 문서만 ⑤ 테스트가 읽는 문서(인물 노트 · MANIFEST).
- (b) 086b C2의 고름으로 실제 실행이 **4분 안**(가져오기 포함).
- (c) `check.ps1 -Full`의 테스트 수 = 지금의 조각 넷 합 + 이 계획의 새 테스트(339 + 1 = **340** — 작업 0이 339를 확인한다), 나머지 걸음이 지금의 verify 기본과 같은 결과.
- (d) 빠른 층 + 통계 층 = 전체(331 + 9 = 340), 겹침 0.
- (e) 같은 나무에 두 번째 부름이 Godot를 띄우지 않는다(요약에 `godot runs 0`).
- 문서: 확인의 길이 바뀐 것(`docs/rules/workflow.md` · `CLAUDE.md` 11장 · `.claude/agents/verifier.md`)과 "새 의뢰는 대본 줄" 규칙.

범위 밖: 봇 단계(`verify.ps1 -Stats`의 약 250 걸음)를 지우거나 옛 의뢰의 봇 단계를 대본 줄로 옮기기(BACKLOG로), 새 찍기 장, 테스트의 단언, verify 기본 걸음의 뜻 · 출력.

## 설계 결정

### D1. 바뀐 파일로 고르기 — `tests/check.ps1` (결정 2490)

인자(모두 새 파일의 것 — 기존 명령줄은 그대로):

| 인자 | 뜻 |
|---|---|
| `-Base <rev>` | 바뀐 경로를 셀 바탕 커밋. 없으면 D3의 기본 |
| `-Head <rev>` | 고름만 `<Base>..<Head>`의 diff로 한다(실행은 늘 지금 작업 트리). `-DryRun`의 예시와 V2e에 쓴다 |
| `-PathsFile <파일>` | 바뀐 경로를 diff 대신 이 목록(한 줄 한 경로)으로 — `-DryRun` 예시용 |
| `-Full` | 전부: 테스트 전부(빠른 층 조각 넷 + 통계 층) + verify 기본 걸음 전부(`smoke` · `opponent` · `ui` · `pattern` · `counter` · `storygold` · `storygold100`) |
| `-Sim` | 고른 것에 통계 층을 더한다 |
| `-Bots <이름,…\|all>` | verify의 봇 단계를 더한다(`all` = `verify.ps1 -Stats`의 봇 단계 전부). 저절로 더해지지 않는다(D10) |
| `-Tests <조각,…>` · `-Ui <조각,…>` · `-Steps <걸음,…>` | 손으로 더한다(V2d · 실패한 것만 다시) |
| `-Shots <폴더>` | 찍기 걸음이 창을 열어 PNG를 남긴다(verify의 `-Shots` 그대로) |
| `-Long` | verify의 `-Long` 걸음 둘을 더한다 |
| `-NoCache` | 캐시를 읽지 않고 돌린다(쓰기는 한다 — 같은 나무의 앞 기록과 견준다) |
| `-DryRun` | 고른 목록 · 까닭 · 표 검사만 찍고 Godot를 띄우지 않는다 |
| `-Turn <이름>` | Godot가 필요할 때만 `C:\godot\bravi\tests\wait_turn.ps1 -Name <이름> -MaxWaitSec 0`을 (그 안에서 막고) 기다리고, 끝나면(실패 · 중단도) `finally`에서 `-Release`. 없으면 부른 쪽이 차례를 쥐었다고 본다 |
| `-LogDir <폴더>` | 기본 `%TEMP%\bravi-check\<시각>` |

바뀐 경로 = `git diff --name-only --no-renames <Base>`(작업 트리 대 바탕, 스테이지 여부 무관) + `git ls-files --others --exclude-standard`. `-Head`가 있으면 `git diff --name-only --no-renames <Base> <Head>`만. `.uid` · `.import` 꼬리는 떼고 본 파일의 규칙을 따른다.

**표와 역색인(D2b) 어디에도 맞지 않는 경로가 하나라도 있으면 전부(`-Full`)**. 요약의 까닭 줄에 그 경로 앞의 셋을 적는다.

### D2. 표 `tests/impact.psd1` (결정 2490)

PowerShell 데이터 파일(`Import-PowerShellDataFile`, 5.1에 있다), ASCII만. 글롭은 `-like`의 뜻(`*`는 `/`도 넘는다). 열쇠:

- `Ignore` — 아무것도 고르지 않는 경로: `docs/*`, `*.md`(어디서나 — `assets/MANIFEST.md`, README), `.claude/*`, `.gitignore`, `.gitattributes`, `.editorconfig`, `tools/*`, `assets/fonts/*.txt`.
- `Full` — 전부 + 통계 층(판정에 닿거나 도구 자체): `scripts/duel/*`, `scripts/ai/*`, `scripts/commission/commission.gd`, `scripts/commission/*_condition.gd`, `data/duel_rules*`, `data/attacks/*`, `data/part_effects.tres`, `data/opponents/*_part_effects.tres`, `data/weapons/*`, `project.godot`, `tests/run_tests.gd`, `tests/run_tests.ps1`, `tests/check.ps1`, `tests/impact.psd1`, `tests/verify.ps1`, `tests/godot_path.ps1`, `tests/duel_bots.gd`, `tests/duel_stats.gd`, 그리고 `StatsOpponents`의 상대 파일. `StatsOpponents` = 통계 층 아홉 함수와 그 도우미가 **경로 상수로 직접 싣는** 상대만이다(작업 0 ⑤ — 적어도 `opponent_01`). 의뢰 · 날 폴더를 거쳐 싣는 상대(T205의 `CommissionLibrary.load_tree(COMMISSION_DIR)`, T90의 날)는 세지 않는다. 그 닿음은 R1의 받아들이는 구멍이고 계획 끝의 `-Full`이 잡는다. 이렇게 하지 않으면 의뢰가 있는 상대가 모두(opponent_14 포함) `Full`이 된다.
- `FullFast` — 빠른 층 전부 + verify 기본 걸음 전부(통계 층은 빼고): `scripts/*.gd`(뿌리 — 세션 · 저장 · 설정 · 화면), `scripts/ui/*`, `scripts/economy/*`, `scripts/story/*`, `scripts/commission/*`(위 Full 밖 — `counter.gd` · `commission_select.gd` · `commission_library.gd`), `scenes/*`, `assets/ui/*`, `assets/fonts/*`, `assets/art/counter/*`, `data/economy_rules.tres`, `data/reputation_rules.tres`, `data/upgrade_catalog.tres`, `data/upgrades/*`.
- `Rules` — 배열, 줄마다 `Glob`(하나 또는 배열) → `Tests`(파일 줄기 배열 — **손 줄**: 역색인이 못 잡는 것만) · `Steps`(걸음 배열) · `Ui`(장 이름 조각 배열) · `Sim`(참이면 통계 층). 테스트 파일은 역색인(D2b)이 고르니, 이 표의 `Tests`는 작업 0 ⑥이 찾은 형식 문자열 · 이어 붙인 경로의 파일(검사 ⑥이 강제한다)과 경로를 싣지 않고 닿는 것만 적는다. 처음 줄:

| 줄 | 경로 | 손으로 고를 것 (테스트 파일은 역색인이 더한다) |
|---|---|---|
| commissions | `data/commissions/*` | 걸음 `storygold` · `storygold100`, UI `select-many` · `select-story` · `select-posture` |
| schedule | `data/days/*`, `data/tales/*`, `data/story/*`, `data/day_schedule.tres`, 도시 소식 폴더 | 걸음 `storygold` · `storygold100`, UI `counter-ch` · `closing-ch` · `title-ch` · `counter-story` · `closing-story` · `counter-tale` · `closing-tale` · `counter-week2` |
| clients | `assets/art/clients/*` | UI `counter-` |
| stages | `data/stages/*`, 무대 그림 폴더 | UI `duel-`, 걸음 `opponent` |
| golden-walk | `tests/golden/story_walk_*`, `tests/golden/tale_walk_*`, `tests/story_walk*.gd`, `tests/run_story_walk.ps1` | 걸음 `storygold` · `storygold100` |
| test-helpers | `tests/opponent_states.gd` → `ui` 전부 + `opponent`(찍기 쪽 — 테스트 파일 쪽은 역색인) | |
| runners | `tests/run_<x>.ps1` · `tests/<x>_shots.gd` · `.tscn` → 그 걸음 전부(`ui_shots.gd` → `ui` 거르개 없이) | |
| hand | 작업 0 ⑥의 형식 문자열 · 이어 붙인 경로마다 한 줄(그 경로가 뜻하는 글롭 → 그 파일) | 그 테스트 파일 |

- `Opponents` — 상대 표: `opponent_NN = @{ Art = '<그림 폴더 · *_art 줄기>'; Ui = @('<연습 화면 장>') }`(작업 0 ⑦이 열넷을 채운다 — 예: `opponent_14 = @{ Art = 'ugo'; Ui = @('select-ugo') }`). `Tests` 열쇠는 없다(v2 — 역색인이 고른다). 경로 `data/opponents/opponent_NN.tres`가 그 상대를 고른다. 그림 경로 `data/opponents/<Art>_art.tres` · `assets/art/opponents/<Art>/*`는 **`Art`가 같은 상대를 모두** 고른다(역방향 조회 — 빌린 몸이 다시 생기면 한 그림을 두 상대가 쓴다). 고른 상대마다 → 역색인에서 그 `opponent_NN.tres`를 싣는 테스트 파일 + `OpponentShared` + 걸음 `opponent`(`-Opponent res://data/opponents/opponent_NN.tres`) · `pattern`(`-Only opponent_NN`) + UI의 그 장. `OpponentShared`도 손 줄이다. 모든 상대에 걸리지만 역색인이 못 잡는 테스트만 둔다(형식 문자열로 상대를 도는 파일 — 작업 0 ⑥ · ⑦). 폴더를 읽어 모든 상대를 도는 파일은 역색인이 잡는다.
- (v2.1, T5) **상대 판정 파일 → 의뢰 · 일정의 독자**: 경로 `data/opponents/opponent_NN.tres`(판정 데이터 — 단 · 예비 동작 · 자세 칸 · `aim_table` · 버릇. `*_art.tres`는 빼고, `*_part_effects.tres`는 이미 `Full`)가 바뀌면 위의 고름에 더해, 역색인에서 폴더 `res://data/commissions/` · `res://data/days/` · `res://data/tales/` · `res://data/story/` 또는 `res://data/day_schedule.tres`를 싣는 테스트 파일의 빠른 층을 고른다(의뢰의 상대로 결투 · 채점을 도는 테스트가 판정 회귀를 `-Full`까지 숨기지 않게). 데이터 → 데이터는 "상대 판정 파일 → 의뢰 · 일정 폴더의 독자" 이 한 단계만이다. 같은 경우에 걸음 `storygold` · `storygold100`도 고른다 — 걷기가 의뢰의 상대로 결투 결과를 내면 닿으니(작업 0 ⑦이 확인하고, 닿지 않으면 이 둘은 뺀다). 까닭 줄은 `oppdata:opponent_NN → <줄기,…>`. 그림 경로(`<Art>_art.tres`, `assets/art/opponents/<Art>/*`)는 위의 Art 역방향 조회 그대로다 — 판정이 닿지 않으니 넓히지 않는다.
- 테스트 파일 자체: `tests/<줄기>.gd`가 `TEST_FILES`에 있으면 그 파일(그 파일이 `StatsFiles`에 있으면 그 파일의 통계 층도). `TEST_FILES`에 없는 `tests/*.gd`는 표에 줄이 없으면 전부.
- `TestChunks` — 조각 넷(A · B · C · D, 파일 줄기 배열). 작업 0 ③이 지금 쓰는 조각 넷의 나눔을 옮긴다(086의 `%TEMP%\bravi-086\shard*.txt`, 없으면 `TEST_FILES` 차례를 named.txt의 시간으로 넷에 고르게). 새 `score_script_tests`는 D.
- `StatsFiles` — 통계 층 테스트를 가진 파일 여섯(D5).
- **앞섬**: 한 경로는 `Full` → `FullFast` → (역색인(D2b) · `Rules` · `Opponents` · 테스트 파일 — 맞는 것을 모두 합친다) → `Ignore` → 모름(= 전부)의 차례로 처음 맞는 칸을 따른다(`scripts/commission/commission.gd`는 `FullFast`의 글롭에도 맞지만 `Full`, `opponent_01`은 상대 줄에도 맞지만 `Full`, `docs/story/characters.md`는 `Ignore`의 `docs/*`에도 맞지만 역색인이 앞서서 `character_tests`).

`-DryRun`(그리고 매 실행의 첫머리)이 표를 검사하고 어기면 종료 코드 2로 멈춘다: ① `run_tests.gd`의 `TEST_FILES`(정규식으로 읽는다)가 조각 넷에 정확히 한 번씩 ② 표의 테스트 줄기마다 `TEST_FILES`에서 `contains` 맞음이 정확히 하나(러너의 `_matches`가 `contains`라서) ③ UI 조각마다 `ui_shots.gd`의 `_plan` 이름(정규식 `\["([a-z0-9-]+)", _`)에 하나 이상 맞음 ④ `Opponents`의 열쇠가 `data/opponents/opponent_*.tres`와 같은 집합 ⑤ `run_tests.gd`의 `STATS_IDS`가 `StatsFiles` 안에서 모두 찾아진다(파일을 Grep) ⑥ 역색인이 훑는 파일(D2b) 가운데 **지어지는 `res://` 경로**(`res://`로 시작하는 문자열 바로 뒤에 `%`나 `+`가 오는 꼴, 또는 `%`가 든 `res://` 문자열 — 작업 0 ⑥이 정규식을 확정한다)를 가진 파일은 `Rules`의 `hand` 줄이나 `OpponentShared`에 그 줄기가 있어야 한다. 단, `/`로 끝나는 폴더 문자열은 D2b가 폴더로 세니 빠진다. 이 검사가 앞으로 새 테스트 파일 · 새 상대 · 새 장이 표나 역색인에 자리를 얻게 한다.

### D2b. 역색인 — 테스트가 싣는 경로를 저절로 (결정 2490, v2)

check.ps1이 돌 때마다(`-DryRun` 포함, Godot 없음) 짓는다. 디스크에 남기지 않는다. 몇 초 안을 목표로 한다.

- **훑는 파일**: `TEST_FILES`의 파일마다 그 파일과, 그 파일이 `preload` · `load` · 문자열로 가리키는 `res://tests/*.gd`(도우미 — `story_tables.gd` · `story_fixture.gd` · `event_digest.gd` · `opponent_states.gd` · `old14.gd` 등)를 닫힐 때까지 따라간다. 도우미에서 나온 경로는 그 도우미를 싣는 모든 테스트 파일의 것이다. 도우미 파일 자신이 바뀌면 그것을 싣는 테스트 파일들을 고른다(v1의 golden-digest · test-helpers의 테스트 쪽을 대신한다).
- **경로 읽기**: 따옴표 안의 `res://…` 글자. `/`로 끝나는 문자열은 폴더다. 그 폴더 아래 모든 파일을 실은 것으로 센다(`load_tree` · `DirAccess`로 읽는 꼴. 상수 이름으로 넘겨도 문자열이 폴더라서 같다). 지어지는 경로(검사 ⑥의 꼴)는 읽지 않는다. 그 파일은 손 줄이 맡는다.
- **데이터의 그림 한 단계**: 실은 경로 가운데 `data/**/*.tres`의 `ext_resource`·`res://` 참조 중 그림인 것(`data/opponents/*_art.tres`, `assets/*`)을 따라간다. 따라간 `*_art.tres`에서 `assets/*`로 한 번 더 간다(테스트 → 데이터 → 그림 → 그림 파일, 거기서 멈춘다). **역색인은 데이터 → 데이터(의뢰 → 상대, 날 → 의뢰)를 따라가지 않고 그림만 따라간다.** 상대 판정 파일의 닿음은 `Opponents`가 의뢰 · 일정 폴더의 독자와 걷기를 더해 막는다(D2, v2.1 T5). 남는 것은 R1(통계 층)에 둔다.
- **쓰임**: 바뀐 경로(`.uid` · `.import`를 뗀 것)가 실은 경로나 폴더 아래에 들면 그 테스트 파일의 빠른 층을 고른다. 통계 층은 고르지 않는다. 통계 층은 `Full` · `-Sim` · 테스트 파일 자체가 바뀔 때만이다(D5). `Ignore`보다 앞선다(T3). 그래서 `docs/story/characters.md`(`character_tests` 8행), `assets/MANIFEST.md`(`ninth_opponent_tests` 20행)가 그 테스트를 고른다.
- `-DryRun`은 까닭 줄에 `idx:<경로> → <줄기,…>`를 경로마다 앞의 다섯까지 찍는다. 작업 0 ⑥의 손 표와 견주는 데 쓴다.

### D3. 기본 바탕 — 가장 가까운 "믿는" 조상 (결정 2491)

`-Base`가 없으면 `HEAD`, `HEAD~1`, … 50개까지 거슬러 **캐시에 "믿음" 표지가 있는 트리의 커밋**을 바탕으로 삼는다. 표지는 한 실행이 모두 통과했고 그 실행이 `-Full`이었거나 그 실행의 바탕이 믿는 트리였을 때만 적는다(귀납: 믿는 트리 + 바뀐 경로의 고름이 통과 = 믿는 트리). 50개 안에 없으면 `-Full`. 요약에 `base <커밋> (trusted|explicit|none → FULL)`.

까닭: `HEAD`만 보면 확인 없이 커밋한 것(문서 커밋 · 다른 세션이 합친 것)을 놓친다. 커밋 뒤의 V4는 저절로 캐시가 맞는다(D7). 되돌리기 쉽다(기본값 한 줄).

### D4. 가져오기는 한 번 (결정 2492)

check.ps1 한 번에 `--import` 한 번. 오류 줄(verify의 `$errorPattern` + `leaked|Parse Error` — 73 · 80행)이 있으면 **한 번 더 가져와 둘째로 판정**하고 첫째는 `import-first.log`에 둔다(요약 `import: OK (retried)`). 글꼴 오류가 첫 가져오기에만 나는 까닭(verify 75행 주석)을 지키되, 깨끗하면 한 번으로 끝난다. 캐시가 다 맞거나 고른 것이 없으면 0번. 그 뒤 모든 걸음은 `-SkipImport`(verify에 새 `-SkipImport` — D9).

### D5. 두 층 (결정 2493)

`run_tests.gd`에 `--layer=fast|stats`. **인자가 없으면 지금 그대로(전부, 출력 같음)** — 다른 세션의 `verify.ps1` · `run_tests.ps1`의 뜻을 지킨다. "빠른 층이 기본"은 check.ps1의 기본이다. 통계 층 = 봇이 판을 여러 번 치르는 테스트 아홉(named.txt의 시간, 합 약 120초 = 한 벌의 31%):

| id | 파일 · 함수 | 초 | 까닭 |
|---|---|---|---|
| T13 | `core_tests.gd` `t13_duel_length` | 10.1 | 시드 30 판 길이 |
| T20 | `commission_tests.gd` `t20_lengths` | 7.2 | 의뢰별 시드 30 |
| T90 | `commission_tests.gd` `t90_day_lengths` | 7.3 | 날마다 시드 30 |
| T43 | `part_tests.gd` `t43_lengths` | 26.1 | 부위별 시드 30 |
| T46 | `part_tests.gd` `t46_parry_window` | 6.4 | 덧붙임 둘의 `_sim` 판 길이 넷(앞의 규칙 단언도 판정 영역 — 판정이 바뀔 때 돈다) |
| T48 | `bind_tests.gd` `t48_lengths_and_display` | 3.3 | 엉킴 시드 30 |
| T50 | `lunge_tests.gd` `t50_balance` | 23.2 | 선공 밸런스 시드 30 |
| T226 | `lunge_tests.gd` `t226_lunge_only_by_limit` | 14.1 | 제한 시간 후보 × `T226_SEEDS` |
| T205 | `part_effect_tests.gd` `t205_all_commissions` | 22.4 | 모든 의뢰 × 봇 셋 × 씨앗 둘 |

빼 둔 것(빠른 층에 남는다 — 표로 고른다): T134(골든 56줄 — 상대 · 판정 데이터의 가장 싼 지킴이라 상대 줄이 늘 고른다), T308 · T77 · T111 · T115(봇 통계가 아니다). `StatsFiles` = `core_tests` · `commission_tests` · `part_tests` · `bind_tests` · `lunge_tests` · `part_effect_tests`.

러너의 꼴: `const STATS_IDS: PackedStringArray`(TEST_FILES 뒤). `--layer`가 있을 때만: 파일을 실을 때 `FILE,<줄기>,<남긴 수>` 줄, 끝에 `LAYER,<층>,<남긴 수>,<뺀 수>` 줄. `--layer=stats`이고 `--only`가 없을 때 남긴 id 집합 ≠ `STATS_IDS`면 `FAIL`(종료 1). `run_tests.ps1`에 `-Layer <fast|stats>`(없으면 지금 그대로) — `-Only`와 함께 `-- --only=… --layer=…`.

### D6. UI · 찍기 거르기 (결정 2494)

- `ui_shots.gd`에 `--only=<조각,…>`: `_plan`을 다 지은 뒤(168행 뒤) 이름에 조각이 든 장만 남기고 **앞 장을 붙인다** — `PREREQ = {"pair-counter": ["pair-settle"], "title-save": ["pair-closing"]}`(장 사이의 상태 `_pair_day` 305 · 313행, `_closing_day` 331 · 357행. `_story_sched` · `_knot_sched` · `_real_sched`는 스스로 채운다 — 1441 · 1447 · 1618행). 작업 0 ④가 다른 공유 상태(멤버 변수를 한 장이 쓰고 다른 장이 읽는 곳)를 Grep해 더한다. 원래 차례는 지킨다. 거른 실행만 첫머리에 `ui-only,<수>,<이름;…>` 줄. `UI SHOTS OK <n>`의 n은 남긴 수(지금 코드 그대로 `_plan.size()`).
- `run_ui_shots.ps1`에 `-Filter <조각,…>`: 두 실행 갈래(103~108행) 모두 `-- "--only=<조각>"`. 거를 때 `$count`는 `ui-only,` 줄의 수(줄이 없거나 0이면 FAIL "no shot matched"). 이름이 박힌 판정(124~236행의 fit · practice · many · story · wearhit 목록 셋 · shop · book, 247~332행의 helpfit · storyfit)은 **고른 장에만** — 목록은 정의 바로 뒤에 `Want` 함수로 거르고, 한 장짜리 판정(`fit,select` · `practice,select` · `many,select-many` · `story,select-story` · `book,closing-tale-full`)은 그 장이 골렸을 때만. `counterfit`는 이미 `state,` 줄로 세니 그대로, `display,1,0`은 늘. 거르지 않으면 한 줄도 다르지 않다.
- 상대 · 패턴: 거르개가 이미 있다(`-Opponent` · `-Only`). verify에 넘기는 인자만 더한다(D9).

### D7. 결과 캐시 (결정 2495)

- 자리 `C:\godot\.bravi-verify-cache\<트리 해시>\`(모든 작업 나무 · 세션이 함께 — 해시가 내용이니 나눠 써도 맞다). 트리 해시: 작업 트리가 깨끗하면 `git rev-parse HEAD^{tree}`, 아니면 `git rev-parse --git-path index`를 임시 파일로 복사해 `GIT_INDEX_FILE`로 걸고 `git add -A` → `git write-tree`(진짜 인덱스는 건드리지 않는다, `.gitignore`를 따른다).
- 단위와 열쇠(열쇠에 Godot 판 `--version`을 넣는다): 테스트는 (파일 줄기, 층) — `FILE,` 줄로 PASS · FAIL 줄을 파일에 나눈다. UI는 장 하나(창 · 헤드리스 따로) — 그 장의 `state,` · `size,` · `fit,` · `wearhit,` · `*fit,` 줄과 `-Shots`면 PNG SHA-256. 상대 · 패턴은 (걸음, 거르개). `smoke` · `counter` · `storygold*`는 걸음. 봇은 단계 이름 — `stat,` · `score,` 등 verify가 찍는 줄.
- 고른 단위가 그 트리에 모두 OK로 있으면 Godot 0(요약 `cache: hit N/N`). 일부만 있으면 없는 것만 돌린다. 실패한 단위는 다시 돈다.
- 견줌: 단위마다 바탕 트리(D3)의 같은 단위가 있으면 줄을 견준다(테스트 수 · UI 장 줄 · PNG 해시 · 골든 줄 · 봇 줄) — 요약에 걸음마다 `(vs base: same | diff n)`, 자세한 것은 `<LogDir>\compare.txt`. `-NoCache`면 같은 트리의 앞 기록과도 견준다(결정성 · 거르개 확인). **바탕(V0)은 따로 재지 않는다** — 앞 계획의 `-Full`이 남긴 캐시가 바탕이다.
- 쓰기는 임시 폴더에 쓰고 이름을 바꾼다(두 세션이 같은 트리를 쓸 때). 트리 폴더 300개를 넘으면 오래된 것부터 지운다.
- 키 밖의 것(`.godot` 가져오기 캐시, `user://`)이 결과를 바꿨다고 의심되면 `-NoCache`.

### D8. 요약 25줄 안팎 (결정 2499)

표준 출력은 요약만(걸음의 출력은 `<LogDir>\<걸음>.log`). `<LogDir>\summary.txt`와 캐시에도 같은 것. 꼴:

```
check: tree 3f9c1e0 (dirty) base 0643c0d (explicit) changed 52 paths
why: opp:opponent_14 45, ignore 5, test-file 2
select: tests fast 11 files [B C] | stats no | steps opponent(opponent_14) pattern(opponent_14) ui(1: select-ugo)
import: OK [13s]
tests B fast: ALL PASS 38/38 [21s] (vs base: same)
tests C fast: ALL PASS 22/22 [14s] (vs base: +1)
opponent: OK (OPPONENT SHOTS OK 57) [16s]
pattern: OK (PATTERN SHOTS OK 41) [24s]
ui: OK (UI SHOTS OK 1) [9s] (vs base: same 1)
fail: -
cache: C:\godot\.bravi-verify-cache\3f9c1e0… (ran 5, reused 0) | godot runs 5
logs: C:\Users\…\Temp\bravi-check\20261208-140102
CHECK: OK [1m52s]
```

실패면 `fail:` 아래 `FAIL Tnn …` · 걸음의 실패 줄을 10줄까지. 봇 줄은 요약에 넣지 않고 `<LogDir>\bots.txt`(요약에 그 경로). 종료 코드 0 통과 · 1 실패 · 2 표 · 인자 오류 · 3 차례를 못 받음.

### D9. verify.ps1에 더할 것 (새 인자만 — 기본 출력 그대로)

`-SkipImport`(75~87행을 감싼다 — 그때 `import: SKIPPED` 한 줄), `-UiFilter <조각>`(→ `ui` 걸음에 `-Filter`), `-OpponentPath <res 경로>`(→ `opponent`에 `-Opponent`), `-PatternOnly <줄기>`(→ `pattern`에 `-Only`), `-StatsOnly`(`-Stats`와 함께 — 기본 걸음을 빼고 봇 단계만. 69행은 건드리지 않고 70행 뒤에 새 줄로 거른다: 규칙 갈래가 69행 끝에 단계를 덧붙이니 같은 줄의 충돌을 피한다). 걸음 인자는 396~398행 뒤의 새 줄에서. check.ps1은 테스트를 `run_tests.ps1`로 직접(조각마다 한 프로세스), 나머지 걸음은 `verify.ps1 -SkipImport -Only <걸음들> … -LogDir <check의 폴더>` 한 번으로 부른다.

### D10. 대본 채점 · 봇 단계 · 실행 주체 · 주기 (결정 2496 · 2497 · 2498)

- **대본 채점 `tests/score_script_tests.gd`(T490)** — 채점이 기록의 순수 함수라서(근거) 표 한 줄 = (의뢰 경로, 대본 이름, 이벤트 열, 끝 사유, 띠 [lo, hi], 끝나는가). 이벤트는 작은 짓기 함수(`_attack(t, result, part, extra)` · `_strike(t, result, extra)` · `_stagger(t, end)` · `_tell(t, extra)` · `_guard(t, fresh)` 등 — 열쇠 이름은 `duel_record.gd` 7~53행의 주석, 본은 이미 기록을 손으로 짓는 T335 · T130 · T153 · T17)로 짓는다. 단언 ① `commission.evaluate(record)`가 띠 안 ② "끝나는가"가 참이면 이벤트를 하나씩 더하며 부른 조건의 `check_end`가 **마지막 이벤트에서 처음** 비지 않고, 거짓이면 끝까지 빈다. 예시 줄(085 · 086의 의뢰 — 줄마다 "해냄" 대본 하나와 그 의뢰 봇 단계의 `*wrong` · `*naive` · `*rash` 쌍둥이가 본뜨는 실수 대본 하나): `chains/masterpiece_1`(TARGET_PART 몸통) · `masterpiece_2`(HOLD) · `masterpiece_3`(SPAR) · `wedding_1`(DISARM) · `wedding_2`(FIRST_BLOOD) · `wedding_3`(TARGET_PART 모자) · `variants/draper_awning`(FIRST_BLOOD) · `variants/bet_hand`(TARGET_PART 칼 든 손 유효타만), 그리고 타입을 다 덮으려 `throw_match.tres`(THROW_UNDETECTED) 한 쌍. **띠의 값은 조건 코드를 읽어 손으로 셈해 적고**(손셈 기록에 짚을 것: THROW_UNDETECTED는 `end_reason == PLAYER_DEFEATED`이고 `elapsed` ≥ 30이어야 한다 — 실수 대본은 이 둘 가운데 하나를 어긴다), **돌려 본 값이 다르면 숫자를 맞추지 말고 멈춰 보고한다.** id는 T490(작업 0 ①이 비었는지 본다 — 087이 T440대를 쓸 것).
- **앞으로의 규칙**(`docs/rules/workflow.md`): 새 의뢰가 이미 있는 (조건 타입 × 상대 × 단의 띠)이면 봇 단계 대신 대본 줄 둘(해냄 · 실수). 봇 단계(`-Bots`)는 새 상대 · 새 공방 규칙 · 판정이 바뀐 계획 · 새 조건 타입 · 계획이 밸런스 위험으로 짚은 짝에만. 대본 줄이 못 지키는 것 — "그 상대 · 단에서 해낼 수 있는가" — 은 봇 단계와 T205(통계 층, `-Full`)의 몫이라고 적는다.
- **실행 주체**: 메인이 `check.ps1 -Turn <세션 이름>`을 **직접 백그라운드로** 걸고(차례표는 check.ps1이 Godot가 필요할 때만 받고 놓는다 — 메인의 백그라운드 명령이 둘에서 하나로, 캐시가 맞으면 차례도 0) 완료 알림의 요약만 읽는다. verifier는 요약으로 안 되는 묶음(PNG 해시 · 사각형 견줌 같은 긴 수동 비교)에만. playtester는 그대로 창에서만. "세션 모델이 Fable 5.2이면 어떤 테스트도 돌리지 않는다"는 남긴다. `workflow.md` 85~88행의 "메인은 테스트를 직접 실행하지 않는다"는 "`check.ps1`만 예외(백그라운드, 사용자 2026-12-08), 게임 · `play.ps1` · 다른 러너는 그대로"로. 임시 결정 — `-Turn`을 빼면 지금의 두 단계(메인이 `wait_turn` 백그라운드 → check.ps1)로 돌아간다.
- **전부 돌리기의 주기**: 계획 번호가 바뀌는 커밋(HANDOFF "다음은 NNN" 직전)마다 `check.ps1 -Full` 한 번(판정에 닿은 계획만 `-Bots`). 그 캐시가 다음 계획의 바탕(D3 · D7). 덧계획 사이는 기본 고름.

## 작업 목록

구현은 Sonnet 구현자 하나. Edit로만 고치고 고친 뒤 다시 읽지 않는다. 큰 파일은 적힌 범위만 읽는다: `tests/verify.ps1`(84KB) 1~110행 · 389~453행, `tests/ui_shots.gd`(115KB) 54~240행 · 297~360행 · Grep으로 찾은 자리. 모든 `.ps1` · `.psd1`은 ASCII만(PowerShell 5.1이 BOM 없는 파일을 ANSI로 읽는다). 새 이름(`check.ps1` · `impact.psd1` · `score_script_tests` · `STATS_IDS` · `PREREQ` · `T490` · `-Layer` · `-Filter` · `-UiFilter` · `-OpponentPath` · `-PatternOnly` · `-StatsOnly`)은 먼저 Grep해 겹침 0.

| # | 작업 | 대상 | 완료 확인 |
|---|---|---|---|
| 0 | **사전 읽기**(고치지 않는다) — 기록 `%TEMP%\bravi-q01\work0.md`: ① `git status` 깨끗 · HEAD `1a9a271` · T490 · T491과 결정 2490~2499가 비었다(`tests/` · `docs/DECISIONS.md` Grep) ② 지금 테스트 수 339(`docs/HANDOFF.md`의 086b C2 줄 또는 086b 계획 V4 — 다르면 그 수를 (c)의 바탕으로) ③ 조각 넷의 나눔(`%TEMP%\bravi-086\shard*.txt`, 없으면 named.txt로 짓는다) ④ `ui_shots.gd`의 장 사이 공유 상태(멤버 변수를 쓰는 장 · 읽는 장 — `_pair_day` · `_closing_day` 밖) ⑤ 통계 층 아홉 함수와 그 도우미가 **경로 상수로 직접** 싣는 상대 · 규칙 경로(`StatsOpponents` — 의뢰 · 날 폴더를 거친 것은 적지 않는다. D2 `Full`) ⑥ 지어지는 `res://` 경로의 목록: 테스트 파일 · 도우미에서 `res://` 문자열 바로 뒤에 `%`나 `+`가 오거나 문자열 안에 `%`가 든 줄을 Grep한다(예: `"res://data/opponents/opponent_%02d.tres" % n`). 파일 · 줄 · 뜻하는 글롭으로 적는다. 이 목록이 `hand` 줄 · `OpponentShared`와 검사 ⑥의 정규식이 된다. 폴더 문자열(`/`로 끝남)과 데이터 `.tres`의 그림 참조 꼴(`ext_resource` 줄)도 몇 개 적어 둔다 ⑦ 상대 열넷의 그림 줄기 · 연습 화면 장, 그리고 상대 데이터가 그림 `.tres`를 참조하는지(D2b의 한 단계가 닿는지). (v2.1) 걸음 `storygold` · `storygold100`의 걷기가 의뢰의 상대로 결투 결과를 내는지(상대 데이터를 싣고 결투 · 채점을 도는지 — 닿지 않으면 D2 판정 파일 줄에서 두 걸음을 뺀다) ⑧ 085의 커밋 범위(`git log --oneline --grep="^085 C"`) | 기록 | 여덟 답이 기록에 있다. ⑥이 `hand` 줄 · `OpponentShared` · 검사 ⑥의 근거다 |
| 1 | **층**: `STATS_IDS` · `--layer` · `FILE,` · `LAYER,` 줄 · stats 검사(D5) | `tests/run_tests.gd`(12~91 · 138~207행), `tests/run_tests.ps1`(12~18 · 46~61행 · 머리 주석 한 줄) | 인자 없는 실행의 출력이 지금과 같다(새 줄 0). `STATS_IDS` 아홉이 D5의 표와 같다 |
| 2 | **UI 거르개**: `--only` · `PREREQ` · `ui-only,` 줄, `-Filter`와 고른 장에만 거는 판정(D6) | `tests/ui_shots.gd`(73~76 · 168~169행 뒤), `tests/run_ui_shots.ps1`(30~38 · 84 · 101~108 · 124~332행 · 머리 주석 한 줄) | 거르지 않는 실행의 판정 · 출력이 그대로. `PREREQ`에 작업 0 ④의 짝이 다 있다 |
| 3 | **verify 인자**(D9) | `tests/verify.ps1`(머리 주석 43행 앞 한 줄, 44~51 · 70행 뒤 · 75~87 · 397행 뒤) | 69행 · `$scripts` · `$extra` 표의 diff 0. 새 인자 없이 부른 출력이 그대로 |
| 4 | **대본 채점 T490**과 `TEST_FILES` 끝에 한 줄(D10) | `tests/score_script_tests.gd`(새), `tests/run_tests.gd`(90행 뒤) | 줄 열여덟(의뢰 아홉 × 둘), 조건 타입 여섯이 모두 한 줄 이상. 띠의 손셈이 기록에 줄마다 |
| 5 | **표**(D2): `Ignore` · `Full` · `FullFast` · `Rules`(손 줄만 — `hand` 포함) · `Opponents`(`Art` · `Ui`만) · `OpponentShared` · `StatsOpponents` · `TestChunks` · `StatsFiles` | `tests/impact.psd1`(새) | `Import-PowerShellDataFile`이 읽는다. ASCII |
| 6 | **check.ps1 — 고름 · 역색인 · 검사 · 가져오기 · 실행 · 요약**(D1 · D2 검사 ①~⑥ · D2b · D3 · D4 · D8 · D9) | `tests/check.ps1`(새, 머리 주석에 쓰는 법 — 다른 러너의 꼴) | `-DryRun`이 Godot 없이 끝난다. 표 검사 ①~⑥이 일부러 어긴 표 사본(임시 폴더)에서 종료 2. ⑥은 `hand` 줄 하나를 지운 사본으로 본다. 역색인을 짓는 데 걸린 시간을 `-DryRun` 요약에 찍는다(목표 5초 안) |
| 7 | **캐시**(D7): 트리 해시 · 단위 · 믿음 표지 · 견줌 · 지우기 · `-NoCache` | `tests/check.ps1` | 진짜 인덱스(`git status`)가 실행 앞뒤로 같다 |
| 8 | **V2**(메인, check.ps1로 — "확인" 절. 걸려서 고쳤으면 마지막 트리에서 V2b부터 다시) → 통과하면 **C1 커밋**(작업 1~4: 러너 · 거르개 · verify 인자 · T490) → **C2 커밋**(작업 5~7: 새 파일 `check.ps1` · `impact.psd1`만 — C1의 나무가 시험된 나무와 같은 동작인 까닭) → **V3** | — | V2 · V3의 기대. 두 커밋 뒤 `git status` 깨끗 |
| 9 | **문서 C3**: `docs/rules/workflow.md`(확인 도구 표 13 · 23 · 24행의 verifier 줄 → check.ps1, 34~36행 "테스트의 차례" → `-Turn`, 85~88행 → D10의 예외, 새 절 "확인의 고르기(Q01)": 기본 바탕 · 표와 역색인 · 모르는 경로는 전부 · 새 테스트 파일 · 상대 · 장은 표에 줄, 지어지는 `res://` 경로는 `hand` 줄(DryRun이 막는다) · 테스트가 읽는 문서도 역색인이 고른다 · 계획 번호마다 `-Full` · 대본 줄과 봇 단계의 경계 · 계획의 "확인" 절은 check.ps1 한 줄과 기대 요약 줄로), `CLAUDE.md` 11장의 "실행 확인은 싼 길부터" · "테스트의 차례" 두 줄(아래 문안), `.claude/agents/verifier.md`(1번 기본 명령 → `tests/check.ps1 <요청의 인자>`, 21행 "조각을 나눠 돈다" → check.ps1이 나눈다, 2번 출력 → 요약 그대로 · 실패면 `logs:`의 걸음 로그), `docs/DECISIONS.md` 2490~2499(끝에 덧붙임), `docs/PROGRESS.md` 끝, `docs/BACKLOG.md`(Q01-1 옛 의뢰 봇 단계를 대본 줄로 옮길지 · Q01-2 UI 거르개를 장 단위 표로 더 잘게), `docs/HANDOFF.md`(Q01 갈래 문단 + 규칙 갈래 알림 줄), 보고서 `docs/reports/Q01-test-diet.md` | 문서 | `check.ps1 -DryRun`이 "고를 것 없음 — Godot 0"(문서만). C3 뒤 `git status` 깨끗 |

`CLAUDE.md` 11장 문안(두 줄을 바꾼다 — 짧게):

- **실행 확인은 싼 길부터**(사용자 2026-11-25 · 12-08): 자동 확인은 메인이 `tests/check.ps1 -Turn <세션 이름>`(바뀐 파일로 고름 · 결과 캐시 · 요약 25줄)을 백그라운드로 걸어 요약만 읽는다. verifier는 요약으로 안 되는 긴 견줌에만, 창에서만 보이는 것은 playtester, 손맛은 사용자. 새 의뢰는 봇 단계 대신 대본 채점 줄. 계획 번호가 바뀌는 커밋 앞에 `-Full`.
- **테스트의 차례**(사용자 2026-11-28 · 11-30 · 12-08): check.ps1은 Godot가 필요할 때만 `wait_turn.ps1`로 차례를 받고 놓는다. 다른 Godot 묶음(verifier · playtester · 찍기)은 메인이 먼저 `wait_turn.ps1 -Name <이름> -MaxWaitSec 0`을 백그라운드로 받아 같은 이름을 넘기고, 끝나면 `-Release`. `sleep` 폴링 금지.

**메인이 할 일(계획 밖 파일)**: 메모리 `main-does-not-run-tests-or-game.md`(check.ps1 예외) · `verify-cheap-route-first.md` · `verifier-call-recipe.md` · `test-turn-queue.md`를 D10에 맞게, `MEMORY.md`의 그 줄들.

## 확인

모든 Godot 실행은 메인이 `check.ps1 -Turn q01`을 백그라운드로(이 계획에서 처음 쓰는 길 — verifier를 부르지 않는다). `-DryRun`은 Godot가 없으니 앞에서 바로.

- **V2a**(`-DryRun` 여섯 — v2.1에 ⑥, 작업 6 뒤): ① `-Base 0643c0d -Head 1565eb5` → 상대 `opponent_14`(까닭 `opp:opponent_14`), 테스트 = 역색인이 `opponent_14.tres` · `ugo_art.tres` · `assets/art/opponents/ugo/*` · 바뀐 골든에 대해 내는 파일 + `OpponentShared` + 바뀐 테스트 파일(`fourteenth_opponent_tests` · `stage6_tests`), 걸음 `opponent(opponent_14)` · `pattern(opponent_14)` · `ui(select-ugo)`. **기대 목록은 작업 0 ⑥ · ⑦과 `-DryRun`의 `idx:` 줄로 적는다.** 메인은 그 목록에 `fourteenth_opponent_tests`와 `opponent_14`를 경로로 싣는 파일(`story_tables.gd` 등 도우미를 거친 것 포함)이 든 것을 Grep으로 따로 맞춰 본다. **없어야 할 것**: `FULL`, 통계 층(`part_effect_tests`가 골려도 빠른 층만), `smoke`, `storygold*`, 거르개 없는 `ui`, `counter`. ② 085 범위의 diff에서 `tests/verify.ps1`(옛 규칙의 봇 단계 덧붙임 — 새 규칙에선 생기지 않는다)을 뺀 목록을 `-PathsFile`로 → commissions · schedule 줄(+ 그 범위에 있으면 clients), 역색인이 그 의뢰 · 날 파일과 폴더에 대해 내는 테스트(`commission_tests`처럼 의뢰를 경로로 싣는 파일 포함), `storygold` · `storygold100`, UI `select-*` · 이야기 장. 없어야 할 것: `FULL`, 통계 층, `opponent` · `pattern`. 그 범위에 표에 없는 경로가 나오면 그 경로를 보고하고, 분명히 매길 수 있으면 표에 줄을 더한다(아니면 `FULL`을 받아들이고 보고). ③ `-PathsFile`에 `scripts/duel/duel_core.gd` 한 줄 → `FULL` + 통계 층. ④ `docs/plans/Q01-test-diet.md` 한 줄 → 고를 것 없음, Godot 0. ⑤(v2, T3) `-PathsFile`에 `docs/story/characters.md` · `assets/MANIFEST.md` 두 줄 → `character_tests` · `ninth_opponent_tests`(까닭 `idx:`), `FULL` 아님, "고를 것 없음" 아님. ⑥(v2.1, T5) `-PathsFile`에 `data/opponents/opponent_14.tres` 한 줄 → 상대 `opponent_14`의 고름에 더해 의뢰 · 일정 폴더를 읽는 테스트 줄기(`commission_tests` 등)가 까닭 줄 `oppdata:opponent_14`에 나오고 (작업 0 ⑦이 닿는다고 했으면) `storygold` · `storygold100`. 통계 층 · `FULL`은 없음. 같은 꼴로 `data/opponents/ugo_art.tres` 한 줄 → 의뢰 폴더 독자 · `oppdata:` · `storygold*`가 나오지 않는다(그림 쪽 고름만).
- **V2b** `-Full`(작업 나무 W): 가져오기 1회(또는 retried), 조각 넷 빠른 층 합 **331** + 통계 층 **9** = **340**(작업 0 ②가 다른 수면 그 수 + 1), 두 층의 PASS id 집합이 겹치지 않고 통계 층 id = `STATS_IDS`, `smoke` · `opponent` 57 · `ui` 152 · `pattern` · `counter` · `storygold` · `storygold100` OK(086b V4의 결과와 같은 OK 줄), `CHECK: OK`. 걸린 시간을 적는다.
- **V2c** `-Full` 다시: `cache: hit`, `godot runs 0`, 15초 안. (e)
- **V2d** `-Ui select-ugo,pair-counter,title-save,counter-ch5,help,closing-shop -NoCache`: `RESULT: OK`, 고른 장(앞 장 포함)의 장 줄이 V2b 캐시와 **same 전부**(앞 장이 빠졌다면 `state,` 줄의 돈 · 날이 달라 여기서 걸린다). `-Tests fourteenth -NoCache`의 수가 V2b와 같다.
- **V2e** `-Base 0643c0d -Head 1565eb5 -NoCache`: ①의 고름 그대로 실제 실행 OK, **4분 안**(가져오기 포함). (b) — 이 범위에는 `opponent_14.tres`가 들어 있어 v2.1의 의뢰 · 일정 독자가 더해진다. 그 때문에 4분을 넘으면 R8대로 걸린 시간과 더해진 줄기를 보고만 하고 거르개는 더하지 않는다(덜 고르는 쪽으로 가지 않는다).
- **V3**(C1 · C2 커밋 뒤, 인자 없이): 기대 = **C2 커밋의 트리가 마지막 `-Full`(V2b)이 통과한 트리와 같다**. 그래서 바탕 = `HEAD`(믿음) → 바뀐 경로 0 · `cache: hit` · `godot runs 0`(V4를 건너뛰는 꼴의 증거). 다르면(V2b 뒤 한 줄이라도 고쳤다) 커밋 앞으로 돌아가 V2b부터 다시. C3 뒤 `-DryRun`은 "문서만 — Godot 0".

V2에서 걸리면: 고친 트리는 새 트리다(캐시 열쇠가 트리 해시라 남은 단위가 0이고, 작업 트리 W는 커밋이 아니라 D3의 믿는 바탕도 못 된다). 그래서 **마지막 트리에서 V2a(`-DryRun`, Godot 0) → V2b(`-Full`) → V2c~e → C1 · C2**의 차례로 다시 한다. V2b를 거치지 않은 트리는 커밋하지 않는다. 기존 출력이 달라진 것(인자 없는 `verify.ps1` · `run_tests.ps1` · `run_ui_shots.ps1`)이 보이면 멈춘다 — 다른 세션의 뜻이 바뀐 것이다.

## 규칙 갈래에 알릴 파일

`docs/HANDOFF.md`의 알림 줄(메인, C3): 규칙 갈래(가지 `r05c-*`, 나무 `C:\godot\bravi-r05b` 등)가 함께 쓰는 파일과 바뀐 점 — 모두 새 인자 · 새 줄이고 인자 없는 출력은 그대로다.

- `tests/verify.ps1` — `-SkipImport` · `-UiFilter` · `-OpponentPath` · `-PatternOnly` · `-StatsOnly`(70행 뒤 · 397행 뒤의 새 줄, 69행은 그대로).
- `tests/run_tests.gd` — `STATS_IDS`(91행 뒤), `--layer`, `TEST_FILES` 끝에 `score_script_tests`. 규칙 갈래가 `TEST_FILES` 끝에 파일을 더하면 같은 자리라 합칠 때 손으로 잇는다.
- `tests/run_tests.ps1` — `-Layer`. `tests/ui_shots.gd` — `--only` · `PREREQ`. `tests/run_ui_shots.ps1` — `-Filter`.
- 새 파일 `tests/check.ps1` · `tests/impact.psd1` · `tests/score_script_tests.gd`. **합친 뒤 규칙 갈래가 새 테스트 파일 · 상대 · UI 장을 더하거나 테스트에 지어지는 `res://` 경로(`%` · `+`)를 쓰면 `impact.psd1`에 줄을 더해야 check.ps1이 돈다(표 검사가 종료 2로 막는다).** 경로 문자열로 싣는 것은 역색인이 저절로 잡는다. 판정 경로(`scripts/duel/` 등)는 늘 `FULL`이라 규칙 갈래의 확인은 줄지 않는다(`-Full`과 같다).
- `docs/rules/workflow.md`, `CLAUDE.md` 11장, `.claude/agents/verifier.md`.

## 위험

- **R1 표가 덜 고른다(놓친 회귀)**: 모르는 경로는 전부, 판정 · 도구 경로는 전부 + 통계 층, 디렉터리 단위의 넉넉한 줄, 역색인(D2b), 표 검사 ①~⑥, 계획 번호마다 `-Full`. 남는 구멍(받아들인다 — 계획마다 한 번은 `-Full`이 돈다): ㉠ 의뢰 · 일정 데이터가 통계 층(T20 · T90 · T205)에 닿는 것을 그 계획의 끝 `-Full`까지 모른다. ㉡ (v2, T1) 상대 데이터(`StatsOpponents` 밖의 `opponent_NN.tres`)가 의뢰 폴더를 거쳐 T205 · T20에 닿는 것도 그 계획의 끝 `-Full`까지 모른다. ㉢ (v2.1, T5) 상대 판정 파일 → 의뢰 · 일정 폴더의 독자는 `Opponents`가 고른다(느려질 뿐 — R8). 상대만 바뀐 커밋에서 남는 구멍은 통계 층뿐이다(㉡).
- **R2 캐시가 틀린 통과를 준다**: 열쇠 = 트리 해시 + Godot 판 + 단위. `.godot` · `user://` 같은 열쇠 밖 원인은 `-NoCache`. 믿음 표지는 모두 통과한 실행에만.
- **R3 UI 거르개의 앞 장 누락**: 작업 0 ④의 Grep과 V2d의 줄 견줌이 잡는다.
- **R4 다른 세션의 뜻이 바뀜**: 새 인자만, 인자 없는 출력 그대로(작업 1~3의 완료 확인 · V2의 멈춤 줄). 같은 줄의 합침 충돌은 위 절.
- **R5 대본 줄이 "해낼 수 있는가"를 못 지킨다**: 규칙에 경계를 적고(D10), 새 상대 · 새 규칙 · 새 조건 타입 · 위험한 짝은 봇 단계. T205가 `-Full`에 남는다.
- **R6 메모리(2GB 안팎)**: Godot는 늘 하나씩, 테스트는 조각 넷 그대로. 보통의 고름은 3분 안이 목표(V2e는 4분 상한).
- **R8 역색인이 틀리게 고른다(v2)**: 덜 고르는 쪽은 Grep이 못 보는 경로다. 지어지는 경로는 검사 ⑥이 손 줄을 강제하고, 그 밖의 경로(변수를 거쳐 다른 파일에서 이어 붙이는 꼴, 게임 코드가 실행 중에 이름으로 싣는 그림)는 모름이 아니라 "안 골림"이 된다. 작업 0 ⑥ · ⑦의 기록과 V2a ①의 Grep 맞춤이 지금 것을 잡고, 앞으로의 것은 `-Full` 주기가 잡는다. 더 고르는 쪽은 폴더를 읽는 테스트가 그 폴더의 모든 변경에 골리는 것이다. 이것은 느려질 뿐 틀리지는 않는다. V2e의 4분 상한이 지나치면 보고하고, 표에 거르개를 더하지 않는다(덜 고르는 쪽으로 가지 않는다).
- **R7 086b 세션과의 합침**: `docs/DECISIONS.md` · `PROGRESS.md` · `HANDOFF.md` 끝에 덧붙이는 줄이 086b C3과 겹친다 — 메인이 합칠 때 차례대로 잇는다. `tests/`는 086b의 남은 작업(V4 · C3 문서)이 건드리지 않는다.

## 미룬 것

- (v2.1, T5 비차단 — 받아들이지 않음) 상대 판정 파일의 독자를 폴더 단위 대신 의뢰 `.tres`의 `ext_resource` 역조회(그 상대를 참조하는 의뢰 · 날 파일을 싣는 테스트만)로 좁히기 — BACKLOG 후보. 지금은 폴더 단위로 시작한다(넓게 고르는 쪽).

## 사용자 결정 필요

없다 — 열 갈래 모두 사용자가 승인한 추천 그대로이고, 남은 고름(기본 바탕 D3, 통계 층의 아홉 D5, 가져오기 다시 하기 D4, `-Turn`으로 차례를 check.ps1 안에 둔 것 D10)은 계획이 정했다. 모두 되돌리기 쉽다(기본값 · 표 · 상수 한 곳).
