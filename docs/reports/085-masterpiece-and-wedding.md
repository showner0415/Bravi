# 보고서 085 — 연계 ⑨ 장인 시험 · ⑩ 혼사의 명예

- 계획 `docs/plans/085-masterpiece-and-wedding.md` v2 · 검토 2회(1회차 design REVISE D1 · tech REVISE T1 · T2 → 2회차 둘 다 APPROVE) · 결정 2430~2444
- 가지 `story-085`(공용 `stage6-content` `6758a94`에서) · 커밋 계획 v2 `c98836c` · 작업 0 `23a54a5` · C1 `5ec43b1` · C2(사다리 · 봇 인자) · C3(문서)

## 1. 한 일

- **⑨ 장인 시험 `masterpiece`** 46 · 51 · 58일차 — 의뢰인 루치아(견직 길드 도제) × 마르치아. 몸통 스침도(1단) → 받아 주기(2단) → 대련(5단). "낡은 작은 규칙"은 과부의 도제 조항(5장의 예고). 46일차가 마르치아의 실제 일정 첫 얼굴이다.
- **⑩ 혼사의 명예 `wedding`** 55 · 61 · 66일차 — 의뢰인 조반나. 마르치아 무장 해제(4단, 혼수 비단) → 로렌초 첫 피(신랑 큰아버지가 산 칼 — bravi의 원뜻을 첫 피로 끝냄) → 굴리엘모 모자(혼례 아침 문 앞 겨루기, `pair_hatter`의 둘째).
- **한 번뿐인 판** 63일차 `variants/draper_awning` — 에밀리오 × 로산나 첫 피(2320의 예비 하나).
- 도시 소식 둘(`masterpiece_clause` · `wedding_talk`, 4장 뒤 7 · 11일), 루치아 · 조반나의 인물 노트(갈래 `main`), 마르치아 · 굴리엘모 · 로렌초 · 에밀리오 · 로산나 노트 고침.
- **"돌진" 낱말 → "공격"**(`scripts/duel/duel_hud.gd` 26 · 27 · 849행 — BACKLOG 084-1 닫음).
- 봇 단계 열일곱(`mast*` · `wed*` · `awning*`).

바뀐 파일:
- 데이터(새): `data/commissions/chains/masterpiece_1~3.tres` · `wedding_1~3.tres` · `data/commissions/variants/draper_awning.tres` · `data/tales/` 일곱 · `data/days/day_46` · `51` · `55` · `58` · `61` · `63` · `66.tres` · `data/story/news/masterpiece_clause.tres` · `wedding_talk.tres`. 고침: `data/day_schedule.tres`.
- 코드: `scripts/duel/duel_hud.gd`(글 세 줄).
- 테스트 · 도구: `tests/chain_tests.gd` · `week2_frame_tests.gd` · `story_tables.gd` · `second_` · `third_` · `seventh_opponent_tests.gd` · `counter_art_tests.gd` · `stage_tests.gd` · `ui_shots.gd` · `verify.ps1` · 골든 `tests/golden/story_walk_100.txt` · `tale_walk_100.txt` · `tale_walk_100_nostory.txt` · `story_walk_500.txt`.
- 문서: `docs/story/characters.md` · `characters-audit.md` · `docs/DECISIONS.md` · `docs/rules/commissions.md` · `docs/BACKLOG.md` · `docs/HANDOFF_BOARDS.md`(판 S-R) · `docs/plans/074-story-expansion-roadmap.md` · `091-long-run-roadmap.md` · `docs/PROGRESS.md` · `CLAUDE.md` · `docs/HANDOFF.md`.

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

모두 verifier(차례표 `story-085`)가 돌렸다. 바탕 · 결과 파일은 `C:\godot\bravi-085-gold\`(v0 · v0b · v1 · v2 · v2b · v2c).

| 확인 | 결과 |
|---|---|
| V0 바탕 | 늘 해냄 `1-end` 68/180 38%, 반반 · 반반b `55-74` 4/60, UI 151, 골든 넷 복사 |
| 문 A | (68 + 4) / 180 = 40% — 지남 |
| V0b(데이터만) | 여섯 손의 `band` · `bandend` · `walkvia` 차 0, 늘 해냄 72/180 40%, 반반 · 반반b `55-74` 9/60 15%(+5) |
| V1 tests | 336/336(A 84 · B 87 · C 82 · D 83). 첫 돌림에서 T411이 `masterpiece_clause` 61자(1~60)로 걸려 57자로 줄인 뒤 D 83/83 |
| V1 골든 | 스모크 OK · OLD14 42 · nostory SAME · 이벤트 골든 OK 52 skipped 0 · `storygold100` · `storygold500` SAME(새로 쓴 뒤) · `golddays` 넷 모두 처음 다른 날 46, other 0 |
| V1 걷기 | 여섯 손 요약 줄이 V0b와 한 줄도 다르지 않음, `walkchain` 늘 해냄 masterpiece 46 → 58 · wedding 55 → 66, `storylong` OK(`bandact` 여섯 OK) |
| V1 UI | 151장, DIFF 17(`select*` 여덟 · `closing-ch4*` 셋 · `closing-ch5*` 여섯) — 새 sonnet 눈 판정 다섯 쌍 모두 받아들임(쪽 수 1/19 → 1/20, 장부 의뢰인 이름 · 다시 올 손님 수, 넘침 0) |
| V2 봇 | 아래 표 |
| V2″(C2 뒤) | tests 336/336(A 84 · B 87 · C 82 · D 83) · `storygold` · `storygold100` · `storygold500` SAME |

V2 봇 판(60판, `-Opening 3 -Nine`):

| 단계 | 단 | 수 | 띠 판정 |
|---|---|---|---|
| `mast1`(몸통 스침도) | 13 · 1 | 사다리 전(가운데 노림) 50.2초 · 100점 5(팔 스침 판당 1.28) → 몸통 노림 39.2초 · 100점 60 · 시간 초과 0 | 안(봇 인자 고침 뒤) |
| `mast1wrong` | 13 · 1 | 41.2초 · 100점 50 · 패배 10 | 수만 |
| `mast2`(받아 주기) | 13 · 2 | 69.6초 · 100점 60 · 먼저 댄 칼 0 | 안 |
| `mast2wrong` · `mast2rash` | 13 · 2 | 66.8초 · 100점 29 / 59.1초 · 100점 22(먼저 댄 칼 판당 0.85) | 수만 |
| `mast3`(대련) | 13 · 5 | 사다리 전 64.0초 → 회복 2 → 1 뒤 49.8초 · 조건 종료 60 | 안(사다리 한 걸음) |
| `mast3wrong` | 13 · 5 | 49.0초 · 조건 종료 40 · 패배 20 | 수만 |
| `wed1`(무장 해제) | 13 · 4 | 해냄 56 · 28.7초 · 패배 4 | 안(해냄 ≥ 48, 평균은 수만) |
| `wed1wrong` · `naive` · `low` | 13 · 4 | 해냄 56 · 56 · 57 | 수만(`wrong` · `naive`가 `wed1`과 같은 수 — BACKLOG 085-5) |
| `wed2`(첫 피) | 03 · 6 | 55.8초 · 100점 54 · 패배 6 | 안 |
| `wed2wrong` | 03 · 6 | 39.5초 · 100점 18 | 수만 |
| `wed3`(모자) | 07 · 6 | 71.2초 · 100점 60 | 안 |
| `wed3wrong` | 07 · 6 | 64.9초 · 100점 31 | 수만 |
| `awning`(첫 피) | 11 · 5 | 79.4초 · 100점 60 | 안(80에 0.6 남음) |
| `awningwrong` | 11 · 5 | 59.1초 · 100점 17 | 수만 |

걷기의 수: 늘 해냄 `1-end` 72/180 **40%**(한도에 꼭), 반반 · 반반b `55-74` **9/60 15%**(V0 + 5), 투영(+ 087 · 088 몫 7) 16/60 27%. `walkfoe,55-74` 상위 셋 — 반반 07 16 · 06 14 · 02/03 8, 반반b 07 15 · 06 14 · 02 9, 열쇠 거절 07 11 · 06 8 · 03 6(`walkfoesum` SAME). `walkgap` 늘 해냄 3 → 1 · 반반 13 → 9 · 반반b 13 → 8.

확인 못 한 것: 게임 창에서 손으로 치른 판(손맛 — 판 S-R, 사용자), 55일차 마르치아의 새 공격 둘이 한 판에서 읽히는지(봇으로는 못 봄). V2″ 뒤 UI는 다시 찍지 않았다(의뢰 칸 하나 — 연습 카드의 자세 회복 숫자 장만 달라질 수 있다).

## 3. 설계 문서와 다르게 구현한 부분과 이유

- **`mast1`의 봇 인자에 `-Counter thrust`를 더했다**(계획 2436은 `-Tier 1 -Meet mid`만). 본뜬 `lace3`은 스침 감점이 0이라 가운데 노림이 괜찮았지만, `masterpiece_1`은 v2 D1로 다른 부위 스침에 10을 깎는다. 가운데 노림 봇은 마르치아의 팔을 판당 1.28 스쳐 100점이 5뿐이었다. 스침 감점이 있는 다른 부위 판(`nino4` `-Counter hand` · `spice` `-Counter arm`)과 같은 꼴로 그 부위를 노리는 손으로 재었다. 의뢰 값은 0 변경.
- **`masterpiece_3` 사다리 한 걸음**: `opponent_recover_posture` 2 → 1(대련 띠 30~60초 밖 64.0초 → 49.8초). `usurer_exam`(같은 마르치아 대련, 084)은 2 그대로다.
- **`masterpiece_clause` 글을 줄임**: 61자 → 57자("말이 많다고 한다" → "말이 많다") — T411의 60자 한도.
- **반반 46일차에 굴리엘모가 둘**(`amends_leandro` 곁 이야기 + 꼬리 `draper_apron`) — 계획 V0b ③은 "있으면 메인에게". 새 판이 만든 겹침이 아니고 V0에 같은 꼴(곁 이야기 + 꼬리)이 넷 있어 받아들였다.
- `duel.md`는 고치지 않았다 — 맞받아 찌르기 절의 "돌진"은 모두 멧돼지의 공격 이름이고 도움말 글을 옮긴 줄이 없다(2442의 "그대로 두는 것").

## 4. 사용자가 결정해야 할 것

- **꼭 정해야 할 것은 없다.** 메인이 대신 고른 것: 2430(폭) · 2431(과부의 도제 조항 · 날) · 2432(첫 피를 가운데 판에 · 신랑 쪽 대리 = 로렌초) · 2433 · 2434(예비를 63일차에, 25%는 투영으로) · 2437(값 · 글 — 임시) · 2438 · 2441 · 2442(돌진 낱말을 이 계획 안에서) · 2444(085b를 088b에서 당김) · 위 3번의 셋.
- **판 S-R**(`docs/HANDOFF_BOARDS.md`, 막지 않음): 46일차 마르치아의 첫 얼굴 · 51일차 받아 주기 · 55일차 새 공격 둘 · 58일차 사다리 뒤 대련 · 61일차 로렌초 · 63 · 66일차 · 잦은 얼굴 · 소식 둘. 앞 판들(S-Q · S-D · S-L-1 · S-N 덧 · S-O · S-K-3 · S-M · S-L)도 여전히 사용자의 손을 기다린다.
- **085b 이미지**: 루치아 · 조반나 의뢰인 그림 — **2장 · 몫 4**(Codex `gpt-6.2-sol` · `high`). 돌리기 전 다시 알린다.

## 5. 다음 작업 제안

- **085b**(의뢰인 그림 둘 — 루치아 · 조반나, 080b · 083b의 꼴). 같은 번호의 덧계획이다. 다만 이 세션의 컨텍스트가 길어 HANDOFF를 "다음은 085b"로 두고 끊는다 — `/clear` 뒤 "계획 계속 진행해줘".
- 뒤로 넘기는 것: 087은 ⑪ · ⑫를 늘 해냄 손의 61일차 뒤에만(BACKLOG 085-2), 087 · 088이 반반 · 반반b `55-74` 25% 실측(085-3), 088 앞에 40% 한도를 다시 봄(085-2), 096이 마르치아의 `CROSSOVER` · `usurer_exam` 꼬리 문(085-4).
