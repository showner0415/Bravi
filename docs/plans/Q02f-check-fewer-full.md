# 계획 Q02f — 전체 확인을 덜, 한 번에, 600초 안에 (v1.1 — tech 1회차의 T1 · T2 · T3을 통과 조건 그대로 메인이 고침)

- 갈래: 도구(Q02 덧계획) · 개발 단계 표 밖의 확인 도구 · 작업 나무 `C:\godot\bravi-q02`(가지 `tools-Q02`, dfd2377) — 이 계획의 모든 경로는 이 나무 안
- 근거: 메인이 잰 세션 기록(2026-12-08~12-11, 메인 지시문 "배경") · 보고서 `docs/reports/Q02-check-one-pass.md` 2 · 4절 · BACKLOG Q02-1 · Q02-3 · 결정 7106
- 검토: tech만(도구). 결정 D1~D3은 메인이 정함(사용자 "묻지 말고 최선으로") — 이 계획은 자리와 확인만 정한다.

## 목표와 범위

1. **D1** `tests/run_tests.gd` · `tests/impact.psd1` · `tests/verify.ps1`이 평소 꼴로만 바뀐 diff는 Full 대신 좁게 고르고, 그 까닭이 요약에 보인다. 꼴이 아니면 지금처럼 Full.
2. **D2** 이 기계에서 `check.ps1 -Turn q02f -Full -NoCache -Budget 450` **한 부름**이 `CHECK: OK`(못 닿으면 닿는 데까지, 수치 보고).
3. **D3** 실효 예산 = max(0, min(`-Budget`, 570 − t)), t = `$started`부터 차례를 받은 때까지의 초(차례 대기 + 그 앞의 색인). 줄었으면 요약에 한 줄. 0이면 첫 묶음만 돌고(지금의 "첫 묶음은 늘 시작" 그대로) 그 뒤 묶음은 모두 `left (budget)`(v1.1 T1).
4. 그 밖의 고름 출력은 고치기 전과 글자 그대로 같다(V1). 기존 테스트 단언 · `scripts/` · `scenes/` · `data/` 0줄. `.ps1`은 ASCII만(파일 머리의 까닭).
- 범위 밖: 규칙 파일(`scripts/commission/*` · `scripts/ai/*` 등)의 Full 좁히기, 조각 다시 나누기(Q02-3), 창 모드(`-Shots`)의 나란히.

## 고칠 자리(check.ps1 줄 번호는 dfd2377 기준)

| 자리 | 지금 | 고침 |
|---|---|---|
| 머리 주석 18~20행 · param 23~44행 | | `-UiJobs <n>`(기본 0 = 자동 `$DefaultUiJobs`, 1 = 지금 길) 한 줄 · D1 · D3 각 한 줄 |
| 356행 뒤(고름 앞) | | 새 함수 `Get-ToolNarrow` → `$toolNarrow`(경로 → 좁힘 표 또는 `$null`) |
| 377~380행 고름 고리 | Full 검사가 먼저 | 380행 앞: `$toolNarrow[$p]`가 표면 적용 · `Add-Why 'tool-diff'` · `continue`, `$null`이면 그대로 내려감 |
| 564행 뒤 | | D1이 하나라도 좁혔으면 `tool-diff: <파일별 까닭>` 한 줄(`-DryRun`에서도) |
| 624행 · 626~639행 `Test-BudgetStop` | `$elapsed -ge $Budget` | `$effBudget`(처음 `= $Budget`)과 견줌 |
| 678~682행 차례 | | 차례 뒤 t와 `$effBudget` 계산, 줄면 `budget: effective <e>s of <B>s (turn at <t>s)` |
| 753~776행 `Get-JobReserveMB` · 846행 | 몫 `$TestJobMB` 고정 | 인자로 몫을 받음(846행은 `$TestJobMB`를 넘김 — 동작 같음) |
| 882~898행 `Invoke-VerifyBatch` | 동기 `& powershell` | 그대로 두고 옆에 `Start-VerifyJob` · `Read-VerifyJob` |
| 945~987행 묶음 고리 · 965~985행 UI 기록 | 차례로 | UI 기록을 함수 `Save-UiGroup`로 빼고(내용 그대로), 나란히 길을 더함 |
| 1044행 뒤 | | 나란히 UI가 돌았을 때만 `ui wall: <s>s, jobs <n>, max running <k>, waits <w>` |
| `tests/verify.ps1` param 45~56행 · 433~435행 | | `-GodotLogFile <f>`(빈 글 = 지금과 같음) → `ui` 걸음에만 `-LogFile <f>` |
| `tests/run_ui_shots.ps1` param 33~43행 · 113 · 117행 | | `-LogFile <f>`(빈 글 = 명령 글자 그대로) → `--log-file "<f>"`(`run_tests.ps1` 67행과 같은 꼴) |

## 설계

**D1 `Get-ToolNarrow`** — `$baseCommit`가 있고 `-PathsFile` · `-Full`이 아닐 때만 만든다(아니면 빈 표 → 출력 그대로). base 글은 `git show <base>:<경로>`, head 글은 `-Head`면 `git show <head>:<경로>`, 아니면 작업 트리 파일. diff는 `git diff -U0 --no-color --no-renames <base> [<head>] -- <경로>`.
- `tests/run_tests.gd`: `+++`/`---`/`@@`를 뺀 바뀐 줄이 모두 `+`이고 `^\+\s*"res://tests/([a-z0-9_]+)\.gd",\s*$`이며 그 줄기가 `$testStems`에 있으면 → 그 줄기들의 fast 테스트. 까닭 `run_tests.gd +<n> stem`.
- `tests/impact.psd1`: base 글을 임시 `.psd1`(`[IO.Path]::GetTempPath()`, 끝나면 지움)에 써 `Import-PowerShellDataFile`. 최상위 키 집합이 같고 `Full` · `FullFast` · `Ignore` · `StatsOpponents` · `OpponentShared` · `StatsFiles`가 각각 `-join '|'`로 같아야 한다. 그때 — `TestChunks`: head에 새로 생긴 줄기 · 조각이 바뀐 줄기 → 그 fast 테스트, base에만 있는 줄기 → `$null`. `Rules`: 이름으로 맞대어 정규형(키를 정렬해 `키=값들` 이음)이 다른 것 · 새 것 → 그 규칙의 `Tests`(`Add-TestStems`) · `Steps`(`Add-Step`) · `Ui` · `Sim`을 글롭이 맞은 것처럼, base에만 있는 이름 → `$null`. `Opponents`: 새 키 → 404~418행의 `opp:` 처리와 같게(`$sel.Opp` · 그 `.tres`의 색인 테스트 · `OpponentShared` · `Ui`), 바뀌거나 빠진 키 → `$null`. 까닭 `impact.psd1 chunks +<n> rules <m> (<이름들>) opp +<k>`.
- `tests/verify.ps1`: 테스트 조각은 `run_tests.ps1`로 돈다(check.ps1 734행 — 확인함, verify.ps1을 거치지 않음). → `Add-Step` smoke · counter · storygold · storygold100 · ui · opponent · pattern(= Full의 걸음 · 찍기 부분, 테스트 · stats 없음). 까닭 `verify.ps1 -> steps+shots`.
- 셋 다 `Full` 목록(impact.psd1 21행)에는 그대로 둔다 — 고리에서 Full 검사보다 앞에서 걸러질 뿐이다. `tests/check.ps1` · 규칙 파일은 손대지 않는다.

**D2 UI 찍기를 나란히, 걸음과 겹쳐** — 조건: `$Budget -gt 0`, `-Shots` 없음(헤드리스), 실효 UI 일 수 > 1, UI 묶음 ≥ 2. 아니면 945~987행 그대로.
- UI 묶음(`main-ui*`)을 대기열에 두고 `Start-PendingUi`가 (돌고 있는 수 < 일 수) 그리고 (여유 − `Get-JobReserveMB $uiRunning $UiJobMB` ≥ `$UiJobMB` + 1536)일 때 하나씩 띄운다. 띄우는 그 순간에 `Test-BudgetStop`(묶음의 id들). 띄우기 = `Start-Process powershell`(인자 한 줄, 732~747행과 같은 꼴) `verify.ps1 -SkipImport -Godot … -LogDir <LogDir>\<묶음> -Only ui -UiFilter <이름들> -GodotLogFile <LogDir>\<묶음>\godot-<묶음>.log`(묶음 폴더 안 — v1.1 T3), stdout → `<묶음>\verify-out.raw` · stderr → `<묶음>\verify-err.raw`(`-RedirectStandardError`, `Start-TestJob` 737 · 742 · 873행 꼴로 raw 뒤에 붙임 — 자식의 오류가 요약에 섞이지 않게), 환경 `BRAVI_SAVE_PATH` · `BRAVI_SETTINGS_PATH` = `user://bravi_check_<묶음>_save.json` · `_settings.json`(띄운 뒤 되돌림 — 739~746행 꼴).
- 고리 차례: ① `Start-PendingUi` ② UI 아닌 묶음(걸음 · opponent · pattern · 봇)을 지금 차례대로 전경에서, 각 묶음 앞에 `Start-PendingUi` ③ 대기열이 빌 때까지 200ms마다 `Start-PendingUi` · 끝난 것 확인 — **이 ③에서 돌고 있는 UI 일이 0이면 메모리 문턱과 무관하게 하나를 띄운다**(테스트 고리 842행 `if ($nRun -eq 0) { break }`와 같은 뜻 — 메모리가 모자란 날에도 고리가 끝난다, v1.1 T2. ① ②에서는 전경 묶음이 돌 것이니 문턱을 지킨다) ④ 모두 끝나면 **묶음 목록 차례로** `Read-VerifyJob`(raw의 U+FEFF 지움 → `verify-out.log`, 895행과 같은 정규식으로 `Res` · `godotRuns++`) → `Save-UiGroup`, `$ranCount += 1`. 기록은 지금처럼 verify.ps1이 쓴 `ui.log` · 메인 프로세스의 `Write-Record`에서 나오니 글자가 같아야 한다(V5).
- `finally`(1014행)에서 UI 일도 `taskkill /T /F`. 기본값 `$DefaultUiJobs` · `$UiJobMB`는 작업 0의 재기로 메인이 정해 구현자에게 준다(Q02의 619~621행 꼴 주석 한 줄).

## 작업

| # | 무엇 | 누가 · 어디 | 완료 확인 |
|---|---|---|---|
| 0 | **재기 · 옛 기록**(코드 고치기 전, dfd2377 트리 그대로, `git status --short tests`가 빔) ① 아래 V1의 고정 입력 다섯 · V3ⓔ의 하나(verify.ps1 끝에 주석 한 줄을 임시로 단 채 `-Full -DryRun -Base HEAD`, 뜬 뒤 되돌림)의 출력을 `<S>\q02f_before_<이름>.txt`로 ② 이 트리의 캐시 기록(`C:\godot\.bravi-verify-cache\<트리>\<godot 키>`)에서 `step.*` · `opponent.all.h` · `pattern.all.h` · `ui.*.h`의 `SECS`를 스크래치패드 스크립트로 모아 `secs,<id>,<s>`(UI는 묶음별 값 하나) ③ verifier: UI 40장 한 묶음(`run_ui_shots.ps1 -SkipImport -Filter <ui_shots.gd 앞 40장 이름>`)의 Godot* 자손 봉우리 MB · 초(Q02 작업 0의 꼴) ④ 옛 기록: `check.ps1 -Turn q02f -Base HEAD -Head HEAD -Ui counter-ch,closing-ch -UiBatch 15 -Budget 450 -NoCache -LogDir <S>\q02f_old; "exit $LASTEXITCODE"` → 트리 해시 · 기록 폴더 · `ui:` 줄 · exit를 `<S>\q02f_old\note.txt`에 | 메인(① ② ④ check.ps1), verifier(③, 차례는 메인이 받아 넘김) | 메인이 ②에서 "걸음 합 S · UI 합 U"를, ③에서 `$UiJobMB`(봉우리 + 여유) · `$DefaultUiJobs` = min(4, (여유 − 1536) / `$UiJobMB`)을 정해 구현 지시문과 보고서에 적는다. 예상 벽시계 = 가져오기 · 로드 + 테스트 188 + max(S, U / 일 수 + 띄우기 비용)이 450 안인지 본다 — 안 되면 메인에게 수치와 함께 멈춤 |
| 1 | D3 | 구현자 · check.ps1 624 · 626~639 · 678~682행 | V4 |
| 2 | D1 | 구현자 · check.ps1 356행 뒤 · 377~380 · 564행 뒤 | V1 · V2 · V3 |
| 3 | D2 | 구현자 · check.ps1 753~776 · 846 · 882~987 · 1014 · 1044행 뒤, verify.ps1, run_ui_shots.ps1 | V5 · V6 |
| 4 | 문서: `docs/rules/workflow.md` "확인의 고르기" 24행에 D3 한 구절 · 29행 "약 2부름"을 V6의 잰 값으로 · `-UiJobs` 한 줄 · D1의 세 꼴 한 줄 / `docs/DECISIONS.md` 끝(끝 몇 줄만 offset으로 읽고 덧붙임)에 7112(D1) · 7113(D2) · 7114(D3)(7111은 구현자 정의에 썼다) / `docs/BACKLOG.md` Q02-1을 닫음(V6이 OK일 때만, 못 닿았으면 남긴 몫을 고쳐 적음) — Q02-3은 그대로 / 보고서 `docs/reports/Q02f-check-fewer-full.md`(작업 0의 수 · V1~V6) | 구현자 · 문서만 | 메인 diff |

구현자는 check.ps1을 돌리지 않는다 — 고친 뒤 메인에게 "V1~V6을 돌려 달라"로 보고. 고칠 범위는 Edit 전에 그 줄 범위만 한 번 Read(이 나무는 세션 폴더 밖).

## 확인

모든 명령은 메인이 전경으로 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-q02\tests\check.ps1 …`(timeout 600000). `<S>` = 메인의 스크래치패드. 작업 트리 임시 고침은 V 끝에 `git checkout -- <파일>` · 탐침 파일 지움 → `git status --short`에 고친 도구 파일 말고 없음.

- **V1**(같음) 고정 입력 다섯: `-DryRun -PathsFile` 한 줄짜리 `scripts/ui/duel_hud.gd` · `data/opponents/opponent_14.tres` · `data/trials/r08d_rival_dive.tres` · `tests/verify.ps1`, 그리고 `-DryRun -Base a538354~1 -Head a538354`. 고친 뒤 같은 다섯의 `logs:` · `CHECK:` 앞 줄이 작업 0 ①과 **글자 그대로 같다**(넷째도 `FULL` — `-PathsFile`에는 diff가 없다). `index:` 줄의 초만 다를 수 있다.
- **V2**(좁힘, 작업 트리 임시 고침 + `-DryRun -Base HEAD`) ⓐ 새 `tests/q02f_probe_tests.gd`(`extends RefCounted` 한 줄)를 만들고 run_tests.gd 99행 뒤에 `"res://tests/q02f_probe_tests.gd",`, impact.psd1 `TestChunks.D` 끝에 `'q02f_probe_tests'` → `why:`에 `tool-diff 2`, `tool-diff: run_tests.gd +1 stem | impact.psd1 chunks +1 …`, `select: tests fast 1 files [D] | stats no | steps none`, `full because:` 없음. 되돌림. ⓑ impact.psd1 `trials` 규칙 `Tests`에 `'hold_tests'` 더함 → 테스트 7파일(trials 여섯 + hold), `ui(<n>)`(select 조각), FULL 아님. 되돌림. ⓒ verify.ps1 끝에 주석 한 줄 → `select: tests fast 0 files [] | stats no | steps smoke counter storygold storygold100 opponent(all) pattern(all) ui(all 156)`. 되돌림.
- **V3**(Full 그대로) 각각 임시 고침 + `-DryRun -Base HEAD` → `FULL`이고 `full because:`에 그 파일: ⓐ run_tests.gd `STATS_IDS` 줄(103행)의 `"T205"` 뒤에 공백 하나 ⓑ impact.psd1 `Full`에 `'x/*'` ⓒ impact.psd1 `TestChunks.D`에서 `'provoke_tests'` 뺌 ⓓ ⓐ와 V2ⓒ를 함께. 그리고 ⓔ V2ⓒ + `-Full` → 출력이 작업 0 ①의 여섯째와 같다(`-Full`이면 D1을 만들지 않는다).
- **V4**(D3, v1.1 T1) `$env:BRAVI_CHECK_FG_SEC='1'; check.ps1 -Turn q02f -Base HEAD -Head HEAD -Tests manuscript_tests,closing_tests -Steps smoke,counter -NoCache -Budget 450; "exit $LASTEXITCODE"; Remove-Item Env:BRAVI_CHECK_FG_SEC` → `budget: effective 0s of 450s (turn at <t>s)`(t는 무엇이든), 첫 묶음(테스트)은 돎, `smoke: left (budget)` · `counter: left (budget)`, `CHECK: PARTIAL`, exit 4. (구현: 570은 `BRAVI_CHECK_FG_SEC`가 숫자면 그 값 — 이 확인용.) 같은 명령을 환경 없이 → `CHECK: OK`, 그리고 `turn: waited` 줄이 없거나 120초 아래일 때 `budget: effective` 줄 없음(더 기다린 날은 그 줄의 값이 min(450, 570 − t)와 같은지를 본다).
- **V5**(나란히가 차례와 같음) 작업 0 ④와 같은 명령을 `-LogDir <S>\q02f_new`로 → `ui wall: …, max running ≥ 2`, `CHECK: OK`. `<S>\q02f_same.ps1 -OldRec <④의 기록 폴더> -NewRec <새 트리의 기록 폴더> > <S>\q02f_same.txt`(Q02 V6 스크립트의 꼴: `ui.*.h.txt`마다 첫 줄 `STATUS`와 셋째 줄부터를 견줌, `SECS` 줄은 뺌) → `rec,same,<n>`(n = ④의 `ui:` 줄 shots 수), `diff` · `missing` 0, `RESULT same`. 그리고 `<S>\q02f_new\main-ui*\`마다 `godot-main-ui*.log`가 따로 있고 `ui.log`에 `settle,` 줄이 없다.
- **V6**(한 부름) 마지막 트리 W에서 ① `check.ps1 -Turn q02f -Full -UiJobs 1 -Budget 450`을 OK까지(W의 기록) ② `check.ps1 -Turn q02f -Full -NoCache -Budget 450` **한 번** → `CHECK: OK`, 모든 줄 `(vs prev: same)`, `ui wall:` · `tests wall:` · 마지막 줄의 시간과 `min free`를 보고서에. PARTIAL이면 `budget:` 줄과 남은 단위 · 각 걸음 초를 적고 멈춤(못 닿은 몫 → 보고서 · BACKLOG Q02-1).
- 커밋 뒤 `check.ps1 -Turn q02f`가 `cache: hit` · `godot runs 0`. V에서 고친 트리는 새 트리 — V1~V3(Godot 없음)과 V5 · V6을 다시.

## 위험

- **R1 좁힘이 놓치는 것**: `Rules` 고침은 그 규칙의 단위만 돈다 — 글롭이 넓어져 새로 걸리는 경로의 색인 테스트는 돌지 않는다. 다음 `-Full`(계획 번호가 바뀔 때)이 잡는다.
- **R2 나란히 찍기의 시간 판정**: CPU를 나눠 `settle,<shot>,timeout`이 나면 V5 · V6이 FAIL — 기준을 느슨하게 하지 않고 `$DefaultUiJobs`를 줄인다(1이면 D2 없음, 보고).
- **R3 첫 묶음의 넘침**: 첫 묶음(테스트 약 190초)은 실효 예산과 무관하게 늘 돈다 — t가 400초를 넘으면 600초를 넘길 수 있다(결정 7106의 "늘 나아감"을 지킴).

## 메인에게

- D3의 t를 대기 w만이 아니라 "시작부터 차례를 받은 때까지"로 잡았다 — 그 앞의 색인 · git(10~20초)도 전경 600초를 먹으니. 같은 뜻의 안전 쪽.
- D1의 까닭은 `why:` 태그(`tool-diff <n>`)와 따로 한 줄 `tool-diff: …`로 보인다 — 태그 안에 공백 든 까닭을 넣으면 `why:`의 "이름 수" 꼴이 깨져서.
- verify.ps1만 바뀐 diff는 봇 걸음을 돌리지 않는다 — 지금의 Full도 그렇다(`-Bots` 없으면 봇 없음). 새 봇 걸음은 전처럼 `-Bots <이름>`.
