# 보고서 G11 — 무대 넷의 빛과 공기

- 날짜: 2026-12-13 · 그림 곁 갈래 G(작업 폴더 `C:\godot\bravi-arttools` · 가지 `tools-art`)
- 계획: `docs/plans/G11-stage-air.md` v2.1 — 1회차 tech REVISE(T1~T4) · design REVISE(D1) → v2, 2회차 design APPROVE · tech REVISE 신규 T5 → 통과 조건이 구체적이라 메인이 v2.1로 반영(셋째 검토 없음)
- 결정 7450~7464 · 테스트 T871 · T872 · 이미지 생성 0장 · 판정 0줄

## 1. 한 일

결투 화면의 무대 넷(골목 · 법정 · 광장 · 부두)에 빛의 일렁임 · 떠다니는 먼지 · 물결 반짝임이 은은히 돈다. 층은 `Background`의 `Stage` 바로 위에 앉아 상대 · HUD 아래에 있고, 가운데 상대가 서는 띠(x 393~887)는 알파 0이다.

| 무대 | 켠 층 | 값 |
|---|---|---|
| alley | 빛 · 먼지(양옆 벽) | 먼지 20 |
| court | 빛 · 먼지(오른쪽 벽만 — 왼쪽은 우물 돌에 얼룩) | 먼지 16 |
| piazza | 빛 · 먼지(좌우 건물 벽) + 물결 반짝임(분수 물) | 먼지 14 · 반짝임 12 · `glint_alpha` 0.055 |
| dock | 빛 · 먼지(오른쪽 창고 벽) + 물결 반짝임(왼쪽 물 일부) | 먼지 14 · 반짝임 8 · `glint_alpha` 0.05 |

넷 모두 `light_amp 0.035` · `dust_alpha 0.015`. 안개는 넷 모두 껐다.

| 커밋 | 무엇 | 파일 |
|---|---|---|
| e0a80b6 | 계획 v2.1 | `docs/plans/G11-stage-air.md` |
| 4e4271b (C1) | 코드 | 새 `scripts/duel/stage_motion.gd` · `stage_motion_data.gd` · `scenes/duel/stage_air.gdshader` · `tests/stage_motion_tests.gd`(T871 · T872), `scripts/duel/duel_scene.gd` 3줄, `tests/run_tests.gd` 1줄, `impact.psd1` 세 곳 |
| 512e8c4 (C2) | 도구 | `docs/style/tools/airmask.ps1` · `airdiff.ps1` · `air-example.psd1`, `tests/motion_reel_stage.gd` · `.tscn`, `tests/run_motion_reel.ps1 -Scene stage` |
| ff6c9cc (C3) | 데이터 | 무대 넷의 `data/stage_motion/<무대>.tres` · `assets/art/stages/air/<무대>.png` · 덮개 `docs/style/tools/air-<무대>.psd1` |
| 9e9cb2c | uid | 가져오기가 만든 uid 파일 |
| C4 | 문서 | `docs/DECISIONS.md` · `BACKLOG.md` · `PROGRESS.md` · `HANDOFF.md` · `HANDOFF_BOARDS.md` · 이 보고서 · `docs/plans/G07-animation-roadmap.md`(끝 표시) |

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

확인한 것:

- **check.ps1**: C1 OK(트리 a9df17f — fast 424 · stats 9 · UI 165 same), C3 OK(트리 8641143 — 상대 57 · UI `duel-` 10 same).
- **T871의 위 한계 bound(최대 / 평균)**: alley 10.97 / 2.244 · court 10.66 / 1.299 · piazza 10.52 / 0.807 · dock 10.43 / 0.843(상한 12 · 7.65). W1의 `bound_max`와 0.01 안, T871 전체 5.4초.
- **V1 airdiff**: closed↔0 `diff_max=0`, 나머지 무대 넷 모두 `diff_max` 최대 7.14 · `diff_mean_pct` 최대 alley 0.467 · court 0.272 · piazza 0.158 · dock 0.156 · `calm_max=0`.
- **V1 lum -Stage**: 넷 모두 0 · bright 두 장 `H7=PASS` · quiet 세 값 같음(상대 둘레의 휘도 대비가 층 때문에 안 변함).
- **V1 probe**(평균 ms): alley 켬 17.02 / 멈춤 16.67(켬 먼저) · 멈춤 17.02 / 켬 16.67(멈춤 먼저), dock 16.79 / 16.67 두 차례 모두 — 먼저 잰 쪽이 무겁고 층의 부담은 안 보임(차 0.4ms 안).
- **V1 위상 장 44장 OK · 녹화 무대마다 240프레임 OK · 창 해시** `duel-` 10장 SAME 10 · DIFF 0(앞 e0a80b6 · 뒤 9e9cb2c를 이어 찍음).
- **V2(sonnet 눈 판정)**: ⓑ ⓒ ⓓ ⓕ 넷 모두 걸림 없음(가운데 띠 변화 0 · 이음 없음 · 번쩍임 없음 · 화풍과 어울림). ⓔ 벽 가장자리의 잔 톱니는 20배 키운 장에서만 보임. ⓐ alley · court · dock "안 보임", piazza "붙임(아주 은은함)" — 0↔bright의 화소 차는 벽 3, 물 반짝임 7.
- **V3(playtester, 창)**: 골목 `feather_cut` · 광장 `first_blood` · 법정 `spar`에서 층이 돌고 끊김 · 튐 없음(잰 변화 골목 벽 최대 4 · 광장 벽 7 · 물 점 5~6 · 법정 벽 8, 가운데 0). Esc 멈춤에 서고 풀면 이어 감. 결투 중 설정에서 멈춤 → 층 숨음, 다시 켬 → 돌아옴. 판을 대여섯 번 다시 열어도 겹치지 않음.
- **`check.ps1 -Full`**: OK(트리 8641143 — fast 424 · stats 9 ALL PASS · smoke · counter · storygold · storygold100 · 상대 57 · 패턴 125 · UI 165).

확인 못 한 것:

- 타격 멈춤 동안의 층 정지를 창에서 못 봤다(찍기보다 짧음 — 코드로는 같은 return에 선다). BACKLOG G11-6.
- 먼지 점만 따로, 부두의 창(이 가지에는 부두 의뢰가 없어 녹화로만). BACKLOG G11-6.
- 움직이는 느낌이 읽기를 흐리는지, 눈이 배경으로 가는지는 판 S-G11(사용자)의 몫이다.

## 3. 설계 문서와 다르게 구현한 부분과 이유

- **안개 층은 코드가 있으나 넷 모두 껐다.** 안개는 가운데 띠를 가로지르는 띠라 경계에서 끊겨 보이는 기둥처럼 읽힐 위험(D1)이 있어 W1이 뺐다.
- **부두의 물은 왼쪽 일부만**: W2가 물의 초록이 띠 경계에 바짝 붙는다(ⓕ)고 해 덮개의 물결 상자를 왼쪽 물 x 84~310 · Feather 12로 줄이고 오른쪽 물을 뺐고, 다시 판정에서 걸린 자루를 덮는다는 지적이 있어 `glint_box = Rect2(84, 306, 122, 146)`로 한 번 더 줄였다.
- **첫 값이 상한을 넘어 낮췄다**: light 0.04 · dust 0.02는 bound 12.7~19.8이었다. 0.035 · 0.015로 내려 상한 안(10.43~10.97)에 들였다.
- **reel을 무대마다 따로 냈다**: `-Mode reel`은 같은 `-Out`이면 한 파일에 이어 담으니 `-Stages <무대> -Out <폴더>`로 나눠 불렀다(BACKLOG G11-7).
- **T872 ①**: `attach`를 직접 불러 닫힘 · 자리를 본다(`_spawn_duel` 꼴의 장면이 기본 무대로 떨어져 단언에 쓸 수 없다 — T5).
- **"움직임" 줄은 설정의 읽기 탭에 있다**(로드맵 7391 · CLAUDE.md는 화면 탭이라 적음) — 문서와 실제의 어긋남, BACKLOG G11-4.
- **멈춤인 채 연 판은 도중에 켜도 층이 없다**(다음 판부터) — `attach`가 판을 열 때만 문을 본다(BACKLOG G11-1).

## 4. 사용자가 결정해야 할 것

> **판 S-G11의 답(사용자 2026-12-13, 결정 7464a)**: ① 세기 이대로 ② 눈이 배경으로 간 적 없다 ③ "안 보임"도 이대로(기준 · 상한 그대로). 값 고침 0, G11b 없음. 아래는 판을 열 때의 글이다.

**판 S-G11**(`docs/HANDOFF_BOARDS.md` — 볼 것: 무대마다 녹화 8초 `%TEMP%\bravi-G11\reel\<무대>\reel-stage.avi` + `play.ps1` 연습 한 판):

1. 무대마다: 가 이대로 / 나 약하게 / 다 끔 — 기본 가.
2. 결투 중 눈이 배경으로 간 적: 가 없다 / 나 있다(그 무대를 "나"로) — 기본 가.
3. 눈 판정이 alley · court · dock을 "안 보임"이라 했다(실측 `diff_max` 7.14 · 위 한계 bound 10.43~10.97 · 상한 12). 안 보이면: 가 이대로(은은함이 뜻) / 나 재는 기준을 실측 `diff_max ≤ 12`로 바꿔 세기를 올림 / 다 상한을 올림(얼마로) — 기본 가.

답의 옮김: "나 약하게" = 그 무대 `.tres`의 세기 넷을 반으로, "다 끔" = 넷을 0.

## 5. 다음 작업 제안

- **G12**(무대 물체 시범 — 기본 무대 `alley`, 로드맵 `docs/plans/G07-animation-roadmap.md`의 G12 절, 검토 tech, 생성 ≤ 2, 결정은 7465부터 · 테스트 T873). 번호가 바뀌니 `/clear` 뒤 "곁 세션 계획 계속 진행해줘".
- 판 S-G11의 답이 "나" · "다"면 작은 고침(값만), ③이 "나"면 재는 기준을 바꾸는 계획을 따로 둔다.

---

라운드 2(계획 검토) · 최종 판정: tech REVISE의 신규 T5를 메인이 v2.1로 반영해 통과, design APPROVE. 판 S-G11 열림.
