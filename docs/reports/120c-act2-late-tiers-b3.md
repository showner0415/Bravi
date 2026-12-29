# 보고서 120c — 2막 늦은 단 ㄴ 셋째: 코르넬리아 8단 「서명 가림」과 S2 소식 둘

- 날짜: 2026-12-22 · 가지 `story-120` · 작업 폴더 `C:\godot\bravi`(이 컴퓨터 — HANDOFF의 `C:\godot\bravi-096e2`는 여기 없다)
- 계획: `docs/plans/120c-act2-late-tiers-b3.md` v1.1 · 결정 3134~3144(다음 빈 결정 3145, 다음 빈 테스트 T476 — 새 테스트 ID 0)
- 검토: 2회(1회차 design REVISE D1 · tech APPROVE → 메인이 통과 조건 (a)대로 계획을 고침 → 2회차 design APPROVE, tech 이전 승인 유지)
- 커밋: 계획 v1.1 7d4ca5e · C1 0274f1c · C2 b50b17f · C3 문서(이번)
- **바탕의 사정**: 가지 끝에 Codex가 하던 다른 계획 `docs/plans/121-part-strategy.md`(부위 전략 — 스토리 로드맵의 121과 별개)의 WIP 2607fda가 확인 없이 얹혀 있었다. 이 계획은 그 트리를 `check -Full -Long`으로 먼저 재고(OK k1-91bac6a — 테스트 500 전부 PASS) 그 위에서 V0을 다시 쟀다. 120b 보고서의 봇 수는 WIP 앞의 값이라 견주지 않는다.

## 1. 한 일

- **08 코르넬리아 8단 「서명 가림」**(178일차 = `ferry_3` 177 + 1, `LATE_TIERS`의 `after_tale` · `ladder_max` 21): 송곳 가림 뿌리 `root_t8`에 길 둘. 봉인 가림(7단)의 대각선과 엇갈리는 3타 대각선에서 **뒤 두 줄을 가리고 처음 짚은 줄만 비운다** — 봉인("앞 둘을 봉하고 끝을 비움")의 짝. K: (왼, 하) → (가, 중) → (오, 상) 가림 [1, 2], L: (오, 상) → (가, 중) → (왼, 하) 가림 [1, 0]. 3타 2.2초, 타격 사이 0.65초, 예비 0.9초(앞 단과 같음). 새 sub_resource 다섯(`p_k2` · `sign_k` · `sign_l` · `root_t8` · `tier_8`), `load_steps` 61 → 66. 새 포즈 · 막는 법 줄 · 버릇 · 판정 값 0, `scripts/` 0줄.
- **S2(2장 끝으로 갈림)는 소식 둘로**: `cornelia_record`(2장 `hearing`을 해낸 손 — 판관 앞 기록에 판을 적는 사람) / `cornelia_witness`(그 밖의 손 — 칙령 쪽 증인). 9장 `rite` 첫날 + 13, 서로 배타. 일정 `load_steps` 425 → 427.
- **까닭의 자리**: `ferry_3` 정산 한마디 셋("칼도 서명하듯 긋겠다"), 소식 둘, `lastsheath_1`(190일차 — 178 뒤 모든 손의 첫 08 판) 첫 문단의 한 문장("세관 검사관은 요즘 칼도 서명하듯 비스듬히 긋는다 하오." — 버릇 귀띔 문장 바로 앞, 사연 268자).
- 인물 노트 `cornelia` 절(S2 〔판〕 · 칼과 사연 · 나오는 판), 테스트 표.

바꾼 파일:
- 데이터: `data/opponents/opponent_08.tres` · `data/story/news/cornelia_record.tres`(새) · `cornelia_witness.tres`(새) · `data/day_schedule.tres` · `data/commissions/chains/ferry_3.tres` · `lastsheath_1.tres`
- 테스트: `tests/story_tables.gd`(`LATE_TIERS` 한 줄) · `tests/style_tests.gd` · `tests/week2_frame_tests.gd`(날 표) · `tests/eighth_opponent_tests.gd`(8단 표 · `SIGN_*` 상수 셋 · `_sign_errors` · 어김 단언 둘 · 봉인 검사 "7단부터" · 연습 화면 항목 8) · `tests/long_frame_tests.gd`(T421 ④ — 2장 해냄 표시) · 골든 `tests/golden/story_walk_500.txt` · `event_digest.txt`
- 문서: `docs/story/characters.md` · `characters-audit.md` · `docs/rules/duel.md` · `docs/DECISIONS.md` · `docs/BACKLOG.md` · `docs/HANDOFF_BOARDS.md` · `docs/plans/097-act2-roadmap.md` · `docs/PROGRESS.md` · `CLAUDE.md` 9장 한 구절 · `docs/HANDOFF.md` · `HANDOFF_HISTORY.md` · 계획 · 이 보고서

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

확인한 것(메인의 `tests/check.ps1`, 긴 견줌 · 찍기는 verifier, 눈 판정은 sonnet 하위 에이전트):
- **바탕**: `check -Full -Long` OK k1-91bac6a(121 WIP 위 — 테스트 500 PASS, 걷기 골든 42 · 100 · 500 · 긴 걷기 OK, 패턴 찍기 167 hint 겹침 0). 공용 `origin/main`과의 겹침 0.
- **걷기 손 표(작업 0ⓒ)** — 여섯 손 모두 OK(W · 멈춤 없음):

| 손 | 2장 끝 → 소식 | 9장 첫날 / 소식 날 | `ferry_3` | `lastsheath_1` | 178 뒤 첫 08 판 |
|---|---|---|---|---|---|
| always | kept → record | 164 / 177 | 177 | 190 | `lastsheath_1` 190 |
| half | kept → record | 164 / 177 | 177 | 190 | `lastsheath_1` 190 |
| halfb | failed → witness | 164 / 177 | 177 | 190 | `lastsheath_1` 190 |
| fail | failed → witness | 202 / 215 | 177 | 190 | `lastsheath_1` 190 |
| failhurt | failed → witness | 202 / 215 | 177 | 190 | `lastsheath_1` 190 |
| declinekey | declined → witness | 164 / 177 | 177 | 190 | `lastsheath_1` 190 |

- **V0 → V1**(`check -Bots tierclean,tierwrong`, 08 줄 20판 — 다른 상대 17 줄은 글자까지 같음): `tierclean` 87.3 → 87.7초 · 20승 → 20승, `tierwrong` 68.0 → 67.7초 · 6승 14패 → 5승 15패. 시간 넘김 0 → 0.
- **한 번 재기 셋**(60판, 7단 → 8단 — 모두 띠 안, 사다리 안 밟음):

| 판 | 평균 판 길이 | 시간 넘김 | 100점 | 가림에 걸린 몫 |
|---|---|---|---|---|
| ㉮ `lastsheath_1`(`-Finisher low`) | 73.0 → 72.9초 | 0 → 0 | 0 → 0(못 잼) | 0 → 0 |
| ㉯ `ottavia_seal` | 73.0 → 72.9초 | 0 → 0 | 0 → 0(못 잼) | 0 → 0 |
| ㉰ `swarm_customs`(`-Aim last` — 가림을 안 읽는 손) | 82.4 → 81.6초 | 1 → 2 | 59 → 58 | 0.63 → 0.67 |

- **판당 수**(서명 가림): `tierclean` 1.15 · `tierwrong` 0.90 · ㉮ ㉯ ㉰ 0.83.
- **골든**: `story_walk_500` — 달라진 줄 둘(190 `lastsheath_1` · 218 `ottavia_seal`), 다른 칸은 `opponent_08/7 → /8`뿐(`golden_day_diff -MinDay 178` RESULT: OK, first 190 · other 0). 100일 셋 · 옛 14일 셋 그대로. 이벤트 골든 72줄 skipped 0 — 바뀐 것은 08 네 줄뿐.
- **P1 눈 판정**(8단 패턴 찍기 58장 가운데 15장 + 버릇 예비 장): ㉠ 고리 셋 · 가림 표지 두 줄 · 첫 고리 줄에 표지 없음 · 상태 글 "서명 가림 (1/3)" · 빈틈의 "빈 줄: 왼쪽 / 오른쪽" OK ㉡ 버릇 「검사필 빗금」과 한눈에 갈림(몸 색 · 가림 표지 · 윗글) OK ㉢ 교전 · 밀착에서 가장자리 걸침 없음 OK ㉣ 봉인과 대각선 기울기 · 첫 고리 줄의 표지 유무로 갈림 OK.
- **끝 확인**: `check -Long` OK k1-506353b(tests fast 474 ALL PASS · storygold 42 · 100 · 500 · storylong OK · 08 상대 찍기 57 · 패턴 찍기 13 hint 겹침 0 · UI 97 same).

확인 못 한 것:
- **`-Full`은 안 돌렸다**(계획대로 — 120d의 문서 커밋 앞). 통계 층(`STATS_IDS`)은 바탕의 `-Full`에서만 돌았다.
- ㉮ ㉯의 해냄(100점) 띠 — 두 단 모두 100점 0이라 못 쟀다(봇이 그 판의 조건 — 다른 곳 스침 금지 · 찌르기 금지 — 을 지키지 않는다. 120b-3의 꼴).
- 멀리 간격의 고리 자리 — 찍기의 `far` 장이 "간격: 교전"으로 찍혀 있었다(BACKLOG 120c-3).
- UI 202장의 121 WIP 앞뒤 견줌 — 이 컴퓨터에 앞 기록이 없다(`vs base: n/a`). 121 WIP가 고친 HUD · 도움말 글의 모습은 아무도 보지 않았다.
- 손맛(8단이 F의 연장으로만 느껴지는지) — 사용자 몫, 볼 거리 ②.

## 3. 설계 문서와 다르게 구현한 부분과 이유

- **S2를 판 사본이 아니라 소식 둘로**(3136, 메인이 대신 고름): 직전 보고는 "S2의 늦은 단 첫 판 사본"을 넘겼지만, 늦은 단 뒤 첫 08 판이 연계 판(`lastsheath_1`)이라 사본이 연계 테스트의 꼴(연계 id · 표시 · 머리 규칙, `ACT_END_TALES`의 chain 금지)에 걸린다. design 검토가 받을 만하다고 봤다. 판 사본은 BACKLOG 120c-1.
- **`lastsheath_1`의 새 문장은 줄일 꼴**: 계획 표의 긴 꼴("…, 첫 획 자리는 비워 둔다 하오.")은 사연이 282자로 280자를 넘어, 표의 줄일 꼴에서 앞머리만 "세관 검사관은"으로 다듬었다(268자). 그래서 "첫 자리를 비운다"는 귀띔은 소식 둘에만 실린다.
- **`tests/long_frame_tests.gd` T421 ④**: 계획의 고침 명단에 없던 표(실제 데이터가 쓰는 장 끝 표시 목록)에 `story.end.hearing.kept`를 더했다(첫 check가 잡음, 메인이 한 줄).
- **검토 D1의 고침**: "처음 줄로 되돌아가"는 새 결이 아니다(기존 길 F · G가 이미 주는 답) — 계획 · 규칙 문서 · 노트의 말을 "3타 대각선에서 뒤 두 줄을 가리는 첫 길, 봉인의 짝"으로 바꿨다. 길 · 수치는 그대로.
- 작업 0ⓔ(규칙 갈래 알림 줄)는 작업 앞이 아니라 C3에서 HANDOFF에 적었다.

## 4. 사용자가 결정해야 할 것

- **꼭 필요한 결정은 하나 — 번호 겹침**: 스토리 로드맵 097의 121(2막 6장 — 11장 클라이맥스) · 122(2막 막간)와 Codex 계획 `121-part-strategy.md`(부위 전략) · `122-commission-fun-review.md`(의뢰 재미 점검 초안)가 같은 번호를 쓴다. 120d가 끝나 로드맵의 121로 넘어가기 전에 어느 쪽 번호를 바꿀지 정해야 한다(메인의 권고: Codex 쪽 둘을 규칙 갈래의 번호로 옮긴다 — 둘 다 판정 · 의뢰 규칙의 일이다).
- **121 부위 전략 WIP의 마무리**: 코드 · 데이터 · 테스트 · 결정 3130~3133은 가지에 들었고 이번에 `check -Full -Long`이 OK였지만, 보고서 · PROGRESS · 규칙 갈래 알림 줄이 없고 손맛은 아무도 보지 않았다. 이 계획을 닫는 문서 묶음을 누가 언제 할지.
- 볼 거리(판 아님, `docs/HANDOFF_BOARDS.md`): 연습 화면의 "코르넬리아 8단" 또는 `tools/play-story-ch1.ps1 -Day 190`.

## 5. 다음 작업 제안

- **120d**: 12 페루초 7단 + 놀라움(096e2-2) · 13 마르치아 7단(202일차). 그 문서 커밋 앞에 `check -Full -Long`, 그 뒤 `/clear`.
- 이 컴퓨터는 `-Full -Long` 한 번에 세 번 불러 약 25분, 그림 갈래 세션과 겹치면 조각 하나에 10~20분이 걸리고 백그라운드로 넘어간 check가 메모리 부족으로 두 번 꺼졌다. 확인을 돌릴 때는 다른 갈래의 확인과 겹치지 않게 하는 편이 낫다.
