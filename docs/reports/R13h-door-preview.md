# 보고서 R13h — 문밖 줄 미리 보기 (2026-12-22)

계획 `docs/plans/R13h-door-preview.md` v1.1 · 가지 `R13h-door-preview` · 결정 5468~5478 · T620 · T621 · T622 · 커밋 계획 1d79ee1 → C1 4f24433 → C2 f3b83f1 → 문서 51a251b(중간본) → 문서 마무리(이 보고서)

## 1. 한 일

- **문밖 띠(C1)**: 카운터의 말풍선과 단추 사이에 기다리는 손님이 오는 차례대로 카드로 선다 — 얼굴 · 이름 · 낌새 한 줄. 새 파일 `scripts/commission/door_strip.gd`(`DoorStrip`, 정적 함수만), `counter.gd`는 한 번 부른다. 한 칸 200 · 넷까지, 짝 손님은 두 칸에 얼굴 둘, 넘치면 "뒤에 N명". 지금 손님과 그 뒤를 차례로 다 맡으면 오늘 못 만나는 손님은 흐리다. 문밖 0이면 안 서고, 쪽으로 듣는 동안은 숨는다.
- **읽기 둘**: `DayState.waiting_guests()` · `reachable_waiting()` — 새 변수 0 · 저장 0줄.
- **새 칸 `Commission.door_hint`**(C1)과 **1~30일 판 78의 낌새 글**(C2 — 계획 표 76 + 염색장 `dyers_1` · `dyers_2`). 규칙: 보이는 모습 · 8~20자 · 끝 "다" · 조건 · 부위 · 수 · 칼질 낱말 금지 · 서로 다른 판은 다른 글(같은 일의 사본만 같은 글).
- **도움말 한 줄**("접수" 끝) · `counter.gd` 머리 주석.
- **테스트**: 새 `tests/door_preview_tests.gd` T620(읽기 둘 · 저장 0줄) · T621(낌새 글 — 78판 다 참, 31일 뒤는 INFO) · T622(띠 ①~⑨ — 겹침 · 흐림 · 짝 · 넘침 · 쪽 듣기 · 보이는 정도 · 말풍선 높이), T598에 `door_hint` 줄. UI 장 일곱(`counter-door-four` · `-pair` · `-many` · `-level-face` · `-level-name` · `-level-kind` · `door-faces` — 전체 177 → 184).
- **판 R18 재료**: 장 여섯을 `docs/reports/boards/R18/`에, 물음 초안 "문밖 줄은 얼마나 보여야 하나 — ① 얼굴만 ② + 이름 ③ + 낌새 한 줄(지금) ④ + 조건 종류" · 덧물음 "흐린 카드가 '못 만날 손님'으로 읽혔나". 판 글은 R13m.
- **바뀐 파일**: `scripts/` 5(`commission.gd` · `counter.gd` · 새 `door_strip.gd` · `day_state.gd` · `help_book.gd`) · `data/commissions/` 78(판마다 `client_name` 아래 한 줄) · `tests/` 6(`door_preview_tests.gd` 새 · `regulars_tests.gd` · `run_tests.gd` · `impact.psd1` · `ui_shots.gd` · `run_ui_shots.ps1`). 문서: DECISIONS 5468~5478 · `docs/rules/commissions.md`(`door_hint` 칸) · `docs/rules/day-and-reputation.md`("문밖 줄" 문단) · BACKLOG R13h-1~8 · PROGRESS · HANDOFF · 이 보고서.

## 2. 확인한 것 / 못 한 것

- C1 뒤 check OK `k1-3ed260f` — tests 전부 PASS · 걷기 골든 same · UI 184, DIFF는 `counter-*` 69 · `help-work` · `menu-counter` · `pair-counter` · `quit-confirm`뿐(`select-` · `settle-` · `duel-` · `closing-` · `title-` 장 DIFF 0).
- C2 뒤 check OK `k1-0444e3a` — tests 전부 PASS(T621 새로) · 걷기 골든 same · UI 184.
- 문서 커밋(51a251b) 뒤 `-Full` OK `k1-5f1b196`(옮긴 컴퓨터에서 바탕 없이 전부 — tests A 102 · B 122 · C 143 · D 114 · 통계 9 PASS, 스모크 · counter · storygold 42 · 100 · 상대 57 · 패턴 125 · UI 184 OK, 5분 3초) — **R13i의 믿는 바탕**. 이 보고서 · 규칙 문서 · HANDOFF는 열쇠에서 빠지는 문서라 그대로다.
- 장 눈 판정(sonnet) 2회: 1회차에서 긴 이름 잘림 · 흐린 글 안 읽힘 · 모자가 위에서 잘림 → 값 셋 고침(5478) → 2회차 통과.
- 걷기 골든 · 이벤트 골든 0줄, `saved_state()` 0줄(T620 ④).
- **못 한 것**: 문밖 줄을 창에서 본 사람이 없다(UI 장의 눈 판정뿐 — BACKLOG R13h-8). 띠가 "맡을까 돌려보낼까"의 재료가 되는지 · 14pt 글이 읽히는지는 판 R18. `-Long`은 안 돌렸다(걷기 골든이 안 걸리는 계획 — 묶음의 `-Full -Long`은 R13m).

## 3. 계획과 다르게 된 것

1. **낌새 76 → 78**: 계획 D6의 셈이 2장 곁 이야기 `chains/dyers_1`(23일차) · `dyers_2`(27일차)를 빠뜨렸다. 두 글은 메인이 지었다 — 세탁부 넬라 "물든 빨래를 들고 발을 구른다" · 품팔이 토마소 "염료 통을 지고 숨을 고른다"(5477).
2. **T621의 창**: `TaleLine.first_day(tale, [])`가 장 표시 없이는 0을 돌려줘 3~5장 판까지 세던 것을 시험 안의 표 `CHAPTER_EARLIEST`(sheath 5 · hearing 20) + `chapter_wait_days`로 바꿨다 — 새 장이 30일 안에 들면 이 표에 한 줄(5477).
3. **같은 글이 허락되는 묶음**은 상수가 아니라 `story_tables.gd`의 `RECALL_COPIES` · `DOOR_SLOTS`에서 짓는 함수 `_same_hint_root()`.
4. **글자 크기** 이름 13 · 낌새 12 → 둘 다 14(T75 필사본 아홉 단계의 가장 작은 값이 14).
5. **눈 판정 뒤 고침 셋**(5478): 한 칸에 안 드는 긴 이름은 끝 낱말만("바르톨로의 누이 이네스" → "이네스", 짝 카드는 두 이름 그대로) · `DIM_MODULATE` 알파 0.45 → 0.6 · `FACE_REGION` (0.15, 0.04, 0.70, 0.47) → (0.12, 0, 0.76, 0.507).
6. 로드맵 E6의 예시 "모자를 쥐고 서성인다"는 못 쓴다 — `모자`가 깃털 · 모자 판의 답을 흘려 금지 낱말에 넣었다(5471).
7. 문서 커밋을 둘로 나눴다 — 컴퓨터를 옮기느라 중간본(51a251b)을 먼저 커밋하고, 규칙 문서의 "문밖 줄" 문단 · 보고서 · HANDOFF는 옮긴 뒤에.

## 4. 사용자가 결정해야 할 것

1. **판 R18 ①**(R13m이 판 글로 다듬는다): 문밖 줄이 얼마나 보여야 하나 — 얼굴만 / + 이름 / + 낌새(지금) / + 조건 종류. 답은 `DoorStrip.DEFAULT_LEVEL` 한 줄(R13h-6).
2. 흐린 이야기 손님 · 장 열쇠 손님은 놓쳐도 다시 서는데 보통 손님과 같은 꼴로 흐리다 — 그 손님을 붙잡으려 앞 손님을 괜히 돌려보낼 수 있다. 작은 표시를 둘지(R13h-2, 판 R18의 덧물음 후보).
3. 얼굴이 칸에서 작은 그림 다섯(anselmo · nino · ferruccio · adele · cecilia) — 값은 하나로 두기로 했다. 판에서 걸리면 그림마다의 값 / 그림 손질(R13h-1).
4. 이네스의 낌새 일곱 가운데 여섯이 "오라버니"로 시작한다 — 문밖에서 겹쳐 보이면 글만 고친다(R13h-3).

## 5. 다음 작업 제안

- **R13i**(1~30일 다시 깔기 — 로드맵 6절 R13i 줄 · E10): planner부터 · 검토 둘 다, 가지 `R13i-…`를 `R13h-door-preview` 끝에서. 받을 것: BACKLOG R13g-1~3 · R13b-1, 계획 R13g · R13h의 "다음 덧계획에 넘기는 것"(새로 1~30일에 들이는 판 · 새 머리 날 16 · 20 · 28로 옮기는 판은 낌새를 함께 — T621이 문다, 걷기의 "문밖을 보고 앞 손님을 돌려보내는 경로"는 `waiting_guests()` · `reachable_waiting()`을 쓴다).
- 그 뒤 R13j(편 고르기 — 새 짝 손님은 두 칸 카드, 목록 쪽에 낌새) → 판 R17의 답 → R13k → R13m.
- **합칠 때**: 스토리 가지가 같은 판 파일을 고쳤으면 `client_name` 아래 한 줄을 줄 단위로. 합친 뒤 check 한 번(UI는 `counter-` DIFF가 정상), 그쪽이 1~30일 날 파일에 판을 더했으면 T621이 그 판의 낌새를 요구한다.

검토 2회 · 1회차 design APPROVE · tech REVISE(T1 UI 장의 수 · 얼굴 표 장 이름 · 카운터 바탕 장의 DIFF / T2 말풍선이 띠를 덮지 않는지) → 메인이 그 절을 고침(v1.1) → 2회차 tech APPROVE.
