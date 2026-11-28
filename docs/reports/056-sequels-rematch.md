# 보고서 056: 속편과 재대결 I — 세라피나의 도전장 · 고른 편을 따라 오는 손님 · 넬라의 손등 · 연습 카드의 자세 칸

- 계획: `docs/plans/056-sequels-rematch.md` v2.1. 2주차 콘텐츠 묶음(052)의 056 줄. 새 의뢰 넷(합 18 → 22)과 연습 카드의 자세 칸, 2부로 세라피나의 의뢰인 그림 한 장. 새 조건 · 새 규칙 · 새 플래그는 0이고 게임 코드는 `scripts/commission/commission_select.gd` 하나다.
- 일하는 방식: 그 세션에서는 묻지 않고 이어 갔고, 사용자가 고를 것(판돈, 고른 편의 사람, 띠 · 사다리, 그림의 길, 분봉을 뺀 것)을 메인이 대신 골랐다(사용자 위임 2026-11-27). 대신 고른 것은 4번과 `docs/DECISIONS.md`의 056 절.
- 검토: 2회. 1회차 디자인 REVISE(D1 — 분봉 받아 주기 × 아고스티노의 손이 데이터로 서지 않음) · 기술 REVISE(T1 합치기 전 수 · T2 헤드리스 찍기 길) → v2. 2회차 디자인 REVISE(D1 미해결 — 상대를 굴리엘모로 바꿨으나 그는 멀리에서 1.5초 뒤 스스로 다가와 "따라 들어가 받는" 손이 서지 않음) · 기술 REVISE(T1 · T2 해소, T3 신규 — 같은 근거) → 메인이 분봉을 빼 057로 넘김(v2.1, 사용자 위임, 셋째 검토 없음). 나머지는 2회차에서 차단이 없었다.
- 상태(2026-11-29): 1부(커밋 5962364) 끝, 2부(세라피나의 그림) 끝, 문서 끝. 확인은 2번(2부의 V4는 아래 칸).

## 1. 한 일

- **의뢰 넷**(`data/commissions/variants/`): A `proxy_challenge`(세라피나 → 세라피나, 첫 피 기본값, 광장, 판돈 0 / +5 / −2 / 이김 +2, 흥정 없음, 상대 3단) · B `return_hatter`(베아트리체 → 브루노 5단, 대련, `requires_flags = ["sided_hatter"]`) · C `return_baker`(굴리엘모 → 브루노 5단, 첫 피, `requires_flags = ["sided_baker"]`) · E `washer_hand`(넬라 → 바르톨로 6단, 칼 든 손 · 스침도 — 감점 10 · 30, `requires_flags = ["washer_done"]`). 새 플래그 0, `sets_flags` · `excluded_flags` 비움. 하루 목록에는 넣지 않았다(055 · 059).
- **연습 카드의 자세 칸**(BACKLOG 043-3): 카드 첫 줄 오른쪽에 "자세 N · 되찾음 M"(그 판에서 쓰는 값, 의뢰가 바꾼 값은 강조색, 툴팁), 정적 함수 `posture_note`, 컨테이너 `CommissionCardHead`.
- **봇 통계**: 받아치기 칸 `hand`(`-Counter hand`)와 `verify.ps1 -Stats`의 열 단계 열 개. `duel_bots.gd`는 고치지 않았다.
- **사다리**(결정 891a~891d): 도전장 · 빵 줄 자세 0 · 0 → 6 · 3, 모자 셋 되찾음 3 → 1, 손등 7 · 3 그대로.
- **2부**: 세라피나의 의뢰인 그림 한 장(C1a, 쓴 장 1 / 몫 2, 다시 그리기 0). `basis/client-serafina.png` · `assets/art/clients/serafina.png`(+ `.import`) · README · MANIFEST 줄, `proxy_challenge`의 `client_portrait`(`load_steps` 8). T77 `PORTRAITS` · `NO_PORTRAIT` 빈 목록, T167 ③에 serafina, `client_shots.gd` 한 장, `run_client_shots.ps1`의 `$count` 11, T168 ①을 serafina로 조임. 기록은 `docs/style/GENERATION.md` "계획 056", 판정은 DECISIONS 888a~888e.
- **테스트**: 새 T168~T172(`tests/sequel_tests.gd` · `tests/practice_screen_tests.gd`), 기존 표의 손 줄(T77 · T72 · T59 · T37 · T78 · reputation · fourth 등). 합 184 → **189**.
- **문서**: `docs/DECISIONS.md` 056 절(결정 879~896, 실행 줄 891a~891d · 894a · 894b, 888a~888e), `CLAUDE.md` 4장(`opponent_posture_max` · `TARGET_PART`) · 5장 · 6장(도전장의 판돈) · 9장(056 줄), `docs/HANDOFF.md`(머리 · 1번 · 3번 판 W2-E), `docs/BACKLOG.md`(043-3 · 048-2 · 049-4 닫음, 054-1 · 054-2에 "057(056은 받지 않았다)", 056-1~5), 계획의 머리 한 줄.

바뀐 저장소 파일: `CLAUDE.md`, `assets/MANIFEST.md`, `assets/art/clients/serafina.png`(+ `.import`), `data/commissions/variants/proxy_challenge.tres` · `return_hatter.tres` · `return_baker.tres` · `washer_hand.tres`, `docs/BACKLOG.md`, `docs/DECISIONS.md`, `docs/HANDOFF.md`, `docs/plans/056-sequels-rematch.md`, `docs/reports/056-sequels-rematch.md`, `docs/style/GENERATION.md`, `docs/style/STYLE_SPEC.md`, `docs/style/basis/README.md` · `client-serafina.png`, `docs/style/prompts/056-C1a-client-serafina.txt`, `docs/style/samples/056-client-serafina.html`, `scripts/commission/commission_select.gd`, `tests/sequel_tests.gd`(+ `.uid`) · `practice_screen_tests.gd` · `counter_art_tests.gd` · `client_shots.gd` · `run_client_shots.ps1` · `run_ui_shots.ps1` · `ui_shots.gd` · `verify.ps1` · `run_duel_stats.ps1` · `duel_stats.gd` · `run_tests.gd` 외 기존 표의 테스트 몇 개.

**글자 수**(`.tres`에서 셌다): 사연 A 212 · B 219 · C 176 · E 185(한계 280, 문단 둘). 정산 글(해냄 · 부분 · 못 해냄 · 돌려보냄)은 모두 48 이하(한계 56), 흥정 글은 모두 41 이하(한계 44), A는 흥정 글 없음.

**장**: UI 찍기 다섯 장(네 의뢰의 카운터 장과 연습 카드 `select-posture`), 의뢰인 찍기 열한 장(세라피나 한 장 더).

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

메인은 Godot · 테스트를 돌리지 않는다. 확인은 verifier가 공용 차례표로 돌렸다.

**V1 · V3 (1부)**

| 확인 | 결과 |
|---|---|
| 테스트 | 처음 188/189 — T172 ②가 실패. 카드 머리 줄 이름 `CommissionHead`가 목록 머리 줄(`"%sHead" % "Commission"`)과 부딪혔다 → `CommissionCardHead`로 고친 뒤 30/30, 합 **189/189**(결정 894a) |
| 이벤트 골든 | OK 32 skipped 0 |
| smoke | OK |
| UI 찍기 | UI SHOTS OK 51(V3 — 새 다섯 장을 메인이 봤다: 네 카운터 장의 글이 말풍선 안, `select-posture`의 "자세 3 · 되찾음 3" 강조색, 왼쪽 글 잘림 없음) |
| V0 | 다시 재기 — 다른 줄 0(`%TEMP%\bravi-056\before.txt` · `after-tools.txt`) |

**V2 — 봇 통계(60판, 띠는 계획 `재는 길과 띠`)**

| 단계 | 첫 바퀴(값 그대로) | 한 걸음 | 두 걸음 |
|---|---|---|---|
| 도전장 `challenge` | 69.4초 · 시간 초과 5 · 100점 55 | 53.0초 · 100점 60 | 45.9초 · 100점 60 · 시간 초과 0 |
| `challengewrong` | 조건 종료 15 · 패배 43 | 조건 종료 27 | 조건 종료 32 · 패배 28 · 시간 초과 0 |
| `challengearm`(기록) | 41.1초 · 팔 둔함 300 | 32.4초 · 팔 둔함 240 | 24.7초 · 팔 둔함 180 |
| 모자 셋 `returnhat` | 82.4초 · 시간 초과 25 · 조건 종료 35 | 68.3초 · 시간 초과 4 · 조건 종료 56 | 53.8초 · 시간 초과 1 · 조건 종료 59 |
| `returnhatwrong` | 시간 초과 15 · 조건 종료 8 | 조건 종료 16 · 시간 초과 6 | 조건 종료 30 · 패배 28 · 시간 초과 2 |
| 빵 줄 `returnbake` | 77.8초 · 시간 초과 18 · 100점 42 | 64.7초 · 100점 58 | 56.5초 · 100점 60 |
| `returnbakewrong` | 조건 종료 12 | 조건 종료 21 · 시간 초과 8 | 조건 종료 34 · 시간 초과 2 |
| 손등 `washhand` | 45.0초 · 100점 60 · 지정 부위 밖 스침 판 0 | (고치지 않음) | |
| `washhandwrong` | 49.1초 · 조건 종료 37 | | |
| `washhandnaive`(증거) | 67.3초 · 100점 0 · 평균 충족도 34.5 · 몸통 스침 5.53 · 몸통 밖 스침 판 60 | | |

- 사다리: 도전장 · 빵 줄은 자세 0 · 0 → 7 · 3 → 6 · 3, 모자 셋은 되찾음 3 → 2 → 1, 두 걸음 뒤 **모든 띠 안**(`challengewrong` 조건 종료 32, `returnhatwrong` 시간 초과 2 등). 손등은 첫 바퀴가 이미 띠 안이라 7 · 3 그대로.
- (마): `washhandnaive`는 평균 충족도 34.5 · 100점 0으로 `washhand`(100점 60)와 차가 크고, `washhand`의 지정 부위 밖 스침 판은 0 — 옷을 베는 봇은 점수를 잃고 손을 노리는 봇만 해낸다.
- (바)의 기록: `challenge`(두 걸음 뒤) routes — 층층 찌르기 길 314(판당 5.2) · 겹찌르기, effects{팔 둔함 0 · 다리 덤 씀 0 · 머리 스침 0}(mid 받아치기는 몸통). `challengearm`은 팔 둔함 180 · 판당 패턴 3.8 · 24.7초 — 팔을 스치면 판이 절반으로 준다(R02b의 고름).
- 확인 못 한 것: 게임 창에서 네 의뢰가 카운터로 미끄러져 들어오는 모습, 정산 화면, 말투(판 W2-E에서 사용자가 본다). 하루에서의 흐름은 059 뒤에야 볼 수 있다.

**V4 (2부 — 세라피나의 의뢰인 그림을 건 뒤, verifier 2026-11-29)**: 창 길만 썼다(헤드리스 찍기는 054 전부터 돌지 않는다 — BACKLOG 054-2).

- 가져오기 포함 `counter_art_tests,stage6_tests` **3/3**(가져오기 오류 0, T77의 `NO_PORTRAIT` 빈 목록, T167 ③의 틀 — serafina 포함). T167의 INFO는 `cornelia.png` 하나만 남았다.
- `sequel_tests` **4/4**(T168 ①이 이제 `serafina.png`만 받는다). `client_line … eighth_opponent` 조각 **32/32**.
- `run_client_shots.ps1 -Shots %TEMP%\bravi-056\clients` → **RESULT OK**(CLIENT SHOTS OK 11, 1280×720, 오류 0). `portrait,` 열한 줄 모두 `80,120,300,450`(`counter-serafina` 포함).
- `verify.ps1 -Only ui -Shots %TEMP%\bravi-056\ui2` → **UI SHOTS OK 51**. 메인이 `ui2\ui\counter-proxy-challenge.png`를 봤다(판 C2): 세라피나가 이름 아래 틀 안에 서고 말풍선과 겹치지 않는다.
- `assets/art/clients/serafina.png.import`에 `uid=`(가져오기가 더했다)와 `mipmaps/generate=false`.
- 2부를 더한 뒤의 테스트 합은 1부와 같다(**189** — 2부는 새 테스트가 없고 기존 단정을 조였다).

## 3. 설계 문서와 다르게 구현한 부분과 이유

- **속편 둘이 하나(E 넬라)가 되고 체칠리아의 속편은 057로 넘어갔다**(052의 "056 속편 둘"과 다르다). 받아 주기 × 아고스티노(v1) · × 굴리엘모(v2) 모두 받는 마디가 그 상대의 검술을 쓰지 않아 손이 서지 않았다(결정 884). 2회 검토 상한에 걸려 메인이 분봉을 빼서 갈음했다. 052 바닥의 "1주차 의뢰인의 속편 4개 이상"은 057이 셋 이상(체칠리아 포함)을 세워야 찬다. 이 갈음은 사용자가 다시 열 수 있다(판 W2-E).
- **넬라의 판이 스침도다.** 052의 "스침도 보는 의뢰는 드물게"의 셋째이고, 칼 든 손은 R02b 뒤로 효과가 없어 팔 둔함 · 다리 덤을 버리고 한 칸만 치는 판이다(결정 885). 띠의 100점은 48로 두었으나(칼 든 손은 베기라 늦을 수 있다) 실제로는 60이었다.
- **의뢰 수는 22**다. 052의 28에는 057이 여섯 이상을 더해야 닿는다(결정 895).
- **A의 무대는 광장**이다(v2의 안뜰을 v2.1에서 되돌림 — D가 빠져 까닭이 사라졌다, 결정 881).
- **카드 머리 줄의 이름**: 계획의 `CommissionHead`는 목록 머리 줄과 부딪혀 `CommissionCardHead`가 되었다(결정 894a).
- **사다리의 값**: 도전장 · 빵 줄은 두 걸음(6 · 3)까지 밟았고, 모자 셋은 되찾음 3 → 1(대련의 3 · 1)이다. 값은 `.tres`의 의뢰 칸뿐이다(상대 파일은 그대로, 골든 32줄 같음).

## 4. 사용자가 결정해야 할 것

없다 — 메인이 대신 골랐다(사용자 위임 2026-11-27). 손 · 눈이 있어야 아는 것은 **판 W2-E**(HANDOFF 3번, W2-E-1~8 — W2-E-4는 분봉이라 057의 판이 받는다)에 모았다: 세라피나의 도전장(판돈 크기 · 흥정 없음 · 팔 · 다리 · 머리를 고르는 맛), 그녀의 그림, 고른 편을 따라 오는 손님, 넬라의 손등(스침도 · 한 칸), 연습 카드의 자세 칸(카운터에도 있어야 하나 — BACKLOG 056-1), 말투 넷, 수.

## 5. 다음 작업 제안

- 052의 차례대로 **057(속편과 재대결 II)**: 체칠리아의 속편 하나(계획 056 "057로 넘기는 기록"이 출발점 — 받아 주기로는 남은 상대가 없으니 조건을 바꾸는 길부터), 코르넬리아의 의뢰 둘과 그림 걸기(T167의 INFO가 사라진다), 묶음의 의뢰 수 28, 815의 새 플래그 둘.
- 057이 함께 받는 BACKLOG: 054-1(재는 도구를 저장소로) · 054-2(찍기의 헤드리스 길) · 056-5(체칠리아의 속편) · 056-6(코르넬리아 등 그림의 닫힌 틈의 바탕 회색).
- 059가 넷을 날에 앉힌다(8일차 B · C, 9일차 A, 10일차 E 초안). 앉히면 T168 ④("하루 목록에 없다")를 뒤집고, 매주 오는 손님(056-3)과 스침도 판의 자리도 정한다.

라운드 2 · 최종 판정: 1회차 디자인 REVISE · 기술 REVISE → v2, 2회차 디자인 REVISE(D1) · 기술 REVISE(T3) → 메인이 분봉을 빼 v2.1로 갈음(셋째 검토 없음).
