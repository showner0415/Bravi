# 보고서 R09e2 — 판 R10의 고침 (2026-12-12)

계획 `docs/plans/R09e2-board-r10-fixes.md` v1(검토 1회 — design · tech APPROVE). 가지 `R09e-flourish` 위, push 안 함 · 공용에 안 듦. 결정 5156~5169.

## 1. 한 일

- **판 R10 닫음**(문서, `6f430b2`): 사용자의 답을 결정 5156~5160 · HANDOFF_BOARDS "판 R10" 머리 · BACKLOG에 적음.
- **C1 · C2**(`9191e21`): 관중 앞에서 `per_kind` 기본 1 — `scripts/commission/flourish_condition.gd`, `data/trials/r09e_crowd_ball.tres` · `r09e_crowd_guild.tres`(둘째 문단), `tests/flourish_tests.gd`(T540 ⑬ · T541 ① · T542 바닥 0.25), `tests/score_script_tests.gd`(T490 네 줄), `tests/verify.ps1`(걸음 `r09eballall` · `r09eguildall`).
- **C3**(`09180d3`): 박수 소리 — `scripts/duel/duel_sounds.gd`(`CLAP_KEY` · `clap`), `scripts/duel/duel_scene.gd`(`_claps_heard` · `_clap_if_new`), T544.
- **C4**(`41a83e9`): 끌어내기의 발동 조건 글 — `scripts/commission/provoke_condition.gd`(`trigger_note`), `data/commissions/variants/after_hatter.tres` · `dance_booth.tres`(칸 · 사연), `tests/provoke_tests.gd`(T545).
- **C5 · C6**(`55c4f78`): `scripts/economy/day_state.gd`(`success_flags`를 `if success:` 안으로), `scripts/economy/reputation_rules.gd`(`ITEM_GRIM_PART` "궂은일에 손을 댔다"), `tests/chapter_tests.gd`(T258 ⑧ · T534), `tests/court_noble_tests.gd`(T532).
- **C7**: `docs/DECISIONS.md` · `docs/rules/commissions.md` · `docs/rules/day-and-reputation.md` · `docs/BACKLOG.md` · `docs/PROGRESS.md` · `docs/HANDOFF.md` · `CLAUDE.md` 9장 · 이 보고서.

## 2. 확인한 것 / 못 한 것

- `tests/check.ps1 -Turn r09e2 -Budget 450`: C1 · C2 뒤 OK(k1-07d6370 — fast 422), C3~C6 뒤 OK(k1-b202d3f — fast 424 · stats 9 · 스모크 · 걷기 골든 42 · 100 same · 상대 · 패턴 찍기 same · UI 156 same). UI 묶음 하나가 종료 때 "1 resources still in use at exit" 한 줄로 한 번 실패했고 다시 돌려 OK(BACKLOG R09e2-5).
- 봇(60판씩, `-Bots`):

| 걸음 | 100점 | 패배 | 평균 판 길이 | 박수 채운 판 · 시각 | 판당 박수(받아넘김 · 머리 · 런지) |
|---|---|---|---|---|---|
| `r09eballall` | 55 | 5 | 46.5초 | 59 · 31.0초 | 1.00 · 0.98 · 1.00 |
| `r09eguildall` | 35 | 25 | 50.4초 | 56 · 31.2초 | 1.00 · 0.95 · 0.97 |
| `r09eballwise`(옛 정석) | 0 | 54(시간 초과 6) | 92.5초 | 0 | 1.00 · 0.00 · 1.00 |
| `r09eguildwise`(옛 정석) | 0 | 60 | 56.5초 | 0 | 1.00 · 0.00 · 0.97 |

  기대(100점 ≥ 30 · 30~180초 · 옛 정석 0 · 재주마다 ≤ 1.00)와 맞다. 옛 정석 봇은 박수가 안 차 끝내지 않고 버티다 진다.
- T545 ③ INFO: `after_hatter` · `dance_booth`의 조건 글 높이 57(3줄 안). 고른 꼴은 B.
- **못 한 것**: 창 · 귀로 본 것은 없다(playtester 안 부름 — 계획대로). 박수 소리가 패리 소리와 섞이는지, 조건 글이 게이지와 겹치는지, 새 글로 발동 조건이 들리는지는 다음 사용자 판(BACKLOG R09e2-2).

## 3. 계획과 다르게 한 것

- `trigger_note`의 글에 주어 "상대를"을 넣었다(design 권고 — 계획 본문은 주어 없음).
- 커밋을 C3 / C4 / C5 · C6 셋으로 묶었다(C5와 C6이 `reputation_rules.gd` · 테스트 파일을 함께 고침). 확인은 C3~C6을 한 번에 돌렸다.
- 사연은 줄이지 않았다(어림 262 · 258자, T117 통과).

## 4. 사용자가 결정해야 할 것

- 없음(U1 나 · U2 가는 답을 받음). 눈여겨볼 것 하나: 마르치아 판은 세 재주를 다 하는 봇도 25/60을 진다 — 다음 판에서 직접 보고 정한다(R09e2-2).

## 5. 다음 작업 제안

- **R09f**(덧조건만 얹는 바꾸기). 먼저 풀 것: 굴리엘모 꼴 버릇 피하기를 밀착에서 끝내기와 한 판에 얹는 길(5160 — 덧조건이 한 판에 하나뿐).
