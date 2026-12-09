# U01 — 카운터 사연을 쪽으로 나눠 듣기

> 실행 끝(2026-12-09) — `SOFT_MAX`는 110으로 굳음(결정 6012의 실행), 보고서 `docs/reports/U01-counter-pages.md`

- 계획 번호: U01 (UI 갈래의 첫 계획. 규칙 갈래 R08c와 병렬)
- 버전: v2 (2026-12-09)
- v1 → v2에서 바뀐 것(1회차 검토 design REVISE D1 · tech REVISE T1 — 메인이 D1의 통과 조건을 따르고 T1의 알맹이를 지키게 풂)
  - D1 · T1: "들은 사연"의 키를 `Commission` 객체 → **화면에 서는 사연 글**로, 수명을 오늘 → **이 실행 전체**로(저장 0줄 그대로) — 6006 다시 씀, 수명 표 6013 · 표시를 남기는 때 6014 새로, 작업 1-2 고침 · 1-2b(`game_session.gd`) 새로, 2-1의 표시 줄 고침, T603 다시 씀, T605의 표시 비우기 줄, 목표 2 · 3-2 · 3-3 U01-4 · 위험 R7 · 다른 갈래 표.
  - T1 덧붙임(테스트끼리 표시가 샘): 한 번에 보이는 카운터는 표시를 남기지 않고(6014), T605는 쪽이 서야 하는 칸마다 새 DayState 또는 `heard_dialogues.clear()` 뒤에 짓는다.
  - 권고(design): 6005 맞장구 둘 `"저런, 그다음은?"` · `"말씀하시오."` → `"계속 듣겠소."` · `"어디, 더 들어 봅시다."`.
  - 권고(tech): 6004 키 넘김 조건에 `get_node_or_null(^"PauseMenu") == null`, T605 ⑦에 한 줄.
  - 차단과 별개로 맞춘 것: 6007의 풀이 글(`READING_HINT`)을 새 뜻에, 2-4(찍기 새 장 셋은 표시를 남기지 않음), 3-3 BACKLOG U01-8(장의 다시 청함은 새 문단부터), 3-5 판 U1 물음 ⑤(되풀이 손님이 다 펼쳐지는 느낌), 근거에 수명 · 되풀이 두 줄.
- 개발 단계: 6단계 뒤의 다듬기(CLAUDE.md 9장 — 끝난 단계의 화면을 고친다). 단계를 넘지 않는다.
- 작업 나무: `C:\godot\bravi-u01`, 가지 `U01-counter-pages`(공용 `stage6-content` 68452ab에서 냄)
- 번호 자리: 결정 **6001~**, 테스트 **T601~**(R 갈래 50xx · T516~, 스토리 갈래 25xx와 겹치지 않게)
- 근거
  - 사용자 2026-12-09: "말이 한번에 다 나오니까 가독성이 떨어져. 일정량 나오고 내가 대답을 눌러야만 그 다음 대사가 나오도록" · "범위는 카운터만. 공용 맞장구 돌려쓰기. + 이 세션에서 병렬로 진행".
  - 사용자가 정한 것: 카운터의 사연만(첫머리 글 판 · 폐점 이야기 카드 · 정산 0줄), 넘기는 버튼은 공용 맞장구를 돌려 씀, 갈림길 · 채점 · 평판 0, `Commission`에 새 칸 없음.
  - 위임(메인 제안, 사용자 반대 없음): 쪽 나눔 · 빨리 넘기기 · 이미 들은 손님 · 설정 · 누름 수 상한의 세부는 planner가 정한다. 한 자씩 찍기는 1차에 없음.
  - 지금 코드(이 계획을 쓸 때 읽음)
    - `scripts/commission/counter.gd` `_build`(118~275): 말풍선 `Ui.add_panel(self, Rect2(410, 70, 830, 440), 12)`(돌려받는 것은 VBox, 그 위가 MarginContainer(좌우 22 · 위아래 16), 그 위가 PanelContainer) → 머리 → `"Dialogue"`(add_wrapped 20) → 조건(ACCENT 18) → 빈칸(EXPAND) → `ReputationHint` · `HaggleLine` · 상대 줄 · `PayLine`. 그다음 self에 `Haggle`(220) · `SwitchSide` · `Proceed`(900,590 320x76) · `Decline` · `DeclineNote` · `TaleNote` · `AcceptNote`(259행까지) → `Quit` · `QuitNote`(261~270) → `_add_prologue()`(271). 274~275행: 버튼에 포커스를 두지 않는다(정산에서 넘어온 Space가 대신 고르지 않게).
    - 입력: `_input`이 `Ui.swallow_arrival_press`(열린 뒤 `ARRIVAL_GUARD_MSEC` 400ms, **현재 씬일 때만** — 테스트처럼 다른 노드 아래 붙은 화면에서는 아무것도 안 함, `day_ui.gd` 49~73). `_unhandled_input`(428)은 Esc 멈춤. 흥정(`_on_haggle`)은 카운터를 다시 짓지 않고, 편 바꾸기(`_on_switch_side`)는 `_go()`로 씬을 다시 연다.
    - 첫머리 판 `ProloguePanel`: 전체를 덮는 `MOUSE_FILTER_STOP`, 유일한 버튼 `PrologueGo`가 `grab_focus` — Space는 그 버튼이 먹는다. 멈춤 창도 `_resume_button.grab_focus()`.
    - 사연의 문단 가름은 `"\n"` 한 글자(`StoryText.PARAGRAPH_GAP`, `_paragraph_count = split("\n", false)`), 사연 한도 280자 · 문단 둘(`DIALOGUE_MAX`, T117). 장의 열쇠는 `day.current_dialogue()`가 갈래 문단을 `"\n"`으로 붙인다. 데이터의 첫 문단은 대개 120~170자, 둘째는 60~130자(표본 12).
    - `DayState`의 저장은 `{"version", "day", "money", "owned", …}`를 손으로 적는 사전(635행) — 새 변수는 저장에 들지 않는다. 이야기 손님의 표시: `tale_later.<id>.<날>`(돌려보냈고 다시 옴 = **들은 적 있음**, `TaleLine.back_day > 0`), `tale_missed.<id>`(첫날에 정산 못 함 — 못 만났는지 만나서 졌는지 가를 수 없음). `tale_tag()`는 마감 날(LAST_DAY)이 돌려보냄(PUT_OFF)보다 앞선다.
    - (v2) 하루의 수명: `_begin_day()`(825~851)가 `results` · `declined` · `_side` · `_haggle`를 다시 넣고 `next_day()`(817)가 지난다 — 같은 DayState 객체가 날을 넘는다. `restore()`(641)는 `GameSession._new_day()`로 **새로 지은** DayState에만 불린다(`load_saved_day`, `game_session.gd` 126~131). 세션: `start_day_play()`(117~121, 새로 시작) · `continue_day_play()`(135~142, 이어하기 — `day = loaded`) · `end_day_play()`(166, `day = null` — 처음 화면 · 연습으로 갈 때). 테스트는 `Session.new()`에 `save_path`를 주어 이 셋을 부른다(`save_tests.gd` 302~323).
    - (v2) 되풀이: 15~518일차의 꼬리 판 `tail_1~7` · `tail_b1~7`이 되풀이 의뢰인의 같은 `.tres`를 7일 주기로 돌린다(design D1) — 같은 사연 글이 다른 날 다시 선다. 화면의 글은 `day.current_dialogue()`(268~275): 장이 아니면 `commission.dialogue` 그대로, 장의 열쇠면 갈래 문단을 붙인 글.
    - 설정 `scripts/settings.gd`: `normalize`가 갈래마다 아는 칸을 고르고 모르는 칸을 남김, `_write_controls` · `_write_display`(파일에 있었거나 이 실행에서 바꿨을 때만 적음), `changed(section, key)` 신호, `detach_for_run()`(러너 · 찍기 · 스모크가 부름). 설정 화면 `scripts/ui/settings_screen.gd`: `TABS`(소리 · 조작 · 화면), 탭 버튼 140폭, 판 800폭.
    - 카운터를 **현재 씬으로** 여는 자동 확인은 `tests/day_smoke.gd`뿐(change_scene, `_visible_button(scene, "Proceed")`). 나머지 테스트 · `ui_shots` · `client_shots`는 카운터를 제 노드 아래에 붙인다(현재 씬 아님). `client_shots`는 `detach_for_run`을 부르지 않는다.
    - 찍기: `tests/run_ui_shots.ps1` 88행 `$count = 152`. 설정 화면이 나오는 장은 `settings` · `settings-controls` · `settings-controls-empty` · `settings-display` · `pause-settings` 다섯.

## 목표와 범위

이번 작업으로 확인할 결과:

1. 게임에서 카운터에 손님이 들어오면 사연이 **쪽**으로 나뉘어 첫 쪽만 보이고, 말풍선 안의 대답 버튼(공용 맞장구) · 말풍선 클릭 · Space/Enter로 한 쪽씩 이어 붙는다. 마지막 쪽이 붙는 순간 조건 · 상대 · 보수 · 흥정 줄과 맡는다 / 돌려보낸다 / 흥정 / 편 바꾸기 버튼이 선다. 한 손님의 넘김은 **많아야 3번**, 데이터 평균 2번 이하.
2. "다 듣는다"로 남은 쪽을 한 번에 펼친다. **이 실행에서 끝까지 들은 사연 글**이 다시 서면(편 바꾸기로 돌아온 쪽 · 다른 날 다시 온 되풀이 손님 · 돌려보냈다 다시 온 이야기 손님) 처음부터 다 펼친다 — 글이 다른 사본(S1 등)과 듣다 만 사연은 쪽으로. 게임을 끄면 잊는다(저장 0줄). 설정의 새 탭 "읽기"에서 "한 번에 다 본다"를 고르면 늘 지금처럼 한 판에 보인다.
3. 다 펼친 카운터는 **지금 카운터와 글자 · 자리까지 같다** — 테스트 · 찍기는 지금 꼴로 열리고 기존 UI 찍기 152장 가운데 147장이 바이트째 같다(바뀌는 다섯은 설정 화면의 탭 줄뿐).
4. 판정 · 채점 · 평판 · 흥정 · 저장 형식(`bravi_save.json`) · 사연 데이터는 0줄.

범위 밖: 첫머리 글 판 · 폐점 이야기 카드 · 정산 · 연습 화면의 사연 카드, 한 자씩 찍기, 의뢰마다 맞장구를 덮어쓰는 칸, 앞 쪽 흐리게 하기(모두 BACKLOG — 아래 C3).

## 설계 결정 (임시 — 모두 위임 안. 되돌리기 쉬움을 줄마다 적음)

| 결정 | 내용 | 까닭 | 되돌리기 |
|---|---|---|---|
| 6001 | **쪽 나눔은 순수 함수**: 새 파일 `scripts/commission/dialogue_pages.gd`(`class_name DialoguePages extends RefCounted`, 상태 없음). `static func page_ends(text: String) -> PackedInt32Array` — 쪽마다 끝 자리(글 안의 위치, 그 자리는 안 듦)를 돌려주고 마지막은 늘 `text.length()`. 규칙 ① 문단(`"\n"`으로 가름, 빈 문단은 앞 쪽에 붙음)마다 한 쪽. ② 문단이 `SOFT_MAX := 100`자보다 길면 **문장 경계에서 한 번만** 더 나눈다 — 경계 = `.` `?` `!` `…` 뒤(닫는 따옴표 · 괄호 `" ” ’ 」 』 )`가 이어지면 그 뒤)이고 바로 다음 글자가 빈칸인 자리, 두 조각이 모두 `MIN_PIECE := 25`자 이상인 것 가운데 **문단 가운데에 가장 가까운 것**(같으면 앞). 없으면 나누지 않는다. ③ 쪽이 `MAX_PAGES := 4`를 넘으면 뒤 문단의 ② 나눔부터 거두고, 그래도 넘으면(문단 다섯 이상 — 지금 데이터에 없음) 넷째 쪽 끝을 글 끝으로. `static func revealed(text, ends, count) -> String` — `count < ends.size()`면 `text.substr(0, ends[count - 1]).strip_edges(false, true)`, `count >= ends.size()`면 **`text` 그대로** | 사연은 이미 "문단 둘 · 280자"로 쓰여 문단이 뜻의 마디다(첫 문단 = 사정과 상대의 버릇, 둘째 = 부탁). 첫 문단만 대개 100자를 넘어 둘로 갈린다 → 보통 3쪽 · 넘김 2번. 문장 한가운데를 자르지 않는다. 데이터 0줄 | 쉬움 — 상수 셋. 문턱은 C1에서 데이터로 한 번 맞춘다(6012) |
| 6002 | **쪽은 이어 붙는다**: 한 `"Dialogue"` Label의 글을 `revealed(1)`, `revealed(2)` …로 바꾼다(지난 쪽은 위에 그대로 남는다 — "지난 쪽 다시 보기"가 따로 필요 없다). 마지막 쪽에서 글은 원문 그대로라 **다 펼친 꼴 = 지금 꼴**. 같은 문단 안의 쪽은 줄 가운데에서 이어진다(줄을 새로 열지 않음 — 그래야 끝 꼴이 같다) | 바꿔 끼우는 쪽(앞 쪽이 사라짐)은 버릇 귀띔이 사라지고, 끝에서 전문으로 다시 바뀔 때 글이 뛴다. 이어 붙이면 끝에서 자리가 안 움직인다 | 쉬움 — `_show_page` 한 곳 |
| 6003 | **주문서는 마지막 쪽과 함께 선다**(넘김 수 = 쪽 수 − 1, 한 쪽뿐인 사연은 넘김 0 — 지금 그대로). 쪽을 듣는 동안 숨기는 것 = 말풍선 VBox에서 `Dialogue` **뒤의** 모든 자식 + self에 `Haggle` 앞(지금 220행 앞)부터 `Quit` 앞(261행 앞)까지 붙은 모든 노드. 짓는 동안 자식 수로 두 자리를 적어 두고(`_build` 안의 표시 둘), **그때 보이던 것만** `_held_back`에 담아 숨긴다(펼칠 때 그것만 되살림). 머리 줄 · 평판 · 돌려보낸 한마디 · 의뢰인 · 짝의 그림 · `Quit` · `QuitNote`는 늘 보인다 | 이름을 하나씩 적으면 새 덧글(예: R 갈래가 더할 줄)이 빠진다 — 자리로 묶으면 앞으로 붙는 것도 따라 숨는다. 노드는 지금처럼 다 짓고 숨기기만 하니 `_refresh_haggle` · 흥정 · 짝의 흐름은 0줄 | 쉬움 |
| 6004 | **넘기는 길**: ① 대답 버튼 `PageNext`(말풍선 안 오른쪽 아래, `PAGE_NEXT_RECT := Rect2(960, 438, 258, 52)`, 글자 20, 주 버튼 아님) ② 말풍선(PanelContainer) 왼쪽 클릭(`gui_input`) ③ `ui_accept`(Space · Enter) — 메아리(echo)는 무시. 셋 다 `_on_page_press()`를 거치고, 앞 넘김에서 `PAGE_GUARD_MSEC := 200` 안이면 무시(빠른 두 번 누름 = 한 쪽). 키는 `get_viewport().gui_get_focus_owner() == null`이고 첫머리 판이 없고 `get_node_or_null(^"PauseMenu") == null`일 때만(v2 — 멈춤 메뉴 · 그 안의 설정 화면이 열린 동안 Space가 뒤에서 쪽을 넘기지 않게). "다 듣는다" 버튼 `PageAll`(`PAGE_ALL_RECT := Rect2(790, 444, 150, 44)`, 글자 16)은 남은 쪽을 한 번에(`reveal_all()`). 쪽 표시 `PageMark`(Label, DIM 16, 자리 `PAGE_MARK_POS := Vector2(432, 456)`, 글 `PAGE_MARK := "%d/%d"`). 두 버튼은 `focus_mode = FOCUS_NONE`. 쪽 노드 셋은 `Quit` · `QuitNote` 뒤, `_add_prologue()` **앞**에 붙인다(첫머리 판이 위에 덮이게) | 대답 버튼은 말풍선 안 — 펼친 뒤 그 자리에는 조건 글만 오고 `Proceed`(y 590)와 150px 떨어져 있어, 마지막 대답을 두 번 눌러도 "맡는다"가 눌리지 않는다. 포커스 없음은 274행의 결정(Space가 결정을 대신 고르지 않음)을 지킨다 — Space는 이제 넘김에만 쓰고, 다 펼친 뒤에는 여전히 아무것도 고르지 않는다 | 쉬움 — 자리 상수 |
| 6005 | **맞장구 묶음**(`DialoguePages.REPLIES`, 하오체와 감탄 — 어느 손님에게도 무례하지 않게): `"그래서 어찌 되었소?"`, `"흠, 계속하시오."`, `"듣고 있소."`, `"계속 듣겠소."`, `"어디, 더 들어 봅시다."`, `"음, 그래서?"`, `"허, 그랬소?"`, `"이어서 하시오."`. 고르기 `static func reply_text(seed: int, page: int) -> String` = `REPLIES[(seed + page) % REPLIES.size()]`, 카운터는 `seed = day.day_number + day.index * 3`, `page` = 지금 보이는 쪽 수(1부터). **전역 난수를 쓰지 않는다**(흥정 · 결투의 난수 줄을 밀지 않게, 찍기가 늘 같게). 이웃 쪽의 맞장구는 늘 다르다. 여덟 모두 앞 쪽의 내용(나쁜 소식인지, 부탁인지)을 짐작하지 않는 말이다(v2 — "저런"은 나쁜 소식을, "말씀하시오"는 아직 말을 안 꺼낸 손님을 짐작했다) | 사용자: 공용 맞장구, 영향 0. 의뢰마다 덮는 칸은 BACKLOG | 쉬움 — 글 배열 |
| 6006 | **이미 들은 사연**(처음부터 다 펼침) — v2에서 다시 씀: 키는 **화면에 서는 사연 글**(`day.current_dialogue()` — 장의 열쇠면 갈래 문단이 붙은 글, 카운터의 `_dialogue_text`), `Commission` 객체가 아니다. `DayState`에 공개 메모리 변수 `heard_dialogues: Dictionary = {}`(글 → true, **저장 0줄**)와 `func mark_dialogue_heard(text: String) -> void`(빈 글은 담지 않음) · `func dialogue_heard(text: String) -> bool`. `TaleLine.back_day` · `tale_later` · `tale_missed`는 보지 않는다(v1의 이야기 손님 줄 뺌). 그래서: 같은 글이면 다른 날 · 다른 자리에 다시 와도 다 펼침(꼬리 판의 되풀이 손님 · 편 바꾸기로 돌아온 쪽 · 돌려보냈다 다시 온 이야기 손님 · 만나서 졌다가 다시 온 손님), 글이 한 글자라도 다르면 쪽으로(S1 등 사본 · 갈래 문단이 바뀐 장 · 다시 청함 문단이 붙은 장 · 못 만나 다시 온 손님은 들은 적이 없으니 저절로 쪽으로). 같은 날 흥정은 카운터를 다시 짓지 않으니 해당 없음 | 되풀이 손님은 300일 넘게 같은 글을 7일마다 다시 낸다(D1) — 이미 읽은 글을 다시 나눌 까닭이 없다(사용자 불만은 "새 말을 읽기 어렵다"). 글이 키이면 "같은 객체라서 들은 것으로 침"(T1 — `_fallback_data`의 day_01 · ResourceLoader 캐시)이 일어나지 않는다. 이야기 손님의 돌려보냄 표시는 실행을 넘어 "들었다"를 남기지만, 다른 손님은 다시 켜면 쪽으로 듣는데 그만 다르게 둘 까닭이 없어 뺐다(저장 0줄 우선 — 사용자 지시) | 쉬움 — 변수 하나 · 함수 둘. 이야기 손님 줄은 `dialogue_heard`에 한 줄로 되살릴 수 있다 |
| 6013 | **들음의 수명 = 이 실행**(v2): `DayState.heard_dialogues`는 날을 넘어 살고, 실행 전체의 사전은 세션(`GameSession`, 자동 로드)이 쥐어 새 DayState에 **같은 사전을 넘긴다**(Dictionary는 참조라 카운터가 DayState에 담으면 세션의 사전에 담긴다). 세션에 `var _heard_dialogues: Dictionary = {}`. 표 ↓ | 저장 0줄을 지키며 "하루"가 아니라 "실행"으로 넓히는 가장 짧은 길(D1 통과 조건). 테스트가 지은 DayState는 저마다 빈 사전이라 테스트끼리 새지 않는다(T1 덧붙임) | 쉬움 — 세션 두 줄을 빼면 "DayState 하나의 수명"(처음 화면을 거치면 잊음)으로 줄어든다 |
| 6014 | **표시를 남기는 때**(v2): 쪽으로 듣기 시작한 사연이 **다 펼쳐질 때만** — 마지막 쪽 넘김 · "다 듣는다" · 듣는 중에 설정으로 한 번에 바꿈(6010). 한 번에 보인 카운터(`wants_pages`가 거짓 — FOLLOW로 테스트 · 찍기 · 설정 "한 번에 다 본다" · 쪽 하나뿐인 사연 · 이미 들은 사연)는 표시를 남기지 않는다. 듣다 만 사연(첫 쪽 · 중간 쪽에서 맡는다 · 돌려보냄은 버튼이 숨어 있어 없음, 멈춤 → 처음 화면으로 나감)은 남기지 않는다 | T1의 알맹이 — 듣지 않은 손님이 펼쳐져 나오는 일이 없게, 테스트의 FOLLOW 카운터가 같은 DayState의 다음 PAGED 카운터를 펼쳐 버리지 않게. 설정 "한 번에 다 본다"에서 본 글은 쪽으로 바꾼 뒤 한 번 더 쪽으로 듣는다 — 드문 길이라 받아들임 | 쉬움 — 카운터의 `mark` 한 줄을 `_build` 끝으로 옮기면 "보인 것도 들은 것"이 된다(그때는 T605의 비우기가 꼭 필요) |
| 6007 | **설정**: `settings.gd`에 갈래 `"reading"` · 칸 `"dialogue_all_at_once"`(처음 값 **false = 쪽으로 듣는다**). `var dialogue_all_at_once := false`, `var _write_reading := false`(파일에 `reading`이 있었거나 이 실행에서 바꿨을 때만 적음 — `_write_display`와 같은 꼴), `static func clean_reading(raw: Variant) -> Dictionary`(모르는 칸은 남김, bool이 아니면 false), `normalize`에 `out["reading"] = clean_reading(raw.get("reading"))`, `func set_dialogue_all_at_once(on: bool) -> bool`(같으면 false, 바뀌면 `_dirty` · `_write_reading` · `changed.emit(&"reading", &"dialogue_all_at_once")`), `save`에 `_write_reading`이면 적고 아니면 `erase`. 설정 화면에 **넷째 탭** `[&"reading", "읽기", &"_build_reading"]`(버튼 이름 `TabReading`): 라벨 `"손님의 사연"`(24, 폭 160) + 한 묶음의 눌림 버튼 둘 `ReadingPaged` `"쪽으로 나눠 듣는다"` · `ReadingAllAtOnce` `"한 번에 다 본다"`(글자 20, 최소 200x42) + 풀이 `ReadingHint`(DIM 16, 폭 `CONTENT_WIDTH`) `READING_HINT := "쪽으로 들을 때: 대답 버튼 · 말풍선 · Space로 넘긴다 · '다 듣는다'는 남은 말을 한 번에 · 끝까지 들은 사연은 다시 와도 다 펼친다(게임을 끄면 잊는다)"`(v2 — 6006 · 6013의 뜻에 맞춤). 누르면 `set_dialogue_all_at_once` → `save()`(화면 탭과 같은 꼴, 처음 값은 신호 없이 넣고 신호는 그 뒤에 잇는다) | 사용자가 정한 "사연을 한 번에 보기 켜고 끄기". 새 탭은 뒤에 한 자 찍기 · 글 크기 같은 읽기 설정이 붙을 자리다(화면 탭에 넣으면 바뀌는 찍기가 하나로 줄지만 "화면"의 뜻이 흐려진다) | 쉬움 — 탭 한 줄을 빼면 화면 탭에 행 하나로 옮길 수 있다(그러면 바뀌는 찍기 다섯 → 하나) |
| 6008 | **모드의 결정** `static func wants_pages(mode: int, current_scene: bool, all_at_once: bool, heard: bool, pages: int) -> bool`(DialoguePages): `pages <= 1` 또는 `heard`면 false → `mode == ALL_AT_ONCE`면 false, `PAGED`면 true → `FOLLOW`(처음 값)면 `current_scene and not all_at_once`. 모드는 `DialoguePages.Mode { FOLLOW, ALL_AT_ONCE, PAGED }`, 카운터의 `var page_mode := DialoguePages.Mode.FOLLOW`(`_ready` 전에 넣은 값이 이긴다 — 테스트 · 찍기). `all_at_once`는 `/root/Settings`의 `dialogue_all_at_once`이고, 자동 로드가 없거나 그 칸이 없으면(대역) **true**. `detach_for_run()`은 `dialogue_all_at_once = true`로 놓는다(신호 없이). | 현재 씬이 아닌 카운터(테스트 · `ui_shots` · `client_shots`)는 `Ui.is_current_scene`의 관례 그대로 지금 꼴 → 테스트 11개 파일 · 찍기 코드 0줄. 현재 씬으로 여는 `day_smoke`는 `detach_for_run`이 덮는다. 게임 창(`play.ps1`, playtester의 `bravi_playtest_settings.json`)은 처음 값 = 쪽으로 | 쉬움 — `detach_for_run` 한 줄을 빼면 스모크가 쪽을 만난다 |
| 6009 | **누름 보호**: 다 펼치는 순간(마지막 넘김 · "다 듣는다" · 설정으로 펼침)과, 쪽을 듣는 중에 첫머리 판이 닫힌 순간에 `_hold_presses()` = `_opened_msec = Time.get_ticks_msec()` — 기존 `Ui.swallow_arrival_press`가 그 뒤 400ms 누름을 삼킨다(새 장치 없음, 현재 씬일 때만 일함). 한 번에 모드의 첫머리 판 닫힘은 지금 그대로(보호 안 걺) | 마지막 대답을 연달아 누른 손이 막 선 "맡는다 / 돌려보낸다"에 닿지 않게. 같은 보호를 이미 화면 사이에서 쓰고 있다(계획 018) | 쉬움 |
| 6010 | **판 중에 설정을 바꾸면**: 쪽을 듣기 시작할 때 `/root/Settings`에 `changed` 신호가 있으면 잇고, `(&"reading", …)`에서 `dialogue_all_at_once`가 참이면 `reveal_all()`. 거짓으로 바꾼 것은 다음 손님부터 | Esc 멈춤 → 설정 → 읽기에서 바꾸고 돌아왔는데 그대로면 고장처럼 보인다 | 쉬움 |
| 6011 | **찍기**: 기존 152장은 그대로(6008), 다섯 장(`settings` · `settings-controls` · `settings-controls-empty` · `settings-display` · `pause-settings`)은 탭 줄에 "읽기" 한 칸이 늘어 바뀐다. 새 장 넷: `counter-pages-first`(쪽 셋인 의뢰의 1/3) · `counter-pages-mid`(같은 의뢰 2/3) · `counter-pages-longest`(가장 긴 사연의 마지막 앞 쪽 — 글이 대답 버튼에 닿지 않는가) · `settings-reading`(읽기 탭, 러너 값이라 "한 번에 다 본다"가 눌림). 합 156장 | 새 꼴을 눈으로 보는 판, 넘침이 가장 쉬운 꼴 | 쉬움 |
| 6012 | **누름 수의 상한과 문턱 맞추기**: 한 손님 넘김 ≤ 3(`MAX_PAGES` 4)은 함수가 지키고 T601이 모든 사연에서 본다. 데이터 전체의 **평균 넘김을 1.0~2.0**에 둔다(`PRESS_MEAN_MIN` · `PRESS_MEAN_MAX`, T601). C1에서 처음 값 `SOFT_MAX` 100으로 재어 2.0을 넘으면 10씩 올리고(130까지), 1.0 밑이면 10씩 내린다(80까지). 범위 안에 못 들면 멈추고 보고(사용자 결정 거리로 올림) | 메인의 어림 "보통 1~2번, 많아도 3번". 내가 재지 못했다(셸 없음) — 표본 12의 첫 문단 길이로 3쪽 · 2번을 어림했다 | 쉬움 — 상수 하나 |

**들음의 수명 표(6013)** — 같은 글이 다시 섰을 때 다 펼치는가:

| 때 | `heard_dialogues` | 지키는 자리 |
|---|---|---|
| 같은 날 다음 손님 · 편 바꾸기 · 흥정 | 남음 | DayState 객체 그대로 |
| `next_day()`(`_begin_day()`) | **남음** — `_begin_day()`에서 비우지 않는다 | `_begin_day()` 0줄, 변수 곁 주석 "날을 넘어 산다 — 결정 6013" |
| `restore()` | 건드리지 않는다(새로 지은 DayState에만 불리니 그 자체로는 빈 사전 — 실행의 값은 세션이 넘긴다) | `restore()` 0줄 |
| 처음 화면 "이어하기"(`continue_day_play`) | **남음** — `loaded.heard_dialogues = _heard_dialogues` | `game_session.gd` 한 줄 |
| 처음 화면 "새로 시작"(`start_day_play`) | **비움** — `_heard_dialogues = {}` 뒤 `day.heard_dialogues = _heard_dialogues` | `game_session.gd` 두 줄 |
| 처음 화면 · 연습으로 나감(`end_day_play`) | 세션의 사전은 남음(다음 이어하기가 받음) | `end_day_play()` 0줄 |
| 게임을 끄고 다시 켬 | 사라짐(저장 0줄) — 다시 쪽으로 듣는 것은 받아들임(D1) | — |
| 테스트 · 찍기가 지은 DayState | 저마다 빈 사전(세션이 넘기지 않음) | — |

## 작업 목록

커밋 셋. 구현은 Sonnet 하위 에이전트, 메인이 diff를 본다. 모든 커밋에서 0줄: `data/` 전부, `scripts/duel/` · `scripts/ai/` · 조건 스크립트(`scripts/commission/*_condition.gd`), `scripts/commission/commission.gd`, `scripts/economy/settlement.gd` · `closing.gd`, `scripts/story/prologue_panel.gd`, `scripts/day_ui.gd`, `tests/verify.ps1`, `tests/practice_screen_tests.gd` · `score_script_tests.gd` · `day_smoke.gd`, 저장 형식.

### C1 — 틀: 순수 함수 · 들은 사연 · 설정 칸 (화면 0줄)

| # | 대상 | 할 일 | 완료 확인 |
|---|---|---|---|
| 1-1 | 새 `scripts/commission/dialogue_pages.gd` | 6001 · 6005 · 6008의 `DialoguePages`: 상수 `SOFT_MAX` · `MIN_PIECE` · `MAX_PAGES` · `PAGE_GUARD_MSEC := 200` · `REPLIES`(8) · `enum Mode { FOLLOW, ALL_AT_ONCE, PAGED }`, 함수 `page_ends` · `revealed` · `reply_text` · `wants_pages` · `static func too_soon(last_msec: int, now_msec: int) -> bool`(`now - last < PAGE_GUARD_MSEC`). 새 이름은 Grep으로 겹침 확인 | T601 · T602 |
| 1-2 | `scripts/economy/day_state.gd` | 6006 · 6013(v2): 공개 변수 `heard_dialogues: Dictionary = {}`(맨 위 변수 묶음의 `_story_retry_day` 다음, 주석 한 줄 "저장하지 않고 날을 넘어 산다 — U01 결정 6006 · 6013"), `mark_dialogue_heard(text: String)`(빈 글이면 아무것도 안 함) · `dialogue_heard(text: String) -> bool`. **`_begin_day()` · `restore()` · `saved_state()` · `tale_tag()`는 0줄** | T603 |
| 1-2b | `scripts/game_session.gd` | 6013(v2): `var _heard_dialogues: Dictionary = {}`, `start_day_play()`에서 `day = _new_day()` 다음에 `_heard_dialogues = {}` · `day.heard_dialogues = _heard_dialogues`, `continue_day_play()`에서 `day = loaded` 앞에 `loaded.heard_dialogues = _heard_dialogues`. `load_saved_day()`(처음 화면의 정보 줄) · `end_day_play()` 0줄 | T603 ⑥ |
| 1-3 | `scripts/settings.gd` | 6007의 모델 부분 · 6008의 `detach_for_run` 한 줄 | T604 |
| 1-4 | 새 `tests/counter_pages_tests.gd` · `tests/run_tests.gd`(`TEST_FILES`의 `display_tests.gd` 다음 줄) · `tests/impact.psd1`(`TestChunks` **B**의 끝 — R08c가 D 줄에 더할 것이라 줄을 가름) | T601~T604(아래 "테스트") | `check.ps1` 요약에 T601~T604 OK |
| 1-5 | 문턱 맞추기 | 6012의 절차. T601이 내는 `pagestat,<1쪽>,<2쪽>,<3쪽>,<4쪽>,<평균 넘김>` 줄을 보고 `SOFT_MAX`를 정한다 | 보고에 `pagestat` 줄과 고른 값 |

### C2 — 화면: 카운터 쪽 넘김 · 설정의 읽기 탭 · 찍기

| # | 대상 | 할 일 | 완료 확인 |
|---|---|---|---|
| 2-1 | `scripts/commission/counter.gd` | 6002~6004 · 6008~6010. 새 변수 `page_mode` · `shown_pages := 0`(공개 — 테스트가 읽음) · `_dialogue: Label` · `_dialogue_text: String` · `_page_ends` · `_held_back: Array[CanvasItem]` · `_page_next` · `_page_all` · `_page_mark` · `_last_page_msec := -100000` · `_prologue: Node`. 새 함수(공개): `is_paging() -> bool` · `page_count() -> int` · `next_page()`(보호 없음 — 테스트가 부름) · `reveal_all()`. 안쪽: `_start_pages()` · `_show_page()` · `_on_page_press()` · `_on_bubble_input(event)` · `_on_settings_changed(section, key)` · `_hold_presses()`. `_build`: Dialogue 뒤 VBox 자식 수 · `Haggle` 앞 / `Quit` 앞 self 자식 수를 적고, `_add_prologue()` 앞에서 `wants_pages(..., heard = day.dialogue_heard(_dialogue_text), ...)`로 정해 참이면 `_start_pages()`, 거짓이면 아무 표시도 남기지 않는다(v2 — 6014). `_add_prologue`는 만든 판을 `_prologue`에 쥔다. `_on_prologue_dismissed`에 "쪽을 듣는 중이면 `_hold_presses()`". `_unhandled_input`에 6004 ③(Esc 처리 앞, 처리하면 `set_input_as_handled`). `reveal_all()`: 글을 원문으로, `_held_back`을 되살림, 쪽 노드 셋을 `remove_child` 뒤 `queue_free`(같은 프레임의 `find_child`가 못 찾게), `day.mark_dialogue_heard(_dialogue_text)`(쪽을 듣는 중일 때만 불리므로 6014가 저절로 지켜진다 — 쪽이 없는 카운터에서 `reveal_all()`은 아무것도 안 함), `_hold_presses()`. `_unhandled_input`의 키 넘김은 6004의 조건(포커스 없음 · 첫머리 판 없음 · `PauseMenu` 없음). 274~275행 주석은 "Space는 사연 넘김에만 쓴다(결정 6004)"를 더해 한 줄로 고친다. `_accept` · `_decline` · `_on_haggle` · `_on_switch_side` 0줄 | T605 · T606 |
| 2-2 | `scripts/ui/settings_screen.gd` | 6007의 탭: `TABS` 넷째 줄, `_build_reading(body)`, 상수 `READING_LABEL` · `READING_PAGED` · `READING_ALL` · `READING_HINT`. 고른 탭을 비울 때 쥔 버튼이 남지 않게(`_select_tab`의 비움과 같은 꼴 — 지역 변수로 짓고 쥐지 않으면 0줄) | T607 |
| 2-3 | `tests/counter_pages_tests.gd` | T605~T607 | `check.ps1` OK |
| 2-4 | `tests/ui_shots.gd` · `tests/run_ui_shots.ps1` | 6011의 새 장 넷(`_plan` 표의 카운터 무리 끝에 셋, 설정 무리 끝에 하나 — `--only` 이음이 없으면 `PREREQ` 0줄). 도우미 `_screen_paged(day)` = `_screen`과 같되 `add_child` 앞에 `page_mode = DialoguePages.Mode.PAGED`. 의뢰는 C2를 짓는 때 고른 파일 경로를 상수로 박는다: `PAGES_PATH`(정렬한 `data/commissions` 트리에서 쪽이 셋인 첫 의뢰), `LONGEST_PATH`(가장 긴 사연). `mid`는 `next_page()` 한 번, `longest`는 `page_count() - 1`쪽까지(셋 모두 끝까지 넘기지 않아 들음 표시를 남기지 않는다 — 6014, 찍기 차례가 다른 장을 바꾸지 않음). `run_ui_shots.ps1` `$count` 152 → 156, 머리 주석에 U01 한 줄. `run_ui_shots.ps1`이 카운터 장마다 세는 줄(`counterfit` 등)이 있으면 수를 맞춘다 | `check.ps1`의 UI 줄: 147장 바탕과 같음 · 바뀐 5 · 새 4 |
| 2-5 | 설정 탭 수를 단언하는 테스트 | `TABS` · `TabRow` · `TabDisplay`를 Grep — 탭이 셋이라고 박은 단언이 있으면 `TABS.size()`로 고친다(없으면 0줄) | 같은 확인 |

### C3 — 문서

| # | 대상 | 할 일 |
|---|---|---|
| 3-1 | `docs/DECISIONS.md` | 6001~6014 한 줄씩(날짜 2026-12-09) |
| 3-2 | `docs/rules/day-and-reputation.md` | "하루 루프" 1번(개점 — 사연 청취)에 한 문장: 사연은 쪽으로 나눠 듣고(대답 · 말풍선 · Space, "다 듣는다"), 주문서는 마지막 쪽과 함께 선다, 이 실행에서 끝까지 들은 사연 글이 다시 서면(되풀이 손님 · 돌려보냈다 다시 온 손님) 다 펼침 — 글이 다르면 쪽으로, 게임을 끄면 잊음, 설정 "읽기"에서 한 번에. "지금 만든 범위" 줄에 한 구절 |
| 3-3 | `docs/BACKLOG.md` | U01-1 의뢰마다 맞장구를 덮는 칸(`Commission`에 새 칸 — 사용자가 1차에서 뺌) · U01-2 한 자씩 찍기 · U01-3 앞 쪽을 흐리게 / 새 쪽 표시(판에서 "새 문장을 못 찾겠다"가 나오면) · U01-4 "들었다"를 실행을 넘어 남기기(다시 켜도 되풀이 손님을 다 펼침 — 저장이 필요, 사용자 지시 "저장 0줄 우선"으로 1차에 없음) · U01-8 앞 문단이 같고 문단만 붙은 글(장의 다시 청함)에서 들은 문단을 건너뛰고 새 문단부터 쪽으로 · U01-5 도움말 화면에 넘기기 한 줄 · U01-6 첫머리 판 · 폐점 이야기 카드 · 정산에도 쪽(사용자가 범위 밖으로 둠) · U01-7 판 U1의 물음(아래) |
| 3-4 | `docs/reports/U01-counter-pages.md` · `docs/PROGRESS.md` 끝 · `docs/HANDOFF.md`(이 갈래 문단 — 앞 문단은 `HANDOFF_HISTORY.md` 머리로) · CLAUDE.md 9장(갈래 한 구절, 메인 판단) | 보고서에 `pagestat` 줄 · 고른 `SOFT_MAX` · 바뀐 찍기 다섯의 diffbox(탭 줄 안인가) |
| 3-5 | 판 U1의 물음(BACKLOG U01-7) | ① 쪽 길이(SOFT_MAX)가 알맞은가 ② 맞장구 여덟의 말투 ③ 이어 붙는 쪽에서 새 문장을 찾기 쉬운가 ④ "다 듣는다"를 얼마나 누르게 되는가 ⑤ (v2) 되풀이 손님이 다 펼쳐져 나오는 것이 "건너뛰었다"처럼 어색하지 않은가 |

## 테스트 (새 파일 `tests/counter_pages_tests.gd`)

| ID | 무엇 | 단언 |
|---|---|---|
| T601 | 쪽 나눔(순수 · 데이터) | 만든 글: 빈 글 · 짧은 한 문단 → 1쪽, 짧은 두 문단 → 2쪽, 140자 한 문단(경계 여럿) → 2쪽이고 끊는 자리가 문장 부호(닫는 따옴표 포함) 뒤 · 빈칸 앞 · 가운데에 가장 가까움, 두 조각 ≥ `MIN_PIECE`, 경계 없는 긴 문단 → 1쪽, 끝에 `"\n"`이 붙은 글 · 빈 문단 · 다섯 문단 → `MAX_PAGES` 안 · 마지막 끝 = 길이. 모든 글에서 끝 자리가 늘어나기만 함, 쪽마다 `revealed`가 비지 않음, `revealed(n) == text`. 데이터: `data/commissions` 트리 · `data/trials` · 이야기(`data/tales`의 의뢰) · 장의 열쇠에 갈래 · 다시 청함 문단을 붙인 글(`story_screen_tests.gd` 637행 고리의 꼴) 모두 1~4쪽, `pagestat,` 줄을 내고 평균 넘김이 `PRESS_MEAN_MIN` 1.0 ~ `PRESS_MEAN_MAX` 2.0 |
| T602 | 모드 · 맞장구 · 보호(순수) | `wants_pages` 표(쪽 1 · 들음 · ALL_AT_ONCE · PAGED · FOLLOW × 현재 씬 × 설정, 12줄 안팎), `reply_text`가 늘 `REPLIES` 안 · 이웃 쪽이 다름 · 같은 입력에 같은 값, `REPLIES` 6~10개 · 서로 다름, `too_soon` 경계(199 참 · 200 거짓) |
| T603 | 들은 사연(v2 — 글 키 · 실행 수명, 6006 · 6013) | ① 새 DayState: `heard_dialogues`가 빈 사전, 지금 글 거짓 → `mark_dialogue_heard(글)` 뒤 참, 다른 글 거짓, `mark("")` 뒤 사전이 그대로 빔. ② 짝 하루(`ui_shots.gd`의 `_pair_counter_day` 꼴): 한쪽 글 `mark` → `switch_side()` 뒤 그쪽 글 거짓 → 다시 바꾸면 참. ③ **다른 날 같은 글**: `mark(current_dialogue())` → 폐점까지 몰아(`next_day()`를 부르는 기존 테스트의 꼴 — Grep) `next_day()` 뒤 같은 글 참, 그날 손님의 글이 그것과 다르면 그 글은 거짓. 데이터: `data/days`의 꼬리 판에서 같은 `.tres`가 두 날에 서는 의뢰 하나를 골라 두 날의 `current_dialogue()`가 같은 글임을 단언(키가 날마다 같다는 것). ④ **사본은 거짓**: 같은 의뢰인의 바탕 `.tres`와 S1 사본(096 · 096b가 만든 것 — 경로는 C1을 짓는 때 Grep으로 골라 상수로)에서 바탕 글을 `mark`해도 S1 글은 거짓. ⑤ **`restore()`**: `mark`한 하루의 `saved_state()`를 새 DayState에 `restore()` → 그 하루의 `heard_dialogues`는 빈 사전(실행의 값은 세션이 넘김 — ⑥), 저장 사전에 새 키가 없음(`heard` 들어간 키 0). ⑥ **세션**(`Session.new()`, `save_path`는 이 테스트만의 user:// 파일 — `save_tests.gd` 314~323의 꼴, 끝에 지움): `start_day_play()` → `day.dialogue_heard(글)` 거짓 → `mark` → `end_day_play()` → `continue_day_play()` 뒤 새 `day` 객체에서 참(이어하기는 남음) → `start_day_play()`(새로 시작) 뒤 거짓. 듣다 만 사연이 거짓인 것은 카운터의 일이라 T605 ③에서 본다 |
| T604 | 설정 모델 | `clean_reading`: 없음 → false(고침 아님), 문자열 · 수 → false, 모르는 칸 남음. 파일에 `reading`이 없으면 `save` 뒤에도 없음(음량만 바꾼 때), `set_dialogue_all_at_once(true)` → `changed` 한 번 · 같은 값 다시 → false · 신호 없음, 적은 파일을 다시 읽으면 값이 같음. `detach_for_run()` 뒤 참. 러너의 자동 로드가 참(러너가 `detach_for_run`을 불렀다) |
| T605 | 카운터 흐름 | 카운터를 root 아래에 붙여(다른 카운터 테스트의 꼴) 메모리 의뢰(쪽 셋이 되게 만든 사연)로. **표시 비우기(v2 — T1 덧붙임)**: 쪽이 서야 하는 칸(② · ⑤ · ⑦ · ⑧ · ⑨, ③의 다시 짓기는 빼고)은 저마다 새 DayState로 짓거나 `day.heard_dialogues.clear()` 뒤에 짓는다 — 도우미 `_fresh_paged(day)` 하나로. ① `page_mode` FOLLOW · ALL_AT_ONCE로 지은 둘의 모든 자손 (이름 · 보임 · 글)이 같고 `Page*`가 없고, 지은 뒤 `day.heard_dialogues`가 빈 채(6014 — 한 번에 보인 것은 표시를 남기지 않음) ② PAGED: `Dialogue.text == revealed(1)`, `Proceed` · `Decline` · `PayLine` · 조건 글(색 ACCENT인 Label)이 `is_visible_in_tree()` 거짓, `Quit` · `Client` 보임, `PageMark` "1/3", `PageNext.text`가 `REPLIES` 안, 두 버튼 `FOCUS_NONE` ③ `next_page()` → "2/3", 글 `revealed(2)`, 맞장구가 바뀜, `day.dialogue_heard(글)` **거짓**(듣다 만 사연 — 6014). 이 카운터를 떼고 같은 하루로 PAGED를 다시 지으면 "1/3"부터(그 뒤 다시 2/3까지 넘겨 ④로 이어 감) ④ `next_page()` → 글이 원문 그대로, `Page*` 없음, ①의 자손 목록과 같음(쪽 노드 빼고), `day.dialogue_heard()` 참, `shown_pages == 3` ⑤ 표시를 비운 하루의 새 카운터를 `reveal_all()`로 1쪽에서 바로 펼침 → ④와 같음, 들음 참 ⑥ 같은 하루로 PAGED 카운터를 다시 지으면 다 펼친 채(들음), 같은 글을 가진 **다른 `Commission` 객체**(메모리로 복제)의 하루를 그 사전을 넘겨 지어도 다 펼친 채, 글을 한 글자 바꾼 의뢰는 쪽으로(글 키 — 6006) ⑦ 말풍선 입력 처리기에 왼쪽 누름 · `ui_accept` 키 누름(메아리 아님)을 넣으면 한 쪽씩, 메아리 · 보호 시간 안의 두 번째는 무시(시각은 `_last_page_msec`를 앞으로 돌려 넣음), 카운터 아래에 이름 `PauseMenu`인 빈 Control을 붙인 동안 `ui_accept`는 무시(떼면 다시 넘김 — 6004 v2) ⑧ 짝 하루: `SwitchSide`가 쪽 중엔 숨음, 펼친 뒤 보임 ⑨ 자동 로드 Settings가 있으면: 칸을 거짓으로 직접 넣고 PAGED 카운터 → `set_dialogue_all_at_once(true)` → 펼쳐짐(끝에 참으로 남김), 없으면 이 칸은 건너뛰고 이유를 적음 |
| T606 | 자리 · 넘침 | 한 프레임 뒤(다른 화면 테스트의 꼴): 데이터에서 가장 긴 사연을 `page_count() - 1`쪽까지 보인 카운터에서 `Dialogue`의 전역 사각형 아래 끝 + 8 ≤ `PageNext` 위 끝, `PageNext` · `PageAll` · `PageMark`가 말풍선 안쪽(바깥 사각형에서 여백 22 · 16을 뺀 것) 안이고 서로 겹치지 않음, `PageNext`가 `Proceed` 사각형과 겹치지 않음. 맞장구 여덟 · "다 듣는다"가 버튼 폭 − 24 안(글꼴 재기), 새 글들이 글꼴에 있는 글자만(T75가 쓰는 검사 도우미 — Grep). `ui_shots`의 `PAGES_PATH`가 정말 3쪽, `LONGEST_PATH`가 정말 가장 김 |
| T607 | 설정 화면의 읽기 탭 | 탭 줄 버튼 수 = `TABS.size()` = 4, 넷째가 "읽기". `TabReading`을 누르면 `ReadingPaged` · `ReadingAllAtOnce` · `ReadingHint`가 서고 지금 값의 버튼만 눌림, 다른 쪽을 누르면 값이 바뀌고(쓰기 꺼진 실행이라 파일은 안 적힘) 눌림이 옮겨감, 탭을 바꿨다 돌아와도 같음. 판(800x480) 안에 듦 |

## 확인

```
powershell -ExecutionPolicy Bypass -File C:\godot\bravi-u01\tests\check.ps1 -Turn u01 -Budget 450
```

- C1 기대: 테스트 네 조각 OK(새 T601~T604 포함), 스모크 · 걷기 골든 · 찍기 · UI 152가 바탕과 같음(화면 0줄). `PARTIAL`이면 같은 명령을 다시.
- C2 기대: 테스트 OK(T605~T607), 스모크 바탕과 같음(6008 — `detach_for_run`), UI 156: 147 같음 · 5 바뀜(설정 탭 줄 — diffbox가 탭 줄 사각형 안) · 4 새 장. 새 장과 바뀐 다섯은 메인이 새 하위 에이전트(sonnet)에게 경로를 주고 "쪽 버튼 · 쪽 표시가 말풍선 안 · 글과 안 겹침 · 탭 넷이 판 안"의 판정 줄만 받는다.
- 계획 번호가 바뀌는 커밋(C3) 앞에 `-Full`.

### playtester에게 맡길 확인 (게임 창에서만 보이는 것)

- P1 쪽이 셋인 손님: 대답 버튼 · 말풍선 클릭 · Space · Enter가 저마다 한 쪽씩, Space를 누르고 있어도 한 쪽, 빠른 두 번 클릭은 한 쪽.
- P2 마지막 대답 직후 같은 자리를 연달아 눌러도 맡는다 / 돌려보낸다가 눌리지 않음, 0.4초 뒤에는 눌림. "다 듣는다"도 같다.
- P3 정산에서 Space로 넘어온 카운터의 첫 쪽이 건너뛰어지지 않음.
- P4 이야기 첫날: 첫머리 판을 Space · 클릭으로 닫아도 카운터의 첫 쪽이 그대로.
- P5 짝 손님: 쪽 중엔 편 바꾸기 버튼이 없고, 다 들은 뒤 바꾸면 상대편은 쪽으로, 다시 돌아오면 다 펼침.
- P6 Esc → 설정 → 읽기 → "한 번에 다 본다" → 돌아가면 펼쳐져 있음, 다음 손님부터 한 번에. 다시 "쪽으로"로 바꾸고 다음 손님이 쪽으로.
- P7 가장 긴 사연(보고서에 경로)의 마지막 앞 쪽에서 글이 대답 버튼에 닿지 않음, 1600x900 창에서도.

## 위험

| ID | 위험 | 대응 |
|---|---|---|
| R1 | 문턱을 셸 없이 어림했다 — 평균 넘김이 범위 밖일 수 있음 | 6012의 절차(C1에서 데이터로 맞춤), 못 맞추면 멈추고 보고 |
| R2 | 이어 붙인 쪽이 줄 가운데에서 시작해 새 문장을 눈이 못 찾음 | 판 U1 ③. 나오면 BACKLOG U01-3(앞 쪽 흐리게는 Label 둘이나 RichTextLabel이 필요해 끝 꼴이 바뀜 — 그때 다시 잼) |
| R3 | 접두 글의 줄바꿈이 전문과 마지막 줄에서 다르다(뒤 문장이 같은 줄에 붙음) — 펼칠 때 마지막 줄이 한 번 다시 흐름 | 위의 줄은 같다(탐욕 줄바꿈). playtester P1에서 거슬리면 BACKLOG |
| R4 | `detach_for_run`의 뜻이 "처음 값으로"에서 "실행의 값으로"까지 넓어짐 | 주석에 결정 6008, T604가 지킴. 스모크가 쪽을 보게 하려면 이 한 줄만 빼고 스모크에 넘김을 더한다 |
| R5 | 말풍선 클릭이 안쪽 컨테이너에서 멈춰 PanelContainer에 안 닿을 수 있음 | 대답 버튼 · Space가 따로 있음. P1이 보고, 안 닿으면 MarginContainer · VBox의 `mouse_filter`를 PASS로(카운터 안에서만) |
| R6 | R08c와 같은 파일의 끝줄이 겹침 | 아래 "다른 갈래에 알릴 파일" |
| R7 | (v2) 글 키라서 사연 글을 고치면(스토리 갈래가 사본 · 갈래 문단을 바꿈) 같은 실행 안에서도 "새 글"이 되어 쪽으로 듣는다 · 장의 다시 청함은 들은 첫 문단부터 다시 쪽으로 | 뜻대로다(글이 다르면 새로 듣는다 — 6006). 다시 청함이 거슬리면 BACKLOG U01-8. 사전은 실행 동안 글 수백 개까지 — 무시할 크기 |

## 사용자 결정 필요

- 없음(모두 위임 안 — "메인이 대신 고름"). 손맛(쪽 길이 · 맞장구 말투 · 새 문장 찾기)은 판 U1의 물음으로 BACKLOG U01-7에 남겨 사용자가 게임에서 본다.
- 범위가 바뀌는 경우만 사용자에게: 1-5의 문턱이 80~130 안에서 평균 넘김 1.0~2.0을 못 맞추면(사연이 생각보다 길거나 짧음) "쪽을 더 잘게(넘김 3번 넘게 허용)인가 / 더 굵게인가"를 묻는다.

## 다른 갈래에 알릴 파일

| 파일 | U01이 고치는 자리 | 겹칠 수 있는 갈래 |
|---|---|---|
| `tests/run_tests.gd` | `TEST_FILES`의 `display_tests.gd` 다음 한 줄 | R08c(끝에 `timed_tests.gd`를 더함 — 자리가 달라 저절로 합쳐질 것) |
| `tests/impact.psd1` | `TestChunks` B 줄 끝 | R08c(D 줄) |
| `tests/run_ui_shots.ps1` | `$count` 152 → 156 · 머리 주석 한 줄 | R08c가 찍기를 더하면 같은 줄 — 합칠 때 두 수를 더한다 |
| `tests/ui_shots.gd` | `_plan` 표의 카운터 무리 끝 · 설정 무리 끝, 새 함수 넷 · 도우미 하나 · 상수 둘 | R08c가 장을 더하면 표의 다른 줄 |
| `scripts/economy/day_state.gd` | 변수 하나(맨 위 묶음 끝) · 함수 둘(끝 쪽) | 스토리 갈래(096d2 앞에서 멈춤) |
| `scripts/game_session.gd` | (v2) 변수 하나 · `start_day_play` 두 줄 · `continue_day_play` 한 줄 | 저장을 고치는 갈래(없음 — 알려만 둠) |
| `scripts/commission/counter.gd` | `_build` 안의 표시 둘 · 끝의 결정, 새 함수들, `_unhandled_input` · `_add_prologue` · `_on_prologue_dismissed` | 스토리 갈래(머리 줄 꼬리표를 고칠 때) |
| `scripts/settings.gd` · `scripts/ui/settings_screen.gd` | 새 갈래 `reading` · 넷째 탭 | 사운드 갈래(bravi-sound — 소리 탭을 고치면 `TABS` 줄) |
| `docs/DECISIONS.md` · `PROGRESS.md` · `HANDOFF.md` · `BACKLOG.md` · `docs/rules/day-and-reputation.md` | 끝에 더함 | 모든 갈래 — 합칠 때 차례만 맞춤 |
