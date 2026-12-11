# 계획 Q02 — 확인 한 번에 끝내기

> 결정 번호는 U01c(7001~7007)와 겹쳐 7100번대로 옮겼다(7000→7100 … 7005→7105, 예산 시계 고침은 7106).

- 계획 번호 **Q02** · 버전 **v2.1** · 2026-12-10 (v1 → v2: tech-reviewer 1회차 REVISE T1 · T2 대응. v2 → v2.1: 2회차가 T1 · T2를 풀린 것으로 보고 낸 신규 차단 T3을 통과 조건 그대로 반영 — 셋째 검토는 하지 않는다, Q01 v2.1의 T5와 같은 처리)
- 개발 단계: 단계 밖(작업 흐름 · 도구). 9장의 단계를 넘지 않는다. **`scripts/` · `scenes/` · `data/` 0줄**, 기존 테스트의 단언을 바꾸거나 지우지 않는다. `tests/run_tests.gd`도 고치지 않는다(아래 설계로 필요 없다).
- 가지 · 나무: `tools-Q02` · `C:\godot\bravi-q02`(공용 `stage6-content` `ab961f1`에서 갈랐다). `C:\godot\bravi`(다른 세션)는 읽지도 고치지도 않는다. 공용에 합치는 자리는 메인이 정한다.
- 검토: tech-reviewer 하나.
- 결정 번호: **7100~7109**(이 나무의 `DECISIONS.md`에 쓰인 띠는 2490~2592 · 5000~5046 · 6000~6221. 다른 가지의 096e가 2606~2617을 잡았다. 7100대는 비어 있다 — 합칠 때 메인이 다른 가지의 7100대를 한 번 Grep한다).
- 사용자 지시(2026-12-10): "작업을 불필요하게 오래 걸리게 하는 요소를 찾아줘" → "check.ps1 PARTIAL 원인부터 쪼개 봐줘" → "고쳐줘". 범위는 메인이 정했다(아래).

## v2 변경 요약

- D1 메모리 문: "띄우는 순간의 여유만 본다" → "여유에서 도는 묶음이 앞으로 더 쓸 몫(손자 Godot의 지금 WorkingSet으로 잰 남은 몫)을 뺀 값을 본다". 기다리는 동안 2초마다 다시 본다.
- D4 요약 줄: `tests wall`에 `max running <k>`를 더한다.
- 작업 0 ③(명령 4): 로그 폴더에 더해 `.godot`의 앞뒤 파일 목록 · LastWriteTime(비차단 제안).
- 작업 4: 남은 몫을 재는 `Get-JobReserveMB`를 더한다.
- 확인: V1③(옛 코드의 기록 남기기) · V5b(문이 두 개만 들이는지) · V6(옛 기록과 새 기록의 글자 견줌, 스크래치패드의 스크립트 파일)을 더한다. 재확인 목록 · C1의 조건을 V6까지로.
- 위험 R1 · R5: 대책을 새 문 · V6으로 고쳐 적는다.

| 차단 | 대응한 위치 |
|---|---|
| T1 메모리 문이 실제로는 열려 있다 | D1 "메모리 문" · "기다리기", D4, 작업 4, 확인 V5b, 위험 R1 |
| T2 "차례 실행과 같다"를 옛 코드와 견주지 않는다 | 확인 V1③ · V6(스크립트 `q02_same.ps1`), 위험 R5, "확인" 끝의 재확인 목록, 커밋 C1 |
| T3 (v2.1, 2회차 신규 — 셋째 검토 없이 반영) 봉우리가 본체가 아니라 콘솔 감싸개를 잴 수 있다 | 작업 0의 명령 1 · `peak.ps1`(자손 나무의 `Godot*` 봉우리 합 · `tree,` 줄) · 기대(200MB 문턱 · 감싸개에 자식이 없으면 그대로 충족), 작업 목록 0의 완료 확인, D1 "메모리 문"의 `Get-JobReserveMB` · "치우기". 비차단 제안: V5b에 `min free`를 보고서에 |

## 근거

- 메인이 잰 것(12-08~12-10, 전경 실행 167회 · 18.9시간): PARTIAL 78 · FAIL 35 · OK 52. 시간의 44%가 fast 테스트(파일 82개 × 평균 5.7초 ≈ 8분 — 그것만으로 `-Budget 450`을 넘는다), 49%가 찍기와 그 밖. 조각 A~D는 차례로 돈다(B 88초 + C 140초 + D 105초의 꼴). 파스 · 로드 오류로 난 FAIL 약 8회는 8분 뒤에야 알았다. 기계: 논리 코어 6, 메모리 15.9GB(잴 때 여유 4.7GB), 다른 세션이 함께 돈다. check는 전경으로만(`docs/rules/workflow.md` 23행).
- 코드에서 본 것(계획을 쓰며 읽음):
  - `tests/check.ps1` 694~751행: `Invoke-TestRun`이 조각마다 `& powershell run_tests.ps1 -SkipImport -Layer <층> -Only <줄기들>`을 **동기로** 부르고, 출력의 `FILE,` · `PASS/FAIL T` 줄로 파일 단위 기록(`Write-Record`)과 `failLines`를 만든다. 735행의 고리가 조각 A→D, 744행이 통계 층. 예산은 묶음을 **시작할 때** `Test-BudgetStop`이 본다(616행).
  - 가져오기(671~692행)는 이미 `Parse Error`를 찾는다. 그런데도 8분 뒤에 알았던 것은 `--import`가 분석기 오류(예: `Identifier "Session" not declared`)를 내지 않기 때문이고, 테스트 조각이 로드 실패로 FAIL이 나도 check.ps1은 나머지 조각과 걸음(찍기 152장 등)을 끝까지 돌기 때문이다.
  - `run_tests.gd` 163~175행: 조각의 테스트 파일을 모두 `load`한 뒤 돈다(로드 실패는 `FAIL (로드 실패)`). 오토로드 `GameSession` · `Settings`의 저장 경로는 러너가 비운다(131~149행).
  - `scripts/game_session.gd` 39~41행 · `scripts/settings.gd` 72행: 트리에 오른 인스턴스는 환경 변수 `BRAVI_SAVE_PATH` · `BRAVI_SETTINGS_PATH`의 경로를 쓴다. check.ps1은 둘을 `user://bravi_playtest_*.json`으로 건다(660행) — 나란한 프로세스 모두가 같은 파일을 가리킨다.
  - `tests/*.gd`의 `user://` 경로는 파일마다 이름이 다르다(`bravi_test_save.json` = save_tests, `..._S01~S04` · `_U01` · `_atomic` · `pair_save` · `audio` · `murmur` · `text_flow` · `flow_tests`의 임시 폴더 · `story_tests`의 `story_sample_t233.tres`). 골든 쓰기(`event_digest.gd` · `story_walk_main.gd`)는 `--write*` 인자가 있을 때만이고 `run_tests`는 넘기지 않는다. `story_save.gd`(장 저장 경로 · `PLAYTEST_PATH`)를 싣는 fast 테스트는 `story_tests` 하나.
  - `project.godot`에 `[debug]` 절이 없다 → Godot 기본값으로 파일 로그(`user://logs/godot.log`, 시작할 때 돌려 이름 바꾸기)가 켜져 있다 — 나란히 뜬 프로세스가 같은 파일을 돌린다.
  - 찍기(`verify.ps1`의 `ui` · `opponent` · `pattern`)는 걸음마다 `run_*.ps1`을 부르고, `-Shots`면 창(모드 `w`)을 띄운다. UI 장은 오토로드 `GameSession`이 뜬 채 찍는다(위의 환경 변수 경로).

## 목표와 범위

이번 작업으로 확인할 결과:
1. fast 테스트 조각(A~D)과 통계 층을 **여러 Godot로 나란히** 돌려, `-Full`의 테스트 벽시계가 차례로 돌 때 합의 **55% 이하**가 된다. 결과(테스트 수 · PASS/FAIL · 캐시 기록 · `vs` 견줌 · 종료 코드)는 차례로 돌 때와 같다.
2. 분석기 · 파스 오류가 든 스크립트가 있으면 가져오기 직후 **몇 초 안에** `CHECK: FAIL (load)`로 끝난다.

범위 밖(이번에 하지 않는다): 찍기(UI · 상대 · 패턴)와 verify 걸음의 나란히 돌리기(D5), 표 `impact.psd1` 좁히기와 `-Budget` · PARTIAL 규칙 바꾸기(사용자 결정 필요 ①~③), `.tscn` 로드 검사(미룬 것).

## 설계 결정

### D1. 조각을 나란히 (결정 7100 · 7101)

- 새 인자 `-TestJobs <n>`(기본 0 = 자동 = 상수 `$DefaultTestJobs`). 값은 작업 0이 정한다: `min(4, max(1, floor((4700 - 1536) / 가장 큰 봉우리MB)))` — 4700은 잴 때의 여유, 1536은 다른 세션 · Claude 몫으로 남기는 자리. `-TestJobs 1`은 지금처럼 차례로.
- **메모리 문**(v2): 띄우기는 거의 연달아 일어나고 그 순간 앞서 띄운 Godot는 아직 봉우리에 이르지 않았으므로, 여유만 보면 문이 늘 열린다(T1). 그래서 도는 묶음이 **앞으로 더 쓸 몫**을 미리 잡아 둔다.
  - `$TestJobMB` = 작업 0의 가장 큰 봉우리를 100MB 단위로 올림. 환경 변수 `BRAVI_CHECK_TEST_MEM_MB`가 있으면 그 값(확인 V5 · V5b용).
  - `free` = `(Get-CimInstance Win32_OperatingSystem).FreePhysicalMemory`(KB) / 1024.
  - `reserve` = 도는 묶음마다 `max(0, $TestJobMB − 그 묶음의 Godot WorkingSet MB)`의 합. Godot는 묶음 프로세스(`powershell` run_tests.ps1)의 **자손**이고 깊이를 가정하지 않는다(powershell → `cmd /c`(run_tests.ps1 44 · 64행) → 콘솔 감싸개 `Godot_…_console.exe` → 본체 `Godot_….exe`일 수 있다 — v2.1, T3). 새 함수 `Get-JobReserveMB`가 `Get-CimInstance Win32_Process -Property ProcessId,ParentProcessId,Name,WorkingSetSize`를 **한 번** 불러 부모 → 자식 표를 만들고, 묶음 PID에서 **깊이에 상관없이 모든 자손**을 훑어 이름이 `Godot*`인 것 **모두**의 `WorkingSetSize`(바이트)를 더한다 — 처음 맞는 `Godot*`에서 멈추지 않는다(감싸개만 세고 본체를 놓치면 문이 늘 X를 통째로 잡는다). 아직 Godot가 뜨지 않은 묶음은 0MB로 본다(= `$TestJobMB`를 통째로 잡는다). 봉우리가 아니라 **지금** WorkingSet을 쓰는 까닭: 여유에서 이미 빠진 몫은 지금 값이고, 남은 몫은 봉우리 − 지금이다(조각마다 오르는 시간이 달라 띄운 뒤 N초로 잡는 길은 쓰지 않는다).
  - 문 = `free − reserve ≥ $TestJobMB + 1536`. 첫 묶음과 도는 묶음이 하나도 없을 때는 문을 보지 않고 띄운다(= 스스로 차례로 떨어진다). 상수 `$DefaultTestJobs`는 그 위의 상한이다.
  - 문이 닫히면 그 묶음에 `waits`를 1 더하고(묶음마다 한 번만 센다), 아래 "기다리기"대로 기다리며 다시 본다.
- **띄우는 차례와 예산**: 묶음 목록은 지금과 같은 차례(A, B, C, D, stats). 띄우는 순간에 `Test-BudgetStop`을 부른다(예산의 뜻 그대로 — "시간이 지나면 새 묶음을 시작하지 않고, 도는 것은 끝낸다").
- **결과 처리는 모두 끝난 뒤 조각 차례대로**: 기록 · `failLines` · `ranCount` · `anyFail`은 모든 묶음이 끝난 뒤 A→D→stats 차례로 지금의 파싱 코드(703~732행 본문 그대로)를 거쳐 만든다 — 실패 줄의 순서가 차례 실행과 같다. 묶음의 `Secs`는 그 묶음의 벽시계(경합으로 길어질 수 있다 — 같음 판정에서 시간은 빼고 본다).
- 띄우기: `Start-Process -FilePath powershell -ArgumentList <한 줄 문자열> -NoNewWindow -PassThru -RedirectStandardOutput <LogDir\tests-<label>.out> -RedirectStandardError <...err>`. PS 5.1은 배열 인자를 따옴표 없이 잇는다 — 공백이 들 수 있는 값(`-Godot` 경로)은 큰따옴표로 감싼 한 줄로 만든다. 띄운 직후 `$null = $p.Handle`(끝난 뒤 `ExitCode`를 읽으려면 필요). 끝난 뒤 `Get-Content -Encoding UTF8`로 읽고 줄 머리의 U+FEFF를 지운다. stderr 파일이 비어 있지 않으면 그 줄을 출력 끝에 붙인다(지금 길에서는 콘솔로 새던 줄 — 보통 비어 있다). 그 뒤 지금처럼 `tests-<label>.log`로 쓴다.
- 기다리기: 200ms 간격으로 도는 프로세스의 `HasExited`를 본다(스크립트 안의 기다림). 문이 닫힌 채 기다릴 때는 묶음 하나가 끝나거나 2초가 지날 때마다 문을 다시 본다(다른 세션이 메모리를 놓아도 열린다). 띄울 것이 다 떠도 모두 끝날 때까지 2초마다 `free`를 재 가장 낮은 값을 적는다(요약의 `min free`). 동시에 돈 묶음 수의 최댓값도 적는다(요약의 `max running`). CIM 부름은 문을 볼 때와 2초마다뿐이다.
- **치우기**: `finally`(886행)에서 아직 도는 묶음이 있으면 `taskkill /T /F /PID <pid>`로 나무째 끈다(Godot는 깊이를 모르는 자손이다) — 그 다음 지금의 차례 놓기.

### D2. 프로세스마다 따로 둘 것 (결정 7102)

- 저장 · 설정: 묶음을 띄우기 직전 `$env:BRAVI_SAVE_PATH = "user://bravi_check_<label>_save.json"`, `$env:BRAVI_SETTINGS_PATH = "user://bravi_check_<label>_settings.json"`로 바꾸고 띄운 뒤 원래 값으로 되돌린다(`-TestJobs 1`에서도 같게 — 두 길의 차이를 동시성 하나로 둔다). 게임 코드가 이미 이 변수를 읽으니 `scripts/` 0줄.
- Godot 파일 로그: `run_tests.ps1`에 새 인자 `-LogFile <경로>` — 비어 있지 않으면 Godot 명령에 `--log-file "<경로>"`를 더한다(없으면 명령 글자 그대로). check.ps1은 `<LogDir>\godot-<label>.log`를 넘긴다. **작업 0 ①에서 Godot 4.7.2의 `--help`에 `--log-file`이 없으면** 이 줄은 빼고, 작업 0 ③의 나란한 시험에서 로그 돌리기의 오류 줄이 0이었는지를 근거로 적는다(오류가 있었으면 멈추고 메인에게 — 그때는 사용자 결정 필요 ④).
- 테스트끼리의 `user://` 파일: 근거의 Grep으로는 겹침이 없다. 작업 1이 남은 셋을 맞춰 본다. 겹치는 쌍이 나오면 **그 둘을 같은 조각으로 옮긴다**(`impact.psd1`의 `TestChunks`에서 줄기 하나의 자리만 — 한 조각 = 한 프로세스라 그 안에서는 차례로 돈다. 표 검사 check 1이 지킨다).

### D3. 로드 검사를 맨 앞에 (결정 7103)

- 새 파일 `tests/load_check.gd`(`extends SceneTree`): `res://scripts` · `res://scenes` · `res://tests` 아래의 `*.gd`를 모두(숨은 폴더 제외, 상수 `EXCLUDE`는 처음엔 빈 배열 — 작업 0 ④의 깨끗한 트리에서 걸린 파일이 있을 때만 까닭 주석과 함께 넣는다) `ResourceLoader.load(path, "", ResourceLoader.CACHE_MODE_REUSE)`로 싣는다. `null`이거나 `GDScript`인데 `can_instantiate()`가 거짓이고 `is_abstract()`도 거짓이면 `LOADFAIL,<경로>`. 끝에 `LOADCHECK,<파일 수>,<실패 수>`. 실은 것을 놓고 한 프레임 뒤 실패 수가 0이면 0, 아니면 1로 끝낸다(종료 때 누수 줄이 나지 않게 — `run_tests.gd`의 `QUIT_DELAY_MSEC` 선례, 필요하면 같은 1초).
- 경로 글자: 이 파일에 `res://...` **파일** 경로 글자를 두지 않는다(역색인 D2b가 이 파일을 테스트 도우미로 잘못 엮지 않게 — 폴더 셋은 `"res://" + name`으로 잇는다). 작업 5의 V1이 고름이 그대로인지 본다.
- check.ps1: 가져오기 OK(692행) 바로 뒤, 테스트 앞에서 `cmd /c "<godot> --headless --path <root> --script res://tests/load_check.gd 2>&1"`(로그 `load.log`). 판정 = 종료 0 · `LOADCHECK` 줄 하나 · 실패 0 · `$errorPattern`과 `Parse Error` 줄 0. 맞으면 `load: OK (<n> scripts) [<s>s]`, 아니면 `LOADFAIL` 줄과 오류 줄을 앞에서 열 개까지 `failLines`에 넣고 `load: FAIL (<k> scripts) [<s>s]` → `Finish 1 'FAIL (load)'`(가져오기 FAIL과 같은 꼴 — `finally`가 차례를 놓는다). `godotRuns`에 1을 더한다. Godot가 필요할 때만(캐시 적중 · `-DryRun`이면 돌지 않는다).
- 판정이 하나 단단해진다: 고르지 않은 스크립트라도 분석기 오류가 있으면 FAIL이다. 지금 깨끗한 트리(작업 0 ④)에서 0이면 지금의 OK 트리가 FAIL로 바뀌는 일은 없다.
- 표: `tests/impact.psd1`의 `Full`에 `'tests/load_check.gd'`를 더한다(check.ps1 · run_tests.ps1과 같은 자리 — 표가 모르는 경로는 어차피 전부다).

### D4. 요약 줄 (결정 7104)

- 더하는 줄 둘: 가져오기 줄 뒤 `load: OK (n scripts) [Ns]`, 테스트 줄들 뒤(이번 부름에 테스트가 돌았을 때만) `tests wall: <s>s, jobs <n>, max running <k>, waits <w>, min free <MB>MB` — `waits`는 메모리 문에 걸려 기다린 묶음 수, `max running`은 동시에 돈 묶음 수의 최댓값. 나머지 줄의 꼴은 그대로(요약 25줄 안팎 유지).
- 파일 머리 주석(1~20행, **ASCII만**)에 `-TestJobs`와 load 걸음을 한 줄씩.

### D5. 찍기는 나란히 하지 않는다 (결정 7105, 미룸)

UI 장은 오토로드 `GameSession`이 뜬 채 찍고(환경 변수 경로를 쓴다), `-Shots`면 창 · GPU를 쓰고, 한 프로세스가 152장을 이어 찍어 시작 비용을 나눈다. 나누면 시작 비용이 늘고 창 모드의 경합은 재 보지 않았다. 테스트의 벽시계가 줄어든 뒤 다시 재서(보고서) 다음 계획에서 정한다 — `docs/BACKLOG.md` Q02-1.

## 작업 목록

구현은 Sonnet 하위 에이전트 둘(I1: 작업 2 · 3, I2: 작업 4). 재기는 verifier(작업 0), Godot 확인은 메인이 check.ps1로(작업 5). 차례 이름 `q02`.

| # | 할 일 | 대상 | 완료 확인 |
|---|---|---|---|
| 0 | **재기**(verifier, 메인이 먼저 `wait_turn.ps1 -Name q02`를 백그라운드로 받아 넘긴다 — 아래 "작업 0의 명령") ① Godot 판과 `--log-file` 유무 ② 조각 A~D · stats를 **하나씩** 돌려 봉우리 MB · 초 ③ 여유가 되면 A · B · C를 **동시에** 한 번(지금 코드 그대로 = 부딪힘 시험) ④ 깨끗한 트리의 로드 검사 기준값은 작업 3 뒤 V1에서 | 스크래치패드의 `peak.ps1` | `peak,<label>,<MB>,<s>s,exit <c>,ALL PASS n/n,errors 0` 다섯 줄(각각 뒤에 `tree,` 줄) + ③의 세 줄. 봉우리가 200MB 미만이면 멈춤(아래 기대, T3). 메인이 `$DefaultTestJobs` · `$TestJobMB` · 목표 벽시계(= ②의 초 합 × 0.55)를 계산해 I2 지시문과 보고서에 적는다 |
| 1 | **부딪힘 맞춰 보기**(I1이 코드를 쓰기 전에 Grep으로) ⓐ 테스트가 `GameSession` · `Settings` 스크립트나 그것을 품은 씬을 트리에 올리는 자리(`add_child` · `instantiate`) — 있으면 D2의 환경 변수로 풀린다(목록만 보고) ⓑ `story_tests`가 `story_save.gd`의 경로에 실제로 쓰는지 ⓒ `tests/`의 `get_temp_dir` · `get_user_data_dir` · `get_cache_dir` · `globalize_path("user` 쓰임 ⓓ 같은 `user://` 이름을 두 조각의 파일이 쓰는지 | `tests/*.gd` 읽기만 | 보고 줄: ⓐ~ⓓ 각각 "없음" 또는 파일 · 행. ⓓ가 있으면 D2대로 `TestChunks`에서 옮기고 그 줄을 보고 |
| 2 | `-LogFile` 인자 | `tests/run_tests.ps1` 13~21행(param) · 64행(Godot 명령) | 인자 없이 부르면 64행의 명령 글자가 지금과 같다(diff로 메인이 본다). `--log-file`이 없는 판이면 이 작업은 빠진다 |
| 3 | 로드 검사(D3) | 새 `tests/load_check.gd` · `tests/check.ps1` 692행 뒤(가져오기 OK 줄과 테스트 사이) · `tests/impact.psd1` 21행 `Full` | 작업 5의 V1 · V2 |
| 4 | 조각 나란히(D1 · D2 · D4): `Invoke-TestRun`(695~733행)을 `Start-TestJob`(띄우기 — 인자 · 환경 변수 · 로그 파일) + `Complete-TestRun($label, $layer, $out, $secs)`(703~732행 본문 그대로)로 가른다. 메모리 문의 남은 몫은 새 함수 `Get-JobReserveMB`(D1). 735~751행의 두 고리를 "목록 만들기 → 메모리 문을 거쳐 띄우기(띄울 때 `Test-BudgetStop`) → 모두 기다림 → 차례대로 Complete" 로 바꾼다. `param`(21~41행)에 `-TestJobs`, 머리 주석, 886행 `finally`에 치우기, 895~914행 뒤에 `tests wall` 줄 | `tests/check.ps1` | 작업 5의 V3~V6. `-TestJobs 1`일 때 띄우는 명령이 지금의 `& powershell @args2`와 같은 인자(+ `-LogFile`)임을 메인이 diff로 본다 |
| 5 | 확인 | — | 아래 "확인" |
| 6 | 문서: `docs/rules/workflow.md` "확인의 고르기"(23행에 load 걸음 한 구절 · 28행 "약 18분, 조각 셋"을 V3의 잰 값으로 · `-TestJobs`와 메모리 문 한 줄), `docs/DECISIONS.md` 끝에 7100~7105(파일을 읽지 않고 끝에 덧붙인다), `docs/BACKLOG.md` Q02-1(찍기 나란히) · Q02-2(`.tscn` 로드 검사) · Q02-3(조각 다시 나누기 — V3에서 한 조각이 벽시계를 쥐면), `docs/PROGRESS.md` 끝, `docs/HANDOFF.md` 도구 갈래 문단, 보고서 `docs/reports/Q02-check-one-pass.md`(작업 0의 표 · V2~V6의 수 · 그 뒤 PARTIAL이 얼마나 줄 것으로 보이는지) | 문서만 | C2 뒤 `check.ps1 -DryRun`이 "고를 것 없음 — Godot 0" |

### 작업 0의 명령 (verifier)

명령 하나씩, timeout 175000, 출력은 UTF-8 파일로. `$G` = `tests/godot_path.ps1`의 후보(`C:\godot\Godot_v4.7.2-stable_win64_console.exe`), 프로젝트 `C:\godot\bravi-q02`, `$S` = 스크래치패드.

1. `& $G --version` · `& $G --help | Select-String 'log-file'` → 판 줄 하나, `--log-file` 줄이 있는지(있다/없다). 감싸개(`_console.exe`)가 본체를 자식으로 띄우는지는 따로 띄워 보지 않고 3의 `tree,` 줄(`peak.ps1`이 `Get-CimInstance Win32_Process`로 본 자손 나무)이 확인한다(v2.1, T3).
2. 가져오기 한 번: `cmd /c "`"$G`" --headless --path C:\godot\bravi-q02 --import 2>&1" > $S\import.txt` — 종료 0.
3. `$env:BRAVI_SAVE_PATH='user://bravi_playtest_save.json'; $env:BRAVI_SETTINGS_PATH='user://bravi_playtest_settings.json'` 뒤 아래 `peak.ps1`을 `-Labels A`, `B`, `C`, `D`, `stats` 다섯 번(하나씩). 부르기 전마다 여유 MB(`[int]((Get-CimInstance Win32_OperatingSystem).FreePhysicalMemory/1KB)`)를 적는다.
4. 여유 MB가 `3 × (3의 가장 큰 봉우리) + 1536` 이상이면 `-Labels A,B,C` 한 번(동시). 시험 **앞뒤**에 두 폴더 — `%APPDATA%\Godot\app_userdata\Bravi\logs`와 `C:\godot\bravi-q02\.godot`(`-Recurse -File`) — 의 파일 목록을 `FullName,Length,LastWriteTime`으로 `$S\before-*.txt` · `$S\after-*.txt`에 쓰고, 돌려줄 것은 시험 동안 새로 생기거나 LastWriteTime이 바뀐 파일의 줄(앞뒤 목록을 견줘서)뿐이다. 모자라면 "건너뜀(여유 N MB)".

```powershell
param([string]$Godot, [string]$Project = 'C:\godot\bravi-q02', [string[]]$Labels, [string]$OutDir)
$T = Import-PowerShellDataFile (Join-Path $Project 'tests\impact.psd1')
$jobs = @()
foreach ($l in $Labels) {
	if ($l -eq 'stats') { $ua = '--layer=stats' } else { $ua = '--only="' + ((@($T.TestChunks[$l]) | ForEach-Object { $_ + '.gd' }) -join ',') + '" --layer=fast' }
	$a = "--headless --path `"$Project`" --script res://tests/run_tests.gd --quit-after 6000 -- $ua"
	$p = Start-Process -FilePath $Godot -ArgumentList $a -NoNewWindow -PassThru -RedirectStandardOutput (Join-Path $OutDir "$l.out.txt") -RedirectStandardError (Join-Path $OutDir "$l.err.txt")
	$null = $p.Handle
	$jobs += @{ L = $l; P = $p; Peak = 0; T0 = Get-Date; Sec = 0; Tree = '' }
}
# 자기 + 깊이에 상관없는 모든 자손 가운데 이름이 Godot*인 것 — 감싸개(_console.exe) 아래 본체까지(T3)
function Get-GodotTree($procs, [int]$root) {
	$kids = @{}
	foreach ($x in $procs) { $k = [int]$x.ParentProcessId; if (-not $kids.ContainsKey($k)) { $kids[$k] = @() }; $kids[$k] += $x }
	$r = @(); $q = @(@($procs | Where-Object { [int]$_.ProcessId -eq $root }) | ForEach-Object { @{ X = $_; D = 0 } })
	while ($q.Count -gt 0) {
		$h = $q[0]; $q = @($q | Select-Object -Skip 1)
		if ($h.X.Name -like 'Godot*') { $r += @{ X = $h.X; D = $h.D } }
		if ($kids.ContainsKey([int]$h.X.ProcessId)) { foreach ($c in $kids[[int]$h.X.ProcessId]) { $q += @{ X = $c; D = $h.D + 1 } } }
	}
	return ,$r
}
while (@($jobs | Where-Object { -not $_.P.HasExited }).Count -gt 0) {
	$procs = @(Get-CimInstance Win32_Process -Property ProcessId,ParentProcessId,Name,PeakWorkingSetSize)
	foreach ($j in $jobs) { if (-not $j.P.HasExited) {
		$g = Get-GodotTree $procs $j.P.Id
		$kb = 0; foreach ($e in $g) { $kb += [double]$e.X.PeakWorkingSetSize }  # Win32_Process의 PeakWorkingSetSize는 KB
		if ($kb * 1KB -gt $j.Peak) { $j.Peak = $kb * 1KB }
		$t = (@($g | ForEach-Object { '{0}:{1}' -f $_.D, $_.X.Name }) -join ';'); if ($t.Length -gt $j.Tree.Length) { $j.Tree = $t }
		$j.Sec = ((Get-Date) - $j.T0).TotalSeconds
	} }
	Start-Sleep -Milliseconds 250
}
foreach ($j in $jobs) {
	$all = @(Get-Content -Encoding UTF8 (Join-Path $OutDir "$($j.L).out.txt")) + @(Get-Content -Encoding UTF8 (Join-Path $OutDir "$($j.L).err.txt"))
	$pass = (@($all | Where-Object { $_ -match '^(ALL PASS|FAILED) \d+/\d+' }) -join ' ').Trim()
	$err = @($all | Where-Object { $_ -match '^\s*(USER |)(SCRIPT |)ERROR:' }).Count
	'peak,{0},{1:N0}MB,{2:N0}s,exit {3},{4},errors {5}' -f $j.L, ($j.Peak / 1MB), $j.Sec, $j.P.ExitCode, $pass, $err
	'tree,{0},{1}' -f $j.L, $j.Tree
}
```

기대: 3의 다섯 줄 모두 `exit 0` · `ALL PASS` · `errors 0`. `peak`는 띄운 프로세스와 그 자손 가운데 `Godot*` 모두의 봉우리 합이다(250ms마다 잰 최댓값 — 프로세스별 봉우리를 더하니 큰 쪽으로 어긋난다, 문에는 안전한 쪽). `tree,` 줄은 `0:…_console.exe;1:Godot_….exe`(감싸개 아래 본체 — 본체까지 셌다) 또는 `0:…_console.exe`뿐(감싸개에 자식이 없다 = 그것이 본체 — T3의 조건은 그대로 충족)이다. **상식 문턱**(T3): 어느 `peak`라도 200MB 미만이면 감싸개만 잰 것으로 보고 거기서 멈추고 `peak` · `tree` 줄을 그대로 돌려준다 — 메인은 `$TestJobMB` · `$DefaultTestJobs`를 정하지 않고 측정을 고친다. 4의 세 줄도 같으면 "지금 코드로 동시에 돌려도 부딪힘 없음"의 증거(D2의 따로 두기는 그래도 넣는다). 4에서 `.godot` 아래 바뀐 파일이 있으면 그 줄을 그대로 돌려준다 — 메인은 그 파일을 여러 Godot가 함께 쓰는지(예: `uid_cache.bin` · `global_script_class_cache.cfg`) 보고, 함께 쓰는 파일이면 작업 4 앞에서 멈추고 보고한다(로그 폴더의 돌리기 오류와 같은 무게). 4에서 `errors`가 0이 아니거나 `FAILED`가 나오면 그 줄과 `.out.txt`의 오류 줄을 돌려주고 멈춘다 — 메인은 작업 1에 그 줄을 넘긴다.

## 확인

모든 Godot 실행은 메인이 전경으로 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-q02\tests\check.ps1 -Turn q02 …`(PowerShell timeout 600000). 각 V의 기대는 요약 줄로 적는다.

- **V1**(작업 3 뒤, I2 앞) ① 바꾸기 전(작업 0과 함께, 메인이 `ab961f1` 그대로의 트리에서) `-DryRun -PathsFile <scripts/ui/duel_hud.gd 한 줄>`과 `-DryRun -PathsFile <data/opponents/opponent_14.tres 한 줄>`의 출력을 스크래치패드에 둔다. 작업 3 뒤 같은 둘의 고름 줄(`select:` · `why:` 등 `cache:` · `CHECK:` 앞의 줄)이 **같다**. `-DryRun -PathsFile <tests/load_check.gd 한 줄>` → `FULL`. ② `check.ps1 -Turn q02 -Base HEAD -Head HEAD -Tests manuscript_tests` → `load: OK (<n> scripts) [<=15s]`, `CHECK: OK`. `load:`가 FAIL이면 깨끗한 트리의 기준값 문제다 — 걸린 파일을 보고 D3의 `EXCLUDE`에 까닭과 함께 넣을지 메인이 정한다(넣은 것은 보고서에 모두).
  ③ **옛 코드의 기록 남기기**(v2, T2 — ①과 같은 때, I1이 `tests/`를 건드리기 전에. `git status --short tests`가 비어 있어야 한다): `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-q02\tests\check.ps1 -Turn q02 -Base HEAD -Head HEAD -Tests manuscript_tests,provoke_tests,closing_tests -NoCache -LogDir <S>\q02_old; "exit $LASTEXITCODE"` — 조각 A · C · D 세 묶음, 기록 줄에 한글 이름(`PASS T… <한글>`)이 든다. 요약의 `fail:` 줄 · 마지막 `exit` 줄 · 트리 해시와 캐시 기록 폴더(`C:\godot\.bravi-verify-cache\<트리>\<godot 키>`)를 `<S>\q02_old\note.txt`에 적어 둔다. 이 걸음을 놓쳤으면(이미 `tests/`가 바뀌었으면) `git worktree add C:\godot\bravi-q02-old ab961f1`에서 그 나무의 check.ps1로 같은 명령(가져오기를 한 번 더 한다)을 돌리고 V6 뒤 `git worktree remove`.
- **V2**(파스 오류를 앞에서) 추적 안 된 탐침 둘을 하나씩 만들고 돌린 뒤 지운다(`scripts/` 0줄 — 탐침은 `tests/` 아래 새 파일): ⓐ `tests/q02_probe_ident.gd` = `extends RefCounted` / `func f():` / `→return Sessionx.new()` ⓑ `tests/q02_probe_syntax.gd` = `extends RefCounted` / `func f(:`. 각각 `check.ps1 -Turn q02 -Budget 60` → 기대: ⓐ `load: FAIL (1 scripts)`, `fail:`에 `q02_probe_ident.gd`, `CHECK: FAIL (load)`이고 마지막 줄의 시간 ≤ `import:`의 초 + 30초. ⓑ `import: FAIL` 또는 `load: FAIL` 중 하나로 같은 시간 안. 지운 뒤 `git status`에 탐침이 없다.
- **V3**(같음 · 벽시계, 작업 4 뒤 마지막 트리 W에서) ⓐ 차례 기준: `check.ps1 -Turn q02 -Full -TestJobs 1 -Budget 450`을 `CHECK: OK`까지(PARTIAL이면 같은 명령) — 이 트리가 믿는 바탕이 된다. 테스트 줄 `tests A fast` ~ `tests D fast` · `tests stats`의 `ALL PASS <수>`와 `ran x/y`를 적는다. ⓑ 나란히: `check.ps1 -Turn q02 -Full -NoCache -Budget 450`을 **한 번**(`-NoCache`는 캐시를 읽지 않으니 PARTIAL이어도 되풀이하지 않는다). 기대: 테스트 줄 다섯이 ⓐ와 수 · 상태가 같고 모두 `(vs prev: same)`, `compare.txt`의 `test.*` 줄이 모두 `same`, `tests wall: <s>s, jobs <기본값>`에서 s ≤ 목표(작업 0 ②의 초 합 × 0.55), `min free` ≥ 1000MB. ⓒ `check.ps1 -Turn q02 -Full -Budget 450`을 OK까지 — 남은 걸음만 돌거나 `cache: hit`.
- **V4**(실패의 같음) 테스트 하나를 일부러 지게 하지 않는다(단언을 건드리지 않는다). 대신 ⓐ · ⓑ의 `fail: -`와 종료 코드 0이 같음을 적는다. 실패 줄의 차례는 D1의 "차례대로 Complete"가 지킨다(코드 검토로 — tech-reviewer · 메인 diff).
- **V5**(메모리 문이 차례로 떨어짐) `$env:BRAVI_CHECK_TEST_MEM_MB='999999'; powershell -ExecutionPolicy Bypass -File C:\godot\bravi-q02\tests\check.ps1 -Turn q02 -Base HEAD -Head HEAD -Tests manuscript_tests,provoke_tests,closing_tests -NoCache` → 조각 A · C · D 세 묶음, `tests wall: …, jobs <기본값>, max running 1, waits 2`, `CHECK: OK`, 테스트 줄 셋이 `(vs prev: same)`. 끝나면 `Remove-Item Env:BRAVI_CHECK_TEST_MEM_MB`(같은 셸 줄 안에서).
- **V5b**(v2, T1 — 문이 남은 몫을 잡는지. 극단값이 아닌 "두 개만 들어갈 값") 같은 셸 줄에서 ① `$F = [int]((Get-CimInstance Win32_OperatingSystem).FreePhysicalMemory/1KB)` ② `$F -lt 4000`이면 돌리지 않고 "건너뜀(여유 $F MB)"를 보고서에 적고 다음 기회(다른 세션이 적을 때)에 다시 ③ 아니면 `$env:BRAVI_CHECK_TEST_MEM_MB = [int](($F - 1536) / 2.5)` — 둘째 묶음은 `F ≥ 2X + 1536`으로 들고 셋째는 `F < 3X + 1536`으로 막히는 값이다(양쪽에 `(F−1536)/10`쯤의 틈) ④ V5와 같은 `-Tests manuscript_tests,provoke_tests,closing_tests -NoCache` ⑤ `Remove-Item Env:BRAVI_CHECK_TEST_MEM_MB`. 기대: `tests wall: …, max running 2, waits 1`(이상), `CHECK: OK`, 테스트 줄 셋이 `(vs prev: same)`. 보고서에는 `$F` · 쓴 X와 함께 요약의 `min free`를 적는다(v2.1). `max running 3`이면 문이 열려 있는 것이다(T1의 실패) — 멈추고 고친다. `max running 1`이면 그 사이 여유가 줄었을 수 있다 — 요약의 `min free`와 `$F`를 적고 한 번 더 돌린다(두 번째도 1이면 보고).
- **V6**(v2, T2 — 옛 코드와 글자 그대로 같은지. V3ⓐ · ⓑ는 둘 다 새 길이라 인코딩 차이가 있어도 서로 `same`이다) 마지막 트리 W에서 ① `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-q02\tests\check.ps1 -Turn q02 -Base HEAD -Head HEAD -Tests manuscript_tests,provoke_tests,closing_tests -NoCache -LogDir <S>\q02_new; "exit $LASTEXITCODE"`(기본 jobs — 나란히) ② 견줌은 인라인 한 줄이 아니라 아래 스크립트를 `<S>\q02_same.ps1`로 써서 `powershell -ExecutionPolicy Bypass -File <S>\q02_same.ps1 -OldLog <S>\q02_old -NewLog <S>\q02_new -OldRec <V1③의 기록 폴더> -NewRec <W의 기록 폴더> > <S>\q02_same.txt` ③ `q02_same.txt`만 읽는다. 기대: `log,same,…` 줄이 셋(A · C · D), `rec,same,<n>`에서 n ≥ 3, `diff` · `missing` 줄 0, 마지막 줄 `RESULT same`. 그리고 요약의 `fail:` 줄 꼴과 `exit` 줄이 `<S>\q02_old\note.txt`의 것과 같다(보고서에 두 줄씩). `diff`가 나오면 그 줄(앞 다섯까지)을 보고 R5로 고친다 — 고친 트리는 새 트리다.

```powershell
param([string]$OldLog, [string]$NewLog, [string]$OldRec, [string]$NewRec)
$pat = '^(FILE,|PASS T|FAIL T|ALL PASS |FAILED |FAIL \()'
function Get-Kept([string]$f, [string]$p, [bool]$keep) {
	$r = @()
	foreach ($x in @(Get-Content -Encoding UTF8 -LiteralPath $f)) {
		$y = $x.TrimStart([char]0xFEFF)
		if ($keep) { if ($y -match $p) { $r += $y } } else { if ($y -notmatch $p) { $r += $y } }
	}
	return ,$r
}
function Show-Diff([string]$kind, [string]$name, $a, $b) {
	$n = [Math]::Max($a.Count, $b.Count); $shown = 0
	for ($i = 0; $i -lt $n -and $shown -lt 5; $i++) {
		$x = ''; $y = ''
		if ($i -lt $a.Count) { $x = $a[$i] }
		if ($i -lt $b.Count) { $y = $b[$i] }
		if ($x -cne $y) { "diff,$kind,$name,line $i,old=[$x],new=[$y]"; $shown++ }
	}
}
$bad = 0
foreach ($o in @(Get-ChildItem -LiteralPath $OldLog -Filter 'tests-*.log')) {
	$nf = Join-Path $NewLog $o.Name
	if (-not (Test-Path -LiteralPath $nf)) { "missing,log,$($o.Name)"; $bad++; continue }
	$a = Get-Kept $o.FullName $pat $true; $b = Get-Kept $nf $pat $true
	if (($a -join "`n") -ceq ($b -join "`n")) { "log,same,$($o.Name),$($a.Count) lines" } else { Show-Diff 'log' $o.Name $a $b; $bad++ }
}
$same = 0
foreach ($o in @(Get-ChildItem -LiteralPath $OldRec -Filter 'test*.txt')) {
	$nf = Join-Path $NewRec $o.Name
	if (-not (Test-Path -LiteralPath $nf)) { continue }
	$a = Get-Kept $o.FullName '^SECS ' $false; $b = Get-Kept $nf '^SECS ' $false
	if (($a -join "`n") -ceq ($b -join "`n")) { $same++ } else { Show-Diff 'rec' $o.Name $a $b; $bad++ }
}
"rec,same,$same"
if ($bad -eq 0 -and $same -gt 0) { 'RESULT same' } else { "RESULT diff ($bad)" }
```

- **커밋 뒤**: C1 커밋 트리가 V3이 통과한 트리와 같아야 한다 → `check.ps1 -Turn q02`가 `cache: hit` · `godot runs 0`. 다르면 V1②부터 다시. C2 뒤 `-DryRun`은 "고를 것 없음 — Godot 0".

V에서 걸리면 고친 트리는 새 트리다 — 마지막 트리에서 V1② → V3 → V5 → V5b → V6을 다시(V1③의 옛 기록은 다시 만들지 않는다). 인자 없는 `run_tests.ps1`의 출력이 달라진 것이 보이면 멈춘다.

## 커밋

- **C1**(V1~V6 뒤): `tests/check.ps1` · `tests/run_tests.ps1` · `tests/load_check.gd` · `tests/impact.psd1`. 메시지에 V3의 벽시계(차례 / 나란히)와 `jobs` · `min free`.
- **C2**: 작업 6의 문서.

## 위험

- **R1 메모리**: Godot 테스트 프로세스 여럿과 다른 세션이 겹치면 2026-12-08처럼 셸이 꺼질 수 있다. 메모리 문(도는 묶음의 남은 몫을 잡고 1.5GB를 남김 — v2, V5 · V5b가 닫힘과 "두 개만"을 본다)과 `-TestJobs 1`로 되돌리기가 대책. 남은 틈: 묶음 바깥(다른 세션)이 문을 지난 뒤 갑자기 늘리는 메모리는 막지 못한다 — 1.5GB 자리가 그 몫이다. 되돌리기 쉽다(기본값 한 줄).
- **R2 숨은 공유 파일**: 작업 0 ③ · 작업 1이 못 본 공유가 있으면 나란히 돌 때만 가끔 지는 테스트가 생긴다. V3ⓑ의 `same`이 한 번의 증거일 뿐이다 — 보고서에 적고, 다음 며칠 동안 나란히 돌 때만 진 FAIL이 보이면 `-TestJobs 1`로 다시 돌려 가르는 것을 `workflow.md`에 한 줄.
- **R3 로드 검사의 판정 강화**: 고르지 않은 스크립트의 분석기 오류로도 FAIL이 된다(D3). 깨끗한 트리에서 0이면 지금의 OK가 바뀌지 않는다. 다른 갈래가 깨진 도구 스크립트를 남기면 모든 확인이 멈춘다 — 그 파일을 고치거나 `EXCLUDE`에 까닭과 함께.
- **R4 로드 검사의 시간**: `tests/`의 스크립트가 씬 · 그림을 `preload`하면 몇 초가 넘을 수 있다. V1②에서 15초를 넘으면 `res://tests`를 `TEST_FILES`가 싣는 것과 `scripts`로 좁힐지 메인이 정한다(보고).
- **R5 출력의 같음**: `Start-Process`의 리다이렉트는 `& powershell`의 캡처와 인코딩 · BOM이 다를 수 있다. 다르면 한글이 든 기록 줄이 옛 기록과 모두 어긋나 합친 뒤 `vs base: diff`가 쏟아진다. V3ⓐ · ⓑ는 둘 다 새 길이라 이것을 못 잡는다(`Get-RefRecord`는 같은 트리의 prevRec를 먼저 쓴다 — 630행) — V1③(옛 코드의 기록)과 V6(글자 견줌)이 지킨다. D1의 U+FEFF 지우기는 그 대책 하나일 뿐이다.

## 미룬 것

- 찍기 · verify 걸음을 나란히(D5, BACKLOG Q02-1), `.tscn` 로드 검사(Q02-2), 조각 다시 나누기(Q02-3).
- 테스트가 로드 실패로 FAIL이 난 뒤 남은 걸음을 건너뛰기 — 로드 검사가 앞에서 잡으면 드물다. V3 뒤 FAIL의 시간을 다시 재서 필요하면.

## 사용자 결정 필요

① **표 좁히기**(`impact.psd1`): 의뢰 조건 스크립트(`scripts/commission/*_condition.gd` · `commission.gd`)가 지금은 `Full`(통계 층 포함 전부)이고, `rule:commissions` · `rule:schedule`이 좁게 골라도 61개 안팎을 부른다. 좁히면 PARTIAL이 더 줄지만 의뢰 판정의 회귀를 놓칠 위험이 커진다. 답에 따라: 좁힌다 → 다음 계획에서 어느 테스트가 어느 조건 파일을 싣는지 역색인으로 갈라 줄을 나눈다 / 그대로 → 이번 나란히 돌리기의 효과만 본다.
② **도구 파일만 고친 때의 전부 확인**: `impact.psd1` · `run_tests.gd` · `verify.ps1`만 바뀌어도 지금은 전부(UI 152장 포함)다(세션 기록 33 · 27 · 17회). 줄이면 도구의 회귀(예: 장이 빠지는 고름)를 놓칠 수 있다. 답에 따라: 줄인다 → 도구 파일에 "테스트 전부 + 표 검사 + UI 몇 장" 같은 좁은 줄 / 그대로.
③ **`-Budget`의 기본값 · PARTIAL 규칙**: 이번에는 건드리지 않는다. V3의 벽시계로 `-Full`이 몇 번의 부름에 끝나는지 보고서에 적으니, 그것을 보고 450초를 바꿀지 정한다.
④ (조건부) 작업 0 ①에서 `--log-file`이 없고 ④에서 로그 돌리기 오류가 났을 때만: `project.godot`에 `[debug] file_logging/enable_file_logging.pc=false`를 둘지(게임 실행의 로그 파일도 꺼진다 — `project.godot`는 `Full`이라 전부 확인이 한 번 돈다).
