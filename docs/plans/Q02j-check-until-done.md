# 계획 Q02j — 덜 돈 FAIL을 가리고, check를 한 번 걸면 끝까지 (v2.1)

- v2 고침(tech 1회차 REVISE, 셋 다 받음): **T1** 기록 없는 실패(UI 묶음 실패 · FILE 줄 전에 죽은 테스트 Godot) → D3에 "기록 없는 실패" 항목(시작한 id 모음 + 요약 앞 FAIL 기록, 환경이 있을 때만), 멈춤 표 아래 까닭 글, C1 #4a · #4b, V3 ③. **T2** 백그라운드 부름의 생존 · 깨어남 → 작업 C0(탐침) · "근거 — 탐침 C0" 표 · D5 끝에 C0가 실패하면 바꿀 꼴. **T3** V5의 거짓 불일치 → V0이 OK 뒤 같은 명령을 한 번 더 돌린 `godot runs 0` 출력을 `v0-full.txt`로. 덧(비차단): 환경을 finally에서 되돌림(D2) · "앞 바퀴 N"의 뜻(멈춤 표) · CLAUDE.md 11장과의 어긋남은 보고서 4번(D5 · C3) · `failed in an earlier round`의 까닭을 찾는 폴더(C3 workflow.md).
- v2.1 고침(tech 2회차 신규 차단 **T4**, 사용자 2026-12-23 "ㄱㄱ" — 셋째 검토 없이): 기록 없는 실패의 블록 자리를 `Get-Rec` 정의 뒤로(D3 ② · C1 #4b).

- 갈래: 도구(Q02 덧계획) · 개발 단계 표 밖의 확인 도구 · 작업 나무 `C:\godot\bravi-q02`(가지 `tools-Q02j`, 공용 main 7a712c1b에서 팜) — 모든 경로는 이 나무 안, `C:\godot\bravi`의 파일은 고치지 않는다. 게임 코드(`scripts/` · `scenes/` · `data/`) 0줄, 판정 0줄, 테스트 단언 0줄. 고치는 코드는 `tests/check.ps1` 하나 + 새 시험 `tests/check_untildone_check.ps1` + 표 `tests/impact.psd1` 한 줄. `.ps1`은 ASCII만.
- 근거: 사용자 2026-12-23 "verifier을 길게 쓰는 경우가 계속 많아지고 있어 … 문제점 … 우선도 순" → 승인 범위 넷("ㄱㄱ" — 확인 항목은 하나도 줄이지 않는다). 실측(2026-12-23 verifier 15회 · 합 168분 · 중앙값 8.3분, 하위 에이전트의 PowerShell은 timeout 600000이어도 180초에 백그라운드로 넘어감 23번, R13j의 check 4건 모두 `no trusted base within 50 commits`). 결정 7130~7133(Q02i) · 7129(전경 한도 510) · 7118 · 7127(차례표의 주인).
- 결정 번호: 7135~7140(7134는 스토리 가지가 씀 — Grep으로 확인, 7135~7199는 어디에도 없음).
- 검토: tech만(도구 · 문서만, 판정 · 규칙 · 글 0).

## 근거 — 코드에서 본 것 (check.ps1, 7a712c1b)

| 본 것 | 뜻 |
|---|---|
| 717~723행: 캐시에서 읽는 기록은 `STATUS OK`만(`if ($rec -and $rec.Ok)`). FAIL 기록은 써 두지만(694행) 다음 부름은 그 단위를 **다시 돌린다** | 덜 돈 FAIL을 같은 명령으로 되풀이하면 실패한 단위가 바퀴마다 다시 돈다 — 실패 묶음이 예산을 다 먹으면 남은 수가 줄지 않는다(끝없는 되풀이의 씨) |
| 1628~1634행: `budgetSkipped`가 있어도 `anyFail`이면 `Finish 1 'FAIL'` — 마지막 줄에 남은 수가 없다(`budget:` 줄에만) | 부르는 쪽이 "덜 돈 FAIL"과 "다 돈 FAIL"을 마지막 줄로 못 가른다 |
| 이어 갈 뜻이 없는 FAIL: `FAIL (godot)` 896 · `FAIL (import)` 961 · `FAIL (load)` 983 · `FAIL (no turn)` 934(종료 3) · 표 · 인자 오류(종료 2, 72 · 281 · 394~657행) | 이 글자와 종료 코드는 그대로 둔다 |
| 종료 코드 · `CHECK:` 줄을 읽는 스크립트: **없음**(Grep `check.ps1` · `CHECK:` — `*.ps1 *.psd1 *.gd *.cmd *.bat`). 읽는 문서: `check.ps1` 머리 26~27행, `docs/rules/workflow.md` 24 · 31행, `.claude/agents/verifier.md` 26~32 · 38행 | 종료 코드 1을 그대로 두면 깨지는 곳이 없다 |
| 920~934행: 차례는 부름마다 받고(`-Shared`, 주인 PID = 그 부름) 1531행 `finally`에서 놓는다. 못 받으면 `-Budget`일 때 510 − 지난 초 − 200초까지 기다리고 표를 쥔 채(`kept=1`, 10분 시한 — `wait_turn.ps1` 178 · 223행) `PARTIAL` | 자식 프로세스로 check를 되부르면 **바퀴마다 놓고 다시 서는 것이 저절로** 된다 — `wait_turn.ps1`은 안 고친다 |
| 1618행: 믿는 표시는 그 부름에 건너뛴 단위가 0이고 FAIL 0이며 `$sel.Full`(바탕 없음 → FULL도 `$fullAll` = 참, 425 · 522행)일 때 **열쇠 폴더**에만 쓴다 | 더러운 트리의 FULL OK는 그 열쇠만 믿는다 — 그 내용 그대로 커밋해야 바탕이 된다. 예산으로 나뉜 `-Full`은 마지막 바퀴에서만 표시가 선다 |
| 383~390행: 조상 50개 가운데 열쇠(`Get-CacheKey`, 커밋마다 `ls-tree -r`)는 **가까운 10개만** 본다. 옛 꼴의 생 트리 폴더 표시는 50개 다 본다 | 열쇠 표시만 있는 믿는 커밋은 문서 커밋 10번이면 손이 닿지 않는다 — 요약은 "within 50"이라 적는다 |
| `BRAVI_CHECK_CACHE`(56행) · `BRAVI_TURN_QUEUE` · `BRAVI_TURN_FAKE_PROCS`(turn_queue_check.ps1) | Godot 없는 시험이 남의 캐시 · 차례표를 건드리지 않게 할 자리가 이미 있다 |
| 1240~1260행 `Save-UiGroup`: 성공한 샷만 `Write-Record`(1252행). 묶음이 실패하면(1256~1259행) · 줄이 없는 샷(1255행)은 `anyFail` · `failLines`만 남고 기록이 없다. 1102~1110행: 테스트 Godot가 FILE 줄 전에 죽으면 그 줄기는 `fileRows`에 없어 기록이 없다 | 돌았는데 기록이 없는 단위는 OK 기록도 FAIL 기록도 없어 바퀴마다 다시 돈다(T1) |
| 849~862행 `Test-BudgetStop`: 단위가 시작하는 문은 이것 하나(1172 · 1316 · 1376 · 1383 · 1444 · 1468 · 1479행), 거짓을 돌려주면 시작. 896 · 929 · 961 · 983행의 `Finish`는 요약(1535행~) 전에 끝낸다. 1528~1532행 `finally`는 예외로 끝날 때 남은 Godot를 죽이고 요약에 닿지 않는다 | "돌았다" = 이 문을 지났고 `budgetSkipped`에 없음. load · import · godot 실패 · 차례 못 받음 · 셸이 꺼짐은 요약 앞 블록에 닿지 않으니 거짓 FAIL을 쓸 수 없다 |

## 근거 — 탐침 C0 (메인이 채움, T2)

| 전제 | 결과 |
|---|---|
| (a) 하위 에이전트의 PowerShell 부름(timeout 600000)이 180초에 백그라운드로 넘어간 뒤 600초를 넘겨 720초까지 산다 — 출력 파일에 `probe done` | 참 — 2026-12-23 20:15:22 시작 → 20:27:22 `probe done`(720초), 180초에 백그라운드로 넘어감, 상태 completed(exit 0) |
| (b) 하위 에이전트가 도구를 부르지 않고 답을 멈춘 뒤 완료 알림에 다시 깨어나 한 번 보고한다 | 참 — 도구를 부르지 않고 멈췄다가 완료 알림에 깨어나 한 번 보고(도구 2번) |

## 목표와 범위

1. **D1 덜 돈 FAIL** — 남은 단위가 있는 FAIL의 마지막 줄이 `CHECK: FAIL (left N) [..]`(종료 1 그대로).
2. **D2 `-UntilDone`** — 한 번 부르면 남은 단위 0(또는 이어 갈 뜻이 없는 끝)까지 스스로 이어 돌고, 마지막에 요약 한 번.
3. **D3 끝없는 되풀이 막기** — 한 `-UntilDone` 안에서는 그 부름이 쓴 FAIL 기록도 다시 쓴다 · 나아가지 못한 바퀴 · 차례 기다림 · 트리 바뀜의 상한.
4. **D4 믿는 바탕** — 믿는 표시를 생 트리 폴더에도 쓰고(50개 다 닿게), 바탕을 세우는 절차를 규칙 문서에.
5. **D5 지시문 하나로** — verifier에게 check를 맡기는 꼴을 `-UntilDone -Budget 450` 한 번으로, `verifier.md` · `workflow.md`를 맞춘다.
6. **안 넘긴 부름은 지금과 같다** — `-UntilDone`을 안 넘긴 부름은 D1의 한 줄(덜 돈 FAIL일 때만)과 D4의 표시 파일 하나 말고는 출력 · 종료 코드 · 캐시가 같다.

범위 밖(BACKLOG에 한 줄씩 — 작업 C3): 세션끼리의 차례 다툼 줄이기(이 계획의 효과를 잰 뒤), 동시에 띄우는 수 늘리기(메모리 16GB · 논리 코어 6). `wait_turn.ps1` · 메인이 전경으로 직접 돌리는 꼴(`-Budget 450`, 600초 안) · `CLAUDE.md` · Fable 세션 규칙(다른 가지의 `workflow.md` 113행)은 안 고친다.

## 설계 결정

- **D1 마지막 줄**(결정 7135): 1633행을 `if ($anyFail) { if ($budgetSkipped.Count -gt 0) { Finish 1 "FAIL (left $($budgetSkipped.Count))" } else { Finish 1 'FAIL' } }`. 종료 코드는 1 그대로 — 읽는 스크립트가 없고 문서의 "FAIL(1)"이 그대로 참이다(새 코드 5를 두면 문서 셋 · 다른 가지의 옛 판과 어긋남). 이어 갈 뜻이 없는 FAIL은 글자가 `FAIL (godot|import|load|no turn|table…|-…)`라 괄호 안이 `left `로 시작하지 않는다. 되돌리기 쉬움(한 줄).
- **D2 꼴 = 바깥 고리**(결정 7136): 안쪽 고리는 1600줄 스크립트의 전역 상태(`$newRec` · `$budgetSkipped` · 풀 목록 · `$started`)를 바퀴마다 새로 해야 해 위험이 크다. 바깥 고리는 check.ps1이 **자기 자신을 자식 프로세스로** 되부르고 자식의 요약만 읽는다 — 자식은 지금의 check.ps1 그대로라 차례 받기 · 놓기 · 예산 · 600초 한도가 바퀴마다 지금처럼 돈다(바퀴 사이에 표가 없으니 다른 세션이 먼저 선다).
  - 새 인자 `[switch]$UntilDone`. 자리는 52행(`OutputEncoding`) 바로 뒤, 표 읽기(72행) 앞 — 아무 일도 하기 전에 갈라진다.
  - `-UntilDone -DryRun` → `-UntilDone`을 무시하고 지금의 한 부름 그대로(Godot 0이라 되풀이할 것이 없다). `-UntilDone -NoCache` · `-UntilDone -Shots <폴더>` → `CHECK: FAIL (-UntilDone with -NoCache|-Shots) exit 2`, 종료 2(둘 다 캐시를 안 읽어 바퀴마다 처음부터 돈다 — 끝나지 않는다).
  - `-Budget`을 안 줬거나 0이면 450(바퀴가 하나면 차례를 끝까지 쥐어 남을 굶긴다). 준 값은 그대로(시험의 `-Budget 1`).
  - 자식 인자: `$PSBoundParameters`에서 `UntilDone`을 빼고 그대로 — `[switch]`는 켜졌을 때 `-이름`, `[string[]]`(`Bots` · `Tests` · `Ui` · `Steps`)는 `-이름 (값 -join ',')`(check.ps1은 `Split-List`로 쉼표를 가른다, 61행), 빈 글은 넘기지 않음, 나머지는 `-이름 "값"`. `-Budget`은 위 값, `-LogDir`은 `<바깥 LogDir>\r<k>`(바깥 LogDir은 준 값, 없으면 752행과 같은 꼴 `%TEMP%\bravi-check\<시각>-<바깥 PID>`).
  - 부름: `$out = @(& powershell -NoProfile -ExecutionPolicy Bypass -File $child @childArgs 2>&1); $code = $LASTEXITCODE`. `$child`는 `$PSCommandPath`, 단 시험용 환경 `BRAVI_CHECK_UNTIL_CHILD`가 있으면 그 경로(작업 C1b의 가짜 자식 — 이 환경은 `-UntilDone`일 때만 읽는다).
  - 자식들에게 환경 `BRAVI_CHECK_REUSE_SINCE` = 바깥 시작 시각(UTC ticks, 글자)을 물려준다(D3). 바깥은 들어올 때의 값(없었으면 없음)을 쥐고 고리 전체를 `try/finally`로 감싸 `finally`에서 되돌린다 — 같은 셸의 다음 부름(안 넘긴 부름)이 그 값을 물려받지 않게.
  - 바퀴마다 자식 출력에서 읽는 것: `^check: tree \S+ \((dirty|clean)\) key (\S+)`의 열쇠(10자 — 747행), 마지막 `^CHECK: (.+?)( \[[^\]]+\])?$`, `^budget: stopped .* left (\d+) units`의 N(없으면 0), `^turn: still waiting` 유무, `^cache: .*\(ran (\d+), reused (\d+)\)`.
  - 바퀴마다 바깥이 한 줄: `round <k>: <CHECK 글자> | left <N> | ran <r> reused <u> [<그 바퀴 경과>]`(차례 대기 바퀴는 `round <k>: turn still waiting [..]`). 시작에 `untildone: budget <b>s, logs <바깥 LogDir>` 한 줄.
  - 끝: 마지막 바퀴 자식의 출력에서 그 `CHECK:` 줄만 빼고 그대로 → `untildone: rounds <k>, turn waits <w> (<s>s), fail rounds <FAIL이 난 바퀴의 LogDir들, 없으면 ->` → `CHECK: <끝 글자> [<전체 경과>]`. 바깥 LogDir에 `summary.txt`로 같은 줄을 남긴다. 마지막 바퀴의 요약은 캐시 + 새 기록으로 지으니(1536행 `Get-Rec`) 앞 바퀴의 결과까지 다 담긴다.
- **D3 이어 가기와 멈춤**(결정 7137 · 7138):
  - **FAIL 기록 다시 쓰기**(7137): 718~723행 고리에서, 환경 `BRAVI_CHECK_REUSE_SINCE`가 있고 기록이 `STATUS FAIL`이며 그 파일의 `LastWriteTimeUtc.Ticks` ≥ 그 값이면 `$cached`에 넣는다(OK 기록은 지금처럼 언제나). 환경이 없으면(안 넘긴 부름) 한 글자도 다르지 않다. 그렇게 넣은 FAIL 기록은 요약에서 FAIL로 세어지고(1550 · 1568 · 1575 · 1586 · 1599 · 1608행은 `Get-Rec`의 `Ok`만 본다), 1612행 앞에서 `fail:` 줄에 더한다: 그런 id마다 `<id>: ` + 기록 줄 가운데 `FAIL|ERROR`를 담은 앞 두 줄(없으면 `failed in an earlier round`), `$failLines` 30줄 한도 그대로.
  - **기록 없는 실패**(7137, T1): 환경 `BRAVI_CHECK_REUSE_SINCE`가 있을 때만. ① `Test-BudgetStop`의 시작 가지(859~860행)에서 `$ids`를 새 모음 `$startedIds`(HashSet)에 더한다 — 일곱 부르는 자리 모두 이 문을 지난 뒤 곧바로 Godot를 띄우는지 구현자가 확인하고, 문과 띄움 사이에 `continue`로 빠지는 길이 있으면 그 자리에서 빼거나 띄우는 줄에서 더한다. ② 1537행(`Test-Pending`) 뒤 · 1538행(`$reused = $cached.Count`) 앞(`Get-Rec`의 정의 뒤 — T4. 요약 앞, 정상으로 끝까지 온 부름만 닿는 자리)에 블록 하나: `$startedIds` 가운데 `$budgetSkipped`에 없고 `Get-Rec`가 없는 id마다 `Write-Record $key <id> $false 0 @("FAIL no record: <까닭>")` · `$newRec[<id>]`에 같은 값 · `$anyFail = $true` · `failLines`에 `<id>: FAIL no record: <까닭>`. 까닭은 `failLines`에서 그 id의 갈래 머리(`ui:` · 테스트면 그 줄기 이름을 담은 줄)를 담은 첫 줄, 없으면 `ran but wrote no record (process ended before its lines)`. 시작하지 않은 단위(예산으로 건너뜀 · 표에 없음)와 요약 전에 `Finish`로 끝난 부름(load · import · godot · 차례)에는 쓰지 않는다 — 위 근거 표의 구조로 못 박힘. 환경이 없으면 `$startedIds`는 모이기만 하고 블록을 지나친다(출력 · 캐시 같음).
  - **멈춤 표**(7138) — 바깥이 바퀴 결과로 고른다:

    | 자식 결과 | 바깥 |
    |---|---|
    | 종료 0 | 끝 — `OK`(종료 0) |
    | 종료 4 + `turn: still waiting` | 차례 바퀴 — 곧바로 다음 바퀴(표가 자리를 쥐고 있다). 차례 대기 합이 `BRAVI_CHECK_UNTIL_WAIT_MIN`(기본 60분)을 넘으면 `PARTIAL (turn wait cap)`(종료 4, 표는 10분 뒤 저절로 풀림) |
    | 종료 4 + left N · 종료 1 + `FAIL (left N)` | 이어 감 — N이 앞 바퀴(차례 대기 바퀴는 건너뛴 직전의 N을 가진 바퀴)보다 작으면 나아감. 나아가지 못한 바퀴가 잇따라 2번(`BRAVI_CHECK_UNTIL_STALL`)이면 `FAIL (stalled, left N)`(종료 1 — 기록이 안 써지는 도구 고장이니 사람이 본다) |
    | 종료 1 그 밖(`FAIL` · `FAIL (import)` · `(load)` · `(godot)`) · 종료 2 · 3 · 그 밖의 코드 | 끝 — 그 글자 · 코드 그대로 |
    | 열쇠가 앞 바퀴와 다름 | 끝 — `PARTIAL (tree changed: <앞> -> <새>)`(종료 4) — 그 바퀴의 요약은 새 트리의 것이라 그대로 싣는다 |
    | 바퀴 40번(`BRAVI_CHECK_UNTIL_ROUNDS`) | 끝 — `FAIL (round cap, left N)`(종료 1) |

    마지막 바퀴가 `FAIL (left 0)` = 그냥 `FAIL`이면 끝 글자는 `FAIL`. 나아감이 늘 생기는 까닭: 바퀴의 첫 묶음은 언제나 돌고(810행), 돈 단위는 제 OK · FAIL 기록이 있거나 없으면 "기록 없는 실패"가 요약 앞에서 FAIL 기록을 쓰니 어느 쪽이든 다음 바퀴에 다시 쓰인다. 그러니 `stalled`는 기록 쓰기 자체가 안 되는 도구 고장(캐시 폴더에 못 씀 · 열쇠가 바퀴마다 달리 읽힘)일 때만 난다.
  - **셸이 꺼지면**: 끝난 단위는 단위마다 기록(694행)이라 그대로 남고, 같은 명령이 새 `-UntilDone`으로 이어 간다(새 시각이라 앞 부름의 FAIL 기록은 다시 돈다 — 안 넘긴 부름과 같은 뜻). 자식의 표는 주인 PID가 그 자식이라 자식이 죽으면 다음 부름이 치우고(7118), 자식이 살아남았으면 그 자식이 제 바퀴를 끝내고 놓는다 — 새 부름은 같은 작업 나무의 Godot가 도는 동안 함께 돌지 않는다(`wait_turn.ps1` 209행).
- **D4 믿는 바탕**(결정 7139): 1621행 뒤에 같은 표시를 `Join-Path $cacheRoot $tree`(생 트리 — 깨끗하면 HEAD의 트리) 폴더에도 쓴다. 383행 `Test-Trusted $rawTree`가 조상 50개 모두를 보니, 믿는 커밋은 그 뒤 문서 커밋이 10번 넘게 쌓여도 바탕으로 남는다(열쇠 10개 한도는 그대로 — 비용). 요약의 why 줄 귀띔은 **더하지 않는다**(안 넘긴 부름의 출력을 그대로 두는 쪽, 절차는 규칙 문서에). 절차는 작업 C3의 workflow.md 글. 되돌리기 쉬움(두 줄).
- **D5 verifier의 꼴**(결정 7140): verifier가 check를 맡을 때는 **`<작업 나무 절대 경로>\tests\check.ps1 -Turn <이름> -UntilDone -Budget 450` 한 번**(PowerShell timeout 600000). 180초에 백그라운드로 넘어가면 완료 알림까지 아무 도구도 부르지 않고 답을 멈춘다 → 알림 뒤 출력 파일을 한 번 읽어 한 번 보고. 꺼지면(알림이 꺼짐을 알리거나 출력에 마지막 `CHECK:` 줄이 없음) 같은 명령을 **한 번 더**(끝난 단위는 캐시), 또 꺼지면 출력 파일 경로 · 마지막 `round` 줄을 보고하고 끝. 그 나무의 check.ps1이 옛 판이라 `UntilDone` 매개변수를 못 찾으면 `-UntilDone`을 빼고 한 번 돌려 그 결과(PARTIAL이어도)를 보고. 메인은 check만 맡길 때 차례를 미리 받지 않는다(이름만 넘김 — 자식이 바퀴마다 받고 놓는다, 미리 받아도 해는 없으나 한 걸음이 는다). 메인이 직접 전경으로 돌리는 꼴은 그대로. `CLAUDE.md` 11장 "다른 Godot 확인 묶음(verifier …)은 메인이 먼저 `wait_turn.ps1`을 백그라운드로"와 이 줄이 어긋나지만 CLAUDE.md는 고치지 않고 보고서 4번에 사용자 결정으로 남긴다.
  - **C0가 실패하면**(T2 — C1 앞에서 이 줄로 D5를 고친 뒤 C1): (a)가 거짓(600초에 부름이 꺼짐)이면 바깥 고리에 벽시계 상한 `BRAVI_CHECK_UNTIL_WALL_SEC`(기본 0 = 없음)을 둔다 — 다음 바퀴를 띄우기 전 `지난 초 + 직전 바퀴의 초 > 상한`이면 끝 `PARTIAL (until wall, left N)`(종료 4). verifier의 꼴은 이 환경 540을 걸고 같은 명령을 PARTIAL이 아닐 때까지 되풀이(최대 8번, 부름마다 알림 하나), U14(상한 0 → 둘째 바퀴 전에 끝)를 C1b에 더한다. (b)가 거짓(알림에 깨어나지 않음)이면 verifier에게 check를 맡기지 않는다 — D5는 "메인이 `-UntilDone -Budget 450`을 백그라운드로 걸고 완료 알림 뒤 바깥 LogDir의 `summary.txt`만 읽는다"로 바뀌고, C3의 verifier.md 고침은 21행 한 줄("check는 맡지 않는다")로 줄고, V4는 메인의 그 꼴로 돈다. 둘 다 결정 7140 안에서 바뀌고, (b)의 꼴은 CLAUDE.md 11장 "전경으로"와 어긋나니 보고서 4번에 더한다.

## 작업 목록

### C0 — 탐침(메인, Godot 0, C1 앞)

메인이 verifier 하나에게 명령 하나만 맡긴다: `powershell -NoProfile -Command "Start-Sleep 720; 'probe done'"`, 출력은 스크래치패드의 `c0-probe.txt`(UTF-8), PowerShell timeout 600000, "180초에 백그라운드로 넘어가면 도구를 부르지 말고 답을 멈췄다가 완료 알림 뒤 파일을 한 번 읽어 보고". 완료 확인: "근거 — 탐침 C0" 표의 두 칸을 메인이 채운다 — (a) 파일에 `probe done`이 있고 부름에서 끝까지 720초 이상, (b) verifier의 보고가 알림 뒤 한 번. 하나라도 거짓이면 D5의 "C0가 실패하면"대로 계획을 고친 뒤 C1(같은 v2 안의 실행 중 변경 — 바뀐 줄을 보고서 3번에).

### C1 — `tests/check.ps1`(구현자)

| # | 자리 | 고침 | 완료 확인 |
|---|---|---|---|
| 1 | 머리 14~27행 | 인자 줄에 `-UntilDone`(D2 한 줄 설명 + 쓰는 꼴 `check.ps1 -Turn <name> -Full -UntilDone`), 27행 종료에 `1 fail ("FAIL (left N)" = units not run yet)` | ASCII만 |
| 2 | param | `[switch]$UntilDone` | — |
| 3 | 52행 뒤 | D2의 바깥 고리 전부(인자 검사 · 자식 인자 · 바퀴 · 멈춤 표 · 끝 요약 · `summary.txt`), 끝에 `exit <코드>` — 안 넘긴 부름은 이 블록을 지나치기만 한다 | C1b · V2 |
| 4 | 718~723행 | D3의 FAIL 기록 다시 쓰기(환경이 있을 때만) | V3 |
| 4a | 849~862행 `Test-BudgetStop` · 809행 곁 | `$startedIds` 모음과 시작 가지의 더하기(D3 기록 없는 실패 ①), 일곱 부르는 자리의 확인 결과를 구현 보고에 한 줄 | V3 ③ |
| 4b | 1537행(`Test-Pending`) 뒤 · 1538행(`$reused`) 앞 (T4) | D3 기록 없는 실패 ②의 블록(환경이 있을 때만) | V3 ③ · V2 · V5 |
| 5 | 1612행 앞 | 다시 쓴 FAIL 기록의 `fail:` 줄 | V3 |
| 6 | 1621행 뒤 | D4 생 트리 폴더의 믿는 표시 | V6 |
| 7 | 1633행 | D1 | V3 · C1b |

### C1b — 새 `tests/check_untildone_check.ps1`(구현자, Godot 0)

`turn_queue_check.ps1`의 꼴: 경우마다 스크래치 폴더, 줄 `untilq,<id>,PASS|FAIL,<까닭>`, 마지막 줄 `untilq: PASS n/n` · `untilq: FAIL k/n`. 가짜 자식 하나를 스크래치에 써 두고 `BRAVI_CHECK_UNTIL_CHILD`로 가리킨다 — 가짜는 받은 인자 · `BRAVI_CHECK_REUSE_SINCE` 유무를 파일에 적고, 경우 파일(`BRAVI_FAKE_ROUNDS` — 바퀴마다 `종료|줄;줄;…`)과 셈 파일로 그 바퀴의 줄을 찍고 그 코드로 끝난다. 끝나면 환경을 되돌리고 스크래치를 지운다.

| id | 바퀴(가짜의 마지막 줄 · 요점) | 기대 |
|---|---|---|
| U1 | PARTIAL left 10 → PARTIAL left 4 → OK | 종료 0, `round` 줄 3, `CHECK:` 줄은 맨 끝 하나, 끝 요약 = 3바퀴째 줄 |
| U2 | `FAIL (left 5)` → `FAIL` | 종료 1, 끝 `CHECK: FAIL`, `fail rounds`에 r1 · r2 |
| U3 | `FAIL (load)` | 1바퀴로 끝, 종료 1, `FAIL (load)` |
| U4 | still waiting ×2 → OK | 종료 0, `turn waits 2` |
| U5 | left 5 → 5 → 5 | 3바퀴째에서 `FAIL (stalled, left 5)`, 종료 1 |
| U6 | 2바퀴째 열쇠가 다름 | 2바퀴로 끝, `PARTIAL (tree changed: …)`, 종료 4 |
| U7 | 종료 2 · 종료 3(경우 둘) | 1바퀴로 끝, 그 글자 · 코드 그대로 |
| U8 | 인자 | 자식 인자에 `-UntilDone` 없음, `-Budget` 안 줌 → 450 · `-Budget 60` → 60, `-Tests a,b` → `a,b` 한 덩이, `-LogDir`에 빈칸 든 경로 → `<그 경로>\r1`, 자식이 `BRAVI_CHECK_REUSE_SINCE`를 봄 |
| U9 | `-UntilDone -NoCache` · `-UntilDone -Shots x` | 자식 0번, 종료 2 |
| U10 | `BRAVI_CHECK_UNTIL_WAIT_MIN=0` + still waiting | 1바퀴로 끝, `PARTIAL (turn wait cap)`, 종료 4 |
| U11 | `-UntilDone -DryRun`(진짜 check.ps1, `BRAVI_CHECK_CACHE` = 스크래치) | `round` 줄 없음, `CHECK: OK (dry run)` |
| U12 | `-DryRun`만 + `BRAVI_CHECK_UNTIL_CHILD` 켬 | 가짜가 불리지 않음(지금 출력) |

### C1c — `tests/impact.psd1` 10 · 16행

`'tests/check_untildone_check.ps1'`을 `Ignore`와 `CacheKeyDrop`에(차례표 시험과 같은 자리). 완료 확인: `check.ps1 -DryRun -PathsFile <그 경로 한 줄>`이 표 오류 없이 단위 0.

### C2 — 확인(메인 — 아래 "확인")

### C3 — 문서(메인 또는 구현자)

| 파일 | 고침 |
|---|---|
| `docs/rules/workflow.md` 24행 | 종료 목록에 "`FAIL (left N)`(1 — 덜 돈 FAIL, 같은 명령을 다시 하면 실패한 단위도 다시 돈다)" |
| `docs/rules/workflow.md` 29행 뒤 | 새 항목 **믿는 바탕 세우기**(결정 7139): 요약 첫 줄이 `base none -> FULL` · why가 `no trusted base within 50 commits`이면(새 컴퓨터 · 새 가지 · 이 컴퓨터로 받은 뒤 — 표시는 컴퓨터 하나의 `C:\godot\.bravi-verify-cache` · Godot 판마다다) ① 고치기 전 깨끗한 트리(`git status --porcelain`이 빔)에서 `-Full`을 OK까지 한 번(verifier면 D5의 꼴, 메인이면 `-Full -Budget 450`을 PARTIAL이 안 날 때까지) — 그 커밋이 바탕이 된다. ② 이미 고친 뒤면 감추기(stash)로 되돌리지 않고, 다음 커밋 직후 깨끗한 트리에서 ①. ③ 더러운 트리의 FULL OK는 그 내용 그대로 커밋할 때만 바탕이 된다(R13j가 매번 FULL이던 까닭 — 실측 넷 모두). ④ 문서만 고친 커밋은 열쇠가 같아 바탕을 잇고, Q02j부터 믿는 커밋은 조상 50개 안이면 닿는다 |
| `docs/rules/workflow.md` 33행 뒤 | 새 항목 **끝까지 한 번에(`-UntilDone`, 계획 Q02j, 결정 7135~7138 · 7140)**: D2 · D3을 두세 줄 + D5의 verifier 꼴 전문(C0 결과로 고친 꼴) + "메인은 check만 맡길 때 차례를 미리 받지 않는다" + "`fail:`에 `failed in an earlier round`만 남으면 까닭은 `untildone:` 줄의 `fail rounds` 폴더(`<바깥 LogDir>\r<k>`)의 그 바퀴 요약 · 로그에 있다" 한 줄. 105~113행 절(다른 가지의 Fable 줄 자리)은 건드리지 않는다 — 그 줄은 "check를 verifier에게 넘긴다"이고 이 항목이 넘기는 꼴이라 합쳐도 부딪히지 않는다 |
| `.claude/agents/verifier.md` 21행 | 첫 줄을 "check.ps1 밖의 명령(`verify.ps1` · `run_*.ps1`)은 한 호출 3분 안에"로 좁히고, check는 1번의 꼴을 따른다고 한 줄 |
| `.claude/agents/verifier.md` 26~32행 | 기본 명령을 D5의 꼴로(절대 경로 · `-Turn` · `-UntilDone -Budget 450` · timeout 600000), "PARTIAL이면 같은 명령을 다시"를 지우고 D5의 기다림 · 꺼짐 · 옛 판 줄로 |
| `.claude/agents/verifier.md` 38행 | "`VERIFY: OK`(check는 `CHECK: OK`)가 아니면 … 실패 걸음의 로그는 `logs:` 폴더와 `untildone:` 줄의 `fail rounds` 폴더에서" |
| `docs/DECISIONS.md` 끝 | 7135~7140 한 줄씩(7140에 실측 수치 — verifier 15회 · 168분 · 180초 넘김 23번) |
| `docs/BACKLOG.md` Q02 줄 곁 | Q02j-1 세션끼리 차례 다툼 줄이기(Q02j의 효과를 잰 뒤 — 대기 합 · 바퀴 수), Q02j-2 동시에 띄우는 수 늘리기(16GB · 코어 6, Q02i 7133의 나눠 먹기를 봄) |
| `docs/PROGRESS.md` 끝 · 보고서 `docs/reports/Q02j-check-until-done.md` · `docs/HANDOFF.md` 도구 갈래 문단 | 보통대로. 보고서 4번에 "CLAUDE.md 11장의 verifier 차례 줄과 D5의 어긋남 — 11장을 고칠지"(C0의 (b)가 거짓이면 "전경으로"와의 어긋남도), 2번에 C0의 두 결과 |

## 확인

시험 이름은 `q02j`, 출력은 스크래치패드의 UTF-8 파일, 견줌은 기계로. `-Budget`을 짧게 · 실패를 흉내 내는 것은 V1 · V3, 진짜 끝까지는 V4.

- **V0(고치기 전, 깨끗한 트리)**: `check.ps1 -DryRun -Base HEAD -Head HEAD -Tests <작은 줄기 하나>` → `v0-dry.txt`, `check.ps1 -Turn q02j -Full -Budget 450`을 OK까지, 그 뒤 같은 명령을 **한 번 더** 돌려 `cache: hit … godot runs 0` 꼴의 출력을 `v0-full.txt`로(T3 — OK를 낸 부름은 Godot가 돌아 `userdata:` · `tests wall:` · `pool:` · `cache: <dir> (ran ..)` 줄이 있어 V5와 꼴이 다르다, 893 · 906 · 1559~1562 · 1615행).
- **V1(Godot 0)**: `tests\check_untildone_check.ps1` → `untilq: PASS 13/13`(U7은 둘), `tests\turn_queue_check.ps1` → 지금의 PASS 수 그대로.
- **V2(안 넘긴 DryRun이 같다)**: V0의 DryRun 명령을 다시 → `v0-dry.txt`와 줄마다 같음. 가리는 것은 `check:` 줄의 `tree … key …` 토막, `cache: would reuse a/b`의 a, `[경과]`뿐.
- **V3(실패 흉내 + 짧은 예산 — 진짜 Godot, 남의 캐시 안 건드림)**: 환경 `BRAVI_CHECK_CACHE=<스크래치>\cache` · `BRAVI_CHECK_OVERLAP=0`. 서로 다른 조각(A · B)의 작은 테스트 파일 둘을 고르고(`impact.psd1` `TestChunks`), 그 가운데 하나에 늘 거짓인 단언 한 줄을 **잠깐** 넣는다.
  1. `check.ps1 -Turn q02j -Base HEAD -Head HEAD -Tests <a>,<b> -TestJobs 1 -Budget 1` → 마지막 줄 `CHECK: FAIL (left 1)` 또는 `CHECK: PARTIAL`(어느 조각이 먼저 도느냐), 종료 1 · 4. 같은 명령을 한 번 더 → 실패한 파일이 앞에서 돌았으면 다시 돈다(`ran 1/1`) — 안 넘긴 부름의 지금 뜻.
  2. 같은 명령 + `-UntilDone` → 바퀴 2 안팎, 실패한 파일은 실패한 다음 바퀴부터 `ran 0/1`인데 FAIL로 세어짐, 끝 `fail:`에 넣은 단언 줄, `CHECK: FAIL`, 종료 1.
  3. **기록 없는 실패(T1)**: 단언을 지우고 다른 파일(b)의 테스트 몸 맨 앞에 `OS.crash("q02j")` 한 줄을 잠깐(FILE 줄 전에 Godot가 죽는다). ⓐ 환경 없이 `-Tests <a>,<b> -TestJobs 1 -Budget 450` → `CHECK: FAIL`, 스크래치 캐시의 그 열쇠 폴더에 b의 기록 파일이 **없음**(지금과 같음). ⓑ 환경 `BRAVI_CHECK_REUSE_SINCE=<지금 UTC ticks>`를 손으로 걸고 `-Budget 1`로 한 번 → 돈 쪽이 b면 b의 기록이 `STATUS FAIL` + `FAIL no record:` 줄, 건너뛴 a는 기록 파일 없음(거짓 FAIL 없음) · 돈 쪽이 a면 a는 `STATUS OK`, 건너뛴 b는 기록 파일 없음. 환경을 지운다. ⓒ 스크래치 캐시를 지우고 1의 명령 + `-UntilDone` → b가 돈 다음 바퀴에 b가 `ran 0`인데 FAIL로 세어짐, `stalled`가 아님, 끝 `fail:`에 `no record`, `CHECK: FAIL`, 종료 1.
  4. `OS.crash` 줄을 지우고(`git status`에 테스트 파일이 없음) 2를 다시 → `CHECK: OK`, 종료 0. 스크래치 캐시를 지운다.
- **V4(진짜 끝까지 · verifier의 새 꼴)**: C1 · C1b · C1c를 마친 트리에서 메인이 verifier를 한 번 부른다 — 이 세션의 verifier 정의는 `C:\godot\bravi`의 옛 것이므로 D5의 꼴을 지시문에 그대로 적는다(명령 `C:\godot\bravi-q02\tests\check.ps1 -Turn q02j -Full -UntilDone -Budget 450`). 메인은 차례를 미리 받지 않는다. 기대: verifier 보고 한 번 · 그 사이 "기다리는 중" 답 없음, `round` 줄 1개 이상, `CHECK: OK`, 차례표에 `q02j` 표가 남지 않음(`wait_turn.ps1 -Status`).
- **V5(안 넘긴 진짜 부름이 같다)**: 같은 트리에서 메인이 전경으로 `check.ps1 -Turn q02j -Full -Budget 450` → `godot runs 0`, `v0-full.txt`와 줄 수 · 줄 머리(`tests A fast:` · 걸음 이름 · `ui:` · `cache:` 등)가 같고 상태 글자(`ALL PASS` · `OK`)가 같음. 가리는 것은 해시 · 열쇠 · 바탕 토막, `[초]` · `[경과]`, `logs:` 경로, `(vs …)` 꼬리.
- **V6(믿는 바탕)**: 메인이 C1을 커밋한 뒤 깨끗한 트리에서 `check.ps1 -DryRun` → `base <그 커밋> (trusted)`(V4가 그 트리에서 OK였으니), `C:\godot\.bravi-verify-cache\<HEAD^{tree}>\trusted-*.txt`가 있음. 커밋 직전 트리와 커밋 트리가 다르면(문서만 다르면 열쇠는 같다) 커밋 트리에서 V4의 꼴을 한 번 더.
- 끝으로 계획 번호가 바뀌는 커밋 앞 `-Full`은 V4 · V6이 맡는다.

**완료 기준**: C0 두 칸 채움(실패면 D5를 고친 뒤) · V1 전부 PASS · V2 같음 · V3 ①~④ 기대대로 · V4 OK에 보고 한 번 · V5 같음 · V6 trusted · `.ps1` ASCII · C3 문서.

## 위험

- **R1 자식 인자의 따옴표**(PS 5.1 `-File`): 빈칸 든 경로 · 쉼표 목록 · 빈 글. → U8이 잡는다. 빈 글은 넘기지 않는다.
- **R2 옛 판 check.ps1과 새 verifier.md**: verifier 정의는 세션 폴더 `C:\godot\bravi`의 것이 실리니 공용에 들면 모든 세션이 새 꼴을 쓰는데, 일하는 가지의 check.ps1은 받을 때까지 옛 판이다 → D5의 "매개변수를 못 찾으면 빼고 한 번" 줄. 그 사이 verifier의 check는 지금과 같은 한 바퀴다.
- **R3 다시 쓴 FAIL이 흔들리는 실패를 덮음**: 한 `-UntilDone` 안에서만, 같은 트리에서만. 다음 부름은 다시 돈다. 기록 없는 실패(한 번 죽은 Godot)도 같다 — `fail:`의 `FAIL no record:` 줄로 사람이 가른다.
- **R4 같은 열쇠의 다른 세션이 쓴 FAIL**: 같은 트리 = 같은 결과라 받아들인다.
- **R5 바깥 프로세스 하나의 메모리**: PowerShell 하나(수십 MB) — 메모리 문의 여유 1536MB 안.
- **R6 생 트리 표시가 폴더 수를 늘림**: 믿는 부름마다 폴더 하나 — 300개 자르기(1624행)가 믿는 표시를 조금 일찍 지울 수 있다. 바탕을 잃으면 다음 부름이 FULL이 될 뿐(지금과 같은 쪽).

## 다른 가지들이 받는 법

- 늘 하던 대로: tools-Q02j를 공용 main에 합치고, 일하는 가지는 각자 main을 받을 때 실린다(Q02i와 같음). `workflow.md`의 고침은 22~36행 절 안이라 story-120d 등의 113행(Fable 줄)과 겹치지 않는다.
- 급할 때 check.ps1만 옮기기: 그 가지의 `tests\check.ps1`이 7a712c1b의 것과 같은 md5이면(`Get-FileHash -Algorithm MD5`로 견줌) 새 check.ps1만 덮어써도 된다 — 새 의존은 `wait_turn.ps1` · `godot_path.ps1`(이미 있음)뿐이고 시험 파일 · 표 줄은 없어도 돈다. 다르면 옮기지 않고 합친다. 어느 쪽이든 check.ps1은 표의 `Full`이라 그 가지의 다음 check는 FULL 한 번(믿는 바탕 절차 ①과 같은 값).
