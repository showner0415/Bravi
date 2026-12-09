# U01b — 쪽으로 듣는 동안 말풍선을 글만큼 줄이기

- 계획 번호: U01b (U01의 덧계획 — UI 갈래)
- 버전: v2 (2026-12-09)
- 실행 끝(2026-12-10) — 굳은 값 `SMALL_BUBBLE_HEIGHT` 270 · `SMALL_BUBBLE_LINES` 5 · `CHARS_PER_LINE` 38, 보고서 `docs/reports/U01b-bubble-size.md`
- v1 → v2에서 바뀐 것(tech 1회차 T1): `counter-pages-*` 장의 글 바닥 한계를 `70 + 높이`에서 `70 + 높이 − 16`(판 아래 여백 16 — `Ui.add_panel`, `scripts/day_ui.gd` 218~219)으로 — 높이 440이면 지금의 494와 같다(6020 · 1-11). 재는 절차 1에 `bubblemetric` · `bubblestat` 줄을 읽는 곳(로그 폴더의 `tests-<조각>.log`)을 적음.
- 개발 단계: 6단계 뒤의 다듬기(CLAUDE.md 9장 — 끝난 단계의 화면을 고친다). 단계를 넘지 않는다.
- 작업 나무: `C:\godot\bravi-u01`, 가지 `U01-counter-pages`(머리 `ee106bf`)
- 번호 자리: 결정 **6015~6020**, 테스트 **T608 · T609**
- 근거
  - 사용자 2026-12-09(새 화면 네 장을 본 뒤): "일단 글이 적어진만큼 말이 써진 ui가 말풍선정도로 크기가 줄었으면 좋겠어"
  - 사용자 2026-12-09 덧말: "그렇다고 아예 말풍선처럼 글자에 딱맞추라는건 아니야" — 쪽마다 글 높이에 맞춰 줄였다 늘였다 하지 않는다. 큰 판(830×440)보다 뚜렷이 작은 넉넉한 고정 크기, 넘기는 동안 크기도 버튼 자리도 움직이지 않는다, 다 펼치면 지금의 큰 판.
  - U01 결정 6002(쪽은 이어 붙고 끝에서 글이 움직이지 않음) · 6004(대답 버튼 · `Proceed`와 150px) · 6008 · 6011(한 번에 보이는 길과 기존 찍기 152장은 그대로) · 6009(펼친 순간 400ms 도착 보호).
  - 지금 코드(이 계획을 쓸 때 읽음): `scripts/commission/counter.gd` 70~75행 쪽 상수(`PAGE_NEXT_RECT := Rect2(960, 438, 258, 52)` · `PAGE_ALL_RECT := Rect2(790, 444, 150, 44)` · `PAGE_MARK_POS := Vector2(432, 456)`), 207행 `var bubble := Ui.add_panel(self, Rect2(410, 70, 830, 440), 12)`, `_start_pages`(372~396 — 390행에서 `bubble.get_parent().get_parent()`로 PanelContainer를 찾아 `gui_input`을 잇는다), `reveal_all`(426~442). `Ui.add_panel`(`scripts/day_ui.gd` 209~224)은 PanelContainer에 `position` · `size` · **`custom_minimum_size = rect.size`**를 넣고 MarginContainer(좌우 22 · 위아래 16) → VBox를 돌려준다. 쪽을 듣는 동안 VBox의 `Dialogue` 뒤 자식(조건 글 · EXPAND 빈칸 · 바닥 줄들)은 모두 숨어 있다(6003) — 판의 내용 최소 높이는 머리 + `Dialogue`뿐이다.
  - 테스트 · 찍기: `tests/counter_pages_tests.gd` T606(763~814 — 792행 `inner := Rect2(410 + 22, 70 + 16, 830 - 44, 440 - 32)`이 큰 판을 박아 둠, 787행 너비 786의 글 재기), `_all_dialogues()`(132~159 — 의뢰 · 시험 · 이야기 · 장의 열쇠에 갈래 · 다시 청함 문단을 붙인 글 전부). `tests/ui_shots.gd` `_counter_pages_first` · `_mid` · `_longest`(881~896), `_counter_lines`(2497~2537, `counterfit` 줄에 판 크기를 찍음). `tests/run_ui_shots.ps1` 308행이 **모든** `counter-*` 장에 판 830×440을 요구한다 — 줄어든 풍선은 여기서 걸린다.
  - 데이터 모양(U01 보고서): 사연 226개 중 쪽 둘 35 · 셋 179 · 넷 12. 셋인 사연의 마지막 앞 쪽은 대개 첫 문단(120~170자), 장의 열쇠(갈래 문단이 붙은 글)와 넷인 사연은 마지막 앞 쪽이 두 문단에 걸쳐 250자를 넘을 수 있다.

## 목표와 범위

이번 작업으로 확인할 결과:

1. 쪽으로 듣는 카운터에서 사연 판이 **작은 말풍선**(830×약 300 — 값은 C1에서 한 번 재어 굳힘, 6019)으로 선다. 첫 쪽부터 마지막 앞 쪽까지 판의 크기와 대답 버튼 셋(`PageNext` · `PageAll` · `PageMark`)의 자리는 한 픽셀도 움직이지 않는다.
2. 마지막 앞 쪽이 작은 풍선에 들지 않는 긴 사연(장의 열쇠 · 쪽 넷 등)은 처음부터 **지금(U01)의 큰 판과 버튼 자리 그대로** 쪽으로 듣는다.
3. 다 펼치는 순간(마지막 쪽 · "다 듣는다" · 설정으로 펼침) 판은 지금의 830×440으로 돌아가고, 글은 한 픽셀도 움직이지 않는다(판의 아래 끝만 내려가며 조건 · 상대 · 보수 줄과 결정 버튼이 선다). 다 펼친 꼴은 한 번에 보인 꼴과 자리까지 같다.
4. 한 번에 보이는 길(FOLLOW · ALL_AT_ONCE · 들은 사연 · 쪽 하나)은 한 줄도 다르게 돌지 않는다 — 기존 UI 찍기 152장 바이트째 같음, 기존 테스트 11개 파일 0줄. 판정 · 채점 · 저장 · 데이터 0줄.

범위 밖: 판의 폭 줄이기 · 말풍선 꼬리 그림 · 바뀌는 순간의 트윈(모두 BACKLOG — C2).

## 설계 결정 (임시 — 모두 위임 안, 되돌리기 쉬움)

| 결정 | 내용 | 까닭 | 되돌리기 |
|---|---|---|---|
| 6015 | **크기는 둘뿐**: 작은 풍선 `SMALL_BUBBLE_HEIGHT`(830×약 300) 하나와 지금의 큰 판(830×440). 어느 것을 쓸지는 `_start_pages`에서 **사연마다 한 번** 정한다 — 마지막 앞 쪽(`revealed(text, ends, ends.size() - 1)`)의 어림 줄 수가 `SMALL_BUBBLE_LINES`(5) 이하면 작은 풍선, 넘으면 큰 판. 넘기는 동안 다시 정하지 않는다. 쪽마다 글 높이를 재어 판을 맞추지 않는다 | 사용자 덧말: 딱 맞추지 말고 넉넉한 고정 크기. 모든 사연에 한 값을 쓰면 그 값은 가장 긴 마지막 앞 쪽(장의 열쇠 — 두 문단 · 8~9줄)을 담아야 해 약 400이 되어 지금 440과 다를 바가 없다 — 그래서 "대부분의 사연 = 한 가지 작은 크기, 드문 긴 사연 = 지금 판"으로 갈랐다. 첫 쪽(2~3줄)이 5줄 풍선에 서니 여백은 넉넉하다 | 쉬움 — `fits_small_bubble`가 늘 false면 U01 꼴 |
| 6016 | **자리와 폭은 그대로**: 작은 풍선도 왼쪽 위 (410, 70) · 폭 830. 아래 끝만 짧다(바닥 y = 70 + `SMALL_BUBBLE_HEIGHT`). | 폭이 바뀌면 다 펼칠 때 글이 다시 줄바꿈되어 방금 읽은 줄이 모두 뛴다(6002의 "끝에서 자리가 안 움직인다"를 깬다). 판의 왼끝 410은 이미 의뢰인 그림(80~380) 바로 옆이라 손님의 말로 읽힌다 — 꼬리 그림 없이 있는 판 스타일만 쓴다 | 쉬움 — 폭은 판 U1의 물음(⑦)으로 |
| 6017 | **대답 버튼은 풍선의 바닥 줄에 붙고, 한 사연 안에서 고정**: 쪽 노드 셋의 자리 = U01 상수 + `Vector2(0, 판 높이 − 440)`(큰 판의 바닥에서 떨어진 거리 — `PageNext` 위 = 바닥 − 72, `PageAll` 위 = 바닥 − 66, `PageMark` y = 바닥 − 54 — 를 그대로 지킴). 작은 풍선(300)이면 `PageNext` (960, 298) · `PageAll` (790, 304) · `PageMark` (432, 316) | 크기를 한 사연 안에서 고정하니 버튼도 첫 쪽부터 마지막 앞 쪽까지 같은 자리 — 같은 자리 연타로 넘긴다. 버튼은 위로 올라 `Proceed`(y 590)와의 거리가 150 → 약 290으로 넓어진다(6004 · 6009가 더 잘 지켜짐). 펼친 뒤 그 자리에는 큰 판의 글(사연 · 조건)이 와서 연타가 아무것도 고르지 않는다 | 쉬움 — 올림 한 줄 |
| 6018 | **바뀌는 순간에 트윈을 넣지 않는다**: `reveal_all`이 숨긴 것을 되살린 뒤 판의 `custom_minimum_size` · `size`를 830×440으로 바로 되돌린다 | 글은 움직이지 않고(6016) 판의 아래 끝이 내려가며 조건 줄 · 버튼이 서는 것이라 "펼침"으로 읽힌다. 트윈은 테스트 · 찍기가 펼친 직후의 꼴을 재는 길을 흔들고, 판이 자라는 동안 EXPAND 빈칸 아래의 바닥 줄이 미끄러져 보인다. 누름은 지금의 400ms 도착 보호(6009)가 그대로 막는다 | 쉬움 — 느낌이 튀면 BACKLOG U01b-1 |
| 6019 | **줄 수 어림은 순수 함수, 크기는 한 번 재어 굳힌다**: `DialoguePages.estimated_lines(text)` = 문단(`"\n"`로 가름, 빈 문단 포함)마다 `maxi(1, ceili(length / CHARS_PER_LINE))`의 합, `CHARS_PER_LINE := 38`(너비 786 · 글자 20에서 한글만 이어진 줄 ≈ 39자 — 넘치지 않는 쪽으로 어림). `fits_small_bubble(text, ends)` = `ends.size() >= 2`이고 마지막 앞 쪽의 어림 ≤ `SMALL_BUBBLE_LINES := 5`. 판 높이 `SMALL_BUBBLE_HEIGHT`는 C1의 첫 실행에서 T609가 찍는 `bubblemetric`(글 위 − 70, 다섯 줄 높이)으로 `ceil10(글 위 − 70 + 다섯 줄 높이 + 8 + 72)`를 넣는다(처음 값 300). 재는 절차와 멈춤 ↓ | 글꼴 없이 같은 답을 내니 시험 · 찍기가 늘 같다. 어림이 실제보다 적게 나오는 글이 하나라도 있으면 T609가 모든 사연에서 잡는다. 6012(문턱을 데이터로 한 번 맞춤)와 같은 꼴 | 쉬움 — 상수 셋 |
| 6020 | **찍기 판정**: `run_ui_shots.ps1`의 `counterfit`에서 이름이 `counter-pages-*`인 장만 "폭 830 · 높이 200~440 · 판 안 글 바닥 ≤ 70 + 높이 − 16"(아래 여백 16 — 높이 440이면 지금의 494와 같아 큰 판의 판정이 느슨해지지 않는다)으로 보고, 나머지 `counter-*`는 지금처럼 830×440 · 글 바닥 494. 정확한 높이는 T609가 본다 | 러너가 GDScript 상수를 다시 적으면 둘이 어긋날 자리가 생긴다. 여백 16은 `Ui.add_panel`(`scripts/day_ui.gd` 218~219)의 값 | 쉬움 |

**재는 절차(6019 — C1 안에서)**

1. `SMALL_BUBBLE_HEIGHT := 300.0`으로 T609를 한 번 돌려 `bubblemetric,<글 위 − 70>,<다섯 줄 높이>` · `bubblestat,<작은 풍선 수>,<큰 판 수>,<가장 좁은 틈>`을 읽는다. 이 줄들은 `check.ps1` 요약에 나오지 않으니 요약 끝 `logs:` 줄의 로그 폴더에서 `tests-<조각>.log`를 Grep해 읽는다(`tests/check.ps1` 702행).
2. `SMALL_BUBBLE_HEIGHT` = `ceil10(글 위 − 70 + 다섯 줄 높이 + 80)`으로 고치고 다시 돌린다(T609 ⑤가 "필요 ≤ 값 ≤ 필요 + 20"을 지킨다).
3. 작은 풍선에 든 사연이 쪽으로 듣는 사연의 **70% 밑**이면 `SMALL_BUBBLE_LINES`를 6으로 한 번 올리고 1~2를 다시. 그래도 70% 밑이면 멈추고 보고(사용자 결정 거리).
4. T609 ④(어림이 실제를 넘치지 않음)가 걸리면 `CHARS_PER_LINE`를 2씩 내린다(32까지). 그래도 걸리면 멈추고 보고. 판정을 느슨하게 하지 않는다.
5. 굳은 값 셋(`CHARS_PER_LINE` · `SMALL_BUBBLE_LINES` · `SMALL_BUBBLE_HEIGHT`)과 `bubblestat` 줄을 보고서에 적는다.

## 작업 목록

### C1 — 코드 · 테스트 · 찍기 (커밋 하나)

| # | 대상 | 할 일 | 완료 확인 |
|---|---|---|---|
| 1-1 | `scripts/commission/dialogue_pages.gd` | 상수 `CHARS_PER_LINE := 38` · `SMALL_BUBBLE_LINES := 5`, `static func estimated_lines(text: String) -> int`(`text.split("\n", true)`의 문단마다 `maxi(1, ceili(float(p.length()) / CHARS_PER_LINE))` 합), `static func fits_small_bubble(text: String, ends: PackedInt32Array) -> bool`(`ends.size() < 2`면 false, 아니면 `estimated_lines(revealed(text, ends, ends.size() - 1)) <= SMALL_BUBBLE_LINES`). 상태 · 전역 난수 없음 | T608 |
| 1-2 | `scripts/commission/counter.gd` 상수(70~75행 곁) | `const BUBBLE_RECT := Rect2(410, 70, 830, 440)` · `const SMALL_BUBBLE_HEIGHT := 300.0`(6019의 절차로 굳힘). 70행 주석을 "자리는 큰 판(BUBBLE_RECT) 기준이고 풍선 높이만큼 올린다(결정 6017)"로 | — |
| 1-3 | `counter.gd` `_build` 207행 | `Rect2(410, 70, 830, 440)` → `BUBBLE_RECT`(값 같음 — 한 번에 보이는 길 0바이트 차이) | 찍기 152장 같음 |
| 1-4 | `counter.gd` 변수 | `var _bubble_panel: Control`(쪽으로 듣는 중에만 쓰임, 펼친 뒤에도 남아도 무방) | — |
| 1-5 | `counter.gd` `_start_pages` | 390행의 `bubble_panel` 찾기를 함수 머리로 올려 `_bubble_panel`에 담는다. `var height := _paged_bubble_height()`, `var lift := Vector2(0.0, height - BUBBLE_RECT.size.y)` — `_page_next.position = PAGE_NEXT_RECT.position + lift`, `_page_all.position = PAGE_ALL_RECT.position + lift`, `_page_mark.position = PAGE_MARK_POS + lift`(크기는 그대로). `_show_page()` 앞에서 `_set_bubble_height(height)` | T609 ①② |
| 1-6 | `counter.gd` 새 함수 둘(`_start_pages` 아래) | `func _paged_bubble_height() -> float`: `SMALL_BUBBLE_HEIGHT if DialoguePages.fits_small_bubble(_dialogue_text, _page_ends) else BUBBLE_RECT.size.y`. `func _set_bubble_height(height: float) -> void`: `var box := Vector2(BUBBLE_RECT.size.x, height)`, `_bubble_panel.custom_minimum_size = box`, `_bubble_panel.size = box`(**최소 크기를 먼저** — `size`가 옛 최소 440에 막히지 않게) | T609 ① |
| 1-7 | `counter.gd` `reveal_all` | `_held_back`을 되살린 루프 **뒤**, 쪽 노드를 지우기 전에 `if _bubble_panel != null: _set_bubble_height(BUBBLE_RECT.size.y)`. 다른 줄은 그대로(들음 표시 · `_hold_presses` 차례 같음) | T605 ④⑤⑨ 그대로 · T609 ③ |
| 1-8 | `tests/counter_pages_tests.gd` T606 | 792행 `inner`를 판의 실제 자리로: `Dialogue`의 조상 PanelContainer의 `get_global_rect().grow_individual(-22, -16, -22, -16)`. 다른 단언은 그대로(가장 긴 사연은 큰 판이라 값도 그대로일 것) | T606 OK |
| 1-9 | `tests/counter_pages_tests.gd` `list()` · 새 함수 | **T608** "말풍선 크기 고르기(순수)": ① `estimated_lines` — `"가".repeat(38)` → 1, `"가".repeat(39)` → 2, `"가\n나"` → 2, `""` → 1 ② `fits_small_bubble` — 쪽 하나(`ends.size() == 1`) false, `_three_page_text()`(마지막 앞 쪽 = 128자 한 문단 → 4줄) true, 아래 ③의 긴 글 false ③ 긴 글 = `_long_paragraph() + "\n" + _long_paragraph() + "\n" + "짧은 끝 문단이오."` → 쪽 4(둘째 문단의 나눔을 거둠), 마지막 앞 쪽 두 문단 → 어림 > 5. **T609** "말풍선 크기와 자리" ↓ | T608 · T609 OK |
| 1-10 | 같은 파일, T609 본문 | ① `_three_page_text()` 사연을 PAGED로 짓고(`_fresh_paged`) `_layout_now` 두 번: 판(`Dialogue`의 조상 PanelContainer)의 전역 자리 == `Rect2(410, 70, 830, SMALL_BUBBLE_HEIGHT)`, `PageNext` 자리 == `PAGE_NEXT_RECT.position + (0, SMALL_BUBBLE_HEIGHT − 440)`, `PageAll` · `PageMark`도 같은 올림. 쪽 노드 셋이 판 안쪽(여백 22 · 16 뺀 것)에 듦. `Proceed` 위 − `PageNext` 위 ≥ 150(U01은 152) ② `next_page` 한 번 → 다시 배치: 판 자리 · `PageNext` 자리가 ①과 같음 ③ 한 번 더 `next_page`(펼침) → 배치: 판 자리 == `Rect2(410, 70, 830, 440)` · `custom_minimum_size == (830, 440)`, `Dialogue`의 전역 위치가 ②와 같음, 같은 사연을 FOLLOW로 지은 카운터(**새** DayState — 들음 표시가 섞이지 않게)의 `Dialogue` 전역 자리와 같음. 1쪽에서 `reveal_all`도 같은 꼴 ④ 데이터 훑기: PAGED 카운터 하나를 지어 배치한 뒤 그 `Dialogue` 라벨로 `_all_dialogues()`의 쪽 ≥ 2인 글마다 마지막 앞 쪽을 넣고 `need = maxf(라벨.get_minimum_size().y, font.get_multiline_string_size(글, LEFT, 786, 20).y)`; 판 높이 h = 작은 풍선이면 `SMALL_BUBBLE_HEIGHT` 아니면 440; `글 위 + need + 8 ≤ 70 + h − 72`. 걸린 글은 의뢰인 이름 · 첫 20자와 함께 적음. 끝나면 라벨 글을 되돌림 ⑤ `bubblemetric` — 같은 라벨에 `"가\n가\n가\n가\n가"`를 넣어 다섯 줄 높이를 재고, `SMALL_BUBBLE_HEIGHT`가 `글 위 − 70 + 다섯 줄 + 80` 이상 · 그 +20 이하인지. `print("bubblemetric,%d,%d" % [...])` · `print("bubblestat,%d,%d,%d" % [작은, 큰, 가장 좁은 틈])` ⑥ ⑤의 비율: 작은 풍선 ≥ 쪽 사연의 70%(6019 절차 3) ⑦ 찍기 `counter-pages-first`의 의뢰(`_pick_commission(3)`)가 작은 풍선 — 아니면 실패로 적고 보고(고르기는 바꾸지 않는다) ⑧ 긴 글(T608 ③)을 PAGED로: 판 440 · `PageNext` == `PAGE_NEXT_RECT`(U01 꼴 그대로) | T609 OK, 두 `print` 줄이 나옴 |
| 1-11 | `tests/run_ui_shots.ps1` 308행 · 19행 주석 | 308행을 가른다: `$name -like 'counter-pages-*'`면 `[int]$cp[2] -ne 830 -or [int]$cp[3] -lt 200 -or [int]$cp[3] -gt 440` · `[int]$cp[4] -gt 70 + [int]$cp[3] - 16`(판 아래 여백 16 — 높이 440이면 지금의 494와 같은 값)을 이유로 적고, 아니면 지금 두 줄 그대로. 19행 주석에 "counter-pages-* are judged as the paged bubble (U01b 6020)" 한 구절 | 러너 OK |
| 1-12 | `tests/ui_shots.gd` | 고침 없음(장 셋은 그대로 PAGED 카운터를 찍고 `counterfit`이 판 크기를 그대로 찍는다) | — |

확인(메인): `tests\check.ps1 -Turn u01 -Budget 400` 한 줄(PARTIAL이면 같은 명령 다시). 기대 요약:
- 테스트 네 조각 OK — 새 T608 · T609, 고친 T606, T605 그대로. 기존 테스트 11개 파일 0줄.
- UI 찍기 156장: **바뀌는 장은 `counter-pages-first` · `counter-pages-mid` 둘**(작은 풍선), `counter-pages-longest`는 가장 긴 사연이 큰 판이면 그대로(작은 풍선이면 셋 — 그 경우 보고에 적음). 나머지 153장(기존 152장 포함) 바이트째 같음. `counterfit` 156줄 OK. 바뀐 장의 바탕은 U01 때와 같은 길로 새로 받는다.
- 통계 층 · 스모크 · 걷기 골든이 바탕과 같음(판정 0줄).
- 커밋 앞에 `-Full`은 메인의 규칙대로.

### C2 — 문서 (메인, 커밋 하나)

| # | 대상 | 할 일 |
|---|---|---|
| 2-1 | `docs/DECISIONS.md` | 6015~6020 한 줄씩(굳은 값 셋 포함) |
| 2-2 | `docs/reports/U01b-bubble-size.md` | 보고(CLAUDE.md 10장 꼴) — `bubblestat` · `bubblemetric` 줄, 굳은 값, 바뀐 찍기 장 |
| 2-3 | `docs/BACKLOG.md` | U01b-1 바뀌는 순간의 짧은 트윈(판 아래 끝만 0.12초, 되살림은 끝난 뒤 — 테스트는 끝 상태로 재게) · U01b-2 폭 줄이기 · 꼬리 그림(펼칠 때 글이 다시 줄바꿈되는 값과 함께) · U01b-3 큰 판으로 듣는 사연 목록(`bubblestat`의 큰 판 수 — 장의 열쇠를 쪽 넷 안에서 더 고르게 나눌지) |
| 2-4 | `docs/HANDOFF_BOARDS.md` 판 U1 | 물음 ⑦ 한 줄: "쪽으로 듣는 동안의 작은 말풍선(830×값) — 크기 · 폭 · 펼칠 때 판이 내려가는 느낌(트윈 없음)이 맞는가" |
| 2-5 | `docs/PROGRESS.md` · `docs/HANDOFF.md` | 끝에 한 줄 · UI 갈래 문단 |

## 위험

- **판이 작아지지 않을 수 있음**: 짓는 순간 자동 줄바꿈 라벨의 최소 높이가 잠깐 크게 잡히면 `Control`이 판을 키우고 다시 줄이지 않는다. T609 ①이 배치 두 번 뒤의 판 높이를 재어 잡는다. 걸리면 `_set_bubble_height`를 `_show_page()` 뒤로 옮기거나 `call_deferred`로 한 번 더 부른다(테스트는 그 뒤에 잰다) — 구현자가 고르고 보고에 적는다.
- **어림이 모자람**: 앞으로 들어올 사연이 넓은 글자로만 이어지면 다섯 줄 어림이 실제 여섯 줄일 수 있다 — T609 ④가 모든 데이터에서 매번 잡는다(새 사연이 들어올 때도).
- **창에서만 보이는 것**: 판이 내려가는 순간의 느낌 — playtester 목록 ↓.

## playtester 목록 (게임 창, `play.ps1`)

- P1 처음 손님(쪽 셋): 판이 의뢰인 옆의 작은 풍선으로 서고, 1/3 → 2/3에서 판 크기 · 대답 버튼 자리가 그대로인가(같은 자리 연타로 넘어가는가).
- P2 마지막 대답: 글이 움직이지 않고 판이 아래로 늘며 조건 · 보수 줄과 "맡는다"가 서는가 — 튀어 보이는가(판 U1 ⑦의 재료).
- P3 마지막 대답을 빠르게 두 번 누름: 두 번째가 아무것도 고르지 않는가.
- P4 장의 열쇠 손님(또는 쪽 넷인 사연): 처음부터 큰 판으로 쪽을 듣는가(U01 꼴).
- P5 듣는 중 Esc → 설정 → 읽기 "한 번에 다 본다": 돌아오면 큰 판으로 펼쳐져 있는가.

## 사용자 결정 필요

없음(막는 것 없음). 판 U1에 물음 ⑦ 한 줄을 더한다(2-4) — 답이 "더 작게"면 `SMALL_BUBBLE_LINES`를 4로(높이도 따라 줄고 큰 판으로 가는 사연이 늘어남), "폭도 좁게"면 BACKLOG U01b-2(펼칠 때 글이 다시 줄바꿈됨을 받아들일지와 함께), "튄다"면 BACKLOG U01b-1.
