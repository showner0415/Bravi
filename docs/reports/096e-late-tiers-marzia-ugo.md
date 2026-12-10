# 보고서 096e — 늦은 단 ㄴ 첫째: 마르치아 6단 · 우고 6단과 그 까닭 (2026-12-10)

계획 `docs/plans/096e-late-tiers-marzia-ugo.md` v1, 결정 2606~2617. 가지 `story-096e`(= `story-096d2` e21df8b + 공용 `stage6-content` db303df 합침 `4f063bb`). 커밋: 계획 v1 `20e5bfd` · C1 `8d795e6` · C3(문서). C2(사다리)는 없다.
검토 1라운드: design 1회 APPROVE · tech 1회 APPROVE(차단 0, 비차단 제안 하나씩).

## 1. 한 일

- **마르치아 6단**(`data/opponents/opponent_13.tres`, 59일차부터 = `masterpiece_3` 58 + 1): 길 "열어 둔 물음" 둘(`qo3a` · `qo3b` — 허리로 묻는 맞받을 길의 짝, 빈틈만 0.55), 뿌리 `qa3_t6`, `tier_6`. 과녁 틀은 그대로라 답하는 손은 지금과 같고, 답하지 않고 채점까지 받은 손에게 짧은 틈이 남는다. 5단 걸음을 다시 씀 — 새 걸음 · 포즈 0, `load_steps` 56 → 60.
- **우고 6단**(`data/opponents/opponent_14.tres`, 79일차부터 = `relic_4` 78 + 1): 길 "버텨 서기" 둘(`st3a` · `st3b` — 세 걸음 빠지기에서 `withdraw`만 뺌, 빈틈 1.3 그대로), 뿌리 `sh_t6`, `tier_6`. `load_steps` 49 → 53. 버릇 · 밀치기 · 기본 공격 · 판정 칸 0줄.
- **까닭**(사본 없음): `chains/masterpiece_3` · `chains/relic_4` 정산 한마디 셋씩, 문 달린 되풀이 판 `variants/usurer_exam`(`knot.masterpiece`) · `variants/bet_hand`(`knot.relic`)의 첫 문단에 한 문장씩(버릇 귀띔 문장 바로 앞). 새 의뢰 · 사본 · 날 파일 0.
- **표 · 테스트**(`scripts/` 0줄, 새 테스트 ID 0): `tests/story_tables.gd`(`LATE_TIERS` 두 줄 — `ladder_max` 58 · 74), `tests/character_tests.gd`(T427 ③ `late_tier_problems`의 끝 인자 `ladder_max`, 기본 16), `thirteenth_` · `fourteenth_opponent_tests.gd`(6단 줄 · `LATE_MEET_NAME` · `STAND_NAME` · `WANT_STANDS` · 어김 단언 하나씩), `tests/verify.ps1`(`mast3*` `-Tier 5`).
- **골든**: `story_walk_100` · `story_walk_500` 다시 씀, 이벤트 골든 13 · 14 여덟 줄. `tale_walk_100` 둘 · OLD14 42일 셋은 그대로.
- **노트 둘**(`docs/story/characters.md`): 마르치아 · 우고 S1 〔판〕, 칼과 사연 줄에 늦은 단 하나.
- **문서(C3)**: `docs/DECISIONS.md`(계획 096e 절 · 실행 ①~⑦), `docs/rules/duel.md`(63 · 67 · 108행), `docs/story/characters-audit.md`, `docs/BACKLOG.md`(096e-1~3), `docs/HANDOFF_BOARDS.md`(볼 거리), 로드맵 091, `docs/PROGRESS.md`, `CLAUDE.md` 9장 한 구절, `docs/HANDOFF.md`(앞 문단은 `HANDOFF_HISTORY.md` 머리로).

## 2. 확인한 것 / 못 한 것

- **단 셈**(사다리 없음): 13 · 14 모두 길이 1.3 + 0.7 + 0.7 = 2.7초 · 타격 3 · 읽을 양 묶음 +14. 빈틈 13은 0.55(맞받을 길의 상한) · 14는 1.3. 예비 1.3초 그대로.
- **글자 수**: 정산 한마디 `masterpiece_3` 해냄 55 · 못 해냄 55 · 부분 48, `relic_4` 해냄 53 · 못 해냄 53 · 부분 54(상한 56). 사연(전체 / 첫 문단) `usurer_exam` 246 / 162 · `bet_hand` 226 / 144(T117 안), 첫 문단 끝 문장은 버릇 귀띔 그대로.
- **확인 ①**(트리 `cd693f4`, `check.ps1 -Turn story-096e -Budget 450 -Bots …`, 두 조각): fast 397(A 79 · B 98 · C 85 · D 135) · stats 9 ALL PASS · smoke · counter · `storygold`(OLD14) OK · 상대 찍기 57 · 패턴 찍기 125 · UI 156 바탕과 같음. `fail:`은 `storygold100` 하나(다시 쓰기 전 — 기대한 것).
- **V1 걷기**(`always,half,halfb`): 여섯 갈래 줄 325, 다름 0.
- **V1 골든**: 넷 쓰기 `RESULT: OK`. `golden_day_diff -MinDay 59` → OK — `story_walk_100` 처음 다른 날 80 · 마지막 98(키 9) · `story_walk_500` 처음 80 · 마지막 500(키 181), 다른 칸(other) 0. `tale_walk_100` · `_nostory`는 바뀌지 않음. 이벤트 골든: 쓰기 전 건너뜀 여덟이 모두 13 · 14 → 쓰기 → `EVENT DIGEST OK 56 skipped 0`. `git status`의 골든은 셋(`event_digest` · `story_walk_100` · `story_walk_500`), OLD14 셋 없음.
- **V2 봇 표**(V0 → 새, 판 60 · `tier*`는 판 20, 띠 2613):

| 단계 | 줄 | 평균 판 길이(초) | 시간 초과 | 100점 | 판당 수 | 띠 |
|---|---|---|---|---|---|---|
| `tierclean` | 13 | 93.6 → 102.2 | 1 → 2 | — | 열어 둔 1.30 | 안 |
| `tierclean` | 14 | 90.8 → 79.6 | 0 → 0 | — | 버텨 1.40 | 안 |
| `tierwrong` | 13 | 70.8 → 72.1 | 0 → 0 | — | 열어 둔 1.10 | 안 |
| `tierwrong` | 14 | 76.5 → 69.3 | 0 → 0 | — | 버텨 1.10 | 안 |
| `exam`(`usurer_exam`) | 13 | 64.0 → 59.4 | 0 → 0 | 60 → 60 | 열어 둔 1.10 | 안 |
| `examwrong` | 13 | 58.1 → 59.4 | 0 → 0 | 30 → 38 | 열어 둔 1.15 | 안 |
| `examblock` | 13 | 82.9 → 93.0 | 0 → 2 | 60 → 58 | 열어 둔 1.42 | 안 |
| `ugobet`(`bet_hand`) | 14 | 66.7 → 66.3 | 0 → 0 | 60 → 60 | 버텨 1.37 | 안 |
| `ugobetwrong` | 14 | 60.8 → 59.3 | 0 → 0 | 35 → 31 | 버텨 1.22 | 안 |
| `mast3` · `mast3wrong` | 13(5단) | V0과 같음(걸린 초 줄 `SECS`만 다름) | | | | 안 |

  `tierwrong`의 승은 13이 6 → 3 · 14가 8 → 9, `examwrong`의 패배는 30 → 22. 무른 쪽 볼 거리(2613 — `examblock`이 크게 쉬워짐)는 걸리지 않았고, 오히려 `examblock`이 띠 안에서 길어졌다(BACKLOG 096e-3).
- **P1**(sonnet 눈 판정, 13 · 14의 5 · 6단 패턴 찍기 — `PATTERN SHOTS OK` 43 · 33 · 34 · 28): ㉠~㉣ OK. 곁에서 본 것: 빠지기 꺾쇠는 위를 향한 겹 ^ 꼴(계획 글의 "아래 꺾쇠"와 방향이 다르나 있고 없음은 분명), 14 6단 `st3a`(왼 위 시작)의 1번 고리가 좌상단 HUD 패널 위에 얹히고 3번 고리가 "내 자세" 패널 가장자리에 걸림(읽는 데 지장 없음).
- **확인 ③**: C3 문서 트리의 `check.ps1` OK. `-Full`은 096e 묶음의 마지막 덧계획(096e3) 뒤.
- **못 한 것**: 창에서의 플레이(playtester 0 — 계획대로), 마르치아 6단 빈틈 0.55의 코어 단언(BACKLOG 096e-2), 버텨 서기의 "자리의 대가"(096d2-3과 같은 틈), 손맛(볼 거리).

## 3. 계획과 다르게 한 것

- **`relic_4` 부분 줄**(design 검토 제안): 함을 지는 대목을 살렸다 — "칼은 떨궜는데 피를 봤습니다. 함은 지더군요. 덜겠습니다. 치고도 물러서지 않는 칼을 섞겠답니다."(54자).
- **코어 단언은 넣지 않음**(tech 검토 제안): `_measure_tier`가 맞받는 봇에 묶여 새 도우미가 필요해 BACKLOG 096e-2로.
- **골든은 넷이 아니라 둘만 바뀜**: `tale_walk_100` · `_nostory`는 다시 써도 바이트까지 같다. 처음 다른 날은 80(계획의 기대 "79 언저리" 안).
- **가지를 낼 때 공용(db303df)을 먼저 받음**: HANDOFF는 `story-096d2`에서 바로 내라고 했다 — 사운드 · UI가 든 공용 위에서 만들어 뒤의 합침을 줄이려고 메인이 골랐다(합침 `4f063bb`, 충돌 셋).
- **합친 트리만의 확인**은 UI 156장을 뺀 전부 OK(트리 `5e66df1`)에서 끊고 확인 ①(전체가 돎)이 대신했다.
- 테스트 함수 손댐은 계획대로다(2612 — `character_tests.gd`의 `ladder_max`, 13 · 14 테스트의 갈래. 지우거나 느슨하게 한 단언 0).
- duel.md 106행에는 마르치아 · 우고가 없어 단 날 구절은 108행의 문답 · 길목 지키기 괄호에 넣었다(2616의 "또는 108").

## 4. 사용자가 결정해야 할 것

- 없다(막는 물음 0). 볼 거리는 `docs/HANDOFF_BOARDS.md` "096e가 더한 볼 거리" — 열어 둔 물음의 짧은 틈이 덤으로 느껴지는지, 버텨 서기가 결로 느껴지는지(굴리엘모의 선 채 찍기와 겹치지 않는지), 정산 귀띔과 꼬리 첫 문단이 단을 납득시키는지.

## 5. 다음 작업 제안

- 096e2(12 페루초 · 05 아고스티노의 늦은 단 — 같은 번호의 덧계획, 걸림은 BACKLOG 096e-1), 그 뒤 096e3(08 코르넬리아 · 11 로산나) → `-Full`.
- 덧걸음: 마르치아 6단의 코어 단언(096e-2).

라운드 수 1 · 최종 판정: design APPROVE · tech APPROVE.
