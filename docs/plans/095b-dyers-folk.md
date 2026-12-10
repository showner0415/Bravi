# 계획 095b — 염색장 사람들: 토마소 S1 · 넬라 S1 판 둘 + 소식 둘

- 계획 번호: 095b(095의 덧계획 — 2701이 나눈 둘째 조각) · 버전 **v1** · 2026-12-10
- 개발 단계: 6단계 뒤의 메인 스토리 묶음(진행 중 ①). 로드맵 `docs/plans/091-long-run-roadmap.md`의 095 줄 · 메인이 대신 고르는 묶음. 사용자 2026-12-10 "95b 진행해줘".
- 작업 나무: `C:\godot\bravi-095`, 가지 `story-095b`(머리 `9c933a2` = 095 끝 `b97d585` + 공용 `stage6-content` `5ac201b` + `story-096e` `8d795e6`). 096e의 C3(문서)는 이 나무에 없다.
- 번호: 결정 **2710~2722**, 새 테스트 ID 0 · 새 테스트 파일 0(같은 ID의 표 · 줄 · 수만 고친다 — T410 · T490 · 규칙 갈래 ④ · 명단). 결정 2606~2617은 096e의 것이라 쓰지 않는다.

## 사용자에게 물을 것

- **없다.** 단계를 넘지 않고(091 안), 묶음 범위(2701의 095b 줄)를 바꾸지 않는다. 상대 · 날 · 소식의 고름은 메인이 위임한 고름이다. 095c의 자리가 하나 모자란 것(2722)은 095c를 계획할 때 메인이 고른다.

## 근거

- **095 계획 v1** 170~184행 "덧계획 095b · 095c의 뼈대"(095b 칸 · 공통 · 골든), 결정 2701(조각 셋 · 판 넷 + 소식), 2705(바르톨로 잦음 — BACKLOG 080c-7), 2707(문 꼴 — 토마소 · 넬라 S1 모두 `knot.dyers` 하나, `tomaso_helped` · 두 갈래 사본을 버림, 토마소의 글은 `first_blood_poor`의 결과에 기대지 않음, 노트의 S1 줄은 판을 세울 때 고침).
- **096c2 계획 v1**(`docs/plans/096c2-surprise-tales.md`): 79일차 뒤 머리 날 파일의 본(2573 — 꼬리 사본 + 머리 − 그 의뢰인의 판, `days` 한 줄은 단언하는 PowerShell), 날 고르기의 규칙(2572 — T406 ③ ④ · T409 ⑥ · T429 · T420 ③ · `late_base` 꼬리 금지), 표 · 테스트(2576), 골든 견줌(2577), 작업 목록 · 확인 절의 꼴.
- **규칙 문서** `docs/rules/commissions.md` 62행: 이름 있는 인물의 막간 판은 연계의 매듭 표시(`knot.<연계>`) 하나만 문으로.
- **노트** `docs/story/characters.md`: `tomaso` S1(270행 — 지금 문이 `tomaso_helped`로 적힘, 〔노트만 → 095〕), `nella` S1(284행 — 두 갈래로 적힘, 〔노트만 → 095〕), `raffaele` S1(298행 — "095가 하나 더(빨래터와의 약조)"), `ugo`(534~546행 — 겉 "정한 값이면 누구의 짐이든", 속 "품삯이 끊긴 밤 … 칼 팔에 화살", 버릇 "칼 팔을 세 번 스치면 옛 상처를 감싸고 발목을 벤다"), `marzia`(491~503행 — 겉 "적힌 잣대대로 … 규칙 밖의 사정은 듣지 않는다", 버릇 "허리를 두 번 스치면 되묻는다").
- **자리 표** `docs/story/characters-audit.md` 42~44행(토마소 2 · 넬라 3 · 라파엘레 2 — 판 = 서로 다른 의뢰 파일 + 이름이 낱말 머리로 든 소식, 7행), 56 · 68행(배정).
- 코드 · 데이터로 확인한 것(이 파일을 쓸 때):
  - 꼬리의 위상: n일차 = `tail_b((n − 15) mod 7 + 1)`. `late_base`(`throw_match_s1_late`)가 든 꼬리는 b2 · b4 · b5 · b7이라(`tests/character_tests.gd` 863행 `late_placement_problems` — `day_*` 파일에 서면 ⑤ 라) 79~91일차에서 머리 날 파일이 설 수 있는 날은 **80(b3) · 83(b6) · 85(b1)** 와 이미 찬 87(b3) · 90(b6)뿐이다. 92~98은 T420 ③.
  - 앞 셋에 드는 꼬리 판(의뢰인 × 상대 · 틀): b3 = `milliner_hold` | `milliner_hold_s1_done`(클라라 × 06 받아 주기) → `first_blood_usurer_pre_exam`(× 03 첫 피) | `usurer_exam`(× 13 대련, 문 `knot.masterpiece`) → 오르솔라 × 07 | 05 팔. b6 = `dance_shove` | `dance_shove_s1_done`(오르솔라 × 07 | 05 팔) → `first_blood_pre_gown`(× 01 첫 피) | `draper_gown`(× 12 손). b1 = `usurer_hand` | `usurer_hand_s1_done`(비토리오 × 06 손) → `legs_only` 셋(오르솔라 × 02 다리). 꼬리 일곱에 토마소 · 넬라의 판은 없다 — 머리 날 파일은 꼬리 전체 사본 + 머리다.
  - `tests/chain_tests.gd`: `GATED_ONE_OFFS`(22~23행 — 세 줄), `_once_errors`(939행 — 한 번뿐인 판은 **그날 날 파일의 첫째**라 한 날에 하나), `_gate_errors`(문은 `knot.<c>` 하나). T429(1282행)는 날 파일의 거르지 않은 앞 셋을 본다. T428 `_face_errors`(1116행): 새 얼굴의 상대가 이야기 판으로 첫 판 뒤에 서는 것은 된다(13 첫 판 46 · 14 첫 판 62).
  - 열쇠(T404 `_combo_key` — 조건 스크립트 + 부위 + 상대): 14 우고 = 첫 피(`relic_1`) · 무장 해제(`relic_4`) · 몸통(`physician_2`) · 손(`bet_hand`). 13 마르치아 = 몸통(`masterpiece_1`) · 받아 주기(`masterpiece_2`) · 대련(`masterpiece_3` · `usurer_exam` — `PAIRED`) · 무장 해제(`wedding_1`). **팔 × 14 · 첫 피 × 13은 0.**
  - T349 ④ 낱말 표(`tests/habit_tests.gd` 595행): 13 "되묻" · 14 "옛 상처".
  - 소식(`scripts/story/story_text.gd` 163 · 250행): 장의 첫날 + `wait_days`의 폐점에 하나, 장 사건이 있는 날은 서지 않음, `wait_days` 1~(다음 장 첫날 − 이 장 첫날 − 2), 열쇠가 다시 오는 날 금지, 같은 자리 두 줄은 requires · excluded로 배타. 4장 `scar`(46) — 쓴 자리 1 · 3 · 7 · 8 · 9 · 10 · 11 · 12, 열쇠 `scar_nino`가 다시 오는 날 2 · 4(`decline_returns 2` · `decline_wait_days 2`) → **빈 자리 5 · 6**. 소식은 골든에 실리지 않는다(`tests/golden/*`에 소식 id 0건 — 걷기의 `walknews,` 줄에만).
  - `data/day_schedule.tres`: `load_steps=181`, 날 ext 마지막 `d_day90`(35행), 이야기 ext 마지막 `t_dance_hall`(174행), 소식 ext 마지막 `n_physician_queue`(192행), `days` 196행 · `tales` 197행(끝 `ExtResource("t_dance_hall")])`) · `news` 200행(끝 `ExtResource("n_physician_queue")])`). 꼬리 ext id `tb_1`(43행) · `tb_3`(45행).
  - 수를 박은 테스트: `tests/score_script_tests.gd` `ROW_COUNT 74` · `KIND_COUNT 10`, 규칙 갈래 ④ "의뢰 트리의 수 125" — `tests/sequence_tests.gd` 193행 · `tests/timed_tests.gd` 239행 · `tests/provoke_tests.gd` 270행.
  - 명단: `tests/counter_art_tests.gd` `PORTRAITS`(26행에 096c2 줄), `tests/stage_tests.gd` `ASSIGNED`(32행), `tests/second_opponent_tests.gd` 182행(13의 의뢰) · 184행(14의 의뢰).
  - 이름 `porter_price` · `washer_bank` · `dyers_pact` · `washer_downstream` · `day_80` · `day_85` · ext id `105_*` · `106_*`, 결정 2710~2722 — 저장소에 0건.

## 목표와 범위

이번 작업으로 확인할 결과:

1. **토마소 S1이 판으로 선다**: `knot.dyers`가 있는 손의 80일차 첫 손님으로 품팔이 토마소가 와서, 순례철 성문 밖 짐꾼 삯을 처음 제 입으로 불렀다며 길잡이 우고(× 14)의 칼 든 팔에 한 줄을 청한다. 사연은 `first_blood_poor` 사연의 사실(석 달 치 삯 · 도둑 소리)만 되받고 그 판의 결과는 말하지 않는다.
2. **넬라 S1이 판으로 선다**: `knot.dyers`가 있는 손의 85일차 첫 손님으로 세탁부 넬라가 와서, 웅덩이 뒤 맑아진 윗물 자리를 견직 길드가 명부에 올리며 세운 시험관 마르치아(× 13)에게 피 한 방울을 청한다(라파엘레와의 약조는 명부에 없다는 길드에 아낙들의 말도 셈에 넣으라고).
3. **소식 둘**: `knot.dyers` 손에는 4장 첫날 + 5일 폐점에 라파엘레 · 넬라의 약조(`dyers_pact`), 없는 손에는 같은 자리에 "넬라네 아낙들은 여태 강 아래로 내려가 헹군다"(`washer_downstream`).
4. 문이 없는 손에게 80 · 85일차는 그날 꼬리(`tail_b3` · `tail_b1`)와 같은 목록으로 돈다.
5. 새 의뢰 둘이 T490 대본 채점 줄로 점수 띠를 지난다(봇 단계 0).
6. `check.ps1 -Turn story-095b -Budget 450 -Steps storygold500` → `CHECK: OK`(골든을 다시 쓴 뒤). 골든의 처음 다른 날은 80이고 새로 나타나는 판 이름은 `porter_price` · `washer_bank`뿐이다.

범위 밖: 095c(실비오 · 멧돼지 · 마테오), 늦은 단, 새 그림 · 무대 · 상대 파일 · `scripts/` · 봇 단계 · 이벤트 골든 0, 테스트 함수 0줄(표 · 줄 · 수만).

## 설계 결정

2710. **이 계획의 폭**(대신 고름 — 2701의 095b 줄 안): 의뢰 둘(`variants/`), 이야기 둘(`data/tales/`), 머리 날 파일 둘(새), 소식 둘(새), 일정의 칸 둘 · ext 여섯 · `tales` 둘 · `news` 둘, 노트 다섯(토마소 · 넬라 · 라파엘레 · 우고 · 마르치아 — 뒤 둘은 나오는 판만), 표 · 명단 · T490 줄 · 규칙 갈래 ④의 수, 실제 일정 골든 넷. 두 의뢰 모두 `success_flags` · `sets_flags` · `excluded_flags` · 짝 없음 — 문 하나뿐(2711). 되돌리기: 쉽다(아래 "되돌리기").

2711. **문의 꼴 — 2707 그대로 `knot.dyers` 하나, 노트를 데이터에 맞춘다**: 두 의뢰 모두 `requires_flags = ["knot.dyers"]`. `knot.dyers`는 dyers_3을 정산하면 결과와 상관없이 서고, 그 손은 dyers_1(넬라) · dyers_2(토마소) · dyers_3(라파엘레)을 모두 만난 손이다(dyers_1은 `tomaso_helped`를 요구하지 않는다 — 첫 판을 두 번 거절한 손도 매듭이 서면 토마소 S1을 받는다). 노트 270행의 "`tomaso_helped`가 있는 손에서만 · 두 번 거절한 손에는 서지 않는다"와 284행의 "없는 손에서도 판은 서되"를 이 꼴로 고친다(2718). 테스트 함수 0줄(`_gate_errors` · T406 `_flags_with_head_requires`를 열지 않는다). 되돌리기: 쉽다.

2712. **토마소의 판 `porter_price`**(대신 고름 — 상대 · 조건 · 값):

| 날 | 누가 | 왜 지금 우리 가게에 오는가 | 무엇을 걸고 | 조건 × 상대 · 무대 | 노트의 어느 칸 |
|---|---|---|---|---|---|
| 80(`tail_b3`) | 품팔이 토마소 | 순례철 끝물 성문 밖에서 짐을 지는데, 짐꾼 삯은 늘 길잡이 우고가 정했다. 처음 제 입으로 값을 불렀고, 우고는 "칼로 부른 값이면 듣겠다" 한다 | 제가 부른 짐꾼 삯(짐 하나에 두 닢) | **지정 부위 칼 든 팔 · 유효타만 × 14 우고**(새 열쇠) · 골목 | S1(〔노트만 → 095〕 → 〔판〕), 장점이 곧 약점(낮춤 — 이번엔 "깊게는 마시고요"로만 남는다) |

- 상대를 고른 까닭: ① 우고는 "정한 값이면 누구의 짐이든"의 사람 — 값을 정하던 쪽 앞에서 처음 값을 부르는 판이 S1의 뜻(값을 부른다)과 바로 맞물린다. 우고의 속("품삯이 끊긴 밤")도 품삯이라 3막에서 둘을 다시 엮을 실이 남는다(이 판의 글은 그 속을 말하지 않는다 — `knot.relic` 없는 손에도 서므로). ② 바르톨로가 아니다(080c-7). ③ 05 · 08 · 11 · 12(곧 늦은 단이 바뀜)를 피했고 14는 096e의 6단 "버텨 서기"(79일차부터)가 막 섰다 — 80일차 판이 그 단을 일정 밖 한 번 더 보인다.
- 조건을 고른 까닭: 팔은 우고의 버릇("칼 팔을 세 번 스치면 … 발목을 벤다")과 맞물려 관찰의 판이 된다 — 팔을 세 번 스치기 전에 다른 데로 자세를 깎고 팔로 끝내거나, 버릇의 발목 베기를 읽고 받는다(원칙 4). 남은 열쇠 가운데 머리(토마소의 놀라움 `dyers_2`와 겹침) · 다리(길잡이의 밥줄 — 낮춤의 사람이 청하지 않는다)를 버렸다.
- 칸: 조건 sub_resource(`target_part 3` · `graze_penalty 0` · `hit_penalty 30`)와 자세 칸(7 · 3)은 `variants/raffaele_pond.tres` 그대로(같은 연계에 문 달린 한 번뿐인 판). 값(임시): 보수 25 · 팁 10 · 평판 `{"accept": 1, "success": 3, "fail": -1, "win": 1}` · 흥정 별 2 — S0(12 · 6)보다 크고 연계 판(dyers_2 15 · 8)보다 큰 "제 값". 무대 골목(`alley` — 우고의 판과 같음) · 그림 `tomaso.png`. 상대 `opponent_14.tres`.

2713. **넬라의 판 `washer_bank`**(대신 고름):

| 날 | 누가 | 왜 지금 우리 가게에 오는가 | 무엇을 걸고 | 조건 × 상대 · 무대 | 노트의 어느 칸 |
|---|---|---|---|---|---|
| 85(`tail_b1`) | 세탁부 넬라 | 웅덩이가 찌꺼기를 받아 윗물이 맑아지자 견직 길드가 그 자리를 비단 헹굴 자리로 명부에 올린다. 라파엘레와의 약조는 명부에 없다며 시험관 마르치아를 세웠다 | 아침 물(빨래터가 먼저 쓴다는 약조)과 아낙들의 말 | **첫 피 × 13 마르치아**(새 열쇠) · 광장 | S1(〔노트만 → 095〕 → 〔판〕), 속의 필요(아낙들의 목소리 — 적힌 명부 앞의 적히지 않은 말) |

- 상대를 고른 까닭: 마르치아의 겉("적힌 잣대대로 … 규칙 밖의 사정은 듣지 않는다")과 넬라의 속(아낙들의 목소리)이 명부 대 약조로 맞선다. 적힌 규칙대로 하는 사람이라 "피 한 방울이면 길드 규칙대로 물러선다"가 그녀에게서 읽힌다. 바르톨로가 아니고 곧 바뀌는 넷도 아니다. 13은 096e의 6단 "열어 둔 물음"(59일차부터).
- 조건을 고른 까닭: 넬라는 "셔츠는 털끝도 베지 말라"던 사람(놀라움 `washer_hand`)이라 가장 가벼운 조건이 맞다. 13의 남은 열쇠 가운데 손 · 팔 · 다리는 베틀 앞의 시험관을 다치게 하는 판이 되어 버렸다.
- 칸: 조건은 첫 피 기본값(`first_blood_poor.tres`의 sub_resource — 몸 100 · 머리 40). 자세 칸(7 · 3)과 값(임시) 보수 40 · 팁 20 · 평판 `{"accept": 1, "success": 3, "fail": -1, "win": 1}` · 흥정 별 2는 `variants/washer_ledger.tres` 그대로(넬라의 판). 무대 광장(`piazza` — `dyers_1` · `washer_ledger`와 같음) · 그림 `nella.png`. 상대 `opponent_13.tres`.

2714. **날의 까닭**(대신 고름. 규칙은 096c2 2572 그대로 — 머리가 선 줄 · 뺀 줄 모두 앞 셋 같은 상대 없음(T406 ③) · 날 파일과 뺀 줄의 앞 셋에 져 주기 없음(T409 ⑥) · 이웃한 같은 틀 없음(T406 ④) · T429 · 92~98 금지(T420 ③) · `late_base` 꼬리 금지 · 한 날에 한 번뿐인 판 하나(T410 `_once_errors`)):

| 날(꼬리) | 토마소 × 14(팔) | 넬라 × 13(첫 피) | 고름 |
|---|---|---|---|
| 79 · 81 · 82 · 84 · 86 · 88 · 89 · 91 | `late_base` | `late_base` | 금지 |
| 80(b3) | **됨** — 앞 셋 14 · 06 · 03\|13, 팔 → 받아 주기 | `knot.masterpiece` 손의 앞 셋에 13이 둘(× `usurer_exam`) | **`porter_price`** |
| 83(b6) | 팔 → 오르솔라의 팔(T406 ④) | 됨 — 13 · 07\|05 · 01\|12 | 095c에 남김(2722) |
| 85(b1) | 됨(예비) — 14 · 06 · 02, 팔 → 손 | **됨** — 13 · 06 · 02, 첫 피 → 손 | **`washer_bank`** |
| 87 · 90 | — | — | 096c2가 씀 |
| 92~98 | T420 ③ | T420 ③ | 금지 |

- T429(거르지 않은 앞 셋의 사람): 80 — 토마소 · 클라라 · 클라라 / 우고 · 베아트리체 · 베아트리체, 85 — 넬라 · 비토리오 · 비토리오 / 마르치아 · 베아트리체 · 베아트리체. 의뢰인이면서 상대인 사람 없음.
- T409 ⑥(거르지 않은 앞 셋): 80 = 머리 · `milliner_hold` · `milliner_hold_s1_done`, 85 = 머리 · `usurer_hand` · `usurer_hand_s1_done` — 져 주기 없음. 머리를 뺀 줄은 꼬리 그대로.
- 차례: 토마소가 넬라를 이 가게로 데려왔으므로(`washer_ledger` "토마소 아저씨가 … 따라왔거든요") 토마소가 먼저. 두 매듭을 다 가진 손의 머리는 80 · 85 · 87 · 90(095c가 83을 쓰면 80 · 83 · 85 · 87 · 90)이 된다.
- 83을 비운 까닭: 095c의 실비오 S1(× 06)이 79~91에서 설 수 있는 단 하나의 날이 83이다(80 · 85는 앞 셋에 06이 이미 있고, 90은 문 없는 손의 앞 셋에 `sister_hat` × 06이 온다). 2722.
- 79~85는 096c2가 "반반 손의 5장 띠 68~78 · 엔딩 85 이하"를 피하려 비운 창이다. 79~91에서 `late_base` · 87 · 90을 빼면 80 · 83 · 85만 남아 이 창을 피할 수 없다 — 걷기의 `band`로 본다(W2).
- 작업 0e가 꼬리 파일로 이 표를 다시 센다. 다르면 C1a 전에 멈추고 메인이 고른다.

2715. **자리 · 날 파일 · 일정**(096c2 2573의 꼴):
- 의뢰 `data/commissions/variants/porter_price.tres` · `washer_bank.tres`, 이야기 `data/tales/porter_price.tres`(`from_day 80`) · `washer_bank.tres`(`from_day 85`) — `data/tales/draper_belt.tres`의 꼴(`chain` · `chapter` 빔, `until_day` · `decline_returns` · `decline_wait_days` 0).
- 날 파일(새, `base_guests 5`): 꼬리 파일을 복사해 머리를 맨 앞에 넣는다(손으로 옮기지 않는다). 꼬리에 두 의뢰인의 판이 없어 빼는 판은 0.
  - `data/days/day_80.tres` = `porter_price` + `tail_b3`의 목록 전부(13). ext id `105_porter_price`, `load_steps` 16 → **17**.
  - `data/days/day_85.tres` = `washer_bank` + `tail_b1`의 목록 전부(14 — 원본의 `ExtResource("97_draper_gown"),ExtResource("6_sister_hat")` 사이 빈칸 없음도 그대로). ext id `106_washer_bank`, `load_steps` 17 → **18**.
  - 기대(T409 ⑤가 꼬리에서 다시 지음 — 79일차 뒤라 사본 · 문 자리 판이 모두 선다): `day_80` = porter_price · milliner_hold · milliner_hold_s1_done · first_blood_usurer_pre_exam · usurer_exam · dance_shove · dance_shove_s1_done · throw_bet · throw_bet_s1_kept · throw_bet_s1_failed · first_blood · sister_hat · sister_hat_s1_kept · sister_hat_s1_failed, `day_85` = washer_bank · usurer_hand · usurer_hand_s1_done · legs_only · legs_only_s1_kept · legs_only_s1_failed · first_blood_pre_gown · draper_gown · sister_hat · sister_hat_s1_kept · sister_hat_s1_failed · throw_bet · throw_bet_s1_kept · throw_bet_s1_failed · feather_cut. 표와 꼬리 파일이 다르면 꼬리 파일이 맞다 — 보고.
- 일정(`data/day_schedule.tres`): ext 여섯 — `d_day80` · `d_day85`(`d_day90` 35행 뒤), `t_porter_price` · `t_washer_bank`(`t_dance_hall` 174행 뒤), `n_dyers_pact` · `n_washer_downstream`(`n_physician_queue` 192행 뒤). `load_steps` 181 → **187**. `days`의 80 · 85번째 칸(인덱스 79 · 84) `ExtResource("tb_3")` · `ExtResource("tb_1")` → `ExtResource("d_day80")` · `ExtResource("d_day85")`. `tales` 끝에 둘(날 차례), `news` 끝에 둘(`dyers_pact` · `washer_downstream` — 끝에 두어 같은 날 다른 소식보다 뒤). 그 밖의 칸 · `loop_from` · `chapters` 0 변경.
  - `days` 한 줄은 8KB가 넘어 096c2의 꼴로 한다: 스크래치패드의 PowerShell이 옛 줄에서 두 칸만 바꾸고, 바꾼 칸이 정확히 둘이며 바꾸기 전 값이 `tb_3` · `tb_1`이었는지를 단언해 출력한 뒤 `ReadAllText` · `WriteAllText`로 쓴다. `tales` · `news` 줄은 Edit(끝 `ExtResource("t_dance_hall")])` · `ExtResource("n_physician_queue")])`가 하나씩뿐). Bash의 python은 쓰지 않는다. `git diff`로 바뀐 줄이 `load_steps` · ext 여섯 · `days` · `tales` · `news`뿐인지 본다.

2716. **소식 둘 — 약조와 문 없는 손의 빨래터**(대신 고름 — 뼈대가 "문 없는 손의 빨래터를 소식으로 둘지"를 맡김):
- `data/story/news/dyers_pact.tres`: `after_chapter = &"scar"`, `wait_days = 5`, `needs_end = ""`, `requires_flags = ["knot.dyers"]`, `excluded_flags = []`.
- `data/story/news/washer_downstream.tres`: 같은 자리(`scar` · 5), `requires_flags = []`, `excluded_flags = ["knot.dyers"]` — `dyers_pact`와 배타(⑦).
- 자리의 까닭: 4장 첫날 + 5(늘 해냄 손 51일차)는 44일차 `raffaele_pond`(둑을 다시 쌓음) 뒤라 "웅덩이 → 약조 → 85일차 넬라의 판"의 차례가 선다. `scar`의 빈 자리는 5 · 6뿐(열쇠가 다시 오는 날 2 · 4, 나머지는 쓰임) — 5를 쓰고 6은 남긴다. 다른 장의 소식과 같은 날이 되는 손은 목록 차례로 앞 소식이 선다(끝에 두었다).
- 문 없는 손에 소식을 둔 까닭: 2707이 넬라 S1의 두 갈래를 버려 염색장 연계를 돌려보낸 손은 넬라의 뒤를 못 본다. 판(사본) 대신 한 줄로 "다툼이 끝나지 않은 빨래터"(노트 284행이 맡긴 그림)를 보인다 — 파일 하나 · ext 하나, 테스트 0줄. 되돌리기: 쉽다(파일 · ext · `news` 한 칸).
- 자리 표의 셈(낱말 머리): `dyers_pact` 라파엘레 +1 · 넬라 +1, `washer_downstream` 넬라 +1. 그래서 넬라는 뼈대의 3 → 5가 아니라 **3 → 6**이다(판 하나 + 소식 둘).

2717. **글**(초안 — 값 · 글은 임시. 구현자가 그대로 넣고 T117 · 한마디 길이(정산 56 · 흥정 44) · 소식 60자 · 버릇 귀띔으로 잰다. 넘치면 고치지 말고 보고 — 메인이 줄인다):

| 의뢰 | 사연(첫 문단 / 둘째 문단) | 해냄 | 못 해냄 | 부분 | 돌려보냄 | 흥정 받음 / 거절 |
|---|---|---|---|---|---|---|
| `porter_price`(합쇼체 — `first_blood_poor` · `dyers_2` 그대로) | 순례철 끝물이라 성문 밖에서 짐을 지는 품을 팝니다. 길잡이 우고 영감님은 정한 값이면 누구 짐이든 성문까지 데려가시는데, 짐꾼 삯만은 늘 영감님이 정하셨지요. 칼 팔을 세 번 스치면 옛 상처를 감싸고 발목을 베시는 분입니다. / 석 달 치 삯을 떼이고 도둑 소리까지 들은 뒤로, 처음 제 입으로 값을 불렀습니다. 짐 하나에 두 닢입니다. 영감님은 칼로 부른 값이면 듣겠다 하십니다. 칼 든 팔에 한 줄만, 깊게는 마시고요. | 영감님이 팔을 감싸 쥐고 제 값을 셈해 주셨습니다. 짐 하나에 두 닢입니다. | 팔은 멀쩡하시답니다. 그래도 제 입으로 값은 불렀습니다. 이 돈은 못 드립니다. | 팔에 줄은 갔는데 다른 데도 베셨더군요. 그만큼 덜어 주십시오. | …알겠습니다. 값은 내일 제 입으로 다시 불러 보겠습니다. | 값 부르는 법을 배우는 중입니다. 좋습니다, 그 값으로 하지요. / 저도 이제 제 값을 부릅니다. 처음 값으로 해 주십시오. |
| `washer_bank`(해요체 — `washer_ledger` · `dyers_1` 그대로) | 웅덩이가 찌꺼기를 받아 주니 윗물이 맑아졌어요. 라파엘레 어른과는 아침 물은 빨래터가 먼저 쓰기로 약조도 했고요. 그런데 견직 길드가 그 자리를 비단 헹굴 자리로 명부에 올린대요. 시험관 마르치아가 길드 편에 선대요. 그 사람은 허리를 두 번 스치면 되묻는대요. / 약조는 명부에 없으니 셈에 안 든대요. 아낙들 말도 셈에 넣으라는 거예요. 그 시험관은 적힌 대로만 하니까, 피 한 방울이면 길드 규칙대로 물러선대요. 빨래 삯을 모은 돈이에요. | 피 한 방울에 시험관이 물러섰대요. 아침 물은 우리 차지예요. 모은 돈이에요. | 피를 못 봤대요. 아침 물도 길드 명부대로래요. 드릴 돈이 없어요. | 피는 봤는데 머리였대요. 길드가 그걸로 트집을 잡네요. 좀 깎을게요. | 그래요. 아낙들이랑 길드 회관 앞에 서 볼게요. | 아낙들한테 더 걷어 볼게요. 대신 머리는 베지 마요. / 빨래 삯을 모은 거라 더는 못 내요. 처음 값으로 해요. |

| 소식 | 글(한 문단, 60자 안) |
|---|---|
| `dyers_pact` | 염색장 라파엘레와 세탁부 넬라가 약조를 맺었다고 한다. 아침 물은 빨래터가 먼저 쓴다나. |
| `washer_downstream` | 넬라네 빨래터는 아직 염색장과 물 다툼이 끝나지 않았다고 한다. 윗물은 여태 염색장 차지라나. |

- 어림 글자 수: 사연 약 220 · 235(문단 둘), 한마디 모두 56자 안 · 흥정 44자 안, 소식 약 51 · 52. 버릇 귀띔은 첫 문단 끝 문장(14 "옛 상처" · 13 "되묻"). 아라비아 숫자 · 큰따옴표 · 조건 이름(첫 피 · 받아 주기 · 대련 · 무장 해제 · 져 주기) 없음, 피를 그리지 않음("피 한 방울"은 `first_blood_poor`의 말).
- 갈래로 훑음(이 파일을 쓸 때 한 번):
  - `porter_price` × `knot.dyers` 손: "석 달 치 삯을 떼이고 도둑 소리까지"는 `first_blood_poor` **사연**의 사실이라 그 판을 맡았든 두 번 거절했든 참이다(해냄 한마디 "도둑 소리만 거둬지면요"에 기대지 않음 — 2707). "처음 제 입으로 값을"은 `dyers_2`(남의 머리를 청함 — 제 삯이 아님)와 어긋나지 않는다. 우고는 `knot.relic`이 없는 손에도 서므로 relic의 일(고개 · 화살)은 말하지 않고 "옛 상처"는 버릇 귀띔으로만.
  - `washer_bank` × `knot.dyers` 손: "웅덩이가 찌꺼기를 받아 주니"는 `dyers_3` **사연**("찌꺼기는 웅덩이를 파서 가라앉히기로")이라 dyers_3의 결과와 상관없이 참이다. "약조도 했고요"는 사연이 스스로 세운다(소식을 못 본 손 — 장 사건 날과 겹친 손 — 에도 읽힌다). `raffaele_pond`를 맡았는지는 말하지 않는다.
  - `washer_downstream` × 문 없는 손: dyers_1 · washer_ledger를 이긴 손("찌꺼기 통을 덮었어요")에도 "물 다툼이 끝나지 않았다"는 참이다(끝 판 dyers_3을 못 치렀다). 넬라를 못 만난 손에게는 도시의 소문으로 읽힌다.
- 다섯 물음(2168): ⓐ 토마소 — 겉(제가 부른 짐꾼 삯) / 속(도둑이 아니라 값을 부를 수 있는 사람이라는 이름), 넬라 — 겉(아침 물) / 속(적히지 않은 아낙들의 말이 셈에 드는 것) ⓑ 낮춤(값을 부르면서도 "깊게는 마시고요"), 따지는 입(이번엔 길드 명부 앞에서 — 아낙들을 이끌고) ⓒ 갈림은 팔을 감싸고 셈함 / 팔이 멀쩡함, 피 한 방울에 물러섬 / 명부대로 — **바뀜은 모든 갈래에 선다**: 토마소는 못 해냄에도 "제 입으로 값은 불렀습니다", 돌려보내도 "내일 다시 불러 보겠습니다", 넬라는 돌려보내도 "아낙들이랑 길드 회관 앞에 서 볼게요" ⓓ 바뀜: `first_blood_poor` 돌려보냄 "제 주제에 무리한 부탁이었지요"(물러서던 사람)가 값을 내일 다시 부르는 사람으로, `dyers_1` 돌려보냄 "빨래는 강 아래로 내려가서 헹굴게요"(물러서던 빨래터)가 윗물 자리를 지키는 빨래터로 ⓔ 우고의 옳음(값은 칼로 부르면 듣는다 — 정한 값의 사람), 마르치아의 옳음(적힌 규칙 — 그래서 피 한 방울에 물러선다)은 판의 글이 말한다.

2718. **인물 노트**(091 2167 — **C1a의 첫 걸음**, 데이터와 같은 커밋. 백틱에는 데이터에 있는 플래그 · 경로만 — 새 파일은 같은 걸음에서 지으므로 백틱으로 쓴다. 한 사람씩 Edit):
- **`tomaso`** S1(270행)을 "도둑 소리를 듣던 품팔이가 처음 제 입으로 값을 부른다 — 순례철 끝물 성문 밖 짐꾼 삯을 '짐 하나에 두 닢'으로 부르고, 값을 정하던 길잡이 우고의 칼 든 팔에 한 줄을 청한다(`data/commissions/variants/porter_price.tres`, 80일차). 문은 `knot.dyers` 하나 — dyers_3을 정산한 손(결과와 상관없이)이고, 그 손은 dyers_2에서 토마소를 만났다(첫 판을 두 번 거절한 손도 매듭이 서면 받는다 — 095b 2711). 첫 판의 결과에 기대지 않고 그 사연의 사실(석 달 치 삯 · 도둑 소리)만 되받는다. 해냄 · 못 해냄 · 돌려보냄 모두 값을 부른 것은 선다. 매듭이 없는 손의 토마소는 S0 그대로. 이 판의 거절 = 플래그 없음. 〔판〕"으로. 나오는 판(275행)에 `data/commissions/variants/porter_price.tres`.
- **`nella`** S1(284행)을 "웅덩이 뒤 윗물로 돌아온 빨래터 — 라파엘레와 아침 물을 먼저 쓰기로 약조하고(소식 `data/story/news/dyers_pact.tres`, 4장 첫날 + 5일), 85일차 견직 길드가 그 자리를 명부에 올리며 시험관 마르치아를 세우자 아낙들의 말도 셈에 넣으라며 피 한 방울을 청한다(`data/commissions/variants/washer_bank.tres`). 문은 `knot.dyers` 하나(dyers_3을 정산한 손 — 결과와 상관없이, 두 갈래 사본을 버림 — 095b 2711). 염색장 연계를 돌려보냈거나 못 마친 손에는 판 대신 같은 날 소식 `data/story/news/washer_downstream.tres`(물 다툼이 끝나지 않은 빨래터)가 선다. 돌려보내도 아낙들과 길드 회관 앞에 선다. 이 판의 거절 = 플래그 없음. 〔판〕"으로. 나오는 판(289행)에 `data/commissions/variants/washer_bank.tres` · 소식 `data/story/news/dyers_pact.tres` · 소식 `data/story/news/washer_downstream.tres`.
- **`raffaele`** S1(298행)의 "095가 하나 더(빨래터와의 약조)"를 "4장 첫날 + 5일, `knot.dyers` 손의 폐점에 넬라와의 약조가 소식으로 선다(`data/story/news/dyers_pact.tres` — 아침 물은 빨래터가 먼저). 85일차 넬라의 `data/commissions/variants/washer_bank.tres`가 그 약조를 길드 명부 앞에 세운다(095b)"로. 나오는 판(303행)에 소식 `data/story/news/dyers_pact.tres`.
- **`ugo`** 나오는 판(546행)의 상대 쪽에 `data/commissions/variants/porter_price.tres`. **`marzia`** 나오는 판(503행)에 `data/commissions/variants/washer_bank.tres`. 두 사람의 S1(096e의 늦은 단 줄)은 고치지 않는다 — 096e와 같은 줄을 겹쳐 고치지 않게.
- 노트에 "〔노트만 → 095〕"가 토마소 · 넬라의 S1에 남지 않는다(C1a 확인 — Grep). 자리 표(`characters-audit.md`)는 C3가 `INFO T424`로.

2719. **표 · 테스트**(새 ID 0 · 테스트 함수 0줄 — 표 · 줄 · 수만. `scripts/` 0줄):
- **T410**(`tests/chain_tests.gd` 22~23행): `GATED_ONE_OFFS`에 `"porter_price": {"day": 80, "gate": "knot.dyers"}, "washer_bank": {"day": 85, "gate": "knot.dyers"}`(새 줄, 주석 "결정 2299 · 2576 · 2719"). INFO가 "문 달린 판 5(표 5줄)"이 된다. 어김 단언(`raffaele_pond` 사본) 그대로.
- **T404**: `PAIRED` 0줄(팔 × 14 · 첫 피 × 13은 새 열쇠). INFO "둘인 열쇠"가 그대로(= 줄 수).
- **T490**(`tests/score_script_tests.gd`): 096d 블록(192~193행) 뒤 · "티 안 나게 지기" 주석(194행) 앞에 주석 한 줄("095b의 한 번뿐인 판 둘(결정 2719): porter_price는 dance_shove_s1_done(팔 · 유효타만, 다른 부위 유효타 -30), washer_bank는 first_ok · first_bad(첫 피)의 사건 · 띠를 경로만 바꿔 쓴다")과 줄 넷 — `porter_price` 해냄 `[_attack(5.0, AR.GRAZE, PART.TORSO), _attack(9.0, AR.HIT, PART.SWORD_ARM)]` win 100~100 끝남 · 실수 `[_attack(5.0, AR.HIT, PART.TORSO), _attack(9.0, AR.HIT, PART.SWORD_ARM)]` win 70~70 끝남, `washer_bank` 해냄 `first_ok` win 100~100 · 실수 `first_bad` win 40~40(모두 끝남). `ROW_COUNT` 74 → **78**, `KIND_COUNT` 10 그대로.
- **규칙 갈래 ④ "의뢰 트리의 수"**: `tests/sequence_tests.gd` 193행 · `tests/timed_tests.gd` 239행 · `tests/provoke_tests.gd` 270행의 125 → **127**(기대 값과 메시지의 수 둘 다).
- **명단**: `PORTRAITS`(`counter_art_tests.gd` — 096c2 줄(26행) 뒤에 `"porter_price.tres": "tomaso.png", "washer_bank.tres": "nella.png",`), `ASSIGNED`(`stage_tests.gd` — 32행 뒤에 `"porter_price.tres": "alley.tres", "washer_bank.tres": "piazza.tres",`), `second_opponent_tests.gd` 182행의 13 목록 끝에 `"washer_bank.tres"` · 184행의 14 목록 끝에 `"porter_price.tres"`. 구현자는 `raffaele_pond.tres` · `usurer_exam.tres` · `bet_hand.tres`가 든 tests를 Grep해 13 · 14나 한 번뿐인 판을 거는 다른 정확한 명단 · 수가 있으면 같은 꼴로 더하고 명단을 보고한다(`client_shots.gd`는 찍기 목록이라 고치지 않는다).
- 고칠 것이 없어야 하는 것(떨어지면 데이터를 먼저 의심): T409(① ~ ⑥ — 80 · 85의 머리 날 파일을 ⑤가 꼬리에서 다시 지음), T406(①~⑤ — 문 선 손 · 없는 손의 두 줄), T420(② ③ ⑤ — 80 · 85는 92 앞), T426(⑤ 가 · 나 · 라 — 두 날 파일에 `late_base` 없음, 사본 차례 그대로), T428(머리 하나 · 새 얼굴 13 · 14가 첫 판 뒤 이야기 판으로) · T429(`T429_KNOWN` 0줄), T411(INFO "소식 19줄 · 장마다 1/2/5/11/0") · T412, T117 · T349(버릇 귀띔), `client_line_tests`(정산 56 · 흥정 44), T601, T305 · T196(마감 없음), T238, T422~T425(노트).
- 범위 밖의 떨어짐: 79일차 뒤 머리 날 파일의 수나 소식의 수를 박은 테스트 · 도구가 나오면 고치지 말고 보고(메인이 고른다).

2720. **골든 · 걷기의 기대**:
- 다시 씀: `story_walk_100` · `tale_walk_100` · `tale_walk_100_nostory` · `story_walk_500`. `OLD14` 42일 셋 · 이벤트 골든은 SAME(소식은 골든에 실리지 않는다).
- 견줌 ① — 날: `tests/golden_day_diff.ps1 -Before <옛> -After <새> -MinDay 80` → 골든마다 `RESULT: OK`(79일차까지 글자까지 같음). `EARLY`면 새 골든을 `golden-old`로 되돌리고 멈춘다.
- 견줌 ② — 새 이름(스크래치패드의 일회용 스크립트, 096c2 2577의 꼴): 새 골든의 `digest` 지은 줄 · `walk` 앞 셋 칸의 이름 집합 − 옛 집합 ⊆ `{porter_price, washer_bank}`.
- 기대: `knot.dyers`가 선 손의 골든(`story_walk_100` · `tale_walk_100` · `story_walk_500`)은 처음 다른 날 **80**. `tale_walk_100_nostory`는 문 없는 손이면 80 · 85의 목록이 꼬리와 같아 SAME일 수 있다 — SAME이거나 처음 다른 날 80 이후면 기대 안. 이름 밖의 다름(돈 · 평판 · 싸운 수)은 80일차부터 — 골든마다 처음 다른 날 · 바뀐 줄 수 · 새 이름별 줄 수를 보고서에.
- 걷기(`tests/run_story_walk.ps1 -Mode base -Hands always,half,halfb`): `RESULT OK`. 바탕(작업 0d)과 견줘 `band` · `walkchain` · `walkknot` 다름 0이어야 한다(W2). 다른 줄은 `walkfoe` 1-98 · 1-end 창 · 주(13 · 14가 늘고 꼬리 얼굴이 하나씩 줄어듦)와 `walknews`의 새 줄(`dyers_pact` — 늘 해냄 손 51일차 언저리)만. 보고서에 `walkratio` 1막 창 · `walkfoe` · `walkfoeweek`(바르톨로 · 06 · 09)의 수(뼈대의 공통 줄)와 `walknews` 새 줄을.

2721. **다른 갈래와의 겹침 · 확인의 고르기 · 문서**:
- 겹침: 아래 "다른 갈래에 알릴 파일". 상대 파일 0줄.
- 확인: 자동 확인은 메인의 `check.ps1` 한 줄(`-Steps storygold500` — 기본 고름은 500일 골든을 돌리지 않는다, 096 T2), verifier는 긴 견줌(V0 · V1 — 걷기와 골든)에만, playtester 0(새 화면 0 — 사연 길이는 T117 · T601), 봇 단계 · 통계 층 0(T490 줄로). 095 묶음의 마지막 덧계획(095c) 뒤가 계획 번호가 바뀌는 자리라 이 계획은 **`-Full` 없음**. BACKLOG 095-1(바꾼 한마디의 화면)은 이 계획이 닫지 않는다.
- C3 문서: `docs/DECISIONS.md` "계획 095b" 절(2710~2722 한 줄씩 + 실행 줄), `docs/story/characters-audit.md`(토마소 · 넬라 · 라파엘레 · 우고 · 마르치아 줄의 수 — `INFO T424`, 56행의 "라파엘레 095 · 토마소 095"를 095b로, 68행 095 배정 줄에 "095b 끝(토마소 S1 · 넬라 S1 · 소식 둘)" · 넬라 +1(→ 4)을 +3(→ 6)으로), `docs/rules/commissions.md` 62행(`GATED_ONE_OFFS` "(세 줄)" → "(다섯 줄)", 095b의 두 판 한 구절 — 80 `porter_price` · 85 `washer_bank`, 문은 그대로 `knot.*`), `docs/rules/day-and-reputation.md` 16행(79~518의 `tail_b*` 가운데 머리 날 파일이 80 · 85 · 87 · 90일차), `docs/BACKLOG.md`(095b-1 — 2722의 095c 자리), `docs/HANDOFF_BOARDS.md`(볼 거리 한 줄 — `-Day 80|85`: 두 판이 읽히는가, 팔 × 14 6단(버릇의 발목 베기와 함께) · 첫 피 × 13 6단의 손맛), 로드맵 091의 095 줄("095b 끝(2710~2722) · 다음 095c"), `docs/PROGRESS.md` 끝, `CLAUDE.md` 9장 진행 줄의 한 구절, `docs/HANDOFF.md`(다음은 095c — 같은 번호라 `/clear` 없이 잇되 컨텍스트 200k 이상이면 이 커밋 뒤에 끊는다).

2722. **095c에 남는 자리**(알림 — 095b는 83을 비워 두는 것만 한다): 79~91에서 머리 날 파일이 설 수 있는 날은 80 · 83 · 85 · 87 · 90뿐이고 한 날에 한 번뿐인 판은 하나다(T410 `_once_errors` — 그날 날 파일의 첫째). 095b가 80 · 85를 쓰면 095c의 판 둘 가운데 **하나만** 83에 선다(실비오 × 06은 83에만 설 수 있다 — 2714). 다른 하나(멧돼지 × 09)는 095c가 고른다: (가) 그 판만 "79일차 뒤"를 풀어 61~78일차의 빈 날(`tail_*` 날 — `late_base` 없음, 081 2320의 "빈 날")에 둠, (나) T426 ⑤ 라를 넓혀 79일차 뒤 `day_*` 파일에 `late_base`를 허락(테스트 함수 한 줄 + 어김 단언 — 그때 86 · 88 · 89 · 91이 열린다), (다) 그 판을 095d로. BACKLOG 095b-1에 적는다.

## 작업 목록

구현은 Sonnet 구현자(작업 나무 `C:\godot\bravi-095`), 메인은 diff만 본다. **`scripts/` 0줄 · 테스트 함수 0줄**(고쳐야 하면 멈추고 보고).

- 구현자에게: Edit로만 고치고 고친 뒤 다시 읽지 않는다(새 파일은 Write — 파일 하나씩), **편집은 파일 하나 · 표 한 줄씩 작게**, `.tres`의 `load_steps` · ext id를 맞춘다, 불러온 자원은 고치지 않는다(테스트의 사본은 `duplicate()`), 새 이름(파일 · ext id · 결정 번호)을 Grep해 겹치지 않게, 범위 밖의 떨어짐은 고치지 말고 보고, 기존 `walk` · `digest` 줄의 칸 0 변경, 사연 · 한마디 · 소식의 `length()`를 보고. `C:\godot\bravi`(다른 세션의 나무)는 읽지도 고치지도 않는다.
- 차례: verifier 묶음(V0 · V1) 앞에 메인이 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-095\tests\wait_turn.ps1 -Name story-095b -MaxWaitSec 0`을 백그라운드로 걸어 "TURN"을 받고 같은 이름을 넘긴다(차례표는 `C:\godot\.bravi-test-queue` 하나라 어느 나무의 스크립트든 같다). 끝나면(실패해도) `-Release`. `check.ps1 -Turn story-095b`는 차례를 스스로 받는다. 폴링 · `sleep` 금지.

### 작업 0 — 바탕(메인)

| # | 할 일 | 완료 확인 |
|---|---|---|
| 0a | `git status` 깨끗 · HEAD `9c933a2` 또는 그 뒤(`story-095b`) | 보고서에 HEAD |
| 0b | 이 나무와 `git grep`(가지 `story-096e` · `stage6-content`)으로 `porter_price` · `washer_bank` · `dyers_pact` · `washer_downstream` · `day_80` · `day_85` · ext id(`105_porter_price` · `106_washer_bank` · `d_day80` · `d_day85` · `t_porter_price` · `t_washer_bank` · `n_dyers_pact` · `n_washer_downstream`) · 결정 2710~2722가 0인지(골든 밖) | 0건 |
| 0c | 아래 "다른 갈래에 알릴 파일"을 HANDOFF의 알림 줄로(계획 커밋과 함께) | 커밋 |
| 0d | **V0 걷기**(verifier, 지금 트리 — C1 전): `tests/run_story_walk.ps1 -Mode base -Hands always,half,halfb` → `walkfoe,` · `walkfoeweek,` · `walkfoesum,` · `walkratio,` · `walknews,` · `band,` · `walkchain,` · `walkknot,` 줄을 `%TEMP%\bravi-095b\v0-walk.txt`(UTF-8)로 | 파일 경로 · `RESULT OK` |
| 0e | `git diff --stat 9c933a2 -- data/days data/day_schedule.tres data/story/news`가 비었는지, 근거의 열쇠 둘(팔 × 14 = 0 · 첫 피 × 13 = 0)과 2714의 앞 셋(b3 · b1의 첫 두 판)을 다시 Grep. 다르면 2714 · 2719를 다시 세고, 문제가 있으면 C1a 전에 멈춤(메인이 고름) | 빈 diff · 열쇠 둘 · 앞 셋 |

### C1 — 노트 · 데이터 · 표 · 골든

구현자는 두 걸음 — **C1a**(①~⑦ 노트와 데이터) → 메인이 diff를 보고 → **C1b**(새 구현자에게 경로 · 계획 버전 · C1a의 diff 요약을 넘김, ⑧~⑩ 표와 명단).

| # | 걸음 | 파일 | 할 일 | 확인 |
|---|---|---|---|---|
| ① | C1a | `docs/story/characters.md` | 2718의 다섯 사람(한 사람씩 Edit) | T422~T425 |
| ② | C1a | 새 `data/commissions/variants/porter_price.tres` | `variants/raffaele_pond.tres`를 떠서 상대 ext를 `opponent_14.tres`로, 그림 `tomaso.png`, 2712의 값 · 2717의 글(흥정 줄 둘을 더함), `requires_flags ["knot.dyers"]` 그대로 | T117 · 버릇 귀띔 · T410 ②문 |
| ③ | C1a | 새 `data/commissions/variants/washer_bank.tres` | `raffaele_pond.tres`를 떠서 조건 ext · sub_resource를 `first_blood_poor.tres`의 것(`first_blood_condition.gd`, 칸 없음)으로, 상대 `opponent_13.tres` · 무대 `piazza.tres` · 그림 `nella.png`, 2713의 값 · 2717의 글, `requires_flags ["knot.dyers"]` | 같음 |
| ④ | C1a | 새 `data/tales/porter_price.tres` · `washer_bank.tres`(하나씩) | `data/tales/draper_belt.tres`의 꼴, `from_day` 80 · 85 | T410 ② |
| ⑤ | C1a | 새 `data/story/news/dyers_pact.tres` · `washer_downstream.tres`(하나씩) | `data/story/news/veteran_line.tres`의 꼴, 2716의 칸 · 2717의 글 | T411 · T424 |
| ⑥ | C1a | 새 `data/days/day_80.tres` · `day_85.tres`(하나씩) | 2715 — 꼬리 파일을 떠서 머리를 앞에 | T409 ⑤ ⑥ · T406 · T426 |
| ⑦ | C1a | `data/day_schedule.tres` | 2715 — ext 여섯 · `load_steps` 187 · `days` 두 칸(PowerShell, 단언 출력을 보고) · `tales` 둘 · `news` 둘 | T420 · T410 · T411 |
| ⑧ | C1b | `tests/chain_tests.gd` | `GATED_ONE_OFFS` 두 줄(2719) | T410 |
| ⑨ | C1b | `tests/score_script_tests.gd` · `sequence_tests.gd` · `timed_tests.gd` · `provoke_tests.gd` | 줄 넷 · `ROW_COUNT` 78, ④의 수 127(2719) | T490 · T514 · T517 · T520 |
| ⑩ | C1b | `counter_art_tests` · `stage_tests` · `second_opponent_tests` · (Grep으로 찾은 명단) | 2719 명단 | 그 테스트 |

- **확인 ①**(메인, C1b 뒤, `C:\godot\bravi-095`에서): `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn story-095b -Budget 450 -Steps storygold500` → 기대 요약: `fail:` 줄이 `storygold100` · `storygold500`(골든 — 다시 쓰기 전)뿐이고 `storygold`(42일) OK, 고른 테스트 조각 · 스모크 OK, UI 장은 SAME이거나 다름이 연습 화면의 의뢰 목록 장(새 의뢰 둘이 `variants/` 이름순으로 낌)뿐. `PARTIAL`이면 같은 명령을 다시. 요약에 `story_screen_tests`(T411)가 고른 조각으로 안 보이면 같은 줄에 `-Tests story_screen_tests`를 더해 한 번 더. 다른 `fail:`이 있으면 구현자에게 돌려보낸다(T406 · T409 · T426 · T429이면 2714의 표부터 다시 본다).
- **V1**(verifier, 차례 `story-095b`, 명령 하나씩, 출력은 UTF-8 파일 `%TEMP%\bravi-095b\`):
  ① `tests/run_story_walk.ps1 -Mode base -Hands always,half,halfb` → 0d와 같은 줄을 `v1-walk.txt`로. 판정 줄: 걷기 `RESULT OK`, 0d와 다른 줄을 기계로 뽑아 목록(방향 "바탕 → 새"), 기대는 2720 — `band` · `walkchain` · `walkknot`이 다르면 여기서 멈춘다(W2).
  ② 골든 쓰기 전 지금 파일을 `golden-old\`에 복사 → 100일 셋(`-Mode base -WriteGolden` · `-Mode base -NoStory -WriteGolden` · `-Mode base -Hands always -WriteGolden`) · 500일(`-Long`의 쓰기 명령 — 096c2 V1 ②와 같은 명령) → `RESULT: OK` 넷. `OLD14` 셋은 쓰지 않는다.
  ③ 2720의 견줌 ①(`-MinDay 80`) · ②와 골든마다 처음 다른 날 · 바뀐 줄 수 · 새 이름별 줄 수. 하나라도 어긋나면 새 골든을 `golden-old`로 되돌리고 멈춤.
  ④ `git status --porcelain -- tests/golden` → 100일 셋 · 500일 가운데 바뀐 것만(nostory가 SAME이면 셋).
- **확인 ②**(메인): 같은 `check.ps1 ... -Steps storygold500` 한 줄 → 마지막 줄 `CHECK: OK`(`storygold100` · `storygold500` OK).
- 커밋 **C1**.

### C3 — 문서(메인)

- 2721의 문서 목록. `docs/reports/095b-dyers-folk.md`(10장 형식): 완료 기준의 줄, 2714 · 2716의 고름과 까닭, 골든 견줌, 걷기의 다른 줄 · `walkratio` · `walkfoe` · `walknews`, 글자 수, `check.ps1` 요약, 2722(095c의 자리).
- **확인 ③**(메인, 자리 표 · 규칙 문서를 고친 뒤 커밋 전): 같은 `check.ps1 ... -Steps storygold500` 한 줄 → `CHECK: OK`, 요약의 `INFO T424` 다섯 사람 줄을 자리 표에(기대: 토마소 2 → 3 · 넬라 3 → 6 · 라파엘레 2 → 3 · 우고 · 마르치아 +1).
- 커밋 **C3**.

## 완료 기준

1. 80일차: `knot.dyers`가 있는 손의 첫 손님이 `porter_price`(토마소 × 14 칼 든 팔), 없는 손은 `tail_b3`과 같은 목록. 85일차: 같은 손의 첫 손님이 `washer_bank`(넬라 × 13 첫 피), 없는 손은 `tail_b1`과 같은 목록. T409 · T406 · T426 · T428 · T429 OK.
2. T410 OK — 문 달린 판 다섯(표 다섯), 두 판의 문이 `knot.dyers` 하나이고 그 밖의 플래그 · 짝 0. `_gate_errors` diff 0줄.
3. 소식: `dyers_pact` · `washer_downstream`이 `scar` + 5에 배타로 서고 T411(INFO 19줄 · 1/2/5/11/0) · T412 OK, 걷기의 `walknews`에 `dyers_pact` 줄.
4. T404(`PAIRED` 0줄 변경) · T490(78줄, 새 넷이 띠 안) · 규칙 갈래 ④(127) · T117 · 버릇 귀띔 · `client_line_tests` · 명단 · T420 OK.
5. 노트: 토마소 · 넬라 S1이 〔판〕이고 "〔노트만 → 095〕"가 그 두 줄에 남지 않음, 문이 `knot.dyers`로 적힘, 라파엘레 S1에 소식, 우고 · 마르치아의 나오는 판에 새 경로. T422~T425 OK.
6. 골든: 바뀐 것을 새로 쓰고 79일차까지 글자까지 같음(`-MinDay 80` OK), 새 이름 ⊆ `{porter_price, washer_bank}`. `OLD14` 셋 · 이벤트 골든 SAME. 걷기 `RESULT OK`, `band` · `walkchain` · `walkknot` 다름 0.
7. 마지막 트리에서 `check.ps1 -Turn story-095b -Budget 450 -Steps storygold500` → `CHECK: OK`.

## 위험

- **W1 꼬리 위의 앞 셋 규칙**: 2714의 셈은 꼬리 파일의 지금 차례에 기댄다(작업 0e). 확인 ①에서 T406 ③ · ④나 T409 ⑥ · T429가 떨어지면 날을 옮기지 말고 메인에게 — 남은 날은 83(095c 몫)뿐이다.
- **W2 반반 손의 5장 · 엔딩 창**: 80 · 85는 096c2가 비운 79~85 창 안이다. 반반 손에 `knot.dyers`가 서 있고 그 손의 5장이 80일차 뒤에 끝나면, 머리가 앞에 서서 그날의 판 차례가 바뀐다. 장의 열쇠는 머리와 따로 서므로 엔딩 날은 그대로가 기대지만 V1 ①의 `band`가 다르거나 `END_LIMITS`(반반 85)를 넘으면 멈추고 보고한다(메인이 고름 — 예: 넬라를 83으로 옮기고 095c의 실비오를 2722 (가)로).
- **W3 79일차 전의 골든이 다름**: 날 목록 스크립트가 다른 칸을 건드렸거나 소식이 골든에 실리는 것 — 멈추고 까닭을 보고서에. 칸 위치가 틀리면 T420 ⑤ · T410 ②("첫째가 아니다")가 먼저 잡는다.
- **W4 연습 목록 장**: 새 의뢰 둘이 연습 선택 목록에 낀다 — 다른 UI 장의 DIFF면 멈춘다.
- **W5 엔딩 한도 100인 손**: 못 해냄 · 다친 손은 80 · 85일차 판으로 평판 · 끝낸 수가 바뀌어 늦은 엔딩이 움직일 수 있다(`storylong`에서만 보임) — 기록만 하고 095 묶음 끝의 `-Full`에서 본다.
- **W6 다른 갈래가 같은 파일을 고침**: 아래 절. 겹치면 095b가 그 커밋을 받은 뒤 ⑥ · ⑦을 다시 짓는다(두 날 파일은 꼬리의 사본이라 같이 고친다).
- **W7 메모리**: `check.ps1`은 전경으로, `PARTIAL`이면 같은 명령을 다시. verifier의 걷기는 한 명령씩.

## 다른 갈래에 알릴 파일(작업 0c — HANDOFF의 알림 줄로)

- **096e2 · 096e3(스토리, `C:\godot\bravi`)**: `data/day_schedule.tres`(ext 여섯 `d_day80` · `d_day85` · `t_porter_price` · `t_washer_bank` · `n_dyers_pact` · `n_washer_downstream`, `load_steps` 187, `days`의 80 · 85번째 칸, `tales` · `news` 끝 둘씩), 새 `data/days/day_80.tres`(= `porter_price` + `tail_b3`) · `day_85.tres`(= `washer_bank` + `tail_b1`) — `tail_b3` · `tail_b1`을 고치는 변경은 이 두 파일(그리고 `day_87`)에도. 노트 `docs/story/characters.md`의 `tomaso` · `nella` · `raffaele` S1 · 나오는 판, `ugo` · `marzia`의 나오는 판 줄(S1 줄은 0). `characters-audit.md`의 다섯 줄 · 56 · 68행. 테스트 `chain_tests.gd`(`GATED_ONE_OFFS`), `score_script_tests.gd`(`ROW_COUNT` 74 → 78), `second_opponent_tests.gd` 182 · 184행, `counter_art_tests` · `stage_tests` 명단(끝에 더함), 골든 100일 셋 · 500일. `CLAUDE.md` 9장 · HANDOFF · PROGRESS · DECISIONS 끝은 함께 더한다(합칠 때 공용 줄 먼저).
- **R08e · f(규칙)**: 새 의뢰 둘로 "의뢰 트리의 수"가 125 → 127(`sequence_tests` 193 · `timed_tests` 239 · `provoke_tests` 270행)이고 T490 `ROW_COUNT`가 +4 — 합칠 때 다시 센다. 머리 옆 꼬리 판의 틀: 80일차 `porter_price`(팔) 바로 뒤가 `milliner_hold` | `milliner_hold_s1_done`(받아 주기), 85일차 `washer_bank`(첫 피) 바로 뒤가 `usurer_hand` | `usurer_hand_s1_done`(손) — 이 판들의 조건을 팔 · 첫 피로 바꾸면 T406 ④가 떨어진다. 13 · 14의 버릇이나 조건 스크립트를 고치면 새 사연의 첫 문단("되묻" · "옛 상처")과 T490 줄도.
- **095c(같은 나무 다음 덧계획)**: 2722 — 79~91의 빈 머리 날은 83 하나.
- 095b도 상대 파일 0줄이다.

## 되돌리기

- 날 목록의 두 칸을 `tb_3` · `tb_1`로, ext 여섯 · `tales` 둘 · `news` 둘을 지우면 095의 일정이다. 의뢰 · 이야기 · 날 파일 · 소식 여덟은 지운다(골든은 095의 것으로). 표의 두 줄(`GATED_ONE_OFFS`) · T490 넷 · ④의 수 · 명단을 되돌린다. 노트는 095의 것으로. 소식 `washer_downstream`만 빼려면 파일 · ext · `news` 한 칸 · 넬라 노트 한 구절.

## 대신 고른 것

- 2711 문을 `knot.dyers` 하나로(노트를 데이터에 맞춤), 2712 토마소 × 14 우고 칼 든 팔(값을 정하던 사람 앞에서 처음 값을 부름), 2713 넬라 × 13 마르치아 첫 피(명부 대 약조), 2714 날 80 · 85(83은 095c의 실비오에 남김), 2716 소식 둘(약조 + 문 없는 손의 빨래터 — 넬라 3 → 6), 2717 글 · 값(임시), 2722 095c의 자리는 095c가 고름.
