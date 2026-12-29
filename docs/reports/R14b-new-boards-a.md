# 보고서 R14b: 새 판 ㄱ — 단골 넷에게 다른 부탁 하나씩 · 큰 칼질 뒤 가산의 첫 진짜 판

- 날짜 2026-12-29 · 작업 나무 `C:\godot\bravi-r02b` · 가지 `R14b-new-boards-a`(R14a 끝 `8e020a3e` 위)
- 계획 `docs/plans/R14b-new-boards-a.md` v2 · 결정 5573~5577 · 새 테스트 T641
- 커밋: 계획 `e89de7a6` → C1 `affe0731`(데이터 · 테스트) → C2(문서)
- 검토 2회: 1회차 design REVISE(D1 · D2) · tech REVISE(T1 · T2) → 새 planner가 v2 → 2회차 둘 다 APPROVE

## 1. 한 일

새 의뢰 **넷**을 지었다. 모두 연습 화면에만 서고 날 목록에는 R14d가 깐다(`data/day_schedule.tres` · 날 목록 · 걷기 골든 · 이벤트 골든 · `scripts/` 0줄, 새 조건 타입 · 새 칸 0).

| 파일(`data/commissions/variants/`) | 의뢰인 | 상대(20~30일 단) | 본 조건 | 그 의뢰인의 1~30일 판과 |
|---|---|---|---|---|
| `milliner_master.tres` | 모자 장인 클라라 | 05 아고스티노(6단) | 첫 피 + 가산 ③ 큰 칼질 뒤 +10 | 지정 부위 · 받아 주기뿐 — 첫 피는 처음 |
| `dance_baker.tres` | 무용 교사 오르솔라 | 07 굴리엘모(6단) | 무장 해제 둘 | 지정 부위 · 첫 피 · 관중 앞에서 — 무장 해제는 처음 |
| `master_show.tres` | 검술 사범 아고스티노 | 04 세라피나(6단) | 관중 앞에서 둘(소매 스침 · 파고듦 받아냄 — 기본 재주 0) | 대련 · 끌어내기뿐 — 관중 앞에서는 처음 |
| `bet_legs.tres` | 노름꾼 가스파로 | 06 베아트리체(6단) | 지정 부위 다리, 스침도 봄(−10) | 져 주기 · 대련 · 끌어내기 · 첫 피 — 지정 부위는 처음 |

- **가산 ③(큰 칼질 뒤)의 첫 진짜 판**은 `milliner_master`다. 가산을 얹은 진짜 판은 넷 → 다섯(T589 ②).
- 계획의 다섯째 판 `usurer_seal`(비토리오 × 08 받아 주기)은 **뺐다**(3번 ①, 결정 5575) — R14c가 비토리오의 판을 다른 종류로 다시 짓는다.
- 순간의 한마디는 셋(A `intent_done` · B `untouched` · D `only_part`), `master_show`는 줄 0. `REAL_TABLE` 35 → 38.

고친 파일:
- 새 데이터 넷(위 표).
- 테스트: `score_script_tests.gd`(T490 줄 열, `ROW_COUNT` 239 → 249) · `intent_tests.gd`(T589 진짜 판 다섯) · `moment_tests.gd`(`REAL_TABLE`) · `disarm_tests.gd`(`T530_FILES`) · `counter_art_tests.gd`(`PORTRAITS`) · `stage_tests.gd`(`ASSIGNED`) · 상대 명단 `fourth` · `fifth` · `sixth` · `seventh_opponent_tests.gd` · `second_opponent_tests.gd`(T78 갈래) · `flourish_tests.gd`(`R09I_RECIPES` 6 → 7 · `_own_events`) · `twin_alarm_tests.gd`(새 T641 · `R14B_BOARDS`) · `sequence_tests.gd` · `timed_tests.gd` · `provoke_tests.gd`(의뢰 트리의 수 140 → 144).
- 도구: `tests/verify.ps1`(봇 걸음 여덟 — 표 · 인자 · 걸러 찍기 세 자리, `-Stats` 목록에는 안 넣음).
- 문서: `docs/story/characters.md`("나오는 판" 일곱 줄), 이 보고서, `DECISIONS` · `rules/commissions.md` · `BACKLOG` · `PROGRESS` · `HANDOFF` · `HANDOFF_HISTORY` · `CLAUDE.md` 9장 한 줄 · 계획의 바로잡음 줄.

### 봇 60판 (6단 — 20~30일의 단, `-Opening 3 -Nine`)

| 걸음 | 판 · 손 | 100점 | 평균 | 끝 | 그 밖 |
|---|---|---|---|---|---|
| `r14bmaster` | `milliner_master` 아는 손(큰 칼질 뒤에 끝냄) | 51 | 96.9초 | 조건 51 · 시간 초과 9 | 가산 지킴 51/60 |
| `r14bmasterlazy` | 〃 게으른 손 | 60 | 64.4초 | 조건 60 | 가산 지킴 12/60 |
| `r14bdance` | `dance_baker` 아는 손 | 59 | 16.2초 | 조건 59 · 패배 1 | `untouched` 30 |
| `r14bdancemiss` | 〃 흔들린 손(jitter 0.3) | 34 | 20.9초 | 조건 34 · 패배 26 | `untouched` 7 |
| `r14bshow` | `master_show` 아는 손(늦게 물러섬) | 34 | 33.7초 | 조건 34 · **패배 26** | 박수 채운 판 57 · 소매 스침 1.00 · 파고듦 받아냄 0.95 |
| `r14bshowstay` | 〃 물러서지 않는 손 | 0 | 70.5초 | 패배 58 · 시간 초과 2 | 박수 채운 판 0 · 파고듦 받아냄 0.00 |
| `r14blegs` | `bet_legs` 아는 손 | 60 | 58.2초 | 조건 60 | `only_part` 60 |
| `r14blegsarm` | 〃 소매를 스치는 손 | 0(부분 60 — 50점) | 48.1초 | 조건 60 | `only_part` 0 |

봇 문(계획 "봇 문" 표):
- 네 판 모두 아는 손 100점 ≥ 30/60. 평균은 `dance_baker`만 30초 밑(16.2초) — 무장 해제 둘 판의 선례(5539, 14~18초)대로 받아들임.
- A의 아는 손 가산 지킴 51/60(문 30). 게으른 손 12/60(20 밑 — 판 R19 ③에 올릴 것 없음). 시간 비 r = 96.9 / 64.4 = **1.50**(5423의 1.3 넘음 — 값은 그대로, R13r이 값을 다시 볼 때의 자료).
- 순간 줄 셋: 닿음(두 손 `holds` 합) A 63 · B 37 · D 60(문 10), 갈림(`fired` 차) A 39 · B 23 · D 60(문 20) — 셋 다 남김.
- C의 재주마다 판당 박수 1.00 · 0.95(INFO 문 0.5). 물러서지 않는 손은 파고듦 받아냄 0.00 · 100점 0 — "물러서기가 박수를 부른다"가 섰다.

### ⑤ · ⑥ (T641 PASS)

- ⑤ 넷 모두 그 의뢰인의 1~30일 판에 없는 본 조건 종류(위 표 오른쪽 열 — T641 INFO).
- ⑥ 손 열쇠 겹침 0: 04의 1~30일 판은 지정 부위 둘 · 첫 피(첫 닿음) · 무장 해제뿐이라 `master_show`와 안 겹친다. 연습 시험 판 `trials/r08d_rival_dive`(끌어내기 × 04)와 버릇 쪽 손이 같지만 날에 서지 않는 판이라 범위 밖(design 2회차가 동의).
- T404 둘인 열쇠는 16 그대로(`PAIRED` 0줄 — E를 뺐다).

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

세션이 Fable이라 확인은 verifier가 돌렸다(메인은 요약과 로그의 줄만 읽음).

- **`check.ps1 -Turn rules -UntilDone -Budget 450 -UiJobs 1 -Bots <여덟>`(`BRAVI_TURN_SLOTS=1`) — `CHECK: OK` `k1-ca8e194`**(24분 16초, 두 바퀴, 차례 대기 729초): tests A 89 · B 85 · C 127 · D 113 ALL PASS, `storygold` · `storygold100` same(골든 그대로), smoke · counter · ui 191 · opponent · pattern OK, 봇 여덟 OK. 커밋 `affe0731`의 트리가 이 트리다.
- 봇의 `intent,` · `moment,` · `flourish,` 줄은 check의 걸음 로그에 안 남아(3번 ④) verifier가 걸음마다 `verify.ps1 -Only <이름> -GodotLogFile …`로 한 번 더 돌려 Godot 로그에서 받았다(값은 위 표).
- 확인이 세 번 돌았다: ① FAIL — T259 · T514 · T517 · T520(3번 ① · ②) ② FAIL — `verify.ps1` 128줄의 줄바꿈이 빠져 걸음들이 "no record"(3번 ③, tests는 ALL PASS) ③ OK.
- **확인 못 한 것**: 창에서의 손맛 · 사연이 읽히는가(판 R19 — R14d 뒤) · 묶음의 `-Full -Long`(R14m) · 스토리 나무와 합친 뒤의 T404(3번 ⑤).

## 3. 설계 문서와 다르게 구현한 부분과 이유

1. **다섯째 판 `usurer_seal`(비토리오 × 08 받아 주기)을 뺐다 — 새 판 넷**(결정 5575, 메인이 대신 고름). 첫 확인에서 T259 ⑤가 실패했다: "장의 이야기 의뢰의 조합은 어느 다른 의뢰와도 같지 않다"(T249 일반 규칙)인데 4장 곁 판 `story/guild_matteo`가 받아 주기 × 08이다. 계획은 이 겹침을 T404의 짝 표 한 줄(D3)로 풀려 했으나 T259는 짝 표를 보지 않는다 — 계획과 두 검토가 모두 놓쳤다. 받아 주기 열쇠는 01~09 모두에 판이 있고 그 가운데 05(`sheath_adele`) · 07(`amends_leandro`) · 08(`guild_matteo`)은 장의 판이라 못 쓰며, 남은 곳은 1~30일에 서는 판(01 · 02 · 03 · 06)이거나 멧돼지(09)다. 상대만 바꿔서는 안 풀려, 계획의 "판을 빼고 R14c가 그 의뢰인의 판을 다시 짓는다" 길을 탔다(스토리 지킴 테스트는 0줄). 그래서 완료 기준 ⑤는 "단골 다섯" 가운데 넷, `PAIRED`는 16 그대로, `ROW_COUNT` 249 · `REAL_TABLE` 38 · 순간 줄 셋 · 봇 걸음 여덟이다.
2. **"미리 셀 것" 표에 없던 지킴 셋**: `sequence_tests` T514 · `timed_tests` T517 · `provoke_tests` T520의 ④ "의뢰 트리의 수"(140 → 144). 새 판을 더하는 다음 계획(R14c)은 이 셋과 T259류(장마다의 ⑤ — `chapter_tests.gd`의 `_combo_key`)를 미리 센다.
3. **`verify.ps1` 128줄**: E의 걸음을 빼는 고침에서 줄바꿈 하나가 같이 지워져 파일이 파싱되지 않았다(둘째 확인 FAIL). 메인이 줄바꿈을 되돌리고 PowerShell 파서로 오류 0을 본 뒤 다시 돌렸다.
4. **봇 줄을 받는 길**: `run_duel_stats.ps1`의 걸러 찍기가 `intent,` · `moment,` · `flourish,`를 빼고, `-UiJobs 1`의 check는 봇 걸음의 Godot 로그를 남기지 않았다. 계획의 "요약 · 로그의 줄로 가름" 대신 걸음마다 `-GodotLogFile`로 한 번 더 돌렸다(BACKLOG R14b-2).
5. **스토리 갈래와 합칠 때**: `dance_baker`(무장 해제 × 07)가 그쪽 `variants/giovanna_inlaw`와 같은 열쇠다 — 합칠 때 `PAIRED`에 `[["dance_baker.tres", "giovanna_inlaw.tres"], 5575]` 한 줄(두 쪽 짝 표의 합 + 1 — tech 2회차 권고대로 고정 수로 적지 않음).
6. 사연 글자 수는 계획의 손셈과 한두 자 다르다(A 211 · B 191 · C 233 · D 183 — 모두 문단 둘 · 280 안, 순간 줄 46~49자).
7. `commissions.md`의 FLOURISH 단락(40행) · 103행은 따로 고치지 않고 "1~30일 목록의 규칙" 아래 R14b 줄 하나와 가산 줄에 모았다(줄이 긴 단락을 여러 번 고치지 않으려고 — 내용은 같다).

## 4. 사용자가 결정해야 할 것

지금 답하실 것은 없다(잣대 5563~5566 그대로 R14c로 간다). 판 R19에서 보실 것으로 남긴다:

- **`master_show`의 아는 손이 60판에 26번 진다**(100점 34 — 문 30을 겨우 넘음). 박수는 57판에서 10초쯤에 다 받는데, 그 뒤 6단 세라피나에게 끝내기 전에 맞는다. 사람 손에 어려우면 자세 칸을 낮추는 길(계획 "봇 문" 표의 7 · 3)이 있다 — 판 R19에서 "너무 어렵다"면 R14e 앞에서 고친다.
- `milliner_master`는 큰 칼질을 기다리는 손이 그냥 끝내는 손보다 1.5배 오래 걸리고(96.9초 대 64.4초) 60판에 9번 시간 초과다. +10의 값이 그 기다림에 맞는가.
- 사연의 "장날마다 광장에서 칼 구경을 시키고"가 세라피나의 인물 노트(기록하는 사람)에서 조금 벗어난다(design 2회차 권고) — R14d가 날에 깔 때 한 번 견준다.
- 열린 판: R15 · R16 · R18(그대로).

## 5. 다음 작업 제안

- **R14c(새 판 ㄴ)** — planner부터, 검토 둘 다. 받을 것: ① 비토리오의 새 판(받아 주기 말고 — 5575) ② door 손의 어긴 자리 · 가스파로의 셋째 자리 몫(계획 D1 첫 줄, 어림 2~4판) ③ 순간 줄 없는 1~30일 판 셋(`after_baker` · `return_baker` · `busker_ballad`)의 한마디(로드맵 R14c 행) ④ "미리 셀 것"에 T514 · T517 · T520 · T259류를 더함 ⑤ 번호는 결정 5578~ · T642~.
- 그 뒤 R14d(20~30일 다시 깔기) → 판 R19 → R14e → R14m.
