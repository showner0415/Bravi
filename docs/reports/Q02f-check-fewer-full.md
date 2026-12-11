# 계획 Q02f 보고서 — 전체 확인을 덜, 한 번에, 600초 안에 (2026-12-11)

계획 `docs/plans/Q02f-check-fewer-full.md` v1.1 · 결정 7111~7115 · 가지 `tools-Q02`(작업 나무 `C:\godot\bravi-q02`) · 커밋 `ed29f63`(구현자 정의) · `73158a6`(C1 좁은 고름 · 실효 예산) · `813bbcd`(C2 찍기 나란히) · `69a2876`(C3 차례 대기 상한). 검토: tech 2회(1회차 REVISE T1 · T2 · T3 → 메인이 통과 조건 그대로 v1.1, 2회차 APPROVE). design은 해당 없음(도구만).

## 1. 한 일

사용자 지시(2026-12-11): "쓸모없이 시간 소모 요소를 전부 줄인 건가? 확인해줘" → "다 고칠 때까지 멈추지 말고 진행, 선택은 스스로 최선으로".

메인이 잰 것(12-08~12-11 세션 기록): 메인의 `check.ps1` 부름 509번 · 합 43시간(다른 도구 전부를 합친 것보다 큼). `-Full` 143번(732분), 파일 하나 때문에 전체로 넓어진 것 78번(572분 — 대부분 `impact.psd1` · `run_tests.gd` · `verify.ps1`의 등록 변경). 600초를 넘겨 백그라운드로 넘어간 부름 21번. Q02의 고친 `check.ps1`은 작업 나무 13개 중 `bravi-q02`에만 있었다.

- **공용을 세 작업 가지에 합침**: `story-088`(cbfb6dd) · `story-095b`(1e310cf) · `story-096e2`(e31b946). 문서 충돌은 공용 줄 먼저 · 가지 줄 뒤.
- **구현자 정의** `.claude/agents/implementer.md`(Sonnet, 결정 7111): 읽기 · 고치기 · 폴링 금지 규칙을 정의에 박음.
- **D1 도구 파일의 좁은 고름**(`tests/check.ps1` — `Get-DiffBody` · `Get-RuleKey` · `Get-ToolNarrowOne`, 결정 7112): `run_tests.gd`의 등록 줄 더하기, `impact.psd1`의 `TestChunks` · `Rules` · `Opponents`만 달라짐, `verify.ps1`(걸음 + 찍기, 테스트 없음). 꼴이 아니면 전부 그대로. 요약에 `tool-diff:` 줄.
- **D2 UI 찍기를 나란히**(`check.ps1` `-UiJobs` · `Start-UiJob` · `Start-PendingUi` · `Read-VerifyJob` · `Save-UiGroup`, `verify.ps1 -GodotLogFile`, `run_ui_shots.ps1 -LogFile`, 결정 7113): 기본 3개 · 몫 800MB, 다른 걸음과 겹쳐 돎.
- **D3 실효 예산**(결정 7114): min(`-Budget`, 570 − 차례 받은 때), 바닥 0.
- **D3b 차례 대기의 상한**(결정 7115, 계획에 없던 것 — 3절): 570 − 지난 초 − 200초까지만 기다리고 표를 쥔 채 PARTIAL.
- 문서: `docs/rules/workflow.md`(머리 표 · "확인의 고르기"), `CLAUDE.md` 11장 머리(implementer), `docs/DECISIONS.md` 7111~7115, `docs/BACKLOG.md`(Q02-1 닫음), `docs/PROGRESS.md`, 이 보고서.
- `scripts/` · `scenes/` · `data/` 0줄, 기존 테스트 단언 변경 0.

## 2. 직접 실행해서 확인한 것 / 못 한 것

작업 0(재기): 걸음 합 92초(smoke 18 · counter 14 · storygold 3 · storygold100 4 · opponent 3 · pattern 50), UI 찍기 네 묶음 합 239초(40 · 54 · 72 · 73), 찍기 Godot 하나의 봉우리 683MB(자손 합 689MB), 여유 6.3GB, 코어 6 → `$UiJobMB` 800 · `$DefaultUiJobs` 3. verifier 대신 메인이 표본기 스크립트로 쟀다.

- **V1**(같음): `-DryRun -PathsFile` 넷 + `-Base a538354~1 -Head a538354` — 고치기 전 출력과 다섯 모두 같음(트리 해시 · 초만 빼고).
- **V2**(좁힘): ⓐ 새 테스트 등록(run_tests.gd +1줄 · TestChunks +1) → `why: tool-diff 2, test-file 1` · `tests fast 1 files [D] | stats no | steps none`. ⓑ `trials` 규칙에 줄기 더함 → `tests fast 7 files | steps ui(10)`. ⓒ verify.ps1 주석 한 줄 → `tests fast 0 files | steps smoke counter storygold storygold100 opponent(all) pattern(all) ui(all 156)`.
- **V3**(전부 그대로): ⓐ `STATS_IDS` 줄 고침 → `full because: tests/run_tests.gd`. ⓑ `Full`에 글롭 더함 → `full because: tests/impact.psd1`. ⓒ `TestChunks`에서 줄기 뺌 → 표 검사가 먼저 막음(`CHECK: FAIL (table check)` 종료 2 — 전부보다 엄한 쪽). ⓓ ⓐ + verify.ps1 → 전부. ⓔ `-Full`이면 좁히지 않음(고치기 전과의 차이는 그때 추적 안 된 계획 파일 한 줄뿐).
- **V4**(D3): `BRAVI_CHECK_FG_SEC=1` → `budget: effective 0s of 450s (turn at 4s)`, 첫 조각만 돌고 `smoke: left (budget)` · `counter: left (budget)` · `CHECK: PARTIAL` 종료 4. 환경 없이 → `CHECK: OK [1m08s]`.
- **V5**(나란히 = 차례): UI 42장을 세 묶음으로 — 고치기 전 차례 실행의 기록과 `rec,same,42` · diff 0 · missing 0 · `RESULT same`. `ui wall: 23s, jobs 3, max running 3`(차례로는 약 65초). 묶음 폴더마다 Godot 로그가 따로, `settle,` 줄 0.
- **V6**(한 부름, 트리 3594a31): `check.ps1 -Turn q02f -Full -NoCache -Budget 450` 한 번 → `CHECK: OK [8m14s]`(차례 대기 142초 포함 — 일은 352초). `tests wall: 186s, jobs 4`, `ui wall: 139s, jobs 3, max running 3, waits 0`, min free 5464MB. 테스트 410개 · 걸음 넷 · 상대 57 · 패턴 125 · UI 156장 모두 `(vs base: same)` — 바탕(b486f80)의 기록은 옛 코드가 차례로 만든 것이다.
- **D3b**: 앞에 다른 세션의 표 둘이 있을 때 `BRAVI_CHECK_FG_SEC=205` → `turn: still waiting after 11s (place kept)` · `CHECK: PARTIAL` 종료 4, `-Status`에 `q02f` 표가 남음. 실제 줄에서도 한 번(374초 뒤 PARTIAL → 같은 명령으로 142초 더 기다려 받음).

확인 못 한 것: 메모리가 모자라 UI 묶음이 문턱에서 기다리는 길(`waits` > 0)과 고리 ③의 "문턱 무시하고 하나"는 돌려 보지 못했다(여유 5GB 이상). 계획 V6 ①(같은 트리의 `-UiJobs 1` 기록과 견줌)은 차례표가 붐벼 건너뛰고 바탕 기록과의 견줌으로 대신했다(3절). 구현자 정의는 새 세션에서야 실리니 이번에는 general-purpose(sonnet)로 불렀다.

## 3. 설계와 다르게 한 것과 까닭

- (가) **D3b는 계획에 없던 고침**이고 검토를 거치지 않았다 — V6 ①을 돌리다 차례 대기만으로 16분 49초가 걸려 600초를 넘긴 것을 보고 메인이 더했다(계획 위험 R3의 자리).
- (나) V6 ① 생략 — 다른 두 세션(`story-088` · `r08e`)이 차례표에 있어 전체 확인 두 번 더 돌리면 그쪽을 30분 넘게 막는다. `(vs base: same)`이 같은 것을 더 세게 증명한다(바탕 기록은 옛 코드의 차례 실행).
- (다) 차단이 셋인데 새 planner 없이 메인이 고쳤다(규칙은 둘 이하) — 셋 다 한 줄짜리이고 통과 조건이 구체적이었다. 재검토는 받았다.
- (라) 작업 0 ③의 메모리 재기를 verifier 대신 메인의 표본기로.
- (마) `impact.psd1`의 head 판은 `-Head`가 있어도 작업 트리의 표다(check.ps1이 원래 그렇게 읽는다). 주석만 고친 `impact.psd1`은 "달라진 것 0"으로 좁혀진다.

## 4. 사용자가 결정해야 할 것

① ~~Edit의 지연~~ **(허용함)**(메인 · 하위 에이전트의 Edit 2,600번이 평균 4~5초, 합 약 220분 — 스크래치패드는 0.1초라 자동 모드의 권한 검사로 보인다, 추정): 권한을 푸는 일이라 메인이 스스로 바꾸지 않았고, 사용자가 허용해(2026-12-11 "권한 허용할게") 사용자 설정 `~/.claude/settings.json`의 `permissions.allow`에 `Edit(//c/godot/**)`를 넣었다(결정 7116).
② **다른 작업 나무**(`bravi-u01` · `bravi-r02b` 등 공용보다 50커밋 넘게 뒤)는 건드리지 않았다 — 그 가지가 공용을 받을 때 실린다. `bravi-r02b`는 지금 `r08e` 세션이 옛 `check.ps1`로 돌고 있다.
③ **판정 코드의 전체 확인**(`commission.gd` 등)은 좁히지 않았다 — 회귀를 놓칠 위험. 좁히길 원하면 따로.
④ push.

## 5. 다음 작업 제안

새 세션들의 기록으로 효과 재기(부름 수 · PARTIAL 수 · `tool-diff` 줄이 뜬 횟수). 남은 것은 BACKLOG Q02-2 · 3 · 4 · 5.
