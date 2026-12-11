# 보고서 088 — 메인 보강 ㄴ ① 증인 칸: 2장 공청 · 5장 광장의 줄 (2026-12-11)

계획 `docs/plans/088-main-cast-rewrite.md` v2, 결정 2642~2652, 새 테스트 T523 · T524. 가지 `story-088`(작업 폴더 `C:\godot\bravi-096e2`, 바탕 `bd26b74`). 커밋: 계획 `fbf7a91` · C1 `b099947`(트리 d59c7c7) · C2(문서).
검토 2라운드: 1회 design REVISE(D1 · D2) · tech REVISE(T1 · T2) → v2, 2회 design APPROVE · tech APPROVE.

## 1. 한 일

- **증인 칸**: 새 `scripts/story/story_cameo.gd`(`StoryCameo` — `flag` · `text` 60자 · `ends`) + `scripts/story/story_chapter.gd`의 `cameos` 칸 + `scripts/story/story_text.gd`(`CAMEO_LIMIT` 2 · `CAMEO_ENDS` · `CAMEO_MAX` 60 · `cameos_for` · `end_text_with_cameos` · `cameo_problems`, `closing_card`의 두 자리). `closing.gd` 0줄. 줄이 없거나 맞지 않는 카드는 글자까지 같다.
- **데이터**: `data/story/chapter_02.tres`(공청 7줄, `load_steps` 4 → 12) · `data/story/chapter_05.tres`(광장 6줄, 5 → 12). 의뢰 · 이야기 · 날 · 소식 · 상대 · 골든 0줄.
- **테스트**: `tests/story_screen_tests.gd`(T523 실제 데이터 · T524 시험용 장), `tests/character_tests.gd`(`_cameo_texts` — 판의 셈에 증인 줄), `tests/ui_shots.gd` · `tests/run_ui_shots.ps1`(새 장 `closing-ch2-cameo` · `closing-ch5-cameo`, UI 156 → 158장), `tests/story_walk.gd` · `tests/story_walk_main.gd` · `tests/run_story_walk.ps1`(걷기 줄 `walkcameo`).
- **노트**: `docs/story/characters.md` "나오는 판"에 선 줄의 이름의 장 경로.
- **문서(C2)**: `docs/DECISIONS.md`(계획 088 절 · 실행 ①~⑥), `docs/rules/commissions.md`, `docs/BACKLOG.md`(085-2 넘김 · 088-1~4), `docs/story/characters-audit.md`, 로드맵 074 · 091, `docs/HANDOFF_BOARDS.md`(판 S-Q · 사용자 결정 줄), `docs/PROGRESS.md`, `docs/HANDOFF.md`(앞 문단은 `HANDOFF_HISTORY.md` 머리로 · 규칙 갈래 알림 줄), 이 보고서.

## 2. 확인한 것 / 못 한 것

- **V0**(바탕 걷기, 여섯 손): `walkratio,always,1-end,72,180,40`(기대 그대로 — 2650의 여유 k = 0, 판 하나만 더해도 41%), `bandend,half,81,60-85,OK`, 늘 해냄 장 첫날 5 · 20 · 33 · 46 · 60 · 엔딩 60. 반반 `1-end` 84/243 35% · `55-74` 16/60 27%, 반반b 84/234 36%, declinekey 73/204 36% · `55-74` 9/42 21%, fail 85/258 33%, failhurt 85/172 49%.
- **V1 a**: `check.ps1 -Turn story-088 -Long -Budget 450` 마지막 트리(d59c7c7)에서 `CHECK: OK` — 테스트 조각 A~D · 통계 ALL PASS(새 T523 · T524), smoke · counter · storygold(42) · storygold100 · storygold500 · storylong(3000) OK(골든 다시 쓰지 않음), opponent 57 · pattern 125 바탕과 같음. `storyfit`: `closing-ch2-cameo` 글 바닥 360(한도 584), `closing-ch5-cameo` 329.
- **UI 다름 목록**(158장 가운데 넷): 새 장 `closing-ch2-cameo` · `closing-ch5-cameo`, 기존 `closing-ch5-kept` · `closing-ch5-failed`(픽스처의 `knot.appeal`로 E6 체칠리아 줄이 섬 — 받아들이는 다름).
- **V1 b**(`walkcameo` 여섯 손, 그 줄을 뺀 다름 0):

| 손 | 2장(끝) | 5장(끝) |
|---|---|---|
| always | `tomaso_helped` · `sided_hatter` | `veteran_kept` · `town_gown_kept` |
| half | 같음 | `carnival_kept` · `sister_sword_kept` |
| halfb | 같음 | `veteran_kept` · `town_gown_kept` |
| declinekey | 같음 | `-`(돌려보낸 끝 — 광장의 판 없음) |
| fail | 같음 | `knot.appeal` |
| failhurt | 같음 | `knot.appeal` |

  2장은 여섯 손 모두 끝이 kept · failed · declined로 달라도 같은 둘. 1 · 3 · 4장은 줄 0.
  - 선 줄: H1 토마소 · H3a/H3b 베아트리체 · E1 브루노 · E2 산드로와 페루초 · E4 피포 · E5 이네스와 바르톨로 · E6 체칠리아.
  - **어느 손에도 서지 않은 줄**: H4 굴리엘모(`sided_baker` — 걷기는 편을 바꾸지 않는다) · H2 넬라(`washer_done` — 셋째 자리라 앞 둘에 밀림) · H5 아고스티노(`sparred_master`) · H6 비토리오(`dunned_master`) · E3 아고스티노와 로렌초(`dojo_kept`). 이 이름들의 노트 경로는 되돌렸다(비토리오는 처음부터 더하지 않음) — BACKLOG 088-1.
- **V1 c**(sonnet 눈 판정, 세 장): 모두 통과 — 증인 줄이 판 안, 잘림 · 겹침 · 깨진 글자 없음, 판의 아래 절반 이상이 빔.
- **못 한 것**: 게임 창에서의 손맛, 증인 줄이 "그 손님이 왔다"로 읽히는가 · 장 끝 글과 한 문단처럼 읽히지 않는가(판 S-Q — 사용자).

## 3. 계획과 다르게 한 것

- 작업 0 ⑤(HANDOFF 알림 줄의 앞 커밋)는 C2에 합쳤다.
- 구현자가 지은 찍기 검사 `_check_cameo_card`가 `ends`를 보지 않아 H3b를 요구하고 5장 끝 카드에 진행 칸을 요구해 UI 한 묶음이 떨어졌다 — 메인이 고쳤다(끝에 맞는 줄만, 5장 끝 카드는 머리만 — 마지막 장이 끝난 카드에는 진행 칸이 없다).
- T523 ④는 "hearing · edict가 아닌 장은 0줄"로 단언한다.
- 첫 check에서 테스트 조각 D가 Godot 비정상 종료(exit -1073741819, T6074 뒤)로 한 번 떨어졌고 다시 돌리니 141개 ALL PASS — 재현 안 됨(BACKLOG 088-4).
- 메인이 `-Shots`를 전체 check에 붙여 창 띄운 걸음이 한 번 통째로 돌았다(뒤에 `-Base HEAD -Head HEAD -Ui cameo,closing-ch5-kept -Shots`로 세 장만).
- 이 가지에는 다른 세션이 계획 커밋 앞에 도구 갈래 Q02를 합쳐 두었다(`cbfb6dd`) — check.ps1이 `tests/check.ps1` · `impact.psd1` · `load_check.gd`의 차이를 보아 전부 도는 쪽으로 골랐다.

## 4. 사용자가 결정해야 할 것

**088b 앞 — 늘 해냄 `walkratio,1-end` 한도**(결정 2650. 막지 않는다 — 답이 없으면 (가)):

- (가) **40% 그대로** — 088b의 1~60일차 몫을 결투 아닌 판으로: 아델레는 1장 뒤 소식(공증인 사무소의 심부름 — 놀라움의 복선, `needs_end`로 1장 끝을 가름) · 5장 끝 글 한 구절(받아 적는 견습 — 놀라움, 증인 줄에는 두지 않는다), 부탁의 판은 5장 끝 표시로 서는 장 밖 이야기 하나(늘 해냄 61일차 뒤). 세라피나는 간판 소식 하나 · "정정하겠습니다"의 판 하나를 5장 끝 표시 뒤에. 판 셈: 아델레 1 → 3(소식 · 판), 세라피나 7 → 8. 잃는 것: 2015의 "장 사이에 돌아오는" 꼴 — 두 사람의 결투 판이 **1막 끝(5장) 뒤**로 간다. 지금 빌드에서는 늘 해냄 손의 이야기 마지막 날 60일차 뒤이고, 091의 긴 틀(엔딩 380~420일)에서 2막이 들어오면 그 자리는 1막과 2막 사이의 막간이 된다(이야기가 끝난 뒤의 덤이 아니다).
- (나) **한도를 42%로** — 088b가 1~60일차에 판 **셋까지**(아델레 1장 뒤 · 4장 뒤, 세라피나 4장 뒤 하나 — 간판은 소식): 72 + 3 = 75/180 = 41.7% → 42. 하나 더(76/180 = 42.2%)도 42라 089 · 090에 판 하나의 여유가 남는다. 2015의 꼴을 거의 지킨다.
- 40% 한도가 지키는 것(081 2323): 날 목록의 손님이 결투의 바탕으로 남는다 — 손으로 지은 이야기 판이 하루 판의 몫을 넘어 일반 손님을 밀어내지 않게.
- **추천 (나)**: 40 → 42는 늘 해냄 손의 60일 180판에서 지어 둔 판이 넷 늘어나는 차이이고, 창마다의 아래 한도(25%)는 그대로다. 180판 가운데 105판 이상이 여전히 날 목록의 손님이라 위의 뜻 안이다.
- 답이 오기 전에 088b가 시작되면 (가)로 간다(뒤에 (나)가 오면 088b의 판을 61일차 앞으로 옮기기만 하면 된다).

판 S-Q(증인 줄 — 막지 않음)는 `docs/HANDOFF_BOARDS.md`.

## 5. 다음 작업 제안

다음은 **088b(아델레 · 세라피나)** — 같은 번호라 `/clear` 없이 잇는다. planner에게: V1 b의 `C:\godot\bravi-088-gold\c1\walk.txt`가 088b 작업 0의 바탕이고, 가르는 길 (ㄱ)(ㄴ)(ㄷ)은 088b가 고른다(2651). 그 뒤 088c, 마지막 덩어리 끝에 `-Full`과 "다음은 089".

검토 라운드 2 · 최종 판정: design APPROVE · tech APPROVE.
