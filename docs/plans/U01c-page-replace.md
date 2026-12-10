# U01c — 쪽마다 그 쪽의 글만 (넘기면 지우고 새로)

- 계획 번호: U01c (U01 · U01b의 덧계획 — UI 갈래)
- 버전: v1 (2026-12-10)
- 개발 단계: 6단계 뒤의 다듬기(CLAUDE.md 9장 — 끝난 단계의 화면을 고친다). 단계를 넘지 않는다.
- 작업 나무 · 가지: `C:\godot\bravi`, 가지 `story-096e2`(깨끗함) 위에 커밋 하나
- 번호 자리: 결정 **7001~7007**(설계 결정 D0), 테스트 **T610**
- 근거
  - 사용자 2026-12-10: "의뢰를 받을때 계속 듣겠다를 누르면 말풍선이 지워진 다음 새로운 글이 나왔으면 좋겠어. 이렇게 띄엄띄엄 나온다고 가독성이 올라가지 않는거 같아"
  - 사용자 답(메인이 물음): 마지막 쪽은 **"마지막 쪽만 + 다시 듣기"** — 끝까지 새 쪽만 보이고, 다 들은 뒤 작은 "처음부터 다시"로 첫 쪽부터 다시 넘겨 본다(상대의 버릇 귀띔이 사연 첫 문단에 있어 다시 읽을 길이 필요 — T117).
  - 뒤집는 결정: U01 **6002**(쪽은 이어 붙는다 · 다 펼친 꼴 = 지금 꼴), U01 **6001**의 끝 구절(`revealed`가 마지막 쪽에서 원문), U01b **6015**의 고르는 기준(마지막 앞 쪽까지 쌓인 글의 어림). 그대로 두는 것: 6001의 쪽 나눔(`page_ends` 0줄) · 6003(숨기는 자리) · 6004(넘기는 길 셋 · 보호) · 6005(맞장구) · 6006 · 6008 · 6013 · 6014(들음) · 6009(400ms 보호) · 6010 · 6016~6019(크기 둘 · 폭 · 버튼 자리 · 트윈 없음 · 어림).
  - 지금 코드(메인이 읽은 것 + 이 계획을 쓸 때 읽음): `scripts/commission/dialogue_pages.gd`(148줄 — `revealed` 70~74, `fits_small_bubble` 86~89), `scripts/commission/counter.gd` 상수 71~77(`BUBBLE_RECT` · `SMALL_BUBBLE_HEIGHT` 270 · `PAGE_NEXT_RECT` · `PAGE_ALL_RECT` · `PAGE_MARK_POS` · `PAGE_ALL_TEXT` "다 듣는다"), 말풍선 짓기 231~269(머리는 `Ui.add_panel_head` — 글꼴 20, 판 안쪽 여백 좌우 22 · 위아래 16), 숨길 범위 247 · 271 · 316, 쪽 고름 328~334, `_start_pages` 414~442, `_show_page` 470~476, `next_page` 480~487, `reveal_all` 491~512, `_flow_dialogue` 516~520(`first := from <= 0` — 돌려보낸 말 뒤 · 첫머리 판 붙듦을 첫 글에만, 6075), `_shown_length` 538~541, `_on_settings_changed` 563~565, `_unhandled_input` 692~696(Space).
  - `TextFlow.attach`(`scripts/ui/text_flow.gd` 58~80): 그날(6071 범위) 같은 인물의 같은 글은 다시 흐르지 않는다 — 다시 듣기의 쪽은 이 규칙으로 한 번에 선다(새 코드 0).
  - 테스트 · 찍기: `tests/counter_pages_tests.gd` `_check_text`(113~131 — `revealed`의 쌓임 단언), T605 ②③④(646~685), T606(766~817), T608(826~841 — `_long_bubble_text`가 큰 판이라는 단언 840), T609 ③④⑧(888~967). `tests/ui_shots.gd` 176~177(장 목록) · 882~897(`_counter_pages_*`), `tests/run_ui_shots.ps1` 19 · 89(`$count = 156`) · 308~310(`counter-pages-*` 판정 — 830×200~440, 글 바닥 ≤ 70 + 높이 − 16).

## 목표와 범위

이번 작업으로 확인할 결과:

1. 쪽으로 듣는 카운터에서 대답(`PageNext` · 말풍선 클릭 · Space)을 누르면 **앞 쪽의 글이 지워지고 다음 쪽의 글만** 처음부터 흐른다.
2. 마지막 쪽에 오면 그 쪽의 글만 보이고, 숨었던 조건 · 상대 · 보수 · 흥정 · 맡는다 / 돌려보낸다가 지금처럼 선다. 말풍선 머리 줄 오른쪽에 작은 **"처음부터 다시"**(`PageReplay`)가 선다.
3. "처음부터 다시"를 누르면 첫 쪽부터 같은 길로 다시 넘기고(주문서와 결정 버튼은 다시 숨는다), 끝나면 2와 같은 꼴로 돌아온다.
4. 원문 전체가 한 번에 서는 길은 그대로다: "다 듣는다" · 설정 "한 번에 다 본다" · 이미 들은 사연 · 쪽이 하나뿐인 사연 · 테스트와 찍기가 붙이는 카운터(D3).
5. 쪽이 쌓이지 않으니 작은 풍선을 고르는 기준이 "앞 쪽들 가운데 가장 긴 한 쪽"이 된다(D4).

범위 밖: 정산 · 이야기 판 · 첫머리 판 · 결투 · 판정 · 채점 · 저장 · 데이터(0줄). 쪽 나누는 셈 `page_ends`와 그 상수(0줄 — 넘김 수는 그대로).

## 설계 결정 (임시 — 모두 되돌리기 쉬움, 코드 두 파일 안)

- **D0 번호 띠** — 새 결정은 7001~7007. U 갈래의 마지막은 6020이지만 6021~6221은 소리 갈래(A)가 이미 썼다(합침 ⑤의 겹침). 겹침을 늘리지 않으려고 소리 띠(6000~6999) 밖의 빈 띠를 쓴다(DECISIONS에 7xxx 줄 없음 — Grep). 메인이 다른 띠를 고르면 아래 번호와 코드 주석의 번호만 바꾼다.
- **D1 쪽 글** (7001, 6002 · 6001 끝 구절을 바꿈) — `DialoguePages.page_text(text, ends, page) -> String`: `page`쪽(1부터, 1~쪽 수로 묶음)의 글 = `text.substr(앞 쪽 끝, 이 쪽 끝 − 앞 쪽 끝)`의 앞뒤에서 빈칸 · 전각 빈칸(`"　"`) · 줄바꿈을 뗀 것. 앞 쪽 끝은 1쪽이면 0, 아니면 `ends[page − 2]`. 쪽이 하나(`ends.size() <= 1`)면 `text` 그대로. 쪽 글을 모두 이으면 빈칸 · 줄바꿈 밖의 글자가 원문과 하나도 다르지 않다(T601 · T610이 지킴). `revealed`는 쓰는 곳이 없어지니 지운다(쌓인 글은 이제 어디에도 서지 않는다).
- **D2 끝 꼴과 다시 듣기** (7002 · 7003)
  - 마지막 쪽 넘김의 끝 꼴: `Dialogue` = `page_text(n)`(처음부터 흐름) · 숨긴 노드 되살림 · 판 830×440 · 쪽 노드 셋 지움 · 들음 표시(6014) · 400ms 보호(6009) — 여기까지 지금 `reveal_all`과 같고, 더해 `PageReplay` 하나가 선다.
  - `PageReplay`: 버튼, 글 "처음부터 다시"(`PAGE_REPLAY_TEXT`), 글꼴 16, `focus_mode = FOCUS_NONE`, 자리 `PAGE_REPLAY_RECT := Rect2(1068, 86, 150, 32)` — 말풍선 머리 줄의 오른쪽 끝(판 안쪽 오른쪽 1218에 붙고 위 86은 안쪽 위). 까닭: ① 마지막 대답을 누르던 손 밑(`PAGE_NEXT_RECT` 960,438 — 판 아래 오른쪽)에서 멀다 — 그 자리에 두면 대답을 두 번 누른 손이 곧바로 다시 듣기를 연다. ② "이 사람의 말을 다시 듣는다"가 말한 사람의 이름 곁에 선다. ③ 판 바닥의 조건 · 보수 · 흥정 대답 줄(긴 글이 올 수 있음)과 겹칠 일이 없다. 값은 출발값 — C2 찍기에서 머리 아래 줄선과 닿으면 높이만 ±6 안에서 고친다(T606이 글 · 버튼과 겹침 0을 지킨다).
  - 누르면(`replay_pages()`, 테스트도 부른다): `PageReplay`를 지우고 **처음 쪽 듣기와 같은 길**로 연다 — 그때 보이는 주문서 · 결정 버튼을 다시 숨기고, 풍선 높이를 다시 고르고(같은 셈이라 같은 값), `PageNext` · `PageAll` · `PageMark`를 다시 붙이고 1쪽부터. 맞장구 · 쪽 표시는 처음과 같은 차례(6005 그대로). 끝나면 같은 끝 꼴(다시 `PageReplay`). 쪽 글은 그날 이미 본 글이라 6071로 한 번에 선다.
  - 주문서를 다시 숨기는 까닭: 쪽을 듣는 동안의 꼴을 하나로 둔다 — 숨기지 않으면 판 아래의 `PageNext`가 보수 줄 · 흥정 줄 위에 겹치고, 작은 풍선도 못 쓴다. 흥정한 뒤라도 상태는 노드에 남아 되살릴 때 그대로다(되살리는 것은 그때 보이던 것만 — 6003).
  - **말풍선 클릭은 다시 듣기를 겸하지 않는다**: 마지막 쪽은 버튼이 선 채로 흐르고, 흐름을 건너뛰려고 풍선을 누르는 손(지금의 버릇)이 다시 듣기를 열면 안 된다. Space도 겸하지 않는다(6004 — Space는 넘김에만). 끝 꼴에서 풍선 클릭 · Space는 지금처럼 아무것도 안 한다.
- **D3 원문 전체로 남는 길** (7004) — 지금처럼 원문 전체이고 `PageReplay`가 없다.
  - "다 듣는다"(`PageAll`, 첫 듣기와 다시 듣기 모두): 남은 말을 한 번에 보려는 손이라 원문 전체가 맞다 — 다 보이니 다시 듣기도 필요 없다.
  - 설정 `dialogue_all_at_once`: 사용자가 고른 길이다(6007). 쪽 중에 바꾸면 펼침(6010)에 더해, **끝 꼴(`PageReplay`가 선 때)에서 바꿔도** 원문 전체로 바꾸고 `PageReplay`를 지운다 — 설정이 "한 번에"인데 마지막 쪽만 남는 꼴을 두지 않는다.
  - 이미 들은 사연(6006): 다시 선 사연은 다시 읽기라 한 번에 훑는 꼴이 맞고, 들음 표시는 쪽 단위가 아니다.
  - 쪽이 하나뿐인 사연: `page_text`가 원문 그대로라 차이가 없다.
- **D4 풍선 높이** (7005, 6015의 기준을 바꿈) — 크기는 둘(270 · 440)과 자리 · 폭 · 버튼 자리 그대로(6015 · 6016 · 6017). 고르는 기준만: `fits_small_bubble` = 쪽이 둘 이상이고 **1쪽 ~ 마지막 앞 쪽 각각의** `estimated_lines(page_text(...))`가 모두 `SMALL_BUBBLE_LINES`(5) 이하. 마지막 쪽은 늘 큰 판(끝 꼴)에 서니 보지 않는다. 쌓이지 않으니 작은 풍선이 거의 전부가 된다(지금 `bubblestat` 작은 190 · 큰 36에서 큰 쪽이 줄어듦 — 값은 C2에서 적는다). 끝 꼴의 높이는 830×440 그대로(주문서가 선다). 다시 듣기는 같은 셈으로 다시 고른다.
- **D5 흐름** (7006) — 쪽마다 새 글을 처음(0)부터 흐른다(`_show_page`). 돌려보낸 말 뒤에 흐르기 · 첫머리 판의 붙듦(6075)은 **이 카운터의 첫 흐름에만** — 지금은 `from <= 0`으로 첫 글을 가렸는데 이제 모든 쪽이 0부터라, 첫 흐름을 했는지를 칸 하나(`_flowed_once`)로 가린다. 끝 꼴의 마지막 쪽도 처음부터 흐른다(버튼은 이미 서 있다 — 지금 `reveal_all(from)`이 남은 말을 흐르게 하던 것과 같은 꼴). "다 듣는다" · 설정 펼침 · 들은 사연은 지금처럼 끝 자리에서 붙여 흐르지 않는다.
- **D6 찍기** (7007, 6011 · 6020에 더함) — 새 장 `counter-pages-end`(쪽이 셋인 사연을 끝까지 — 마지막 쪽만 · `PageReplay`)로 157장. 판정은 기존 `counter-pages-*` 줄(830×200~440 — 끝 꼴은 440이라 듦). 바뀌는 기존 장은 `counter-pages-mid`(2쪽만)와 `counter-pages-longest`(마지막 앞 쪽만 — 풍선도 작아질 수 있다) 둘뿐. `counter-pages-first`(1쪽 = 지금과 같은 글 · 같은 풍선)와 나머지 153장은 바이트째 같아야 한다.

## 작업 목록

커밋은 하나(C1~C3을 마치고 확인한 뒤). 코드 · 테스트는 Sonnet 구현자가 Edit로만, 고친 뒤 다시 읽지 않는다. 지킬 것: 한 번에 보이는 길(FOLLOW · ALL_AT_ONCE · 들은 사연 · 쪽 하나)은 한 줄도 다르게 돌지 않는다 — 쪽 고름(328~334)의 조건과 `wants_pages`는 0줄. 숨기는 범위(247 · 271 · 316의 세 인덱스)도 0줄.

### C1 코드 — 두 파일

**`scripts/commission/dialogue_pages.gd`**

1. `revealed`(69~74)를 지우고 그 자리에 `page_text(text, ends, page)`(D1)와 비공개 `_trim_gaps(s)`(`strip_edges()` 뒤 앞뒤의 `"　"`를 떼고 다시 `strip_edges()`, 더 뗄 것이 없을 때까지)를 둔다. 주석 한 줄: 쪽 글만 · 결정 7001.
2. `fits_small_bubble`(85~89): 쪽이 둘 미만이면 거짓(그대로), 아니면 `for p in range(1, ends.size())`의 `estimated_lines(page_text(text, ends, p))`가 하나라도 `SMALL_BUBBLE_LINES`를 넘으면 거짓, 아니면 참. 주석의 "마지막 앞 쪽" → "앞 쪽들 각각"(결정 7005). 15행 상수 주석도 같은 뜻으로.
3. 3행 머리 주석의 결정 번호에 7001을 더한다.

**`scripts/commission/counter.gd`**

4. 상수(77행 아래): `PAGE_REPLAY_RECT := Rect2(1068, 86, 150, 32)` · `PAGE_REPLAY_TEXT := "처음부터 다시"`. 변수(103 · 107 근처): `var _page_hold: Array[CanvasItem] = []`(쪽 동안 숨길 후보 — 한 번 모음), `var _page_replay: Button`, `var _flowed_once := false`.
5. `_start_pages`(414~442)를 둘로 나눈다.
   - `_start_pages(bubble, bubble_from, self_from, self_to)`: 두 범위의 자식 가운데 CanvasItem을 `_page_hold`에 담는다(숨기지는 않는다). `_bubble_panel`을 찾고 `gui_input` · 설정 `changed`를 **여기서 한 번만** 잇는다(다시 듣기에서 두 번 이으면 오류). 그리고 `_open_pages()`.
   - `_open_pages()`: `_page_hold`의 각 항목을 `is_instance_valid`일 때 `_hold_back`(보이는 것만 숨기고 담는 지금 함수 그대로), 높이 · lift 계산, `PageNext` · `PageAll` · `PageMark`를 지금과 같은 값 · 같은 차례로 붙임, `shown_pages = 1`, `_show_page()`, `_set_bubble_height(height)` — 지금 `_start_pages`의 나머지 줄 그대로.
6. `_show_page`(470~476): `from` 계산을 지우고 `_dialogue.text = DialoguePages.page_text(_dialogue_text, _page_ends, shown_pages)` 뒤 `_flow_dialogue(0)`. 표시 · 맞장구 줄은 그대로.
7. `next_page`(480~487): 마지막 쪽이 되면 `reveal_all(...)` 대신 새 `_finish_pages()`.
8. 새 `_finish_pages()`: `shown_pages = 쪽 수`, `_drop_flow()`, `Dialogue` = `page_text(마지막)`, `_flow_dialogue(0)`, `_restore_held()`, 판 440(`_set_bubble_height(BUBBLE_RECT.size.y)`), `_free_page_nodes()`, `day.mark_dialogue_heard(_dialogue_text)`, `_hold_presses()`, `_add_page_replay()`. 주석 한 줄: 끝 꼴 = 마지막 쪽만 + 다시 듣기(7002).
9. 도우미 셋(지금 `reveal_all` 499~510의 줄을 옮김): `_restore_held()`(담은 것 `visible = true` · 비움), `_free_page_nodes()`(셋 가운데 null 아닌 것만 `remove_child` · `queue_free`, 칸을 null로), `_add_page_replay()`(`Ui.add_button(self, PAGE_REPLAY_TEXT, 16, "PageReplay")`, `PAGE_REPLAY_RECT`의 자리 · 크기, `FOCUS_NONE`, `pressed` → `replay_pages`) · `_free_page_replay()`(있으면 지우고 null).
10. `reveal_all`(491~512): 매개변수 `flow_from`을 없앤다(부르는 곳이 `PageAll` · 설정뿐이 된다). 첫 줄 보호를 `if not is_paging() and _page_replay == null: return`으로. 본문: `shown_pages = 쪽 수` · `_drop_flow()` · `Dialogue` = 원문 · `_flow_dialogue(_dialogue_text.length())`(흐르지 않음) · `_restore_held()` · 판 440 · `_free_page_nodes()` · `_free_page_replay()` · 들음 표시 · `_hold_presses()`. 끝 꼴에서 불려도 되살릴 것 · 쪽 노드가 없어 그 줄들은 아무것도 안 한다.
11. 새 공개 `replay_pages()`: `if is_paging() or _page_replay == null: return`, `_free_page_replay()`, `_open_pages()`. 주석 한 줄: 처음 듣기와 같은 길(7003).
12. `_flow_dialogue(from)`(516~520): `var first := from <= 0` → `var first := from <= 0 and not _flowed_once`, 붙인 뒤 `_flowed_once = true`. 515행 주석을 "쪽마다 그 쪽의 글을 처음부터 흐른다. 돌려보낸 말 뒤 · 첫머리 판의 붙듦은 이 카운터의 첫 흐름에만(6075 · 7006)"으로.
13. `_shown_length`(538~541)를 지운다(부르는 곳이 없어진다 — Grep으로 0인지 본다).
14. `_on_settings_changed`(563~565): `is_paging()` → `(is_paging() or _page_replay != null)`. 562행 주석에 "끝 꼴에서도(7004)".
15. 334행 근처 · 497행 근처의 "다 펼친" 주석은 고치는 줄일 때만 줄인다.

완료 확인: Grep으로 `revealed` · `_shown_length`가 `scripts/`에 0, `page_text`가 counter.gd에 둘(`_show_page` · `_finish_pages`). 동작은 C2의 테스트.

### C2 테스트 · 찍기

**`tests/counter_pages_tests.gd`**

1. `_check_text`(113~131, T601이 만든 글과 모든 데이터에 부름): 126~130의 `revealed` 줄을 지우고 쪽마다 ① `page_text(text, ends, i + 1)`이 비지 않음 ② 원문에서 앞 쪽 뒤에 차례로 있음(`text.find(page, cursor)` ≥ cursor, cursor를 그 끝으로) ③ 끝으로 `_squash(text) == 쪽 글을 이은 것의 _squash`(`_squash` = `" "` · `"　"` · `"\n"` · `"\t"` · `"\r"`를 지운 글 — 새 도우미). 113행 주석의 "다 펼치면 원문" → "쪽 글을 이으면 원문을 빠짐없이 덮음".
2. T605 ②(649) · ③(671): `revealed(text, ends, n)` → `page_text(text, ends, n)`, 메시지의 `revealed(1)` → `page_text(1)`.
3. T605 ④(679~684)를 끝 꼴로: `not is_paging` · `Dialogue == page_text(text, ends, 3)` · `not _has_page_nodes` · `PageReplay`가 있고 보임 · `Proceed` · `Decline` · `PayLine` · 조건 글이 보임(② 줄의 꼴) · 들음 · `shown_pages == 3`. 683행의 `_dump == follow_dump` 단언은 지운다(끝 꼴은 이제 한 번에 보인 꼴과 다르다 — 같은 꼴은 ⑤의 `reveal_all`이 지킨다). 679행 주석도.
4. T605 ⑤ · ⑥ · ⑦ · ⑧ · ⑨는 0줄(⑤ `reveal_all` = 원문 · `follow_dump`, ⑦ 735의 Space로 끝 · ⑨ 설정 펼침 = 원문). `_has_page_nodes`(579)는 그대로(셋만 본다) — `PageReplay`는 T610이 따로 본다.
5. T608(836 · 840): 836 메시지를 "앞 쪽들이 다섯 줄 안인 글이 작은 풍선에 들지 않음"으로. 840을 바꾼다 — `_long_bubble_text`(쪽 넷, 각 쪽 네 줄 안)는 이제 **작은 풍선에 든다**고 단언하고, 새 도우미 `_tall_page_text()` = `"가".repeat(200) + "\n" + "짧은 끝 문단이오."`(문장 부호가 없어 잘리지 않는 200자 — 6줄 어림 · 쪽 둘)가 작은 풍선에 들지 않는다고 단언.
6. T609 ③(889~896): 끝 꼴의 `Dialogue == page_text(마지막)` 한 줄을 더한다(판 · 글 자리 단언은 그대로 — 글은 판 맨 위라 움직이지 않는다). ④ 훑기(926~945): `shown` = 마지막 앞 쪽까지 쌓인 글 → 1쪽 ~ 마지막 앞 쪽 **각각**의 `page_text`로 재고(쪽마다 `room`, `narrow`), 작은 · 큰 수는 사연마다 한 번(`fits_small_bubble`). 945 메시지에 쪽 번호. ⑧(961~966): `_long_bubble_text` → `_tall_page_text`, 주석 "긴 쪽이 있는 글은 U01 꼴 그대로".
7. 새 **T610** "쪽 글과 다시 듣기"(목록 41행 아래, 함수는 T609 뒤):
   - ① 순수: 쪽 하나(`ends = [len]`)는 원문 그대로 · page 0은 1쪽 · page > 쪽 수는 마지막 쪽 · `_long_paragraph`의 빈칸을 `"　"`로 바꾼 글(한 문단 · 쪽 둘)의 2쪽이 `"　"`로 시작하지 않음 · 쪽 글 어디에도 앞뒤 `"\n"` 없음.
   - ② 화면(T605의 셋 쪽 글 · `_fresh_paged`): `next_page` 둘 → 끝 꼴. `PageReplay`의 `focus_mode`가 `FOCUS_NONE`, 글이 `Counter.PAGE_REPLAY_TEXT`. `replay_pages()` → `is_paging` · `shown_pages == 1` · `PageMark` "1/3" · `Dialogue == page_text(1)` · `Proceed` · `Decline` · `PayLine`이 숨음 · `PageReplay` 없음 · 판이 작은 풍선 상자(T609의 `small_box`, `_layout_now` 두 번 뒤). `next_page` 둘 → ② 첫 끝 꼴과 같음(`Dialogue` · `PageReplay` 보임 · `Proceed` 보임 · 판 440).
   - ③ 다시 듣는 중 `reveal_all` → `Dialogue == text` · `PageReplay` 없음 · `_dump == follow_dump`(같은 하루의 FOLLOW 카운터 — T605 ①의 꼴).
   - ④ 엇길: 쪽 중(`is_paging`)의 `replay_pages()`와 FOLLOW 카운터의 `replay_pages()`는 `_dump`를 바꾸지 않음. 끝 꼴에서 풍선 왼쪽 클릭(T605 ⑦의 이벤트 꼴)과 Space는 다시 듣기를 열지 않음(`is_paging` 거짓 그대로).
   - ⑤ 설정(자동 로드 Settings가 있을 때만 — T605 ⑨의 꼴): 거짓으로 끝 꼴까지 간 뒤 `set_dialogue_all_at_once(true)` → `Dialogue == text` · `PageReplay` 없음. 끝에 참으로 되돌림.
   - ⑥ 첫 흐름만 붙듦(D5): 새 카운터에 `screen.set("_flow_held", true)` · `screen.set("_flow_after", 아무 노드)`를 넣은 뒤 `next_page` → `Dialogue` 아래 새 `TextFlow`의 `_held`가 거짓 · `_after`가 null(`get`으로 읽음). 끝 꼴 · 다시 듣기의 1쪽에서도 같음.
8. T606(766~817)에 끝 꼴의 자리를 더한다(`next_page` 한 번 더): `PageReplay`가 판 안쪽(`inner`)에 듦 · `Dialogue`의 rect · `Proceed` · `Decline` · 있으면 `Haggle` · `SwitchSide`와 겹치지 않음 · 글 폭(글꼴 16) ≤ 버튼 폭 − 24 · 글자가 글꼴에 있음(808의 `new_texts`에 더함) · **머리 글 폭 훑기**: `_tres_under("res://data/commissions")`의 모든 `client_name` 가운데 가장 긴 것에 ⓐ `StoryText.CHAPTER_TAG_FMT % "3막 10장"`(장 꼬리의 가장 긴 꼴을 자리채움으로) + `StoryText.RETRY_TAG`, ⓑ `Counter.TALE_TAG_*` 셋 가운데 가장 긴 것(지금 `TALE_TAG_PUT_OFF`) — 두 조합 중 긴 쪽 — 의 폭(글꼴 20) + 432 + 12 ≤ `PageReplay` 왼쪽. 어긋나면 값을 고치지 말고 보고한다(머리 줄 배치를 다시 정할 일).

**`tests/ui_shots.gd` · `tests/run_ui_shots.ps1`**

9. `_counter_pages_end()`: `_screen_paged(_paged_day(_pages_path(3)))` 뒤 `next_page` 둘, 설명 "카운터: 쪽이 셋인 사연을 끝까지 — 마지막 쪽만 · 처음부터 다시". 목록(177행)의 `counter-pages-longest` 뒤에 `["counter-pages-end", _counter_pages_end]`. `_counter_pages_longest`의 설명을 "가장 긴 사연의 마지막 앞 쪽(그 쪽만 — 글이 대답 버튼에 닿지 않는가)"으로.
10. `run_ui_shots.ps1` 89행 `$count = 157`, 19행 주석 끝에 "U01c added counter-pages-end (157)."(ASCII만).

완료 확인: 아래 "확인".

### C3 문서 (메인)

11. `docs/rules/day-and-reputation.md` 7행의 사연 쪽 넘김 구절을 바꾼다 — "한 쪽씩 이어 붙고" → "넘길 때마다 앞 쪽을 지우고 다음 쪽만 보이고(계획 U01c)", "'다 듣는다'는 남은 말을 한 번에 편다" 뒤에 "(원문 전체)", "마지막 쪽과 함께 선다" 뒤에 "— 마지막 쪽에는 그 쪽만 보이고 머리 줄의 '처음부터 다시'로 첫 쪽부터 다시 넘긴다", 풍선 괄호의 "마지막 앞 쪽이 다섯 줄을 넘는" → "앞 쪽 가운데 하나라도 다섯 줄을 넘는".
12. `docs/DECISIONS.md` U01b 절(4423~) 뒤 · 합침 절(4592) 앞에 "## 계획 U01c — 쪽마다 그 쪽의 글만 (2026-12-10, UI 갈래)" 절과 7001~7007(D0~D6 한 줄씩), 실행 줄(`bubblestat` 새 값 · 찍기 157 · 눈 판정). 6002 · 6015 줄 끝에 "(U01c 7001 · 7005가 바꿈)" 한 구절.
13. 보고서 `docs/reports/U01c-page-replace.md`, `docs/PROGRESS.md` 끝 한 줄, HANDOFF(UI 갈래 문단).

완료 확인: Grep `revealed`가 `docs/rules/`에 0, `7001`이 DECISIONS에 한 줄.

## 확인

1. 자동: `powershell -ExecutionPolicy Bypass -File C:\godot\bravi\tests\check.ps1 -Turn <세션 이름> -Budget 450`(전경, `PARTIAL`이면 같은 명령 다시). 기대 요약:
   - `CHECK OK`, 실패 0. `counter_pages_tests`의 T601~T610 모두 통과, `text_reveal_tests` 통과(카운터 흐름 `_check_counter_flows`는 한 번에 보이는 카운터라 0줄).
   - INFO: `pagestat`은 이 커밋 앞과 같음(쪽 나눔 0줄), `bubblemetric`도 같음, `bubblestat`은 큰 판 수가 줄고(지금 작은 190 · 큰 36) `narrow` ≥ 0 — 새 값을 보고서 · 실행 줄에 적는다.
   - UI 찍기 157장, `counterfit` 위반 0. 바뀐 장은 `counter-pages-mid` · `counter-pages-longest` · 새 `counter-pages-end`뿐(D6) — 다른 장이 바뀌었으면 멈추고 보고.
2. 눈 판정(새 하위 에이전트 `sonnet`, 메인은 장을 Read하지 않음): `check.ps1 -Turn <세션 이름> -Ui counter-pages -Shots <스크래치패드 폴더>`로 찍은 `counter-pages-mid` · `counter-pages-end` 두 장. 볼 것 ㉠ mid: 말풍선에 2쪽 글만(1쪽 글이 위에 남아 있지 않음), 작은 풍선 ㉡ end: 3쪽 글만 · 조건 · 상대 · 보수 줄과 맡는다 / 돌려보낸다가 섬 ㉢ end: "처음부터 다시"가 머리 줄 오른쪽 끝에 있고 이름 · 머리 아래 줄선 · 판 테두리와 겹치거나 닿지 않음, 글이 버튼 안에 다 듦. ㉢에서 줄선과 닿으면 D2대로 높이만 고쳐 다시 찍는다.
3. 손맛(읽기 편해졌는가 · 다시 듣기를 찾을 수 있는가)은 사용자 — 보고서 4번에 "다음 카운터에서 쪽을 넘겨 보고 어떤지"로 남긴다. 판은 열지 않는다.

## 위험

- **들은 사연의 다시 오기는 원문 전체**(D3): 편 바꾸기로 되돌아온 손님 · 다시 온 이야기 손님은 끝 꼴(마지막 쪽만)이 아니라 한 번에 보인 꼴로 선다 — 같은 사연이 한 번은 마지막 쪽만, 다음에는 전체로 보인다. 6006의 뜻("다시 선 글은 한 번에")을 따른 것이고, 거슬리면 들은 사연도 끝 꼴로 세우는 덧고침(쪽 고름에 칸 하나)이다 — 사용자가 손맛에서 말하면.
- **다시 듣기가 주문서를 숨김**(D2): 흥정한 뒤 다시 들어도 노드의 상태는 남지만, 흥정 대답 줄의 흐름이 숨은 채 흐를 수 있다(보이게 되면 끝 자리). 판정 · 값에는 닿지 않는다.
- **머리 줄의 자리**: 출발값 `PAGE_REPLAY_RECT`는 글꼴 20 머리 한 줄(위 86 · 아래 줄선 약 118)을 어림한 것이라 줄선에 닿을 수 있다 — T606과 눈 판정 ㉢이 잡는다.
- **첫 흐름만 붙듦**(D5): `_flowed_once`를 잊으면 첫머리 판이 선 날 2쪽부터 붙들린 채 풀리지 않아 글이 서지 않는다(판의 `dismissed`는 첫 흐름에만 이어져 있다 — 382행). 테스트 카운터는 첫머리 판이 없어 글 단언으로는 안 보이니 T610 ⑥이 칸을 직접 본다.
