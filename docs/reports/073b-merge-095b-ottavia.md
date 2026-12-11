# 073b — 095 가지 합침 · 오타비아의 판 하나 보고 (2026-12-12)

계획 `docs/plans/073b-merge-095b-ottavia.md` v2 — 검토 2회(1회 v1 design APPROVE · tech APPROVE → 실행 중 전제가 틀려 새 planner가 v2 → 2회 design APPROVE · tech APPROVE). 가지 `story-073b`(작업 폴더 `C:\godot\bravi-096e2`, `story-073` d15cf38에서 냄). 결정 2740~2754, 새 테스트 id 0(다음 빈 T452). `scripts/` 0줄.

## 1. 한 일

- **C1 합침**(`f22451e`): 가지 `story-095b`(98c335f — 계획 095 · 095b · 095c, 18커밋 · 84파일)를 합쳤다. 충돌 18파일.
  - 문서 아홉(`CLAUDE.md` · `BACKLOG` · `DECISIONS` · `HANDOFF_BOARDS` · `HANDOFF_HISTORY` · `PROGRESS` · `rules/day-and-reputation.md` · `characters.md` · `characters-audit.md`): 낱말 단위 3방향 합침으로 풀고 남은 곳은 손으로. 두 가지가 각자 받아 둔 공용 절(DECISIONS 6200~7116, HANDOFF_HISTORY의 Q01 문단)의 겹친 사본을 걷어 냈다. `DECISIONS`의 095 절 머리에 번호 겹침 안내(2740).
  - `data/day_schedule.tres`: 두 쪽 ext 모두 · `days`의 76 · 80 · 83 · 85번째 칸 · `tales` 넷 · `news` 셋, `load_steps` 221.
  - 테스트: `score_script_tests.gd` `ROW_COUNT` 90, `sequence_` · `timed_` · `provoke_tests.gd` 의뢰 나무 141, `character_tests.gd` `KNOWN_SHORT`(멧돼지 · 토마소 줄 뺌, 라파엘레 `games 1 · to "097"`).
  - 골든 넷(`story_walk_100` · `story_walk_500` · `tale_walk_100` · `tale_walk_100_nostory`)을 합친 나무에서 다시 썼다 — 76일차부터 다름.
  - **합침에서 찾은 어긋남 하나(2754)**: 도시 소식의 자리 `scar` 5 · 6을 두 가지가 함께 썼다(T411 ⑦). 095 쪽 셋을 `ledger` 9(`boar_feast`) · 10(`dyers_pact` · `washer_downstream`)으로 옮겼다.
- **C2 오타비아의 판**(`1eacdc9`): 새 `data/commissions/variants/watch_gown.tres` · `data/tales/watch_gown.tres` · `data/days/day_70.tres`, `data/day_schedule.tres`(ext 둘 · `load_steps` 223 · 70번째 칸 · `tales`). 70일차 머리 · **받아 주기(받아냄 8 · 먼저 댄 칼 −45) × 12 페루초** · 광장 · 문 `knot.veteran` · 보수 45 · 팁 25.
  - 표 · 테스트: `chain_tests.gd`(`GATED_ONE_OFFS`), `score_script_tests.gd`(T490 줄 +2 · `ROW_COUNT` 92), 의뢰 나무 142(세 파일), `counter_art_tests.gd` · `stage_tests.gd` · `second_opponent_tests.gd`(명단), `character_tests.gd`(오타비아 `games 1 · to "097"`).
  - 저장 날(2749): 반반 손 82 → 78 — `tests/story_save.gd` · `tests/story_save_main.gd` · `tools/play-story-ch1.ps1`.
- **C3 문서**: `DECISIONS`(073b 절) · `characters.md` · `characters-audit.md`(판 칸을 `INFO T424`로 — BACKLOG 073-2 · 073-3 닫음) · `rules/commissions.md` · `rules/day-and-reputation.md` · `BACKLOG`(095c-2 덧줄 · 새 073b-1 · 073b-2) · `HANDOFF_BOARDS`(저장 날 · 볼 거리) · 로드맵 091 · `PROGRESS` · `CLAUDE.md` 9장 · `HANDOFF` · 이 보고서.

### 다시 센 수(2742 · 2748 — 기대 대 실제)

| 것 | 073 쪽 | 합친 뒤(C1) | 새 판 뒤(C2) |
|---|---|---|---|
| T490 `ROW_COUNT` | 82 | 90 | 92 |
| 의뢰 나무 수 | 137 | 141 | 142 |
| `day_schedule.tres` `load_steps` | 210 | 221 | 223 |
| `KNOWN_SHORT` 판 모자람 | 멧돼지 2 · 라파엘레 2 · 오타비아 2 · 토마소 3 | 라파엘레 3 · 오타비아 2 | 라파엘레 3 · 오타비아 3(둘 다 097에 하나씩) |

기대와 다른 수 없음.

### 걷기의 띠(`run_story_walk.ps1 -Mode base`, 여섯 손)

| 손 | 073 쪽 엔딩 | 합친 뒤(V1) 5장 · 엔딩 | 새 판 뒤(V2) 5장 · 엔딩 | 띠 |
|---|---|---|---|---|
| 늘 해냄 | 60 | 60 · 60 | 60 · 60 | 60~66 |
| 반반 | 81 | 77 · 77 | 77 · 77 | 5장 68~78 · 엔딩 85 이하 |
| 반반b | — | 75 · 78 | 77 · 80 | 같음 |
| 열쇠 거절 | — | 64 · 68 | 64 · 68 | 72 이하 |
| 못 해냄 · 다친 손 | 86 | 80 · 86 | 80 · 86 | 100 이하 |

모두 띠 안. `walkchain` · `walkknot`은 새 판 뒤에도 그대로(④ 연계의 매듭 날 그대로). 새 판 뒤 다른 줄 65(`walkfoe` 40 · `walkratio` 14 · `walksum` 4 · `band` 4 · `walkfoeweek` 2 · `bandend` 1).

골든 날 견줌: C1 `-MinDay 76` OK(넷 다 76일차부터, 새 이름 `porter_price` · `washer_bank` · `boar_ledger` · `silvio_band`), C2 `-MinDay 70` OK(넷 다 70일차부터, 새 이름 `watch_gown` — 골든마다 두 줄).

글자 수(`watch_gown`): 사연 230자(첫 문단 111 · 둘째 119), 해냄 35 · 부분 36 · 못 해냄 42 · 돌려보냄 33 · 흥정 받음 36 · 흥정 거절 32.

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

- C1 트리(6ba1898): `check.ps1 -Steps storygold500` → `CHECK: OK`(빠른 층 346 ALL PASS · `storygold` 셋 OK · UI 73).
- C2 트리(9843cc3): `check.ps1 -Steps storygold500` → `CHECK: OK`(빠른 층 · 통계 층 ALL PASS · 걸음 · 찍기 전부 · UI 170).
- 저장 도구(V3): `tools/play-story-ch1.ps1 -Day 61 · 78 · 87 · 55 -NoPlay` → `RESULT: OK` 넷, `ACTEND` 늘 해냄 60 · 반반 77 · 못 해냄 86.
- 마지막 확인(C3 트리 d2d714a): `check.ps1 -Full -Long` → `CHECK: OK`(빠른 층 · 통계 층 ALL PASS, `storylong` STORY WALK OK 3000, 찍기 · UI 170, `tests wall` 206초 — 073의 661초는 나란히 돌리기 전 값).
- **확인 못 한 것**: 게임 창 · 손맛(70일차 받아 주기 × 페루초 6단), 사연 · 한마디의 화면 넘침(길이 테스트로만). 봇 단계는 더하지 않았다(새 의뢰는 대본 채점 줄).

## 3. 설계 문서와 다르게 구현한 부분과 이유

- **v1 → v2: 오타비아 판의 조건**(무장 해제 × 12 → 받아 주기 × 12). v1의 전제 "12 페루초는 무장 해제로 선 적이 없다"가 틀렸다 — 072의 `matteo_signature_*`(1막 끝 뒤 판)가 같은 조합이어서 T198 ② · T404 ②가 떨어졌다. 자리 · 문 · 값 · 상대는 그대로 두고 조건과 글만 바꿨다.
- **소식 셋의 자리**(2754 — 계획에 없던 합침 중의 고름): 4장 뒤 빈 자리가 없어 3장 뒤로. 약조 소식(43일차)이 44일차 `raffaele_pond`보다 하루 앞선다.
- C0 ②의 바탕: `5188dde..story-073b`의 걷기 쪽 diff가 `fathers_sword_3`의 오타 한 글자뿐이라 073의 바탕 걷기(`C:\godot\bravi-073-gold\v0`)를 그대로 썼다.
- 검토자의 비차단 제안: (design 1회) 부분 해냄 한마디가 감점 까닭을 가리키게 — v2의 글에 반영. (tech 2회) 통계 층에 `watch_gown` 줄은 서지 않는다 — 봇 단계는 더하지 않고 판 S-L 볼 거리로.

## 4. 사용자가 결정해야 할 것

1. **095c-2 — 76일차 판의 자리**(그대로 열려 있음): 합친 나무에서도 반반 손 5장 77 · 엔딩 77로 띠 안이다. 옮기려면 덧계획 095d.
2. **오타비아 판의 글 · 값**(임시): 받아 주기 × 페루초, 보수 45 · 팁 25.
3. **볼 거리 둘(막지 않음 — BACKLOG 073b-1 · 073b-2)**: 약조 소식이 웅덩이 판보다 하루 앞서는 것, 70일차에 받아 주기가 둘 설 수 있는 손(`knot.carnival` 없음 · `knot.dojo` 있음).
4. 판 S-L-2(L-1~L-15)는 답이 없어 표를 그대로 두었다 — 반반 손의 저장 날만 `-Day 78`로 바뀌었다.

## 5. 다음 작업 제안

- **097(2막 로드맵)** — 받을 것: 판 S-L-2의 답 선 줄, BACKLOG 073 가름의 "097" 줄, `KNOWN_SHORT`의 `to: "097"`(라파엘레 · 오타비아에 판 하나씩 · 되풀이 의뢰인의 단계), 멧돼지 S2 몰이 판은 문턱 몫이 아니라 097 planner가 고름(2753), "2막 점검이 2막 사람을 `STRICT_IDS`에 더한다", 072가 넘긴 것, BACKLOG 073-1.
- 공용 `stage6-content`에 넣을 때는 가지 `story-073b`를(088 · 089 · 090 · 072 · 073 · 095 묶음을 품는다).

라운드 2 · 최종 판정 design APPROVE · tech APPROVE.
