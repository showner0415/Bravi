# 계획 Q02g — 차례를 둘이 함께, 죽은 표는 바로, 긴 조각 · 봇은 나란히 (v1.2)

- 갈래: 도구(Q02 덧계획) · 개발 단계 표 밖의 확인 도구 · 작업 나무 `C:\godot\bravi-q02`(가지 `tools-Q02`, 공용 `stage6-content` ac5a365와 같음) — 이 계획의 모든 경로는 이 나무 안. 게임 코드(`scripts/` · `scenes/` · `data/`) 0줄, 기존 테스트 단언 0줄. `.ps1`은 ASCII만(파일 머리의 까닭).
- 근거: 사용자 2026-12-11 "쓸데없는 시간 소모 관련 작업 계속해줘"(앞서 "다 고칠 때까지 멈추지 말고, 선택은 스스로 최선으로") · 메인이 잰 12-11 00:00~12:18 세션 기록(아래) · 보고서 `docs/reports/Q02f-check-fewer-full.md` 2 · 4 · 5절 · BACKLOG Q02-2~Q02-5 · `docs/rules/workflow.md` "확인의 고르기" · "테스트의 차례".
- 검토: tech만(도구 · 테스트 러너 · 문서).
- 고침 v1.1(tech 1회차 REVISE): **T1** 작업 0 ⓪-0(환경 확인 줄) 새로 · ⓪-2를 자식 프로세스 안에서만 · probe `-UserData`는 probe 프로세스 안에서만 · C1 · C3 ② · V-끝 확인 앞에 폴더 지움과 환경 확인. **T2** 결정 7117 · C1 표 첫 줄 — "비었으면"을 "`C:\godot\.bravi-userdata\` 아래가 아니면 덮음"으로(어느 변수든 같은 판별). **T3** 작업 0 ⓪-1b(바탕 확인 · 없으면 만들기) 새로, ② · C3 ②에 `-Base ac5a365`, ③ 기록 줄과 C3 ② 기대에 "`n/a` 0 · 모두 same", C3 ② 실패 길(상한 5로 한 번 → 받는 규칙 되돌림)과 probe `-GodotCap`. 권고로 C1 `Write-Record` 다시 시도 · C2 표 쓰기 원자 · 칸 못 읽음 = 칸 없음 · C2 ③ 살아 있는 새 꼴 표 · C3 `wt` 견줌 맞춤 · `kept=1`은 Slots 셈에서 뺌(q9 안에서 봄) · `-PollSec 1` · C6 한 줄.
- 고침 v1.2(tech 2회차 — T1 · T2 · T3 해소, 신규 **T4**): 작업 0 ⓪-2의 두 부름에 `-NoCache`, 기대 칸에 "Godot를 실제로 띄운 줄이 있어야 `False`를 센다". 메인이 통과 조건 그대로 고침, 셋째 검토 없음(2회 상한 — 신규 차단의 통과 조건이 구체적).

## 근거 — 잰 것과 제약

| 잰 것 | 값 | 뜻 |
|---|---|---|
| 메인의 도구 시간(12-11 반나절) | PowerShell 103번 430분(평균 250초, 거의 `check.ps1`) | 시간은 확인이 쥔다 |
| 차례 대기 `turn: waited` | 336 · 353 · 293 · 192 · 505 · 202 · 394 · 142 · 425 · 445 · 102 · 31초 + `still waiting after 374s` = 63분 넘음 | **가장 큰 낭비.** 세션 3~4개가 한 줄에 선다 |
| 600초에 결과 없이 끝남 | 11번 | 대부분 옛 `check.ps1` 또는 대기 400초 이상 뒤 |
| `-Bots` 부름 | 592 · 600 · 438 · 479 · 437초 | 봇 걸음은 차례로 한 Godot씩(`check.ps1` 1158 · 1173~1196행), `-Bots all`은 한 단위 `bots.all`(602 · 1214~1224행)이라 예산으로 쪼개지지 않는다 |
| `-Full` 일(Q02f V6) | 352초 = tests wall 186 + ui wall 139(+ 걸음) | tests는 가장 긴 조각이 쥔다: 봉우리 A 58s · B 110 · C 132 · D 114 · stats 145s(BACKLOG Q02-3), 한 프로세스 전부 220초 |
| 기계 | 코어 6 · 여유 메모리 5~6GB, 테스트 Godot ~450MB · 찍기 Godot ~690MB | 한 세션의 봉우리가 테스트 4 또는 찍기 3 |
| 죽은 표 | `wait_turn.ps1 -StaleMin` 180분(28 · 86행), 12-10 프로세스 없는 표가 10분 넘게 막음 | Q02-4 |

코드에서 본 제약(이 계획의 설계를 정한 것):

- **`user://`는 모든 작업 나무가 함께 쓴다.** `project.godot`의 `config/name="Bravi"` → `%APPDATA%\Godot\app_userdata\Bravi`. 테스트가 고정 이름으로 쓴다(`save_tests.gd` `user://bravi_test_save.json`, `settings_tests.gd`, `pair_tests.gd` 등 20곳 넘음), `check.ps1`의 조각별 저장 이름(878 · 1102행 `user://bravi_check_<label>_save.json`)도 세션마다 같다. **두 세션이 지금 그대로 함께 돌면 서로의 파일을 덮는다** — 차례를 하나로 묶은 진짜 까닭이다. 그래서 함께 돌기 전에 세션마다 사용자 폴더를 나눈다(D1). Godot 4의 Windows `OS::get_data_path()`는 `XDG_DATA_HOME`(절대 경로일 때)을 먼저 보고 없으면 `APPDATA`를 본다 — 작업 0 ⓪이 실제로 확인한다.
- `check.ps1`은 차례표 스크립트로 **`C:\godot\bravi\tests\wait_turn.ps1`(세션 폴더의 판)** 을 먼저 쓴다(800~801행). 새 인자를 주면 그 나무가 옛 판일 때 인자 오류로 차례를 못 받는다 → D2에서 제 나무의 판(`$PSScriptRoot`)을 쓰게 바꾼다.
- 옛 `wait_turn.ps1`의 규칙: 제 앞에 표가 있거나 `res://tests/` Godot가 하나라도 돌면 기다린다(81~93행). 표 내용은 표시에만 쓴다(52행). → 새 판이 표에 칸을 더해도 옛 판은 깨지지 않고, 옛 판의 표(칸 없음)는 새 판이 "혼자"로 읽으면 옛 행동과 같다.
- 메인의 백그라운드 `wait_turn -MaxWaitSec 0`(verifier · playtester 묶음)은 TURN 뒤 프로세스가 끝나고 표만 남는다 — 이런 표는 주인 PID가 없으니 지금처럼 `-StaleMin`으로만 치운다.
- D3b: `check.ps1`이 차례를 못 받고 `PARTIAL`로 돌아가면 프로세스는 끝나지만 자리는 살아 있어야 한다.

## 목표와 범위

1. **D1 세션마다 사용자 폴더** — `check.ps1`이 띄우는 모든 Godot(가져오기 · 로드 검사 · 테스트 · 걸음 · 찍기 · 봇)의 `user://`가 `C:\godot\.bravi-userdata\<작업 나무 이름>\Godot\app_userdata\Bravi`가 된다(작업 나무 밖 — 트리 해시에 안 든다). 기록은 지금과 글자까지 같다. 기본 `LogDir`에 PID를 붙여 같은 초에 시작한 두 세션이 겹치지 않는다.
2. **D2 죽은 표는 바로** — 표에 주인(PID + 시작 시각) · 모드 · 작업 나무를 적는다. 주인이 죽은 표는 기다리는 누구든 곧바로 치운다. D3b로 자리만 쥐고 돌아간 표(주인 없음 · `kept`)는 10분 손대지 않으면 치운다. 주인 칸이 없는 표(옛 판 · 백그라운드 대기)는 지금처럼 180분.
3. **D3 차례를 둘이 함께** — `-Shared`로 줄을 선 세션은 앞의 표가 모두 `shared`이고 앞 표가 `Slots`(2)보다 적고, 같은 작업 나무가 앞에 없고, 돌고 있는 테스트 Godot의 작업 나무가 `Slots`보다 적으면 차례를 받는다. 칸 없는 부름(옛 `check.ps1` · verifier · playtester · `-Shots`)은 **혼자**(지금 규칙 그대로)다. 두 세션이 함께 돌 때 기계를 넘지 않게 `check.ps1`의 나란한 일(테스트 조각 · 찍기 · 봇)은 기계 전체의 테스트 Godot 수 상한(`GodotCap` 6)과, 남의 Godot가 더 클 몫을 예약에 더한 메모리 문 뒤에서만 띄운다. **작업 0 ③이 기준을 못 넘으면 D3는 "하지 않음"으로 닫고 D1 · D2만 싣는다.**
4. **D4 조각 다시 나누기**(Q02-3) — 작업 0의 테스트별 시간으로 fast 조각 A~D를 고르게(각 조각이 평균 ±15% 안), 통계 층을 둘로(S1 · S2 — 아래 규칙), 긴 것부터 띄운다. 목표 `-Full`의 `tests wall` ≤ 150초(지금 186). 판정 · 기록 그대로.
5. **D5 봇을 나란히** — `-Budget`이 있고 창이 아니면 이름 붙은 봇 걸음을 찍기와 같은 뒤 줄(`Start-UiJob` 꼴)에서 띄운다. `-Bots all`은 `-Budget`이 있으면 봇 이름마다 한 단위로 펼쳐 부름을 이어 갈 수 있게 한다. 기록은 차례 실행과 같다.
6. 기존 요약 줄은 새 일이 없으면 글자 그대로(새 줄은 일이 있을 때만 뜬다).

- 범위 밖(뺀 것과 까닭):
  - **Q02-2 `.tscn` 로드 검사** — 시간을 줄이지 않고 늘린다(로드 검사 13~17초에 더함). 씬 오류는 지금도 테스트 · 찍기에서 잡힌다. BACKLOG에 그대로 둔다.
  - **Q02-5 차례의 우선순위** — 사용자 결정(메인 지시).
  - **판정 코드의 전체 확인 좁히기** — 보고서 Q02f 4번 ③(메인 지시).
  - **한 세션 안에서 찍기를 테스트와 겹치기** — 테스트 조각과 찍기 묶음을 한 줄로 합치면 `-Full`이 약 150초 더 줄 수 있으나, D3(두 세션)과 같은 코어를 다툰다. 둘을 한 번에 바꾸면 재기가 섞인다 → D3를 쓴 뒤의 기록으로 정하게 BACKLOG Q02-6으로 남긴다.
  - 창 모드(`-Shots`) · playtester의 함께 돌기 — 늘 혼자.

## 설계 결정(값은 작업 0이 바꿀 수 있다 — 바꾸면 보고서 3절에)

| 결정 | 값 · 꼴 | 까닭 · 되돌리기 |
|---|---|---|
| 7117 사용자 폴더 | `check.ps1`이 Godot 앞(793행 자리)에서 `$env:XDG_DATA_HOME = C:\godot\.bravi-userdata\<Split-Path $root -Leaf>`(폴더를 만든다). ⓪-2에서 `XDG_DATA_HOME`이 안 먹으면 같은 자리 · 같은 판별로 `APPDATA`를 쓴다. 판별(두 변수 같음): 값이 이미 `C:\godot\.bravi-userdata\` 아래(끝 `\`를 떼고 대소문자 무시 접두어)이면 둔다(probe · 부르는 쪽이 고른 폴더), 아니면(빈 값 · 원래 `APPDATA` 포함) 덮는다. 바꾸는 것은 `check.ps1` 프로세스의 환경뿐(아이에게 물림, 부른 셸은 그대로) | 함께 돌기의 전제. 플레이어 저장 · 설정 폴더도 확인이 더는 건드리지 않는다. 한 줄 지우면 되돌아감 |
| 7118 표의 칸 · 죽은 표 | 표 내용 첫 줄 끝에 ` owner=<pid>:<StartTime.Ticks> mode=<solo\|shared> wt=<작업 나무> kept=<0\|1>`. 주인 프로세스가 없거나 시작 시각이 다르면 죽음 → 즉시 치움(`DEAD ticket removed: …`). `STILL WAITING`으로 나갈 때 제 표를 `owner=0 kept=1`로. `kept=1`이고 `-KeptMin`(10)분 손 안 댄 표 → 치움. 칸 없는 표 · `owner=0 kept=0` → 지금처럼 `-StaleMin` 180 · Godot 0일 때만 | D3b 표는 메인이 곧 다시 부르니 10분이면 넉넉하다. 백그라운드 대기 표는 주인을 알 수 없어 그대로 |
| 7119 차례 둘 | `wait_turn.ps1 -Shared`(칸 `mode=shared`), `Slots` 2(환경 `BRAVI_TURN_SLOTS`, 1이면 지금과 같음). 받는 규칙은 목표 3. 받을 때 `TURN <name> (shared with: <앞 표 이름>)`. 혼자 표는 지금 규칙(맨 앞 · 테스트 Godot 0) | 칸 없는 부름은 모두 혼자 → 옛 스크립트 · verifier · playtester와 섞여도 지금보다 덜 기다릴 뿐 더 겹치지 않는다. `BRAVI_TURN_SLOTS=1` 또는 `check.ps1`의 `-Shared` 한 줄로 되돌림 |
| 7120 기계 상한 · 남의 몫 | `check.ps1`의 나란한 일을 띄우기 전: 기계의 "테스트 Godot 나무"(`res://tests/`가 명령줄에 있는 Godot 이름 프로세스 중 부모가 Godot가 아닌 것 — 콘솔 감싸개와 본체를 하나로 셈) 수 < `$GodotCap`(6, 환경 `BRAVI_CHECK_GODOT_CAP`). 메모리 문의 예약에 제 자손이 아닌 테스트 Godot 나무마다 max(0, `$ForeignJobMB`(700) − 지금 WS)를 더함. 상한에 막히면 `cap waits` 셈 | 혼자 돌 때(남 0)는 지금과 같은 수가 뜬다 — 테스트 4 · 찍기 3 + 걸음 1 ≤ 6. 값은 ③이 정함 |
| 7121 조각 | fast A~D는 작업 0 ③의 `time,` 줄로 파일별 합을 내 긴 것부터 가장 가벼운 조각에 넣는 꼴로 다시(각 조각 평균 ±15%). 통계 층: 아홉 통계 테스트의 파일별 합을 둘로 나눠 큰 쪽이 전체의 75% 미만이면 `StatsChunks = @{ S1 = …; S2 = … }`(`StatsFiles`를 빠짐없이 나눔), 아니면 하나 그대로. 띄우는 차례는 통계 조각 먼저, 그다음 fast 조각을 표의 순서로. `$DefaultTestJobs` 4 → 5(③의 메모리가 허락하면) | 기록 id는 파일 단위(`test.<stem>.<layer>`)라 조각을 옮겨도 캐시 · 견줌이 그대로 |
| 7122 봇 | `-Budget` > 0 · 창 아님이면 이름 봇 묶음(`main-bot-<n>`)을 찍기 뒤 줄에 넣어 같은 상한 · 메모리 문(몫 `$BotJobMB` — ⑤가 정함, 환경 `BRAVI_CHECK_BOT_MEM_MB`)으로 띄운다. 봇 Godot 로그는 따로(`run_duel_stats.ps1 -LogFile`). `-Bots all` + `-Budget` → `verify.ps1 -ListBots`(Godot 0, 봇 이름을 한 줄에 하나)로 `bot.<name>` 단위들로 펼침. `-Budget 0`이면 지금처럼 `bots.all` 한 단위 | 펼친 단위는 옛 `bots.all` 기록과 견주지 않는다(새 id) — 다음 `-Bots all` 부름부터 캐시에서 이어 감 |
| 7123 제 판의 차례표 | `check.ps1`은 `$PSScriptRoot\wait_turn.ps1`을 부른다(800~801행의 세션 폴더 우선을 뒤집음), 인자 `-Shared`(창 아닐 때) `-OwnerPid $PID` `-Worktree $root` | 세션 폴더의 판이 옛것이어도 새 인자가 통한다. 표 꼴이 옛 판과 섞여도 안전(근거 절) |

## 작업 0 — 재기(코드 0줄, 메인이 전경으로)

재기 스크립트는 C0에서 implementer가 **메인의 스크래치패드**에 쓴다(저장소 밖, 커밋 없음): `<scratch>\q02g_probe.ps1`.

- `-Mode one|pair`, `-A <작업 나무>` `[-B <작업 나무>]`, `-Args "<check.ps1 인자>"`, `-FgSec <n>`(아이마다 `BRAVI_CHECK_FG_SEC`), `-UserData`(켜면 아이마다 `XDG_DATA_HOME`(⓪-2가 `APPDATA`로 정했으면 그것)`=C:\godot\.bravi-userdata\<나무 이름>` — probe 프로세스 안에서 `Start-Process` 바로 앞에 정하고 바로 뒤 원래 값으로 되돌림. probe를 부른 메인 셸은 건드리지 않는다), `-GodotCap <n>`(켜면 아이마다 `BRAVI_CHECK_GODOT_CAP` — C3 ② 실패 길용, 같은 꼴로 정하고 되돌림), `-Times`(켜면 `BRAVI_TEST_TIMES=1`), `-DelaySec <n>`(B를 n초 뒤에), `-QueueDir <폴더>`(켜면 아이마다 `BRAVI_TURN_QUEUE` — C3 확인용). `-Args`에 `-Turn <이름>`이 있으면 아이마다 `<이름>-a` · `<이름>-b`로 바꿔 넣는다.
- 아이 = `powershell -NoProfile -ExecutionPolicy Bypass -File <나무>\tests\check.ps1 <Args> -LogDir <scratch>\q02g-<a|b>-<호출 번호>`(`Start-Process -PassThru`, 출력은 파일). C1 전에는 `LogDir`가 같은 초에 겹치니 꼭 넘긴다.
- 2초마다 표본: 여유 메모리(MB) · 기계의 테스트 Godot 나무 수(7120의 셈법) · Godot 하나의 가장 큰 WS. 아이가 모두 끝나면 아이마다 요약의 `tests wall` · `ui wall` · `bots` · `turn:` · `CHECK:` 줄과 `(vs ` 견줌 줄 가운데 `diff`가 든 줄 수, 그리고 한 줄 `probe: wall <s>s, min free <MB>MB, max godot <n>, peak one <MB>MB`.
- `-Times`면 아이의 `tests-*.log`에서 `FILE,<stem>,<n>` 줄의 수대로 `time,<id>,<ms>` 줄을 잘라(PASS/FAIL 줄과 같은 차례로 나온다 — `run_tests.gd` 190 · 209~212행) `<scratch>\q02g-times.csv`(`stem,layer,id,ms`)에 덧붙인다.

| 차례 | 명령(메인, 전경 timeout 600000) | 기대 · 읽을 것 |
|---|---|---|
| ⓪-0 환경 확인 줄 | 메인 PowerShell에서 `"XDG=[$env:XDG_DATA_HOME] APPDATA=[$env:APPDATA]"` — 이 첫 출력을 "원래 값"으로 적어 둔다. 아래에서 "환경 확인"은 이 줄을 다시 찍어 원래 값과 견주는 것 | 보통 `XDG=[]` · `APPDATA=[…\AppData\Roaming]`. 원래 값의 `XDG`가 비지 않았으면 그 값도 7117 판별에 걸리는지 보고에 적는다 |
| ⓪-1 둘째 나무 | `git -C C:\godot\bravi-q02 worktree add --detach C:\godot\bravi-q02b HEAD` 뒤 `robocopy C:\godot\bravi-q02\.godot C:\godot\bravi-q02b\.godot /E /NFL /NDL /NJH`. ⓪-1b가 끝난 뒤 `Set-Content C:\godot\bravi-q02b\docs\plans\_q02g-probe.txt probe`(추적 안 된 파일 → 트리 해시가 달라 캐시 폴더가 갈린다) | 가져오기를 처음부터 하지 않게 `.godot`를 옮긴다 |
| ⓪-1b 바탕 확인 | `$t = git -C C:\godot\bravi-q02 rev-parse "ac5a365^{tree}"; Get-ChildItem "C:\godot\.bravi-verify-cache\$t" -Filter 'trusted-*.txt'` | 파일 하나 → ac5a365 트리가 믿는 바탕(② · C3 ②의 `-Base ac5a365`가 견줄 기록). 없으면 probe 파일을 쓰기 전의 깨끗한 q02b(트리 = ac5a365 트리)에서 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-q02b\tests\check.ps1 -Turn q02g -Full -Budget 450`(`PARTIAL`이면 같은 명령) → `CHECK: OK`이면 바탕이 선다(약 6분, 옛 코드라 플레이어 사용자 폴더를 지금처럼 씀). 있어도 ②가 `n/a`를 내면(좁은 부름으로 믿게 된 트리라 기록이 모자람) probe 파일을 잠시 치우고 같은 `-Full`을 한 번 돌린 뒤 ②를 다시 — 그 `n/a`는 ③의 "하지 않음" 까닭으로 세지 않는다 |
| ⓪-2 사용자 폴더가 먹나 | `Remove-Item -Recurse -Force C:\godot\.bravi-userdata\bravi-q02b -ErrorAction SilentlyContinue` 뒤 자식 프로세스 안에서만 정한다(바깥이 작은따옴표라 메인 셸이 `$env`를 펼치지 않는다): `powershell -NoProfile -ExecutionPolicy Bypass -Command '$env:XDG_DATA_HOME=''C:\godot\.bravi-userdata\bravi-q02b''; & C:\godot\bravi-q02b\tests\check.ps1 -Turn q02g -Base HEAD -Head HEAD -Tests save_tests,settings_tests -Ui select-ugo -NoCache -Budget 450; exit $LASTEXITCODE'` 뒤 `Test-Path C:\godot\.bravi-userdata\bravi-q02b\Godot\app_userdata\Bravi` · 환경 확인 | `CHECK: OK` · `True` · 환경이 원래 값. **요약에 Godot를 실제로 띄운 줄(`godot runs` 1 이상 — 캐시 적중만이 아님)이 있어야 `False`를 "안 먹음"으로 센다**(T4 — `-NoCache` 없이는 ⓪-1b의 바탕 기록이 캐시에서 답해 폴더가 안 생긴다). `False`면 폴더를 다시 지우고 같은 명령(`-NoCache` 그대로)에서 `XDG_DATA_HOME`만 `APPDATA`로 바꿔(역시 자식 안에서) → `True`면 7117을 `APPDATA`로. 둘 다 `False`면 D3 "하지 않음"(D1은 LogDir · 원자 쓰기만). 메인 셸의 환경이 원래 값이 아니면 `Remove-Item Env:XDG_DATA_HOME`(또는 `$env:APPDATA=<원래 값>`)으로 되돌리고 나서 다음 차례로 |
| ② 두 세션 함께(옛 코드) | 메인이 `wait_turn.ps1 -Name q02g -MaxWaitSec 0`을 백그라운드로 → TURN 뒤: `powershell -ExecutionPolicy Bypass -File <scratch>\q02g_probe.ps1 -Mode pair -A C:\godot\bravi-q02 -B C:\godot\bravi-q02b -Args "-Base ac5a365 -Full -NoCache -Budget 450 -TestJobs 3 -UiJobs 2" -FgSec 520 -UserData -Times`. 아이가 `PARTIAL`이면 같은 명령을 `-NoCache`만 빼고 다시(캐시에서 이어 감) | 아이 둘 모두 `CHECK: OK`(부름 2번 안), `diff` 줄 0, `n/a` 줄 0, `probe:` 줄의 wall 합 · min free · max godot · peak one. (아이는 `-Turn` 없이 — 메인이 쥔 차례 하나로 둘이 돈다. 3 + 2 + 걸음 1은 한 세션 몫을 6의 절반으로 맞춘 꼴. `-Base ac5a365`는 두 아이의 바탕을 ⓪-1b의 트리 하나로 묶는다 — `-Full`은 고름만 전부로 하고 견줌의 바탕은 이 커밋, `-Head` 없이 작업 트리를 돈다) |
| ③ 판정 | — | 아래 표 |
| ④ (③이 메모리로 막혔을 때만) | ②를 `-TestJobs 2 -UiJobs 2`로 | ③을 다시 |
| ⑤ 봇 한 줄(옛 코드) | 같은 차례 안에서: `… q02g_probe.ps1 -Mode one -A C:\godot\bravi-q02 -Args "-Base HEAD -Head HEAD -Bots r08dshove,r08ddive,r08dnatural,r08dlegwise -NoCache -Budget 450" -FgSec 520 -UserData` 뒤 `wait_turn.ps1 -Name q02g -Release` | 봇마다의 초(요약) · peak one → `$BotJobMB` = peak을 100MB로 올림 + 100 |

③ 판정(보고서 2절에 수치 그대로):

| 본 것 | 기준 | 그러면 |
|---|---|---|
| 기록 | `diff` 0 · 두 아이 모두 `n/a` 줄 0 · 테스트 · 걸음 · UI 모두 `(vs …: same)` · 두 아이 `CHECK: OK` | `n/a`는 ⓪-1b의 바탕 만들기 뒤 ②를 다시(견줌이 없으면 통과로 치지 않는다). 그 밖에는 D3 "하지 않음" — 어느 단위가 달랐는지 보고(시간 민감 테스트면 그 이름) |
| 메모리 | min free ≥ 1000MB | 아니면 ④. ④도 아니면 D3 "하지 않음" |
| 벽시계 | 두 아이 일의 wall 합(부름들의 `probe: wall` 합) ≤ 600초(차례로면 352 × 2 = 704 + 대기) | 넘으면 D3 "하지 않음"(함께 돌아도 이득 없음) |
| 값 | `$ForeignJobMB` = peak one을 100MB로 올림. `$GodotCap` 6(③에서 max godot가 8을 넘고 min free가 1500 아래면 5). `$DefaultTestJobs` 5는 ②의 min free ≥ 2000MB일 때만, 아니면 4 그대로 | 결정 줄에 고친 값 |
| 조각 | `q02g-times.csv`의 파일별 합(fast) · 통계 id별 합 | C4의 표를 이 합으로 짠다(7121) |

## 작업 목록(커밋 묶음 — 구현은 implementer(Sonnet), 확인은 메인. check.ps1 줄 번호는 ac5a365 기준)

모든 묶음의 공통: `.ps1` ASCII만, 새 줄 · 칸이 없으면 지금과 글자 그대로 도는 꼴, 고친 함수 이름만 보고. 확인 명령의 `check.ps1`은 `powershell -ExecutionPolicy Bypass -File tests\check.ps1`(작업 나무 `C:\godot\bravi-q02`에서).

### C0 — 재기 스크립트(커밋 없음)

- 대상: `<scratch>\q02g_probe.ps1`(위 작업 0의 꼴). 저장소 파일 0.
- 확인: 작업 0을 돌릴 수 있음 그 자체.

### C1 — D1 사용자 폴더 · LogDir · 원자 쓰기(결정 7117)

| 자리 | 고침 |
|---|---|
| `check.ps1` 793행 앞(Godot가 필요한 갈래의 머리) | 변수 `$udVar` = `XDG_DATA_HOME`(⓪-2가 `APPDATA`로 정했으면 `APPDATA`). 그 값이 `C:\godot\.bravi-userdata\` 아래가 아니면(`$v.TrimEnd('\')`에 `StartsWith('C:\godot\.bravi-userdata\', OrdinalIgnoreCase)`가 거짓 — 빈 값 · 원래 `APPDATA` 모두 여기) `C:\godot\.bravi-userdata\<Split-Path $root -Leaf>`로 덮고, 어느 쪽이든 그 폴더를 만든다(결정 7117의 판별). 머리 주석에 한 줄 |
| `check.ps1` 670행 기본 `LogDir` | 끝에 `-$PID` |
| `check.ps1` 617행 `Write-Record` | 같은 폴더의 임시 이름에 쓴 뒤 `Move-Item -Force`로 바꿔 넣는다(같은 트리의 두 세션이 반쯤 쓴 기록을 읽지 않게). 공유 위반으로 실패하면 100ms 쉬고 두 번 더, 그래도면 삼키고 임시 파일을 지운다(기록 하나 빠짐 = 다음 부름이 다시 돎) |

- 확인: 먼저 `Remove-Item -Recurse -Force C:\godot\.bravi-userdata\bravi-q02 -ErrorAction SilentlyContinue`와 환경 확인(⓪-0 — 원래 값이어야 한다. 아니면 되돌리고 시작). 그다음 `check.ps1 -Turn q02g -Base HEAD -Head HEAD -Tests save_tests,settings_tests -Steps counter -Ui select-ugo -NoCache -Budget 450` → `CHECK: OK`, 테스트 · 걸음 · 장 모두 `(vs …: same)`. 그 뒤 `Test-Path C:\godot\.bravi-userdata\bravi-q02\Godot\app_userdata\Bravi` → `True`(방금 지운 폴더라 C1 코드가 정한 것만 `True`가 된다 — `XDG_DATA_HOME` 길이든 `APPDATA` 길이든 같은 경로), 다시 환경 확인 → 원래 값(부른 셸이 그대로), 요약 `logs:` 경로 끝에 PID.

### C2 — D2 표의 칸 · 죽은 표 · 제 판의 차례표(결정 7118 · 7123)

| 자리 | 고침 |
|---|---|
| `wait_turn.ps1` param 22~29행 | `-OwnerPid <int>`(0) · `-Worktree <string>`('') · `-Shared`(C2에서는 칸만 적음 — 받는 규칙은 C3) · `-KeptMin <int>`(10). 줄 폴더는 환경 `BRAVI_TURN_QUEUE`(절대 경로)가 있으면 그것 |
| `Get-TestProcs` 34~38행 | 환경 `BRAVI_TURN_FAKE_PROCS`(파일, 줄마다 `<pid> <작업 나무>`)가 있으면 CIM 대신 그 파일 — 시험 전용. 없으면 지금 그대로 |
| 표 쓰기 68~75행 | 첫 줄 끝에 7118의 칸. 같은 이름으로 다시 부르면 `owner` · `mode` · `wt`를 새 값으로, `kept=0`. 쓰기는 원자로 — 같은 폴더의 `<이름>.tmp-<PID>`(끝이 `.ticket`이 아닌 이름 — 옛 `Get-Tickets`가 `*.ticket`을 읽는다)에 쓰고 `Move-Item -Force`로 바꿔 넣음 |
| 고리 85~90행 | 남의 표를 칸으로 읽어 ⓐ `owner`가 있고 죽음(프로세스 없음 또는 `StartTime.Ticks` 다름) → 바로 치움 `DEAD ticket removed: <이름>` ⓑ `kept=1`이고 `-KeptMin`분 손 안 댐 → 치움 `KEPT ticket expired: <이름>` ⓒ 칸 없음 · `owner=0 kept=0` → 지금 규칙(180분 · Godot 0). `owner` 칸이 잘렸거나 숫자로 읽히지 않으면 "죽음"이 아니라 ⓒ(칸 없음)로 읽는다 |
| `STILL WAITING` 99~104행 | 나가기 전에 제 표를 `owner=0 kept=1`로 |
| `Show-State` 50~55행 | 표마다 칸을 그대로 보임(지금도 내용을 찍으니 자연히) |
| `check.ps1` 800~806행 | `$wt = Join-Path $PSScriptRoot 'wait_turn.ps1'`, 인자에 `-OwnerPid $PID -Worktree $root`, 창(`-Shots`)이 아니면 `-Shared` |
| 새 `tests/turn_queue_check.ps1` | Godot 0. 스크래치 줄 폴더 · 가짜 프로세스 파일 · 주인 대역(`Start-Process powershell -ArgumentList '-NoProfile -Command Start-Sleep 120' -PassThru`)으로 아래 경우를 돌려 `turnq,<경우>,PASS\|FAIL,<까닭>` 줄과 끝줄 `turnq: PASS n/n` 또는 `turnq: FAIL k/n`. 대역은 끝에 지운다 |
| `tests/impact.psd1` 10행 `Ignore` | `'tests/turn_queue_check.ps1'` 더함 |

C2의 경우(C3이 넷을 더한다): **q1** 주인이 죽은 표가 앞 → 내가 TURN, 출력에 `DEAD ticket removed` · **q2** 주인 PID는 살았으나 시작 시각이 다름 → 치움 · **q3** `STILL WAITING`으로 나간 제 표 → 내용이 `owner=0 kept=1` · **q4** `kept=1` 표의 `LastWriteTime`을 11분 앞으로 → 다른 대기자가 치움 · **q5** 칸 없는 옛 꼴 표, 30분 묵음, 가짜 Godot 0 → 치우지 않고 나는 기다림(`-MaxWaitSec 1 -PollSec 1`) · **q6** 같은 이름으로 다시 부름 → 표 하나, `owner`가 새 PID.

- 확인: ① `powershell -ExecutionPolicy Bypass -File tests\turn_queue_check.ps1` → `turnq: PASS 6/6`(Godot 0, 몇 초 — 메인이 직접. Q02f 작업 0의 표본기와 같은 꼴). ② `check.ps1 -Turn q02g -Base HEAD -Head HEAD -Steps counter -NoCache -Budget 450` → `CHECK: OK` · `(vs …: same)`. ③ 바로 뒤 살아 있는 새 꼴 표 하나를 세운다 — `tests\wait_turn.ps1 -Name q02g-c2 -MaxWaitSec 1 -PollSec 1 -OwnerPid $PID -Worktree C:\godot\bravi-q02 -Shared`(TURN이든 `STILL WAITING`이든 표가 남는다) — 그 상태에서 `C:\godot\bravi\tests\wait_turn.ps1 -Status`(세션 폴더의 옛 판으로도 새 표가 읽히는지) → `q02g-c2` 표가 칸과 함께 보이고 오류 줄 없음, `q02g` 표 없음. 끝에 `tests\wait_turn.ps1 -Name q02g-c2 -Release`.

### C3 — D3 차례 둘 · 기계 상한 · 남의 몫(결정 7119 · 7120) — 작업 0 ③이 "함"일 때만

| 자리 | 고침 |
|---|---|
| `wait_turn.ps1` 받는 조건 91~98행 | 혼자 표: 지금 그대로. `-Shared` 표: 앞 표가 모두 `mode=shared`(칸 없는 표는 혼자로 읽음) · 앞 표 수 < `Slots` · 앞 표의 `wt`에 내 작업 나무 없음 · 돌고 있는 테스트 Godot의 작업 나무(46~48행 `Get-Worktree`) 가짓수 < `Slots`이고 그 안에 내 나무 없음 → `TURN <name> (shared with: <앞 표 이름들>)`, 앞이 없으면 `TURN <name>` 그대로. `Slots` = 환경 `BRAVI_TURN_SLOTS`(없으면 2). 작업 나무 견줌(`wt` 칸 · `-Worktree` · `Get-Worktree`의 `--path "…"`)은 모두 끝 `\`를 떼고 대소문자 무시로. `kept=1` 표(자리만 쥐고 돌지 않음)는 "앞 표 수" 셈에서 뺀다(mode 판단에는 남김 — 칸 없는 표 · 혼자 표면 여전히 막음) |
| `check.ps1` 815행 뒤 | 받은 줄에 `shared with`가 있으면 `turn: shared with <이름>` 한 줄 |
| `check.ps1` 735~741행 | `$GodotCap` 6(환경 `BRAVI_CHECK_GODOT_CAP`) · `$ForeignJobMB`(작업 0 값) |
| 새 함수(892행 `Get-JobReserveMB` 곁) `Get-MachineGodot` | 한 번의 CIM으로 테스트 Godot 나무 수와 "제 자손(`$PID`부터 아래)이 아닌 나무"의 남은 몫 합(나무마다 max(0, `$ForeignJobMB` − 나무의 Godot WS 합))을 돌려준다 |
| 테스트 조각 문 982~987행 · `Start-PendingUi` 1119~1126행 | 메모리 문의 왼쪽에서 남의 몫을 더 빼고, 그 앞에 나무 수 ≥ `$GodotCap`이면 막힘(따로 `$capWaits` 셈). 1119행의 "아무것도 안 돌면 문 무시"는 상한에도 같다(고리가 늘 끝나게) |
| `tests wall:` · `ui wall:` 요약 줄 | `$capWaits` > 0일 때만 끝에 `, cap waits <n>` |
| `tests/turn_queue_check.ps1` | 경우 넷 더함: **q7** 앞에 shared 표 하나(다른 나무, 가짜 Godot 그 나무 1) + 나 shared → `TURN … (shared with: …)` · **q8** 앞에 칸 없는 표 + 나 shared → 기다림 · **q9** 앞에 shared 표 둘(둘 다 `kept=0`) → 기다림, 이어 같은 경우 안에서 그중 하나를 `kept=1`로 바꿔 다시 부르면 → TURN(두 단언 모두 맞아야 PASS) · **q10** 같은 조건에 `BRAVI_TURN_SLOTS=1` → 기다림. 나 혼자 표 + 앞 shared 하나 → 기다림은 q8과 짝으로 q8b. 기다림을 보는 경우(q8 · q8b · q9 · q10)는 모두 `-MaxWaitSec 1 -PollSec 1` |

- 확인: ① `turn_queue_check.ps1` → `turnq: PASS 11/11`. ② 함께 돌기(새 코드): 앞에 환경 확인(⓪-0 — 원래 값이어야 한다, 아니면 되돌리고 시작)과 `Remove-Item -Recurse -Force C:\godot\.bravi-userdata\bravi-q02,C:\godot\.bravi-userdata\bravi-q02b -ErrorAction SilentlyContinue`. 메인이 진짜 차례 `q02g`를 백그라운드로 받고 → `… q02g_probe.ps1 -Mode pair -A C:\godot\bravi-q02 -B C:\godot\bravi-q02b -Args "-Turn q02g -Base ac5a365 -Full -NoCache -Budget 450" -FgSec 520 -DelaySec 5 -QueueDir <scratch>\q02g-queue`(스크래치 줄 — 아이 `q02g-a` · `q02g-b` 둘끼리만 줄을 선다. 새 코드라 `-UserData`는 넘기지 않는다 — C1이 스스로 정한다). `PARTIAL`이면 `-NoCache` 빼고 다시. 기대: 두 아이 `CHECK: OK`, B의 요약에 `turn: shared with q02g-a`, `diff` 0, 두 아이 모두 `n/a` 줄 0 · 테스트 · 걸음 · UI 모두 `(vs …: same)`(바탕은 ⓪-1b의 ac5a365 트리 — 그 뒤의 커밋은 `tests/*.ps1` · 문서뿐이라 기록이 같아야 한다), min free ≥ 1000MB, wall 합 ≤ 작업 0 ③의 값 + 10%, 끝에 `Test-Path`로 `C:\godot\.bravi-userdata\bravi-q02` · `…\bravi-q02b` 아래 `Godot\app_userdata\Bravi`가 둘 다 `True`(두 아이가 제 폴더를 따로 씀). 끝나면 `-Release`. (⓪-1의 둘째 나무에는 C3까지의 고침이 없다 — 확인 앞에 `git -C C:\godot\bravi-q02b checkout --detach <C3 커밋>` 하고 `_q02g-probe.txt`는 그대로 둔다)
- ②가 기준(위 기대 가운데 `CHECK` · `diff` · `n/a` · min free · wall)을 못 넘으면: 같은 명령에 probe `-GodotCap 5`를 더해 한 번 다시(`-NoCache` 그대로 — 견줌을 새로 하려고). 그래도 못 넘으면 C3의 `wait_turn.ps1` 받는 조건(91~98행 자리)의 `-Shared` 갈래를 되돌려 아래 "하지 않음" 길로 간다 — `-Shared`는 칸만 적고, `turn_queue_check.ps1`에서 TURN shared를 기대하는 q7과 q9의 둘째 단언을 빼서 `turnq: PASS 10/10`(나머지 기다림 경우는 옛 받는 규칙으로도 기다림), `check.ps1`의 `turn: shared with` 줄은 남겨도 나오지 않는다. 기계 상한 · 남의 몫(7120)은 혼자 돌 때 지금과 같은 수라 남기고, 결정 7119를 "하지 않음 — <못 넘은 기준과 두 번의 수치>"로. 보고서 2절에 두 번의 수치
- 작업 0 ③이 "하지 않음"이면 C3 대신: `wait_turn.ps1`의 `-Shared`는 칸만 적는 채로 두고(받는 규칙 그대로), 결정 7119를 "하지 않음 — <까닭 수치>"로.

### C4 — D4 조각 다시 나누기(결정 7121)

| 자리 | 고침 |
|---|---|
| `tests/impact.psd1` 79~88행 | `TestChunks` A~D를 작업 0 `q02g-times.csv`의 파일별 합으로 다시(긴 파일부터 가장 가벼운 조각에, 각 조각 평균 ±15%). 79행 주석에 "Q02g 작업 0의 합으로 고름, 새 파일은 가장 가벼운 조각에". 기준을 넘으면 `StatsChunks = @{ S1 = @(…); S2 = @(…) }` |
| `check.ps1`의 표 검사(`TestChunks`를 Grep) | `StatsChunks`가 있으면 그 합집합이 `StatsFiles`와 같고 겹침 0 — 아니면 종료 2 |
| `check.ps1` 961~970행 작업 목록 | 통계 조각을 먼저(`StatsChunks`가 있으면 S1 · S2 각 하나, `-Only`로; 없으면 지금 `stats` 하나) 그다음 fast 조각. 라벨 `S1-stats` · `S2-stats` |
| `check.ps1` 735행 | `$DefaultTestJobs` — 작업 0 ③이 허락하면 5 |

- 확인: ① 표 검사 — 작업 트리에서 `StatsChunks`의 한 줄기를 잠시 지우고 `check.ps1 -DryRun` → `CHECK: FAIL (table check)` 종료 2, 되돌림(`TestChunks`에서 줄기를 빼는 것은 Q02f V3ⓒ에서 이미 봄). ② 본 확인은 V-끝.

### C5 — D5 봇을 나란히 · `-Bots all` 펼침(결정 7122)

| 자리 | 고침 |
|---|---|
| `tests/run_duel_stats.ps1` param 41행~ · 132행 | `-LogFile <f>`(빈 글 = 명령 글자 그대로) → `--log-file "<f>"`(`run_tests.ps1` 67행 꼴) |
| `tests/verify.ps1` 438행 | `-GodotLogFile`을 `ui`와 함께 스크립트가 `run_duel_stats.ps1`인 걸음에도 넘김 |
| `tests/verify.ps1` param · 걸음 고리 앞 | `-ListBots`: `-Stats`가 더하는 봇 걸음 이름을 한 줄에 하나 찍고 종료 0(Godot 0) |
| `check.ps1` 560 · 602~603행 | `-Bots all`이고 `-Budget` > 0이면 `verify.ps1 -ListBots`의 이름마다 `bot.<name>` 단위(고름 줄에 `bots: all -> <n> units`). `-Budget 0`이면 `bots.all` 그대로 |
| `check.ps1` 1151~1172행 | 뒤 줄 조건을 "UI 묶음 + 봇 묶음 ≥ 2"로 넓혀 봇 묶음(`main-bot-<n>`)도 뒤 줄에. 항목마다 제 몫(UI `$UiJobMB` · 봇 `$BotJobMB`)을 들고 `Get-JobReserveMB`는 항목의 몫으로 |
| `Start-UiJob` 1094~1113행 | 묶음에 `Bots`가 있으면 `-Only <봇>`(UI 인자 없이), 로그 `-GodotLogFile` 그대로 |
| 1173~1196행 앞 고리 | 뒤 줄에 넣은 봇 묶음은 건너뜀 |
| 1226~1242행 기다림 뒤 | 봇 묶음은 `Read-VerifyJob` → `Save-StepUnit "bot.<n>" … $botKeep`(앞 고리와 같은 인자 — 기록 같음). 봇이 뒤에서 돌았으면 `bots wall: <s>s, jobs <n>` 한 줄 |

- 확인: ① `check.ps1 -Turn q02g -Base HEAD -Head HEAD -Bots r08dshove,r08ddive,r08dnatural,r08dlegwise -UiJobs 1 -Budget 450`(뒤 줄 끔 = 차례로, 이 트리의 기록을 만든다) → `CHECK: OK`. ② 같은 명령에서 `-UiJobs 1`을 빼고 `-NoCache` → `CHECK: OK`, 봇 넷 `(vs prev: same)`, `bots wall:` 줄이 ①의 봇 초 합보다 짧다. ③ `check.ps1 -DryRun -Base HEAD -Head HEAD -Bots all -Budget 450` → `bots: all -> <n> units`, n = `verify.ps1 -ListBots`의 줄 수. `-Budget 0`으로 → `bots.all` 하나.

### C6 — 문서(코드 0줄)

| 파일 | 고침 |
|---|---|
| `docs/rules/workflow.md` "확인의 고르기"(31행 뒤) | 한 항목 "**함께 · 바로 치움 · 나란히**(계획 Q02g, 결정 7117~7123)": 세션 사용자 폴더 · `-Shared` 둘까지 · 기계 상한 · 죽은 표 · 조각 · 봇 뒤 줄 · `-Bots all` 펼침, 요약 줄 `turn: shared with` · `cap waits` · `bots wall`. 29행의 `-Full` 수치를 V-끝 값으로. 한 줄 더: "확인이 만든 `user://` 파일은 이제 `C:\godot\.bravi-userdata\<작업 나무>` 아래(플레이어 저장 · 설정 폴더가 아님)" |
| 같은 파일 "테스트의 차례" 50행 | 함께 도는 것은 `check.ps1`의 머리 없는 부름뿐(칸 없는 부름 · verifier · playtester · 창은 혼자), 표의 주인 칸과 죽은 표 · `kept` 10분 |
| 같은 파일 54행 | `check.ps1`은 제 나무의 `wait_turn.ps1`을 쓴다 |
| `docs/BACKLOG.md` | Q02-3 · Q02-4 줄을 `~~ ~~ **닫음(Q02g, 결정 …)**`, Q02-2 끝에 "Q02g도 뺌 — 시간을 늘림", 새 **Q02-6 [찍기를 테스트와 겹치기]**(한 세션 안, D3 뒤 기록으로 정함, 어림 150초). D3가 "하지 않음"이면 그 까닭으로 **Q02-7** |
| `docs/DECISIONS.md` | 7117~7123 한 줄씩(하지 않은 것은 "하지 않음"과 수치) |
| `docs/reports/Q02g-check-two-turns.md` | 10장 꼴 다섯 절, 작업 0의 수치 표 · V-끝 |
| `docs/PROGRESS.md` 끝 · `docs/HANDOFF.md` 도구 갈래 문단 | 끝난 경위 · "다음은 효과 재기(새 세션 기록의 `turn: waited` 합 · `shared with` 수)" |

`CLAUDE.md`는 고치지 않는다(11장 요약 "check.ps1은 차례를 스스로 받고 놓는다"가 그대로 맞다).

### V-끝 — 한 부름 전체

앞에 환경 확인(⓪-0 — 원래 값이어야 한다, 아니면 되돌리고 시작). `check.ps1 -Turn q02g -Full -NoCache -Budget 450`(마지막 코드 트리, 진짜 줄) → `CHECK: OK`(부름 2번 안 — `PARTIAL`이면 같은 명령에서 `-NoCache`만 빼고), 테스트 · 걸음 · 상대 · 패턴 · UI 모두 `(vs …: same)`, `tests wall` ≤ 150초(못 닿으면 수치로 보고), 혼자 돌았으면 `cap waits` 없음. 이 트리가 다음의 믿는 바탕이다.

### 정리

C3 확인의 둘째 나무 `checkout`과 C5 · V-끝 사이에 둘째 나무는 쓰지 않는다. ⓪-1의 나무 `C:\godot\bravi-q02b`는 C3의 확인까지 쓰고 마지막에 `git -C C:\godot\bravi-q02 worktree remove --force C:\godot\bravi-q02b`로 지운다. **②와 ⑤는 진짜 차례를 혼자 쥔 채 20~30분 돈다** — 시작 전 `wait_turn.ps1 -Status`를 한 번 보고 줄이 짧을 때 건다(위험 R3).

## 차례와 어림

작업 0(⓪ 5분, ⓪-1b가 바탕을 만들면 +6분 · ②+⑤ 20~30분, 차례 혼자) → C0은 작업 0 앞 → C1 · C2(각 확인 2~3분) → C3(함께 돌기 10~15분, 차례 혼자) → C4 → C5(봇 확인 5~10분) → V-끝(6~10분) → C6. 작업 0 ③이 D3 "하지 않음"이면 C3 확인의 함께 돌기를 건너뛰고 나머지는 그대로 — D2 · D4 · D5는 D3와 따로 값이 있다. 계획 하나로 끝내되 컨텍스트가 200k를 넘으면 C3 커밋 뒤에서 끊는다(CLAUDE.md 11장).

## 위험

| ID | 위험 | 대응 |
|---|---|---|
| R1 | `XDG_DATA_HOME` · `APPDATA` 모두 Godot의 `user://`를 못 옮김 | ⓪-2가 먼저 본다(지운 폴더에 새로 생기는지 — 메인 셸이 아닌 자식 안에서만 정함). 못 옮기면 D3 "하지 않음"(사용자 폴더 없이 함께 돌면 테스트가 서로의 저장을 덮는다). `APPDATA` 길이면 `check.ps1`의 모든 아이(git · powershell)도 바뀐 `APPDATA`를 물려받는다 — ⓪-2의 `APPDATA` 부름이 `CHECK: OK`이면 받아들인다 |
| R2 | 새 사용자 폴더가 비어서, 남은 파일에 기대던 테스트 · 찍기가 달라짐 | ⓪-2 · ② · C1의 `-NoCache` 견줌이 잡는다. 달라지면 그 테스트 이름을 보고하고 D1을 멈춤(BACKLOG로) |
| R3 | 작업 0 ② · ⑤와 C3의 함께 돌기가 진짜 차례를 20~30분 쥐어 다른 세션을 막음 | `-Status`로 줄이 짧을 때 건다. 끝나면(실패해도) `-Release` |
| R4 | 두 세션이 같은 트리 해시(같은 커밋의 두 나무)로 같은 캐시 폴더에 씀 | 기록 내용은 같다. C1의 원자 쓰기로 반쯤 쓴 파일은 읽지 않는다 |
| R5 | CPU가 넘쳐(상한 6 + 두 세션의 앞 걸음 2) 시간에 민감한 테스트가 흔들림 | ② · C3 ②의 `diff` 0 · `n/a` 0이 기준(견줌이 없으면 통과로 치지 않음 — ⓪-1b). 흔들리면 `$GodotCap`을 5로(C3 ②는 probe `-GodotCap 5`로 한 번 다시), 그래도면 D3 "하지 않음"(C3 ② 실패 길) |
| R6 | D3b로 자리만 쥔 표가 맨 앞에서 주인이 돌아오기 전까지 뒤를 막음 | 지금도 같다. 10분(`-KeptMin`) 뒤 치움 — 메인이 늦게 돌아오면 줄 끝으로 다시 선다 |
| R7 | 다른 세션들은 제 가지가 공용을 받기 전까지 옛 `check.ps1`(칸 없음 = 혼자)이라 이득이 늦게 온다 | 안전 쪽(옛 부름은 지금보다 더 겹치지 않는다). 공용에 합치는 것은 Q02f처럼 메인 |
| R8 | `Get-MachineGodot`의 CIM이 일을 띄울 때마다 돌아 고리가 느려짐 | 띄우기 직전에만(지금 `Get-FreeMB` · `Get-JobReserveMB`를 부르는 자리) 한 번. 표본 주기는 그대로 |

## 사용자 결정 필요

없음. (Q02-5 차례의 우선순위는 그대로 사용자 몫 — 이 계획은 선착순을 바꾸지 않는다.)
