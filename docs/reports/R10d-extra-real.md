# 보고서 R10d — 진짜 판에 덤 주문 (2026-12-14)

계획 `docs/plans/R10d-extra-real.md` v1.1 · 가지 `R10d-extra-real` · 결정 5278~5286 · 검토 2회(디자인 v1 APPROVE · 기술 v1 REVISE T1 · T2 → v1.1 APPROVE).

## 1. 한 일

- **C1 `dc0766b`** — 도구와 정산 한 줄(데이터 0줄):
  - `scripts/economy/day_state.gd`: 시간 창 · 밀착 덤은 판이 조건으로 끝났을 때만 "덤 주문을 해냈다"(5280). 금지 덤 · 덤 칸이 빈 판 · 안 맡은 판은 그대로.
  - `tests/duel_stats.gd`(`--extra`) · `tests/run_duel_stats.ps1`(`-Extra`): 덤을 맡은 사본으로 도는 봇.
  - `tests/extra_order_tests.gd`: T556 ⑪.
- **C2 `6706dbf`** — 진짜 판 하나에 덤 주문:
  - `data/commissions/variants/bet_falls.tres`(가스파로 × 굴리엘모, 13일차, 대련): 덤 "할 수 있다면 종 전에 끝내 주시오. 곁판이 있소." — 종 50초, 놓치면 -25, 팁 +15. 사연 · 반응 줄은 0줄.
  - `tests/extra_order_tests.gd`(T561 · T556 ⑩ 돈 표 · T558), `tests/meter_mod_tests.gd`(T554 ②), `tests/score_script_tests.gd`(T490 세 줄, `ROW_COUNT` 167), `tests/verify.ps1`(걸음 `betx`).
- **C3** — 문서: `docs/DECISIONS.md`(5278~5286), `docs/rules/commissions.md`(덤 주문 단락), `docs/BACKLOG.md`(R10d-1~5), `docs/PROGRESS.md`, `docs/HANDOFF.md`, `CLAUDE.md` 9장 ②, 이 보고서.

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

확인한 것(메인이 `tests/check.ps1`을 전경으로):

- 작업 0(깨끗한 나무): 봇 `bet` 60판 모두 100점 · 평균 49.8초 → 덤의 종 50초. `ledger` 100점 57 · 평균 68.3초. 번호 자리 · 새 이름 겹침 0, 스토리 나무는 `bet_falls`의 못 해냄 줄만 고침, 6 · 13일차 앞 셋에 다른 덧조건 판 0.
- C1: check OK `k1-e872e8c` — tests 전부 PASS, 골든 same, UI 160장 same, 봇 `bet` · `ledger` 줄이 바탕과 같음.
- C2: check OK `k1-22961da` — tests 전부 PASS, 이벤트 · 걷기 골든(42 · 100) same, UI 160장 OK. `-Long` OK(500 · 3000).
- 봇 `betx`(덤을 맡은 채 60판): 100점 35 · 부분 25 · 감점이 든 판 25 → 종을 지킨 몫 58%(문 40~70% 통과), 평균 49.8초, `stat,` 줄은 `bet`과 꼬리표만 다름.
- 종료 누수 Grep(`leaked|still in use|_root != this`): 0건.
- 카운터 장 `counter-bet-falls`의 눈 판정(새 하위 에이전트): 통과 — 덤 두 줄이 말풍선 안, 사연이 끝까지 보임, "덤 주문도 맡는다" 단추가 안 겹침. "맡으면" 줄과 "소문" 줄 사이가 조금 넓다(미관).

확인 못 한 것:

- 진짜 하루에서 덤을 고르는 손맛 — 판 R14.
- 창에서의 실제 입력 흐름(단추를 눌러 맡고 결투 · 정산까지) — playtester는 사용자가 청할 때만. 테스트 T556 · T558 · T561이 하루의 흐름을 본다.
- 덧계획이라 계획 끝의 `-Full`은 돌리지 않았다(묶음의 `-Full -Long`은 R10e 끝).

## 3. 설계 문서와 다르게 구현한 부분과 이유

- **`washer_ledger`(넬라, 받아 주기 + 덤 찌르기 금지)의 덤을 뺐다**(5285). 계획은 판 둘이었다. C2의 첫 check에서 카운터 말풍선이 한 줄 넘쳤다(830x459, 한도 440 — 사연이 긴 판). 계획의 "넘치면" (가)대로 그 판의 덤만 걷어 냈다. 다른 길(카운터 글을 한 줄로 줄이고 나머지를 단추 도움말로)은 화면 고침이라 검토가 다시 필요한데 이 계획의 검토 2회를 이미 썼다.
- `duel_stats.gd`의 `--extra` 덩이는 계획의 줄 번호 대신 `finisher_arg` 선언 뒤에 넣었다(같은 꼴).
- T561 ⑥은 `c.partner == null`로 썼다(`partner`가 `Commission` 타입).
- UI 찍기의 기록은 `counter-bet-falls`를 바탕과 same으로 적는다(기록이 글 줄만 견줌) — 덤 줄이 선 것은 PNG 눈 판정과 T558 · T561로 봤다.

## 4. 사용자가 결정해야 할 것

1. **긴 사연의 판에 덤 줄이 안 들어간다**(BACKLOG R10d-5). 판 R13에서 "다른 손"이라 하신 받아 주기 × 찌르기 금지를 넬라 판에 넣으려면, 카운터의 덤 글을 한 줄로 줄이고 "맡으면 …, 팁 최대 +n"을 단추 도움말로 옮겨야 한다. (가) 그렇게 고친다(작은 덧계획 하나 — 시험 판의 카운터 화면도 바뀜) / (나) 그대로 두고 덤은 사연이 짧은 판에만.
2. 알림(답은 필요 없음): 덤 주문 판이 하나뿐이다 · 13일차 덤과 15일차 도장 판이 같은 손(대련 + 종 전에)이다 — 둘 다 판 R14에서 묻는다.

## 5. 다음 작업 제안

- **R10e**(점검 — 문서만 · 판 R14 짓기 · 묶음의 `check.ps1 -Full -Long` · 공용과 main에 넣기) → 끝 물음 "판 R14 먼저 / 넷째 묶음 / 닫음".
- 4번 1의 답이 (가)면 R10e 앞에 작은 덧계획(R10d2)으로.
