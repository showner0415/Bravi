# 계획 R10c ㄱ — 남은 판 바꾸기 ㄷ의 앞 몫: 게이지 없는 풀 판에 이미 거른 덧조건 (판 셋 — 빨리 · 늦게 · 찌르기 금지)

- 계획 번호: R10c(로드맵 `docs/plans/R10-third-bundle-roadmap.md` v1.1 6절 R10c 줄 219행). 이 파일은 그 줄의 **ㄱ**이다 — ㄴ은 판 R13의 답 뒤(아래 5255).
- 버전: **v1.1** (2026-12-14) — 1회차: design APPROVE · tech REVISE(T1). 메인이 고침(결정 7110): T1 → 작업 1-7 ④(`$scripts` 표의 걸음 이름) · 확인 칸. 비차단 둘도 받음 — 위험 R2(`veteran_3` · `dojo_3`의 `.tres`에 적힌 50) · 확인 절의 T559 ⑥ 한 줄.
- 개발 단계: CLAUDE.md 9장의 단계 밖 갈래(규칙 갈래 R — 진행 중 ②). 어느 단계로도 넘어가지 않는다.
- 작업 나무: `C:\godot\bravi-r02b`, 가지 `R10c-pool-swap`(`R10b-extra-order` 42ab3ad 위). 아래 경로는 모두 이 폴더 기준. `C:\godot\bravi`는 읽지도 고치지도 않는다.
- 검토: 조건 · 일정의 판 · 봇 띠가 걸린다 — **design · tech 둘 다**.

## 근거

- **사용자 지시(2026-12-14)**: "규칙 계획 — 직접 해 보지 않고 진행할 수 있는 것 먼저 진행해줘." 판 R13(`docs/HANDOFF_BOARDS.md` 356~402행)은 열린 채 사용자를 기다린다.
- **로드맵 R10**: 1절 34행(풀 = `chains/lace_1` · `lace_2` · `lace_3` · `veteran_3` · `fathers_sword_1`, `variants/rival_milliner` · `bet_hand`), 5절 E5(고른 기준 = R09 4절 + 같은 날 앞 셋에 바꾼 판 둘 이상을 피함 + 관중 앞에서 판 넷은 안 건드림), 6절 R10c 줄(완료 확인 = R08 D8), 8절(번호), 9절(알릴 파일). 3절 129행: S3 가 = "R10c · R10d를 합쳐 여섯 안팎(덧조건 셋 + 덤 주문 셋)", 위임 폭 5~8(139행).
- **판 R10 · R11에서 사용자가 이미 거른 덧조건**: 금지 — 찌르기 · 물러섬, 시간 창 — 빨리 · 늦게, 밀착에서 끝내기, 버릇 피하기(05 · 07 꼴). 값은 클래스 기본 — 금지 `penalty_per` 25 · 빨리 `miss_penalty` 30 · 늦게 50(5056 — 늦게는 `.tres`에 `miss_penalty = 50`을 적는다, `chains/dojo_3.tres` 17~21행).
- **종 고르기 5054**: 그날 단의 봇 판 길이 L(`stat,` 평균). 빨리 = L을 5초 단위로 올림, 띠 = 지킨 몫 40~70%(밖이면 ±10초 한 번). 늦게 = 45 · 60 · 75 가운데 `bell_sec + L ≤ 120`인 가장 큰 값, 띠 = 어김 몫 50% 이상. 띠 밖이 남으면 처음 값 그대로 두고 BACKLOG(5185의 전례).
- **글 규칙**: 시간 창 5029(둘째 문단에 "종" + 빨리 "전에" / 늦게 "뒤에" + "스치" · "무너뜨" 가운데 하나, 숫자 없음 — T517 ③이 진짜 판 전부를 본다, `tests/timed_tests.gd:220~235`), 금지 5057(찌르기 "찌르" — T546 꼴), 한마디 5058 · 5175(반쯤 해냄은 "다른 데 벰 또는 덧조건 어김"을 함께, 못 해냄은 과녁을 말하지 않음). 사연 280자 · 문단 둘(T117), 한마디 `SETTLE_MAX` 56(`tests/client_line_tests.gd:50`).
- **R09f의 꼴**(계획 `docs/plans/R09f-swap-modifiers.md`, 보고서 `docs/reports/R09f-swap-modifiers.md`): 판마다 덧조건 하나 · 둘째 문단 · 한마디 둘, 데이터 표 테스트(T546 `R09F_FILES` — `tests/swap_mod_tests.gd:19~35`), T523 ①이 덧조건 있는 판 집합을 표들의 합으로 본다(`tests/overlay_tests.gd:64~68`), T490 대본 줄(`tests/score_script_tests.gd` — R09f C4 줄 306~318행, 늦게 줄은 `dojo_3` 379~382행), 봇은 그날 단의 기존 걸음 + 모르는 손 하나, 거름 줄을 `modscore,`가 보이게 옮김(`tests/verify.ps1` 561행). R09f가 뺀 것: `bet_hand`(상단 과녁 밀착 — 봇 문 밖, BACKLOG R09f-2), `pair_hatter`.
- **이 계획을 쓸 때 본 사실**(작업 0이 다시 본다)
  - 덧조건 있는 진짜 판 열넷과 상대: 01 금지 둘(`draper_belt` 찌르기 · `hive_hireling` 물러섬) · 시간 창 하나(`raffaele_pond`), 02 시간 창 하나(`guild_hat`), 03 밀착 하나(`dyers_1`), 05 시간 창(`dojo_3` 늦게) · 금지(`dance_beat` 버릇), 06 금지 하나(`draper_silk` 찌르기), 07 금지 둘(`veteran_1` 버릇 · `saffron_hand` 찌르기) · 밀착 하나, 09 금지(`boar_drive`), 11 시간 창 둘, 12 금지(`appeal_2` 물러섬). 08 · 14는 0.
  - 일정(`tests/golden/story_walk_100.txt` always 줄 — 앞 셋/상대/단): `rival_milliner` 5 · 7일차(06 1~2단, 이야기 손님) · `fathers_sword_1` 17(02 **7단**, 앞 셋에 덧조건 판 없음) · `lace_1` 36(08 6단 — 같은 날 `veteran_1` A + B) · `lace_2` 42(06 6단 — 같은 날 `appeal_2` 물러섬 금지) · `veteran_3` 47(08 6단, 앞 셋에 덧조건 판 없음) · `lace_3` 50(03 7단) · `bet_hand` 82 · 89 · 96(14 5단).
  - 옛 봇 수(보고서 076 · 079 · 080 · 086): `father1` 48.0초 · `vet3` 47.4초 · `lace2` 41.2초 · `lace3` 55.8초(패배 6) · `sleeve` 58.6초 · `ugobet` 66.7초. 늦은 단이 든 뒤라 작업 0-5가 다시 잰다.
  - 걸음(`tests/verify.ps1`): `father1` 258행(`-Tier 7 -Counter arm -Finisher arm`, 거름 538행 — 이미 `modscore` 포함) · `vet3` 327행(`-Tier 6 -Counter hand -Finisher top`) · `lace2` 335행(`-Tier 6 -Counter arm -Finisher arm`) — 둘 다 거름 544행(stat · score · parts — `modscore`를 거른다). 봇 기본 받아치기 `mid`(같은 방향 중단 — 가운데를 막았으면 찌른다, `tests/duel_stats.gd:134`).
  - 짝 표(`tests/story_tables.gd:53~59` `PAIRED` 열둘): `[["lace_2.tres", "rival_milliner.tres"], 2284]`(55행)가 있다. `fathers_sword_1` · `veteran_3`은 짝 표에 없다.
  - 노트가 인용하는 글(`docs/story/characters.md`): `fathers_sword_1` 둘째 문단 "그 전에 제가 판을 잡았어요"(70행) · `lace_2` 해냄 "법도대로면 칼은 제가 들었어야 해요"(84행) · `bet_hand` 해냄 "셈도 안 하고 성문 쪽 순례자들한테 가더군"(544행). `veteran_3`은 첫 문단만 가리킨다(113행). **한 글자도 바꾸지 않는다.**
  - **스토리 나무(`C:\godot\bravi-096e2`)가 이미 고친 풀 판**: `chains/lace_3.tres`의 한마디 셋(끝에 "검사한 줄은 봉하겠소." — 못 해냄의 "이긴 그자가 오늘 칼은 제 것이었다며"도 "그자가 이기고도 이름을 댔소"로)과 `variants/bet_hand.tres` 첫 문단(19행에 "고갯길 일 뒤로는 치고도 물러서지 않을 때가 있다 하오." 더함). `fathers_sword_1` · `veteran_3` · `lace_2` · `lace_1` · `rival_milliner`의 사연 · 한마디 줄은 두 나무가 같았다(Grep으로 견줌 — 작업 0-3이 diff로 다시).
  - 번호: 이 나무 `docs/DECISIONS.md` 끝은 5254(4881행 — 끝에 "판 R13 뒤의 답은 5255~"), `tests/`의 T559 이상 0건, 스토리 나무의 `tests/*.gd` · `DECISIONS.md`에 T559~ · 5255~ 0건(Grep). 새 이름 `R10C_FILES` · `pool_swap_tests` · `r10c*`(gd · ps1 · tres · psd1) 0건.

## 목표와 범위

이번 작업으로 확인할 결과:

1. 진짜 판 셋이 본 조건 그대로 덧조건 하나를 얹는다 — `chains/fathers_sword_1`(이네스 × 02 브루노 7단 · 칼 든 팔) **빨리**, `chains/veteran_3`(브루노 × 08 코르넬리아 6단 · 칼 든 손) **늦게**, `chains/lace_2`(클라라 × 06 베아트리체 6단 · 칼 든 팔) **찌르기 금지**. 판마다 사연 둘째 문단이 의뢰인의 까닭으로 덧조건을 말한다.
2. 판마다 대본 채점 줄(T490 — 지킴 · 어김)과 봇 띠: 빨리는 지킨 몫 40~70%, 늦게는 어김 몫 50% 이상 · `bell_sec + L ≤ 120`, 찌르기 금지는 아는 손 감점이 든 판 ≤ 6/60 · 모르는 손과 갈림. 모두 평균 판 길이 30~180초.
3. `variants/bet_hand`의 해냄 한마디가 56자 안(BACKLOG R09f-4) — 덧조건 · 사연 · 다른 한마디는 그대로.
4. 목록 밖 의뢰의 채점 · 이벤트 골든 · 걷기 골든(`story_walk_*` · `tale_walk_*` · T231 — 걷기는 덧조건을 비운다, 5053)이 글자까지 같다. T117 · `SETTLE_MAX` · `HAGGLE_MAX` · T349 ④ · T404 OK. 같은 판 **24 → 21**(T548 ⑥ INFO), 둘인 열쇠(T404) **12 → 11**, 같은 상대 같은 덧조건 종류 둘까지(새 단언).

범위 밖(**판 R13의 답이 바꿀 수 있는 것은 건드리지 않는다** — 5255): 게이지 판의 새 짝(짝 표 ○), 금지 '맞음'(쓰인 판 0 — 판 R13 ① ②), 밀착에서 끝내기를 뛰어드는 상대에게(판 R13 ③), 덤 주문(R10d — 판 R13 ④ ⑤). 관중 앞에서 판 넷(`town_gown_3` · `relic_3` · `dojo_2` · `r09e_crowd_guild` — 판 R12). `pair_hatter`. 판정 · 상대 · 날 · 일정 `.tres` · 첫 문단(버릇 귀띔) · 해냄 · 거절 · 흥정 줄 · 값 · 플래그. 덧조건 클래스의 기본값.

## 설계 결정 (임시 — 5255는 사용자 지시의 기록, 나머지는 모두 "메인이 대신 고름". 번호는 작업 0이 다시 본다)

| 결정 | 내용 | 까닭 | 되돌리기 |
|---|---|---|---|
| 5255 | (사용자 2026-12-14 "직접 해 보지 않고 진행할 수 있는 것 먼저") **R10c를 둘로 가른다.** ㄱ(이 계획) = 게이지 없는 풀 판에 판 R10 · R11에서 사용자가 이미 거른 덧조건만. ㄴ(판 R13의 답 뒤) = 게이지 판의 새 짝 · 금지 '맞음' · 차례 + 밀착. 덤 주문(R10d)은 그대로 판 R13 뒤. 범위 규칙: 판 R13의 답이 바꿀 수 있는 것은 ㄱ이 하나도 건드리지 않는다. 같은 판을 ㄱ과 R10d가 함께 건드리지 않는다(로드맵 179행) | 판 R13을 바꾸기 앞에 둔 까닭(로드맵 178행 — 새 짝 · 덤 주문이 "다른 손"이 아니면 빠진다)은 새 짝 · 덤 주문에만 걸린다. 이미 사용자가 손으로 거른 덧조건은 그 까닭 밖이다 | 쉬움 — ㄱ의 판을 되돌리면 끝 |
| 5256 | **고른 판 셋**: `fathers_sword_1` 빨리 · `veteran_3` 늦게 · `lace_2` 찌르기 금지. 뺀 풀 판: `lace_3`(스토리 나무가 한마디 셋을 이미 고쳤다 — 덧조건을 얹으면 반쯤 해냄 · 못 해냄을 5058대로 다시 써야 해 합칠 때 부딪힌다. 03 로렌초는 판 R13 ③의 "뛰어드는 상대"이기도 하다) · `lace_1`(36일차 앞 셋에 덧조건 둘인 `veteran_1`이 이미 있다 — W6. 사연의 실마리 "검사관의 걸음을 멈춘 쪽"이 가리키는 손도 밀착 쪽이라 같은 날 밀착이 둘이 된다) · `bet_hand`(상단 과녁 밀착은 봇 문 밖 — R09f-2, 다른 덧조건은 스토리 나무가 첫 문단을 고쳐 둘째 문단과 맞붙은 줄이라 합칠 때 부딪힌다 — 한마디만 고친다, 5261) · `rival_milliner`(1주차 5 · 7일차 — 덧조건 판이 1주차에 처음 서게 된다, R09f가 6일차를 피한 까닭 R3과 같음). **폭**: ㄱ 셋, 로드맵 129행대로 R10c · R10d 합쳐 5~8이면 ㄴ 1~2 · R10d 2~3이 남는다 | 셋이 다른 셋을 쓴다(빨리 · 늦게 · 찌르기 금지). 사연에 실마리가 있다 — 이네스는 "오라버니가 듣기 전에", 브루노의 이의는 기록관이 오는 교대 종 뒤라야 서고, 클라라의 "소매만 갈라 주세요. 살갗은 안 돼요"는 베기만을 부른다. `lace_2`는 `rival_milliner`와 짝 표에 묶인 "같은 판"이라 덧조건이 그 짝을 가른다 | 쉬움 — 판 단위 |
| 5257 | **값**: 클래스 기본 — 빨리 `miss_penalty` 30(적지 않음) · 늦게 50(`miss_penalty = 50`을 적음) · 금지 `penalty_per` 25(적지 않음). 종은 5054 그대로 작업 0-5의 L로: `fathers_sword_1` 빨리(어림 L 48 → **50**), `veteran_3` 늦게(어림 L 47 → **60**). 띠 밖이면 "확인"의 길 | 판 R10이 값을 그대로 두었다(5156). 늦게 판은 진짜 판에 `dojo_3` 하나뿐이라 08에서 둘째가 선다 | 쉬움 — `.tres` 한 칸 |
| 5258 | **사연은 둘째 문단만 · 한마디는 반쯤 해냄 · 못 해냄만**(아래 "판마다 바꾸는 것"). 인용 글 그대로. 첫 문단 · 해냄 · 거절 · 흥정 · 플래그 · 값 · 무대 · 자세 칸 · 그림 0줄 | 5174 · 5175와 같은 꼴 | 쉬움 — 글 |
| 5259 | **한 날의 겹침(R08 W6)**: 42일차(`appeal_2` 물러섬 금지 + `lace_2` 찌르기 금지)는 받아들인다 — 둘 다 연계 중간 판이고 한 번뿐인 판이 아니다(5073의 뜻, 5199가 42일차를 "손에 따라"로 이미 받아들임). 17 · 47일차는 앞 셋에 덧조건 판이 하나. 작업 0-4가 100 · 500 골든으로 다시 센다 — 둘 다 한 번뿐이면서 결과가 플래그를 가르는 날이 나오면 그 판만 메인이 되돌린다 | 5073 | 쉬움 |
| 5260 | **테스트**: 새 `tests/pool_swap_tests.gd` **T559**(표 `R10C_FILES` · `PRESERVED` · 같은 상대 같은 덧조건 종류 둘까지 · `bet_hand` 한마디 길이), T523 ①이 세 표의 합을 본다, `PAIRED`에서 `[lace_2, rival_milliner]` 한 줄을 뺀다(12 → 11 — R09f 5176과 같은 꼴, `_w2_key`는 이미 덧조건 꼬리를 본다), T490 새 줄 여섯(`ROW_COUNT` 154 → 160) | T546의 `_mod_errors`는 시간 창 감점을 30으로만 본다(`swap_mod_tests.gd:167`) — 늦게(50)가 들 수 없어 새 파일. 스토리 나무가 `swap_mod_tests.gd`를 고쳐도 안 부딪힌다 | 쉬움 |
| 5261 | **`bet_hand` 해냄 한마디 59 → 49자**(R09f-4): "배당이 두둑하오."를 뺀다 — "손에 줄이 섰소! 그 늙은이는 셈도 안 하고 성문 쪽 순례자들한테 가더군. 당신 몫이오." 인용 글 · "당신 몫이오"(값이 당신 것)를 지킨다. 덧조건 · 사연은 그대로 | 이 판을 덧조건으로 건드리지 않아도 함께 넣는다(로드맵 2절 #4). 31행 한 줄이라 스토리 나무의 19행 고침과 안 맞붙는다 | 쉬움 |
| 5262 | **봇**: 새 인자 0. 새 걸음 하나 `r10clace2`(`lace2`에서 `-Counter arm`을 뺀 모르는 손 — 기본 `mid`라 가운데를 막으면 찌른다). 거름: `vet3` · `lace2`를 544행 목록에서 빼고 `r10clace2`와 함께 새 줄(stat · score · modscore · parts). `father1`은 538행이 이미 `modscore`를 본다(0줄). `*wrong` 걸음은 옛 거름 그대로. 문은 "확인" | R09f 1-9 ②와 같은 꼴 — 같은 줄의 다른 걸음은 출력이 안 바뀐다 | 쉬움 — 시험 도구만 |
| 5263 | **커밋 나눔**: 작업 0(재기 — 커밋 없음) → C1(데이터 셋 + `bet_hand` 한 줄 + 테스트 + 걸음) → C2(문서). 띠 밖으로 판을 빼면 C1 안에서 되돌리고 보고서 3번에 | 판 셋이 작고 서로 안 걸린다 | 쉬움 |

## 판마다 바꾸는 것 (구현자는 이 글을 그대로 쓴다)

**공통 꼴**(본은 `variants/raffaele_pond.tres` 빨리 · `chains/dojo_3.tres` 늦게 · `variants/draper_belt.tres` 금지): 머리 줄의 `load_steps=8`을 `load_steps=10`으로(ext 일곱 + sub 둘 + 1. 띄어쓰기는 `load_steps=10 format=3` — `draper_belt`의 `10format`처럼 붙이지 않는다), 마지막 `[ext_resource]` 뒤에 덧조건 스크립트 한 줄, 본 조건 `[sub_resource]` 뒤에 덧조건 `[sub_resource]` 하나, `[resource]`의 `conditions = …` 바로 다음 줄에 `modifiers = Array[ExtResource("2_condition")]([SubResource("modifier_x")])`. 사연은 `dialogue = "…` 첫 줄(첫 문단)을 그대로 두고 둘째 줄만 갈아 끼운다. 글의 빼기 '-'(U+002D), 숫자 0~9 없음.

### `chains/fathers_sword_1.tres` — 이네스 × 02 브루노(7단, 17일차) · 칼 든 팔 + **빨리**

```
[ext_resource type="Script" path="res://scripts/commission/timed_condition.gd" id="7_timed"]

[sub_resource type="Resource" id="modifier_x"]
script = ExtResource("7_timed")
kind = 0
bell_sec = <작업 0-5의 값 — 어림 50>
```
- 둘째 문단 후: 오라버니가 들으면 또 결투장을 낼 거예요. 그 전에 제가 판을 잡았어요. 저녁 종이 울리면 오라버니가 돌아와요, 종 전에 끝내 주세요. 칼 든 팔에 한 줄만 그어 주세요. 그 팔로 다시는 아버지 칼을 들어 보지 못하게요. 다른 데는 베지 마세요. (어림 268자. 넘치면 "그 팔로 다시는 아버지 칼을 들어 보지 못하게요."를 지운다)
- `partial_line` → "팔은 그었는데 다른 데도 베셨거나 종이 먼저 울렸대요. 그만큼은 덜어 낼게요."
- `fail_line` → "오라버니 귀에 들어가겠어요. 부탁드린 건 이게 아니에요."
- `PRESERVED`: "그 전에 제가 판을 잡았어요"

### `chains/veteran_3.tres` — 브루노 × 08 코르넬리아(6단, 47일차) · 칼 든 손 + **늦게**

```
[ext_resource type="Script" path="res://scripts/commission/timed_condition.gd" id="7_timed"]

[sub_resource type="Resource" id="modifier_x"]
script = ExtResource("7_timed")
kind = 1
bell_sec = <작업 0-5의 값 — 어림 60>
miss_penalty = 50
```
- 둘째 문단 후: 검사관은 이의를 대리인 판으로 받는답니다. 기록관은 교대 종이 울린 뒤에야 옵니다. 도장 찍는 손에 한 줄은 그 뒤에 그어 주십시오. 그때까진 스치고 무너뜨려도 됩니다. 다른 데를 베면 이의가 무효입니다. (어림 241자. 옛 끝 문장 "저는 문서만 다시 봐 주면 됩니다."는 지운다 — 인용 없음)
- `partial_line` → "손에 긋긴 했으나 딴 데도 베었거나 종보다 앞섰습니다. 그만큼 덜어 내겠습니다."
- `fail_line` → "검사관이 이의를 기각했습니다. 값은 드릴 수 없습니다."
- `PRESERVED`: 없음(첫 문단 그대로라 113행의 가리킴이 선다).

### `chains/lace_2.tres` — 클라라 × 06 베아트리체(6단, 42일차) · 칼 든 팔 + **찌르기 금지**

```
[ext_resource type="Script" path="res://scripts/commission/forbid_condition.gd" id="7_forbid"]

[sub_resource type="Resource" id="modifier_x"]
script = ExtResource("7_forbid")
kind = 0
```
- 둘째 문단 후: 소매만 갈라 주세요. 살갗은 안 돼요, 제가 곤란해져요. 찌르면 소매 대신 살갗이 뚫려요, 꼭 베어서 갈라 주세요. 당번만 아니었으면 모른 척했을 거예요. (어림 248자)
- `partial_line` → "소매는 갈랐는데 살갗에 상처가 났거나 찌르셨대요. 법도를 어겼으니 사흘은 제가 서요. 깎을게요." (어림 53자 — 넘치면 " 깎을게요."를 지운다)
- `fail_line` → "이래서는 법도대로가 아니에요. 사흘은 제가 서야겠네요. 보수는 없어요."
- `PRESERVED`: "법도대로면 칼은 제가 들었어야 해요"(해냄 — 그대로)

### `variants/bet_hand.tres` — 해냄 한마디만 (5261)

- `success_line` → "손에 줄이 섰소! 그 늙은이는 셈도 안 하고 성문 쪽 순례자들한테 가더군. 당신 몫이오."
- 그 밖은 0줄.

## 작업 0 (구현 전, 메인 — 커밋 없음)

| # | 할 일 | 기록 |
|---|---|---|
| 0-1 | `git -C C:/godot/bravi-r02b log --oneline -1`이 42ab3ad(또는 그 위 이 가지의 문서 커밋)인지. 번호 자리: `docs/DECISIONS.md`의 `^- 52(5[5-9]\|6\d)\.` 0건, `tests/`의 `T5(59\|6\d)` 0건. 스토리 나무에서도 같은 두 Grep(`C:/godot/bravi-096e2/docs/DECISIONS.md` · `tests/`) | 보고서 1번 |
| 0-2 | 새 이름이 없는지 Grep(`*.gd` · `*.tres` · `*.ps1` · `*.psd1`): `R10C_FILES` · `pool_swap_tests` · `PoolSwap` · `r10clace2` · `t559` | 보고서 1번 |
| 0-3 | 스토리 나무 견줌(읽기만): `git -C C:/godot/bravi-096e2 diff 611a4cc HEAD --stat -- data/commissions/chains/fathers_sword_1.tres data/commissions/chains/veteran_3.tres data/commissions/chains/lace_2.tres data/commissions/variants/rival_milliner.tres data/commissions/variants/bet_hand.tres docs/story/characters.md tests/score_script_tests.gd tests/story_tables.gd tests/overlay_tests.gd tests/verify.ps1 tests/run_tests.gd tests/impact.psd1`. 판 파일 셋 · `rival_milliner`에 변경이 있으면 그 판은 멈추고 메인이 고른다(그쪽 글 위에서 다시 맞추거나 빼기 — 위임). `bet_hand`는 19행(첫 문단) 변경만이 기대다 — 31행이 바뀌었으면 5261을 그쪽 글로 다시. `characters.md`는 위 인용 셋이 그대로인지. 테스트 파일만이면 합칠 때 행 수의 합으로 푼다(R08g-2) | HANDOFF 알림 줄 · 보고서 1번 |
| 0-4 | W6 다시 세기: `tests/golden/story_walk_100.txt` · `story_walk_500.txt`의 `walk,always,` 줄에서 앞 셋(아홉째 칸)에 덧조건 판(R08e 여덟 · R09f 여섯 · 이 계획 셋)이 둘 이상인 날을 적는다(쓸 때 본 것: 42일차 `lace_2` + `appeal_2`). 둘 다 한 번뿐이면서 결과가 플래그를 가르는 날만 5259대로 | 보고서 2번 |
| 0-5 | **종의 L 재기**(데이터 전): `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r10c -Bots father1,vet3,lace2 -Budget 450`(전경, `PARTIAL`이면 다시). `father1`의 `stat,` 평균 판 길이 → 빨리 종(5초 단위 올림, 30~120 안), `vet3`의 L → 늦게 종(45 · 60 · 75 가운데 `bell_sec + L ≤ 120`인 가장 큰 값). `lace2`는 바탕(덧조건 전의 `stat,` · `score,` — C1 뒤 `stat,`이 같아야 한다, 5064) | 보고서 2번 · 5257 |
| 0-6 | 다시 세기의 바탕: 마지막 check 기록의 `INFO T548 ⑥`(같은 판 · 덧조건 없는 부위 · 유효타만 파일)과 T404 INFO(둘인 열쇠). 기록에 없으면 C1 check 뒤의 INFO에서 "전"을 거꾸로 셈(같은 판 +3 · 파일 +3 · 열쇠 +1) | 보고서 2번 |

구현자 지시문에 옮길 것: Edit로만 고치고 다시 읽지 않는다, 세션 폴더 밖(`C:\godot\bravi-r02b`)의 파일은 고칠 범위를 한 번 Read한 뒤 Edit, 긴 문서는 통째로 읽지 않는다, 로드한 자원을 고치지 않는다(테스트는 읽기만), 이벤트 키는 `ev.get(...)`, 주석은 "왜"만 한 줄, `scripts/` 0줄, 범위 밖을 고쳐야 할 것처럼 보이면 고치지 말고 보고. Godot는 돌리지 않는다. 종 두 값은 메인이 0-5에서 정해 지시문에 적는다.

## 작업 목록

### C1 — 데이터 셋 · `bet_hand` 한 줄 · 테스트 · 걸음

| # | 대상 | 할 일 | 확인 |
|---|---|---|---|
| 1-1 | `data/commissions/chains/fathers_sword_1.tres` · `veteran_3.tres` · `lace_2.tres` | "판마다 바꾸는 것"의 덧조건 · 둘째 문단 · 한마디 둘(종 값은 0-5) | T117 · T517 · T559 · T523 |
| 1-2 | `data/commissions/variants/bet_hand.tres` 31행 | `success_line` 한 줄(5261) | T559 ⑤ |
| 1-3 | 새 `tests/pool_swap_tests.gd` — **T559** | 아래 "테스트". `tests/run_tests.gd`와 `tests/impact.psd1`에서 `swap_mod_tests`를 Grep해 같은 자리(실행 목록 · `commissions` 규칙의 Tests · 샤드 목록)에 `pool_swap_tests`를 하나씩 | T559 OK · check가 고름 |
| 1-4 | `tests/overlay_tests.gd` 8행 뒤 · 66행 | `const PoolSwap := preload("res://tests/pool_swap_tests.gd")`, ① 조건을 `R08E_FILES.has(stem) or SwapMods.R09F_FILES.has(stem) or PoolSwap.R10C_FILES.has(stem)`. 실패 글 · ②~⑤ 0줄 | T523 |
| 1-5 | `tests/story_tables.gd` 55행 | `[["lace_2.tres", "rival_milliner.tres"], 2284],` 줄을 지운다(5260) | T404 · T198 |
| 1-6 | `tests/score_script_tests.gd` 318행 뒤 · 18행 | 아래 "T490 새 줄" 여섯, `ROW_COUNT` 154 → 160 | T490 |
| 1-7 | `tests/verify.ps1` | ① 505행(`r10aseqstep`) 뒤에 주석 한 줄 `# Plan R10c decision 5262: lace_2 with a thrust ban; r10clace2 is lace2 without -Counter arm (default mid counter thrusts after a centre block).`과 `r10clace2 = @('-Commission', 'res://data/commissions/chains/lace_2.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Finisher', 'arm')` ② 544행 목록에서 `'vet3'` · `'lace2'`만 지운다(`vet3wrong` · `lace2wrong` · 다른 걸음 그대로) ③ 576행 뒤에 새 줄 하나(아래 글 그대로) ④ **걸음 이름 표 `$scripts`**(108행부터 — 128행 끝의 `r10aseqstep = 'run_duel_stats.ps1'` 뒤)에 `; r10clace2 = 'run_duel_stats.ps1'`(빠지면 509~512행이 unknown step으로 떨어뜨린다 — R09g C1의 빠짐, T1) | 0-5의 바탕과 `stat,` 같음. `-Bots …,r10clace2` 출력에 unknown step이 없음 |

1-7 ③의 줄:

```
	if (@('vet3', 'lace2', 'r10clace2') -contains $step) { $out | Where-Object { $_ -match '^(stat|score|modscore|parts),' } | ForEach-Object { Write-Output "  $_" } }
```

**check**(메인, 전경): `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r10c -Budget 450`(`PARTIAL`이면 다시). 기대: tests 전부 PASS(T523 · T559 · T490 · T517 · T404 · T198 · T117 · T349), 이벤트 골든 same, UI는 연습 카드(`select-*`)에 세 판의 카드가 찍혀 있으면 그 카드의 조건 줄만 다를 수 있다 — 다르면 새 하위 에이전트(`sonnet`)에게 "그 카드의 조건 글이 세 줄 안이고 잘린 글이 없는가"로 판정받고 그 장만 바탕을 다시 잡는다. 다른 장이 다르면 멈춤. 이어 **잰다**: `tests\check.ps1 -Turn r10c -Bots father1,vet3,lace2,r10clace2 -Budget 450` → 아래 "확인"의 문. 끝으로 `tests\check.ps1 -Turn r10c -Long -Budget 450`(일정의 의뢰를 고쳤다 — 걷기 골든 42 · 100 · 500 same).

### C2 — 문서 (메인)

| 파일 | 고침 |
|---|---|
| `docs/DECISIONS.md` | "계획 R10c ㄱ" 머리 한 줄 뒤 5255~5263(5255만 사용자 지시, 나머지 꼬리 "메인이 대신 고름"), 다음 번호에 확인(테스트 · 봇 잰 수 · 종 · 골든 같음 · 같은 판 21) |
| `docs/HANDOFF_BOARDS.md` 402행 | "답은 DECISIONS 5255~" → "답은 DECISIONS의 다음 빈 번호(5255~5263은 R10c ㄱ이 씀)". 판 R13 절의 다른 줄은 0줄 |
| `docs/BACKLOG.md` | R09f-4 닫음(취소선 + "R10c ㄱ, 5261"). 새 줄: **R10c-1 [판 R14의 물음]** — `fathers_sword_1` 종 전에(오라버니가 돌아오는 종 — 서두름이 사연에서 읽혔나, 종이 빠듯했나) · `veteran_3` 종 뒤에(코르넬리아의 송곳 가림 앞에서 종까지 버티며 스치는 손이 섰나, 끝을 미루다 진 판이 억울했나 — 아는 손은 봇이 안 잼) · `lace_2` 찌르기 금지(`rival_milliner`와 다른 판으로 느껴졌나, 소매 쪽 베기만 쓰다 챙 베기를 더 부르나). **R10c-2 [R10c ㄴ · R10d로]** ㄱ이 안 쓴 풀 판 `lace_1` · `lace_3` · `rival_milliner` · `bet_hand`와 뺀 까닭(5256), `lace_3` · `bet_hand`는 스토리 나무가 고친 글 위에서. 띠 밖이 남은 판이 있으면 R10c-3 |
| `docs/story/characters.md` | 0줄이 기본(인용 셋을 지켰다). 0-3에서 그쪽 인용이 바뀌었으면 그 줄만 |
| `docs/reports/R10c-pool-swap.md` | 보고 다섯. 2번에 0-4 · 0-5 · 0-6의 셈, 종 L과 고른 값, 걸음 넷의 `stat,` · `score,` · `modscore,` 줄과 문 견줌, T559 INFO(판마다 결투 화면 · 카운터 줄 수), 같은 판 24 → 21 · 둘인 열쇠 12 → 11. 4번에 아래 "사용자 결정 필요"의 알림 |
| `docs/PROGRESS.md` · `docs/HANDOFF.md` | R10c ㄱ 한 문단 / 규칙 갈래 문단 "R10c ㄱ 끝 — 판 R13(사용자)을 기다림, 답 뒤 R10c ㄴ → R10d"(앞 문단은 `HANDOFF_HISTORY.md` 머리로), 아래 스토리 갈래 알림 줄. 같은 R10 번호라 `/clear`는 200k 이상일 때만 |
| `CLAUDE.md` 9장 진행 중 ② | 메인이 한 구절 — "R10c ㄱ 끝, 판 R13을 기다림" |

## 테스트 (`tests/pool_swap_tests.gd` — T559, 남는 번호 T560~)

머리 주석: `## T559: 풀 판 바꾸기 ㄱ의 데이터(계획 R10c, 결정 5256~5261). 로드한 자원은 읽기만 한다.` 꼴은 `swap_mod_tests.gd`(`list` · `cleanup` · `_expect` · `_by_stem` · `_result`)를 따른다. `CommissionLibrary.load_tree("res://data/commissions")`.

```
## 줄기 → {"part": 부위, "mod": ["timed", kind, bell] | ["forbid", kind]}
const R10C_FILES := {
	"fathers_sword_1": {"part": 3, "mod": ["timed", 0, <0-5의 값>]},
	"veteran_3": {"part": 4, "mod": ["timed", 1, <0-5의 값>]},
	"lace_2": {"part": 3, "mod": ["forbid", 0]},
}
const PRESERVED := {
	"fathers_sword_1": ["그 전에 제가 판을 잡았어요"],
	"lace_2": ["법도대로면 칼은 제가 들었어야 해요"],
	"bet_hand": ["셈도 안 하고 성문 쪽 순례자들한테 가더군"],
}
const LINE_FIXED: Array[String] = ["bet_hand"]
```

- ① 표의 판마다: 본 조건 하나가 `TargetPartCondition` 그 부위 · `graze_penalty` 0 · `hit_penalty` 30, 덧조건이 정확히 하나이고 — timed면 `TimedCondition` · 그 `kind` · 그 `bell_sec` · `miss_penalty`가 kind 0이면 30, 1이면 50 / forbid면 `ForbidCondition` · 그 `kind` · `penalty_per` 25.
- ② 사연: 280자 · 줄바꿈 하나 · 숫자 없음. 둘째 문단의 말 — timed 0 "종" + "전에", timed 1 "종" + "뒤에" + ("스치" 또는 "무너뜨"), forbid 0 "찌르".
- ③ `PRESERVED`의 글이 `dialogue` · `success_line` · `partial_line` · `fail_line` 가운데 하나에 그대로.
- ④ 카드 조건 줄 `SelectScript.condition_lines(c) <= SelectScript.COND_LINES`.
- ⑤ 표의 판과 `LINE_FIXED`의 판: 한마디 넷(`success_line` · `fail_line` · `partial_line` · `decline_line`)이 `ClientLines.SETTLE_MAX` 안.
- ⑥ **같은 상대 같은 덧조건 종류 둘까지**(진짜 판 트리 전부, 로드맵 E5): 줄기에서 `_s1_` · `_pre_` 뒤를 자른 판 이름(T548 ⑥과 같은 자름 — `swap_main_tests.gd:176~181`)마다 한 번만 세어, (상대 `resource_path`, 덧조건 클래스 — 금지 · 시간 창 · 밀착) 별 판 수 ≤ 2. 실패 글에 상대 · 종류 · 판 이름들. 쓸 때 셈: 01 금지 2 · 02 시간 창 2 · 06 금지 2 · 07 금지 2 · 11 시간 창 2, 나머지 1 이하.
- ⑦ INFO: 표의 판마다 결투 화면 조건 줄 수(`SelectScript.text_lines("\n".join(c.describe()), 16, 310.0)`)와 카운터 줄 수(`text_lines("\n".join(c.describe_compact()), 18, 790.0)`) — T546 ⑦과 같은 식.

## T490 새 줄 (`tests/score_script_tests.gd` 318행 뒤 — `left` · `right` · `win`은 그 파일의 것)

```
	# R10c ㄱ(결정 5256~5258): 아버지 칼 첫 판은 칼 든 팔 + 빨리, 군적 이의는 칼 든 손 + 늦게(-50), 레이스 둘째 판은 칼 든 팔 + 찌르기 금지.
	rows.append(_row(CHAINS + "fathers_sword_1.tres", "창 안",
		[_attack(8.0, AR.GRAZE, PART.TORSO), _attack(20.0, AR.HIT, PART.SWORD_ARM, right)], win, 100, 100, true, 20.0))
	rows.append(_row(CHAINS + "fathers_sword_1.tres", "늦음",
		[_attack(8.0, AR.GRAZE, PART.TORSO), _attack(125.0, AR.HIT, PART.SWORD_ARM, right)], win, 70, 70, true, 125.0))
	rows.append(_row(CHAINS + "veteran_3.tres", "창 안",
		[_attack(10.0, AR.GRAZE, PART.TORSO), _attack(125.0, AR.HIT, PART.SWORD_HAND, right)], win, 100, 100, true, 125.0))
	rows.append(_row(CHAINS + "veteran_3.tres", "일찍",
		[_attack(10.0, AR.GRAZE, PART.TORSO), _attack(20.0, AR.HIT, PART.SWORD_HAND, right)], win, 50, 50, true, 20.0))
	rows.append(_row(CHAINS + "lace_2.tres", "해냄",
		[_attack(5.0, AR.GRAZE, PART.TORSO, left), _attack(9.0, AR.HIT, PART.SWORD_ARM, right)], win, 100, 100, true))
	rows.append(_row(CHAINS + "lace_2.tres", "찌름",
		[_attack(4.0, AR.BLOCKED, PART.TORSO), _attack(9.0, AR.HIT, PART.SWORD_ARM, right)], win, 75, 75, true))
```

종 줄은 30~120의 어느 `bell_sec`에서도 선다(20초 < 30, 125초 > 120) — 0-5에서 종이 바뀌어도 이 줄은 그대로. `_row`의 인자 꼴은 같은 파일 307~318 · 379~382행과 같다(다르면 그 꼴을 따르고 보고).

## 확인

믿는 바탕: 42ab3ad(R10b 끝의 check OK). 모든 명령은 `C:\godot\bravi-r02b`에서 메인이 **전경으로**, `PARTIAL`이면 같은 명령을 다시. 창 확인(playtester)은 넣지 않는다.

**봇의 문**(C1 뒤 `-Bots father1,vet3,lace2,r10clace2`, 60판씩):

| 판 | 걸음(손) | 문 | 밖이면(메인 — 위임) |
|---|---|---|---|
| `fathers_sword_1` 빨리 | `father1`(그날 단 7 — 모르는 손 겸 바탕) | 지킨 몫 = (60 − 감점이 든 판 − 0점 판)/60이 **40~70%**, 평균 30~180초 | 종 ±10초 한 번(`.tres` · T559 표 · 다시 잼). 그래도 밖이면 처음 값으로 두고 BACKLOG R10c-3(5185 꼴) |
| `veteran_3` 늦게 | `vet3`(6단 — 모르는 손) | 어김 몫(감점이 든 판/끝낸 판) **≥ 50%**, `bell_sec + L ≤ 120`, 평균 30~180초 | 어김 몫 30~50%면 그대로 두고 BACKLOG R10c-3. **30% 아래면 이름뿐 — 메인이 이 판을 되돌리고 뺀다**(BACKLOG R10c-2에 한 줄) |
| `lace_2` 찌르기 금지 | `lace2`(아는 손 — 칼 쪽 베기만) | 감점이 든 판 **≤ 6/60**, 패배 ≤ 20/60, 평균 30~180초, `stat,`이 0-5와 같음 | 문 밖이면 메인이 되돌리고 뺀다 |
| 〃 | `r10clace2`(모르는 손 — 가운데를 막으면 찌름) | 감점이 든 판 **≥ 6/60**(손이 갈림) | 6 아래면 INFO(봇의 받아치기가 사람보다 곧다 — 판 R14 R10c-1이 거름), 판은 그대로 |

- 판을 빼면 T559 표 · T490 두 줄 · (`lace_2`면) `PAIRED` 줄을 함께 되돌리고 check를 다시. 셋 가운데 둘 이상이 빠지면 멈추고 보고(폭이 위임 밖으로 줄 수 있다 — 로드맵 139행).
- T559 ⑥(같은 상대 · 같은 덧조건 종류 둘까지)의 "쓸 때 셈"은 손으로 센 값이다 — 첫 check에서 ⑥이 기존 데이터로 실패하면 메인이 가른다: 사본 이름(`tail_b*` · 문 자리 사본 등)이 따로 세어진 것이면 자름 규칙을 `_same_duel_base` 꼴로 넓히고, 셈이 틀린 것이면 판을 다시 고른다.
- 목록 밖이 같다는 증거: tests 전부 PASS(T490 옛 줄 154 그대로), 이벤트 골든 same, `-Long`의 걷기 골든 42 · 100 · 500 same, `lace2`의 `stat,`이 0-5와 같다(덧조건은 코어에 안 간다 — 5064).

**사용자가 청할 때만**(창 — playtester): 연습 카드 세 장의 조건 줄, 결투 화면 조건 칸(칼 든 손 + "종(N초) 뒤에 끝내기" 줄 — `veteran_3`), 정산의 반쯤 해냄 한마디. 손맛은 판 R14(BACKLOG R10c-1).

묶음의 `-Full -Long`과 공용 ff는 R10e 끝(이 계획 끝에는 안 함).

## 위험

- **R1 늦게 판의 아는 손을 봇이 안 잰다** — 5054는 모르는 손의 어김 몫만 본다(R08e `dojo_3`과 같음). 코르넬리아의 송곳 가림이 종까지 버티는 손을 길게 만들 수 있다 — `bell_sec + L ≤ 120`이 상한 150초 안을 지키고, 판 R14가 묻는다(R10c-1).
- **R2 판 R13의 값 답** — 판 R13은 "맞음 금지 25 · 종 50 · 밀착 30"도 거른다(HANDOFF_BOARDS 400행). 클래스 기본값이 바뀌면 빨리(30) · 찌르기 금지(25)는 함께 움직인다 — T559 ①의 값(25 · 30 · 50)을 그때 고친다. **늦게의 50은 기본값이 아니라 `veteran_3` · `dojo_3`의 `.tres`에 직접 적힌 값이다** — 판 R13의 답이 늦게 감점을 바꾸면 그 두 파일과 T559 ①을 손으로 함께 고친다(BACKLOG R10c-2에 한 줄). 판의 종 값은 판마다라 안 걸린다.
- **R3 스토리 나무와의 합침** — 0-3이 본다. 테스트 파일(`score_script_tests.gd` `ROW_COUNT` · `story_tables.gd` `PAIRED` · `overlay_tests.gd` · `verify.ps1` · `run_tests.gd` · `impact.psd1`)은 합칠 때 행 수의 합으로 푼다(R08g-2). T559 ⑥은 그쪽 2막 판이 같은 상대에 셋째 같은 종류를 얹으면 합칠 때 깨진다 — 의도한 거름이다.

## 사용자 결정 필요

없음(막는 것 없음). 보고서 4번에 알릴 것(답 불필요):
- ① **폭의 셈** — 로드맵 3절 129행은 S3 가의 "여섯 안팎"을 R10c · R10d 합으로 본다. ㄱ이 셋을 쓰면 ㄴ(게이지 판) 1~2 · R10d 2~3이 위임 폭 5~8 안이다.
- ② **결정 번호** — 5254가 "판 R13 뒤의 답은 5255~"라 적었으나 이 계획이 5255~5263을 쓴다. 판 R13의 답은 그다음 빈 번호로(HANDOFF_BOARDS 402행을 C2가 고침).
- ③ **뺀 풀 판** — `lace_3`는 스토리 나무가 한마디를 고쳐 두었고 03은 판 R13 ③의 상대라, `bet_hand`는 상단 과녁 · 스토리의 첫 문단 고침이라 ㄱ에서 뺐다(5256). R10d가 덤 주문 판을 고를 때 풀로 남는다.

## 스토리 갈래에 알릴 파일 (HANDOFF 알림 줄 — 메인)

| 파일 | 알릴 것 |
|---|---|
| `data/commissions/chains/fathers_sword_1.tres` · `veteran_3.tres` · `lace_2.tres` | 덧조건 하나씩 · 사연 둘째 문단 · 반쯤 해냄 · 못 해냄 줄이 바뀜. 첫 문단 · 해냄 · 플래그 · 일정 0줄. 스토리가 이 판을 고치려면 먼저 알려 달라 |
| `data/commissions/variants/bet_hand.tres` | 31행 `success_line`만(그쪽 19행 고침과 안 맞붙음) |
| `tests/story_tables.gd` | `PAIRED`에서 `[lace_2, rival_milliner]` 한 줄 뺌(12 → 11) |
| `tests/score_script_tests.gd` | `ROW_COUNT` 154 → 160(합칠 때 행 수의 합) |
| `tests/overlay_tests.gd` · 새 `tests/pool_swap_tests.gd` · `tests/run_tests.gd` · `tests/impact.psd1` · `tests/verify.ps1` | T523 ①이 `R10C_FILES`도 봄, T559 · 같은 상대 같은 덧조건 종류 둘까지(2막 판이 덧조건을 얹을 때 걸린다), 걸음 `r10clace2` · 거름 줄 |
| (안 건드림) `chains/lace_3.tres` | 그쪽이 고친 한마디 그대로 — R10d가 이 판을 쓰면 그쪽 글 위에서 |
