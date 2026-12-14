# 계획 R09f — 바꾸기 ㄱ: 기존 의뢰에 덧조건만 얹음 (판 일곱 — 밀착에서 끝내기 둘 · 덧조건 둘 하나 · 버릇 피하기 하나 · 시간 창 하나 · 금지 둘)

- 계획 번호: R09f (로드맵 `docs/plans/R09-second-bundle-roadmap.md` v2의 R09f 줄, R09e2 뒤 · R09g 앞)
- 버전: **v2** (2026-12-12)
- v1 → v2 고침: 1회차 검토 차단 넷(D1 `dance_beat` 받아넘김 귀띔 · D2 U1의 "라" · T1 `--close-at`의 자리 · T2 거름 식)과 tech 권고 다섯을 반영 — 끝의 "검토 대응". 판 일곱 · 길 ⓑ · 커밋 차례는 그대로.
- 개발 단계: CLAUDE.md 9장 단계 밖 갈래(규칙 갈래 R — 진행 중 ②). 어느 단계로도 넘어가지 않는다.
- 작업 나무: `C:/godot/bravi-r02b`, 가지 `R09e-flourish`(머리 e7e0200). 메인이 여기서 `R09f-swap-mods`를 내도 된다. 아래 경로는 모두 이 폴더 기준. `C:/godot/bravi`는 읽지도 고치지도 않는다.
- 검토: 조건 · 일정 판 · 봇 띠가 걸린다 — design · tech 둘 다.

## 근거

- **로드맵** 4절(65~87행): 고른 기준(덧조건 없는 부위 · 유효타만 → 사연 실마리 → 한 번뿐인 판 먼저 → B는 05 · 07만 → 같은 상대 같은 종류 둘까지), 추천 표의 R09f 몫 여섯(`raffaele_pond` 시간 창 · `draper_belt` 찌르기 금지 · `pair_hatter` B · `bet_hand` A · `chains/dyers_1` A · `chains/appeal_2` 물러섬 금지), "둘째 B 판은 R09f 작업 0이 05 · 07의 판에서 찾는다", 위임 폭(예비와 맞바꿈 · R09f + R09g 합쳐 8~12 · 한 종류를 통째로 빼서 8 아래로 가면 사용자). 작업 목록 161행(D8 그대로, T117 · `SETTLE_MAX` · `HAGGLE_MAX` · T349 ④ · T404, 한 번뿐인 판 부위 · 유효타만 0, 같은 날 둘(W6)). 5절 118행 — 걷기 골든이 안 움직이는 것이 기본 통과 조건(걷기는 덧조건을 비운다 — 5053).
- **판 R10의 답**(결정 5156~5160): 진짜 판에 새 조건 넷 모두. **굴리엘모 꼴 버릇 피하기는 밀착에서 끝내기와 묶어서만**(5160 — `pair_hatter`는 A + B). 값 그대로: A 감점 30 · B 25 · 사연 말 규칙 5139(A 판 둘째 문단 "코앞", B 판 "부르지", 숫자 없음).
- **A의 가르치는 손은 "붙음"이다**(R09d 보고서 23~38행 · BACKLOG R09d-1): 봇의 머묾(`-Route close`, 판 내내 밀착)은 패배 49~52/60이라 위험 R1에 걸렸고, 사용자 답으로 "무너뜨린 뒤 한 걸음 붙어 끝내기"(붙음)가 됐다. 손셈(T535 ⑨, 반응 몫 0.25초 × 문 둘): 붙음 **상단 -0.02초(안 섬)** · 중하단 0.14~0.28초. 곧 **모자 · 칼 든 손(상단 마무리) 판의 A는 붙음으로 안 선다** — 무너지기 전에 이미 밀착에 있어야 한다(늦게 붙기 — 아래 D4). T537 ④(`close_avoid_tests.gd:238~239`)는 A 판 둘째 문단에 "코앞" · "무너뜨린 뒤"를, 281행은 B 판에 "부르지"를 본다.
- **덧조건은 한 판에 하나뿐인 까닭**(R09d 위험 R6 · R9d-1 표 아래): 연습 카드 조건 칸 `COND_LINES` 3 · 폭 540 · 글꼴 18(`commission_select.gd:44~47`, 751~758행이 `"\n".join(commission.describe())`, 814행 `condition_lines`). 부위 · 첫 피 글이 카드에서 두 줄이라 덧조건 둘이면 넷째 줄. 결투 화면 조건 칸은 `Rect2(20, 50, 310, 74)` 16pt(`duel_hud.gd:556`, 615행이 같은 join), 위 왼쪽 패널 `Rect2(10, 6, 330, 150)`(536행 — 바닥 y 156), 게이지 y 128(561행 — 첫 피 · 부위는 게이지 없음). R08e playtester: 부위 + 덧조건 하나가 HUD 4줄 · y 132쯤(보고서 R08e 45~50행) — 줄 높이 약 20.5. 카운터 말풍선 `BUBBLE_RECT` 폭 830(`counter.gd:71`, 248행이 같은 join). 결과 칸은 `explain`을 줄마다(`result_panel.gd:70`, 높이 290 · 20pt — 다섯 줄은 든다).
- **덧조건 글**: A "밀착에서 끝내기 · 밖이면 -30"(`close_finish_condition.gd:10`), B "버릇 피하기 · 한 번에 -25"(`forbid_condition.gd:29`). `Commission.describe`(`commission.gd:58~66`)는 본 조건 뒤에 덧조건을 한 줄씩. `evaluate`는 감점 합(70~84행) — 둘을 얹어도 셈은 그대로.
- **지금 나무에서 확인한 것**(이 계획을 쓸 때 읽음)
  - 덧조건이 있는 진짜 판 여덟(R08e — `R08E_FILES`, `overlay_tests.gd:13~22`), 모두 하나씩. T523 ①(64~67행)은 덧조건이 있는 판 집합 == 그 표, ②는 본 조건 부위 · 덧조건 하나를 단언.
  - 일정(`tests/golden/story_walk_100.txt` always 줄 — 판/상대/단): `pair_hatter` 6일차(07 1단) · `dance_beat` 12(05 5단, 같은 날 `boar_drive` R08e) · `dyers_1` 23(03 6단) · `appeal_2` 42(12 2단, 같은 날 `lace_2`) · `raffaele_pond` 44(01 8단, 한 번뿐) · `bet_hand` 82 · 89 · 96(14 5단) · `draper_belt` 87(01 8단, 한 번뿐). 한 번뿐인 판은 `chain_tests.gd:22~23` `GATED_ONE_OFFS`.
  - **짝 표**: `tests/story_tables.gd:53~59` `PAIRED` 14줄에 `[pair_hatter, wedding_3]`(2439) · `[dance_beat, physician_3]`(2514)가 있다. T404(`chain_tests.gd:592~595`)는 `_combo_key`(455~476 — 덧조건을 스크립트 + `kind`로 이미 가름)로 센 "둘인 열쇠" == `PAIRED.size()`. 덧조건을 얹으면 두 쌍이 갈라져 둘인 열쇠가 2 준다 → 두 줄을 빼야 한다. 그런데 T198 ②(`stage6_tests.gd:208~239` `_w2_key`)는 **덧조건을 안 보고** `PAIRED`로 같은 열쇠를 봐준다 — `wedding_3` · `physician_3`은 `WEEK1` 밖(새 의뢰)이라 줄을 빼면 T198 ②가 깨진다. `chapter_tests.gd:575` · `sequel_tests.gd:218`의 `_combo_key`는 이미 덧조건을 본다.
  - **옛 대본 줄**(`tests/score_script_tests.gd`, `ROW_COUNT` 119 · `KIND_COUNT` 12 · 이름 "마흔일곱"): `bet_hand` 135~138행 · `draper_belt` 188~191행은 교전 · 가운데(찌르기) `_attack` 기본값(409~413행)이라 덧조건을 얹으면 띠가 깨진다 — 고쳐 쓴다. 178 · 187행 주석이 그 줄을 가리킨다.
  - **봇 걸음**(`tests/verify.ps1`): `pairhat`(150) · `dance`(187) · `dyers1`(281) · `pond`(342) · `appeal2`(360) · `ugobet`(387) — 덧조건이 들면 `modscore,` 줄이 저절로 선다(`duel_stats.gd:663~668`, 판당 감점 합 · 감점이 든 판 수 — 덧조건별로는 안 가름). `in_out`(`duel_bots.gd:547~` — 무너진 상대 앞에선 안 움직임), `-Route close` = `in_out {enter 1.0, leave 2.0}`(`duel_stats.gd:903~904`). 상대 자세는 `core.brain.posture`(`opponent_brain.gd:16`). 07 · 14는 `close_hit_posture_loss = 2`, 치고 빠지기(`withdraw` — 밀착 → 교전, `duel.md` 63행).
  - **UI 찍기**: `ui_shots.gd`의 `counter-pair` · `counter-pair-other` · `counter-pair-haggled`(997~1021행) · `duel-close-hat`(1043행 — `pair_hatter` 결투 화면, 밀착) · `counter-dance-beat`(1158행)가 바꿀 판을 찍는다. `impact.psd1:38` 규칙 `commissions`는 테스트 `overlay_tests` · `swap_tests` · `score_script_tests` · `timed_tests`, UI `select-*` 셋만 고른다.
  - **노트가 인용하는 글**(`docs/story/characters.md`): `pair_hatter` 반쯤 해냄 "저까지 못된 이웃 소리를 듣잖아요?"(142행) · `raffaele_pond` 둘째 문단 "예전 같으면 칼을 빌려 그자를 강가에서 쫓았을 거요"(295행) · `appeal_2` 둘째 문단 "내 이름으로 남의 겨울을 빼앗았다는 말은 듣지 않겠소"(412행) · `draper_belt` "칼띠 감을 외상으로"(157행 — 결과와 상관없이) · `bet_hand` 해냄 "셈도 안 하고 성문 쪽 순례자들한테 가더군"(544행) · `dyers_1` 해냄 "염색장이 찌꺼기 통을 덮었어요"(302행) · `dance_beat` 해냄 "제자들 박자를 다시 보겠대요"(163행). **한 글자도 바꾸지 않는다.**
  - 번호 자리: `docs/DECISIONS.md`의 `^- 51[7-9]\d\.` 0건, `tests/`의 `T54[6-9]` · `T55\d` 0건.

## 목표와 범위

이번 작업으로 확인할 결과:

1. 진짜 판 일곱이 본 조건 그대로 덧조건을 얹는다 — A 밀착에서 끝내기 `chains/dyers_1`(03 칼 든 팔) · `variants/bet_hand`(14 칼 든 손), **A + B** `variants/pair_hatter`(07 모자 — 5160), B 버릇 피하기 `variants/dance_beat`(05 첫 피 — 둘째 B 판), 시간 창 빨리 `variants/raffaele_pond`(01 칼 든 팔), 금지 찌르기 `variants/draper_belt`(01 몸통), 금지 물러섬 `chains/appeal_2`(12 몸통).
2. **덧조건 둘이 한 판에 선다**: 카드 · 카운터는 덧조건 둘을 한 줄로 잇고(카드 3줄 안), 결투 화면은 한 줄씩(위 왼쪽 패널 안). 덧조건이 하나 이하인 판의 글은 한 글자도 다르지 않다.
3. 판마다 대본 채점 줄(T490)과 봇 띠: 모든 판의 봇 평균 판 길이 30~180초, A 판은 아는 손(붙음 또는 늦게 붙기)이 감점 판 ≤ 6/60 · 모르는 손과 갈린다, A + B 판은 아는 손(늦게 붙기)이 모르는 손 · 머묾 둘보다 감점 없는 판이 많다, B 판(`dance_beat`)은 사연대로 하는 손(받아넘긴 뒤 틈에 스침 — `r09fdanceparry`)이 감점 판 ≤ 20/60이고 쥐는 손보다 적다.
4. 한 번뿐인 판에 남은 부위 · 유효타만 **2 → 0**, 덧조건 없는 부위 · 유효타만 파일 **43(이 계획을 쓸 때의 Grep 셈 — T546 ⑦ INFO가 정답) → 37**, 둘인 열쇠(T404) **14 → 12**.
5. 목록 밖 의뢰의 채점 · 이벤트 골든 · 걷기 골든(`story_walk_*` · `tale_walk_*` · T231)이 글자까지 같다.

범위 밖: 본 조건 갈음(관중 앞에서 · 끌어내기 — R09g), 끌어내기 판의 `trigger_note` 넓히기(BACKLOG R09e2-3 — R09g가 `customs_boots`와 함께 본다, 아래 5179), 판정 · 상대 · 날 · 일정 `.tres`, 첫 문단(버릇 귀띔), 선입력(R09d-8), 막는 법 글.

## 설계 결정 (임시 — 5170 · 5171 밖은 모두 "메인이 대신 고름". 번호는 작업 0이 다시 본다)

| 결정 | 내용 | 까닭 | 되돌리기 |
|---|---|---|---|
| 5170 | **바꿀 판 일곱**: 로드맵 R09f 몫 여섯 + 둘째 B 판 `dance_beat`(05 아고스티노 · 첫 피 · 12일차). `pair_hatter`는 B 하나가 아니라 A + B(5160). R09g 넷과 합쳐 열하나(위임 8~12 안) | 05 판 가운데 덧조건 없는 첫 피 · 부위는 `dance_beat` · `dun_master` · `town_gown_4` · `physician_3`. `dance_beat`는 첫 문단이 이미 피하는 손("막기만 하면 꾸짖듯 찌르니 막기를 뗐다 다시 올리세요")을 말하고 의뢰인의 바람이 "박자로 겨뤄"라 "꾸짖음을 부르면 박자를 진 것"이 선다. `dun_master`는 같은 6일차(`pair_hatter`와 한 날에 새 덧조건 둘), `town_gown_4`는 짝 표가 `dance_shove_s1_done`(foe 묶음)과 묶여 있다. B가 둘이 되어 5113 "새 종류마다 둘 이상"이 A 셋 · B 둘 · C 셋으로 찬다 | 쉬움 — 판 단위 |
| 5171 | **덧조건 둘을 한 판에 — 길 ⓑ(묶은 한 줄, 새 클래스 없이)**: 새 `Commission.describe_compact() -> Array[String]` — 본 조건 줄은 `describe()`와 같고, 덧조건이 **둘 이상이면** 그 글들을 `" / "`로 이어 한 줄, 하나 이하면 `describe()`와 글자까지 같다. 카드(`commission_select.gd` 751 · 814행)와 카운터(`counter.gd` 248행)가 이것을 쓴다. 결투 화면(`duel_hud.gd:615`) · 목록 풍선(239행 — 첫 줄만)은 `describe()` 그대로 — 결투 화면은 한 줄씩 다섯 줄(부위 3 + A + B, 바닥 약 y 152.5 < 패널 바닥 156). 글은 두 덧조건의 승인된 글 그대로("밀착에서 끝내기 · 밖이면 -30 / 버릇 피하기 · 한 번에 -25" — 18pt 약 460px로 540 안 어림). **넘치면**: K1(카드가 넷째 줄) — 새 가상 함수 `CommissionCondition.short_describe()`(기본 `describe()`), `CloseFinishCondition` "밀착에서 끝내기 -%d", `ForbidCondition` "%s -%d씩"을 묶은 줄에만 쓴다. K2(결투 화면이 여섯 줄이거나 바닥 > 156) — `duel_hud.gd:615` 한 줄을 `describe_compact()`로(K1의 짧은 글이 310px 한 줄일 때만). K2로도 넘치면 멈춤 → U1 | ⓐ(카드 `COND_LINES` 4)는 모든 카드의 높이가 바뀌어 연습 화면 UI 바탕이 다 움직이고, 결투 화면은 어느 길이든 다섯 줄이다. ⓒ(굴리엘모 꼴을 이번 묶음에서 뺌)는 사용자 답 5160과 어긋난다. ⓑ는 플레이 규칙 · 셈이 0줄이고(점수는 `evaluate` 그대로, 결과 줄 `explain`은 한 줄씩) 덧조건 둘인 판이 없으면 어느 화면도 한 픽셀 다르지 않다. 결투 화면을 한 줄씩 두는 것은 310px에서 묶은 줄이 "버릇 / 피하기" 가운데서 끊기기 때문이다 | 쉬움 — 함수 하나 · 부르는 자리 셋 |
| 5172 | **덧조건 둘의 데이터 규칙**(T547 ⑤, 두 트리): 덧조건이 둘 이상인 판은 정확히 `CloseFinishCondition` 하나 + `ForbidCondition` HABIT 하나이고 상대 버릇이 붙어 있음(`CLOSE_TELLS` — 07)이다. **진짜 판 트리에서** 07(붙어 있음) 상대에 HABIT을 거는 판은 A도 가져야 한다(5160 — 시험 의뢰 `r09d_avoid_shove`는 시험이라 뺀다). 그 밖의 겹침(금지 둘 · 시간 창 + 금지 등)은 이 묶음에서 쓰지 않는다 | 사용자가 묶음을 허락한 것은 이 하나다. 규칙으로 잠가 다음 판이 넷째 줄을 다시 열지 않게 | 쉬움 |
| 5173 | **값**: 모두 클래스 기본값 — A `miss_penalty` 30 · B · 금지 `penalty_per` 25 · 빨리 `miss_penalty` 30(5156 · 5056). `raffaele_pond`의 종은 5054 그대로: C1에서 잰 `pond` 걸음(8단)의 평균 판 길이 L을 5초 단위로 올림(30~120 안), 띠는 지킨 몫 40~70%, 밖이면 ±10초 한 번, 옮겨도 밖이면 그대로 두고 BACKLOG | 판 R10이 값을 그대로 두었다(5156). 종은 진짜 판마다 고르는 규칙이 이미 있다 | 쉬움 — `.tres` 한 칸 |
| 5174 | **사연은 둘째 문단만**(아래 "판마다 바꾸는 것"): 첫 문단(버릇 귀띔) · 해냄 · 거절 · 흥정 · 플래그 · 값 · 무대 · 자세 칸 · 그림은 한 글자도 안 바꾼다. 말 규칙: A "코앞" + "무너뜨린 뒤"(T537 ④), B "부르지"(T537 ④), 빨리 "종" + "전에"(T517 ③), 찌르기 금지 "찌르" · 물러섬 금지 "물러서"(T523 ③과 같은 낱말 — T546이 본다), 사연에 숫자 없음, 280자 · 문단 둘(T117), 노트 인용 글 그대로 | 5139 · 5057 · 5029의 규칙을 진짜 판에. 끝내는 자리 · 부르지 않음 · 서두름의 **까닭**을 의뢰인이 댄다(R08a 5007의 뜻) | 쉬움 — 글 |
| 5175 | **정산 한마디**: 반쯤 해냄(`partial_line`)은 "다른 데를 벤 것 또는 덧조건 어김"을 함께 덮는 말로, 못 해냄(`fail_line`)은 과녁을 맞혔어도 감점이 다 깎은 0점까지 덮는 말(과녁을 말하지 않음)로. 해냄 · 거절 · 흥정 줄은 그대로(어김 하나면 70 · 75라 해냄 구간 밖) | 5058과 같은 뜻 — 한마디는 그 구간의 모든 판에서 참(`commission.gd:39~41`) | 쉬움 — 글 |
| 5176 | **짝 표 두 줄 빼기와 T198의 열쇠**: `PAIRED`에서 `[pair_hatter, wedding_3]` · `[dance_beat, physician_3]`을 빼고(14 → 12), `stage6_tests.gd` `_w2_key`에 덧조건 꼬리를 `_combo_key`와 같은 꼴로 붙인다(덧조건 스크립트 파일 이름 + `:kind`, 정렬, 없으면 지금 글자 그대로) | T404 · T198이 같은 쌍을 같은 뜻으로 보게. 덧조건 없는 판의 `_w2_key`는 글자까지 같아 T198의 다른 쌍은 안 움직인다 | 쉬움 |
| 5177 | **A의 손은 과녁 높이로 갈린다**: 중 · 하단 과녁(`dyers_1` 칼 든 팔 — 칼 쪽 중단 베기)은 R09d의 붙음("무너뜨린 뒤 한 걸음 붙어")을 가르친다. 상단 과녁(`pair_hatter` 모자 · `bet_hand` 칼 든 손)은 붙음이 안 서므로(-0.02초) **늦게 붙기**를 가르친다 — 교전에서 깎다가 거의 무너질 때 붙어, 코앞에서 무너뜨린 뒤 그 자리에서 마무리(머묾의 마무리 여유 0.53초, 밀착에 있는 시간이 짧아 머묾의 밀착 피격을 덜 받는다). `pair_hatter`에선 이 손이 B와 맞물린다 — 밀착 예비 동작은 두 번까지라 오래 붙으면 밀치기를 부른다 | 판 R10의 사용자 답(5160 — "묶어서만")이 바란 맞물림이 이 손이다: 모자는 붙어야 떨어지고, 오래 붙으면 밀친다. 상단 판을 붙음으로 가르치면 사연대로 해도 감점이 난다 | 쉬움 — 글 · 봇 띠 |
| 5178 | **봇**: 새 인자 `--close-at=<자세 칸>`(`run_duel_stats.ps1 -CloseAt <n>`, 꼬리표 `,closeat=<n>`) — `in_out`에 `"posture": n`을 더해 교전에서 상대 자세(`core.brain.posture`)가 n 이하일 때만 밀착으로 들어가고 나오지 않는다(들어가는 순간은 `in_out`의 두 순간 그대로, 치고 빠지기로 밀려나면 다음 순간 다시 들어감). `modscore,` 줄은 덧조건이 **둘 이상일 때만** 끝에 " · 덧조건별 감점 판 [a, b]"를 붙인다. 안 주면 · 덧조건 하나 이하면 한 줄도 다르지 않다(`cfg.has`). 걸음과 띠는 "봇 걸음" 절. 띠 밖이면: A 판(`dyers_1` · `bet_hand`)은 n을 한 번 옮기거나(늦게 붙기 2 → 1) 그 판을 빼고(위임 — 수 10, R09g 넷과 합쳐 8~12 안), `pair_hatter`는 n을 한 번 옮긴 뒤에도 밖이면 멈추고 U1 | 5141의 꼴. 머묾(판 내내 밀착)은 R09d에서 패배 52/60이었다 — 늦게 붙기가 사람 손으로 서는지 봇이 먼저 본다(원칙 4 — 반응 몫 0.25초를 문마다) | 쉬움 — 시험 도구만 |
| 5179 | **`trigger_note` 넓히기(BACKLOG R09e2-3)는 R09g로**: 끌어내기 판의 글은 본 조건 글이고 R09f는 07의 판 가운데 `pair_hatter`만 고친다 | R09g가 끌어내기 판(`customs_boots`)을 지을 때 같은 칸을 본다 | — |
| 5180 | **테스트만 고치는 것**: T490 `bet_hand` · `draper_belt`의 두 줄씩을 고쳐 쓰고(줄 수 그대로) 새 줄 열하나(119 → 130, 이름의 의뢰 수는 `_rows()`의 다른 경로 수로 다시 셈 — 어림 "쉰둘"), `KIND_COUNT` 12 그대로. T523 ①은 `R08E_FILES` 또는 새 `R09F_FILES`에 있으면 통과(②~⑤는 `R08E_FILES`만 — 0줄). 178 · 187행 주석을 새 줄에 맞춘다 | R08f 5071과 같은 꼴 — 테스트의 뜻은 그대로, 옛 조건의 점수만 박혀 있었다 | 쉬움 |
| 5181 | **커밋 나눔**: C1(코드 · 봇 · 테스트 틀, 데이터 0 — 재기 바탕) → C2(`pair_hatter` A + B — 가장 걸리는 판을 먼저, 문이 막히면 U1) → C3(A 둘 · B 하나) → C4(시간 창 · 금지 둘) → C5(문서) | 판 두셋씩. 사용자 답이 걸린 판을 먼저 재서 U1이 서면 나머지와 따로 멈춘다 | 쉬움 |
| 5182 | **한 날의 겹침(R08 W6)**: 12일차(`boar_drive` R08e + `dance_beat`)는 받아들인다 — 둘 다 되풀이 · 이야기 판이고 한 번뿐인 판이 아니다(5073의 뜻). 42일차는 `appeal_2`만 바뀐다. 작업 0이 골든 always 줄로 다시 본다 | 5073 | — |

### 메인이 대신 고름

5170(둘째 B 판 `dance_beat`)과 5171(길 ⓑ)을 포함해 위 표 모두 로드맵 4절의 위임 폭 안이다. 5171은 플레이 규칙 · 셈이 0줄이라 사용자에게 묻지 않는다. 사용자 결정은 U1(봇 문이 막힐 때만)과 보고서 4번의 알림 둘(아래).

## 판마다 바꾸는 것 (5173~5177 — 구현자는 이 글을 그대로 쓴다)

**공통**: `.tres`의 `[ext_resource]`에 덧조건 스크립트(`res://scripts/commission/close_finish_condition.gd` · `forbid_condition.gd` · `timed_condition.gd`)를 더하고, `[sub_resource]` 하나씩, `[resource]`에 `modifiers = Array[ExtResource("2_condition")]([SubResource(...)])`, `load_steps`를 ext · sub 수 + 1로. 본은 R08e 판(`variants/saffron_hand.tres` 금지 · `variants/guild_hat.tres` 시간 창)과 시험 의뢰(`data/trials/r09d_close_mask.tres` A · `r09d_avoid_shove.tres` B). 기본값 칸은 적지 않는다(A · 금지의 값, B의 `penalty_per`). 사연은 `dialogue = "…` 첫 줄을 그대로 두고 둘째 줄만 갈아 끼운다. 글의 빼기는 '-'(U+002D). 280자를 넘으면 각 판의 "줄일 곳"만 지운다.

### `variants/pair_hatter` — 모자 가게 베아트리체 × 굴리엘모 07(1단), 모자 + **A + B** (C2)
- 덧조건: `CloseFinishCondition`(칸 없음) · `ForbidCondition` `kind = 3`.
- 둘째 문단 후: 저 사람은 한 번 찍고는 화들짝 뒤로 뛰어요. 모자는 아주 무너뜨린 뒤에나 닿아요. 멀찍이서 깎다가 거의 무너질 때 붙어서, 그 얼굴 코앞에서 무너뜨린 뒤 그 자리에서 떨궈 주세요. 오래 붙어 밀치기를 부르지는 마세요. (줄일 곳: 첫 문장)
- `partial_line` → "모자는 떨어졌는데 부탁한 대로는 아니었다면서요? 저까지 못된 이웃 소리를 듣잖아요?"
- `fail_line` → "이래서는 제 편을 든 게 아니잖아요? 오늘도 깃털에 그을음이 앉겠네요. 값은 없어요."
- 첫 문단의 "붙어 있으면 셋째엔 밀치니까 빠지세요."는 그대로(T349 · `habit_tests.gd:540` "붙").

### `variants/dance_beat` — 무용 교사 오르솔라 × 아고스티노 05(5단), 첫 피 + B (C3)
- 덧조건: `ForbidCondition` `kind = 3`.
- 둘째 문단 후: 그분은 한 줄로 서서 박자만 바꿔 찔러요. 쥐고만 버티면 틈이 짧아요. 박이 다 끝나 틈이 열리면 꼭 한 번 스쳐 끊어 주세요. 막기만 이어 그 꾸짖음을 부르지는 마세요, 부르면 박자를 진 거예요. (줄일 곳: 둘째 문장. 어림 254자)
- **지금 글의 "마지막 박을 정확히 받아넘기면 크게 열린대요."는 지운다**(v2 — D1). 근거: 05 5단(`tier_5`, `from_day = 12` — `data/opponents/opponent_05.tres` 469~472행)의 고유 검술은 뿌리 `root_t4`(414~432행, 한 타 + 걸음 둘 = 3타)와 변주 넷 `v_ls` · `v_ll`(3타) · `v_ssl` · `v_lss`(4타 — 334 · 353행의 걸음 셋 + 뿌리 한 타)다. 걸음(`step_short` · `step_long`)의 `recovery_time`은 0.0이라 패턴 안에서 닿을 틈이 없다. 그래서 박마다 막거나 받아넘기면 꾸짖음의 셈(`habit_scold` `count = 3`, 150행 — 막힘 · 버티기 · 패리가 다 센다, `duel.md` 118행)이 **모든 고유 패턴의 끝에서 3에 닿는다** — 귀띔대로 한 손이 셈에 닿는 패턴이 넷 모두다(통과 조건의 앞 갈래). 새 문장이 가르치는 손: 꾸짖음은 다음 고름(`_choose_attack`)에서야 나가고, 그 사이 상대가 스침을 당하면 셈이 0으로 돌아간다(`reset_on_touched = true`, 151행 · `scripts/ai/opponent_brain.gd:312~316`). 곧 "박이 끝나 열린 틈에 스치기"는 셈에 닿아도 꾸짖음을 안 부르는 손이다(시험 의뢰 `r09d_avoid_scold`의 "막기만 잇지 말고 사이사이 스쳐서"와 같은 뜻). 남는 몫: 틈이 안 열리면(12일차 막힘 0.64 · 패리 0.89 — `duel.md` 57행, "틈을 안 준다"로 보인다) 셈이 남아 꾸짖음이 온다 — C3의 `r09fdanceparry`(사연대로 하는 손)가 그 몫을 잰다.
- `partial_line` → "첫 피는 냈는데 얼굴을 건드렸거나 꾸짖음을 들으셨대요. 박자는 좋았으니 조금만 덜게요."
- `fail_line` 그대로(과녁을 말하지 않는다).

### `chains/dyers_1` — 세탁부 넬라 × 로렌초 03(6단), 칼 든 팔 + A (C3 — 연계 ⑤ 첫 판, 스토리 알림)
- 덧조건: `CloseFinishCondition`.
- 둘째 문단 후: 다리 위에서 아낙들 코앞에 칼끝을 흔들던 그 팔이에요. 무너뜨린 뒤 한 걸음 붙어, 그자 코앞에서 그 팔에 한 줄만 그어 주세요. 다른 데는 베지 마요. 빨래 삯을 모은 돈이라 많진 않아요.
- `partial_line` → "팔은 그었는데 다른 데도 베었거나 코앞이 아니었대요. 그만큼은 덜어 낼게요."
- `fail_line` → "이래서는 빨래터 체면이 안 서요. 삯을 못 드려요."

### `variants/bet_hand` — 노름꾼 가스파로 × 우고 14(5단), 칼 든 손 + A (C3)
- 덧조건: `CloseFinishCondition`.
- 둘째 문단 후: 붙으면 밀어내고 치고 나면 물러서는 칼이라 손을 좀처럼 안 내주오. 골목이 좁아 판은 구경꾼들 눈앞이오. 멀찍이서 깎다가 거의 무너질 때 붙어, 코앞에서 무너뜨린 뒤 그 자리에서 손을 치시오. 딴 데를 깊이 베면 판이 흐려지니 값을 깎겠소.
- `partial_line` → "손에 줄은 섰는데 딴 데도 베었거나 코앞이 아니었다 하오. 판이 흐려졌으니 깎겠소."
- `fail_line` → "판이 흐려져 배당이 날아갔소. 보수도 없소."

### `variants/raffaele_pond` — 염색 장인 라파엘레 × 바르톨로 01(8단, 한 번뿐 44), 칼 든 팔 + 빨리 (C4)
- 덧조건: `TimedCondition` `kind = 0` · `bell_sec = <5173으로 고른 값>`(`miss_penalty`는 기본 30 — 적지 않음).
- 둘째 문단 후: 예전 같으면 칼을 빌려 그자를 강가에서 쫓았을 거요. 이번엔 결투장만 대신 받아 주시오. 막힐수록 칼이 커지는 자요, 저녁 종이 울리기 전에 끝내 주시오. 칼 든 팔에 한 줄이면 사흘은 칼을 못 들 테니, 그동안 둑은 내 손으로 다시 쌓겠소. (줄일 곳: "이번엔 결투장만 대신 받아 주시오.")
- `partial_line` → "팔은 그었는데 다른 데도 베었거나 종이 먼저 울렸소. 둑 쌓을 품삯에서 덜겠소."
- `fail_line` → "이래서는 둑을 지킨 게 아니오. 흙더미는 그자 말대로 치우겠소. 값은 못 치르오."

### `variants/draper_belt` — 포목상 에밀리오 × 바르톨로 01(8단, 한 번뿐 87), 몸통 + 찌르기 금지 (C4)
- 덧조건: `ForbidCondition` `kind = 0`.
- 둘째 문단 후: 그 띠가 걸린 허리에 한 줄만 그어 주시오. 찌르지는 마시오, 띠는 베어야 끊기오. 다른 데를 베면 값을 깎겠소. 새 칼띠 감은 내가 외상으로 대 주겠소. 장부에는 적어 두지만, 다음 장날에도 마주칠 사람이니.
- `partial_line` → "허리에 긋긴 했는데 딴 데도 건드렸거나 찔렀다지. 칼띠 감은 대 주었소. 보수는 깎겠소."
- `fail_line` → "이래서는 셈이 안 맞소. 그래도 칼띠 감은 외상으로 대 주었소. 보수는 없소."

### `chains/appeal_2` — 젊은 백작 레안드로 × 페루초 12(2단), 몸통 + 물러섬 금지 (C4 — 연계 ⑦ 중간, 스토리 알림)
- 덧조건: `ForbidCondition` `kind = 1`.
- 둘째 문단 후: 양봉가 쪽 대리 값은 내가 치르겠소. 언덕이 누구 것이 되든, 내 이름으로 남의 겨울을 빼앗았다는 말은 듣지 않겠소. 법정 판은 가슴의 표만 치오. 판관 앞에서 멀리 물러서면 비겁하다 적히니 버티시오.
- `partial_line` → "가슴의 표는 섰는데 피를 봤거나 물러섰다더군. 법정이 벌금을 매겼소. 덜겠소."
- `fail_line` 그대로.

모든 한마디는 `SETTLE_MAX`(56) 안이어야 한다 — 넘으면 마지막 문장을 지운다(인용 글이 있는 `pair_hatter` 반쯤 해냄은 앞 문장을 "모자는 떨어졌는데 부탁과 달랐다면서요?"로).

## 사용자 결정 필요

- **U1 (조건부 — C2의 봇 문이 막힐 때만. 문을 지나면 묻지 않는다)** `pair_hatter`의 늦게 붙기가 띠 밖(`-CloseAt` 2 · 1 모두). 막히는 까닭은 A + B라는 묶음이 아니라 상단 과녁(모자)에서 붙음이 안 서는 것이다(5177).
  - **라 (추천)** `pair_hatter`는 되돌리고, 07의 중 · 하단 과녁 판 `chains/veteran_1`(첫 피 · 07 6단 · 36일차)에 A + B를 **붙음**으로 싣는다 — 아래 "C2-라"의 표 그대로(사연 둘째 문단 · T490 · 봇 걸음). 5160("넷 모두 진짜 판에" · 굴리엘모 꼴 B는 A와 묶어서)을 지키고, 붙음은 중하단에서 0.14초 남는다(T535 ⑨). 1주차 6일차의 무거운 판(R3)도 36일차로 옮겨진다. 판 수 7. 새 planner 없이 구현으로 간다.
  - 가 `pair_hatter`를 되돌리고 굴리엘모 꼴 B는 이번 묶음의 진짜 판에서 뺀다 — **5160의 "넷 모두"를 거스른다**(굴리엘모 꼴 B가 진짜 판에 없다). B 진짜 판은 `dance_beat` 하나, 판 R11에 "A + B를 시험 의뢰로 먼저 해 보기". 판 수 6.
  - 나 `pair_hatter`에 A만(사연의 "부르지" 문장을 뺌 — 5160 밖의 꼴). 판 수 6.
  - 다 띠 밖이어도 `pair_hatter`에 A + B로 싣고 판 R11에 "너무 어려운가"를 묻는다(5160은 지키나 원칙 4 — 사연대로 해도 감점이 나는 판이 남는다). 판 수 7.
  - 답에 따라 달라지는 것: 라 · 다는 B 진짜 판 둘(5113 "새 종류마다 둘 이상" 그대로), 가 · 나는 둘째 B 판이 `dance_beat` 하나뿐이라 R09g의 예비에서 채울지 보고서 4번에.
- **보고서 4번에 알릴 것(답 불필요)**: ① 둘째 B 판 `dance_beat`를 더해 R09f가 일곱(로드맵 표의 여섯 + 1, 위임 안) ② 결투 화면 조건 칸이 처음으로 다섯 줄(`pair_hatter` — 패널 안, 판 R11에서 읽히는지 묻는다) ③ 상단 과녁 A 판은 "늦게 붙기"를 가르친다(5177 — 시험 판의 붙음과 다른 손).

## 작업 0 (구현 전, 메인)

| # | 할 일 | 기록 |
|---|---|---|
| 0-1 | `git -C C:/godot/bravi-r02b log --oneline -1`이 e7e0200(또는 그 뒤 이 가지의 문서 커밋)인지. 번호 자리 다시: `^- 51[7-9]\d\.` 0건, `tests/`의 `T54[6-9]` 0건(쓸 때 둘 다 0). 모자라면 다음 빈 띠를 Grep으로 | 보고서 1번 |
| 0-2 | 새 이름이 나무에 없는지 Grep(`*.gd` · `*.tres` · `*.ps1`): `describe_compact` · `short_describe` · `R09F_FILES` · `swap_mod_tests` · `close-at` · `CloseAt` · `closeat` · `_close_at` · `r09fhat` · `r09fugo` · `r09fdyers` · `r09fdance`(`r09fdanceparry` 포함) · `r09fvet` · `r09fbelt` · `r09fappeal` | 보고서 1번 |
| 0-3 | 스토리 갈래 겹침: `git -C C:/godot/bravi-096e2 log --oneline -3 -- data/commissions/variants/pair_hatter.tres data/commissions/variants/dance_beat.tres data/commissions/variants/bet_hand.tres data/commissions/variants/raffaele_pond.tres data/commissions/variants/draper_belt.tres data/commissions/chains/dyers_1.tres data/commissions/chains/appeal_2.tres data/commissions/chains/veteran_1.tres tests/story_tables.gd tests/stage6_tests.gd tests/score_script_tests.gd`. 그쪽이 판 파일을 고쳤으면 그 판의 사연 · 한마디를 그쪽 글 위에서 다시 맞추고(인용 글이 늘었으면 `PRESERVED`에), 테스트 파일만이면 합칠 때 행 수의 합으로 푼다(R08g-2) | HANDOFF 알림 줄 |
| 0-4 | 다시 세기: 덧조건 없는 부위 · 유효타만 파일(T526 ⑥과 같은 규칙 — 이 계획을 쓸 때 Grep 어림 43), 한 번뿐인 판에 남은 것(로드맵 2 — `raffaele_pond` · `draper_belt`), 둘인 열쇠(T404 INFO — `PAIRED` 14). 마지막 check 기록의 INFO 줄을 쓰고 없으면 C1 뒤 T546 ⑦ INFO로 | 보고서 2번 |
| 0-5 | W6: 골든 always 줄에서 바꿀 판 일곱 + R08e · R08f 판이 한 날 앞 셋에 둘 이상 서는 날을 적는다(쓸 때 본 것: 12일차 `boar_drive` + `dance_beat`). 둘 다 한 번뿐이면서 결과가 플래그를 가르는 날만 예비와 바꾼다(5182) | 보고서 2번 |
| 0-6 | `docs/story/characters.md`에서 일곱 파일 이름을 Grep해 인용 글을 "근거"의 목록과 견준다 — 빠진 것이 있으면 `PRESERVED`에 더하고 그 글을 지키도록 아래 글을 고친다 | T546 ③ |
| 0-7 | T535 ⑨(`close_avoid_tests.gd:160~178` — 진짜 판에 A가 든 상대마다 모든 단 "붙음 중하단 ≥ 0.10" 단언. 이번에 03 · 07 · 14가 처음 단언에 든다): 마지막 check 기록의 `INFO T535 ⑨` 가운데 로렌초 · 굴리엘모 · 우고 줄의 최솟값을 적는다. 쓸 때 본 것(`bravi-check/20261212-005401-132188/tests-C-fast.log` 898~961행): 셋 모두 모든 단 붙음 중하단 **0.14초**(상단 -0.02). 0.10보다 작은 줄이 있으면 C2 전에 멈춰 보고 | 보고서 2번 |

구현자 지시문에 옮길 것(모든 C 공통): Edit로만 고치고 다시 읽지 않는다, 로드한 자원을 고치지 않는다(테스트는 `.duplicate(true)` 또는 `.new()`), 이벤트 키는 `ev.get(...)`, 주석은 "왜"만 한 줄, `duel_core.gd` · `opponent_view.gd`는 고치지 않고 `duel_hud.gd`는 K2일 때 615행 한 줄만, 세션 폴더 밖(`C:/godot/bravi-r02b`)의 파일은 고칠 범위를 한 번 Read한 뒤 Edit, 범위 밖을 고쳐야 할 것처럼 보이면 고치지 말고 보고. Godot는 돌리지 않는다.

## 작업 목록

### C1 — 묶은 한 줄 · 봇 인자 · 테스트 틀 (데이터 0)

| # | 대상 | 할 일 | 확인 |
|---|---|---|---|
| 1-1 | `scripts/commission/commission.gd` 66행 뒤 | `describe_compact()`(5171) — 머리 주석 "카드 · 카운터의 조건 글: 덧조건이 둘 이상이면 한 줄로 잇는다(R09f 5171 — 카드 3줄 한도). 결투 화면은 describe() 그대로." | T547 ①② |
| 1-2 | `scripts/commission/commission_select.gd` 751 · 814행, `scripts/commission/counter.gd` 248행 | `describe()` → `describe_compact()`. 239행(`_entry_tip`)은 그대로 | T547 ① · UI 같음 |
| 1-3 | `tests/duel_bots.gd` `_in_out`(547~) · 머리 주석 38~41행 | `in_out`에 `"posture"` 칸이 있으면 교전 → 밀착 들어감은 `core.brain.posture <= posture`일 때만(나옴은 `leave` 그대로). 칸이 없으면 한 줄도 다르지 않게 | 통계 층 같음 |
| 1-4 | `tests/duel_stats.gd` 21행 머리 주석 · 인자(225~ 꼴) · cfg 칸(466~469행) · 535 · 1149행의 조건 · 꼬리표(886~ 꼴) · `_print_modscore`(663) · `_mod_cut_runs`를 세는 자리(Grep) | `--close-at=<n>` → `_close_at`. **`_apply_route`는 고치지 않는다** — 그 함수는 522행 `if _route != "" or _throw_arg != ""`일 때만 불려 `-Route` 없는 걸음에선 서지 않는다(v2 — T1). 대신 `close_finish` · `finish_react` 칸 곁(466~469행)에 `if _close_at > 0: cfg["in_out"] = {"enter": 1.0, "leave": 2.0, "posture": _close_at}`(길 close와 같은 들어감 · 안 나옴). `--close-at`과 `--route`를 함께 주면 `push_error` 뒤 `quit(1)`(둘 다 `in_out`을 쓴다). 늦게 붙기가 실제로 붙었는지 보이게 535행(`_tally_route`)과 1149행(`dist,` 줄)의 조건을 `_route != "" or _close_at > 0`으로(1144행 `retreat,`은 그대로). 꼬리표 `,closeat=<n>`. 덧조건이 둘 이상인 의뢰만 판마다 덧조건별 감점 > 0을 세어 `modscore,` 줄 끝에 " · 덧조건별 감점 판 [a, b]"(덧조건 차례) | 통계 층 같음 · C1 확인의 `r09fhatlate` 줄 |
| 1-5 | `tests/run_duel_stats.ps1` 36~37 · 81~82 · 136~137행 꼴 | `[int]$CloseAt = 0` → 0보다 크면 `--close-at=$CloseAt`, 머리 주석 한 줄 `# -CloseAt <n> (plan R09f decision 5178): step in to close only when the opponent's posture is n or less, then stay.` | — |
| 1-6 | 새 `tests/swap_mod_tests.gd` — **T546**(데이터, 표 `R09F_FILES`는 C1에 빈 사전) · **T547**(묶은 한 줄 · 화면). `tests/run_tests.gd` 103행 둘레 · `impact.psd1` 38행 `commissions` 규칙의 Tests · 86행 둘레 샤드 목록(Grep `swap_tests`)에 넣는다 | 아래 "테스트" | T546 · T547 OK |
| 1-7 | `tests/overlay_tests.gd` T523 ① 64~67행 | `R08E_FILES.has(stem) or SwapMods.R09F_FILES.has(stem)`(새 파일을 preload), 실패 글 그대로. ②~⑤ 0줄 | T523 |
| 1-8 | `tests/stage6_tests.gd` `_w2_key`(208~219) | 5176의 덧조건 꼬리를 **넷째 조각**(세로줄 구분)으로 붙인다(T198 ③ `stage6_tests.gd:268~269`가 조각 0 · 2를 견주므로 앞 조각의 자리를 옮기지 않는다. 덧조건이 없으면 조각을 더하지 않고 지금 글자 그대로). 주석 "덧조건이 다른 판은 다른 조합이다 — T404 `_combo_key`와 같은 뜻(R09f 5176)" | T198 |
| 1-9 | `tests/verify.ps1` 걸음 표(Grep `r09eballall`) · 거름 줄(494~531행) | ① "봇 걸음" 절의 걸음 열둘(C2 · C3 · C4가 쓸 것 — 데이터 전에 넣어 둔다)과 그 절의 거름 식 넷(새 줄 넷 — 기존 줄의 목록에 끼우지 않는다). ② 기존 걸음의 `modscore,` 줄: `pairhat` · `dance`는 499행(거름 stat · score · modscore · parts · hold · meet)에 이미 있다(Grep으로 확인만, 0줄). `dyers1`(502행) · `pond` · `appeal2`(505행) · `ugobet`(521행 — 셋 다 stat · score · parts라 `modscore,`를 거른다)은 그 줄의 목록에서 빼고 새 줄 하나 `@('dyers1', 'pond', 'appeal2', 'ugobet') -contains $step` → 거름 stat · score · modscore · parts(정규식은 옆 줄과 같은 `'^(…),'` 꼴)로 옮긴다(같은 줄의 다른 걸음은 거름이 그대로라 출력이 안 바뀐다). 주석 한 줄씩 영어(`# Plan R09f decision 5178: …`) | 통계 층 같음(C1에선 네 판에 덧조건이 아직 없어 `modscore,` 줄이 안 선다) |

**check**(메인): 고름이 `commission.gd`로 넓다. 기대는 "확인" C1. 이어 **바탕 재기**: `check.ps1 -Turn r09f -Bots pond,r09fhat,r09fhatlate -Budget 450` → `stat,` 평균 판 길이 L(5173의 종), **`r09fhatlate`의 `stat,` 줄이 `r09fhat`과 다르다**(꼬리표 `,closeat=2`가 붙고 수가 다르다)와 **`r09fhatlate`에 `dist,` 줄이 서고 밀착 몫 > 0 · 판당 들어감 > 0**(1-4가 `-Route` 없는 걸음에도 섰다는 증거 — 같으면 멈춤, T1). `--close-at`과 `--route`를 함께 준 오류 길은 diff로만 본다(돌리지 않음). `pairhat` · `dance` · `dyers1` · `appeal2` · `ugobet`의 지금 `stat,` 줄(덧조건이 코어에 안 가니 C2~C4 뒤에도 같아야 한다 — 5064의 뜻). 쓸 때의 근사 L이 기록에 있으면 그것을 쓴다(보고서 R08 이하 Grep `pond`).

### C2 — `pair_hatter` A + B (5160 · 5171 · 5172 · 5177)

| # | 대상 | 할 일 | 확인 |
|---|---|---|---|
| 2-1 | `data/commissions/variants/pair_hatter.tres` | "판마다 바꾸는 것"의 글 · 덧조건 둘 | T117 · T349 · T537 · T546 · T547 |
| 2-2 | `tests/story_tables.gd` 56행 | `[["pair_hatter.tres", "wedding_3.tres"], 2439]` 빼기 | T404 · T198 |
| 2-3 | `tests/score_script_tests.gd` | 새 줄 셋(아래 "T490 새 줄"), `ROW_COUNT` +3 | T490 |
| 2-4 | `tests/swap_mod_tests.gd` `R09F_FILES` · `PRESERVED` | `pair_hatter` 줄 | T546 |

**check**(메인): `check.ps1 -Turn r09f -Ui counter-pair,counter-pair-other,counter-pair-haggled,duel-close-hat -Budget 450` — 이 장들은 `impact.psd1:38`의 `commissions` 규칙이 고르지 않으니 `-Ui`로 명시해야 이 C의 그림 판정이 돈다. 그 뒤 **잰다**(메인): `check.ps1 -Turn r09f -Bots r09fhat,r09fhatstep,r09fhatlate,r09fhatstay -Budget 450`.
- **문(5178)**: `r09fhatlate`(늦게 붙기)의 감점이 든 판 ≤ 30/60 · 패배 ≤ 20/60 · 평균 30~180초, 그리고 감점 없는 판이 `r09fhat`(모르는 손) · `r09fhatstay`(머묾)보다 많다. 기대(INFO): `r09fhat` A 감점 판 ≥ 50/60(교전에서 끝냄), `r09fhatstay` B 감점 판 ≥ 30/60(붙어 있으면 밀친다), `r09fhatstep` A 감점 판이 많다(상단 붙음은 안 섬 — 5177).
- **밖이면**: `r09fhatlate`의 `-CloseAt 2`를 1로 한 번(verify.ps1 한 칸). 그래도 밖이면 메인이 `git checkout`으로 C2 파일을 되돌리고 멈춰 U1을 선택창으로. 답이 **라**면 아래 "C2-라"를 그대로(새 planner 없이), 가면 C3로(판 수 6), 나 · 다면 그 꼴로 2-1을 다시.
- UI: `counter-pair` · `counter-pair-other` · `counter-pair-haggled` · `duel-close-hat`이 다를 수 있다(이 C에서 처음 덧조건 둘이 화면에 선다) — 새 하위 에이전트(`sonnet`)에게 "카운터 조건 글이 말풍선 안에서 세 줄 · 묶은 줄이 한 줄인가, 결투 화면 조건 칸 다섯 줄이 위 왼쪽 패널 안이고 간격 글 · 엉킴 막대와 안 겹치는가, 잘린 글이 없는가"로 판정받고 그 장만 바탕을 다시 잡는다. 다른 장이 다르면 멈춤. K2가 섰으면 `duel-close-hat`은 네 줄.

### C2-라 — U1의 답이 "라"일 때만: `chains/veteran_1` A + B (붙음, v2 — D2)

고른 까닭: 07의 판 가운데 게이지 없는 본 조건(첫 피 · 부위)이고 덧조건이 없으며 중 · 하단에서 끝낼 수 있는 것은 `veteran_1`(첫 피, 36일차 07 6단) · `fathers_sword_2`(첫 피, 24일차) · `noble_baker`(다리, 7일차 1단) · `draper_apron`(몸통) · `dance_shove`(칼 든 팔)다. `draper_apron` · `dance_shove`는 foe 묶음의 S0이라 S1(04 · 05)과 조건이 같아야 해(`story_tables.gd:93~98`, T526 ⑤ — R08f 5061) 07 전용 A + B를 얹을 수 없다. `noble_baker`는 `hit_penalty` 15(T546 ①의 30과 다름)이고 7일차라 1주차의 무게(R3)가 그대로다. `fathers_sword_2`는 노름 판이라 "붙음"의 까닭이 약하다. `veteran_1`은 사연이 "피 한 방울이면 시비를 거두는 골목 법"이라 "코앞에서 끝내고, 밀고 밀리는 싸움으로 키우지 말라"가 의뢰인의 까닭으로 선다(5174). 스토리 갈래가 고쳤는지는 0-3이 본다(쓸 때 두 나무의 사연 · 한마디 줄이 같았다).

- 덧조건: `CloseFinishCondition` · `ForbidCondition` `kind = 3`(이 차례).
- 둘째 문단 후: 피 한 방울이면 시비를 거두는 게 이 골목 법입니다. 제가 칼을 뽑으면 청원은 그날로 끝이라 대리를 삽니다. 무너뜨린 뒤 한 걸음 붙어, 그 양반 코앞에서 첫 피를 봐 주십시오. 오래 붙어 밀치기를 부르지는 마십시오, 밀고 밀리면 싸움이 됩니다. (지금 글의 끝 문장 "그러면 그 양반이 웃고 증인을 섭니다."는 지운다 — 남기면 어림 293자. 해냄 한마디가 같은 뜻을 잇는다. 이 꼴로 어림 268자, 줄일 곳: "그 양반 ")
- `partial_line` 그대로("첫 피는 봤으나 말썽이 났습니다. 그만큼 덜어 내겠습니다." — 어김을 다 덮는다).
- `fail_line` → "이래서는 시비가 그대로입니다. 값은 드릴 수 없습니다."(첫 피를 내고도 감점으로 0점인 판을 덮게 — 5175).
- 첫 문단("그 양반은 붙어 있으면 셋째에 밀칩니다." — T349) · 해냄 · 거절 · 흥정 · 플래그는 그대로. `PRESERVED`: "피 한 방울이면 시비를 거두는"(`characters.md` 112행).

| # | 대상 | 할 일 | 확인 |
|---|---|---|---|
| 라-1 | `data/commissions/chains/veteran_1.tres` | 위 글 · 덧조건 둘("판마다 바꾸는 것"의 공통 꼴) | T117 · T349 · T537 · T546 · T547 |
| 라-2 | `tests/story_tables.gd` 54행 | `[["fathers_sword_2.tres", "veteran_1.tres"], 2266]` 빼기(`[pair_hatter, wedding_3]`은 남는다 — 둘인 열쇠는 C3과 합쳐 그대로 14 → 12) | T404 · T198 |
| 라-3 | `tests/score_script_tests.gd` | 아래 줄 셋, `ROW_COUNT` +3 | T490 |
| 라-4 | `tests/swap_mod_tests.gd` `R09F_FILES` · `PRESERVED` | `veteran_1` → `{"main": "first", "mods": [["close"], ["forbid", 3]]}`, 위 인용 | T546 |
| 라-5 | `tests/verify.ps1` | 걸음 셋(아래), 거름 stat · score · modscore · habit · dist(새 줄 하나) | — |

| 판 | 대본 | 이벤트 | 띠 | 끝 |
|---|---|---|---|---|
| `veteran_1` | 해냄 | 몸통 스침 4 · `_dist(6, CLOSE)` · 몸통 유효타 7(close) | 100 | 참 |
| `veteran_1` | 교전 | 몸통 스침 4 · 몸통 유효타 9 | 70 | 참 |
| `veteran_1` | 붙어 밀침 | `_dist(2, CLOSE)` · `_habit_tell(8)` · `_strike(9, BLOCKED, {"shove": true})` · `_dist(9.5, ENGAGE, "shove")` · `_dist(11, CLOSE)` · 몸통 유효타 12(close) | 75 | 참 |

| 걸음(모두 `-Commission res://data/commissions/chains/veteran_1.tres -Opening 3 -Nine -Runs 60`) | 더하는 인자 | 손 |
|---|---|---|
| `r09fvet` | `-Tier 6 -Habits` | 모르는 손(기존 `vet1`은 `-Habits`가 없어 따로) |
| `r09fvetstep` | `r09fvet` + `-CloseFinish` R | **붙음(문)** |
| `r09fvetstay` | `r09fvet` + `-Route close` R | 머묾 |

- **check**: 위 C2와 같은 명령에서 `-Ui`는 `counter-bruno`(`tests/client_shots.gd:28`)를 고를 수 있으면 그것, 아니면 계획 끝 `-Full`에서 같은 그림 판정(결투 화면은 첫 피 한 줄 + 두 줄 = 세 줄).
- **잰다** `-Bots r09fvet,r09fvetstep,r09fvetstay`. **문**: `r09fvetstep`의 덧조건별 감점 판 A ≤ 6/60 · B ≤ 6/60, 패배 ≤ 20/60, 30~180초, 감점 없는 판이 `r09fvet` · `r09fvetstay`보다 많다. 기대(INFO): `r09fvet` A 감점 판 ≥ 50/60, `r09fvetstay` B 감점 판 ≥ 30/60. 밖이면 되돌리고 멈춰 U1을 가 · 다로 다시 묻는다(붙음에는 옮길 n이 없다).
- 이 길에서는 아래의 `pair_hatter` 몫(5177의 맞물림 문장 · C5의 R09f-1 물음 · R3 · 스토리 알림)을 `veteran_1`로 읽는다. `veteran_1`은 연계 ④의 첫 판이라 스토리 알림 줄에 든다.

### C3 — A 둘 · B 하나 (`dyers_1` · `bet_hand` · `dance_beat`)

| # | 대상 | 할 일 | 확인 |
|---|---|---|---|
| 3-1 | `data/commissions/chains/dyers_1.tres` · `variants/bet_hand.tres` · `variants/dance_beat.tres` | 글 · 덧조건 | T117 · T349 · T537 · T546 |
| 3-2 | `tests/story_tables.gd` 57행 | `[["dance_beat.tres", "physician_3.tres"], 2514]` 빼기 | T404 · T198 |
| 3-3 | `tests/score_script_tests.gd` | `bet_hand` 두 줄(135~138행)을 고쳐 씀, `dyers_1` · `dance_beat` 새 줄 넷, `ROW_COUNT` +4, 178행 주석 "(usurer_hand_s1_done은 옛 bet_hand와 같은 조건 칸 — 제 줄을 쓴다)" | T490 |
| 3-4 | `tests/swap_mod_tests.gd` 표 · `PRESERVED` | 세 줄 | T546 |

**check**(메인): `check.ps1 -Turn r09f -Ui counter-dance-beat -Budget 450`(이 장도 `commissions` 규칙이 고르지 않는다). **잰다**: `-Bots dyers1,r09fdyersstep,ugobet,r09fugolate,r09fugostep,r09fdance,r09fdanceparry -Budget 450`.
- **B 판의 문(v2 — D1)**: `r09fdanceparry`(사연대로 — 박마다 받아넘기고 열린 틈에 받아침)의 B 감점 판 ≤ 20/60이고 `r09fdance`(쥐는 손)보다 적다, 패배 ≤ 20/60, 30~180초. 밖이면 `dance_beat`를 메인이 되돌리고 뺀다(위임 — 보고서 4번 한 줄, BACKLOG R09f-2: "틈이 안 열린 판의 꾸짖음이 사연대로 한 손을 벌한다"). 그 경우 B 진짜 판이 하나라 5113 "둘 이상"은 R09g의 예비에서 채울지 보고서 4번에.
- **문**: `r09fdyersstep`(붙음) A 감점 판 ≤ 6/60 · 패배 ≤ 20/60 · 30~180초. `r09fugolate`(늦게 붙기) 같은 띠. 밖이면 n을 한 번(늦게 붙기만) 옮기고, 그래도 밖이면 그 판을 메인이 되돌리고 뺀다(5178 — 위임, 보고서 4번에 한 줄). 기대(INFO): `dyers1` · `ugobet`(모르는 손) A 감점 판 ≥ 50/60, `r09fugostep` A 감점 판 많음, `r09fdance` B 감점 판 수(R09d `r09dscold` 28/60과 견줌 — 값은 옮기지 않는다). 위 INFO의 A 감점 판은 1-9 ②로 `dyers1` · `ugobet`에 `modscore,` 줄이 보여야 센다.
- UI: `counter-dance-beat`(C2와 같은 판정 — "조건 글 세 줄 안 · 사연 잘림 없음").

### C4 — 시간 창 · 금지 둘 (`raffaele_pond` · `draper_belt` · `appeal_2`)

| # | 대상 | 할 일 | 확인 |
|---|---|---|---|
| 4-1 | 세 `.tres` | 글 · 덧조건(종은 C1의 L로 고른 값) | T117 · T517 · T546 |
| 4-2 | `tests/score_script_tests.gd` | `draper_belt` 두 줄(188~191행)을 고쳐 씀, 187행 주석 "096c2의 놀라움 둘 — draper_belt는 R09f에서 찌르기 금지(5170), dance_hall은 spar와 같은 칸", `raffaele_pond` · `appeal_2` 새 줄 넷, `ROW_COUNT` +4(= 130), 24행 이름의 의뢰 수 | T490 |
| 4-3 | `tests/swap_mod_tests.gd` 표 | 세 줄 — T546 ⑥(한 번뿐 0)이 이 C에서 처음 단언으로 선다 | T546 |

**잰다**: `-Bots pond,r09fbelt,r09fappeal,r09fappeallate -Budget 450`. **문**: `pond`의 지킨 몫(`1 − 감점 판/판 − 0점 판/판` — 감점 판은 1-9 ②로 보이는 `modscore,` 줄, 0점 판은 `score,` 줄) 40~70%(5054), 밖이면 ±10초 한 번 — 4-1의 `bell_sec`과 T490 줄은 그대로 선다(아래). 평균 30~180초. 금지 둘은 INFO(R08e-3 — 모르는 손이 잃는 몫의 바닥).

### C5 — 문서 (메인)

| 파일 | 고침 |
|---|---|
| `docs/DECISIONS.md` | "계획 R09f" 머리 한 줄 뒤 5170~5182(메인이 대신 고른 줄은 꼬리), 다음 번호에 확인(테스트 · 봇 잰 수 · 종 · 골든 같음) |
| `docs/rules/commissions.md` 덧조건 단락 | 덧조건 둘은 밀착에서 끝내기 + 버릇 피하기(굴리엘모 07)뿐 · 07의 버릇 피하기는 진짜 판에서 밀착에서 끝내기와 함께만(5160 · 5172), 카드 · 카운터는 한 줄로 잇고 결투 화면은 한 줄씩(5171), 상단 과녁 A 판은 늦게 붙기(5177) |
| `docs/BACKLOG.md` | R09d-4 · "⑤(굴리엘모 꼴 묶기)" 줄 닫음(974행 — R09f). R09e2-3 → R09g(5179). 새 줄: R09f-1 **[판 R11의 물음]** `pair_hatter` A + B의 손맛(늦게 붙기가 읽혔나 · 1주차 6일차에 너무 어려운가 — U1이 라면 `veteran_1`의 붙음) · **결투 중 조건 칸 다섯 줄을 한눈에 읽었는가**(따로 묻는다 — 라면 세 줄이라 이 물음은 빠진다) · `dance_beat` 꾸짖음 피하기(받아넘긴 뒤 틈에 스치는 손이 사연에서 읽혔나 · 틈이 안 열려 온 꾸짖음이 억울했나) · 상단 과녁 A(`bet_hand`)와 붙음 A(`dyers_1`)가 다른 손으로 느껴지나 · `raffaele_pond` 종. 봇이 띠 밖이라 뺀 판이 있으면 R09f-2 |
| `docs/story/characters.md` | 0줄이 기본(인용 글을 지켰다). 0-6에서 더한 인용이 있으면 그 줄만 |
| `docs/reports/R09f-swap-modifiers.md` | 보고 다섯. 2번에 0-4 · 0-5의 셈, T546 ⑦ · T547 ③④ INFO(카드 · 카운터 · 결투 화면 줄 수와 바닥 y), 새 걸음 열하나와 기존 `pond` · `dyers1` · `ugobet`의 `stat,` · `score,` · `modscore,` 줄과 문 견줌, 종 L과 고른 값, K1 · K2가 섰는지. 4번에 "사용자 결정 필요"의 알림 셋 |
| `docs/PROGRESS.md` · `docs/HANDOFF.md` | R09f 한 문단 / 규칙 갈래 문단 "R09f 끝 — 다음은 R09g"(앞 문단은 `HANDOFF_HISTORY.md` 머리로), 아래 스토리 갈래 알림 줄. 같은 R09 번호라 `/clear`는 200k 이상일 때만 |
| `CLAUDE.md` 9장 진행 중 ② | "R09f 끝 · 다음은 R09g" |

## 테스트 (`tests/swap_mod_tests.gd` — T546 · T547, 남는 번호 T548 · T549)

**T546 진짜 판의 덧조건 얹기 데이터**(`CommissionLibrary.load_tree("res://data/commissions")`). `R09F_FILES` = 줄기 → `{"main": "part" | "first", "part": 부위(part일 때), "mods": [["close"] | ["forbid", kind] | ["timed", kind], …]}`, `PRESERVED` = 줄기 → 인용 글.
- ① 표의 판마다 본 조건이 그대로(부위면 `TargetPartCondition` 그 부위 · `graze_penalty` 0 · `hit_penalty` 30, 첫 피면 `FirstBloodCondition` 하나), 덧조건이 표의 차례 · 종류 · `kind`와 같고 값이 5173(A 30 · 금지 25 · 빨리 30 · 종 30~120).
- ② 둘째 문단의 말: close "코앞" + "무너뜨린 뒤" · forbid kind 0 "찌르" · 1 "물러서" · 3 "부르지" · timed 0 "종" + "전에". 사연에 숫자 없음, 280자 · 줄바꿈 하나.
- ③ `PRESERVED`의 글이 `dialogue` · `success_line` · `partial_line` 가운데 하나에 그대로.
- ④ 카드 조건 줄 `SelectScript.condition_lines(c) <= SelectScript.COND_LINES`.
- ⑤ 한마디 넷(`success_line` · `fail_line` · `partial_line` · `decline_line`)이 `SETTLE_MAX` 안(상수는 Grep — T59의 것).
- ⑥ `ChainTests.ONE_OFFS`의 판 가운데 "덧조건 없는 부위 · 유효타만"이 0(C4 전에는 INFO — 표에 `raffaele_pond` · `draper_belt`가 다 들었을 때만 단언).
- ⑦ INFO: 덧조건 없는 부위 · 유효타만 파일 수(T526 ⑥과 같은 규칙), 표의 판마다 결투 화면 조건 줄 수(`SelectScript.text_lines("\n".join(c.describe()), 16, 310.0)`)와 카운터 줄 수(`text_lines("\n".join(c.describe_compact()), 18, 790.0)`).

**T547 묶은 한 줄과 화면**:
- ① 두 트리(`data/commissions` · `data/trials`)의 모든 판에서 덧조건이 하나 이하면 `describe_compact() == describe()`(글자까지).
- ② 메모리 의뢰(`Commission.new()` + `TargetPartCondition`(모자, `graze_penalty` 0) + `CloseFinishCondition.new()` + `ForbidCondition` HABIT): `describe_compact()`가 두 줄이고 둘째 줄 == `"밀착에서 끝내기 · 밖이면 -30 / 버릇 피하기 · 한 번에 -25"`(K1이 섰으면 짧은 글), `describe()`는 세 줄 그대로.
- ③ 카드: `load("…/pair_hatter.tres").duplicate(true)`의 `modifiers`를 ②의 덧조건 둘 `[A, B]`로 **갈아 끼운** 사본(덧붙이지 않는다 — C2 뒤엔 진짜 판에 이미 둘이 있어 넷이 된다. C2 전에도 재어지게 — C2 뒤에는 진짜 판도, U1이 라면 `veteran_1`)의 `condition_lines` ≤ 3. 넘치면 실패 글에 "K1".
- ④ 결투 화면: 같은 사본으로 장면을 띄워(`close_avoid_tests.gd`의 `_spawn` 꼴 — Grep) `_condition_label.get_line_count()` ≤ 5(줄 수가 0이면 — 머리 없는 실행에서 레이아웃 전 — `close_avoid_tests.gd:491~495`처럼 글 높이로 줄 수를 잰다), 바닥 `50 + 줄 수 × (줄 높이 + line_spacing)`(`ui_shots.gd:2356`의 식) ≤ 156, 본 조건 게이지가 안 보임. INFO로 줄 수 · 바닥. 넘치면 실패 글에 "K2".
- ⑤ 5172 규칙: 두 트리에서 덧조건 둘 이상인 판은 A 하나 + HABIT 하나 · 상대 버릇 `CLOSE_TELLS`. 진짜 판 트리에서 상대 버릇이 `CLOSE_TELLS`인 판의 HABIT은 A와 함께.

## T490 새 줄 (`tests/score_script_tests.gd`, `close := {"distance": CLOSE, "pressed_distance": CLOSE}`는 267행 것, `left` · `right`는 211 · 212행 것)

| 판 | 대본 | 이벤트 | 띠 | 끝 |
|---|---|---|---|---|
| `pair_hatter` | 해냄 | 몸통 스침 4 · `_dist(8, CLOSE)` · 몸통 스침 10(close) · 모자 유효타 12(close) | 100 | 참 |
| `pair_hatter` | 교전 | 몸통 스침 4 · 모자 유효타 9 | 70 | 참 |
| `pair_hatter` | 붙어 밀침 | `_dist(2, CLOSE)` · `_habit_tell(8)` · `_strike(9, BLOCKED, {"shove": true})` · `_dist(9.5, ENGAGE, "shove")` · `_dist(11, CLOSE)` · 모자 유효타 14(close) | 75 | 참 |
| `bet_hand`(고쳐 씀) | 해냄 | 몸통 스침 5 · `_dist(6, CLOSE)` · 몸통 스침 8(close) · 칼 든 손 유효타 10(close) | 100 | 참 |
| `bet_hand`(고쳐 씀) | 교전 | 몸통 스침 5 · 칼 든 손 유효타 9 | 70 | 참 |
| `dyers_1` | 해냄 | 몸통 스침 4 · `_dist(6, CLOSE)` · 칼 든 팔 유효타 7(close) | 100 | 참 |
| `dyers_1` | 교전 | 몸통 스침 4 · 칼 든 팔 유효타 9 | 70 | 참 |
| `dance_beat` | 해냄 | 막힘 3 · 막힘 6 · 몸통 스침 8 · 막힘 11 · 몸통 유효타 14 | 100 | 참 |
| `dance_beat` | 막기만 | 막힘 3 · 6 · 9 · `_habit_tell(11)` · 막힘 12 · 몸통 유효타 16 | 75 | 참 |
| `raffaele_pond` | 창 안 | 몸통 스침 8 · 칼 든 팔 유효타 20(right), elapsed 20 | 100 | 참 |
| `raffaele_pond` | 늦음 | 몸통 스침 8 · 칼 든 팔 유효타 125(right), elapsed 125 | 70 | 참 |
| `draper_belt`(고쳐 씀) | 해냄 | 머리 스침 5(left) · 몸통 유효타 9(right) | 100 | 참 |
| `draper_belt`(고쳐 씀) | 찌름 | 몸통 막힘 4(가운데) · 몸통 유효타 9(left) | 75 | 참 |
| `appeal_2` | 해냄 | `_dist(3, FAR, "withdraw")` · `_dist(5, ENGAGE)` · 몸통 유효타 9 | 100 | 참 |
| `appeal_2` | 물러섬 | `_dist(3, FAR)` · `_dist(5, ENGAGE)` · 몸통 유효타 9 | 75 | 참 |

종 줄은 30~120의 어느 `bell_sec`에서도 선다(20초 < 30, 125초 > 120). 주석 한 줄 "R09f의 덧조건 얹기(결정 5170~5177): 본 조건 그대로, A -30 · B · 금지 -25 · 빨리 -30".

## 봇 걸음 (`tests/verify.ps1`, `-Bots`로만 — `-Stats` 목록 밖. 모두 `-Commission <그 판> -Opening 3 -Nine -Runs 60`, `R` = `-FinishReact 0.25`)

| 걸음 | 더하는 인자 | 손 |
|---|---|---|
| `r09fhat` | `-Tier 1 -Finisher top -Habits` | 모르는 손 |
| `r09fhatstep` | `r09fhat` + `-CloseFinish` R | 붙음(상단 — 안 서는 것이 기대) |
| `r09fhatlate` | `r09fhat` + `-CloseAt 2` R | **늦게 붙기(문)** |
| `r09fhatstay` | `r09fhat` + `-Route close` R | 머묾 |
| `r09fdyersstep` | `-Tier 6 -Counter arm -Finisher arm -CloseFinish` R | **붙음(문)** — 모르는 손은 기존 `dyers1` |
| `r09fugolate` | `-Tier 5 -Finisher top -CloseAt 2` R | **늦게 붙기(문)** — 모르는 손은 기존 `ugobet`(마지막 단 — 보고서에 단을 함께) |
| `r09fugostep` | `-Tier 5 -Finisher top -CloseFinish` R | 붙음(상단) |
| `r09fdance` | `-Tier 5 -Habits` | 모르는 손(쥐는 손) |
| `r09fdanceparry` | `-Tier 5 -Guard parry -Jitter 0.15 -Habits` | **사연대로(문, v2 — D1)**: 박마다 받아넘기고 열린 틈에 받아친다(기존 `dance`는 `-Jitter 0`에 `-Habits`가 없어 따로) |
| `r09fbelt` | `-Tier 8` | 모르는 손(가운데 마무리 = 찌르기) |
| `r09fappeal` | `-Tier 2` | 모르는 손 |
| `r09fappeallate` | `-Tier 2 -Route late` | 물러서는 손 |

(열둘 — 시간 창은 기존 `pond`. U1이 라면 "C2-라"의 셋이 더해진다.) **거름 식**(새 줄 넷 — 기존 줄의 목록에 끼우지 않는다, v2 — T2): A + B `r09fhat` · `r09fhatstep` · `r09fhatlate` · `r09fhatstay` → stat · score · modscore · habit · dist / A `r09fdyersstep` · `r09fugolate` · `r09fugostep` → stat · score · modscore · dist / B `r09fdance` · `r09fdanceparry` → stat · score · modscore · habit / 금지 `r09fbelt` · `r09fappeal` · `r09fappeallate` → stat · score · modscore · dist · retreat. 정규식은 옆 줄과 같은 `'^(…),'` 꼴.

## 확인

믿는 바탕: e7e0200(R09e2 끝의 check OK — 결정 5169). 모든 명령은 `C:/godot/bravi-r02b`에서 메인이 **전경으로**, `PARTIAL`이면 같은 명령을 다시.

```
powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r09f -Budget 450
```

- **C1 뒤**: `CHECK: OK` — T546(빈 표) · T547 ①~⑤ · T523 · T198 · T404 OK, 걷기 · 이벤트 골든 same, 통계 층 같음(새 인자를 안 준 줄. 1-9 ②로 거름 줄을 옮긴 `dyers1` · `pond` · `appeal2` · `ugobet`도 같다 — 덧조건이 아직 없어 `modscore,` 줄이 안 선다), 바탕 재기에서 `r09fhatlate`의 `stat,` 줄이 `r09fhat`과 다르고(꼬리표 `,closeat=2`) `dist,` 줄의 밀착 몫 > 0(T1 — 같으면 1-4의 `in_out`이 안 선 것이라 멈춤), UI 같음(덧조건 둘인 판이 아직 없다 — 다르면 멈춤). 고른 테스트에 없으면 같은 명령에 `-Tests swap_mod,overlay,stage6,chain`.
- **C2 · C3 · C4 뒤**: T546 · T547 · T523 · T537 · T535(⑨ — 03 · 07 · 14가 처음 단언에 든다, 0-7) · T517(C4) · T490 · T117 · T349 · T59(`client_line_tests`) · T404 · T198 · `habit_tests` · `pair_tests` · `character_tests` OK(고름에 없으면 `-Tests swap_mod,overlay,close_avoid,timed,score_script,client_line,chain,stage6,habit,pair,character`). 걷기 골든(`story_walk_*` · `tale_walk_*` · `tale_walk_42` · `_nostory`) **same** — 움직이면 멈추고 `golden_day_diff`로 칸을 본다(덧조건은 걷기가 비우고 기록 손에는 감점 0 — T525). 이벤트 골든 same. 통계 층이 다르면 `score,` · `modscore,` 줄뿐인지 본다 — `stat,` 줄이 다르면 덧조건이 판정에 샌 것이라 멈춤. UI는 그 C의 절에 적은 장만(C2 · C3은 `-Ui`로 명시).
- **계획 끝**: `check.ps1 -Turn r09f -Full -Long -Budget 450`(데이터 일곱 · UI 바탕이 바뀌었다 — R08f와 같은 꼴). playtester는 부르지 않는다 — 결투 화면 다섯 줄은 UI 찍기와 그림 판정 하위 에이전트가 보고, 손맛은 판 R11(R09f-1).

## 스토리 갈래에 알릴 파일 (`C:/godot/bravi-096e2` — 읽기만 했다)

- `data/commissions/chains/dyers_1.tres` · `chains/appeal_2.tres` — 덧조건 · 둘째 문단 · 반쯤 해냄 · 못 해냄 한마디(로드맵 5절 — 스토리가 고치기 전에 HANDOFF 알림 줄로). 변형 다섯(`pair_hatter` · `dance_beat` · `bet_hand` · `raffaele_pond` · `draper_belt`)도 같은 칸.
- `tests/story_tables.gd` `PAIRED` 두 줄 뺌 · `tests/stage6_tests.gd` `_w2_key`의 덧조건 꼬리 — 그쪽이 새 판을 더하며 `PAIRED`를 고치면 행을 합친다(덧조건이 있는 판끼리는 이제 T198에서도 다른 조합).
- `tests/score_script_tests.gd` `ROW_COUNT` 119 → 130 · 이름의 수, `tests/verify.ps1` 걸음 열둘(라면 열다섯)과 거름 줄 다섯 · 기존 거름 목록 셋에서 뺀 이름 넷 — 합칠 때 행 수의 합(R08g-2).
- U1이 라면 `data/commissions/chains/veteran_1.tres`(연계 ④ 첫 판 — 덧조건 · 둘째 문단 · 못 해냄 한마디)와 `story_tables.gd` 54행의 짝 한 줄.
- `scripts/commission/commission.gd`(`describe_compact`) · `commission_select.gd` · `counter.gd` — 덧조건 둘인 판이 없으면 한 줄도 다르게 돌지 않는다. 스토리가 덧조건 둘을 쓰려면 5172(A + 07 HABIT뿐).
- `tests/duel_bots.gd` · `duel_stats.gd` · `run_duel_stats.ps1`(`--close-at`) — 안 주면 그대로.

## 커밋 단위

- C0: 이 계획(검토 통과 뒤, 메인).
- C1 · C2 · C3 · C4: 위 각 절, check OK와 그 C의 "잰다"가 문을 지난 뒤 하나씩(잰 수는 C5 보고서). U1이 서면 C2는 커밋하지 않고 되돌린 채 멈춘다. 답이 라면 "C2-라"가 문을 지난 뒤 그것을 C2로 커밋한다.
- C5: 문서.

## 위험

- **R1 상단 과녁의 A가 사람 손으로 안 섬** — 붙음은 상단 -0.02초(R09d), 머묾은 밀착 피격으로 패배 52/60이었다. 늦게 붙기는 그 사이(밀착에 짧게)지만, 07 · 14의 치고 빠지기는 밀착에서도 교전으로 물러나 무너뜨림이 교전에서 날 수 있다 — 그러면 다시 붙음(상단 안 섬)이다. C2 · C3의 문이 본다. `bet_hand`는 빼도 위임 안이고, design 검토가 원하면 처음부터 중 · 하단 과녁 판(`chains/fathers_sword_1` 칼 든 팔 · `chains/lace_1` 다리 — 사연을 새로 써야 해 이 계획 밖)으로 바꾸는 것을 다음 덧계획에 둔다.
- **R2 결투 화면 다섯 줄** — 패널 바닥까지 약 3.5px. 글꼴 · 줄 간격이 어림과 다르면 T547 ④가 막고 K2(결투 화면도 묶은 짧은 한 줄 — `duel_hud.gd` 한 줄). 처음 서는 다섯 줄이라 판 R11에 읽힘을 묻는다(R09f-1).
- **R3 1주차의 무거운 판** — `pair_hatter`(6일차)가 진짜 판에서 A · B가 처음 서는 판이고 둘이 한꺼번이다. 짝(`pair_baker`)으로 쪽을 바꿀 수 있고 해냄 문턱은 그대로다. 판 R11의 물음.
- **R4 짝 표와 T198** — `_w2_key`를 고치지 않고 `PAIRED`만 빼면 T198 ②가, 빼지 않으면 T404가 깨진다(근거). 5176이 둘을 함께 고친다.
- **R5 사연 280자** — `pair_hatter` · `raffaele_pond` · `dance_beat`가 빠듯하다(어림 265~278). 넘치면 각 판의 "줄일 곳".
- **R6 `dance_beat`의 셈** — 5단의 고유 패턴은 모두 3~4타라 박마다 막으면 셈이 패턴 끝에서 3에 닿는다(판의 절 근거). v2는 "마지막 박을 받아넘기면 크게 열린대요"를 지우고 "박이 끝나 열린 틈에 스치기"(셈을 0으로 — `reset_on_touched`)를 가르친다. 남는 몫은 틈이 안 열린 판(12일차에 안 열릴 확률 — 패리 약 0.11 · 막힘 0.36)의 꾸짖음 — C3의 `r09fdanceparry` 문이 재고, 밖이면 판을 뺀다. 손으로 읽히는지는 판 R11(R09f-1).
- **R7 통계 층의 기존 걸음** — `pairhat` · `dance`(499행 — 이미 `modscore`를 보임)와 `dyers1` · `pond` · `appeal2` · `ugobet`(1-9 ②로 새 거름 줄에 옮김)에 판이 바뀌는 C(C2 · C3 · C4)에서 `modscore,` 줄이 새로 선다 — 그 C의 통계 층 바탕이 그만큼 다르다. C1에서는 거름 줄을 옮겨도 덧조건이 없어 출력이 같다. `stat,` 줄이 같으면 기대한 차이(확인 절).
- **R8 스토리 갈래와의 겹침** — 연계 판 둘(라면 셋 — `veteran_1`) · 테스트 표 셋. 0-3이 먼저 본다.

## 검토 대응 (1회차 → v2)

- **D1** — "판마다 바꾸는 것" `dance_beat`: 5단 고유 패턴 다섯(3 · 3 · 3 · 4 · 4타)이 모두 셈 3에 닿음을 `opponent_05.tres` 행으로 적고, 받아넘김 문장을 지워 "박이 끝나 열린 틈에 스치기"로 갈음. 아는 손 봇 `r09fdanceparry`와 B 판의 문(C3), 목표 3 · R6 · R09f-1을 그에 맞춤.
- **D2** — "사용자 결정 필요" U1: 라(추천 — `veteran_1`에 A + B 붙음)를 더하고 가에 "5160의 '넷 모두'를 거스름"을 적음. 새 절 "C2-라"에 후보를 고른 까닭 · 사연 · 한마디 · 작업 표 · T490 줄 셋 · 봇 걸음 셋 · 문. 0-2 · 0-3 · 커밋 단위 · 스토리 알림 · T547 ③에 라의 갈래.
- **T1** — 1-4: `_apply_route` 대신 466~469행 곁에 `cfg["in_out"]`, `--route`와 함께면 오류, 535 · 1149행 조건에 `_close_at > 0`. C1 바탕 재기와 "확인" C1에 `r09fhatlate` ≠ `r09fhat`(꼬리표 `,closeat=2`) · `dist,` 밀착 몫 > 0.
- **T2** — 1-9 · "봇 걸음": 새 걸음의 거름 식 넷을 적고, `dyers1` · `pond` · `appeal2` · `ugobet`을 modscore를 보는 새 거름 줄로 옮김(`pairhat` · `dance`는 499행에 이미). R7 · "확인" C1(C1에선 같음, 판이 바뀌는 C에서 `modscore,` 줄이 섬), C3 · C4의 셈 자리.
- **권고(tech)** — 0-7(T535 ⑨ 최솟값 — 쓸 때 0.14초)과 확인 목록의 T535, C2 · C3 check의 `-Ui`, T547 ③ 사본은 `modifiers`를 갈아 끼움, `_w2_key` 꼬리는 넷째 조각(1-8), T547 ④ 줄 수 0이면 높이로. **권고(design)** — R09f-1에 "결투 중 조건 칸 다섯 줄을 한눈에 읽었는가"를 따로.
