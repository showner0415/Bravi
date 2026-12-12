# 계획 Q02h 보고서 — 캐시 열쇠에서 문서를 뺌, 대기 표의 주인, 전경 한도 510 (2026-12-11)

계획 `docs/plans/Q02h-cache-key-and-tickets.md` v1 · 결정 7125~7129 · 가지 `tools-Q02`(작업 나무 `C:\godot\bravi-q02`) · 커밋 `cc28be8`(C1) · `df29e4e`(C2) · 문서(C3). 검토: tech 1회 APPROVE(차단 0, 권고 둘 — 둘 다 넣음). 도구 · 테스트만이라 design은 해당 없음.

## 1. 한 일

사용자 지시(2026-12-11): "쓸데없는 시간 소모 작업 계속 해줘".

Q02g 보고서의 다음 제안은 "공용에 합친 뒤 효과 재기 → Q02-6 · Q02-7"이었다. 메인이 확인하니 일하는 가지(`story-088/089` · `R08g-disarm` · `story-095b` · `story-096e2`) 가운데 Q02g를 받은 가지가 없어 잴 기록이 없다. 그래서 재기와 그 수치에 기대는 Q02-6은 미루고, 가지가 받는 것과 무관한 셋을 했다.

- **C1 대기 표의 주인**(`tests/wait_turn.ps1` · `tests/turn_queue_check.ps1`, 결정 7127 — BACKLOG Q02-7의 절반): `-OwnerPid` 없이 부르면 제 PID가 주인이다(기다리던 셸이 죽으면 다음 부름이 바로 치운다). TURN을 받으면 표를 `kept=2 held=<분>`으로 바꿔 쥔다 — 기본 60분, `-HeldMin`으로 바꾸고, 같은 이름의 다음 부름이 시계를 새로 한다. held가 지나도 테스트 Godot가 도는 동안은 치우지 않는다(검토 권고). 새 경우 q11~q15.
- **C2 캐시 열쇠**(`tests/check.ps1` · `tests/impact.psd1`, 결정 7125 · 7126 — BACKLOG Q02-8): 결과 캐시의 폴더 이름을 트리 해시에서 `k1-<열쇠>`로. 열쇠는 "고름이 `ignore`로 치고 **그리고** 새 표 키 `CacheKeyDrop`(`*.md` · `*.txt` · 차례표 도구 둘)에 드는 경로"를 뺀 트리의 sha1이다. 옛 트리 폴더는 읽기만(믿는 바탕 찾기 · 바탕 견줌). 고름과 열쇠가 어긋나면 종료 2. 요약 첫 줄에 `key k1-… (drop n)`.
- **C2 전경 한도**(결정 7129): `$fgLimit` 570 → 510.
- **하지 않은 것**(결정 7128): 칸 없는 옛 판 표의 시한 180 → 30분.
- 문서: `docs/rules/workflow.md`(결과 캐시 줄 · 전경 600초 ③ · 죽은 표 ③ · 차례를 기다리는 법 끝), `docs/DECISIONS.md` 7125~7129, `docs/BACKLOG.md`(Q02-8 닫음 · Q02-7 남은 절반 · Q02-6 덧말 · 새 Q02-9), `docs/PROGRESS.md`, `docs/HANDOFF.md`(앞 문단은 `HANDOFF_HISTORY.md` 머리로), 이 보고서.
- `scripts/` · `scenes/` · `data/` 0줄, 기존 테스트 단언 변경 0.

## 2. 직접 실행해서 확인한 것 / 못 한 것

확인한 것:

- **차례표**: `tests\turn_queue_check.ps1` → `turnq: PASS 16/16`(메인이 다시 돌림. 기존 q1~q10 · q8b의 기대는 그대로).
- **열쇠의 판단**(`-DryRun`, Godot 0 — 구현자가 돌림, 바탕 열쇠 `k1-bfaa3cb`):

| 고친 것 | 열쇠 |
|---|---|
| 새 `docs/reports/q02h-probe.md` · 계획 파일에 빈 줄 | 같음 |
| `docs/story/characters.md` · `docs/style/SOUND_BIBLE.md` · `assets/MANIFEST.md`(각각) | 다름(`why: idx 1`) |
| `tests/feel_shots.gd` · `icon.svg`(각각) | 다름 |

  `key/select mismatch` 0. `wait_turn.ps1` 탐침은 따로 돌리지 않았지만, C1의 변경이 작업 트리에 있을 때와 커밋된 뒤의 열쇠가 같았다(`k1-bfaa3cb`).
- **새 열쇠의 `-Full`**(V2): `CHECK: OK [5m19s]` — tests wall 141초 · ui wall 144초 · godot runs 28. 기록 257개를 a05e540 트리의 옛 폴더와 파일마다 견주니 `SECS`(걸린 초) 줄만 빼고 전부 같았다.
- **문서 한 장은 다시 안 돎**(V3): 새 문서 하나를 둔 트리에서 `-Full` → `cache: hit 257/257 | godot runs 0` · `CHECK: OK [10s]`. 전에는 이 자리에서 약 6분.
- **테스트가 읽는 문서는 다시 돎**(V3): `characters.md`에 빈 줄 → `select: tests fast 1 files` · `(vs base: same)` · `CHECK: OK [54s]`. 되돌림.
- **V-끝**: 문서 커밋 뒤 `-Full` → `godot runs 0` · `CHECK: OK`(아래 3번의 덧말).

- **공용과 합친 트리**: 문서 커밋 뒤 공용 `stage6-content`가 R08g(70eaf3d)를 받아 앞서 있어 공용을 `tools-Q02`로 합쳤다(충돌 0). 합친 트리에서 `turnq: PASS 16/16` · `-Full` 두 부름에 `CHECK: OK`(열쇠 `k1-d5c423d` — 테스트 A만 `vs base: diff 6`: R08g의 새 테스트, 나머지는 `same`).

못 한 것:

- **실제 묶음에서의 대기 표**: verifier · playtester 묶음을 이 계획에서 돌리지 않았다. `HELD` 표가 묶음 동안 줄을 지키는 것은 차례표 검사의 대역 경우(q11~q15)로만 봤다.
- (확인함 — 아래 합침에서) **전경 한도 510의 실효**: 공용(R08g)을 합친 트리의 `-Full`이 차례를 234초 기다린 뒤 받아 `budget: effective 265s of 450s (turn at 245s)` → `CHECK: PARTIAL [8m32s]`로 600초 안에 돌아왔고(Q02g의 같은 꼴은 10분 08초), 같은 명령을 다시 불러 `CHECK: OK`.
- **옛 판과 섞여 도는 것**: 옛 판 세션과 같은 때에 돌려 보지 못했다 — 검토자가 코드로 확인한 것(옛 판은 새 꼴 표를 칸 없는 표로 읽고, 캐시 폴더는 접두로 갈린다)에 기댄다.

## 3. 설계와 다르게 한 것과 까닭

- **V2의 견줌이 `(vs base: n/a)`였다**(계획은 `same`을 기대). 믿는 바탕 af9beb0이 문서만 고친 커밋이라 옛 폴더에 표시만 있고 기록이 없었다 — Q02-8 그 자체다. 기록이 든 a05e540 트리의 폴더와 메인이 파일마다 직접 견줬다(위). 새 열쇠끼리는 생기지 않으니 고치지 않고 BACKLOG Q02-9에 적었다.
- **사용자 지시문과 다른 값 둘**(계획이 정함): 열쇠에서 `Ignore` 전체가 아니라 `.md` · `.txt`만 뺐다(`Ignore`의 `.gd`는 로드 검사가, `icon.svg`는 가져오기가 읽는다). 예산의 끝은 대기 상한이 아니라 전경 한도를 줄였다(멈춤 시각이 그대로면 꼬리가 여전히 600초를 넘긴다).
- 구현의 작은 차이: `Test-Glob`을 열쇠 함수 앞으로 올렸다. 바탕 찾기의 "10커밋"은 이미 셈한 트리는 세지 않는다.

## 4. 사용자가 결정해야 할 것

① **일하는 가지가 공용을 받는 때**: Q02g · Q02h 모두 가지가 받아야 효과가 난다(차례 둘 · 문서 뒤 `-Full` 0초). 각 세션이 다음 계획의 머리에서 받을지, 지금 메인이 쉬는 가지에 합쳐 둘지.
② **Q02-5**(차례의 우선순위)는 그대로 사용자 몫.
③ push.

## 5. 다음 작업 제안

가지들이 받은 뒤 새 세션 기록으로 효과 재기(`turn: waited` 합 · `shared with` 수 · `cap waits` · 문서 커밋 뒤 `godot runs 0`의 수) → 그 수치로 Q02-6(찍기를 테스트와 겹치기) · Q02-7 남은 절반.
