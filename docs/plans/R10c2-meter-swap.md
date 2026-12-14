# 계획 R10c ㄴ — 게이지 판의 진짜 판 둘에 판 R13이 거른 짝 (받아 주기 + 맞음 금지 · 대련 + 종 전에) + R09i-4 글 다듬기

- 계획 번호: R10c(로드맵 `docs/plans/R10-third-bundle-roadmap.md` 6절 R10c 줄 219행)의 **ㄴ**. ㄱ은 `docs/plans/R10c-pool-swap.md` v1.1(끝 — 게이지 없는 풀 판 셋).
- 버전: **v1.1** (2026-12-14)
- 고침(v1.1 — 메인, 검토 1회차 tech REVISE): T1 C2 check의 T554 기대 줄을 뺌(그 수는 `data/commissions` + `data/trials`를 함께 세어 2가 아니다 — T553 ② commissions 2만 둔다, 129행) · T2 종 ±10초 되돌림을 30~120으로 자름(178 · 233행).
- 개발 단계: CLAUDE.md 9장의 단계 밖 갈래(규칙 갈래 R — 진행 중 ②). 어느 단계로도 넘어가지 않는다.
- 작업 나무: `C:\godot\bravi-r02b`, 가지 `R10c2-meter-swap`(`R10c-pool-swap` fdb0633 위). 아래 경로는 모두 이 폴더 기준. `C:\godot\bravi`는 읽지도 고치지도 않는다.
- 검토: 조건 · 일정의 판 · 봇 띠 · 글이 걸린다 — **design · tech 둘 다**.

## 근거

- **판 R13의 답(결정 5267, 사용자 2026-12-14)**: ① 받아 주기 + 맞음 금지 · 대련 + 종 전에 · 차례 + 밀착에서 끝내기 셋 다 다른 손 — 진짜 판에 쓴다. ② HUD 그대로. ③ 차례 + 밀착은 뛰어드는 상대(로렌초)에게도 그대로 — 상대를 가리지 않는다(R10a-1 닫음). ④ 값 모두 그대로(맞음 금지 25 · 종 30/50 · 밀착 30 · 팁 몫 · 덤 감점 25). ⑤ 덤 주문 · 받아 주기 × 찌르기 금지는 R10d의 몫.
- **판 R12-4의 답(결정 5266, BACKLOG R09i-4)**: 관중 앞에서 판의 "<재주>엔 박수 없음"(결투 중) · "이 관중이 안 치는 재주"(결과 줄)가 "너무 자주 뜬다" — 고칠 길은 **글만 다듬는다**(뜨는 때 · 판정 그대로, 말을 짧게). 글은 `scripts/commission/flourish_condition.gd` 146행(결과 줄) · 173행(결투 중) 둘뿐(Grep — `duel_hud.gd` · `duel_core.gd`에는 없다). 테스트는 `tests/flourish_tests.gd` 572 · 574 · 825행.
- **로드맵**: 5절 E2(짝 표 — 게이지 판엔 덧조건 하나까지) · E5(고른 기준 = R09 4절 + 같은 날 앞 셋에 바꾼 판 둘 이상을 피함 + 관중 앞에서 판 넷 안 건드림), 179행(R10c와 R10d는 같은 판을 건드리지 않게 두 목록을 함께 세움), 271행 W7, 3절 129 · 139행(S3 가 — R10c · R10d 합쳐 여섯 안팎, 위임 폭 5~8). R08 5-2의 "바꾸지 않는 판"(장의 열쇠 · 매듭 끝 판 · `success_flags`가 장 끝을 가르는 판 · 사본 묶음 · 궂은일 · `feather_cut`).
- **짝 표의 원본** `tests/meter_mod_tests.gd` `PAIRS`(25~33행, ○ 스물둘): `HOLD` × `TOUCHED` ○ · `SPAR` × `BEFORE` ○. T553이 두 트리의 게이지 판마다 덧조건 하나 이하 · ○만을 보고, **덤 주문 사본(`with_extra_order()`)도 같은 잣대로 본다**(166~168행) — 덧조건이 선 게이지 판에 덤 주문을 붙이면 둘이 되어 실패한다. 그래서 ㄴ의 판과 R10d의 게이지 판은 기계로도 갈린다.
- **시험 셋의 꼴**(`data/trials/r10a_hold_untouched.tres` — `forbid_condition.gd` `kind = 2` · `penalty_per = 25`, 둘째 문단 "한 번도 맞지 말고"; `r10a_spar_bell.tres` — `timed_condition.gd` `kind = 0` · `bell_sec` · `miss_penalty = 30`, 둘째 문단 "종이 울리기 전에"). 잰 수 5234(맞음 금지 — 아는 손 100점 60/60 · 모르는 손 감점 판 23) · 5235(종 50 — 지킨 몫 60%).
- **글 규칙**: 맞음 금지 5231(둘째 문단에 "맞지", 사연에 숫자 없음 — T553 ⑤), 시간 창 5029(둘째 문단에 "종" + 빨리 "전에", 숫자 없음 — T517 ③ `tests/timed_tests.gd:220~235`), 한마디 5058 · 5175(반쯤 해냄은 덧조건 어김을 함께). 사연 280자 · 문단 둘(T117), 한마디 `SETTLE_MAX` 56.
- **ㄱ의 꼴**(`docs/plans/R10c-pool-swap.md`, 보고서 `docs/reports/R10c-pool-swap.md`): 판마다 덧조건 하나 · 둘째 문단 · 반쯤 해냄(필요하면 못 해냄), 데이터 표 테스트(T559 — `tests/pool_mod_tests.gd`, ⑥ 같은 상대 같은 덧조건 종류 둘까지가 트리 전부를 본다), T523 ①이 표들의 합(`tests/overlay_tests.gd` 67행), T490 대본 줄(`tests/score_script_tests.gd` — `ROW_COUNT` 160, ㄱ 블록 319~331행), 봇은 그날 단의 기존 걸음. 새 테스트 파일 이름에 `swap_tests`가 들면 `impact.psd1` 줄기 검사가 막는다(ㄱ 보고서 3번).
- **이 계획을 쓸 때 본 사실**(작업 0이 다시 본다)
  - 게이지 판(받아 주기 · 대련 · 차례)의 진짜 판에는 덧조건이 하나도 없다(`^modifiers` 열일곱 판 모두 부위 · 첫 피).
  - 덧조건 종류별 상대 수(ㄱ 뒤, T559 ⑥의 셈): 금지 — 01 · 06 · 07이 둘(가득), 05 · 09 · 12가 하나. 시간 창 — 02 · 11이 둘(가득), 01 · 05 · 08이 하나. 밀착 — 03 · 07이 하나.
  - 후보와 날(`tests/golden/story_walk_100.txt` `walk,always` 줄 — 앞 셋/상대/단): `masterpiece_2` 51일차(13 마르치아 2단 — 같은 날 `draper_apron_s1_kept` · `usurer_hand_s1_done`, 덧조건 판 0) · `dojo_1` 15일차(03 로렌초 6단 — 같은 날 `usurer_hand` · `first_blood`, 덧조건 판 0) · 예비 `appeal_1` 37일차(04 세라피나 6단 — 같은 날 `sister_sword` · `usurer_hand_s1_done`, 0).
  - 진짜 차례 판 넷의 마지막 단계: `hive_pipe` 칼 든 손 · `draper_gown` 칼 든 손 · `easter_feud` 머리 · `dyers_2` 머리 — 모두 윗줄 과녁. `dyers_2`는 27일차에 `dojo_3`(늦게)과 앞 셋이 겹치고 같은 연계 `dyers_1`이 이미 밀착에서 끝내기다.
  - 봇 걸음(`tests/verify.ps1`): `mast2` 395행(`-Tier 2 -Patient`) · `mast2wrong` 396행(+ `-Miss 0.1`) · `mast2rash` 397행 — 거름 585행(`stat|score|hold|parts` — `modscore`를 거른다). `dojo1` 248행(`-Tier 6 -Finisher off`) · `dojo1wrong` 249행 · `dojo1naive` 250행 — 거름 540행(이미 `modscore` 포함). 옛 수(보고서 085): `mast2` 69.6초 · 100점 60/60.
  - T490의 옛 줄: `masterpiece_2` "해냄"(받아냄 8 → 100) · "실수"(먼저 댄 칼 → 55) 106 · 111행 — 맞는 사건이 없어 덧조건이 서도 그대로. `dojo_1`은 줄 없음.
  - 노트가 인용하는 글(`docs/story/characters.md`): `masterpiece_2` 첫 문단 "시험관도 과부의 도제였대요 … 그래서 더 굽히지 않는대요"(493행) · `dojo_1` 둘째 문단 "빚쟁이와 칼싸움한 늙은이가 된다"(207행) · 해냄 "칼집을 챙겨 나갔다"(199행) · 예비 `appeal_1` 둘째 문단 "다 받아 주시고"(312행). **한 글자도 바꾸지 않는다.**
  - 스토리 나무(`C:\godot\bravi-096e2`)의 `masterpiece_2` · `appeal_1` · `swarm_customs` 사연 · 한마디 줄은 이 나무와 같았다(Grep 견줌 — 작업 0-3이 diff로 다시).
  - 번호: 이 나무 `docs/DECISIONS.md` 끝은 5267, `tests/`의 T560 이상 0건(Grep).

## 목표와 범위

이번 작업으로 확인할 결과:

1. 게이지 판의 진짜 판 둘이 본 조건 그대로 판 R13이 거른 짝 하나씩을 얹는다 — `chains/masterpiece_2`(루치아 × 13 마르치아 2단, 51일차 · 받아 주기 8) **+ 맞음 금지**, `chains/dojo_1`(아고스티노 × 03 로렌초 6단, 15일차 · 대련 3) **+ 종 전에**. 판마다 사연 둘째 문단이 의뢰인의 까닭으로 덧조건을 말한다.
2. 판마다 대본 채점 줄(T490 — 지킴 · 어김)과 봇 띠: 맞음 금지는 아는 손 100점 ≥ 30/60 · 모르는 손 덧조건 감점 판 ≥ 6(5229), 종 전에는 지킨 몫 40~70%(5054). 둘 다 평균 판 길이 30~180초, 아는 손의 `stat,`이 덧조건 전과 같다(덧조건은 코어에 안 간다 — 5064).
3. 결투 화면 · 카드: 두 판의 조건 글과 게이지가 안 겹치고(T554가 진짜 판을 잰다) 카드 조건이 세 줄 안(R10a-3 — T560 ④).
4. 관중 앞에서 판의 off 글이 짧아진다 — 결투 중 "머리 스침엔 박수 없음" → **"박수 없음"**, 결과 줄 "이 관중이 안 치는 재주: 머리 스침 1" → **"박수 없음: 머리 스침 1"**. 뜨는 때 · 셈 · 봇 출력 0줄.
5. 목록 밖 의뢰의 채점 · 이벤트 골든 · 걷기 골든(42 · 100 · 500 — 걷기는 덧조건을 비운다, 5053)이 글자까지 같다. T117 · T553 · T554 · T517 · T559 ⑥ OK. 같은 판 21 · 둘인 열쇠 11은 그대로(게이지 판은 그 셈 밖).
6. R10d가 덤 주문을 붙일 후보 목록이 이 계획과 겹치지 않게 선다(5269 — 두 목록).

범위 밖: 차례 + 밀착에서 끝내기의 진짜 판(5268 — BACKLOG R10c-5로), 덤 주문(R10d — 판 R13 ⑤), 끌어내기 · 무장 해제의 짝, 관중 앞에서 판 넷의 데이터(판 R12의 판 — 글 다듬기는 `flourish_condition.gd`의 두 줄뿐), 판정 · 상대 · 날 · 일정 `.tres` · 첫 문단(버릇 귀띔) · 해냄 · 거절 · 흥정 줄 · 값 · 플래그, 덧조건 클래스의 기본값, `tests/duel_stats.gd`의 봇 `flourish,` 줄(" · 안 치는 재주 %.2f"는 봇 출력이라 그대로).

## 설계 결정 (임시 — 모두 "메인이 대신 고름"(판 고르기 · 시작 값 · 글은 위임 — 로드맵 139행), 5267 · 5266의 이행. 번호는 작업 0이 다시 본다)

| 결정 | 내용 | 까닭 | 되돌리기 |
|---|---|---|---|
| 5268 | **고른 판 둘과 짝**: `masterpiece_2` + 맞음 금지, `dojo_1` + 종 전에. **차례 + 밀착에서 끝내기는 이번에 진짜 판에 쓰지 않는다** — 진짜 차례 판 넷이 모두 윗줄 과녁(칼 든 손 · 머리)으로 끝나고, 윗줄 과녁의 밀착 마무리는 늦게 붙는 손으로도 봇 문 밖이었다(R09f-2 — 모자 · 칼 든 손에서 잼, 머리는 안 쟀지만 같은 윗줄). 남은 하나 `dyers_2`는 27일차 앞 셋에 `dojo_3`(늦게)과 겹치고(W7) 같은 연계 `dyers_1`이 이미 밀착이라 같은 손이 되풀이된다. 2막의 새 차례 판(중단 · 하단 끝)이나 선입력(R10x) 뒤에 연다(BACKLOG R10c-5). **폭**: ㄴ 둘 — ㄱ 셋과 합쳐 다섯, R10d 1~3이면 위임 폭 5~8 안 | 맞음 금지는 쓰인 진짜 판이 0이고(로드맵 E2 "#5 무결의 첫 판") 시간 창은 일곱이지만 게이지 판의 시간 창은 0이다. `masterpiece_2`: 사연이 이미 "제 물음을 끝까지 받아 낸 손만 보증한다"(시험관의 잣대 — 맞으면 물음에 진 것), 마르치아의 되묻기(허리 두 번 스침 → 같은 자리로 되묻기)를 막아야 하는 손이 선다, 한 번뿐인 연계 중간 판, 13의 금지 0 → 1. `dojo_1`: 첫 문단의 빚 · 비토리오가 셈하러 오는 때로 이어지고, 같은 연계 `dojo_3`(종 뒤에)과 거울로 읽힌다, 연계 첫 판(매듭 끝 아님), UI 찍기 · T490 줄이 없어 싼 판, 03의 시간 창 0 → 1. 다른 대련 후보는 무거웠다(`swarm_customs` — 카운터 찍기 장 · T174 봇 판 · 사연 258자, `physician_1` — 카운터 찍기 장, `bet_falls` — R10d로 남김, `carnival_1` — 11 시간 창 가득, `masterpiece_3` · `veteran_4` — 매듭 끝 · 장 끝 판) | 판 단위 — `.tres` 하나와 표 줄 |
| 5269 | **두 목록(로드맵 179행)과 남은 풀 판**: R10c ㄴ = `masterpiece_2` · `dojo_1`(예비 `appeal_1`). **R10d 후보**(R10d planner가 고름 — 이 계획은 겹치지 않게만 둔다): 게이지 판 `variants/washer_ledger`(받아 주기 × 찌르기 금지 덤 — 시험 `r10b_hold_no_thrust`의 바탕, 5267 ⑤, 6일차) · `variants/bet_falls`(대련 × 종 전에 덤 — 가스파로의 판돈, 13일차), 풀 판 `chains/lace_1`(36일차) · `variants/rival_milliner`(5 · 7일차) · `chains/lace_3` · `variants/bet_hand`(스토리 나무가 고친 글 위에서). **남은 풀 판 `lace_1` · `rival_milliner`는 R10d로 넘긴다** — ㄴ의 몫은 게이지 판의 새 짝이고, 둘을 ㄱ에서 뺀 까닭(36일차 앞 셋의 `veteran_1` 덧조건 둘 · 1주차에 덧조건 판이 처음 섬)은 덧조건이 **늘** 얹힐 때의 걱정이다. 덤 주문은 맡지 않으면 글자까지 옛 그대로라 그 걱정이 옅다. 두 목록의 날(15 · 51 / 5 · 6 · 7 · 13 · 36 · 50 · 82~)은 같은 날 앞 셋에서 만나지 않는다 | 게이지 판의 덧조건과 덤 주문이 한 판에 서면 T553 ①이 실패로 잡는다 — 겹침은 기계로도 막힌다 | 쉬움 — 목록의 줄 |
| 5270 | **값**: 클래스 기본 그대로(5267 ④) — 맞음 금지 `penalty_per` 25(`.tres`에 적음 — 시험 꼴), 종 전에 `miss_penalty` 30(적음). `dojo_1`의 종은 5054대로 작업 0-5의 L(`dojo1` `stat,` 평균)을 5초 단위로 올림(30~120 안) | 판 R13 ④ "값 그대로" | 쉬움 — `.tres` 한 칸 |
| 5271 | **글은 둘째 문단 · 반쯤 해냄만**("판마다 바꾸는 것"). 첫 문단 · 해냄 · 못 해냄 · 거절 · 흥정 · 플래그 · 값 · 무대 · 자세 칸 · 그림 0줄. 인용 글 그대로 | ㄱ 5258과 같은 꼴. 두 판의 못 해냄 줄은 과녁을 말하지 않아 5175에 이미 맞다 | 쉬움 — 글 |
| 5272 | **`docs/rules/commissions.md` 64행의 "진짜 판에 쓸 때는 뛰어들지 않는 상대로 고르고"를 5267 ③으로 고친다**("상대를 가리지 않는다 — 판 R13 ③"). 진짜 판 둘을 그 단락 끝에 한 줄로 | 사용자 답이 규칙 문장을 바꿨다 | 쉬움 — 문서 |
| 5273 | **테스트**: 새 파일 없이 `tests/pool_mod_tests.gd`에 **T560**(표 `R10C2_FILES` · `PRESERVED_C2`) — 실행 목록 · `impact.psd1`은 이미 이 파일을 안다. T523 ①이 `PoolSwap.R10C2_FILES`도 본다. T490 새 줄 넷(`ROW_COUNT` 160 → 164). `PAIRED`(`tests/story_tables.gd`)에 두 판이 없어 0줄 | 새 파일이면 `run_tests.gd` · `impact.psd1` 세 자리를 더 고치고 이름 검사(ㄱ 보고서 3번)에 걸릴 수 있다 | 쉬움 |
| 5274 | **봇**: 새 인자 · 새 걸음 0. `tests/verify.ps1` 585행 거름에 `modscore`를 더한다(`mast2*` 셋만의 줄 — 다른 걸음의 출력은 안 바뀐다). `dojo1*`은 540행이 이미 `modscore`를 본다(0줄) | ㄱ 5262와 같은 꼴, 더 싸다 | 쉬움 — 시험 도구만 |
| 5275 | **R09i-4 글 다듬기**(5266): `FlourishCondition.attack_note`의 off 글 `"%s엔 박수 없음" % clap_name(kind)` → `"박수 없음"`, `explain`의 off 줄 `"이 관중이 안 치는 재주: %s"` → `"박수 없음: %s"`. 되풀이 글("같은 재주 — 박수 없음" · "같은 재주 되풀이 n번 — 박수 없음")과 뜨는 때 · 셈 · 봇 `flourish,` 줄은 그대로 | 결투 중 글이 12자 안팎에서 5자로 — 받아넘김 자리를 덜 차지한다. 어느 재주였는지는 결과 줄이 이름과 수로 남긴다. "이 관중이"는 판마다 다른 재주라는 뜻을 이미 조건 글이 말한다 | 쉬움 — 두 줄 |
| 5276 | **커밋 나눔**: 작업 0(재기 — 커밋 없음) → C1(R09i-4 글 두 줄 + 테스트 세 줄 — 따로 선 작은 커밋) → C2(판 둘 + T560 + T523 · T490 · 거름) → C3(문서). 띠 밖으로 판을 빼면 C2 안에서 되돌리고 보고서 3번에 | 글 고침은 판 바꾸기와 안 걸려 따로 되돌릴 수 있다 | 쉬움 |

## 판마다 바꾸는 것 (구현자는 이 글을 그대로 쓴다)

**공통 꼴**(본은 `data/trials/r10a_hold_untouched.tres` · `r10a_spar_bell.tres`): 머리 줄 `load_steps=8`을 `load_steps=10`으로(ext 일곱 + sub 둘 + 1, `load_steps=10 format=3`처럼 띄움), 마지막 `[ext_resource]`(6_portrait) 뒤에 덧조건 스크립트 한 줄, 본 조건 `[sub_resource]` 뒤에 덧조건 `[sub_resource]` 하나, `[resource]`의 `conditions = …` 바로 다음 줄에 `modifiers = Array[ExtResource("2_condition")]([SubResource("modifier_x")])`. 사연은 `dialogue = "…` 첫 줄(첫 문단)을 그대로 두고 둘째 줄만 갈아 끼운다. 글의 빼기 '-'(U+002D), 숫자 0~9 없음. `extra_order` 칸은 만들지 않는다.

### `chains/masterpiece_2.tres` — 루치아 × 13 마르치아(2단, 51일차) · 받아 주기 8 + **맞음 금지**

```
[ext_resource type="Script" path="res://scripts/commission/forbid_condition.gd" id="7_forbid"]

[sub_resource type="Resource" id="modifier_x"]
script = ExtResource("7_forbid")
kind = 2
penalty_per = 25
```
- 둘째 문단 후: 시험관이 그랬대요. 제 물음에 한 번도 맞지 않고 끝까지 받아 낸 손만 보증한다고요. 다 받아 내기 전엔 칼을 대지 마세요. 다 받은 다음에 치시래요. (어림 266자. 넘치면 "다 받은 다음에 치시래요."를 지운다)
- `partial_line` → "보증은 받았는데 먼저 칼을 댔거나 물음에 맞았대요. 한 소리 들었어요. 덜게요."
- `fail_line` · `success_line` 그대로.

### `chains/dojo_1.tres` — 아고스티노 × 03 로렌초(6단, 15일차) · 대련 3 + **종 전에**

```
[ext_resource type="Script" path="res://scripts/commission/timed_condition.gd" id="7_timed"]

[sub_resource type="Resource" id="modifier_x"]
script = ExtResource("7_timed")
kind = 0
bell_sec = <작업 0-5의 값>
miss_penalty = 30
```
- 둘째 문단 후: 피는 안 된다. 마루에 피가 떨어지면 도장은 그날로 끝이다. 무너진 놈을 치는 건 대련이 아니라 싸움이고. 저녁 종이 울리면 비토리오가 마루 셈을 하러 온다, 종 전에 끝내라. 내가 직접 서면 빚쟁이와 칼싸움한 늙은이가 된다. 그래서 너를 산다. (어림 262자)
- `partial_line` → "세 번이 모자랐거나 종이 먼저 울렸다. 그만큼은 값에서 덜어 내마."
- `fail_line` · `success_line`("칼집을 챙겨 나갔다" — 인용) 그대로.

### 예비 `chains/appeal_1.tres` — 체칠리아 × 04 세라피나(6단, 37일차) · 받아 주기 8 + 맞음 금지 (아래 "확인"의 문 밖일 때만, 메인이 고름)

- 덧조건은 `masterpiece_2`와 같은 블록. 둘째 문단 후: 겨울 앞이라 통을 덮어야 합니다. 벌통 앞에서 피 냄새가 나면 벌이 성냅니다, 당신 피라도요. 한 번도 맞지 마시고 그 여자 칼을 다 받아 주시고, 그다음에 장부를 덮게 해 주세요. (인용 "다 받아 주시고" 그대로)
- 한마디 0줄 — `partial_line` "장부는 덮였는데 피를 봤답니다 …"가 이미 맞음까지 덮는다.
- 걸음: `tests/verify.ps1` 551행 목록에서 `'appeal1'` · `'appeal1wrong'`만 빼 585행 뒤 새 줄 `if (@('appeal1', 'appeal1wrong') -contains $step) { … '^(stat|score|modscore|hold|parts),' … }`. T560 표 · T490 줄은 `masterpiece_2`의 것을 이 판으로 옮긴다(받아냄 8 · 먼저 댄 칼 45가 같다 — 작업 0이 `appeal_1.tres` 12 · 13행으로 확인).

## 작업 0 (구현 전, 메인 — 커밋 없음)

| # | 할 일 | 기록 |
|---|---|---|
| 0-1 | `git -C C:/godot/bravi-r02b log --oneline -1`이 fdb0633(또는 그 위 이 가지의 문서 커밋)인지. 번호 자리: `docs/DECISIONS.md`의 `^- 52(6[8-9]\|7\d)\.` 0건, `tests/`의 `T56\d` 0건. 스토리 나무(`C:/godot/bravi-096e2/docs/DECISIONS.md` · `tests/`)에서도 같은 두 Grep | 보고서 1번 |
| 0-2 | 새 이름이 없는지 Grep(`*.gd` · `*.tres` · `*.ps1` · `*.psd1`): `R10C2_FILES` · `PRESERVED_C2` · `t560` | 보고서 1번 |
| 0-3 | 스토리 나무 견줌(읽기만): `git -C C:/godot/bravi-096e2 diff 611a4cc HEAD --stat -- data/commissions/chains/masterpiece_2.tres data/commissions/chains/dojo_1.tres data/commissions/chains/appeal_1.tres scripts/commission/flourish_condition.gd tests/flourish_tests.gd tests/pool_mod_tests.gd tests/overlay_tests.gd tests/score_script_tests.gd tests/verify.ps1 docs/story/characters.md docs/rules/commissions.md`. 판 파일에 변경이 있으면 그 판은 멈추고 메인이 고른다(그쪽 글 위에서 다시 맞추거나 예비로 — 위임). `flourish_condition.gd`가 바뀌었으면 C1을 그쪽 글 위에서. `characters.md`는 위 인용 넷이 그대로인지. 테스트 파일만이면 합칠 때 행 수의 합으로 푼다(R08g-2) | HANDOFF 알림 줄 · 보고서 1번 |
| 0-4 | W7 다시 세기: `tests/golden/story_walk_100.txt` · `story_walk_500.txt`의 `walk,always,` 줄에서 `dojo_1` · `masterpiece_2`가 앞 셋(아홉째 칸)에 선 날마다 같은 칸에 덧조건 판(ㄱ까지의 열일곱)이 또 있는지. 쓸 때 본 것: 15 · 51일차 모두 0. 하나라도 있으면 그 판은 예비로(`masterpiece_2`) 또는 메인이 가른다(`dojo_1` — 둘 다 연계 중간 판이면 ㄱ 5259처럼 받아들임) | 보고서 2번 |
| 0-5 | **종의 L과 바탕 재기**(데이터 전): `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r10c2 -Bots dojo1,mast2,mast2wrong -Budget 450`(전경, `PARTIAL`이면 다시). `dojo1`의 `stat,` 평균 판 길이 L → 종 = L을 5초 단위로 올림(30 아래면 30, 120 위면 이 판을 빼고 멈춤). `mast2` · `mast2wrong`의 `stat,` · `score,`는 바탕(C2 뒤 `stat,`이 같아야 한다). 수는 걸음 로그(`logs:`)에서 읽어도 된다 | 보고서 2번 · 5270 |
| 0-6 | 카드 넷째 줄(R10a-3): 마지막 check 기록의 `INFO T554 ② 합성 HOLD × TOUCHED` · `SPAR × BEFORE` 줄의 "카드 n줄". 4줄이면 T560 ④가 실패할 판이다 — 그 짝의 판은 멈추고 메인이 가른다(본 조건 값은 못 바꾸니 판을 뺀다). 기록에 없으면 C2 check의 T560 ④가 대신 본다 | 보고서 2번 |

구현자 지시문에 옮길 것: Edit로만 고치고 다시 읽지 않는다, 세션 폴더 밖(`C:\godot\bravi-r02b`)의 파일은 고칠 범위를 한 번 Read한 뒤 Edit, 긴 문서는 통째로 읽지 않는다, 로드한 자원을 고치지 않는다(테스트는 읽기만), 주석은 "왜"만 한 줄, `scripts/`는 C1의 `flourish_condition.gd` 세 줄(146 · 173행과 80행 주석)만, 범위 밖을 고쳐야 할 것처럼 보이면 고치지 말고 보고. Godot는 돌리지 않는다. `dojo_1`의 종 값은 메인이 0-5에서 정해 지시문에 적는다.

## 작업 목록

### C1 — R09i-4 글 다듬기 (따로 선 작은 커밋)

| # | 대상 | 할 일 | 확인 |
|---|---|---|---|
| 1-1 | `scripts/commission/flourish_condition.gd` | 173행 `return "%s엔 박수 없음" % clap_name(kind)` → `return "박수 없음"`. 146행 `"이 관중이 안 치는 재주: %s"` → `"박수 없음: %s"`. 80행 주석 `("안 치는 재주" 줄)` → `(결과 줄 "박수 없음: …")`. 그 밖 0줄(되풀이 글 139 · 175행, `_base_name`, 셈) | T540 · T550 · T551 |
| 1-2 | `tests/flourish_tests.gd` | 572행 기대 글 `"머리 스침엔 박수 없음"` → `"박수 없음"`, 574행 `"이 관중이 안 치는 재주: 머리 스침 1"` → `"박수 없음: 머리 스침 1"`, 825행 `want_note`를 판에 상관없이 `"박수 없음"`으로(갈래 식을 걷는다). 먼저 `tests/*.gd`에서 `엔 박수 없음\|안 치는 재주`를 Grep — 이 세 줄과 `duel_stats.gd`(봇 출력 — 안 고침) 밖에 나오면 고치지 말고 보고 | 같음 |

**check**(메인, 전경): `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r10c2 -Budget 450`(`PARTIAL`이면 다시). 기대: tests 전부 PASS, 이벤트 골든 same, UI 장 same(관중 앞에서의 off 글을 찍은 장은 없다 — 다르면 멈춤). 커밋 "R10c ㄴ C1: R09i-4 관중 앞에서의 off 글을 짧게(5275)".

### C2 — 판 둘 · T560 · 표 · 거름

| # | 대상 | 할 일 | 확인 |
|---|---|---|---|
| 2-1 | `data/commissions/chains/masterpiece_2.tres` · `dojo_1.tres` | "판마다 바꾸는 것"의 덧조건 · 둘째 문단 · 반쯤 해냄(종 값은 0-5) | T117 · T553 · T554 · T517 · T559 ⑥ · T560 · T523 |
| 2-2 | `tests/pool_mod_tests.gd` — **T560** | 아래 "테스트". 머리 주석에 한 줄, `list()`에 T560 항목 하나 | T560 OK |
| 2-3 | `tests/overlay_tests.gd` 67행 | ① 조건 끝에 ` or PoolSwap.R10C2_FILES.has(stem)`. 실패 글 · ②~⑤ 0줄 | T523 |
| 2-4 | `tests/score_script_tests.gd` | ㄱ 블록(319행 주석)의 마지막 줄(`lace_2.tres` "찌름") 뒤에 아래 "T490 새 줄" 넷, 18행 `ROW_COUNT` 160 → 164 | T490 |
| 2-5 | `tests/verify.ps1` 585행 | 거름 식 `'^(stat\|score\|hold\|parts),'` → `'^(stat\|score\|modscore\|hold\|parts),'`, 그 위에 주석 한 줄 `# Plan R10c-2 decision 5274: masterpiece_2 carries a no-touch ban, so its modscore lines are shown too.` 다른 줄 0 | 0-5의 바탕과 `mast2`의 `stat,` 같음 |

**check**(메인, 전경): `tests\check.ps1 -Turn r10c2 -Budget 450`(`PARTIAL`이면 다시). 기대: tests 전부 PASS(T560 · T559 · T553 · T554 · T523 · T517 · T490 · T117), `INFO T553 ② res://data/commissions 게이지 + 덧조건 판 2`(T554 ②의 "진짜 게이지 + 덧조건 판" 수는 `data/commissions`와 `data/trials`를 함께 세니 기대에 두지 않는다 — 0-6에서 옛 값을 적어 두고 옛 값 + 2인지만 보고서에 적는다), 이벤트 골든 same, UI는 연습 카드(`select-*`)에 두 판의 카드가 찍혀 있으면 그 카드의 조건 줄만 다를 수 있다 — 다르면 새 하위 에이전트(`sonnet`)에게 "그 카드의 조건 글이 세 줄 안이고 잘린 글이 없는가"로 판정받고 그 장만 바탕을 다시 잡는다. 다른 장이 다르면 멈춤. 이어 **잰다**: `tests\check.ps1 -Turn r10c2 -Bots dojo1,dojo1wrong,mast2,mast2wrong -Budget 450` → 아래 "확인"의 문. 끝으로 `tests\check.ps1 -Turn r10c2 -Long -Budget 450`(일정의 의뢰를 고쳤다 — 걷기 골든 42 · 100 · 500 same). 커밋 "R10c ㄴ C2: 게이지 판 둘에 짝 — masterpiece_2 맞음 금지 · dojo_1 종 전에(5268~5274)".

### C3 — 문서 (메인)

| 파일 | 고침 |
|---|---|
| `docs/DECISIONS.md` | "계획 R10c ㄴ" 머리 한 줄 뒤 5268~5276(꼬리 "메인이 대신 고름"), 다음 번호에 확인(테스트 · 봇 잰 수 · 종 · 골든 같음) |
| `docs/rules/commissions.md` | 64행: "진짜 판에 쓸 때는 뛰어들지 않는 상대로 고르고 그 짝의 봇 띠를 잰다" → "판 R13 ③(5267)대로 상대를 가리지 않는다", 그 단락 끝에 "진짜 판(R10c ㄴ, 5268): `masterpiece_2` 받아 주기 + 맞음 금지 · `dojo_1` 대련 + 종 전에 — 차례 + 밀착은 아직 진짜 판 없음(BACKLOG R10c-5)" 한 줄. 38행의 글 두 곳 "<재주>엔 박수 없음" → "박수 없음", "이 관중이 안 치는 재주: …" → "박수 없음: …"(5275) |
| `docs/BACKLOG.md` | R09i-4 닫음(취소선 + "R10c ㄴ C1, 5275"). R10a-3 닫음("R10c ㄴ — 두 판 카드 n줄", 0-6 · T560 ④의 수). R10c-2 고침: "`lace_1` · `rival_milliner`는 R10d로(5269), `lace_3` · `bet_hand`도 R10d 후보". 새 줄: **R10c-4 [판 R14의 물음]** `masterpiece_2` 맞음 금지(마르치아의 되묻기 · 채점을 한 대도 안 맞고 받는 손이 섰나, 2단이 빠듯했나 — 시험관의 잣대가 사연에서 읽혔나) · `dojo_1` 종 전에(뛰어드는 로렌초를 세 번 무너뜨리며 종이 빠듯했나, `dojo_3`의 종 뒤에와 거울로 읽혔나). **R10c-5 [차례 + 밀착의 진짜 판]** 진짜 차례 판 넷이 모두 윗줄 과녁 끝이라 이번에 안 씀(5268) — 2막의 새 차례 판(중단 · 하단 끝)이나 선입력(R10x) 뒤에, 머리 과녁의 밀착 마무리는 안 쟀다. 띠 밖이 남은 판이 있으면 R10c-6 |
| `docs/story/characters.md` | 0줄(인용 넷을 지켰다). 0-3에서 그쪽 인용이 바뀌었으면 그 줄만 |
| `docs/reports/R10c2-meter-swap.md` | 보고 다섯. 2번에 0-4 · 0-5 · 0-6의 셈, 종 L과 고른 값, 걸음 넷의 `stat,` · `score,` · `modscore,` 줄과 문 견줌, T560 ⑥ INFO(판마다 결투 화면 · 카운터 줄 수). 4번에 아래 "사용자 결정 필요"의 알림 |
| `docs/PROGRESS.md` · `docs/HANDOFF.md` | R10c ㄴ 한 문단 / 규칙 갈래 문단 "R10c ㄴ 끝 — 다음은 R10d(덤 주문, 후보는 5269)"(앞 문단은 `HANDOFF_HISTORY.md` 머리로), 아래 스토리 갈래 알림 줄. 같은 R10 번호라 `/clear`는 200k 이상일 때만 |
| `CLAUDE.md` 9장 진행 중 ② | 메인이 한 구절 — "R10c ㄴ 끝, 다음은 R10d" |

## 테스트 (`tests/pool_mod_tests.gd`에 T560 — 남는 번호 T561~)

머리 주석 2행 뒤에 `## T560: 게이지 판 바꾸기 ㄴ의 데이터(계획 R10c ㄴ, 결정 5268 · 5270 · 5271). 짝 표는 meter_mod_tests.gd의 PAIRS를 그대로 본다.` 상수 자리에 `const MeterMod := preload("res://tests/meter_mod_tests.gd")`(static `cond_key` · `pair_ok`만 부른다). `list()`에 `{"id": "T560", "name": "게이지 판 바꾸기 ㄴ의 데이터: 본 조건 값 그대로 · 덧조건 하나 · 짝 표 ○ · 덤 주문 없음 · 사연의 말 · 인용한 글 · 카드 줄 수 · 한마디 길이", "fn": t560_meter_swap_data}`. `_by_stem` · `_expect` · `_result`는 그 파일의 것.

```
## 줄기 → {"cond": 짝 표의 줄 이름, "keep": 본 조건의 옛 값, "mod": ["forbid", kind] | ["timed", kind, bell]}
const R10C2_FILES := {
	"masterpiece_2": {"cond": "HOLD", "keep": {"blocks_needed": 8, "early_touch_penalty": 45}, "mod": ["forbid", 2]},
	"dojo_1": {"cond": "SPAR", "keep": {"topples_needed": 3, "wound_score": 0}, "mod": ["timed", 0, <0-5의 값>]},
}
const PRESERVED_C2 := {
	"masterpiece_2": ["시험관도 과부의 도제였대요", "그래서 더 굽히지 않는대요"],
	"dojo_1": ["빚쟁이와 칼싸움한 늙은이가 된다", "칼집을 챙겨 나갔다"],
}
```

- ① 표의 판마다: 본 조건 하나이고 `MeterMod.cond_key(c.conditions[0]) == row["cond"]`, `keep`의 칸마다 `c.conditions[0].get(칸) == 값`. 덧조건이 정확히 하나이고 `MeterMod.pair_ok(c.conditions[0], c.modifiers[0])` — forbid면 `ForbidCondition` · 그 `kind` · `penalty_per` 25 / timed면 `TimedCondition` · `kind` 0 · 그 `bell_sec` · `miss_penalty` 30. `c.extra_order == null`(R10d와 같은 판을 건드리지 않음 — 5269).
- ② 사연: 280자 · 줄바꿈 하나 · 숫자 없음. 둘째 문단(`dialogue.split("\n")[1]`)의 말 — forbid 2 "맞지", timed 0 "종" + "전에".
- ③ `PRESERVED_C2`의 글이 `dialogue` · `success_line` · `partial_line` · `fail_line` 가운데 하나에 그대로.
- ④ 카드 조건 줄 `SelectScript.condition_lines(c) <= SelectScript.COND_LINES`(R10a-3).
- ⑤ 한마디 넷(`success_line` · `fail_line` · `partial_line` · `decline_line`)이 `ClientLines.SETTLE_MAX` 안.
- ⑥ INFO: 표의 판마다 결투 화면 조건 줄 수와 카운터 줄 수 — T559 ⑦과 같은 식(`text_lines(…, 16, 310.0)` · `text_lines(…, 18, 790.0)`).

예비(`appeal_1`)로 바꾸면 표의 줄기만 `appeal_1`로, `PRESERVED_C2`는 `{"appeal_1": ["다 받아 주시고"]}`(`keep`은 `appeal_1.tres` 12 · 13행의 값 — 쓸 때 본 것 8 · 45).

## 확인

믿는 바탕: fdb0633(R10c ㄱ 끝의 check OK · 봇 걸음 종료 오류는 5265로 닫힘). 모든 명령은 `C:\godot\bravi-r02b`에서 메인이 **전경으로**, `PARTIAL`이면 같은 명령을 다시. 창 확인(playtester)은 넣지 않는다.

**봇의 문**(C2 뒤 `-Bots dojo1,dojo1wrong,mast2,mast2wrong`, 60판씩 — 띠는 5229 · 5054):

| 판 | 걸음(손) | 문 | 밖이면(메인 — 위임) |
|---|---|---|---|
| `masterpiece_2` 맞음 금지 | `mast2`(아는 손 — 참고 막음) | 100점 **≥ 30/60**, 평균 30~180초, `stat,`이 0-5와 같음 | 되돌리고 예비 `appeal_1`로 한 번(걸음 `appeal1` · `appeal1wrong`, 같은 문). 그래도 밖이면 이 짝 없이 ㄴ은 하나 — BACKLOG R10c-6 |
| 〃 | `mast2wrong`(모르는 손 — `-Miss 0.1`) | 덧조건 감점이 든 판(`modscore,`) **≥ 6/60**(짝이 이름뿐이 아님) | 6 아래면 INFO(판 R14 R10c-4가 거름), 판은 그대로 |
| `dojo_1` 종 전에 | `dojo1`(그날 단 6 · 마무리 없이 깎는 손 — 모르는 손 겸 바탕) | 지킨 몫 = (60 − 덧조건 감점 판 − 0점 판)/60이 **40~70%**, 평균 30~180초, `stat,`이 0-5와 같음 | 종 ±10초 한 번(`.tres` · T560 표 · 다시 잼) — **고친 값은 30~120으로 자른다**(T517 ① — 30~120 밖이면 실패). 처음 값이 이미 30이거나 120이라 그쪽으로 못 움직이면 되돌림 없이 처음 값으로 두고 BACKLOG R10c-6. 그래도 밖이면 처음 값으로 두고 BACKLOG R10c-6(5185 꼴) |
| 〃 | `dojo1wrong`(`-Miss 0.1`) | INFO만(감점 판 · 평균 충족도) | — |

- 판을 빼면 그 판의 `.tres` · T560 표 줄 · T490 두 줄 · (`masterpiece_2`면) 585행 거름을 함께 되돌리고 check를 다시. 둘 다 빠지면 멈추고 보고(폭이 위임 밖으로 줄 수 있다 — 로드맵 139행).
- 목록 밖이 같다는 증거: tests 전부 PASS(T490 옛 줄 160 그대로), 이벤트 골든 same, `-Long`의 걷기 골든 42 · 100 · 500 same, `mast2` · `dojo1`의 `stat,`이 0-5와 같다(5064), `dojo1naive` · `mast2rash` 등 다른 걸음은 이 계획에서 돌리지 않는다(같은 판이라 `modscore,` 줄만 더해질 뿐).

**사용자가 청할 때만**(창 — playtester): 두 판의 결투 화면에서 조건 글 넷째 줄 · 게이지 · 자란 패널이 안 겹침, `masterpiece_2`에서 한 번 맞으면 최근 사건 줄에 "금지 어김: 맞음 — -25"(받아넘김 자리 아님 — 5233), `dojo_1`의 "종까지 N초"와 "무너뜨림 k/3"이 함께 읽힘, 관중 앞에서 판의 "박수 없음". 높이는 T554가 진짜 판으로 잰다. 손맛은 판 R14(BACKLOG R10c-4).

묶음의 `-Full -Long`과 공용 ff는 R10e 끝(이 계획 끝에는 안 함).

## 위험

- **R1 마르치아 2단의 채점이 아는 손을 맞힐 수 있다** — `mast2`(참고 막음)의 옛 100점 60/60은 맞음을 세지 않은 수다. 물음 뒤 옆 줄의 채점(2단 — `docs/rules/duel.md` 108행)이 막는 손을 스치면 100점이 30/60 아래로 갈 수 있다. 문 밖이면 예비 `appeal_1`(04 세라피나 6단 — 같은 받아 주기 8 · 먼저 댄 칼 45)로 한 번 바꾼다. 값(25)은 판 R13 ④로 굳어 건드리지 않는다.
- **R2 뛰어드는 로렌초와 종** — 로렌초가 스스로 붙어 오는 판은 짧아져 지킨 몫이 70%를 넘을 수 있다(5236의 꼴). 그러면 종 −10 한 번, 그래도 넘으면 처음 값 그대로 BACKLOG(판 R13 ③ "상대를 가리지 않는다"의 뜻 — 판은 뺄 까닭이 아니다).
- **R3 스토리 나무와의 합침** — 0-3이 본다. `masterpiece_2` · `dojo_1`은 연계 판이라 스토리가 2막에서 다시 건드릴 수 있다(알림 줄). 테스트 파일(`score_script_tests.gd` `ROW_COUNT` · `overlay_tests.gd` · `pool_mod_tests.gd` · `flourish_tests.gd` · `verify.ps1`)은 합칠 때 행 수의 합으로 푼다(R08g-2). T559 ⑥은 그쪽 2막 판이 13 · 03에 같은 종류를 둘 더 얹으면 합칠 때 깨진다 — 의도한 거름이다.
- **R4 off 글의 뜻이 얇아짐** — 결투 중 "박수 없음"만으로는 어느 재주가 안 쳤는지 그 자리에서 모른다. 결과 줄 "박수 없음: 머리 스침 1"이 남기고, 조건 글이 판의 재주를 이미 말한다. 판 R14에서 "무엇에 박수가 없었는지 몰랐다"가 나오면 이름을 짧게 되살린다(되돌리기 한 줄).

## 사용자 결정 필요

없음(막는 것 없음 — 판 · 값 · 글은 위임). 보고서 4번에 알릴 것(답 불필요):
- ① **차례 + 밀착에서 끝내기는 이번에 진짜 판에 안 썼다**(5268) — 판 R13 ①이 셋 다 다른 손이라 했지만, 진짜 차례 판 넷이 모두 칼 든 손 · 머리로 끝나 밀착 마무리가 봇 문 밖이었던 꼴(R09f-2)이고 하나 남은 `dyers_2`는 같은 날 `dojo_3`과 겹친다. 2막의 새 차례 판이나 선입력 뒤로(BACKLOG R10c-5).
- ② **남은 풀 판 `lace_1` · `rival_milliner`는 R10d(덤 주문) 후보로 넘겼다**(5269) — 덤 주문은 맡지 않으면 옛 그대로라 ㄱ에서 뺀 까닭(같은 날 겹침 · 1주차)이 옅다.
- ③ **폭** — ㄱ 셋 + ㄴ 둘 = 다섯. R10d가 1~3이면 위임 폭 5~8 안.
- ④ **관중 앞에서의 off 글** — "박수 없음" · "박수 없음: <재주> n"으로 줄였다(5275). 판 R14에 한 줄 물음으로 얹을 수 있다.

## 스토리 갈래에 알릴 파일 (HANDOFF 알림 줄 — 메인)

| 파일 | 알릴 것 |
|---|---|
| `data/commissions/chains/masterpiece_2.tres` · `dojo_1.tres` | 덧조건 하나씩(맞음 금지 · 종 전에) · 사연 둘째 문단 · 반쯤 해냄 줄이 바뀜. 첫 문단 · 해냄 · 못 해냄 · 플래그 · 일정 0줄. 스토리가 이 판을 고치려면 먼저 알려 달라. 이 두 판에는 덤 주문을 붙이지 않는다(T553) |
| `scripts/commission/flourish_condition.gd` | off 글 두 줄(146 · 173행)과 80행 주석 — 관중 앞에서의 셈 · 뜨는 때 0줄 |
| `tests/score_script_tests.gd` | `ROW_COUNT` 160 → 164(합칠 때 행 수의 합) |
| `tests/pool_mod_tests.gd` · `tests/overlay_tests.gd` · `tests/flourish_tests.gd` · `tests/verify.ps1` | T560(`R10C2_FILES`) · T523 ①이 그 표도 봄 · off 글 기대 세 줄 · `mast2*` 거름에 `modscore` |
| `docs/rules/commissions.md` | 게이지 판의 덧조건 단락(64행 — 5267 ③ · 진짜 판 둘)과 관중 앞에서 단락(38행 — off 글) |
| (안 건드림) `chains/appeal_1.tres` | 예비 — 문 밖일 때만 둘째 문단이 바뀐다(인용 "다 받아 주시고" 그대로) |


## T490 새 줄 (`tests/score_script_tests.gd` — ㄱ 블록 뒤, `win` · `_strike` · `_attack` · `_stagger`는 그 파일의 것)

```
	# R10c ㄴ(결정 5268 · 5270): 장인 시험 둘째 판은 받아 주기 8 + 맞음 금지(-25), 도장 첫 판은 대련 + 빨리(-30).
	rows.append(_row(CHAINS + "masterpiece_2.tres", "한 번 맞음",
		[_strike(3.0, SR.BLOCKED), _strike(5.0, SR.BLOCKED), _strike(7.0, SR.BLOCKED), _strike(9.0, SR.GRAZE, {"posture_loss": 1}),
		_strike(11.0, SR.BLOCKED), _strike(13.0, SR.BLOCKED), _strike(15.0, SR.BLOCKED), _strike(17.0, SR.BLOCKED), _strike(19.0, SR.BLOCKED),
		_attack(22.0, AR.HIT, PART.TORSO)], win, 75, 75, true))
	rows.append(_row(CHAINS + "masterpiece_2.tres", "먼저 대고 맞음",
		[_strike(3.0, SR.BLOCKED), _attack(4.0, AR.GRAZE, PART.TORSO), _strike(6.0, SR.BLOCKED), _strike(8.0, SR.BLOCKED), _strike(10.0, SR.GRAZE, {"posture_loss": 1}),
		_strike(12.0, SR.BLOCKED), _strike(14.0, SR.BLOCKED), _strike(16.0, SR.BLOCKED), _strike(18.0, SR.BLOCKED), _strike(20.0, SR.BLOCKED),
		_attack(23.0, AR.HIT, PART.TORSO)], win, 30, 30, true))
	rows.append(_row(CHAINS + "dojo_1.tres", "창 안",
		[_attack(2.0, AR.GRAZE, PART.TORSO), _stagger(5.0), _stagger(12.0), _stagger(19.0)], win, 100, 100, true, 20.0))
	rows.append(_row(CHAINS + "dojo_1.tres", "늦음",
		[_stagger(40.0), _stagger(80.0), _stagger(124.0)], win, 70, 70, true, 125.0))
```

`masterpiece_2`의 옛 줄 둘(106 · 111행 — 맞는 사건 없음)은 그대로 100 · 55. 받아냄은 두 새 줄 모두 8(BLOCKED 여덟 — 맞은 STRIKE는 받아냄이 아니다), "먼저 대고 맞음"은 100 − 45 − 25 = 30. `dojo_1` 두 줄은 시험 `r10a_spar_bell` 454~457행과 같은 사건이라 처음 값이든 ±10초로 고친 값이든 종이 30~120 안이면 선다 — 종은 늘 30~120으로 자르니(확인 절 `dojo_1` 줄, T517 ①) "창 안"의 끝 20초는 늘 종 앞(20 < 30)이고 "늦음"의 마지막 무너뜨림 124초는 늘 종 뒤(124 > 120)다. `_row`의 인자 꼴이 다르면 그 파일의 꼴을 따르고 보고.
