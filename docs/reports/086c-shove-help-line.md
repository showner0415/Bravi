# 계획 086c 보고 — 막는 법 · 도움말의 밀치기 줄(우고, BACKLOG 086-1)

계획 `docs/plans/086c-shove-help-line.md` v2 · 결정 2500~2504 · 새 테스트 T491 · 커밋(가지 `story-086c`) 계획 v2 `cdf7117` · C1 `32f7a09` · C2(문서). 검토 2회 — 1회차 design APPROVE · tech REVISE(T1 PNG · T2 `" ·"` 제약) → v2 APPROVE. 구현은 sonnet 구현자 하나, 눈 판정은 새 sonnet(장 하나). 메인이 대신 고른 일(되돌리기 쉽다).

## 1. 한 일

- **우고의 막는 법에 밀치기 줄** — 연습 화면(`help_text`)에서 빠지기 줄 바로 앞에 선다. 뜻: 숙이면 밀치기, 밀착이면 한 칸 빠져 막고 교전이면 그 자리에서 막는다. 줄이 넘치면 밀치기 짧은 꼴 → 빠지기 짧은 꼴(`HELP_WITHDRAW_SHORT`) 차례로 줄이고 버릇 긴 꼴을 지킨다(결정 2502).
- **결투 도움말 긴 꼴 · 도움말 책의 길** — `DuelHud.HELP_SHOVE`가 `help_text`에 서고 `help_book.gd` `_routes`가 "예비 동작" 길로 나눈다(2503).
- **`has_shove`**는 뿌리 · 변주의 `shove`가 있는 상대만 — 지금 우고(2500). 굴리엘모 · 다른 열두 상대의 글은 한 글자도 안 바뀜.
- 바뀐 파일: `scripts/duel/duel_hud.gd` · `scripts/commission/commission_select.gd` · `scripts/ui/help_book.gd` · `tests/fourteenth_opponent_tests.gd`(T491) · `tests/ui_shots.gd`(`_select_ugo`) · 문서 `docs/DECISIONS.md`(2500~2504 + 실행 줄 다섯) · `docs/rules/duel.md` 71행 한 구절 · `docs/BACKLOG.md`(086-1 닫음 · 086c-1 · 086c-2) · `docs/HANDOFF_BOARDS.md`(S-S-1 (라) 덧) · `docs/PROGRESS.md` · 이 보고서. 데이터 · 판정 0줄.

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

메인이 `tests/check.ps1 -Turn story-086c -Budget 450`을 전경으로 직접 돌렸다. 최종 트리 `9ed3e7d`.

- 테스트 341(76 · 86 · 86 · 84 ALL PASS, C 조각 차이는 `fourteenth_opponent_tests`뿐) · smoke · counter 23 · storygold 42 · 100 · 상대 57 · 패턴 125 같음 · UI 152 중 `select-ugo`만 다름(`help` · `help-*` · 굴리엘모 장 같음) · `CHECK: OK`.
- V1b `-Ui select-ugo -Shots`로 PNG 한 장을 남기고 새 sonnet이 눈 판정: 첫 판정 **불합격**(막는 법 칸이 4줄만 보이고 버릇 줄이 "…"로 잘림) → 고친 뒤 두 번째 **PASS**(말줄임 0 · 밀치기 → 빠지기 → 버릇 차례 · 겹침 0).
- `-Full`(C2 `7aeffb8` 뒤, 메인 `check.ps1 -Turn story-086c -Full -Budget 450` — PARTIAL → OK): 테스트 350(빠른 341 + 통계 9) ALL PASS · 스모크 · 카운터 23 · storygold 42 · 100 · 상대 57 · 패턴 125 · UI 152 모두 바탕(C1)과 같음 — 087의 믿는 바탕
- 확인 못 한 것: 손맛(줄을 읽고 교전에서 멈추는가 — 판 S-S (라) 덧) · 게임 창에서의 실제 입력 · 우고 2~5단 화면의 실제 모습(버릇 줄이 잘리는 줄 알고 둠 — 아래).

## 3. 설계 문서와 다르게 구현한 부분과 이유

- **밀치기 단계의 한도를 `HELP_LINES − 1`로**(계획은 5줄): 연습 도움말 Label의 높이가 `글꼴 높이 × 5`인데 문단 간격이 더 붙어 문단이 여럿인 5줄은 4줄만 든다 — `help_lines()`는 5로 세어 든다고 봄(위험 R2가 현실이 됨, V2 첫 판정에서 찾음). R2의 처방 안에서 짧은 꼴을 한 칸 더 줄였다. 우고 1단은 4줄이 모두 보인다.
- **T491 ③**: 계획의 "`HELP_WITHDRAW_SHORT`의 머리(`%` 앞)가 없다"는 긴 `HELP_WITHDRAW`가 같은 머리로 시작해 거짓 실패라 "짧은 꼴 전체와 같은 줄이 없다"로 구현했다.
- 구현 뒤 메인이 고친 셋: `HELP_WITHDRAW` 줄의 공백 변경 되돌림 · 안 쓰는 테스트 상수 뺌 · 테스트 파일에 `Controls` preload 더함(첫 check가 파싱 오류).
- **남은 것**: 우고 2~5단은 이어 베기 · 높이 · 밀치기 · 빠지기 · 버릇이 5문단 5줄이라 버릇 줄이 화면에서 여전히 잘린다(글에는 있고 툴팁에 온전). 뿌리는 Label 높이가 문단 간격을 치지 않는 것(BACKLOG 086c-2) — 모든 선택 화면 배치가 움직여 여기서 안 했다. 다른 상대의 5줄 다문단 도움말이 이미 잘리는지도 훑지 않았다.

## 4. 사용자가 결정해야 할 것

- (차단 아님) BACKLOG 086c-2 — 도움말 칸의 높이를 문단 간격까지 쳐 주는 작은 UI 계획을 지금 할지(모든 선택 화면이 UI DIFF) · 둘지.
- (차단 아님) 판 S-S (가) · (라)의 답에 따라 밀치기 줄의 글(2501)과 귀띔(086c-1)이 바뀔 수 있다.

## 5. 다음 작업 제안

- **087**(연계 ⑪ 순례자와 성유물 · ⑫ 역병 뒤의 의사 — 우고의 첫 얼굴). 계획 번호가 바뀌므로 `/clear` 뒤 "계획 계속 진행해줘".
