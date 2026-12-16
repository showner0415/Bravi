# 계획 R10d — 조건 협상 ㄴ: 진짜 판 둘에 의뢰인의 덤 주문 (넬라 · 가스파로)

- 계획 번호: R10d (로드맵 `docs/plans/R10-third-bundle-roadmap.md` 6절 R10d 줄 220행 — 셋째 묶음의 덧계획, R10c ㄴ 뒤 · R10e 앞)
- 버전: **v1.1** (2026-12-14)
- 고침(v1.1 — 메인, 검토 1회차 tech REVISE): T1 C2 확인에 봇 로그의 종료 누수 Grep 한 줄(확인 절 "종료 누수" 줄) · T2 `select-story` 장이 diff일 때의 처리(확인 절 "목록 밖이 같다는 증거" 줄 뒤).
- 개발 단계: CLAUDE.md 9장 단계 밖 갈래(규칙 갈래 R — 진행 중 ②). 어느 단계로도 넘어가지 않는다.
- 작업 나무: `C:/godot/bravi-r02b`, 가지 `R10d-extra-real`(바탕 `de430de` — R10c ㄴ 끝). 아래 경로는 모두 이 폴더 기준. `C:/godot/bravi`는 읽지도 고치지도 않는다. 스토리 나무 `C:/godot/bravi-096e2`는 읽기만(작업 0-2).
- 검토: 조건 · 일정의 판 · 정산 한 줄 · 봇 도구가 걸린다 — **design · tech 둘 다**.

## 사용자 결정 필요

없음(막는 것 없음 — 판 고르기 · 시작 값 · 글은 위임, 로드맵 139행). 보고서 4번에 알릴 것(답 불필요):

- ① **판은 둘**(6일차 넬라 `washer_ledger` 찌르기 금지 · 13일차 가스파로 `bet_falls` 종 전에) — 셋째 후보는 지금 글과 덤이 어긋나 뺐다(5278). 묶음의 폭은 ㄱ 셋 + ㄴ 둘 + 둘 = 일곱(위임 폭 5~8 안).
- ② **정산 한 줄을 고친다**(5280): 시간 창 덤은 판이 조건으로 끝났을 때만 "해냈다"를 세운다 — 지금 틀(R10b 5245)은 시간이 다 된 반쯤 판에도 "덤 주문을 해냈다"를 띄운다. 덤 주문이 빈 판 · 금지 덤은 한 글자도 안 바뀐다.
- ③ `bet_falls`의 덤(대련 + 종 전에)은 이틀 뒤 `dojo_1`(R10c ㄴ — 대련 + 종 전에가 늘 얹힘)과 같은 손이다. 13일차에 골라 익히고 15일차에 꼭 하는 꼴 — 판 R14가 거른다.

## 근거

- **사용자 결정**(뒤집지 않는다): 5267(판 R13 — ④ 덤 주문은 "고를 만하다", 팁 몫 = 팁 상한의 절반 올림 · 덤 덧조건 감점 25 그대로, 받아 준 흥정 위의 덤도 그대로. ⑤ 맡은 덤이 결투 화면 · 결과 줄에서 사연과 이어져 읽혔다, **받아 주기 × 찌르기 금지도 다른 손 — 진짜 판에 써도 된다**. ① 대련 + 종 전에도 다른 손). 5225(덤 주문의 꼴). 5224(진짜 판은 R10c · R10d).
- **로드맵**: 6절 R10d 줄(220행 — D8 그대로, 안 맡으면 옛 그대로 · 카드의 덤 한 줄만 바뀜, `check.ps1 -Long`), 179행(R10c와 같은 판을 건드리지 않음), W7(271행 — 바꾼 판과 덤 판이 한 날 앞 셋에 몰리지 않게), 3절 139행(S3 가 — R10c · R10d 합쳐 5~8, 위임).
- **틀(R10b, 결정 5238~5253 — `docs/rules/commissions.md` 68~81행)**: `Commission.extra_order`(`ExtraOrder` 칸 다섯), 사본 `with_extra_order()`, 데이터 규칙 여섯(5242 — T557 `_extra_problems`, `tests/extra_order_tests.gd` 420~467행: 제 덧조건이 빈 판만 · 버릇 피하기 ✕ · 게이지 판은 사본이 짝 표 ○(T553) · 짝 자리 없음 · `ask_line` "할 수 있다면"으로 시작 34자 이하 · 종류의 낱말 · `done_line` · `missed_line` 30자 이하 · ⑥ 반쯤 · 못 해냄 줄은 덤 어김으로 깎인 판에도 참). 돈 표 T556 ⑩(`MONEY` 26~30행, `_money_record` · `_money` · `_check_money` 715~761행). 카운터 덤 줄의 빈자리 T558 ②(`_check_bubble` 575~624행 — 헤드리스는 글꼴로 잰다, R10b-5).
- **후보(5269)와 뺀 까닭**: R10c ㄱ · ㄴ과 R08e · R09f가 덧조건을 얹은 판(`^modifiers` 열아홉 — `fathers_sword_1` · `veteran_1~3` · `lace_2` · `masterpiece_2` · `dojo_1` · `dojo_3` · `dyers_1` · `appeal_2` · `carnival_2` 외)은 5242 ①로 덤을 못 받는다. 게이지 판에 덤을 얹으면 T553이 사본을 본다.
- **판의 글과 값(읽음)**:
  - `data/commissions/variants/washer_ledger.tres`(41행): 세탁부 넬라 × 03 로렌초(6일차 1단), 받아 주기 `blocks_needed` 8 · `early_touch_penalty` 35, 자세 7 · 3, 기본 40 · 팁 20 · 흥정 별 2. 사연 첫 문단 "… 세라피나가 곁에서 장부를 든대요. **피하거나 먼저 찌르면 비겁하다고 적어 뒤집는대요.** …". 해냄 "장부에 비겁했다는 말이 한 줄도 없대요. …" · 반쯤 "이기긴 했는데 먼저 찔렀다고 한 줄 적혔대요. 염색장이 반만 들어줬거든요. 좀 깎을게요." · 못 해냄 "장부엔 우리가 졌다고 적혔대요. …". 줄: 1 머리 · 3~8 ext · 10~15 `condition_hold` · 27 `conditions` · 38~40 플래그. 시험 `r10b_hold_no_thrust`와 상대 · 칸 · 돈이 같다.
  - `data/commissions/variants/bet_falls.tres`(37행): 노름꾼 가스파로 × 07 굴리엘모(13일차 4단), 대련 `topples_needed` 3 · `partial_scores` (0, 25, 50) · `wound_score` 0, 자세 3 · 1, 기본 70 · 팁 30 · 흥정 별 2. 사연은 판돈 · 내기뿐(시간 말 없음). 해냄 "하! 세 번이오, 딱 세 번. …" · 반쯤 "세 번이 못 됐소. …". 줄: 1 머리 · 3~8 ext · 10~15 `condition_spar` · 27 `conditions` · 37 끝. 가스파로는 "무엇이든 판으로 건다"(`docs/story/characters.md` 89행), 시험 `r10a_spar_bell`(판 R13 ①)도 가스파로의 종 내기였다.
- **반응 구간**(`scripts/economy/settlement.gd` 44~55행): 점수 0 이하 못 해냄 · 팁 문턱(70) 이하 반쯤 · 그 위 해냄. 덤 감점 25 하나 → 100이 75 = **해냄 줄**, 둘 → 50 = 반쯤 줄.
- **시간 창의 셈**(`scripts/commission/timed_condition.gd` 20~25행): 조건으로 끝난 판만 종과 견준다 — 시간이 다 된 판 · 진 판은 감점 0. R10b의 해냄(`scripts/economy/day_state.gd` 814행: 감점 0이고 점수 > 0이면 "done")이 시간이 다 된 대련 반쯤 판(둘만 넘어뜨림 50점)에 "덤 주문을 해냈다"를 세운다 → 5280.
- **찌르기 금지의 셈**(`scripts/commission/forbid_condition.gd` 86행): 가운데 열의 내 공격 전부(스침 · 막힘 · 헛친 것 포함)가 한 번씩 −25.
- **봇의 길**: `tests/run_duel_stats.ps1`은 스위치를 `--` 인자로 옮긴다(66행 `[switch]$Patient` · 122행). `tests/duel_stats.gd`는 덧조건이 있는 의뢰에 `modscore,` 줄을 낸다(11행 · 701행) — 덤 주문은 모른다(5247). 62행 필드 · 181~192행 인자 · 256~264행 의뢰 로드(`_commission = commission` 264행) · 334~335행 꼬리표. `tests/verify.ps1` 128행 걸음 이름 표(`r10clace2 = 'run_duel_stats.ps1'`가 끝), 160~163행 `ledger*`, 191행 `bet`(`-Finisher off -Tier 4`), 506~507행 `r10clace2`(모르는 손 = `-Counter arm` 없음 — 가운데 받아치기가 찌른다), 586행 `mast2*` 거름 줄.
- **화면**: `tests/ui_shots.gd` `_counter_washer_ledger`(1099~1105행 — 6일차, 플래그 `tomaso_helped` · `sparred_master`) · `_counter_bet_falls`(1205~1206행 — `_counter_sequel(…, 13, [])`). 두 장의 counterfit은 지금 `830,440,494`(판 아래에 맞춘 꼴이라 남은 빈자리는 안 보인다). `tests/impact.psd1` 38행 `commissions` 규칙의 Ui는 `select-many` · `select-story` · `select-posture`뿐 → 두 장은 `-Ui`로 부른다.
- **사연 길이**: T601 평균 넘김 2.000(상한 — BACKLOG R10c-7). 이 계획은 사연(`dialogue`)을 **한 글자도 안 고친다**.
- **"정산 상한"의 뜻**: 로드맵 R10d 줄의 "팁 몫이 `SETTLE_MAX`를 안 넘음"을 둘로 본다 — 팁 몫 1..`tip_max`(T557 ① 그대로)와 정산 줄 "덤 주문을 놓쳤다 — <한 줄>"이 `ClientLine.SETTLE_MAX`(56자) 안(T561 ⑦).
- **번호 자리**: 결정 **5278~**(작업 0-1이 `^- 52(7[89]|8\d)\.` 0건을 본다), 테스트 **T561**.

## 목표와 범위

이번 작업으로 확인할 결과:

1. **진짜 판 둘에 덤 주문이 선다** — 6일차 넬라(`washer_ledger` — 받아 주기 + 덤 찌르기 금지 −25 · 팁 +10), 13일차 가스파로(`bet_falls` — 대련 + 덤 종 전에 −25 · 팁 +15). 진짜 하루의 카운터에 "덤 주문 — 할 수 있다면 …"과 단추가 서고, 맡으면 결투 · 정산이 사본을 쓴다(R10b 틀 그대로).
2. **안 맡으면 옛 그대로** — 두 판의 사연 · 반응 줄 · 흥정 줄 · 값 · 플래그 · 일정 0줄(`.tres`는 덧붙임만 — 머리의 `load_steps` 한 줄 말고는 지운 줄 0). 바뀌는 것은 카운터의 덤 줄 · 단추(UI 두 장)와 연습 카드의 둘째 단추뿐. 이벤트 · 걷기 골든 same(걷기 · 봇은 덤을 안 고른다).
3. **덤 하나로는 반응 구간이 안 바뀐다** — 한 번 어기면 75점이라 의뢰인의 해냄 줄이 그대로 서고, 덤의 해냄 · 놓침 줄이 그 밑에서 이어 읽힌다. 반쯤 · 못 해냄 줄은 덤 어김으로 깎인 판에도 참이다(5242 ⑥).
4. **시간 창 덤의 해냄은 조건으로 끝난 판만**(5280 — 정산 한 줄).
5. **덤 사본을 봇으로 잰다** — 걸음 인자 `-Extra`(봇이 `with_extra_order()` 사본으로 돈다, `modscore,` 줄). 받아 주기 × 찌르기 금지의 띠(BACKLOG R10b-1)와 `bet_falls` 종의 지킨 몫을 잰다.
6. **테스트**: T561(진짜 판의 덤 — 판 · 짝 · 값 · 종 · 반응 구간 · 돈 표의 짝 · 줄 길이), T556 ⑩ 돈 표에 `bet_falls` 줄 · ⑪ 시간 창 덤의 해냄, T558 ② ④를 두 판으로, T554 ②에 진짜 덤 사본, T490 여섯 줄(164 → 170).

범위 밖: 사연 · 반응 줄 · 흥정 줄 · 값 고침, 셋째 판(`rival_milliner` · `lace_1` · `lace_3` · `bet_hand` — BACKLOG R10d-1), 덤의 버릇 피하기(R10b-2 그대로 ✕), 시험 날(5246 그대로), `docs/story/characters.md`(0줄 — 인용 글이 안 바뀐다), 창 확인(사용자가 청할 때만), 판정 · 뇌 · 상대 · HUD 코드.

## 설계 결정 (임시 — 모두 "메인이 대신 고름"(로드맵 139행 — 판 · 시작 값 · 글은 위임). 번호는 작업 0-1이 다시 본다)

| 결정 | 내용 | 까닭 | 되돌리기 |
|---|---|---|---|
| 5278 | **고른 판 둘과 덤**: `washer_ledger` + 찌르기 금지(`ForbidCondition` `kind` 0), `bet_falls` + 종 전에(`TimedCondition` `kind` 0). **뺀 후보**: `rival_milliner` · `lace_1` — 금지 덤을 두 번 어기면 50점 반쯤 줄이 서는데, 지금 반쯤 줄이 과녁 밖 상처("다른 데 상처가 났다면서요?" · "검사관이 피를 봤다더군")를 말해 덤 어김의 판에서 거짓이 된다(5242 ⑥ — 줄을 고치면 "안 맡으면 옛 그대로"가 깨진다). 시간 창 · 밀착 덤은 사연에 실마리가 없다. `lace_1`은 36일차 앞 셋에 덧조건 판 `veteran_1`과 겹친다(W7). `lace_3` · `bet_hand`는 스토리 나무가 고친 글 위라 피했다(5269). **폭**: 둘 — ㄱ 셋 · ㄴ 둘과 합쳐 일곱 | 넬라의 사연이 이미 "피하거나 **먼저** 찌르면 비겁하다고 적어 뒤집는대요"(세라피나의 장부) — "다 받은 뒤에도 찌르지 말아 달라"는 그 실마리의 한 걸음 더(사연이 요구하는 것은 먼저 대지 않기 = 본 조건, 덤은 끝까지 베기 — 5242 ⑤의 "같은 요구"가 아님). 반쯤 줄 "먼저 찔렀다고 한 줄 적혔대요"가 덤 어김 둘(50점)에도 참이다(세라피나가 찌른 자리를 비틀어 적는다). 가스파로는 무엇이든 판으로 거는 사람이라 "종 전에 끝나면 곁판도 먹는다"가 사연의 내기에서 바로 나오고, 시간 창은 한 번만 깎아 반쯤 줄이 덤으로 서지 않는다. 날: 6일차 앞 셋(`pair_hatter` · `dun_master` · `washer_ledger`) · 13일차 앞 셋(`bet_falls` · `first_blood` · `feather_cut`)에 덧조건 판 0(W7 — 걷기 골든 6 · 13일차 줄과 같은 셋). 둘 다 이야기 손님이라 못 만나면 다시 선다 | 판 단위 — `.tres`의 덧붙인 줄과 T561 표 · T490 줄 |
| 5279 | **덤 감점은 종류와 상관없이 25**(시간 창 덤도 — 늘 얹힌 시간 창의 30이 아니다). 팁 몫 = 팁 상한의 절반 올림(넬라 10 · 가스파로 15) | 판 R13 ④(5267 — "덤 덧조건 감점 25 그대로", 팁 몫 그대로). 25면 한 번 어긴 75점이 팁 문턱(70) 위라 의뢰인의 해냄 줄이 그대로 서고 덤 줄만 "놓쳤다"로 갈린다 — T561 ④가 지킨다(감점 < 100 − 팁 문턱) | 쉬움 — `.tres` 한 칸 |
| 5280 | **시간 창 · 밀착 덤의 해냄은 판이 조건으로 끝났을 때만**: `day_state.gd` 814행의 "done" 가름에 "`modifier`가 `ForbidCondition`이거나 `record.end_reason == CONDITION`"을 더한다 — 아니면 "none"(줄 없음). 금지 덤 · 덤 칸이 빈 판은 한 글자도 안 바뀐다 | 시간 창 · 밀착은 조건으로 끝난 판에서만 가린다(`timed_condition.gd` 20~25행) — 시간이 다 된 대련 반쯤 판(둘만 넘어뜨림)에 "덤 주문을 해냈다 — 종 전에 끝났소"가 서면 거짓이다. 반응 말풍선(반쯤 줄)이 이미 말하니 줄을 세우지 않는다(5245의 "없음"과 같은 꼴). 판정 0줄 — 정산 표시의 가름 | 쉬움 — 한 줄 |
| 5281 | **덤의 글**(아래 표). 사연 · 반응 · 흥정 · 거절 줄 0줄. 덤 줄은 "덤"이라는 말을 쓰지 않는다(흥정 거절 줄의 "덤도 줄일게요"가 팁을 뜻한다 — 말 겹침은 판 R14가 본다). 놓침 줄은 못 해냄(점수 0)과 함께 서도 참인 말로 — "본판은 됐소" 같은 본 조건 말을 넣지 않는다 | 반응 줄과 이어 읽히게(판 R13 ⑤의 답). 넬라의 놀라움("셔츠 꿰매는 것도 우리 일" — `washer_hand`, `characters.md` 288행)을 앞당기지 않게 덤의 까닭을 세라피나의 장부에 둔다 | 쉬움 — 글 |
| 5282 | **봇으로 덤 사본을 재는 길**: `run_duel_stats.ps1` `[switch]$Extra` → `--extra`, `duel_stats.gd`가 `--extra`면 의뢰를 로드한 뒤 `with_extra_order()` 사본으로 돈다(덤 칸이 없으면 `stat,<경로>,덤 주문 없음`을 찍고 끝냄), 꼬리표 `,extra`. 안 주면 줄이 글자까지 옛 그대로. 걸음 셋 — `ledgerx`(모르는 손: `ledger` + `-Extra`, 가운데 받아치기가 찌른다) · `ledgerxarm`(아는 손: + `-Counter arm -Finisher arm`) · `betx`(`bet` + `-Extra`) | 덤은 데이터 칸이라 지금 봇이 모른다(5247). 덧조건 판이 쓰는 `modscore,` 줄을 사본으로 그대로 얻는 가장 싼 길 — 새 시험 `.tres`(연습 목록 · 표 · 테스트가 늘어남)보다 싸다. 봇은 덧조건을 코어에 넘기지 않아 `stat,` 줄은 바탕과 꼬리표만 다르다(같은 판정의 증거) | 쉬움 — 인자 하나 · 걸음 셋 |
| 5283 | **`bet_falls`의 종** = 작업 0-3의 `bet` `stat,` 평균을 5초 단위로 올림(30~120으로 자름 — 5054 · 5270 꼴). 봇 문 밖이면 ±10 한 번 | 늘 얹힌 시간 창 판과 같은 셈 — 봇 바탕의 반쯤이 종을 넘긴다 | 쉬움 — `.tres` 한 칸 · T561 상수 |
| 5284 | **`.tres`에 덧붙이는 자리**: ext 둘은 8행(초상) 뒤, sub 둘은 15행(본 조건 sub 끝) 뒤, `extra_order = SubResource("extra_order")`는 27행 `conditions = …` 바로 뒤. 머리 `load_steps` 8 → 12. 지우는 줄 0 | 스토리 나무가 `bet_falls` 34행(못 해냄 줄)을 고쳤다 — 이 자리들은 그 줄과 맞닿지 않는다(사이 여섯 줄 이상). 합칠 때 덧붙임으로 풀린다 | 쉬움 |

**덤의 글(5281 — design 검토가 말투를 본다. 넬라는 "~요", 가스파로는 "~소/~오")**:

| 판 | `ask_line`(자) | `done_line`(자) | `missed_line`(자) | 반응 줄과 이어 읽기 |
|---|---|---|---|---|
| `washer_ledger` | "할 수 있다면 다 받은 뒤에도 찌르지는 말아 주세요."(29) | "세라피나가 장부를 뒤져도 찌른 데가 없대요."(24) | "세라피나가 찌른 자리에 밑줄을 그었대요."(22) | 75점(한 번 찌름): 해냄 "장부에 비겁했다는 말이 한 줄도 없대요 …" + 놓침 "밑줄을 그었대요" — 비겁하다고는 안 적었지만 눈여겨봤다. 50점(두 번): 반쯤 "먼저 찔렀다고 한 줄 적혔대요" — 밑줄이 한 줄이 됐다 |
| `bet_falls` | "할 수 있다면 종 전에 끝내 주시오. 곁판이 있소."(28) | "종 전에 끝났소. 곁판까지 내가 쓸었소."(22) | "종이 먼저 울려 곁판은 날렸소."(17) | 75점(종 넘김): 해냄 "하! 세 번이오, 딱 세 번. 판돈이 세 배로 불었소 …" + 놓침 "곁판은 날렸소" — 본판은 이겼고 곁판만 졌다. 종 덤은 한 번만 깎아 반쯤 줄이 덤으로 서지 않는다 |

(자 수는 띄어쓰기 · 마침표를 넣어 셌다 — T557 ④가 34 · 30자로, T561 ⑦이 정산 줄 56자로 다시 잰다. 낱말: "찌르" · "종" + "전에". `FORBIDDEN` 글자 없음.)

## 작업 0 (구현 전, 메인 — 깨끗한 나무에서)

| # | 할 일 | 기록 |
|---|---|---|
| 0-1 | `git -C C:/godot/bravi-r02b log --oneline -1`이 `de430de`(또는 그 위 이 계획 파일의 커밋)인지. 번호 자리: `docs/DECISIONS.md`의 `^- 52(7[89]|8\d)\.` 0건, `tests/`의 `T56[1-9]` 0건. 새 이름 Grep 0건(`*.gd` · `*.ps1` · `*.psd1` · `*.tres`): `--extra` · `\$Extra` · `_extra_arg` · `ledgerx` · `betx` · `REAL_EXTRA` · `FALLS_BELL` · `WASHER_PATH` · `FALLS_PATH` · `t561` · `_check_timed_done` · `_check_real_card` · `MONEY_PATHS` · `REAL_WASHER`(`tests/extra_order_tests.gd` · `tests/meter_mod_tests.gd` 안에서). 모자라면 다음 빈 번호 | 보고서 1번 |
| 0-2 | **스토리 나무 겹침**: `git -C C:/godot/bravi-096e2 diff 2c67248 HEAD --stat -- data/commissions/variants/washer_ledger.tres data/commissions/variants/bet_falls.tres docs/story/characters.md scripts/economy/day_state.gd tests/extra_order_tests.gd tests/meter_mod_tests.gd tests/score_script_tests.gd tests/verify.ps1 tests/duel_stats.gd tests/run_duel_stats.ps1`(갈림이 `2c67248`이 아니면 `git merge-base`로). 이 계획을 쓸 때 본 것: 그쪽 `bet_falls.tres`는 34행 못 해냄 줄만 다르고(그 밖의 줄 · 머리 · 1~27행은 같음), `washer_ledger.tres`는 1~19행 · 사연 · 반응 줄이 같다. 5284의 자리(머리 1행 · 8행 뒤 · 15행 뒤 · 27행 뒤)가 그쪽 덩이와 맞닿는지(사이에 손대지 않은 줄 하나 이상) 적는다. 맞닿으면 그 자리만 옮겨 지시문에. 그쪽이 두 판의 반응 줄(해냄 · 반쯤 · 못 해냄)을 고쳤으면 5281의 "이어 읽기"를 그 글로 다시 보고(메인 — 위임), 어긋나면 덤 글만 고친다 | 지시문 · HANDOFF 알림 |
| 0-3 | **봇 바탕**: `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r10d -Budget 450 -Bots bet,ledger`(전경, `PARTIAL`이면 다시). `bet` · `ledger`의 `stat,` 줄 두 개를 그대로 적는다(C1 뒤 · C2 뒤에 견줌). `bet`의 평균 판 길이 L → 종 B = L을 5초 단위로 올림, 30~120으로 자름(5283) | 보고서 2번 · C2 지시문의 B |
| 0-4 | W7 다시 보기: `data/days/day_06.tres` · `day_13.tres`의 앞 셋(지금 `pair_hatter` · `dun_master` · `washer_ledger` / `bet_falls` · `first_blood` · `feather_cut`)에 `^modifiers`가 있는 판 0, `tests/golden/story_walk_100.txt` 6 · 13일차 줄의 만난 셋이 같은지 | 보고서 1번 |
| 0-5 | 근거의 파일:줄 다시 보기: `washer_ledger.tres` 1 · 8 · 15 · 27, `bet_falls.tres` 1 · 8 · 15 · 27, `day_state.gd` 809~815, `duel_stats.gd` 11~24 · 62 · 181~192 · 256~264 · 334~335, `run_duel_stats.ps1` 66 · 122 · 141, `extra_order_tests.gd` 22~30 · 46~53 · 177~188 · 575~586 · 637~665 · 671~681 · 715~761, `meter_mod_tests.gd` 20 · 327~334 · 403, `score_script_tests.gd` 18 · 24 · 85~88 · 485~495, `verify.ps1` 128 · 160~163 · 191 · 506~507 · 586. 옮겨졌으면 지시문의 줄 번호를 고친다 | 지시문 |
| 0-6 | 걷기 · 봇이 덤을 안 고르는지: `take_extra\|extra_order\|with_extra_order` Grep이 `tests/story_walk.gd` · `tests/*walk*.gd` · `tests/duel_bots.gd`에서 0건(C1 뒤 `tests/duel_stats.gd`에는 `--extra` 덩이의 `with_extra_order` 하나만) | 보고서 2번 |

**구현자 지시문에 옮길 것(모든 C 공통)**: Edit로만 고치고 다시 읽지 않는다. 세션 폴더 밖(`C:/godot/bravi-r02b`)의 파일은 고칠 범위를 offset · limit으로 한 번 Read한 뒤 Edit. 30KB 넘는 파일(`tests/verify.ps1` 등)은 작업 목록의 줄 범위만 읽는다. 로드한 자원을 고치지 않는다(테스트는 `.duplicate(true)` · `with_extra_order()`). 주석은 "왜"만 한 줄. `.ps1`은 ASCII만(영어 주석). **고치는 기존 줄은 작업 목록에 적은 것뿐**: `day_state.gd` 814행, `duel_stats.gd` 263~264행 앞의 한 덩이(새 줄) · 335행 뒤(새 줄), `.tres` 두 개의 1행, `extra_order_tests.gd` 26~30 · 49~53 · 576 · 672 · 734 · 716~729행 둘레, `meter_mod_tests.gd` 327~334 · 403행, `score_script_tests.gd` 18 · 24 · 85~88 · 495행 앞, `verify.ps1` 128행. 그 밖은 새 줄 · 새 함수만. `scripts/duel/*` · `scripts/ai/*` · `*_condition.gd` · `scripts/commission/counter.gd` · `settlement.gd` · `commission.gd` · `data/days/` · `data/tales/` · `data/story/` · 두 판의 사연 · 반응 · 흥정 줄은 0줄(고쳐야 할 것처럼 보이면 멈추고 보고). 범위 밖은 보고만. Godot는 돌리지 않는다.

## 작업 목록

### C1 — 봇의 `-Extra` · 시간 창 덤의 해냄 가름 (도구 + 정산 한 줄 + 테스트, 데이터 0 — 구현자)

| # | 대상 | 할 일 | 확인 |
|---|---|---|---|
| 1-1 | `scripts/economy/day_state.gd` 814행 | `result["extra_state"] = "missed" if missed else ("done" if int(result["score"]) > 0 else "none")` → `"done" if int(result["score"]) > 0 and (extra.modifier is ForbidCondition or record.end_reason == DuelTypes.EndReason.CONDITION) else "none"`. 위에 주석 한 줄 "시간 창 · 밀착 덤은 조건으로 끝난 판에서만 가린다 — 시간이 다 된 판은 해냄이 아니다(R10d 5280)". 다른 줄 0 | T556 ⑪ · T556 ④~⑥ 그대로 |
| 1-2 | `tests/duel_stats.gd` 머리 주석(24행 뒤) · 147행 곁 · 181~192행 고리 · 262행 뒤 · 335행 뒤 | 머리에 `## 덤 주문(계획 R10d 결정 5282): --extra 의뢰의 덤 주문을 맡은 사본(with_extra_order)으로 돈다 — 덤의 덧조건이 "modscore," 줄로 선다. 준 줄에는 ",extra"가 붙는다. 덤 칸이 없는 의뢰면 "stat,<경로>,덤 주문 없음"을 찍고 끝낸다. 안 주면 줄이 옛 그대로다.` 147행 곁에 `var extra_arg := false`, 인자 고리에 `elif arg == "--extra": extra_arg = true`. 262행(`return`) 뒤 · 263행 `_conditions.assign` 앞에: `if extra_arg:` → `extra_order`가 null이면 `print("stat,%s,덤 주문 없음" % commission_path)` · `quit(1)` · `return`, 아니면 `commission = commission.with_extra_order()`. 335행(`comm_tag = …`) 뒤 같은 `if` 안에 `if extra_arg: comm_tag += ",extra"` | C1 check의 `bet` · `ledger` `stat,`이 0-3과 글자까지 같음 |
| 1-3 | `tests/run_duel_stats.ps1` 85행 앞(파라미터) · 141행 뒤 | `[switch]$Extra,`(주석 `# Plan R10d decision 5282: run on the extra-order copy (with_extra_order); empty = command unchanged.`) · `if ($Extra) { $userArgs += " --extra" }` | 같음 |
| 1-4 | `tests/extra_order_tests.gd` 187행 뒤 · 파일 끝 | `t556_frame`의 `_check_money(errs)` 뒤에 `_check_timed_done(errs)`. 새 함수 `_check_timed_done`(아래 "테스트" T556 ⑪) | T556 OK |

**C1의 통과 조건**: `CHECK: OK` — tests 전부 PASS(T556 ⑪ 포함), 이벤트 · 걷기 골든 same, UI 장 전부 same, `bet` · `ledger`의 `stat,` 줄이 작업 0-3과 글자까지 같다(`--extra`를 안 준 걸음은 옛 그대로). 커밋 "R10d C1: 봇 걸음 인자 -Extra(덤 사본으로 재기, 5282) · 시간 창 덤의 해냄은 조건으로 끝난 판만(5280) — T556 ⑪".

### C2 — 진짜 판 둘 · 테스트 · 걸음 셋 (데이터 + 테스트 — 구현자)

| # | 대상 | 할 일 | 확인 |
|---|---|---|---|
| 2-1 | `data/commissions/variants/washer_ledger.tres` | 5284의 자리: 1행 `load_steps=8` → `load_steps=12`. 8행 뒤 `[ext_resource type="Script" path="res://scripts/commission/forbid_condition.gd" id="7_forbid"]` · `[ext_resource type="Script" path="res://scripts/commission/extra_order.gd" id="8_extra"]`. 15행 뒤(빈 줄 하나 두고) `[sub_resource type="Resource" id="extra_modifier"]` — `script = ExtResource("7_forbid")` · `kind = 0` · `penalty_per = 25`, 빈 줄, `[sub_resource type="Resource" id="extra_order"]` — `script = ExtResource("8_extra")` · `modifier = SubResource("extra_modifier")` · `tip_bonus = 10` · `ask_line` · `done_line` · `missed_line`(5281 표 그대로). 27행 `conditions = …` 뒤에 `extra_order = SubResource("extra_order")`. 꼴은 `data/trials/r10b_hold_no_thrust.tres` 19~30 · 51행. **`modifiers` 줄은 쓰지 않는다**(5242 ①). 지우는 줄 0 | T557 · T561 · T553 |
| 2-2 | `data/commissions/variants/bet_falls.tres` | 2-1과 같은 자리 · 꼴: ext `res://scripts/commission/timed_condition.gd` id `7_timed` · `extra_order.gd` id `8_extra`. sub `extra_modifier` — `script = ExtResource("7_timed")` · `kind = 0` · `bell_sec = B`(작업 0-3) · `miss_penalty = 25`(5279). sub `extra_order` — `tip_bonus = 15`, 글 셋(5281). 27행 뒤 `extra_order = SubResource("extra_order")`. 꼴의 시간 창 칸은 `data/trials/r10a_spar_bell.tres` 18~22행 | 같음 |
| 2-3 | `tests/extra_order_tests.gd` 상수(23행 뒤) · 26~30행 · 49~53행 · `_money_record` · `_money` · `_check_bubble` · `_check_card` 뒤 · `_check_trial_copy` · 파일 끝 | 아래 "테스트"의 T561 · T556 ⑩(`falls` 줄) · T556 ①(`_check_trial_copy`에 두 판) · T558 ② ④. 상수: `const WASHER_PATH := "res://data/commissions/variants/washer_ledger.tres"` · `const FALLS_PATH := "res://data/commissions/variants/bet_falls.tres"` · `REAL_EXTRA` · `FALLS_BELL` · `MONEY_PATHS`. `list()`에 `{"id": "T561", "name": "진짜 판의 덤 주문: 판 · 짝 · 값 · 종 · 한 번 놓쳐도 해냄 구간 · 돈 표의 짝 · 정산 줄 길이", "fn": t561_real_extra}`, 머리 주석 3행에 "· T561: 진짜 판의 덤 주문(R10d — 5278~5283)" | T556 · T558 · T561 OK |
| 2-4 | `tests/meter_mod_tests.gd` 20행 곁 · 327~334행 · 403행 | 20행 곁에 `const REAL_WASHER := "res://data/commissions/variants/washer_ledger.tres"`. T554 ②의 고리(327행)에 `elif DuelHud.has_meter(c) and c.modifiers.is_empty() and c.extra_order != null:` → `extra_n += 1`, `_check_case(errs, _measure_case(duel_a, c.with_extra_order().duplicate(true) as Commission), "진짜 덤 " + c.resource_path.get_file())`, 334행 뒤 `print("INFO T554 ② 게이지 + 덤 사본 %d" % extra_n)`(`var extra_n := 0`은 326행 곁). 403행 `olds`에 `"진짜 덤 안 맡음": (load(REAL_WASHER) as Commission).duplicate(true)` | T554 OK · INFO 게이지 + 덤 사본 3(시험 `r10b_hold_no_thrust` + 두 판) |
| 2-5 | `tests/score_script_tests.gd` 18 · 24 · 85~88 · 495행 앞 | `_row_x`에 `elapsed := -1.0`을 더해 `_row(…, ends, elapsed)`로 넘김(옛 부름은 그대로). 495행 `return rows` 앞에 주석 한 줄 "R10d 진짜 판의 덤 주문(5278): 같은 대본이 맡음 · 안 맡음으로 갈린다 — 넬라는 위 받아 주기 대본, 가스파로는 종 앞뒤" + 아래 "T490 새 줄" 여섯. `ROW_COUNT` 164 → **170**, 24행 이름의 "의뢰 쉰둘" → "의뢰 쉰넷"(두 판은 지금 `_rows()`에 없다 — 작업 0-1에서 `washer_ledger\|bet_falls` Grep 0건 확인) | T490 OK |
| 2-6 | `tests/verify.ps1` 507행 뒤 · 128행 끝 · 586행 뒤 | 507행 뒤: `	# Plan R10d decision 5282: the extra-order copy of two real boards (-Extra). ledgerx = ledger on the copy (the default mid counter thrusts: the unknowing hand), ledgerxarm = the knowing hand (arm counter and finisher), betx = bet on the copy (the bell before).` + `ledgerx = @('-Commission', 'res://data/commissions/variants/washer_ledger.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Patient', '-Extra')` · `ledgerxarm = @(… 같은 앞 …, '-Patient', '-Counter', 'arm', '-Finisher', 'arm', '-Extra')` · `betx = @('-Commission', 'res://data/commissions/variants/bet_falls.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Finisher', 'off', '-Tier', '4', '-Extra')`. 128행의 표 끝 `r10clace2 = 'run_duel_stats.ps1';` 뒤에 `ledgerx = 'run_duel_stats.ps1'; ledgerxarm = 'run_duel_stats.ps1'; betx = 'run_duel_stats.ps1';`. 586행 뒤: `	if (@('ledgerx', 'ledgerxarm', 'betx') -contains $step) { $out \| Where-Object { $_ -match '^(stat\|score\|modscore\|hold),' } \| ForEach-Object { Write-Output "  $_" } }` | check 표 점검 OK · 아래 봇의 문 |

(2-6의 표 칸 안 `\|`는 마크다운 표 때문에 쓴 것 — 파일에는 `|`로 쓴다.)

**C2의 통과 조건**(아래 "확인"): `CHECK: OK`, UI는 두 장만 diff(counterfit 통과 · 눈 판정 통과), 봇의 문, `-Long`. 커밋 "R10d C2: 진짜 판 둘에 덤 주문 — washer_ledger 찌르기 금지 · bet_falls 종 B초 전에(5278~5284), T561 · T556 ⑩ ⑪ · T558 ② ④ · T554 ② · T490 여섯 줄 · 걸음 ledgerx · ledgerxarm · betx".

### C3 — 문서 (메인)

| 대상 | 할 일 |
|---|---|
| `docs/DECISIONS.md` 끝 | "계획 R10d" 머리 한 줄 뒤 5278~5284(꼬리 "메인이 대신 고름"), 다음 번호에 확인(봇 잰 수 · 종 B · UI 눈 판정 · 고친 값이 있으면) |
| `docs/rules/commissions.md` 68 · 77 · 79 · 81행 | 68행 "지금은 시험 판 둘에만 있다(진짜 판은 R10d)" → "시험 판 둘과 진짜 판 둘에 있다 — 6일차 넬라 `washer_ledger`(받아 주기 + 덤 찌르기 금지 25 · 팁 +10) · 13일차 가스파로 `bet_falls`(대련 + 덤 종 B초 전에 25 · 팁 +15), 계획 R10d". 77행 끝에 "덤의 감점은 종류와 상관없이 25 — 한 번 어겨도 해냄 구간(5279, T561 ④)". 79행 해냄의 뜻에 "시간 창 · 밀착 덤은 판이 조건으로 끝났을 때만(5280)". 81행 끝 "받아 주기 × 찌르기 짝의 봇 띠는 진짜 판에 쓸 때 잰다" → 잰 수(걸음 `ledgerx` · `ledgerxarm`) |
| `docs/BACKLOG.md` | R10b-1 닫음(잰 수와 함께), R10b-3 → "진짜 판 둘이 섰다 — 판 R14", R10b-5 닫음(두 판의 counterfit · T558 ② 수), R10c-2 → "R10d는 `washer_ledger` · `bet_falls`를 썼다 — 남은 풀 판은 R10d-1". 새 줄: **R10d-1** 남은 풀 판(`rival_milliner` · `lace_1` · `lace_3` · `bet_hand`)의 덤 — 금지 덤은 반쯤 줄과 어긋나 그 줄을 고치거나(안 맡은 판도 바뀜) 시간 창 · 밀착 덤의 실마리를 사연에 두어야 한다(5278). **R10d-2** 판 R14의 물음(아래 절). **R10d-3** 이야기 손님이 밀리면 `bet_falls`(덤 종 전에)가 15일차 `dojo_1`(늘 종 전에)과 한 날에 설 수 있다(W7은 일정에 적힌 날만 셌다). **R10d-4** "덤" 말 겹침 — 흥정 거절 줄 "덤도 줄일게요 · 덤도 줄어드오"(팁)가 덤 주문 판의 카운터에 함께 선다. 판 R14가 헷갈렸다고 하면 두 판의 거절 줄을 고친다(그때는 스토리 갈래와 함께). (봇 문 밖으로 처음 값을 둔 때만) **R10d-5** `bet_falls` 종의 지킨 몫 · 잰 수 |
| `docs/PROGRESS.md` · `docs/reports/R10d-extra-real.md` · `docs/HANDOFF.md` 규칙 갈래 문단 | 보고서(CLAUDE.md 10장 다섯 칸, 2번에 작업 0 · C1 · C2의 check 요약 · 봇 수 · UI 눈 판정), PROGRESS 한 문단, HANDOFF "R10d 끝 — 다음은 R10e(점검 · 묶음의 `-Full -Long`)"(앞 문단은 `HANDOFF_HISTORY.md` 머리로) + 아래 스토리 알림 줄. 같은 R10 번호라 `/clear`는 200k 이상일 때만 |
| `CLAUDE.md` 9장 진행 중 ② | 메인이 한 구절 — "R10d 끝, 다음은 R10e" |
| `docs/story/characters.md` | 0줄(인용 글이 안 바뀐다). 작업 0-2에서 그쪽 반응 줄이 바뀌었으면 알림 줄에만 |

## 테스트 (`tests/extra_order_tests.gd` 넓힘 — 도우미는 그 파일의 것: `_d._record` · `_data_of` · `_client` · `_fight` · `_penalty_value` · `_bound_commission` · `_pages._layout_now`)

**T556 ⑪ 시간 창 덤의 해냄 가름(C1, 메모리 — 5280)** `_check_timed_done(errs)`:

- 덤: `TimedCondition.new()` — `kind` 0(전에) · `bell_sec` 30 · `miss_penalty` 25, `ExtraOrder`의 `tip_bonus` 10 · 글은 상수 `ASK` · `DONE` · `MISSED`를 그대로(말 규칙은 T557이 메모리 판에 안 건다).
- (가) `_client("종", 100)`의 `extra_order.modifier`를 그 덤으로, 하루 `_day_of([그 판])`, `_fight(day, 기록, true)` — 기록 `_d._record(CONDITION)`에 `elapsed = 20.0` → `extra_state` "done" · `score` 100. (나) 같은 꼴, `elapsed = 40.0` → "missed" · `score` 75 · `extra_line` = `MISSED`. (다) `_client("종", 50)`, 기록 `_d._record(DT.EndReason.TIME_UP)` · `elapsed = 150.0` → "none" · `score` 50(감점 0). (라) 금지 덤은 옛 그대로: `_client("금지", 50)`(덤은 `_extra()` — 찌르기 금지), 기록 `TIME_UP` · 찌르기 없음 → "done"(5280은 금지 덤을 안 건드린다). 기록의 `ended`가 참인지 본다(`_d._record`가 안 세우면 `record.ended = true`를 함께 — `TimedCondition.missed`가 `ended`부터 본다).

**T556 ① 넓힘(C2)**: `_check_trial_copy`의 고리 목록 `[R10B_BLOOD, R10B_HOLD]`에 `WASHER_PATH` · `FALLS_PATH`를 더한다(사본을 만든 뒤 다시 `load`한 원본이 그대로).

**T556 ⑩ 넓힘(C2 — 돈 표)**: `MONEY`에 `"falls": {"plain": [100, 115, 102, 44], "haggle": [121, 136, 76, 46]}`(손셈 — 기본 70 · 팁 30 · 몫 15, 기준치 80 · 팁 문턱 70 · 흥정 +30%에 100점이어야 다 받음). 24행 주석 뒤에 "## falls의 넷째 줄은 둘만 넘어뜨리고 시간이 다 된 판(50점 — 종 덤은 조건으로 끝난 판만 깎는다)." 한 줄. `const MONEY_PATHS := {"blood": R10B_BLOOD, "hold": R10B_HOLD, "falls": FALLS_PATH}`, `_money` 734행의 고름을 `load(MONEY_PATHS[trial])`로. `_money_record`에 `falls` 갈래(맨 앞): 줄 0 · 2는 넘어뜨림 셋 `t` 40 · 80 · 124(종 뒤), 줄 1은 5 · 12 · 19(종 앞), 줄 3은 40 · 80 둘. 이벤트는 `{"type": DuelRecord.STAGGER_START, "t": t, "end_time": t + 3.0}`. 끝 까닭은 줄 3만 `TIME_UP`(나머지 `CONDITION`), `record.elapsed` = 줄 3은 150.0, 나머지는 마지막 `t` + 1.0. 손셈이 어긋나면 구현자는 값을 테스트에 맞추지 말고 메인에게 그 칸을 보고한다. `washer_ledger`의 돈은 시험 `hold` 줄과 같다(T561 ⑤가 값의 같음을 본다 — 줄을 따로 두지 않는다).

**T561 진짜 판의 덤 주문(C2 — 5278~5283)** `t561_real_extra()`:

- 상수: `const REAL_EXTRA := {"bet_falls.tres": "SPAR+BEFORE", "washer_ledger.tres": "HOLD+THRUST"}`(주석 "R10d(5278): 덤 주문이 붙은 진짜 판과 짝. 판을 더하거나 빼면 이 표와 T490 · 판 R14를 함께"), `const FALLS_BELL := B`(주석 "bet_falls 덤의 종(초) — 작업 0-3의 봇 평균을 5초 단위로 올림(5283)").
- ① `CommissionLibrary.load_tree(COMMISSION_DIR)`에서 `extra_order`가 있는 판의 파일 이름을 정렬한 것이 `REAL_EXTRA.keys()`를 정렬한 것과 같다.
- ② 판마다 `Meter.cond_key(c.conditions[0]) + "+" + Meter.mod_key(c.extra_order.modifier)` == `REAL_EXTRA[파일]`.
- ③ `_penalty_value(modifier) == 25`, `extra_order.tip_bonus == ceili(c.tip_max / 2.0)`(5243), 시간 창이면 `kind` 0 · `bell_sec == FALLS_BELL` · 30 ≤ `bell_sec` ≤ 120.
- ④ 덤 한 번으로 해냄 구간: `_penalty_value(modifier) < 100 - (load(ECONOMY_PATH) as EconomyRules).tip_floor`(5279).
- ⑤ `washer_ledger`의 돈 값이 시험 `r10b_hold_no_thrust`와 같다 — `base_reward` · `tip_max` · `extra_order.tip_bonus` · `_penalty_value` 넷(같으면 T556 ⑩ `MONEY["hold"]`가 이 판의 돈 표다 — 판 R14가 옮겨 쓴다).
- ⑥ 두 판의 `modifiers`가 비었고 `partner`가 없다(T557과 겹치지만 이 판들의 문으로 한 번 더 — 실패 글에 판 이름).
- ⑦ 정산 줄 길이: `("덤 주문을 해냈다 — " + done_line).length()`와 `("덤 주문을 놓쳤다 — " + missed_line).length()`가 `ClientLine.SETTLE_MAX` 이하.
- INFO `T561 진짜 덤 판 %s`(파일 · 짝 · 종).

**T558 ② 넓힘(C2 — R10b-5)**: `_check_bubble`의 고리를 `[경로, 날, 플래그]` 넷으로 — `[R10B_BLOOD, 0, []]` · `[R10B_HOLD, 0, []]` · `[WASHER_PATH, 6, ["tomaso_helped", "sparred_master"]]` · `[FALLS_PATH, 13, []]`. 날이 0보다 크면 `DayState.new` 뒤 · `_spawn_screen` 앞에 `day.day_number` · `day.flags = PackedStringArray(…)`(`tests/ui_shots.gd` 1101~1104 · 1153~1155행과 같은 차례). 옛 두 판의 차례 · 글은 그대로. 실패 글 · INFO는 지금 꼴(파일 이름이 든다).

**T558 ④ 넓힘(C2)**: 새 `_check_real_card(errs, path)` — `commission_source` = `[load(path)]`(`no_trials` · `no_spare`는 `_check_card` 꼴), `pick_commission(0)` 뒤 `CommissionStartExtra`가 있고 도움말에 `ask_line`, `_bound_commission`이 `modifiers.size()` 1, `ScreenMargin` 최소 높이 0 초과 720 이하(INFO `T558 ④ %s 카드 ScreenMargin 높이 %.0f / 720`). 끝에 `_check_card`의 660~665행처럼 떼고 정적 값을 되돌린다. `t558_screens`에서 `_check_card(errs)` 뒤에 `WASHER_PATH` · `FALLS_PATH`로 두 번.

**T490 새 줄**(2-5 — `held_thrust` · `held_slash`는 485~491행의 것을 그대로, `late3 := [_stagger(40.0), _stagger(80.0), _stagger(124.0)]`):

| 판 | 대본 | 덤 | 이벤트 · elapsed | 띠 |
|---|---|---|---|---|
| `VARIANTS + "washer_ledger.tres"` | 받고 찔러 끝냄(덤 안 맡음) | `_row` | `held_thrust` | 100 |
| 〃 | 받고 베어 끝냄 | `_row_x` | `held_slash` | 100 |
| 〃 | 받고 찔러 끝냄 | `_row_x` | `held_thrust` | 75 |
| `VARIANTS + "bet_falls.tres"` | 종 뒤 세 번(덤 안 맡음) | `_row` | `late3`, 125.0 | 100 |
| 〃 | 종 전 세 번 | `_row_x` | `[_stagger(5.0), _stagger(12.0), _stagger(19.0)]`, 20.0 | 100 |
| 〃 | 종 뒤 세 번 | `_row_x` | `late3`, 125.0 | 75 |

(끝 까닭은 모두 `win`, `ends` 참. 종 B는 30~120이라 20초 · 124초 사이에 늘 든다 — B를 고쳐도 줄은 그대로.)

## 확인

믿는 바탕: `de430de`(R10c ㄴ 끝의 check OK). 모든 명령은 `C:\godot\bravi-r02b`에서 메인이 **전경으로**, `PARTIAL`이면 같은 명령을 다시(캐시에서 이어 감). 창 확인(playtester)은 넣지 않는다.

| 때 | 명령 | 기대 |
|---|---|---|
| 작업 0-3 | `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r10d -Budget 450 -Bots bet,ledger` | `CHECK: OK`. `bet` · `ledger`의 `stat,` 줄을 적는다(종 B의 L) |
| C1 뒤 | `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r10d -Budget 450 -Bots bet,ledger` | `CHECK: OK` — tests 전부 PASS, 이벤트 골든 same, UI 장 same(고른 것이 있으면), `bet` · `ledger`의 `stat,` 줄이 작업 0-3과 글자까지 같다. `day_state.gd`가 넓게 고를 수 있다 — `PARTIAL`이면 같은 명령을 다시 |
| C2 뒤 | `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r10d -Budget 450 -Ui counter-washer-ledger,counter-bet-falls -Bots ledgerx,ledgerxarm,betx` | `CHECK: OK` — tests 전부 PASS(T490 170줄 · T556 · T557 · T558 · T561 · T553 · T554 · T75), 이벤트 골든 same, UI는 `counter-washer-ledger` · `counter-bet-falls` 두 장만 견줌 diff이고 counterfit OK(말풍선 830x440 · 글 바닥 494 안), 나머지 고른 장(`select-*` 등) same. 아래 봇의 문 |
| C2 뒤 | `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r10d -Budget 450 -Long` | `CHECK: OK` — 걷기 골든(42 · 100 · 500) same, `storylong` OK |

- **UI 두 장의 눈 판정**: 메인은 장을 띄우거나 읽지 않고 새 하위 에이전트(`sonnet`)에게 두 장의 경로와 볼 것을 준다 — "말풍선 안에서 조건 글 바로 밑 흰 글 두 줄(`덤 주문 — 할 수 있다면 …` / `맡으면 …, 팁 최대 +10` · `+15`)이 그 밑 소문 · 흥정 · 상대 · 보수 줄과 안 겹치고 잘리지 않음, 왼쪽 아래 단추 `덤 주문도 맡는다`가 의뢰인 그림 · `오늘은 그만`과 안 겹침, 그 밖은 옛 장과 같음". 판정 줄만 받는다. 통과면 커밋(check가 이 트리를 바탕으로 삼는다).
- **넘치면**(counterfit 실패 · T558 ② 실패 · 눈 판정 "겹침"): 멈추고 메인이 고른다(위임) — (가) 넘친 판의 덤을 빼고(그 `.tres` 덧붙임 · T561 표 줄 · T490 세 줄 · 걸음을 되돌림) 남은 판으로, (나) R10b-5가 미리 정한 길 — `counter.gd`의 맡기 전 글을 한 줄로 줄이고 "맡으면 …"을 단추 `ExtraOrder`의 도움말로 옮긴다(5244를 고침 — 시험의 `counter-extra` 장 · T558 ①도 바뀌니 C2b로 따로 커밋하고 design 재검토). 추천 (가) — 판 R14에는 판 하나로도 충분하다.
- **목록 밖이 같다는 증거**: 이벤트 골든 same, `-Long`의 걷기 골든 same, `select-*` same, `bet` · `ledger`의 `stat,`이 0-3과 같다. 덤을 맡은 사본의 `stat,`(`ledgerx` · `betx`)은 바탕(`ledger` · `bet`)과 꼬리표(`,extra`)만 다르다(봇은 덧조건을 코어에 넘기지 않는다 — 같은 판정의 증거).
- **종료 누수(T1 — 결정 5265)**: C2 check 뒤, 요약의 `logs:` 폴더에서 걸음 `ledgerx` · `ledgerxarm` · `betx`의 로그를 `leaked|still in use|_root != this`로 Grep — **0건**이어야 한다(바탕 `ledger` · `bet` 로그도 0건). `run_duel_stats.ps1`은 ERROR 줄과 종료 코드만 실패로 세어 이 WARNING을 못 잡는다. 한 건이라도 나오면 C2를 멈추고 보고한다(`--extra`의 사본 길이 `--script` 아래에서 스크립트를 샌 것 — 커밋하지 않는다).
- **`select-story`가 diff일 때(T2)**: `tests/ui_shots.gd` `_select_story`는 `Select.story_lines`가 가장 긴 판의 카드를 찍는다. 그 장이 diff면 고른 판이 `washer_ledger` · `bet_falls`인지 장의 설명 줄(의뢰 번호) 또는 `story,` 줄로 보고, 그렇다면 카운터 두 장과 함께 눈 판정(사연 칸이 끝 문단까지 보이고 둘째 단추가 겹치지 않음)에 넣어 통과로 친다. 다른 판이거나 다른 `select-*` 장이 diff면 멈춘다.

**봇의 문**(C2 뒤 `-Bots ledgerx,ledgerxarm,betx`, 60판씩 — 띠는 5229 · 5054 · R10c ㄴ 꼴):

| 판 | 걸음(손) | 문 | 밖이면(메인 — 위임) |
|---|---|---|---|
| `washer_ledger` 덤 찌르기 금지 | `ledgerxarm`(아는 손 — 참고 받고 칼 든 팔로 받아치고 끝냄) | 100점 **≥ 30/60**, 평균 30~180초. 덤 감점이 든 판(`modscore,`)은 INFO(아는 손이 찌를 길이 남았는지) | `washer_ledger`의 덤을 빼고(위 (가)와 같은 되돌림) R10d는 `bet_falls` 하나 — BACKLOG R10b-1에 잰 수 |
| 〃 | `ledgerx`(모르는 손 — 가운데 받아치기) | 덤 감점이 든 판 **≥ 6/60**(짝이 이름뿐이 아님 — W2) · `stat,`이 0-3의 `ledger`와 꼬리표만 다름 | 6 아래면 INFO(판 R14가 거름), 판은 그대로 |
| `bet_falls` 덤 종 전에 | `betx`(그날 단 4 · 넘어진 상대를 안 치는 손 — 모르는 손 겸 바탕) | 지킨 몫 = (60 − 덤 감점이 든 판 − 0점 판)/60이 **40~70%**, 평균 30~180초, `stat,`이 0-3의 `bet`과 꼬리표만 다름 | 종 ±10초 한 번(`.tres` · `FALLS_BELL` · 다시 잼) — 30~120으로 자른다. 그래도 밖이면 처음 값으로 두고 BACKLOG R10d-5(5185 꼴) |

묶음의 `-Full -Long`과 공용 ff는 R10e 끝(이 계획 끝에는 안 함).

## 위험

- **R1 카운터 말풍선이 넘친다** — 두 판의 사연이 길다(넬라 첫 문단이 특히). 지금 두 장의 counterfit은 바닥에 맞춘 꼴이라 남은 빈자리가 숫자로 안 보인다. T558 ②의 INFO(덤 줄 밑 빈자리)와 counterfit이 보고, 넘치면 위 "넘치면"의 (가) · (나).
- **R2 아는 손이 칼 든 팔로 로렌초를 못 끝낸다** — 받아 주기 다음 자세 7을 베기로만 깎아야 하고, 세 번 스치면 뛰어드는 버릇이 돈다. 100점이 30/60 아래면 `washer_ledger`의 덤을 뺀다(사람은 왼쪽 베기 · 오른쪽 베기를 고를 수 있어 봇보다 넓지만, 문은 R10c ㄴ과 같은 잣대로 둔다).
- **R3 같은 손이 이틀 사이에** — 13일차 `bet_falls` 덤(고름)과 15일차 `dojo_1`(늘)이 둘 다 대련 + 종 전에. 판 R14 물음 ③이 거른다. 이야기 손님이 밀리면 같은 날에 설 수도 있다(BACKLOG R10d-3).
- **R4 스토리 나무와의 합침** — `.tres` 둘은 덧붙임(머리 한 줄만 바뀜)이고 그쪽은 `bet_falls` 34행만 다르다(작업 0-2가 다시 본다). 테스트 파일(`score_script_tests.gd` `ROW_COUNT` · `extra_order_tests.gd` · `meter_mod_tests.gd` · `verify.ps1`)은 합칠 때 행 수의 합으로 푼다(R08g-2). `day_state.gd` 814행은 R10b의 덩이 안이라 그쪽에 없는 줄이다.
- **R5 `-Extra`가 다른 걸음을 바꾼다** — 안 준 걸음은 줄이 옛 그대로여야 한다. C1 check의 `bet` · `ledger` `stat,` 같음이 문이고, 다르면 C1을 멈춘다.

## 스토리 갈래에 알릴 것 (HANDOFF 스토리 알림 줄 — `C:/godot/bravi-096e2`)

- **두 판 파일에 덧붙임**: `data/commissions/variants/washer_ledger.tres` · `bet_falls.tres` — 머리 `load_steps` 8 → 12, 8행 뒤 ext 둘, 15행 뒤 sub 둘(`extra_modifier` · `extra_order`), 27행 뒤 `extra_order = …` 한 줄. 사연 · 반응 · 흥정 · 거절 줄 · 값 · 플래그 0줄. 그쪽이 고친 `bet_falls` 34행(못 해냄 줄)과 맞닿지 않아 합칠 때 덧붙임으로 풀린다.
- **두 판의 반응 줄을 고칠 때의 규칙**(5242 ⑥ · 5279): 덤 한 번 어긴 판은 75점이라 **해냄 줄**이 덤의 놓침 줄("세라피나가 찌른 자리에 밑줄을 그었대요" · "종이 먼저 울려 곁판은 날렸소")과 함께 선다 — 해냄 줄이 "찌른 데가 없다" · "종 전에 끝났다"를 말하면 어긋난다. 넬라의 반쯤 줄 "먼저 찔렀다고 한 줄 적혔대요"는 덤 어김 둘(50점)에서도 서니 그 뜻을 지킨다.
- **사연을 고칠 때**: 넬라 첫 문단의 "피하거나 먼저 찌르면 비겁하다고 적어 뒤집는대요"가 덤의 실마리다(덤 줄이 이것에 기댄다). T601이 2.000으로 상한이다(BACKLOG R10c-7).
- **넬라의 놀라움**(`washer_hand` "셔츠 꿰매는 것도 우리 일")을 덤 글이 앞당기지 않게 했다 — 덤의 까닭은 세라피나의 장부다.
- **테스트 파일**: `tests/score_script_tests.gd` `ROW_COUNT` +6(164 → 170), `tests/extra_order_tests.gd`(T561 · `MONEY` falls 줄), `tests/meter_mod_tests.gd`(T554 ②), `tests/verify.ps1`(걸음 셋 · 표 한 줄), `tests/duel_stats.gd` · `tests/run_duel_stats.ps1`(`--extra` · `-Extra`), `scripts/economy/day_state.gd` 814행(R10b 덩이 — 그쪽엔 없는 줄). 합칠 때 행 수의 합으로 푼다.
- **새 덤을 붙이고 싶은 판이 생기면**: 제 `modifiers`가 빈 판 · 짝 손님이 아닌 판 · 게이지 판이면 짝 표 ○(T557 · T553), 감점 25 · 팁 몫 절반 올림(T561 ③), 반쯤 · 못 해냄 줄이 덤 어김에도 참이어야 한다(5242 ⑥). `REAL_EXTRA` 표(T561 ①)에 줄을 더한다.

## 판 R14에 넘길 물음 (BACKLOG R10d-2 — R10e가 판 R14의 물음표에 옮긴다)

진짜 하루(새 가게 또는 저장 슬롯)로 6일차 · 13일차를 지나며 — 카운터에서 실제로 고르는 손맛(R10b-3):

- **①** 넬라(6일차)의 덤 "다 받은 뒤에도 찌르지 말아 달라"를 맡았나, 왜 — 팁 +10이 "끝까지 베기"의 위험에 맞았나(고를 만함 / 늘 맡음 / 안 맡음). 결투 중 "찌르기 금지 -25" 덧말과 게이지가 함께 읽혔나.
- **②** 가스파로(13일차)의 덤 "종 전에 끝내 달라 — 곁판"을 맡았나 — 종 B초가 빠듯했나, 팁 +15가 맞았나. 흥정과 함께 골랐나(받아 준 흥정 위의 덤은 한 번 놓쳐도 크게 잃는다 — 5240 그대로 둘지).
- **③** 13일차에 고른 종 덤과 15일차 `dojo_1`의 늘 얹힌 종이 "익혀서 쓰는 손"으로 이어졌나, 같은 손의 되풀이로 느껴졌나.
- **④** 정산의 덤 줄("세라피나가 … 밑줄을 그었대요" · "곁판은 날렸소")이 의뢰인의 해냄 줄과 이어져 읽혔나. 시간이 다 된 대련 반쯤 판에 덤 줄이 안 서는 것(5280)이 어색했나.
- **⑤** 흥정 거절 줄의 "덤도 줄일게요"(팁)가 덤 주문과 헷갈렸나(BACKLOG R10d-4).
- **⑥** 덤 주문이 두 판뿐인 것이 적은가 — 더 붙일 판(BACKLOG R10d-1)을 넷째 묶음에서 볼지.
