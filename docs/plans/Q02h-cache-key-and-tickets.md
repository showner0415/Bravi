# 계획 Q02h — 문서만 바뀐 트리는 같은 캐시, 백그라운드 대기 표에 주인, 예산의 끝 여유 (v1)

- 갈래: 도구(Q02 덧계획) · 개발 단계 표 밖의 확인 도구 · 작업 나무 `C:\godot\bravi-q02`(가지 `tools-Q02`, 머리 af9beb0) — 모든 경로는 이 나무 안. 게임 코드(`scripts/` · `scenes/` · `data/`) 0줄, 판정 0줄, 기존 테스트 단언 0줄. `.ps1`은 ASCII만.
- 근거: 사용자 2026-12-11 "쓸데없는 시간 소모 작업 계속" · 보고서 `docs/reports/Q02g-check-two-turns.md` 2절 V-끝 · 3절 (바) · 4절 ② ⑤ · BACKLOG Q02-7 · Q02-8 · `docs/rules/workflow.md` 28 · 31 ③ · 32 ③ · 55행.
- 검토: tech만(도구 · 테스트만).

## 근거 — 제약

| 본 것 | 뜻 |
|---|---|
| 캐시 폴더 = `C:\godot\.bravi-verify-cache\<트리 해시>\<godot 판>\`(`Get-TreeDir` 334행), 믿는 바탕 = `log -50`의 커밋 트리에 `trusted-<godot>.txt`가 있는가(`Test-Trusted` 335 · 347~350행), 바탕 견줌은 `Read-Record $baseTree`(791행), 믿음 표시는 1435~1439행 | 문서 한 장이 트리를 바꾸면 기록 · 믿음 모두 못 찾는다 — Q02g 끝에서 `-Full`이 두 번 더(약 12분). 계획 번호가 바뀔 때마다 "문서 커밋 → `-Full`"이 되풀이된다 |
| 고름(483~553행)은 idx(테스트가 싣는 `res://` 글자) · 테스트 파일 · `Rules` · 상대 그림을 **먼저** 보고, 그 어디에도 안 걸린 경로만 `Ignore`로 친다(552행) | "Ignore에 듦"과 "아무 확인도 안 읽음"은 다르다 — 열쇠는 고름이 실제로 `ignore`로 친 경로만 뺄 수 있다 |
| 테스트가 읽는 `Ignore` 꼴 파일: `docs/story/characters.md`(character_tests) · `docs/style/SOUND_BIBLE.md`(audio_tests) · `assets/MANIFEST.md`(ninth_opponent · sound_file_tests) — 모두 `res://` 상수라 idx에 걸림. `tools/sound/audio_table.txt`는 `Rules` hand-audio-files. `tests/` · `scripts/`에 `res://docs` · `res://tools`를 잇는 다른 줄 없음(Grep) | 고름의 순서 그대로면 이 넷은 열쇠에 남는다 |
| `Ignore`에 든 `.gd`(`tests/feel_shots.*` · `hand_shots.*` · `boar_rig_shots.*` · `client_shots.*` · `long_frame_probe.*`)는 로드 검사 `load_check.gd`가 싣고, `icon.svg` · 그림은 Godot 가져오기가 읽는다. `run_feel_shots.ps1`은 `verify.ps1`이 부른다(110행) | 고름은 이것들을 `ignore`로 치지만 **열쇠에서 빼면** `-Full`의 "모든 `.gd`를 로드했다"가 깨진다 → 뺄 것은 `.md` · `.txt`와 차례표 도구 둘로 좁힌다 |
| `wait_turn.ps1`은 `-OwnerPid`가 없으면 `owner=0`(133~134행) → 180분(`-StaleMin`, 164행). TURN이면 그대로 나간다(190~194행) | 백그라운드 대기 셸이 꺼져도 표가 180분. 대기 중에 제 PID를 주인으로 적으면 TURN 순간 주인이 죽으니(바로 나감) 받은 뒤에는 시한 꼴로 바꿔야 한다 |
| 실효 예산 = min(Budget, 570 − 받은 때)(860행), 대기 상한 = 570 − 지난 초 − 200(843행). 예산은 **새 단위를 띄우지 않는 때**일 뿐 도는 단위는 끝까지 간다 | V-끝 10m08s: 받은 때 359초 → 멈춤 570초 → 돌던 단위 38초. 대기 상한만 240으로 바꾸면 받은 때 ≤ 330이 되지만 멈춤은 여전히 570이라 꼬리 30~40초가 600을 넘는다 — **멈춤 시각 자체**를 당겨야 한다 |

## 목표와 범위

1. **D1 캐시 열쇠**(Q02-8): 기록 · 믿음의 열쇠를 "고름이 `ignore`로 치고 `CacheKeyDrop`에 드는 경로를 뺀 트리의 해시"로. 문서 · 계획 · 보고서만 다른 트리는 `godot runs 0`, `Ignore` 밖이거나 테스트가 읽는 문서를 고치면 다시 돈다. 옛 열쇠(트리 해시) 폴더는 믿는 바탕 찾기와 바탕 견줌에서만 읽는다.
2. **D2 주인 없는 부름의 표**(Q02-7의 절반): `-OwnerPid` 없이 부른 `wait_turn.ps1`은 기다리는 동안 제 PID가 주인, TURN이면 `kept=2 held=<분>`(손 안 대고 그만큼 지나면 치움).
3. **D3 예산의 끝**: 멈춤의 가장 늦은 때 570 → 510초.

범위 밖: Q02-5(사용자 몫) · Q02-2(뺌) · Q02-6과 효과 재기(받은 가지가 없어 잴 기록이 없음 — 미룸) · 칸 없는 옛 표의 180분 줄이기(D4 — 하지 않음) · `CLAUDE.md`.

## 설계 결정

- **D1 열쇠**(결정 7125): `Get-CacheKey($rawTree)` = `'k1-' + sha1(git ls-tree -r --full-tree $rawTree 의 줄 가운데 Test-KeyDrop이 아닌 줄, "\n"로 이음)`. `Test-KeyDrop($p)`는 `.uid` · `.import`를 벗긴 경로(`Normalize-Paths`와 같은 꼴)로 — 고름 루프가 그 경로를 `ignore`로 칠 조건(`Full` · `StatsOpponents` · `FullFast` 아님, idx 0, 테스트 파일 아님, `Rules` 안 걸림, 상대 · 상대 그림 아님, `Ignore`에 듦) **그리고** `impact.psd1`의 새 키 `CacheKeyDrop = @('*.md', '*.txt', 'tests/wait_turn.ps1', 'tests/turn_queue_check.ps1')`에 듦. 판단을 정하는 파일(`impact.psd1` · `tests/*.gd` · `scripts/`)은 모두 열쇠 안이라 열쇠가 같으면 판단도 같다. 작업 트리가 더러우면 `Get-TreeHash`가 만든 트리로 같은 셈. `-PathsFile`이면 열쇠 없음(지금과 같음). 접두 `k1-`은 셈이 바뀌면 `k2-`로 올려 옛 폴더와 섞이지 않게.
- **D1b 옛 열쇠 읽기**(결정 7126): 쓰기는 열쇠 폴더에만. 읽기 — 믿는 바탕 찾기는 커밋마다 옛 표시(`<트리>\trusted-…`)를 먼저 보고, 없으면 그 커밋의 열쇠(새 커밋부터 **10개까지만** 셈, 한 부름 안에서 외워 둠)의 표시를 본다. 바탕 견줌(`Get-RefRecord`)은 바탕 열쇠 폴더 → 없으면 옛 트리 폴더. 지금 트리의 캐시 적중은 열쇠 폴더만(옛 폴더의 트리에는 옛 `check.ps1`이 들어 있어 맞을 일이 없다). 옛 폴더는 기존의 "폴더 300개" 정리로 저절로 빠진다.
- **D1c 고름과 열쇠가 어긋나지 않게**: 고름 루프가 552행에서 `ignore`로 친 경로를 집합에 모으고, 바뀐 경로마다 `Test-KeyDrop`이 참인데 그 집합에 없으면 `CHECK: FAIL (key/select mismatch: <경로>) exit 2`.
- **D2 표**(결정 7127): `-OwnerPid`가 없으면 `$PID`를 주인으로(시작 ticks와 함께). TURN이고 주인이 제 자신이었으면 내보내기 전에 제 표를 `owner=0:0 … kept=2 held=<분>`으로 다시 쓰고 `HELD <이름> <분>min` 줄을 TURN 줄 **앞에** 찍는다(TURN 줄은 그대로 마지막). 분은 `-HeldMin`을 준 부름이 정하고, 안 준 부름은 제 표에 있던 `held`를 잇는다(없으면 60). 읽는 쪽은 표에 적힌 `held`로 `HELD ticket expired`를 정한다(`LastWriteTime` 기준 — 같은 이름의 다음 부름이 시계를 새로 함). `kept=2`는 함께 돌기의 셈에서 빼지 않고(mode solo라 어차피 혼자) 180분 규칙에도 안 든다. 옛 판의 읽는 쪽은 `kept=([01])`에 안 맞아 칸 없는 표로 읽는다 — 지금과 같은 180분, 나빠지지 않음. playtester 묶음은 메인이 `-HeldMin 120`으로 건다(그 사이에도 하위 에이전트의 Godot 테스트 프로세스가 돌면 남은 어차피 못 들어온다 — 시한은 묶음의 빈틈만 지킨다). 기다리던 셸이 죽으면 표는 `DEAD`로 곧 치워지니 다시 걸면 줄 끝에 선다.
- **D3 멈춤 시각**(결정 7129): `$fgLimit` 기본 570 → 510(`BRAVI_CHECK_FG_SEC` 그대로). 대기 상한 = 510 − 지난 초 − 200(= 570 − 260 — 받으면 실효 예산이 200초는 남는다: 테스트 묶음 약 150초 + 하나), 실효 예산 = min(Budget, 510 − 받은 때). 기다림이 없으면 min(450, 510 − 15) = 450 그대로다. 멈춘 뒤 꼬리는 찍기 · 걸음 묶음(40~60초)이라 끝은 ≤ 600. 되돌리기 쉬움(숫자 하나).
- **D4 칸 없는 옛 표 180 → 30분 — 하지 않음**(결정 7128): 받은 가지가 없다. 옛 판 세션은 사용자 폴더를 나누지 않아(7117 전) 표가 일찍 풀리면 두 세션이 `%APPDATA%\…\Bravi`를 함께 덮고, 옛 판 메인의 백그라운드 대기 표는 verifier · playtester 묶음 동안 30분 넘게 정당히 쥔다. BACKLOG Q02-7을 그 절반으로 남긴다("모든 일하는 가지가 Q02h를 받은 뒤").

## 작업 목록(구현은 implementer(Sonnet), 확인 · 커밋은 메인. 줄 번호는 af9beb0 기준)

### 작업 0 — 옛 바탕 확인(메인, Godot 0)
고치기 전 `check.ps1 -DryRun` → 첫 줄의 `base <x> (trusted)`를 적는다. `base none`이면 옛 코드 그대로 `check.ps1 -Turn q02h -Full -Budget 450`을 OK까지(약 6분) — V2의 "옛 기록과 글자까지 같다"의 견줄 거리.

### C1 — D2 표(`tests/wait_turn.ps1` · `tests/turn_queue_check.ps1`)
- `wait_turn.ps1`: param `[int]$HeldMin = 60`. `Read-Fields` 정규식을 `kept=([012])(?: held=(\d+))?\s*$`로, 필드 `held`(없으면 0). `Write-Ticket`에 `held` 인자(0이면 칸을 안 씀). 130~135행: `-OwnerPid`가 0이면 `$PID`(`$selfOwned`). 141~144행: 제 표가 있으면 그 `held`를 먼저 읽어 둠. 155~168행 정리 루프에 `kept -eq 2`이고 `held`분(0이면 60) 지난 표 → 지우고 `HELD ticket expired: <파일>`. 190~194행: `$selfOwned`면 표를 `owner=0:0 kept=2 held=<분>`으로 다시 쓰고 `HELD` 줄, 그 뒤 TURN 줄. 머리 주석(5~21행)에 D2 한 단락.
- `turn_queue_check.ps1`: `Add-Ticket`에 선택 인자 `held`. 새 경우 다섯 — **q11** `-OwnerPid` 없이 빈 줄 → TURN, 제 표가 `owner=0:0 … kept=2 held=60`. **q12** 남의 `kept=2 held=60` 5분 된 표 앞 → `STILL WAITING`. **q13** 같은 표 61분 → `HELD ticket expired` · TURN. **q14** `kept=2 held=120` 61분 → `STILL WAITING`(적힌 값이 이김). **q15** 살아 있는 대역 표 뒤에 `-OwnerPid` 없는 `wait_turn.ps1 -MaxWaitSec 0`을 `Start-Process -PassThru`로 띄움 → 제 표의 owner가 그 PID → 그 프로세스를 죽임 → 다른 이름의 부름이 `DEAD ticket removed`. 기존 경우가 "`-OwnerPid` 없는 부름 = `owner=0`"을 단언하면 그 기대만 새 꼴로 고치고 보고에 적는다.
- **확인**: `powershell -ExecutionPolicy Bypass -File tests\turn_queue_check.ps1` → `turnq: PASS 16/16`.

### C2 — D1 · D3(`tests/check.ps1` · `tests/impact.psd1`)
- `impact.psd1`: `CacheKeyDrop` 키(위 값). 표 검사가 키 목록을 따로 들고 있으면 거기에도.
- `check.ps1`:
  - 새 함수 `Test-KeyDrop`(D1의 조건 — 고름 루프와 같은 도우미 `Test-Glob` · `Get-IdxTests` · `$testStems` · `$T.Rules` · 상대 정규식을 쓴다)와 `Get-CacheKey`(외워 두는 표 `$keyMemo`). 둘 다 색인(89~193행)과 상대 목록(252행) 뒤, 바탕 찾기(341행) 앞에 둔다 — 바탕 찾기가 열쇠를 쓰니 그 둘을 그 뒤로 옮겨야 하면 옮긴다.
  - 340행 뒤 `$key = Get-CacheKey $tree`. 바탕 찾기(347~350행)를 D1b로: `Test-TrustedTree($rawTree, [ref]$n)` = 옛 표시 또는(셈 수 < 10이면) 열쇠 표시. 352행 뒤 `$baseKey`.
  - 캐시 폴더를 쓰는 곳의 인자를 `$tree` → `$key`: `Get-TreeDir`를 부르는 모든 곳(`Read-Record` · `Write-Record` 호출 658 · 662 · 1023 · 1143 · 1164 · 1322행, `Save-Summary` 721행, 1431행). `Get-RefRecord`(791행)는 `$baseKey -ne $key`일 때 `Read-Record $baseKey` → 없으면 `Read-Record $baseTree`(옛 폴더).
  - 믿음 표시(1435~1438행): 조건의 `Test-Trusted $baseTree` → `Test-TrustedTree`, 쓰는 폴더 `Join-Path $cacheRoot $key`.
  - 고름 루프 552행: `ignore`로 친 경로를 `$selIgnored`에 더함. 루프 뒤 D1c 검사(`-PathsFile`이면 건너뜀).
  - 요약 첫 줄(689행): `check: tree <raw7> (dirty) key <k1-7자리> (drop <n>) base …` — 줄 수 그대로. 머리 주석 7 · 10행의 "tree hash"를 열쇠로.
  - 툴 diff 좁힘의 견줄 키 목록(420행)에 `'CacheKeyDrop'`.
  - D3: 832행 `570` → `510`, 841 · 20행 주석의 수.
- **확인 ① 열쇠의 판단(Godot 0, 각각 고친 뒤 되돌림)**: 깨끗한 트리에서 `check.ps1 -DryRun` → `key k1-AAAAAAA` 적음. 그다음 하나씩 고치고 `-DryRun`:

| 고친 것 | 기대 |
|---|---|
| 새 파일 `docs/reports/q02h-probe.md`(추적 안 됨) | `key k1-AAAAAAA` 같음, `(dirty)`, `select: nothing to run` |
| `docs/plans/Q02h-cache-key-and-tickets.md` 끝에 빈 줄 | 같음 |
| `tests/wait_turn.ps1` 끝에 주석 한 줄 | 같음 |
| `docs/story/characters.md` · `docs/style/SOUND_BIBLE.md` · `assets/MANIFEST.md` 끝에 빈 줄(각각) | 열쇠 다름, `why: idx …` |
| `tests/feel_shots.gd` 끝에 주석 한 줄 · `icon.svg` 끝에 빈 줄(각각) | 열쇠 다름(`.md` · `.txt`가 아니라 안 뺌) |

  어느 부름도 `key/select mismatch`가 없어야 한다. 첫 줄의 열쇠 셈이 눈에 띄게 느리면(`-DryRun` 전체가 고치기 전보다 3초 넘게 늚) 수치로 보고.
- **확인 ② 옛 기록과 글자까지 같다(V2)**: 메인이 `check.ps1 -Turn q02h -Full -Budget 450`(PARTIAL이면 같은 명령) → `CHECK: OK`, 첫 줄 `base <작업 0의 x> (trusted)`, 테스트 · 걸음 · 상대 · 패턴 · UI 모두 `(vs base: same)` · `n/a` 0(옛 폴더를 읽은 것). C2 커밋(코드만 — 커밋 트리 = 확인한 트리).
- **확인 ③ 문서 한 장은 다시 안 돎(V3)**: 새 파일 `docs/reports/q02h-probe.md`를 두고 `check.ps1 -Turn q02h -Full -Budget 450` → `cache: hit N/N | godot runs 0` · `CHECK: OK`. 지우고 `docs/story/characters.md` 끝에 빈 줄 → `check.ps1 -Turn q02h -Budget 450` → `select: tests fast 1 files`(character_tests) · `godot runs` ≥ 1 · `(vs base: same)` · `CHECK: OK`. 되돌림.

### C3 — 문서(코드 0줄)

| 파일 | 고침 |
|---|---|
| `docs/rules/workflow.md` 28행 | 캐시 폴더 `…\k1-<열쇠>\<godot 판>\` — 열쇠는 `.md` · `.txt`(테스트가 읽지 않는 것) · 차례표 도구 둘을 뺀 트리, "트리를 한 줄이라도 고치면 새 트리다"를 "확인이 읽는 파일을 한 줄이라도 고치면 새 열쇠다 — 문서 · 계획 · 보고서만 고친 트리는 앞 기록 그대로"로 |
| 같은 파일 31행 ③ | 570 → 510(대기 상한 510 − 지난 초 − 200, 실효 예산 min(Budget, 510 − 받은 때)), 까닭 한 구절(돌던 단위의 꼬리) |
| 같은 파일 32행 ③ · 55행 | 백그라운드 대기 표도 주인(제 PID)을 적고, TURN 뒤에는 `held` 60분(playtester는 `-HeldMin 120`) — 하위 에이전트의 확인 부름이 시계를 새로 함. 셸이 죽으면 자리가 치워져 다시 걸면 줄 끝. 칸 없는 옛 표만 180분(Q02-7 남은 절반) |
| `docs/DECISIONS.md` | 7125~7129 한 줄씩(7128은 "하지 않음"과 까닭, 7129는 7114 · 7115의 570을 갈음) |
| `docs/BACKLOG.md` | Q02-8 `~~ ~~ **닫음(Q02h, 결정 7125 · 7126)**`, Q02-7을 남은 절반(칸 없는 표의 시한, 모든 가지가 Q02h를 받은 뒤)으로 고쳐 씀, Q02-6 끝에 "Q02h도 미룸 — 받은 가지가 없어 잴 기록이 없음" |
| `docs/reports/Q02h-cache-key-and-tickets.md` | 10장 꼴 다섯 절, 확인 ①~③과 V-끝의 수치 |
| `docs/PROGRESS.md` 끝 · `docs/HANDOFF.md` 도구 갈래 문단 | 경위 · "다음은 가지들이 Q02g · Q02h를 받은 뒤 효과 재기 → Q02-6 · Q02-7 남은 절반" |

**V-끝**: C3 커밋 뒤(깨끗한 트리) `check.ps1 -Turn q02h -Full -Budget 450` → `cache: hit N/N | godot runs 0` · `CHECK: OK` — 이 계획의 값 그 자체(전에는 이 자리에서 `-Full` 약 6분). 보고서는 이 부름 앞에 써 두어 커밋에 든다.

## 차례와 어림

작업 0(10초, 바탕이 없으면 +6분) → C1(확인 1분) → C2(확인 ① 2분 · V2 6~10분 · V3 2~3분) → C3 → V-끝(1분 안). 계획 하나로 끝낸다.

## 위험

- **R1 테스트가 읽는 문서를 열쇠에서 뺌** — 고름 루프와 같은 판단(idx · `Rules` 먼저) + `CacheKeyDrop`을 `.md` · `.txt`로 좁힘 + D1c 검사 + 확인 ①의 세 문서 줄. 남는 틈: `res://`를 글자로 잇는 새 테스트가 `.md` · `.txt`를 읽는 경우 — 이미 표 검사(`hand` 줄, workflow.md 34행)가 막는 꼴이라 새 틈이 아니다.
- **R2 열쇠 셈의 값** — 트리 하나에 `ls-tree -r` 한 번 + 경로마다 `-like`. 커밋 셈은 10개 상한 · 외워 둠. 확인 ①에서 잼.
- **R3 두 트리가 한 폴더** — 같은 열쇠의 두 작업 나무가 함께 쓰면 `last-summary.txt`만 덮이고 기록 쓰기는 원자(7117). 오히려 문서만 다른 두 나무가 기록을 나눈다.
- **R4 held 60분이 짧음** — 묶음의 빈틈에만 걸린다(Godot 테스트 프로세스가 돌면 남은 못 들어옴). 긴 묶음은 `-HeldMin 120`.
