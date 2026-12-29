# 202b S0 — 차례를 받은 뒤 Godot으로 볼 것

아직 **한 번도 돌리지 않았다**. `probe_v0.gd`의 `--art` · `head_pt`는 글만 더한 것이라 문법 · 동작 모두 확인 안 함.

## 돌리기

```powershell
# 1. 차례(백그라운드, TURN 알림을 받는다). 끝나면(실패해도) -Release
powershell -ExecutionPolicy Bypass -File C:\godot\bravi\tests\wait_turn.ps1 -Name art202b -MaxWaitSec 0

# 2. 조각이 %TEMP%에 없으면 S0-STATE.md "굽기 · 자르기"부터.

# 3. 탐침 (창이 뜬다 — --headless 안 됨)
Set-Location C:\godot\bravi-arttools
. .\tests\godot_path.ps1; $godot = Find-Godot ''
$s0 = "$env:TEMP\bravi-style\202b\s0"
& $godot --path C:\godot\bravi-arttools --script C:\godot\bravi-arttools\docs\style\tools\202b\probe_v0.gd -- --out="$s0\probe" --art="$s0\gemma_art_sketch.json"
```

- `.gdignore` 폴더의 스크립트가 `--script`로 안 돌면 `%TEMP%\bravi-style\202b\`로 복사해 그 경로로 돌리고 README에 적는다.
- 끝 줄은 `probe,art,<경로>`와 `PROBE OK 26`. `probe,missing,`이 있으면 멈추고 본다.

```powershell
# 4. 재기 (찍은 패턴 장이 없으면 ring 줄은 비어 나온다)
powershell -ExecutionPolicy Bypass -File docs\style\tools\202b\measure-v0.ps1 -V "$s0\v" -ProbeDir "$s0\probe" `
  -SwordPng "$s0\pieces\sword.png" -SwordJointTip 'joint=36/299,tip=36/4.4' > "$s0\measure-probe.txt"
powershell -ExecutionPolicy Bypass -File docs\style\tools\202b\mReach.ps1 -Art "$s0\gemma_art_sketch.json" -Meta "$s0\probe\meta.json"
```

`measure-v0.ps1`의 J 자 아래쪽 줄(`sword_rows` 260부터)은 V0 칼 자리에 맞춘 것 — 그녀의 칼(342행)에서는 행 번호를 다시 읽는다. `-V`에 빈 폴더를 주어 도는지는 안 봤다.

## 봐야 할 수

| 줄 | 문턱 | 지금(셈) |
|---|---|---|
| mReach `selfcheck,meta worst` | ≤ 1px (넘으면 셈이 틀린 것 — 탐침이 원본) | V0에서 0.07 |
| `aimblade,p-*,blade` free_len (Bᵍ) | 교전 ≥ 60 · 밀착 ≥ 81px, `blade_over_head` 0 | 못 잼 |
| `pvt,bg` diff (⑭ᵍⓖ) | V0 이상(V0: −96.2 / −123.8, 기본 찌르기 = blade + sword) | 못 잼 |
| `pose,` 주먹 거리 · 칼끝 거리 (⑭ᵍⓐ) | V0의 0.85배 이상(겹찌르기 대 찌르기 · 끝 청하기 대 Q 제외) | 칼끝만 최소 0.863 |
| `pose,thrust~p` 주먹 · 칼끝 (ⓖ) | ≥ 54.3 · 136.9 | 칼끝 139.2 |
| `poseD` (ⓓ) | `ok=True` | head_pt가 이제 나온다 |
| `bow,` (ⓕ) | 머리 이동 ≥ 18.4 / 23.8, 아래 끝 ≥ 4 / 5 | 못 잼 |
| `poseH,q,angle` (ⓗ①) · `poseH2` (ⓗ②) | ≤ 6° · ≤ 2px | 못 잼 |
| `float,` (ⓘ) | 0 | 못 잼 |
| `gap,cutl-engage` (⑧) | ≥ 1147px | 못 잼 (hand_at 96 → 112로 팔이 길어짐) |
| `contact,` | 다리 `on=legs` 여유 ≥ 5, 몸통 `on=torso` ≥ 5 | 못 잼 |
| `face,` | 오른 베기가 V0(43 / 70)보다 나쁘지 않게 | 못 잼 |

`head_pt`를 넣은 것 말고는 `--art`가 없으면 작업 0과 같게 돈다(V0 meta에 칸 하나가 는다).
