# 계획 068b 보고 — 3장 「건너편의 장부」 (2026-11-30)

계획 `docs/plans/068b-chapter3.md` v2. 검토 2회: 1회차 v1 디자인 REVISE(D1 귀띔이 5 · 6단에서 거짓, D2 거절 끝 글이 장부 쪽을 공짜로 줌) · 기술 REVISE(T1 봇 단계 이름 `ledger*`가 049와 겹침) → v2, 2회차 둘 다 APPROVE. 최종 판정: APPROVE(2회). 커밋: 계획 `4314961`, C1 `428abcb`, C1b `9439999`, C2 `92dcdd9`, 그리고 문서 커밋(C3).

## 1. 한 일

실제 일정에 이야기 3장을 켰다. 게임 스크립트(`scripts/`)는 0줄이다.

- **3장 「건너편의 장부」**(id `ledger`): 문턱 평판 16 · 2장 뒤 해낸 일 2 · 날 6 · 뜸 2. 갈래는 `bent`(궂은일을 해내면 남는 `story.oath_bent`) → `base`.
  - 열쇠: 건너편 의뢰소 세라피나의 대련 × 세라피나(의뢰인이 곧 상대 — 무너진 그녀를 치지 않는다), 골목, 자세 3 · 1. 걸 것은 니노의 그날을 적은 장부 한 쪽(해냄만).
  - 곁: 젊은 백작 레안드로의 받아 주기 × 굴리엘모(3장 첫날 + 2), 광장, 받아냄 8 · 자세 6 · 3 · 감점 45, 보수 55.
  - 궂은일 `noble_baker` · `noble_ledger`에 `success_flags` 한 줄씩.
  - 끝 글 셋은 모두 바스티아노의 이름과 앞으로 가는 한 줄을 말한다(4장 070이 받는 꼴 — `story.done.ledger.…`).
- **새 파일**: `data/story/chapter_03.tres` · `data/tales/ledger_serafina.tres` · `amends_leandro.tres` · `data/commissions/story/ledger_serafina.tres` · `amends_leandro.tres`.
- **고친 것**
  - `data/day_schedule.tres`(이야기 둘 · 장 하나), `data/commissions/variants/noble_baker.tres` · `noble_ledger.tres`(`success_flags`).
  - 테스트: T257 · T258 새로, T233 · T243 · T247 · T250 ⑥ 고침, 목록 테스트 여덟 줄(fourth · seventh · second_opponent · counter_art · stage · client_line · reputation 등).
  - 도구: `tests/verify.ps1`(봇 단계 여덟), `tests/ui_shots.gd` · `run_ui_shots.ps1`(새 장 아홉), `tests/day_smoke.gd`(3장 다리), 저장 도구 · `tools/play-story-ch1.ps1`(`-Chapter 3` · `-Bent`), `tests/golden/story_walk_42.txt`(다시 씀).
  - 문서: `docs/DECISIONS.md` 1810~1823 · 1823a~l, `docs/rules/commissions.md` · `day-and-reputation.md` · `workflow.md`, `docs/BACKLOG.md` 068b-1~5(068-2 · 068-3을 닫음), `docs/HANDOFF_BOARDS.md`(판 S-H), `docs/PROGRESS.md`, `CLAUDE.md` · `docs/HANDOFF.md`(메인).

## 2. 확인한 것 / 못 한 것

확인한 것(verifier, V0 → V1 → V1′ → V2):

| 항목 | 결과 |
|---|---|
| 테스트 | **290/290**(조각 넷 88 · 51 · 73 · 78). V0은 288/288 |
| 스모크 | OK — 1 → 2 → 3장 다리 |
| 골든 | 이벤트 `OK 40`, `storygold` SAME(다시 쓴 뒤) |
| UI | SAME 114 · DIFF 3(`closing-ch2-*` 셋) · NEW 9. `storyfit` 27줄 · `counterfit` 53줄 모두 지남 |
| 지키는 봇 단계 | 열일곱이 바탕과 줄까지 같음 |
| 1 · 2장 견줌(1811) | sheath 51.6초 · hearing 55.9초 · market 73.2초, 모두 100점 60/60 — 066 · 068 보고서와 같다 |
| 저장 도구 | `-Chapter 3` · `-Chapter 3 -Bent` OK, 따로 둔 저장만 생김. `-Chapter 2 -Bent` · 영업 저장 경로는 거절 |

판(사다리 뒤): 대련 `sera3` 평균 50.7초 · 100점 60/60, `sera3tiers` 46.1 · 50.7 · 50.9초(띠 안). 곁 `amends` 73.5초 · 100점 60/60, `amendstiers` 72.2 · 73.5 · 74.8초. `amendsrash`만 100점 15판으로 띠(≤ 6) 밖이다(판 S-H-3).

걷기(실제 일정): 3장 첫날 늘 해냄 11 · 반반 13 · 반반(b) 14 · 열쇠 거절 17 — 띠 안. 1 · 2장 첫날은 068과 같다. 곁 첫날 13 · 15 · 16 · 19. 같은 날 같은 상대 `sameopp`는 always 1 · halfb 1(BACKLOG 068b-5).

글: 세라피나 · 굴리엘모의 귀띔이 각 상대 데이터(WHIFFED "물러섰다" · CLOSE_TELLS "붙었다 — 빠져라")와 맞다. 눈 판정 네 장(`closing-ch2-kept` · `closing-ch3-kept` · `closing-ch3-progress` · `counter-ch3-bent`) 모두 PASS.

못 한 것:
- 게임 창에서 손으로 3장을 플레이하지 않았다(playtester를 부르지 않았다 — 손맛 · 대련 판의 느낌은 사용자). `tools\play-story-ch1.ps1 -Chapter 3`으로 켜 볼 수 있다.
- V3(문서 커밋 `4f9ce9f` 뒤 한 번 더): 테스트 290/290(88 · 51 · 73 · 78) · 스모크 OK · storygold SAME(84줄) · UI SAME 126(V2 바탕과 DIFF 0 · NEW 0).

## 3. 설계와 다르게 한 곳

- 곁 의뢰 보수를 60 → 55로 낮췄다. T145("법정 대리 의뢰의 보수가 가장 크다")가 60과 같아져 걸렸다(계획의 "임시" 값).
- 곁 사다리: `blocks_needed` 10 → 8, 자세 7 · 3 → 6 · 3(두 걸음을 한 번에), `early_touch_penalty` 35 → 45. 첫 재기에서 88.4초(띠 > 80)이고 받아냄을 채우는 데 22초, 나머지 66초가 자세를 무너뜨리는 데 들어 첫 걸음만으로는 모자랄 것이 뻔해서.
- 감점의 한 걸음을 써도 `amendsrash`는 15판으로 띠 밖이다 — 고치지 않고 판 S-H-3 · BACKLOG 068b-3에 싣는다.
- `base` 갈래 문단을 메인이 다듬었다(디자인 2회차 비차단 제안 — 열쇠 사연의 문형과 겹쳐서).
- 첫 실행에서 `chapter_tests.gd` 파싱 오류 하나(상수 배열을 도는 변수의 `:=` 추론)를 메인이 한 줄 고쳤다.
- 기존 `noble_ledger` 사연의 "높이만 바꿔 찌르지"는 D1과 같은 문제지만 R05b가 고친 파일이라 건드리지 않았다(BACKLOG 068b-4).

## 4. 사용자가 결정해야 할 것

막는 결정 없음 — 판 S-H(나중에, `docs/HANDOFF_BOARDS.md`).

## 5. 다음 작업 제안

070(4장 — 칼 든 손 · 스침도 × 바스티아노, 니노). 번호가 바뀌므로 /clear 뒤.

규칙 세션(R05c · R06)에 알린 것(결정 1823 — R05c 가지 `r05c-impl`(`C:\godot\bravi-r05b`) · `r05c-data`(`C:\Users\shown\AppData\Local\Temp\bravi-R05c\c2`)):
- R05c에: 새 의뢰 둘이 T349 ④ 조건을 미리 지난다(세라피나 "물러" · 굴리엘모 "붙", "크게 휘두" 없음, 열쇠 한 문단 + 가장 긴 갈래 문단 280자 안). `verify.ps1`에 단계 여덟이 더해졌다. UI 장이 아홉 늘고 `closing-ch2-*` 셋이 바뀐다. R05c가 들면 `sheath` · `hearing` · `market`의 재기는 R05c 몫이다.
- R06에: 궂은일 두 파일에 `success_flags` 한 줄씩이 들어갔다. BACKLOG 046-3을 다루면 `story.oath_bent`의 뜻도 움직인다.
- 규칙 세션은 지금 떠 있지 않아 이 보고서와 HANDOFF로 알린다.

다른 작품의 인물 · 장면 · 이름을 옮기지 않았다.
