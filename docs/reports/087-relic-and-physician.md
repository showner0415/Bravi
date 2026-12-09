# 보고서 087 — 연계 ⑪ 순례자와 성유물 · ⑫ 역병 뒤의 의사

- 계획 `docs/plans/087-relic-and-physician.md` v2 · 검토 2회(1회차 design REVISE D1 · tech REVISE T1 · T2 → 2회차 둘 다 APPROVE, 새 차단 0) · 결정 2505~2518
- 가지 `story-087`(공용 `stage6-content`에서) · 커밋 계획 v2 `2674fbe` · 작업 0 `694a9e1` · C1 `95a7503` · C1c `dae95ef` · C3(문서). C2는 사다리를 안 밟아 없다.

## 1. 한 일

- **⑪ 순례자와 성유물 `relic`** 62 · 67 · 73 · 78일차 — 의뢰인 베네데토(산골 성당의 함을 지고 큰 성지로 가는 순례자). 우고 첫 피(1단, 우고의 첫 얼굴) → 멧돼지 받아 주기(4단) → 로산나 몸통 유효타만 → 우고 무장 해제(5단). 끝 판의 놀라움은 결과와 상관없이 선다(칼이 떨어지든 아니든 우고는 함을 진다).
- **⑫ 역병 뒤의 의사 `physician`** 64 · 69 · 74일차 — 의뢰인 타데오. 페루초 대련(5단) → 우고 몸통 스침도(3단) → 아고스티노 첫 피. 맞서는 쪽은 이름 없는 조합 원로가 제 돈으로 산 대리다(조합이 판을 열지 않음).
- **한 번뿐인 판** 72일차 `variants/customs_dice` — 노름꾼 가스파로 × 코르넬리아 첫 피(2509의 예비 하나, 계획은 71일차).
- 도시 소식 둘(`pilgrim_road` · `physician_queue`), 인물 노트(베네데토 · 타데오 새로 + 우고 · 멧돼지 · 로산나 · 페루초 · 아고스티노 · 코르넬리아 · 가스파로 고침). 새 그림 · 상대 · 판정 · `scripts/` 0줄.
- 봇 단계 셋(`relic2` · `relic4` · `phys1`).

바뀐 파일:
- 데이터(새): `data/commissions/chains/relic_1~4.tres` · `physician_1~3.tres` · `data/commissions/variants/customs_dice.tres` · `data/tales/` 여덟 · `data/days/day_62` · `64` · `67` · `69` · `72` · `73` · `74` · `78.tres` · `data/story/news/pilgrim_road.tres` · `physician_queue.tres`. 고침: `data/day_schedule.tres`.
- 테스트 · 도구: `tests/score_script_tests.gd`(T490 줄 18 → 34) · `chain_tests.gd` · `week2_frame_tests.gd` · `story_tables.gd` · 상대별 명단(`second` · `fifth` · `eighth` · `ninth_opponent_tests.gd`) · `counter_art_tests.gd` · `stage_tests.gd` · `verify.ps1` · 골든 `tests/golden/story_walk_100.txt` · `tale_walk_100.txt` · `tale_walk_100_nostory.txt` · `story_walk_500.txt`.
- 문서: `docs/story/characters.md` · `characters-audit.md` · `docs/DECISIONS.md` · `docs/BACKLOG.md` · `docs/HANDOFF_BOARDS.md`(판 S-T) · `docs/plans/074-story-expansion-roadmap.md` · `091-long-run-roadmap.md` · `docs/rules/commissions.md` · `docs/PROGRESS.md` · `CLAUDE.md` · `docs/HANDOFF.md`.

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

걷기 · 골든 쓰기는 verifier(차례 `story-087`, 바탕 `C:\godot\bravi-087-gold\`의 `c0` · `c1a` · `v1a2`), 자동 확인은 메인이 check.ps1을 전경으로.

| 확인 | 결과 |
|---|---|
| V0 바탕 | 늘 해냄 `1-end` 72/180 40%, 반반 · 반반b `55-74` 9/60 |
| V0b(데이터만) | 늘 해냄 72/180 그대로, **반반 · 반반b 16/60 27%**(BACKLOG 085-3 닫힘), 반반 손만 5장 첫날 76 → 78 · 엔딩 79 → 81(3번 · BACKLOG 087-5) |
| 걷기 | `walkchain` 여섯 손 모두 relic 첫 판 62 · 매듭 78, physician 64 · 74. 62일차 앞 셋에 `relic_1`, 같은 날 앞 셋에 같은 상대 둘 0건. 참고 `1-98` 75/294 → 83/294 |
| C1 트리 `95a7503` | T406 ④ FAIL → 날 옮김(2번) → 골든 넷 다시 쓰기(`golden_day_diff -MinDay 62` 처음 다른 날 62 · other 0) → 빠른 층 272 ALL PASS · `storygold` 42 · `storygold100` OK · UI 71 SAME · `-Long` OK(`storygold500` · `storylong`) |
| C1c 트리 `dae95ef`(= -Full) | 테스트 350(빠른 341 + 통계 9) ALL PASS · 스모크 · 카운터 23 · `storygold` 42 · 100 · 상대 57 · 패턴 125 · UI 152 SAME — **087의 마지막 믿는 바탕** |
| UI 눈 판정 | 71 · 152장 모두 바탕과 SAME이라 돌리지 않음 |

봇 판(60판, `-Opening 3 -Nine`, 띠 (가) — 076 2081):

| 단계 | 상대 · 단 | 수 | 띠 판정 |
|---|---|---|---|
| `relic2`(받아 주기) | 09 · 4 | 73.4초 · 조건 종료 60 · 100점 60 · 받아냄 채운 시각 15.7초 · 먼저 댄 칼 0 · 연속 막힘 반응 판당 6.30 | 안 |
| `relic4`(무장 해제) | 14 · 5 | 해냄 57 · 27.8초 · 패배 3 · 받아넘긴 틈 판당 5.95 | 안(해냄 ≥ 48, 평균은 수만 — `wed1` 28.7과 같은 읽기) |
| `phys1`(대련) | 12 · 5 | 74.6초 · 조건 종료 60 · 100점 60 · 무너뜨림 판당 3.00 · 송곳 가림 판당 3.62 | 안 |

걷기의 수: 늘 해냄 `1-end` 72/180 **40%**(그대로), 반반 · 반반b `55-74` **16/60 27%**. `walkfoe,<손>,55-74` 상위 셋 — 반반 07 14 · 06 12 · 01 8, 반반b 07 14 · 06 12 · 03 8, 열쇠 거절 07 11 · 06 7 · 03 6.

확인 못 한 것: 게임 창에서 손으로 치른 판(손맛 — 판 S-T, 사용자) · playtester(부르지 않음 — 화면 코드 0줄) · 판 S-T의 물음 전부. 우고 2~5단 연습 도움말의 버릇 줄 잘림(BACKLOG 086c-2)이 이제 일정의 판(69 · 78일차)에 닿는다 — 그대로.

## 3. 설계 문서와 다르게 구현한 부분과 이유

- **`customs_dice` 71 → 72일차**(메인의 고름): 계획 2509는 71(t1 − `throw_bet`)이지만 `throw_bet`을 빼면 `sister_hat`과 `feather_cut`이 같은 틀로 이웃해 T406 ④가 걸리고, 차례를 바꾸면 T409 ⑤가 걸린다. 72(t2 − `bet_head`)는 이웃 같은 틀 0 · 앞 셋 상대 다름 · 창 안. `day_71.tres` → `day_72.tres`, 이야기 `from_day` · `ONE_OFFS` · 노트 두 줄도 72. `HEADS_FILLED_END` 78 그대로(머리 없는 줄 70~71 · 75~77).
- **반반 손만 5장이 이틀 늦음**(76 → 78, 엔딩 79 → 81): 새 판을 반만 해내는 손의 평판이 깎여 5장 문이 늦다(74~75일차 날마다 줄의 별 칸 4 → 2). band(60~85) 안이고 `walkvia`는 같아 받아들였다(BACKLOG 087-5).
- 계획 2514에 빠진 `tests/ninth_opponent_tests.gd`의 멧돼지 의뢰 명단 단언을 작업 0에서 찾아 `["relic_2.tres","boar_drive.tres"]`로 고쳤다.
- `data/day_schedule.tres` 머리 줄 `load_steps=170format=3`(C1a 구현자의 띄어쓰기 빠짐)을 `170 format=3`으로.
- `tests/verify.ps1`의 줄 거름: `relic2`는 `habit,` 줄도 찍도록 따로, `phys1`은 `mast1` · `mast3`의 줄, `relic4`는 `wed1`의 줄.
- 계획 근거의 장 첫날 수(36행)는 085 무렵의 값이라 V0과 달랐다 — 판정은 V0 대비라 영향 없음.
- 사다리(C2) 안 밟음 — 봇 셋이 모두 띠 안.

## 4. 사용자가 결정해야 할 것

- **꼭 정해야 할 것은 없다.** 메인이 대신 고른 것: 2505(폭) · 2506 · 2507(원로의 이름 없음 · 제 돈으로) · 2508(우고 62 · 69 · 78) · 2509(예비 하나 — 날 72) · 2511(값 · 글 — 임시) · 2512(소식 둘 — 늘 해냄 손은 못 봄) · 2518(087b를 당김) · 위 3번의 반반 손 이틀 늦음.
- **판 S-T**(`docs/HANDOFF_BOARDS.md`, 막지 않음): 62일차 우고 첫 얼굴 · 64일차 페루초 대련 · 67일차 멧돼지 받아 주기 · 69일차 우고 몸통 · 72일차 가스파로 판(`count_toll`과 겹쳐 느껴지는가) · 73일차 로산나 · 74일차 아고스티노 · 78일차 우고 무장 해제 · 우고가 열엿새에 셋 · 놀라움 둘이 읽히는가. 앞 판들(S-R · S-Q · S-D · S-L-1 · S-K-3 등)도 사용자의 손을 기다린다.
- **087b 이미지**: 베네데토 · 타데오 의뢰인 그림 — **2장 · 몫 4**(Codex `gpt-6.2-sol` · `high`). 돌리기 전 다시 알린다.

## 5. 다음 작업 제안

- **087b**(의뢰인 그림 둘 — 베네데토 · 타데오, 080b · 083b · 085b의 꼴). 같은 번호의 덧계획이다. 믿는 바탕은 C1c `dae95ef`이고, 087b가 그림 · 그림 표를 바꾸므로 HANDOFF를 "다음은 096"으로 고치는 커밋 앞에 `check.ps1 -Full`을 OK까지.
- 뒤로 넘기는 것: 087-1(늦은 손에게만 서는 소식 — 2막 장 뒤로), 087-2(`customs_dice` ↔ `count_toll`), 087-3(072의 증인 줄 `knot.physician`), 087-4(096 — 우고 `CROSSOVER` · `bet_hand` 꼬리 문 `knot.relic`), 087-5(반반 손 5장 이틀 늦음 — 088 · 096이 반반 창을 더 채우면 다시), 088 앞에 40% 한도(085-2).
