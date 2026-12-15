# 계획 R11a — 카운터 덤 글 한 줄 + 넬라 판의 덤

- 계획 번호: R11a (로드맵 `docs/plans/R11-fourth-bundle-roadmap.md` v1.2 — 6절 R11a 줄 204행, 5절 E2 · E3 · E4, 위험 W2 · W3 · W4, 7절 "R11a가 판 R14에 닿는 자리" 228행, 8절 번호, 9절 R11a 줄 255행. 넷째 묶음의 첫 덧계획 — 늘 선다, 판 R14에 안 걸림)
- 버전: **v1.2** (2026-12-15 — 검토 2회차: design APPROVE · tech REVISE(T1 풀림, 신규 T2 — 봇의 문이 읽을 수가 출력에 없음). T2의 통과 조건 (가)를 메인이 5308 · 확인 절에 그대로 반영(`score,` 줄의 `100점 + 부분`), 셋째 검토 없이 간다. 아래는 v1.1의 고침 — 검토 1회차의 차단 둘을 메인이 반영. design D1: 봇의 문에 아는 손의 끝내는 수(5308 · 확인 절 "봇의 문" · 사용자 결정 ②). tech T1: ⑤b의 기준 수가 기록에 없으면 문을 "실패를 낸다"로 줄임(작업 0-4 · 테스트 ⑤b), 위험 R2에 ⑤b, 작업 2-3의 "⑤b · ③" → "⑤b · ②". 비차단: 확인 "C2 뒤 ①"에 PARTIAL 알림, BACKLOG에 반응 줄의 "덤" 낱말)
- 개발 단계: CLAUDE.md 9장 단계 밖 갈래(규칙 갈래 R — 진행 중 ②). 어느 단계로도 넘어가지 않는다.
- 작업 나무: `C:/godot/bravi-r02b`, 가지 `R11a-extra-line`(바탕 `c4f619f` — R11 로드맵 커밋). 아래 경로는 모두 이 폴더 기준. `C:/godot/bravi`는 읽지도 고치지도 않는다. 스토리 나무 `C:/godot/bravi-096e2`는 읽기만(작업 0-2).
- 검토: 카운터 화면 · 조건(덤) · 일정의 판(6일차)이 걸린다 — **design · tech 둘 다**.

## 사용자 결정 필요

없음(막는 것 없음 — 글자는 5294 그대로, 시작 값 · 덤 글 · 테스트 이름은 위임, 로드맵 3절 132행). 아래 셋은 **터질 때만** 메인이 선택창 하나로 묻는다(대신 고르지 않는다):

- ① **W3 — 값이 도움말에 숨음**: design 검토가 "맡기 전 카운터에서 팁 +n · 감점이 안 보인다"를 차단으로 들면 → (가) 5294 그대로(값은 단추 도움말) / (나) 단추 글에 값을 붙임("덤 주문도 맡는다 (팁 +n)" — 5294의 글자를 바꿈). 답이 (나)면 C1의 1-1 · T558 ①만 바뀐다.
- ② **W4 — 넬라 판의 덤이 이름뿐**: 봇 `washx`(모르는 손 60판)의 감점이 든 판이 **6 이하**(10%)이거나, `washxarm`(아는 손)의 감점이 든 판이 **30 넘음**(피할 길이 없음)이거나, `washxarm`의 해낸 판 수가 `ledger`보다 **6 넘게 적으면**(덤을 지키면 판을 못 끝냄 — D1) → (가) 받아 주기 × 찌르기 금지 그대로 / (나) 짝 표 ○ 안의 다른 덤(받아 주기 × 종 전에 — 사연에 실마리가 없어 `ask_line`이 홀로 말함). (나)면 C2의 2-1 덤 칸 · T561 표 · T490 줄 · 덤 글이 바뀐다(design 재검토).
- ③ **W2 — 한 줄을 덜어도 넘침**: C2에서 넬라 판(카드 꼴 · 진짜 하루 꼴 어느 하나라도)이 T562 · counterfit을 못 넘고 `ExtraLine`이 이미 한 줄이면(`ask_line`을 줄여도 줄이 안 준다) → (가) 넬라 판의 덤을 다시 뺌(C1은 남김, BACKLOG R10d-5를 "판 하나 부족"으로 다시 엶) / (나) 사연 둘째 문단을 한 줄 줄임(스토리 갈래와 함께 — 5281의 "사연 0줄"을 깸). `ExtraLine`이 두 줄로 감겨 넘친 것이면 묻지 않고 `ask_line`을 줄인다(위임 — W2).

보고서 4번에 알릴 것(답 불필요): R11a가 끝나면 6일차 넬라 판으로 진짜 하루의 덤을 4일차 저장(`tools/play-story-ch1.ps1`)에서 이틀 만에 볼 수 있다 — 판 R14를 그 뒤에 하면 덤 물음(R14-6 · 8 · 9)이 가볍다(로드맵 4절 178행).

## 근거

- **사용자 결정**(뒤집지 않는다): 5294(R10d-5 — 맡기 전 덤 글은 한 줄 "덤 주문 — …", "맡으면 …, 팁 최대 +n"은 단추 도움말로, 그 뒤 넬라 `washer_ledger`에 받아 주기 × 찌르기 금지 덤). 5267(판 R13 — 덤 감점 25 · 팁 몫 = 팁 상한의 절반 올림, 받아 주기 × 찌르기 금지도 "다른 손"). 5300~5303(범위 물음의 답 — 이 계획엔 안 걸림), 5304(R11x는 판 R14 뒤).
- **넘친 경위**(5285): R10d C2의 첫 check에서 `counterfit counter-washer-ledger bubble 830x459 (set 830x440)` · 글 바닥 513(한도 494), 같은 넘침이 `counter-tale-first`에도. 그때 T558 ②는 통과했다 — 헤드리스에서 줄바꿈 라벨(사연 20pt)의 높이가 안 서고, `_check_bubble`(`tests/extra_order_tests.gd` 586~639행)은 덤 줄이 늘어나는 높이만 쟀으며, 그 하루는 평판 규칙 없이 만들어 `ReputationHint` 줄이 빠졌다(`ui_shots.gd` `_new_day` 344~347행은 평판 규칙을 넣는다). 줄 하나(18pt — 어림 24~27px)를 덜면 459 → 432~435, 여유 5~8px(W2).
- **카운터 코드**(`scripts/commission/counter.gd`): 상수 57~63행(`EXTRA_OFFER := "덤 주문 — %s\n맡으면 %s, 팁 최대 +%d"` 58행 · `EXTRA_TAKEN` 59 · `EXTRA_BUTTON` 60 · `EXTRA_BUTTON_TAKEN` 61 · `EXTRA_BUTTON_RECT` 63). 말풍선 240~281행(`BUBBLE_RECT`, 사연 `Dialogue` 20pt 247행, 조건 18pt 257행, `ExtraLine` 258~260행, 빈자리 262~265, `ReputationHint` 266~270, `HaggleLine` 272~274, 상대 줄 278, `PayLine` 280). 단추 297~301행. `_refresh_extra()` 673~686행 — `_refresh_haggle()` 끝(669행)에서 불려 흥정 뒤에도 팁 몫(`day.extra_tip_gain()`)을 다시 채운다. `_on_take_extra()` 690~695행. `EXTRA_OFFER`를 쓰는 곳은 686행 하나(Grep).
- **같은 꼴의 도움말**(5244): 연습 카드의 둘째 단추 `CommissionStartExtra`(`scripts/commission/commission_select.gd` 780~793행) — `tooltip_text = "%s\n%s · 팁 최대 +%d" % [ask_line, describe(), tip_bonus]`. 이 계획은 그 파일을 0줄 고친다.
- **잼의 꼴**: counterfit(`tests/ui_shots.gd` `_counter_lines` 2541~2581행 — 말풍선 = `Dialogue`의 조상 `PanelContainer`, 높이 `panel.size.y`, 글 바닥 `_labels_bottom`)과 판정(`tests/run_ui_shots.ps1` 313~320행 — 830x440 · 글 바닥 ≤ 494 = 70 + 440 − 16). 말풍선 안쪽 폭 786(`counter_pages_tests.gd` 790 · 933행 — 830 − 22 × 2), 글꼴 셈의 꼴 `maxf(label.get_minimum_size().y, font.get_multiline_string_size(…, 786.0, 20).y)`(933행). 찍기는 한 장에 counterfit 한 줄이라 맡은 뒤의 꼴은 따로 찍어야 한다. UI 장 수 `run_ui_shots.ps1` 91행 `$count = 160`.
- **카운터 장**(`tests/ui_shots.gd`): `_counter_washer_ledger` 1099~1105(카드 꼴 — `_new_day([넬라, 고리대금, 가난한 손님])`, 6일차, 플래그 `tomaso_helped` · `sparred_master`), `_counter_extra` · `_counter_extra_taken` 1118~1132(시험 `r10b_hold_no_thrust`), `_counter_sequel` 1151~1157 · `_counter_bet_falls` 1205~1206(13일차), `_tale_morning` 1430~1434 · `_tale_meet` 1438~1442 · `_counter_tale_first` 1498~1502(진짜 6일차 — 앞 둘을 치르고 셋째 넬라) · `_counter_tale_return` 1512~1516(7일차 — 6일차에 못 만난 넬라가 둘째로), `_real_first_day` 1219~1223. 장 목록 116 · 120 · 127 · 183행.
- **테스트의 자리**(`tests/extra_order_tests.gd`): 상수 22~47행(`REAL_EXTRA` 26 · `FALLS_BELL` 28 · `MONEY_PATHS` 29 · `MONEY` 33~37 — `hold` 줄 `[60, 70, 62, 25]` · `[72, 82, 44, 26]`), `list()` 54~61, T558 `t558_screens` 482~490 · `_check_counter` 494~516(507 · 513행이 덤 글을 본다) · `_check_bubble` 586~639 · `_check_real_card` 684~708, `_check_trial_copy` 714~723, `_money_record` 758~780(시험 `hold`의 길 — 775~780), `_money` 784~799, T561 `t561_real_extra` 834~864, `_check_money` 868~877. 넬라 판은 시험 `r10b_hold_no_thrust`와 상대(03 로렌초) · 자세 7 · 3 · 받아 주기 8 · 먼저 댐 35 · 기본 40 · 팁 20 · 흥정 별 2가 같다(평판 칸만 다름 — 돈 표는 평판 덧붙임 0 기준이라 안 걸림).
- **대본 채점**(`tests/score_script_tests.gd`): `ROW_COUNT := 167`(18행), T490 이름 "의뢰 쉰셋"(24행), `_row_x` 85~88, 시험 받아 주기 줄 485~494(`held_thrust` · `held_slash`), `bet_falls` 줄 495~499. `washer` 줄은 지금 0(5285에서 뺐다).
- **봇**(`tests/verify.ps1`): `ledger*` 159~163행, `betx` 508~509행, 걸음 이름 표 128행, 거름 줄 582행 `if (@('betx') -contains $step) …`. `-Extra` 인자는 R10d C1이 만들었다(5282).
- **넬라 판**(`data/commissions/variants/washer_ledger.tres`, 41행 — 지금 덤 없음): ext 3~8행 · sub `condition_hold` 10~15행 · `conditions` 27행 · `load_steps=8`(1행). 사연(20~21행)은 280자 가까움 — 이 계획은 한 글자도 안 고친다. 반쯤 줄 35행 "이기긴 했는데 먼저 찔렀다고 한 줄 적혔대요. …", 6일차 `data/days/day_06.tres`는 0줄.
- **규칙 문서**: `docs/rules/commissions.md` 69행(덤 주문 단락 — "진짜 판 하나 … 넬라는 넘쳐 뺐다"), 77행(데이터 규칙 여섯), 79행(화면 셋 — 맡기 전 두 줄), 82행(봇 띠는 진짜 판에 쓸 때 — R10b-1), `docs/rules/day-and-reputation.md` 16행(진짜 하루에는 13일차 하나).
- **확인의 길**: `scripts/*`는 `tests/impact.psd1` 32행 FullFast — C1의 check는 tests 전부 · UI 전부를 고른다(`-Budget 450`이면 몇 번 `PARTIAL`). `-Ui`는 조각(앞머리) 이름, `-Shots <폴더>`는 장을 남긴다(`check.ps1` 15행). 판 R14의 장은 R10e가 `-Shots`로 `docs/reports/boards/R14/main-ui0/ui/`에 남겼다(5292 ③).
- **번호 자리**: 로드맵 3절 결정 줄 5300~5304는 아직 `docs/DECISIONS.md`에 없다(이 계획의 C3가 옮김). 이 계획의 결정은 **5305~5311**, 테스트 **T562**(로드맵 8절 — T562~T600이 이 묶음의 자리). 작업 0-1이 다시 본다.

## 목표와 범위

이번 작업으로 확인할 결과:

1. **카운터의 맡기 전 덤 글이 한 줄**이다 — `ExtraLine` "덤 주문 — <ask_line>", "맡으면 <덧조건 글>, 팁 최대 +n"은 단추 `ExtraOrder`의 도움말(흥정 뒤에도 그때의 n). 맡은 뒤 한 줄 "맡은 덤 주문 — …, 팁 최대 +n" · 보수 줄 · 정산 · 채점 · 연습 카드는 그대로.
2. **덤이 있는 모든 판의 카운터 말풍선이 830x440 · 글 바닥 494 안**(맡기 전 · 맡은 뒤)임을 데이터 규칙(T562)이 잡고, 그 규칙이 **R10d 때의 두 줄 꼴을 실패로 잡으며 그 수가 counterfit 459 · 513과 ±6px 안**이다(반증). 창의 counterfit 장이 마지막 판정이다.
3. **6일차 넬라 판에 덤이 선다** — 받아 주기 8 × 찌르기 금지 25 · 팁 +10. 안 맡으면 채점 · 이벤트 · 걷기가 글자까지 옛 그대로, 맡으면 대본 줄(지킴 100 · 한 번 75 · 두 번 50)과 돈 표가 맞는다.
4. **봇으로 받아 주기 × 찌르기 금지의 띠를 처음 잰다**(BACKLOG R10b-1) — 모르는 손 · 아는 손 60판씩, 감점이 든 판 수 · 판 길이.
5. **판 R14가 새 꼴을 본다** — UI 장을 다시 찍어 갈고, "켜는 길"에 6일차 넬라 판 한 줄.

범위 밖: 사연 · 반응 · 흥정 · 거절 줄과 값 고침, 다른 풀 판의 덤(R11c), 연습 카드의 단추(`commission_select.gd` 0줄 — R14-13 ④), 결투 화면 · 판정 · 뇌 · 상대 · 정산 코드(`settlement.gd` · `day_state.gd` 0줄), `data/days/` · `data/tales/` · `data/story/` 0줄, `docs/story/characters.md` 0줄(인용 글이 안 바뀐다), 판 R14의 물음 열셋의 글자, 창 확인(playtester — 사용자가 청할 때만).

## 설계 결정 (임시 — "메인이 대신 고름"(로드맵 3절 132행 — 시작 값 · 덤 글 · 테스트 이름은 위임). 5294의 글자를 바꾸는 고침은 위임 밖. 번호는 작업 0-1이 다시 본다)

| 결정 | 내용 | 까닭 | 되돌리기 |
|---|---|---|---|
| 5305 | **카운터 덤 글 한 줄**(E2): `EXTRA_OFFER := "덤 주문 — %s"`(ask_line 하나), 새 `EXTRA_HELP := "맡으면 %s, 팁 최대 +%d"`를 `_refresh_extra()`가 맡기 전마다 `_extra_button.tooltip_text`에 채운다(흥정 뒤 바뀐 n도 따라감). 맡은 뒤에는 `tooltip_text = ""`(맡은 줄이 같은 값을 이미 말한다 — "맡으면"이 거짓이 된다). `EXTRA_TAKEN` · 단추 글 · 자리 · 맡은 뒤 줄은 그대로. 덤 칸이 빈 판은 노드가 안 서니(258 · 297행의 `offered_extra()` 가름) 한 줄도 안 바뀐다 | 5294의 글자 그대로. 연습 카드의 둘째 단추가 이미 같은 손(5244)이고, 흥정 단추처럼 값을 볼 사람은 마우스를 올린다. 줄 하나(24~27px)가 넘침 19px을 돌려받는다 | 쉬움 — 상수 둘 · 함수 한 덩이 |
| 5306 | **말풍선 규칙 T562**(E3): 카운터 장을 찍기와 같은 길로 세우고(카드 꼴 — `ui_shots.gd` `_new_day`처럼 경제 · 카탈로그 · 평판 규칙, 판을 첫 손님으로, 날 · 플래그는 판마다 / 진짜 하루 꼴 — `_tale_morning` · `_tale_meet`처럼) **말풍선의 필요 높이를 글꼴로 센다**: 말풍선 상자(`Dialogue`의 부모 상자)의 보이는 자식마다 — 줄바꿈 라벨은 줄 수 N(= 그 폭 786에서 글꼴로 끊은 줄)으로 `N × 줄 높이 + (N − 1) × line_spacing`과 `get_minimum_size().y` 가운데 큰 값, 그 밖은 `get_combined_minimum_size().y` — 의 합 + 상자의 `separation` × (보이는 자식 − 1) = 글 높이 H. 필요 높이 = H + (배치 뒤 말풍선 높이 − 상자 높이), 글 바닥 = 상자 위 y + H. 문: 필요 높이 ≤ 440 · 글 바닥 ≤ 494 · 맡기 전 `ExtraLine`이 한 줄. **반증**이 같은 테스트 안에 산다(아래 T562 ⑤). 옛 `_check_bubble`(T558 ②)은 지운다 — T562가 같은 판을 더 세게 본다 | 넘침을 판 하나씩 찍기에서 알아채던 것을 데이터 규칙으로 앞당긴다(R11c가 판을 더할 때도 같은 문). 옛 셈이 놓친 두 까닭(사연 높이 · 평판 줄)을 찍기와 같은 하루로 막고, 앞당긴 문이 실제 넘침을 못 잡으면 문이 아니니 반증으로 가른다 | 쉬움 — 테스트 하나. 반증이 안 서면 "어림"으로 내림(위험 R2) |
| 5307 | **넬라 판의 덤**(E4 — R10d 5278 · 5279 · 5281 · 5284 그대로): `ForbidCondition` `kind` 0(찌르기) `penalty_per` 25, `tip_bonus` 10(팁 상한 20의 절반 올림), 글 — `ask_line` "할 수 있다면 다 받은 뒤에도 찌르지는 말아 주세요."(29자) · `done_line` "세라피나가 장부를 뒤져도 찌른 데가 없대요."(24) · `missed_line` "세라피나가 찌른 자리에 밑줄을 그었대요."(22). 자리는 5284(1행 `load_steps` 8 → 12 · 8행 뒤 ext 둘 · 15행 뒤 sub 둘 · 27행 뒤 `extra_order`), 사연 · 반응 줄 0줄, 지우는 줄 0 | design 검토를 한 번 넘은 글이고(R10d v1.1), 반증의 459 · 513이 이 글로 잰 수다 — 글을 바꾸면 반증의 기준이 흔들린다. 5242 ⑥: 한 번 어김 75 = 해냄 줄 "장부에 비겁했다는 말이 한 줄도 없대요" + 놓침 "밑줄을 그었대요", 두 번 50 = 반쯤 줄 "먼저 찔렀다고 한 줄 적혔대요"(밑줄이 한 줄이 됨) — 참(R10d 5278 까닭) | 판 단위 — `.tres`의 덧붙인 줄과 T561 표 · T490 줄 |
| 5308 | **봇 걸음 둘**(E4 · W4): `washx` = `ledger` + `-Extra`(모르는 손 — 가운데 받아치기가 찌른다), `washxarm` = `washx` + `-Counter arm -Finisher arm`(아는 손). 거름 줄은 `betx`와 같은 꼴. **문**: 두 걸음 모두 평균 판 길이 30~180초, `washx`의 감점이 든 판 > 6/60, `washxarm`의 감점이 든 판 ≤ 30/60, **아는 손이 판을 끝낸다(D1)** — `washxarm`의 `score,` 줄의 **`100점 + 부분`**(감점 뒤 0이 아닌 판 — tech T2: `score,`의 수는 덧조건 감점을 뺀 값이라 `100점`만 세면 끝냈어도 감점이 든 판이 빠진다)이 `ledger`의 `100점 + 부분`보다 6/60 넘게 적지 않다. 감점이 쌓여 0이 된 판이 `0점`에 섞일 수 있다는 것은 INFO로 둔다(찌르지 않고도 받아 주기를 끝낼 길이 있다는 증거. 시간 끝까지 끌린 판은 감점 0이어도 여기서 걸린다). 두 걸음의 시간 끝 판 수는 INFO로 적는다. 밖이면 멈추고 W4의 물음(사용자 결정 ②). `stat,` 줄은 `ledger`와 꼬리표 `,extra`만 다르다(봇은 덧조건을 코어에 안 넘김 — 같은 판정의 증거) | R10b 위험 R4("마무리 한 칼뿐")를 봇으로 거른다. 걸음 이름은 로드맵이 `washx`로 적었고 `ledgerx`(R10d가 만들었다 지운 이름)와 안 겹치게 | 쉬움 — 걸음 둘 |
| 5309 | **UI 장 하나 더 · 고름 표**: 새 장 `counter-washer-taken`(카드 꼴 넬라를 맡은 뒤 — 가장 빠듯한 판의 맡은 뒤를 창에서 본다), `$count` 160 → 161. `tests/impact.psd1` 38행 `commissions` 규칙의 Ui에 `'counter-washer'` · `'counter-bet-falls'`를 더한다(덤 판의 `.tres`가 바뀌면 그 카운터 장을 찍기가 고른다) | 헤드리스 셈은 한 번 놓친 적이 있다 — 맡은 뒤의 창 판정도 하나는 둔다. 덤 판 전부 × 둘로 넓히는 것은 반증이 안 설 때만(R2) | 쉬움 — 장 하나 · 표 두 조각 |
| 5310 | **판 R14의 장 갈기**(로드맵 7절 228행): `-Shots`로 `counter-bet-falls` · `counter-extra` · `counter-extra-taken` · `settle-extra`를 다시 찍어 `docs/reports/boards/R14/main-ui0/ui/`의 같은 이름을 갈고, `counter-washer-ledger.png`를 더해 "UI 장 넷" → "다섯". "켜는 길"의 진짜 하루 줄에 넬라 판 한 줄, 물음 열셋의 글자는 0줄 | 판 R14가 새 꼴(한 줄 · 도움말)을 묻게 | 쉬움 — 문서 · 장 |
| 5311 | (C3) **확인** — 작업 0 · C1 · C2의 check 요약 · T562 INFO 수 · 봇 수 · 눈 판정 · 고친 값이 있으면 | 기록 | — |

## 작업 0 (구현 전, 메인 — 깨끗한 나무에서)

| # | 할 일 | 기록 |
|---|---|---|
| 0-1 | `git -C C:/godot/bravi-r02b log --oneline -1`이 `c4f619f`(또는 그 위 이 계획 파일의 커밋)인지, 가지 `R11a-extra-line`. 번호: `docs/DECISIONS.md`에 `^- 53(0\d\|1[01])\.` 0건(5300~5304가 아직 없음도 확인), `tests/`에 `T562` 0건. 스토리 나무도 `C:/godot/bravi-096e2/docs/DECISIONS.md`의 `^- 53\d\d\.` · 그 `tests/`의 `T56[2-9]` 0건(로드맵 8절). 새 이름 Grep 0건(`*.gd` · `*.ps1` · `*.psd1`): `EXTRA_HELP` · `t562` · `_bubble_need` · `R10D_OFFER` · `WASHER_PATH` · `CARD_DAYS` · `washx` · `_counter_washer_taken` · `counter-washer-taken`. 모자라면 다음 빈 번호 | 보고서 1번 |
| 0-2 | **스토리 나무 겹침**: `git -C C:/godot/bravi-096e2 merge-base HEAD <이 나무의 main>`으로 갈림을 찾고 `git -C C:/godot/bravi-096e2 diff <갈림> HEAD --stat -- data/commissions/variants/washer_ledger.tres data/days/day_06.tres scripts/commission/counter.gd tests/extra_order_tests.gd tests/score_script_tests.gd tests/ui_shots.gd tests/run_ui_shots.ps1 tests/verify.ps1 tests/impact.psd1`. 볼 것: 그쪽 `washer_ledger.tres`가 5307의 자리(1행 · 8행 뒤 · 15행 뒤 · 27행 뒤)와 맞닿는지(사이에 손대지 않은 줄 하나 이상이면 됨), 넬라의 사연 · 반응 줄을 고쳤는지(고쳤으면 그 글로 5307의 "이어 읽기"를 다시 보고 어긋나면 덤 글만 고침 — 메인), 그쪽 `counter.gd`(089 · 090이 고친 파일 — 로드맵 R10 W1)가 57~63 · 673~686행 둘레를 고쳤는지 | 지시문 · 알림 절 |
| 0-3 | **바탕**: `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r11a -Budget 450 -Bots ledger`(전경, `PARTIAL`이면 다시). 기대 `CHECK: OK`, 열쇠가 `k1-22961da`(R10e의 `-Full -Long` OK 트리 — 문서만 더한 트리라 같아야 함). `ledger`의 `stat,` 줄을 그대로 적는다(C2 뒤 `washx` · `washxarm`과 견줌) | 보고서 2번 |
| 0-4 | **반증의 기준 수**: R10d C2 첫 check의 로그가 남아 있으면(`C:\godot\.bravi-verify-cache` 또는 그때의 `logs:` 폴더 — `counterfit,counter-tale-first,` · `counterfit,counter-washer-ledger,`를 Grep) 두 장의 높이 · 글 바닥을 적는다. `counter-washer-ledger`는 5285의 459 · 513, `counter-tale-first`는 로그에 있으면 그 수, 없으면 **기준 수를 짐작하지 않는다(T1)** — ⑤b의 문을 "규칙이 실패를 낸다(tall > 440 또는 bottom > 494)"로 줄이고, 5285의 459 · 513과의 차이 · ⑤a 셈과의 차이는 INFO로만 남긴다(통과 조건 아님). 보고서에 "기록 없음 — ⑤b는 실패 여부만" | C1 지시문의 `R10D_TALL` · `R10D_BOTTOM` |
| 0-5 | 근거의 파일:줄 다시 보기 — `counter.gd` 57~63 · 256~260 · 297~302 · 669 · 673~695, `extra_order_tests.gd` 22~47 · 54~61 · 482~516 · 586~639 · 684~723 · 758~799 · 834~877, `score_script_tests.gd` 18 · 24 · 485~500, `ui_shots.gd` 32 · 116 · 344~347 · 1099~1132 · 1219~1223 · 1425~1442 · 1498~1516 · 2541~2581, `run_ui_shots.ps1` 91, `verify.ps1` 128 · 159~163 · 508~509 · 582, `impact.psd1` 38, `washer_ledger.tres` 1 · 8 · 15 · 27. 옮겨졌으면 지시문의 줄 번호를 고친다. 아울러 `ui_shots.gd`에서 `USURER_PATH` · `POOR_PATH` · `STORY_SEEN`의 값을 적는다(T562가 같은 값을 쓴다) | 지시문 |
| 0-6 | W7 다시 보기: `data/days/day_06.tres`의 앞 셋(지금 `pair_hatter` · `dun_master` · `washer_ledger`)에 `^modifiers`가 있는 판 0, `tests/golden/story_walk_100.txt` 6 · 7일차 줄의 만난 손님. 걷기 · 봇이 덤을 안 고르는지 — `take_extra\|with_extra_order`가 `tests/story_walk.gd` · `tests/*walk*.gd` · `tests/duel_bots.gd`에 0건(`tests/duel_stats.gd`에는 `--extra` 덩이의 하나만) | 보고서 2번 |

(R09h-3 — `commissions.md` 37 · 38행 · `day-and-reputation.md` 16행 다시 쓰기 — 은 로드맵 2절 #12대로 메인이 계획 없이 이 계획 **앞에** 하면 C3의 문서 고침과 안 겹친다. 안 했으면 C3는 아래 적은 줄만 고친다.)

**구현자 지시문에 옮길 것(모든 C 공통)**: Edit로만 고치고 다시 읽지 않는다. 세션 폴더 밖(`C:/godot/bravi-r02b`)의 파일은 고칠 범위를 offset · limit으로 한 번 Read한 뒤 Edit. 30KB 넘는 파일(`tests/ui_shots.gd` · `tests/verify.ps1` · `tests/extra_order_tests.gd` 등)은 작업 목록의 줄 범위만 읽는다. 로드한 자원을 고치지 않는다(테스트는 `.duplicate(true)` · `with_extra_order()` · 새로 만든 `ExtraOrder`). 주석은 "왜"만 한 줄. `.ps1` · `.psd1`은 ASCII만(영어 주석). **고치는 기존 줄은 작업 목록에 적은 것뿐**: `counter.gd` 57~58행 · 673~686행, `extra_order_tests.gd` 3행(머리 주석) · 25~29 · 33~37 · 61행 곁 · 487~489 · 506~507 · 513행 둘레 · 586~639(지움) · 715행, `score_script_tests.gd` 18 · 24 · 499행 뒤, `ui_shots.gd` 116행, `run_ui_shots.ps1` 91행, `verify.ps1` 128 · 509행 뒤 · 582행, `impact.psd1` 38행, `washer_ledger.tres` 1행. 그 밖은 새 줄 · 새 함수만. `scripts/duel/*` · `scripts/ai/*` · `*_condition.gd` · `commission.gd` · `commission_select.gd` · `settlement.gd` · `day_state.gd` · `data/days/` · `data/tales/` · `data/story/` · 넬라의 사연 · 반응 · 흥정 줄은 0줄(고쳐야 할 것처럼 보이면 멈추고 보고). 범위 밖은 보고만. Godot는 돌리지 않는다.

## 작업 목록

### C1 — 카운터 덤 글 한 줄 · 단추 도움말 · 말풍선 규칙 T562 (코드 + 테스트, 데이터 0 — 구현자)

| # | 대상 | 할 일 | 확인 |
|---|---|---|---|
| 1-1 | `scripts/commission/counter.gd` 57~58행 | 57행 주석을 `# 덤 주문(R10b 5244 · R11a 5305): 말풍선은 의뢰인이 내미는 한 줄뿐, 덧조건 글 · 오르는 팁 최대는 단추 도움말 — 사연이 긴 판의 말풍선이 넘치지 않게.`로, 58행을 `const EXTRA_OFFER := "덤 주문 — %s"`로, 그 밑에 새 줄 `const EXTRA_HELP := "맡으면 %s, 팁 최대 +%d"` | T558 ① |
| 1-2 | `counter.gd` `_refresh_extra()` 673~686행 | 맡은 가지(678~684): 단추 덩이에 `_extra_button.tooltip_text = ""`를 더한다(그 밖 그대로). 맡기 전 가지 685~686의 `elif _extra_line != null:` → `else:` 안에 `if _extra_line != null: _extra_line.text = EXTRA_OFFER % extra.ask_line` · `if _extra_button != null: _extra_button.tooltip_text = EXTRA_HELP % [extra.modifier.describe(), gain]`. 함수 머리 주석(672행)은 "덤 주문의 단추(도움말 포함)와 말풍선 한 줄을 …"로 한 구절만. 다른 줄 0 | T558 ① · UI `counter-extra` |
| 1-3 | `tests/extra_order_tests.gd` `_check_counter` 506~507 · 513행 둘레 | 507행: `line == "덤 주문 — " + ASK and not line.contains("\n")`(메시지 그대로 꼴). 508행 뒤에 `button.tooltip_text == CounterScript.EXTRA_HELP % [list_of[0].extra_order.modifier.describe(), day.extra_tip_gain()]` and `tooltip_text.contains("팁 최대 +10")`. 513행 뒤에 맡은 뒤 `button.tooltip_text == ""`. 함수 끝에 흥정 꼴 한 덩이: `_haggle_day([_client("을", 100)])` → `haggle(99)`(거절) → 화면을 세우고 단추 도움말의 +n이 `day.extra_tip_gain()`과 같음 · `ExtraLine`에 "팁"이 없음 | T558 OK |
| 1-4 | `extra_order_tests.gd` `t558_screens` 487행 · `_check_bubble` 586~639행 | 487행 `_check_bubble(errs)` 부름과 585~639행(머리 주석 · 함수)을 지운다 — T562가 갈음(5306) | T558 OK |
| 1-5 | `extra_order_tests.gd` 상수(29행 뒤) · `list()` 61행 뒤 · 3행 머리 주석 · 파일 끝 | 아래 "테스트" T562. 상수: `const WASHER_PATH := "res://data/commissions/variants/washer_ledger.tres"`, `const R10D_OFFER := "덤 주문 — %s\n맡으면 %s, 팁 최대 +%d"`(옛 두 줄 꼴 — 반증에만), `const R10D_TALL := 459` · `const R10D_BOTTOM := 513`(작업 0-4), `const R10D_TALE_TALL` · `R10D_TALE_BOTTOM`(0-4), `const CARD_DAYS := {"bet_falls.tres": [13, []], "washer_ledger.tres": [6, ["tomaso_helped", "sparred_master"]]}`(그 밖의 판은 1일차 · 플래그 없음), `R10D_WASHER_ASK` · `_DONE` · `_MISSED`(5307의 글 — C1의 반증은 넬라 사본에 이 글로 덤을 입힌다), `USURER_PATH` · `POOR_PATH` · `STORY_SEEN`(0-5의 값). `list()`에 `{"id": "T562", "name": "덤 판의 카운터 말풍선: 맡기 전 · 맡은 뒤 830x440 · 글 바닥 494 · 덤 줄 한 줄, 옛 두 줄 꼴의 반증", "fn": t562_bubble}`, 머리 주석에 "· T562: 덤 판의 말풍선 규칙(R11a — 5306)" | T562 OK · INFO 줄 |

**C1의 통과 조건**(아래 "확인"): `CHECK: OK` — tests 전부 PASS(T558 · T562 포함), 이벤트 · 걷기 골든 same, UI 160 OK — counterfit 전부 통과, 견줌이 바뀐 장은 `counter-extra` · `counter-bet-falls` 둘까지(바뀜으로 적히지 않아도 됨 — 5286: 글 줄 기록이 덤 줄을 안 볼 수 있다), 그 밖 장이 diff면 멈춤. 눈 판정 통과. T562 ⑤a의 반증이 섰다(INFO 줄의 수가 기준 ±6). 커밋 "R11a C1: 카운터 덤 글 한 줄 · 덧조건 글과 팁 몫은 단추 도움말(5294 · 5305) — T558 ① · T562 말풍선 규칙과 반증(5306), 옛 T558 ② 지움".

### C2 — 넬라 판의 덤 · 테스트 · 장 · 걸음 (데이터 + 테스트 — 구현자)

| # | 대상 | 할 일 | 확인 |
|---|---|---|---|
| 2-1 | `data/commissions/variants/washer_ledger.tres` | 5307의 자리: 1행 `load_steps=8` → `load_steps=12`. 8행 뒤 `[ext_resource type="Script" path="res://scripts/commission/forbid_condition.gd" id="7_forbid"]` · `[ext_resource type="Script" path="res://scripts/commission/extra_order.gd" id="8_extra"]`. 15행 뒤(빈 줄 하나 두고) `[sub_resource type="Resource" id="extra_modifier"]` — `script = ExtResource("7_forbid")` · `kind = 0` · `penalty_per = 25`, 빈 줄, `[sub_resource type="Resource" id="extra_order"]` — `script = ExtResource("8_extra")` · `modifier = SubResource("extra_modifier")` · `tip_bonus = 10` · `ask_line` · `done_line` · `missed_line`(5307 글 그대로). 27행 `conditions = …` 뒤에 `extra_order = SubResource("extra_order")`. 꼴은 `data/trials/r10b_hold_no_thrust.tres` 19~30행과 그 `extra_order =` 줄, 또는 `data/commissions/variants/bet_falls.tres`의 같은 자리. **`modifiers` 줄은 쓰지 않는다**(5242 ①). 지우는 줄 0 | T557 · T561 · T553 · T554 |
| 2-2 | `tests/extra_order_tests.gd` 26 · 29 · 33~37 · 489 · 715행 | `REAL_EXTRA`에 `"washer_ledger.tres": "HOLD+THRUST"`. `MONEY_PATHS`에 `"washer": WASHER_PATH`. `MONEY`에 `"washer"` 줄 — 시험 `hold`와 돈 칸 · 조건 칸이 같으니 `{"plain": [60, 70, 62, 25], "haggle": [72, 82, 44, 26]}`(0-5에서 두 `.tres`의 `base_reward` · `tip_max` · `haggle_*` · `blocks_needed` · `early_touch_penalty` · 자세 칸이 같음을 보고, 다르면 손셈 — 계획에 적은 수와 다르면 멈춤). `_money_record`는 `washer`를 시험 `hold`의 길(775~780행)로 그대로 탄다. `_money`가 `requires_flags`(`tomaso_helped`) 탓에 손님을 못 세우면 `day.flags`에 그 플래그를 넣는 한 줄(작업 0-5에서 `_data_of`의 길을 보고). 489행 뒤 `_check_real_card(errs, WASHER_PATH)`. 715행 목록에 `WASHER_PATH`. 25행 주석의 "판을 더하거나 빼면 이 표와 T490 · 판 R14를 함께 고친다"에 "· T562"를 더함 | T556 ⑩ ① · T558 ④ · T561 OK |
| 2-3 | `extra_order_tests.gd` T562 | 아래 "테스트" T562의 진짜 하루 꼴 ⑤b · ②(넬라의 6일차 셋째 · 7일차 둘째)을 켠다 — C1에서 `WASHER_PATH`에 덤이 없으면 건너뛰던 갈래(T562 ③의 "덤 없음 → INFO만")가 이제 선다 | T562 OK |
| 2-4 | `tests/score_script_tests.gd` 18 · 24 · 499행 뒤 | 499행 뒤에 주석 한 줄 "R11a 넬라 판의 덤(5307): 위 시험 받아 주기 대본이 진짜 판에서 맡음 · 안 맡음으로 갈린다." + 넷: `_row(VARIANTS + "washer_ledger.tres", "받고 찔러 끝냄(덤 안 맡음)", held_thrust, win, 100, 100, true)` · `_row_x(… "받고 베어 끝냄", held_slash, win, 100, 100, true)` · `_row_x(… "받고 찔러 끝냄", held_thrust, win, 75, 75, true)` · `_row_x(… "받고 헛찌르고 찔러 끝냄", held_twice, win, 50, 50, true)` — `held_twice`는 `held_x` 뒤 `_attack(19.0, AR.GRAZE, PART.TORSO)` · `_attack(20.0, AR.HIT, PART.TORSO)`(돈 표 줄 3과 같은 꼴). `ROW_COUNT` 167 → **171**, 24행 이름 "의뢰 쉰셋" → "의뢰 쉰넷" | T490 OK |
| 2-5 | `tests/ui_shots.gd` 116행 · 1105행 뒤 · `tests/run_ui_shots.ps1` 91행 | 116행 `["counter-washer-ledger", _counter_washer_ledger],` 뒤에 `["counter-washer-taken", _counter_washer_taken],`. 1105행 뒤 새 함수 `_counter_washer_taken()` — `_counter_washer_ledger`와 같은 하루에 `day.take_extra()`를 한 뒤 `_screen`, 설명 "카운터: 6일차 넬라 — 덤 주문을 맡은 뒤(받아 주기 + 찌르기 금지)". `$count = 160` → `161` | UI 161 · counterfit 161줄 |
| 2-6 | `tests/verify.ps1` 509행 뒤 · 128행 끝 · 582행 | 509행 뒤: `	# Plan R11a decision 5308: Nella's real board on the extra-order copy. washx = ledger on the copy (the default mid counter thrusts: the unknowing hand), washxarm = the knowing hand (arm counter and finisher).` + `washx = @('-Commission', 'res://data/commissions/variants/washer_ledger.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Patient', '-Extra')` · `washxarm = @(… 같은 앞 …, '-Patient', '-Counter', 'arm', '-Finisher', 'arm', '-Extra')`. 128행의 표에 `washx = 'run_duel_stats.ps1'; washxarm = 'run_duel_stats.ps1';`(`betx` 곁). 582행 `@('betx')` → `@('betx', 'washx', 'washxarm')` | check 표 점검 OK · 봇의 문 |
| 2-7 | `tests/impact.psd1` 38행 | `commissions` 규칙의 `Ui = @('select-many', 'select-story', 'select-posture')` 끝에 `'counter-washer', 'counter-bet-falls'`(5309) | check 표 점검 OK |

(2-6의 `@(… 같은 앞 …)`은 `washx`의 앞 일곱 칸 그대로.)

**C2의 통과 조건**(아래 "확인"): `CHECK: OK` — tests 전부 PASS(T490 171줄 · T553 · T554 · T556 · T557 · T558 · T561 · T562), 이벤트 골든 same, UI 161 OK(counterfit 전부 통과 — 넬라 장 넷 `counter-washer-ledger` · `counter-washer-taken` · `counter-tale-first` · `counter-tale-return` 포함), 바뀔 수 있는 장은 그 넷과 `select-*` 가운데 넬라 카드를 찍은 장뿐(아래 확인 절), 봇의 문(5308), `-Long` OK, 눈 판정 통과. 커밋 "R11a C2: 6일차 넬라 washer_ledger에 덤 — 받아 주기 × 찌르기 금지 25 · 팁 +10(5294 · 5307), T561 · T556 ⑩ · T558 ④ · T562 진짜 하루 꼴 · T490 네 줄 · 장 counter-washer-taken · 걸음 washx · washxarm(5308 · 5309)".

### C3 — 문서 · 판 R14 (메인)

| 대상 | 할 일 |
|---|---|
| `docs/DECISIONS.md` 끝 | 로드맵 3절 결정 줄 5300~5304를 글자 그대로("계획 R11" 머리 한 줄 뒤), 이어서 "계획 R11a" 머리 한 줄 뒤 5305~5310(꼬리 "메인이 대신 고름"), 5311 확인(작업 0 · C1 · C2의 check 열쇠 · T562 INFO의 넬라 여유 px · 반증 수 · 봇 수 · 눈 판정 · 고친 값) |
| `docs/rules/commissions.md` 69 · 77 · 79 · 82행 | 69행 "시험 판 둘과 진짜 판 하나에 있다 — … 넬라 … 뺐다(BACKLOG R10d-5)" → "시험 판 둘과 진짜 판 둘에 있다 — 6일차 넬라 `washer_ledger`(받아 주기 + 덤 찌르기 금지 25 · 팁 +10, 계획 R11a 5307) · 13일차 가스파로 `bet_falls`(…그대로)". 77행 뒤 새 줄 "- 말풍선 규칙(5306, T562): 덤이 있는 판의 카운터 말풍선은 맡기 전 · 맡은 뒤 830x440 · 글 바닥 494 안, 맡기 전 덤 줄은 한 줄. 사연이 280자 가까운 판은 여유가 몇 px라 `ask_line`을 짧게." 79행 카운터 "맡기 전 두 줄 … / 맡으면 …" → "맡기 전 한 줄 "덤 주문 — …"(덧조건 글 · 팁 최대 +N은 단추 `ExtraOrder`의 도움말 — 흥정 뒤의 값을 따름, 맡은 뒤 비움 — 5294 · 5305)". 82행 "받아 주기 × 찌르기 짝의 봇 띠는 진짜 판에 쓸 때 잰다(BACKLOG R10b-1)" → 잰 수(걸음 `washx` · `washxarm`) |
| `docs/rules/day-and-reputation.md` 16행 | "말풍선의 덤 줄" → "말풍선의 덤 한 줄(값은 단추 도움말)", 끝 "진짜 하루에는 13일차 … 하나에 선다(…R10d-5)" → "진짜 하루에는 6일차 세탁부 넬라의 `variants/washer_ledger`와 13일차 노름꾼 가스파로의 `variants/bet_falls` 둘에 선다(계획 R10d · R11a)" |
| `docs/BACKLOG.md` | R10d-5 닫음(취소선 — C1 · C2 커밋), R10b-5 닫음(T562가 갈음 — 반증 수), R10b-1 닫음(봇 수), R07-5에 "넬라 판 팁 몫 10 · 감점 25(5307)" 한 마디. 새 줄 **R11a-2**: 반응 줄의 "덤"(팁) 낱말이 "덤 주문"과 겹침(넬라 `haggle_refuse_line` "덤도 줄일게요" — 덤 판 전부 Grep, 판 R14 뒤에). 그 밖의 새 줄은 터진 것만: W4의 답이 "그대로"였으면 그 수 · 판 R14 R14-8과 함께 / 위험 R2로 "어림"이 됐으면 **R11a-1** 헤드리스 셈의 어긋남(수와 함께) |
| `docs/HANDOFF_BOARDS.md` 판 R14(336~343행) | 5310: 341행 "진짜 하루의 덤 고르기" 줄의 (가) 뒤에 "**6일차 넬라 판에도 덤**(받아 주기 × 찌르기 금지 — 계획 R11a) — 4일차 저장에서 이틀(6일차 셋째 손님, 이야기 손님이라 못 만나면 7일차). R14-6 · 8 · 9는 넬라 판으로도 답할 수 있다(R14-7은 13 · 15일차라 그대로) — 메인이 물을 때 머리말에 '가스파로 판이나 넬라 판 가운데 본 것으로'를 한 줄." 342행 "UI 장 넷" → "UI 장 다섯", 파일 목록 · 설명에 `counter-washer-ledger.png`(6일차 넬라 — 덤 한 줄 · 단추), "덤 줄" → "덤 한 줄 · 단추 도움말(창에서만 보임)". 물음 R14-1~13의 글자 0줄. 장은 아래 확인 절 "판 R14의 장"으로 다시 찍어 간다 |
| `docs/PROGRESS.md` · `docs/reports/R11a-extra-line.md` · `docs/HANDOFF.md` 규칙 갈래 문단 | 보고서(CLAUDE.md 10장 다섯 칸, 2번에 작업 0 · C1 · C2의 check 요약 · T562 INFO · 봇 수 · 눈 판정, 4번에 판 R14 알림 한 줄 — "사용자 결정 필요" 절 끝), PROGRESS 한 문단, HANDOFF "R11a 끝 — 다음은 R11b(차례 + 밀착의 진짜 판 `lace_1`)"(앞 문단은 `HANDOFF_HISTORY.md` 머리로) + 아래 스토리 알림 줄. 같은 R11 번호라 `/clear`는 200k 이상일 때만 |
| `CLAUDE.md` 9장 진행 중 ② | 메인이 한 구절 — "넷째 묶음 R11a 끝, 다음은 R11b" |

## 테스트 (`tests/extra_order_tests.gd` — 도우미는 그 파일의 것: `_d._spawn_screen` · `_d._press` · `_d._record` · `_pages._layout_now` · `_data_of` · `_client` · `_haggle_day`)

**T558 ① 카운터의 덤 글(C1 — 고침)**: 덤 판의 맡기 전 `ExtraLine` == "덤 주문 — " + `ASK`(줄바꿈 없음), 단추 `ExtraOrder.tooltip_text` == `EXTRA_HELP % [덧조건 글, day.extra_tip_gain()]`이고 "팁 최대 +10"을 품음. 누른 뒤 단추 꺼짐 · 글 `EXTRA_BUTTON_TAKEN` · 도움말 "" · `ExtraLine`이 "맡은 덤 주문 — "로 시작(옛 그대로) · 보수 줄의 팁 최대가 오름(옛 그대로). 흥정을 거절당한 하루에서 도움말의 +n == 그때의 `extra_tip_gain()`, `ExtraLine`에 "팁"이 없음. 덤 칸이 빈 판의 노드 0 · 보수 줄(499~501행)은 옛 그대로.

**T562 덤 판의 카운터 말풍선(C1 — 새, 5306)** `t562_bubble()`:

- 도우미 `_bubble_need(screen: Node) -> Dictionary`(`tall` · `bottom` · `extra_lines`): 말풍선 `panel` = `Dialogue`의 조상 `PanelContainer`(counterfit과 같은 길), 상자 `box` = `Dialogue.get_parent()`. 두 번 `_pages._layout_now(screen)` 뒤, 상자의 보이는 `Control` 자식마다 높이 — 줄바꿈 라벨(`autowrap_mode != OFF`)은 `_wrapped_height(label, 786.0)`(아래), 그 밖은 `get_combined_minimum_size().y` — 의 합 + 상자 `separation` × (보이는 자식 − 1) = H. `tall` = H + (`panel.size.y` − `box.size.y`), `bottom` = `box.get_global_rect().position.y` + H, `extra_lines` = `ExtraLine`의 줄 수(없으면 0). 안쪽 폭 786은 `CounterScript.BUBBLE_RECT.size.x − 44`로(상수 하나).
- 도우미 `_wrapped_height(label, width) -> float`: `TextParagraph`에 그 라벨의 글꼴 · 글꼴 크기로 글을 넣고 `width`로 끊은 줄 수 N, 높이 = N × `font.get_height(size)` + (N − 1) × 라벨의 `line_spacing` 테마 상수 + 라벨 `normal` 스타일박스의 최소 높이. `label.get_minimum_size().y`와 큰 쪽. (이 식이 맞는지는 ⑤가 가른다 — 식을 손볼 때는 ⑤의 수를 보고 한 번만, 맞추려고 상수를 더하지 않는다.)
- ① **카드 꼴**: `COMMISSION_DIR` · `TRIAL_DIR`의 `load_tree`에서 `extra_order != null`인 판마다 — `DayState.new(경제, DayData[그 판, 고리대금, 가난한 손님], 카탈로그, null, 평판 규칙)`(`ui_shots.gd` `_new_day` 344~347행과 같은 하루), `CARD_DAYS`의 날 · 플래그(없으면 1일차 · 빈 플래그). 화면을 세우고 쪽으로 듣는 중이면(`is_paging`) 실패 글. 맡기 전 — `tall` ≤ 440 · `bottom` ≤ 494 · `extra_lines` == 1. `ExtraOrder`를 누른 뒤 — 같은 셋(맡은 줄도 한 줄). 판마다 `INFO T562 ① <파일> 맡기 전 <tall>/<bottom> · 맡은 뒤 <tall>/<bottom> · 여유 <440 − 큰 tall>`.
- ② **진짜 하루 꼴**(넬라 — `WASHER_PATH`에 덤이 없으면 `INFO T562 ② 넬라 덤 없음 — 건너뜀`만, C2부터 선다): `ui_shots.gd`의 `_tale_morning` · `_tale_meet`와 같은 길(Session의 경제 · 날 · 카탈로그 · 일정 · 평판 경로, `restore({… "day": d, "money": 999, "owned": [], "reputation": 20, "dice_seed": 7, "flags": 플래그 + [STORY_SEEN]})`, 앞 손님을 맡아 이긴 기록으로 치름) — (6일차, `["tomaso_helped", "sparred_master"]`, 앞 둘) · (7일차, `["tomaso_helped", "sparred_master", "sided_hatter", "dunned_master"]`, 앞 하나). 선 손님이 넬라(`washer_ledger.tres`)가 아니면 실패 글(일정이 바뀜 — 찍기의 `counter-tale-first` · `-return`도 같이 봐야 함). 문은 ①과 같다. `INFO T562 ② <날>일차 …`.
- ③ ①에 든 판 수 ≥ 3(시험 둘 + `bet_falls`; C2 뒤 4)이 아니면 실패 글(판을 못 찾은 것).
- ⑤ **반증**(5306 — 규칙이 옛 넘침을 잡는가):
  - ⑤a(C1부터) 카드 꼴 넬라 사본: `(load(WASHER_PATH) as Commission).duplicate(true)`에 새 `ExtraOrder`(찌르기 금지 25 · 팁 10 · `R10D_WASHER_*` 글)를 입힌 것(C2 뒤에는 진짜 덤이 이미 같은 글이라 그대로 써도 된다) — 6일차 · 플래그는 `CARD_DAYS`. 맡기 전 화면의 `ExtraLine.text`를 `R10D_OFFER % [ask_line, 덧조건 글, day.extra_tip_gain()]`(R10d의 두 줄)로 바꾼 뒤 `_bubble_need`. 문: **규칙이 실패를 낸다**(`tall` > 440 또는 `bottom` > 494) · `absf(tall − R10D_TALL) ≤ 6` · `absf(bottom − R10D_BOTTOM) ≤ 6`. `INFO T562 ⑤a 셈 <tall>/<bottom> · 기준 459/513`.
  - ⑤b(C2부터 — ②가 설 때) 진짜 하루 6일차 꼴에 같은 옛 글 — 기준 `R10D_TALE_*`(작업 0-4 — 기록이 있을 때만 ±6 문. 기록이 없으면 "규칙이 실패를 낸다"만 문이고 수의 차이는 INFO). `INFO T562 ⑤b …`.
  - 둘 다 바뀐 글은 화면에만(로드한 자원 0).

**T561 · T556 ⑩ · T558 ④ · T556 ①(C2)**: 2-2대로 표 · 목록에 넬라를 더할 뿐 함수 몸은 0줄. T561은 넬라에서 짝 `HOLD+THRUST` · 감점 25 · 팁 몫 10 = `ceili(20 / 2.0)` · 감점 < 100 − 팁 문턱 · `modifiers` 빔 · 정산 줄 길이를 본다. T556 ⑩ 넬라 줄: 안 맡음 100 · 맡고 벰 100 · 맡고 한 번 찌름 75 · 맡고 두 번 50의 정산 합이 표와 같음. T557은 덤 판 수 INFO가 진짜 트리 1 → 2.

**T490(C2)**: 2-4의 네 줄 — 안 맡음은 찔러 끝내도 100(옛 셈 그대로), 맡음은 벰 100 · 찌름 75 · 헛찌름 + 찌름 50.

## 확인

메인이 차례대로 돈다. 자동 확인은 `tests\check.ps1`을 **전경**으로, `PARTIAL`이면 같은 명령을 다시(캐시에서 이어 감). 요약 25줄만 읽고, T562 · T556 ⑩ · T561의 INFO 수는 요약의 `logs:` 폴더에서 `INFO T562\|INFO T556 ⑩ washer\|INFO T561`을 Grep해 적는다.

| 때 | 명령 | 기대 |
|---|---|---|
| 작업 0-3 | `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r11a -Budget 450 -Bots ledger` | `CHECK: OK`, 열쇠 `k1-22961da`, `ledger`의 `stat,` 줄 한 줄을 적음 |
| C1 뒤 ① | `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r11a -Budget 450` | `counter.gd`가 FullFast라 tests 전부 · UI 160을 고른다(`PARTIAL` 몇 번). `CHECK: OK` — tests FAIL 0(T558 · T562 PASS), 이벤트 · 걷기 골든 same, UI 160 OK · counterfit 실패 줄 0, 견줌이 diff인 장은 `counter-extra` · `counter-bet-falls`만(둘이 same으로 적혀도 됨 — 5286). 로그의 `INFO T562 ⑤a`가 459 · 513 ±6, `INFO T562 ①`에 시험 둘 + `bet_falls` |
| C1 뒤 ② | `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r11a -Budget 450 -Ui counter-extra,counter-bet-falls -Shots <스크래치패드>\r11a-c1` | `CHECK: OK`, 장 셋(`counter-extra` · `counter-extra-taken` · `counter-bet-falls`)이 폴더에 — 눈 판정으로 |
| C2 뒤 ① | `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r11a -Budget 450 -Bots ledger,washx,washxarm` | `CHECK: OK` — tests FAIL 0(T490 171줄 · T553 · T554 · T556 · T557 · T558 · T561 · T562), 이벤트 골든 same, UI 161 OK(새 장 `counter-washer-taken`은 바탕 없음으로 적혀도 됨) · counterfit 실패 줄 0. `ledger`의 `stat,`이 0-3과 글자까지 같음. 봇의 문(5308). `verify.ps1` · `impact.psd1`이 Full 목록이라 통계 층까지 돈다 — `PARTIAL`이 몇 번 더 나온다(같은 명령을 다시) |
| C2 뒤 ② | `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r11a -Budget 450 -Ui counter-washer,counter-tale-first,counter-tale-return -Shots <스크래치패드>\r11a-c2` | `CHECK: OK`, 장 넷 — 눈 판정으로 |
| C2 뒤 ③ | `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r11a -Budget 450 -Long` | `CHECK: OK` — 걷기 골든(42 · 100 · 500) same, `storylong` OK(걷기는 덤을 안 고른다) |
| C3 판 R14의 장 | R10e 계획(`docs/plans/R10e-*.md`)의 `-Shots` 줄을 Grep해 같은 꼴로 `-Ui counter-bet-falls,counter-extra,settle-extra,counter-washer-ledger -Shots docs\reports\boards\R14\main-ui0` | 장 다섯이 `docs/reports/boards/R14/main-ui0/ui/`에 갈림(옛 넷은 같은 이름으로 덮임, 그 밖 파일이 생기면 지움) |

- **봇의 문(5308)**: `washx` · `washxarm`의 `stat,` 평균 판 길이 30~180초, `washx`의 감점이 든 판(`modscore,` 줄) > 6/60, `washxarm`의 감점이 든 판 ≤ 30/60, `washxarm`의 `score,` 줄 `100점 + 부분` ≥ `ledger`의 `100점 + 부분` − 6(D1 · T2 — 아는 손이 찌르지 않고도 끝낸다. 셀 수는 두 걸음 모두 `score,` 줄의 `100점` 칸과 `부분` 칸의 합이고 `duel_stats.gd`는 고치지 않는다). 두 걸음의 시간 끝 판 수는 INFO. 보고서 2번에 `ledger` · `washxarm`의 해낸 비율과 평균 판 길이를 나란히 적는다. 두 `stat,` 줄은 `ledger`와 꼬리표 `,extra`만 다르다(아는 손은 인자가 달라 `stat,`이 `ledger`와 다를 수 있다 — 그 걸음은 꼬리표 견줌에서 뺀다). 밖이면 C2를 커밋하지 않고 멈춰 사용자 결정 ②.
- **종료 누수**(R10d 5265 꼴): C2 뒤 ① 요약의 `logs:` 폴더에서 `washx` · `washxarm` 로그를 `leaked|still in use|_root != this`로 Grep — **0건**. 한 건이라도 나오면 멈추고 보고.
- **눈 판정**: 메인은 장을 띄우거나 읽지 않고 새 하위 에이전트(`sonnet`)에게 장 경로와 볼 것을 준다 — "말풍선 안 조건 글 바로 밑에 흰 글 **한 줄** `덤 주문 — 할 수 있다면 …`(맡은 뒤 장은 `맡은 덤 주문 — …, 팁 최대 +N` 한 줄)이 있고 `맡으면 …` 줄은 없다, 그 밑 소문 · 흥정 · 상대 · 보수 줄과 안 겹치고 잘리지 않음, 사연이 끝 문장까지 보임(넬라: '실컷 받아 준 다음에 이기면 돼요.'), 왼쪽 아래 단추 `덤 주문도 맡는다` / `덤 주문을 맡았다`가 의뢰인 그림 · `오늘은 그만`과 안 겹침". 판정 줄만 받는다. 도움말은 창에서 마우스를 올려야 보여 장에 없다 — T558 ①이 본다.
- **`select-*`가 diff일 때**(R10d T2 꼴): C2 뒤 ①에서 `select-*` 장이 diff면 그 장이 넬라 카드(둘째 단추 "덤 주문까지 맡는다")를 찍은 것인지 장의 설명 줄 · `story,` 줄로 보고, 그렇다면 눈 판정에 넣어(사연 칸이 끝 문단까지 · 둘째 단추 안 겹침) 통과로 친다. 다른 판이거나 다른 장이 diff면 멈춘다.
- **목록 밖이 같다는 증거**: 이벤트 골든 same, `-Long`의 걷기 골든 same, 덤 없는 카운터 장 same, `ledger`의 `stat,`이 0-3과 같다.

## 위험

- **R1 (W2) 한 줄을 덜어도 넘침** — 넬라 판의 여유는 어림 5~8px다. T562 ① ② 또는 counterfit이 넬라에서 넘치면: `ExtraLine`이 두 줄로 감겼으면 `ask_line`을 줄여 한 줄로(위임 — 글은 "할 수 있다면" · "찌르" · 34자 규칙 안, 5307 표를 고쳐 C3 결정에), 이미 한 줄이면 멈추고 사용자 결정 ③. 말풍선 크기(830x440)는 안 건드린다(모든 판의 바탕이 바뀐다).
- **R2 반증이 안 섬** — ⑤a의 셈이 459 · 513에서 6px 넘게 어긋나거나 옛 두 줄 꼴을 통과시키면, 또는 ⑤b가 옛 두 줄 꼴을 통과시키거나(기록이 있을 때) 기준에서 6px 넘게 어긋나면(T1 — ⑤a와 같은 길. 구현자는 기준에 맞추려고 식을 고치지 않고 수를 보고한다)(5251 · 5285가 한 번 놓친 길): `_wrapped_height`의 식을 ⑤의 수를 보고 **한 번** 손본다(줄 높이 · `line_spacing` · 스타일박스 가운데 무엇이 빠졌는지 INFO로 가름). 그래도 안 서면 E3대로 **어림으로 내린다** — T562 ① ②의 문을 `print("WARN T562 어림 …")`로 바꾸고(통과 조건 아님, ⑤는 INFO), counterfit 장을 덤 판 전부 × 맡기 전 · 맡은 뒤로 넓힌다: 새 장 `counter-blood-extra` · `counter-blood-extra-taken`(시험 `r10b_blood_stand`) · `counter-bet-falls-taken`(+ C2의 `counter-washer-taken`), `$count`를 그만큼, `impact.psd1` `trials` 규칙의 Ui에 `'counter-blood'`. 이 고침은 C1b로 따로 커밋하고 BACKLOG **R11a-1**(셈이 어긋난 수). 그때 넬라 판의 문은 counterfit 넷(`counter-washer-ledger` · `-taken` · `counter-tale-first` · `-return`)이다.
- **R3 (W3) 값이 도움말에 숨음** — 사용자 결정 ①. 판 R14의 물음 R14-6(덤을 고를 만한가)과 판 R15 ①이 마지막 거름.
- **R4 (W4) 넬라 판의 덤이 이름뿐 / 못 피함** — 봇의 문(5308) 밖이면 사용자 결정 ②. 받아 주기는 다 받은 뒤 한 칼로 끝내 찌르기 금지가 마무리 한 칼만 바꿀 수 있다(R10b 위험 R4).
- **R5 넬라 카드(연습)의 높이** — T558 ④ `_check_real_card(WASHER_PATH)`의 `ScreenMargin` 최소 높이가 720을 넘으면(사연이 긴 카드 + 둘째 단추) 멈춘다. `commission_select.gd`는 이 계획 밖이라 사용자 결정 ③과 같은 선택창으로 묻는다((가)를 고르면 덤을 뺌).
- **R6 스토리 나무와 겹침** — 그쪽도 `counter.gd`(089 · 090) · `washer_ledger.tres`를 가진다. 작업 0-2가 맞닿음을 보고, 고침은 상수 두 줄 · `_refresh_extra` 한 덩이 · `.tres`의 덧붙임으로 좁힌다.
- **R7 진짜 하루 꼴이 일정에 기댐** — T562 ②는 6 · 7일차에 넬라가 셋째 · 둘째로 서는 것에 기댄다(`counter-tale-first` · `-return`과 같은 기댐). 스토리 나무가 그 날의 손님을 바꾸면 ②가 "넬라가 아님"으로 실패한다 — 그때는 ②의 날 · 앞 손님 수를 찍기와 함께 고친다(알림 절).

## 스토리 갈래에 알릴 것 (HANDOFF 스토리 알림 줄 — `C:/godot/bravi-096e2`)

| 파일 | 이 계획이 고친 것 | 그쪽이 알 것 |
|---|---|---|
| `data/commissions/variants/washer_ledger.tres` | 덧붙임만 — 1행 `load_steps` 8 → 12, 8행 뒤 ext 둘(`7_forbid` · `8_extra`), 15행 뒤 sub 둘(`extra_modifier` · `extra_order`), 27행 뒤 `extra_order = …` 한 줄. 사연 · 반응 · 흥정 줄 0줄 | 합칠 때 덧붙임으로 풀린다. 그쪽이 넬라의 **사연을 늘리면** T562가 넘침을 잡는다(여유 어림 5~8px — 보고서의 INFO 수) — 사연을 고칠 때는 T562 · counterfit `counter-tale-first`를 함께 본다. 반쯤 줄(35행)을 고치면 "덤 어김(두 번 찌름 50점)에도 참"인지(5242 ⑥) |
| `data/days/day_06.tres` | 0줄 | 6일차 넬라 자리(셋째)가 바뀌면 T562 ② · 찍기 `counter-tale-first` · `-return`이 함께 움직인다(R7) |
| `scripts/commission/counter.gd` | 57~58행 상수 · 새 `EXTRA_HELP` · `_refresh_extra()`(673~686행) | 그쪽 089 · 090의 고침과 맞닿는지는 작업 0-2가 본 대로. 덤 줄은 이제 한 줄이다 — 새 판에 덤을 달 때 말풍선 여유가 한 줄만큼 늘었다 |
| `tests/extra_order_tests.gd` | T558 ①, 옛 `_check_bubble` 지움, T562 새, `REAL_EXTRA` · `MONEY` · `MONEY_PATHS`에 넬라 | 새 판에 덤을 달면 **T562가 그 판의 말풍선을 잰다** — 사연이 280자 가까운 판은 `ask_line`을 짧게 |
| `tests/score_script_tests.gd` | 넬라 네 줄, `ROW_COUNT` 167 → 171 | `ROW_COUNT`는 행 수의 합으로 푼다(R08g-2) |
| `tests/ui_shots.gd` · `tests/run_ui_shots.ps1` | 새 장 `counter-washer-taken`, `$count` 161 | 그쪽 장 수와 합칠 때 더한다 |
| `tests/verify.ps1` · `tests/impact.psd1` | 걸음 `washx` · `washxarm`, `commissions` 규칙 Ui에 `counter-washer` · `counter-bet-falls` | 표의 한 칸 덧붙임 |

## 판 R14에 닿는 것

C3의 `docs/HANDOFF_BOARDS.md` 줄 그대로(5310): UI 장을 다시 찍어 `docs/reports/boards/R14/main-ui0/ui/`를 갈고 넬라 장을 더해 다섯, "켜는 길"의 진짜 하루 줄에 6일차 넬라 판 한 줄 · 물을 때의 머리말 한 줄. 물음 R14-1~13의 글자 · 답의 자리(5295~5299)는 0줄. R14-13 ④(연습 카드의 단추)는 이 계획이 안 건드린다.
