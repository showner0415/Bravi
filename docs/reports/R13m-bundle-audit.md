# 보고서 R13m: 여섯째 묶음 점검

- 날짜: 2026-12-29
- 계획: `docs/plans/R13m-bundle-audit.md` v1.1(검토 2회 — 1회차 design APPROVE / tech REVISE T1 · T2 → 메인이 v1.1로 고침 → 2회차 tech APPROVE, design 이전 승인 유지)
- 작업 나무 · 가지: `C:\godot\bravi-r02b` · `R13m-bundle-audit`(R13k5 끝 `6d857c80`에서)
- 커밋: 계획 `44a0b682` → 받기(공용 `main` `432cb145` 합침) `036cb868` → 문서(C1) → 장 셋(C2) → 끝 물음의 답(C3)
- 결정 5552~5561, 새 T 번호 없음. 코드 · 데이터 · 테스트 · 도구 0줄(받기의 합침 커밋은 남이 만든 커밋을 들인 것).

## 1. 한 일

**공용 `main` 받기와 ff**

- `main`(432cb145)에는 이 가지에 없는 도구 갈래 커밋 열(Q02j · Q02k)이 있어 그대로는 ff가 안 됐다. 이 가지에서 `git merge --no-ff origin/main`으로 받았다(036cb868). 충돌은 문서 셋(`docs/DECISIONS.md` · `HANDOFF_HISTORY.md` · `PROGRESS.md`)뿐이고 표지 줄만 걷어 두 쪽 줄을 다 남겼다(이 가지 덩어리 → `main` 덩어리).
- 받은 트리에서 묶음 전체(R12a · R12b · R13a~R13k5 + Q02j · Q02k)를 `check.ps1 -Full -Long`으로 확인해 OK(2절).
- `main`과 `stage6-content`를 이 가지의 끝으로 `--ff-only`로 올렸다. **push는 하지 않았다**(4절).

**점검표와 숫자 표**(계획 1 · 2절)

- 로드맵 R13의 줄: 계획 표 17(끝 12 · 뺌 1 · 이 계획 3 · 조건부 1 — R13r) · 입력 표 13(끝 12 · 밖 1 — 덤 늘리기는 R12e) · 설계 결정 E 11 · 위험 W 9(닫음 7 · 뼈대로 넘김 2).
- 묶음의 목표 일곱:

| # | 목표 | 숫자로 선 것 | 못 닿음 · 넘김 | 판이 볼 것 |
|---|---|---|---|---|
| 1 | 같은 손 만점이 사라진다 | 1-30 창 `lazy_a_over` · `lazy_b_over` 0(always · door), 예외 12일차 하나. 트리 전체의 쌍둥이 35 → 31 · 27 → 25 | 남은 쌍둥이는 31일 뒤 · 스토리 판(뼈대) | 판 R18-4 |
| 2 | 하루가 고르게 선다 | `plain_over` 0 · `same_kind` 0, 평범한 판 몫 always 22 · door 18(문 25, 바탕 31) | — | 판 R18-5 |
| 3 | 종류마다 바닥 | 잰 날 수(always / door, 문): 져 주기 7 / 7(2) · 받아 주기 9 / 10(2) · 대련 7 / 7(2) · 편 고르기 2 / 2(2) · 관중 앞에서 3 / 3(3) · 무장 해제 3 / 3(3), 12일차까지의 첫선 둘 OK | **한 판 30일에 둘까지 · 간격 이레 — 못 닿음**(`repeat_max` 7 · `gap_min` 1 · `repeated` 10, 래칫) → R13m-1 ① | 판 R18-5 |
| 4 | 문밖이 보인다 | T620~T622, UI 장 `counter-door-*` 여섯 | — | 판 R18-1 · 2 · 3 |
| 5 | 손님이 기억한다 | T598 · T599 · T588 ⑥, `perfect_flags` | 이네스 걸음 5 · 6과 S1 뒤(뼈대) | 판 R18-6 |
| 6 | 가산과 정산의 한마디 | 가산 진짜 판 넷(T589~T591 · T637), 순간 줄 진짜 판 서른다섯(T593). 두 손 60판의 줄 닿음 6/6 · 16/16 · 19/20, 판 갈림 3/3 · 7/8 · 8/10 | 안 닿은 줄 하나(`straw_stall` UNTOUCHED 8) · 안 갈린 판 셋(`straw_credit` · `boar_drive` · `hive_pipe`) — 아래 가름 | 판 R18-8 |
| 7 | 31일 뒤 창은 INFO | always 31-60 몫 33 · `plain_over` 4 · `same_kind` 8 · 져 주기 0 · 편 고르기 0 · 관중 앞에서 1 · 무장 해제 6, 61-90 몫 36 · `plain_over` 8 · `same_kind` 12 · 져 주기 0 · 편 고르기 0 · 관중 앞에서 1 · 무장 해제 1(모두 INFO) | 그 창을 맞춰 실패 문으로 올리는 것은 뼈대 세션 | 없음 |

**R13k5가 넘긴 것의 가름**(5553 — 메인이 대신 고름)

- `hive_pipe` 선 줄 0: 차례를 해내는 봇 손이 없다 — 도구 갈래(R13j-2와 함께).
- `boar_drive` 안 갈림: 받아들임(줄 둘은 닿았다). 사람 손은 판 R18-8.
- `straw_stall` UNTOUCHED 8: 그대로(`bet_head` 선례 5545).
- `guild_hat` 두 줄의 "연회": R13r 후보(R13m-2).
- "02 상대 판에 BIG_FINISH 안 얹음": 규칙 글의 근거만 잰 값으로(7단 `attacks` 여덟 가운데 is_big 셋). T593 규칙은 안 만들었다.

**문서**

- `docs/rules/commissions.md` 넷: 첫 닿음 어긋남 75 → 70점(29행) · "못 닿은 것"을 한 판의 잦음 하나로(166행) · 02 BIG_FINISH의 근거(143행) · "넓히는 계획" → "넓힌 자리"(144행).
- `docs/rules/day-and-reputation.md` 둘: 정산 줄에 가산 · 손님의 한마디(10행), 단골의 기억(36행).
- `CLAUDE.md`: 4장(필드에 문밖의 낌새 · 뜻 · 순간 줄, 첫 닿음, 뜻대로 가산, 한마디와 기억) · 5장(문밖 줄) · 9장 "진행 중 ②"(끝 물음의 답 뒤 — C3).
- `docs/BACKLOG.md`: R12 · R13 줄 가운데 닫음(취소선) 서른(이 계획이 더한 것 스물하나 + 장 셋 뒤 R13h-5) · 부분 닫음 둘 · 판 R18로 열 · 새 줄 R13m-1(다음 묶음 후보) · R13m-2(R13r 후보) · R13m-3(확인이 메모리로 꺼짐).
- `docs/HANDOFF_BOARDS.md` "판 R18": 새 가게로 1~14일(덧 15~19일) · 꼭 볼 날 표 · 물음 열둘 · 답이 가는 곳 · 참고 장 여섯.
- `docs/HANDOFF.md`: 규칙 갈래 머리 · R13m 문단 · 스토리 갈래 알림을 모은 블록 하나(받는 쪽 차례 · 두 쪽이 함께 고친 파일 일흔셋), R13k5 문단은 `HANDOFF_HISTORY.md` 머리로.
- `docs/DECISIONS.md` 5552~5561 · `docs/PROGRESS.md` 한 토막 · 로드맵 38 · 39행.
- `docs/reports/boards/R18/`의 장 셋(`counter-door-level-face` · `-name` · `-kind`)을 다시 찍어 갈아 끼움.

변경한 파일: `CLAUDE.md`, `docs/BACKLOG.md`, `docs/DECISIONS.md`, `docs/HANDOFF.md`, `docs/HANDOFF_BOARDS.md`, `docs/HANDOFF_HISTORY.md`, `docs/PROGRESS.md`, `docs/plans/R13-commission-play-roadmap.md`, `docs/plans/R13m-bundle-audit.md`(새), `docs/reports/R13m-bundle-audit.md`(새), `docs/rules/commissions.md`, `docs/rules/day-and-reputation.md`, `docs/reports/boards/R18/counter-door-level-{face,name,kind}.png` + 받기로 들어온 Q02j · Q02k의 파일 열넷.

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

**받기의 확인**(Git · Grep, Godot 0): 충돌 표지 0 · 더한 줄 `DECISIONS` 171 = 157 + 14 · `HANDOFF_HISTORY` 54 = 46 + 9 − 1(두 쪽이 같이 더한 빈 줄 하나) · `PROGRESS` 24 = 20 + 4 · `tests/check.ps1`이 `origin/main`과 같음 · `origin/main`이 조상 · 작업 트리 깨끗.

**묶음의 `-Full -Long`**(verifier — 메인 세션이 Fable이라 직접 돌리지 않음): `check.ps1 -Turn rules -UntilDone -Budget 450 -Full -Long -TestJobs 2`

- **`CHECK: OK`**, 열쇠 `k1-7fc112c`. tests A 102 · B 124 · C 143 · D 121 · S1 5 · S2 4 ALL PASS, smoke · counter(23) · storygold 42 · 100 · 500 · storylong(3000) · opponent 57 · pattern 125 · ui 191 — 바탕과 same, `fail: -`.
- **한 번에 끝나지는 않았다.** 첫 부름은 첫 바퀴(11분 — 단위 172 끝 · 140 남음) 뒤 둘째 바퀴에서 메모리 부족으로 백그라운드 셸이 꺼졌다(스토리 나무 `story202` 세션의 확인과 겹친 때). 실패가 아니라 환경 문제라 같은 확인을 한 번 더 맡겼다 — `$env:BRAVI_TURN_SLOTS = '1'`과 `-UiJobs 1`을 더해 20분 51초(바퀴 둘 · 차례 대기 1001초)에 OK. 끝난 단위는 캐시에서 이어 갔다(ran 71 · reused 184).
- 걷기 줄(`walkrelay` · `walkpin` 93줄)은 첫 부름의 `r1` 로그에서 읽었다 — 1-30 창의 실패 0, 값은 1절 표.

**작업 0의 Grep**: 결정 5552~ · T639가 두 나무에서 비어 있음 · 가산 ②의 "세 군데"가 사연 둘과 T572에 있음 · 판 R18 날 표의 판이 그 날 목록에 있음(`guild_hat` 22 · `hive_pipe` 26 · `sister_hat` 15일차는 판 밖) · `duel.md`에 R13 낱말 0 · 두 쪽이 함께 고친 파일 73. **순간 줄 훑기**: 1~30일 목록의 판 66 가운데 줄 없는 판 34 — 스토리 몫 31, 걷기의 앞 셋에 안 서는 규칙 판 셋(`after_baker` · `return_baker` · `busker_ballad`).

**장 셋**(verifier — `check.ps1 -Turn rules -Base HEAD -Head HEAD -Ui counter-door-level -Shots <스크래치패드> -Budget 450`): `CHECK: OK`, `ui: OK shots 3`. 셋을 `docs/reports/boards/R18/`의 같은 이름에 갈아 끼웠다. 눈 판정(새 하위 에이전트 — 네 장): 같은 날 · 같은 손님 넷이고 띠의 글만 다름 · 글 넘침 없음 · 흐린 카드 둘이 눈에 띄게 흐림 · 얼굴이 칸 안. 걸린 것 셋은 장의 흠이 아니라 꼴의 차이였다 — ① `kind` 장은 낌새에 더해 조건 종류를 보이는 것이 아니라 **낌새 자리에 종류가 서는** 꼴이다(`DoorStrip.Level` — 코드 그대로. 판 R18-1의 ㄹ 글을 그렇게 고쳤다) ② `four` 장만 왼쪽 아래 글이 "1일차 아침부터다"(다른 세 장은 "오늘 아침부터다" — 찍기 고정물의 날 차이, 글 둘 다 `counter.gd`에 있다) ③ `four` 장의 넷째 흐린 카드는 낌새가 빈 채(고정물의 판). 흐린 카드의 글이 읽기 힘든 편이라는 말은 판 R18-3이 묻는다.

**확인 못 한 것**: 창 손맛 · 문밖 줄이 실제로 읽히는지 · 정산의 한마디가 손을 짚는지 — 모두 판 R18(사용자). playtester는 돌리지 않았다. 스토리 나무와의 실제 합침(그쪽 "받기" 계획).

## 3. 설계 문서와 다르게 구현한 부분과 이유

- **확인 명령에 `BRAVI_TURN_SLOTS=1` · `-UiJobs 1`을 더함**(둘째 부름만): 첫 부름이 메모리로 꺼져서. 고르는 단위 · 판정 · 기록은 같다(캐시 열쇠 같음).
- **verifier 셋(BACKLOG R13k3-5 · R13k4-4 · R13k5-3)을 닫지 않음**: 계획의 닫는 조건이 "`-UntilDone` 한 번에 끝냈을 때"였다. 새 줄 R13m-3에 꺼짐의 꼴과 둘째 부름의 꼴을 적었다.
- **순간 줄 훑기의 결과가 계획의 기대와 다름**: "규칙 판은 다 참"이 아니라 앞 셋에 안 서는 규칙 판 셋이 줄 없이 남았다 — 채우지 않고 R13m-1 ⑥에(계획이 정한 처분). `commissions.md` "넓힌 자리" 줄도 그 사실대로 썼다.
- **결정 줄의 자리**: 파일 끝(받기로 들어온 Q02k 절 아래)이 아니라 5551 바로 뒤 — 번호 차례를 지키려고.
- **장 셋은 스크래치패드에 찍어 옮김**: 저장소 폴더에 찍기의 하위 폴더 · 로그가 남지 않게.
- **판 R18-1의 ㄹ 글**: 계획은 "+ 조건 종류"(낌새에 더함)로 적었지만 코드의 `KIND` 단계는 낌새 대신 종류를 보인다 — 판의 글을 "얼굴 + 이름 + 조건 종류(낌새 대신)"로 고쳤다.
- 검토의 비차단 권고 반영: 판 R18-3에 "ㄴ과 ㄹ 둘 다" · R18-7을 6일차 물음 + 덧말로 · 물음 밖 줄에 `guild_hat` 종 · `hive_pipe`(design), 장은 로그에서 줍지 않고 처음부터 `-Shots`(tech).

## 4. 사용자가 결정해야 할 것

- **끝 물음**: 판 R18 먼저(추천) / 다음 묶음(R14 로드맵) / R12 남은 것(판 R15 · R16 먼저). **답(2026-12-29, 선택창): 판 R18 먼저**(결정 5561) — 규칙 갈래는 판을 기다린다.
- **판 R18의 물음 열둘**(`docs/HANDOFF_BOARDS.md`) — 해 본 뒤 "판 R18 해 봤어". R18-11(도전장 사연의 평판 말) · R18-12(`porter_bolt`를 그대로 둘지)는 넘어가 있던 것을 이 판에서 묻는다.
- **push**: 하지 않았다. `main`과 가지는 이 컴퓨터에만 있다 — "올려"라 하거나 "다른 컴퓨터에서 작업할 수 있게 해줘"(보내기) 때 올라간다.
- **두 세션의 확인이 겹치면 메모리로 꺼진다**(R13m-3): 이 컴퓨터에서 규칙 · 스토리 세션을 함께 돌릴 때의 기본을 한 자리(`BRAVI_TURN_SLOTS=1`)로 둘지.
- 그대로 열린 것(이 계획이 고르지 않음): 87일차 사본 · 가산 ③ · 판 R15 · R16.

## 5. 다음 작업 제안

- 끝 물음의 답대로 **판 R18을 기다린다**: 사용자가 해 본 뒤 "판 R18 해 봤어" → 물음 열둘을 선택창으로 → 답에 고칠 거리가 있으면 R13r(같은 번호, `/clear` 없음), 없으면 다음 묶음(R14 로드맵 — `/clear` 뒤).
- 스토리 갈래: 그쪽의 다음 "받기" 계획에서 `git merge main`(HANDOFF의 블록 — 받는 쪽 차례).
- 도구 갈래 후보: 차례를 아는 봇 손 · 몸통 베기 봇 손(R13m-1 ②), 걷기 줄을 캐시 기록에 남기기 · 바깥 셸이 꺼져도 `-UntilDone`이 이어 가게(R13m-3).
