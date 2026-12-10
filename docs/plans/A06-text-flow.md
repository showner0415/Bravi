# 계획 A06: 글의 흘림 — 인물의 말이 한 자씩 흐름 · 클릭 한 번에 끝까지 · 다시 보는 글은 즉시 · 속도 설정 · 새 글자의 사건

- 계획 번호: A06 (사운드 갈래 A)
- 버전: v2 (2026-12-09) — v1 검토: design APPROVE, tech REVISE(T1). 아래 "검토 대응 기록".
- 개발 단계: 5단계(사운드)의 화면 몫. 소리는 내지 않는다(웅얼거림은 A04). 소리 파일 0개인 지금 가지에서 끝까지 선다.
- 자리: 작업 트리 `C:\godot\bravi-sound`, 가지 `sound-A06`, 바탕 `e43a662`(A03 끝, `check.ps1 -Full` OK — 믿는 바탕). `C:\godot\bravi`는 건드리지 않는다.
- 결정 번호: 6070~6099(설계 6070~6084, 실행 줄 6085부터).

## 근거

- `docs/style/SOUND_BIBLE.md` 8.4절(218~230행)이 화면이 지킬 기준의 원본: 흘리는 글은 8.3 "나는 자리"의 인물 말뿐, 기본 40자/초 어림(띄어쓰기도 한 자), 쉼 쉼표 0.08 · 문장 끝 0.2 · 줄임표 0.3 · 문단 0.35초, 280자 사연이 쉼을 넣어 10초 안(넘으면 쉼부터 줄임), 클릭 한 번 = 끝까지, 흐름은 입력을 막지 않음, 다시 보는 글은 즉시(그날 안은 필수), 속도 설정을 둔다면 "즉시" 포함, 결투에는 없음, 소리와 따로, 데이터 · 난수 · 골든에 닿지 않음. 8.3절(204~216행)은 A04가 이 계획의 사건에서 읽을 것(소리 나는 글자의 종류, 쉼 뒤 첫 글자, 문장 끝 앞 마지막 음절의 억양, 건너뛰면 곧 그침, "즉시"이면 글이 뜨는 순간 음절 서넛). 13절 A06 줄(735행) · A04 줄(733행).
- 결정 6010(웅얼거림 — 결투에는 없음) · 6016(흐름과 웅얼거림의 규칙, 값은 어림이라 A06 · A04가 손맛으로 고침). A03의 6062(화면 코드는 자동 로드 이름을 맨 이름으로 부르지 않는다 — `--script` 걷기에 자동 로드가 없다).
- 말이 나는 자리(바이블 8.3 "나는 자리" + 10.1의 카운터 · 정산 순간)를 지금 코드에서 찾은 것(바탕 `e43a662`):
  - 카운터의 사연: `scripts/commission/counter.gd` `_build` 204행 `Ui.add_wrapped(bubble, dialogue_text, 20)`, 이름 `Dialogue`. 이야기 손님 · 짝 손님(말하는 쪽 — 편을 바꾸면 `_go()`로 씬을 다시 연다, 421~425행) · 장의 손님(`day.current_dialogue()`가 문단을 끼움, 202행)이 모두 이 한 칸이다.
  - 흥정 대답 줄: 같은 파일 `_refresh_haggle` 381~392행의 `_haggle_line`(`HaggleLine`) — 흥정 전에는 **성향 한 줄**(흘리지 않음), 흥정 뒤에는 손님의 대답(`haggle_agree_line` / `haggle_refuse_line`, 비면 `HAGGLE_AGREED` · `HAGGLE_REFUSED`). 대답으로 바뀌는 순간은 `_on_haggle` 410~417행.
  - 돌려보냈을 때의 말: `scripts/day_ui.gd` `add_declined_line` 333~342행 — 글은 `"돌려보낸 손님 — %s: %s"`(앞머리는 서술, 뒤가 손님의 말). 부르는 곳은 `counter.gd` 139행(다음 손님의 카운터 머리)과 `scripts/economy/closing.gd` 124행(마지막 손님을 돌려보내고 폐점).
  - 정산의 반응: `scripts/economy/settlement.gd` `_build` 116~118행 `Reaction`(의뢰인의 한마디 또는 공통 문구 넷). 정산의 `Proceed`는 `grab_focus()`(176행)를 가진다.
  - 흘리지 않는 글(바이블 8.4-1): 카운터 머리 줄 · 평판 · 조건(`describe`) · 소문(`ReputationHint`) · 상대 · 보수 · 꼬리표 · 알림 줄, 첫머리 글 판(`ProloguePanel` — 서술), 정산의 장부 · 평판 줄, 폐점의 장부 · 이야기 카드(`_build_story_card` 231~251행 — 앞 장의 끝 · 형편 · 소식 · 사건 글 · 진행, 모두 서술 · 소문), 연습 화면(`commission_select.gd` 700행의 `RichTextLabel` 사연 — 목록을 넘기며 고르는 화면이라 서술로 다룬다), 결투 전부, 도움말 · 설정 · 결과 판.
- 표시는 모두 `Label`(`Ui.add_wrapped` = `Label` + `AUTOWRAP_WORD_SMART`)이고 BBCode가 없다. 테스트는 글을 `.text`로 읽는다(`Ui.all_text` 362~368행) — `visible_characters`는 `.text`를 바꾸지 않으니 글을 읽는 기존 단언에 닿지 않는다.
- 헤드리스 UI 기록(`tests/ui_shots.gd` 243~276행)은 크기 · 글 · 사각형 · 헤진 판만 찍는다. A03 보고서 3번: 헤드리스 기록은 탭 안의 칸을 잡지 않아 설정 탭을 바꿔도 152장이 같았다.
- 러너 · 찍기 · 스모크는 시작에 `Settings.detach_for_run()`(`scripts/settings.gd` 388~396행, 결정 523 · 531)을 부른다 — `run_tests.gd` 137행, `ui_shots.gd` 90행, `day_smoke.gd` 30행 외 찍기 다섯.
- 확인 키: `ui_accept`(Enter · Space)는 `Controls.RESERVED`에 "화면 넘기기"로 이미 잡혀 있고(`scripts/controls.gd` 11행) 조작 탭이 바꾸지 않는다.
- 설정 화면: `scripts/ui/settings_screen.gd` 10행 `TABS`(소리 · 조작 · 화면), 화면 탭 `_build_display` 368~428행(화면 줄 · 창 크기 줄 · 지금 · 안내 · 알림, 라벨 폭 160, 패널 `PANEL_RECT` 800x480).

## 목표와 범위

이 계획이 끝나면 다음이 확인된다.

1. 카운터의 사연 · 흥정 대답 · 돌려보낸 손님의 말 · 정산의 반응이 한 자씩 흐른다(기본 40자/초, 문장부호의 쉼). 다른 글은 모두 한 번에 나온다.
2. 흐르는 중 좌클릭 · Enter/Space · Esc 한 번이면 그 화면의 흐름이 모두 끝까지 보인다. 흐름은 어떤 입력도 삼키지 않는다 — 버튼을 누르면 흐름이 끝나고 버튼의 일이 그대로 일어난다.
3. 같은 하루에 같은 인물의 같은 글을 다시 보면(짝 손님의 편을 바꿔 돌아옴, 하루를 그만두지 않은 채 같은 카운터가 다시 열림) 흐르지 않는다.
4. 설정의 화면 탭에 "글 흐름" 칸(느리게 · 보통 · 빠르게 · 즉시)이 있고 `user://bravi_settings.json`에 남는다. 옛 파일은 "보통"으로 읽힌다.
5. 흐름 노드가 새 글자마다 사건(신호)을 낸다 — A04가 받아 음절을 걸 자리. 이 계획에서는 아무도 받지 않는다.
6. 판정 · 채점 · 일정 · 난수는 한 줄도 바뀌지 않는다: `scripts/duel/` · `scripts/ai/` · `scripts/commission/commission.gd` · `*_condition.gd` · `scripts/economy/day_state.gd` · `data/` diff 0, storygold 42 · 100 · 500 · 이벤트 골든 · 통계 층이 글자까지 같다.
7. 데이터의 모든 사연이 기본 속도에서 쉼을 넣어 10초 안에 흐른다(T6076).

범위 밖: 웅얼거림 · 음절 · 목소리 데이터와 인물 칸(A04), 소리 파일(A02), 결투 화면의 글, 연습 화면의 사연, 장의 서술 글 · 첫머리 글 판에 흐름을 넣는 일, 공용에 합치기(A03과 함께 — A03 Q1 답 (나): A06은 A03 위에 서서 따로 합칠 수 없다).

## 설계 결정

바이블이 "A06이 정한다"로 넘긴 것(지시의 1~6)은 6070~6075, 그 밖은 6076~6084. 값은 모두 `TextFlow`의 상수 한 곳이라 되돌리기 쉽다(따로 적은 것 말고). 사용자는 보고서 4번에서 어느 것이든 뒤집을 수 있다.

6070. **속도 설정을 둔다 — 화면 탭의 "글 흐름" 한 줄, 칸 넷.** `느리게`(30자/초) · `보통`(40, 처음 값) · `빠르게`(80) · `즉시`(흐름 없음). 까닭: 되풀이하는 플레이어(하루 셋 x 수백 날)에게 "즉시"를 주는 것이 원칙 1을 지키는 가장 싼 길이고, 바이블 8.4-6이 둔다면 즉시를 넣으라 했다. 슬라이더가 아니라 버튼 넷인 것은 화면 탭의 다른 줄(화면 · 창 크기)과 같은 꼴이고 값이 넷뿐이라서다. 새 탭이 아니라 화면 탭인 것은 탭 줄을 바꾸면 설정 장 다섯(`settings` · `pause-settings` · `settings-controls` · `settings-controls-empty` · `settings-display`)이 모두 바뀌어서다 — 화면 탭에 두면 `settings-display` 한 장. 쉼도 속도에 비례한다(쉼 x 40 / 자수 — 빠르게는 쉼이 반). 
    - 저장: 새 갈래 `"text": {"speed": "normal"}`(값 `slow` · `normal` · `fast` · `instant`). `normalize`가 없거나 모르는 값을 `normal`로 둔다(고친 알림은 없다 — 잃을 것이 속도 하나라서). 쓰기는 `display` · `controls`의 꼴: 읽은 파일에 `text`가 있었거나 이 실행에서 바꿨을 때만 적는다(`_write_text`). `version`은 올리지 않는다(결정 6047과 같은 까닭 — 없는 칸은 처음 값). 옛 파일은 손대지 않고 "보통"으로 돈다.
    - `Settings`의 새 칸: `var text_speed: StringName = &"normal"`, `set_text_speed(v)`(모르는 값은 아무것도 안 함, `_dirty`, `changed.emit(&"text", &"speed")`), `static chars_per_sec(speed) -> float`(즉시는 0.0).
6071. **다시 보는 글의 기억 — 그날 안, 같은 인물의 같은 글, 저장 파일에 닿지 않는다.** 열쇠 = (범위, 말하는 이, 글 전문). 범위는 화면이 주는 글 `"%d:%d" % [day.get_instance_id(), day.day_number]` — 같은 `DayState`의 같은 날. 기억은 `TextFlow`의 정적 사전 하나이고, 다른 범위의 열쇠가 오면 통째로 비운다(그날 것만 남으니 크기가 늘지 않는다). 흐름이 끝까지 보인 때(저절로든 클릭이든) 적는다.
    - 날을 넘겨서는 기억하지 않는다 — 다시 서는 이야기 손님 · 되풀이 판의 같은 사연은 다른 날이면 다시 흐른다. 까닭: 다른 날 다시 온 손님은 새 방문이고(A04에서는 그 손님의 목소리가 다시 난다), 흐름은 클릭 하나로 0이 되며, 날을 넘긴 기억은 저장 파일에 칸을 더해야 해 옛 저장 호환 · 골든 걷기에 닿는다. 하루를 그만두고 이어 하면(`DayState`가 새로 지어진다) 그날의 글도 다시 흐른다 — 새로 앉은 자리라 괜찮다.
    - 말하는 이를 열쇠에 넣는 것은 공통 문구(정산의 반응 넷, 흥정 대답의 기본 둘)가 여러 손님의 입에서 나오기 때문이다 — 다른 손님이 같은 공통 문구를 말하면 흐른다.
    - 되돌리기: 범위를 `day_number`만으로 바꾸면 이어 하기에도 기억하고, 범위를 빈 글로 두면 프로세스 내내 기억한다(한 줄).
6072. **흐름의 꼴 — 공용 노드 `TextFlow`(`scripts/ui/text_flow.gd`, `class_name TextFlow extends Node`) 하나를 `Label`의 자식으로 붙인다.**
    - 붙이는 길은 정적 함수 하나: `TextFlow.attach(label: Label, speaker: StringName, scope: String, start_index := 0, after: TextFlow = null, held := false) -> TextFlow`. 노드는 늘 붙는다(즉시 · 다시 보는 글이어도 — 6073의 사건을 A04가 받을 수 있게). 흐를 때만 `label.visible_characters_behavior = TextServer.VC_CHARS_AFTER_SHAPING`, `visible_characters = start_index`로 두고, 끝나면 `visible_characters = -1`. 즉시 · 다시 보는 글은 `Label`을 한 칸도 건드리지 않는다.
    - `VC_CHARS_AFTER_SHAPING`: 글 전체로 줄을 나눈 뒤 글자만 숨긴다 — 흐르는 중에 낱말이 줄을 건너뛰지 않고 `Label`의 크기 · 줄 수가 처음부터 다 보인 글과 같다(VBox 안의 아래 줄이 움직이지 않는다, 헤드리스 기록의 사각형도 같다).
    - 글자 세기: `Label.visible_characters`는 글(`text`)의 글자 자리이고 띄어쓰기 · 줄바꿈도 한 자다(`get_total_character_count() == text.length()` — T6071이 `"\n\n"`이 든 글로 단언한다. 다르면 구현자가 자리 옮김 함수를 두고 실행 줄에 적는다). BBCode는 지금 흘리는 글에 없다 — `RichTextLabel`을 받지 않는다(받게 되면 `get_parsed_text()`로 세야 한다는 주석 한 줄).
    - 시간표는 순수 함수 `static plan(text: String, cps: float, start_index := 0) -> Dictionary`가 미리 짓는다: `delays`(글자 i를 보인 뒤 i+1을 보일 때까지의 초), `voiced`(6073), `resumed`, `cadence`, `total`(초). 장면 없이 시험할 수 있다(T6070 · T6076).
    - 쉼(바이블 8.4-2): 글자 하나는 `1 / cps`. **문장부호 덩이**(소리 나지 않고 띄어쓰기도 아닌 글자가 잇달아 선 것 — `요?!"` 의 `?!"`)의 마지막 글자 뒤에 덩이 안에서 가장 큰 쉼을 한 번: 쉼표류(`,` `、` `—` `:` `;`) 0.08, 문장 끝(`.` `?` `!`) 0.2, 줄임표(`…` 또는 `..` 이상) 0.3. 줄바꿈: 빈 줄(`\n\n`)이면 문단 0.35, 홀 줄바꿈은 0.2. 띄어쓰기는 쉬지 않는다. 뒤에 소리 나는 글자가 없으면(글 끝) 쉬지 않는다. 쉼에는 속도 비례(6070)와 전체 배율 `PAUSE_SCALE`(처음 1.0 — T6076이 10초를 넘기면 이 값을 내린다, 바이블 8.4-2 "넘으면 쉼부터 줄인다")을 곱한다. 바이블에 없는 `—` `:` `;`를 쉼표류에 넣은 것은 임시(대사에 줄표가 잦다).
    - 시계: `_process(delta)`, 한 프레임의 delta는 0.05초까지만 센다(씬을 막 지은 첫 프레임의 긴 delta로 글이 한꺼번에 튀지 않게). 한 프레임에 여러 글자가 오면 차례대로 다 보이고 사건도 글자마다 낸다. `process_mode`는 물려받는다 — 카운터 · 정산 · 폐점은 트리를 멈추지 않으니 늘 흐른다. 멈춤 · 설정 · 도움말은 Esc · 클릭으로 열리니 그 입력이 흐름을 먼저 끝낸다(6074) — "멈춤에서 돌아옴"은 늘 다 보인 글이다. 창이 포커스를 잃어도 흐름은 이어 간다(몇 초짜리 글이라 놓칠 것이 없고, 따로 멈추면 돌아와서 다시 기다리게 된다). 처음 글자는 붙은 첫 `_process`에서 보인다(앞 쉼 0 — 상수 `LEAD_IN` 0.0).
    - 차례(`after`): 한 화면에 흐르는 글이 둘이면 뒤의 것은 앞의 것이 끝난 뒤에 흐른다 — 입은 하나다(바이블 8.3 "같은 음절을 피함"). 지금은 카운터의 돌려보낸 손님의 말 → 사연 하나뿐.
        - **기다리는 규칙(v2, T1)**: 뒤 흐름은 `after`가 null이 아니고 `is_instance_valid(after)`이며 `after.is_inside_tree()`이고 `after.is_flowing()`이 참일 때만 기다린다. 기다리는 동안에는 `after`의 신호(`flow_finished` 등)를 잇지 않고 자기 `_process`에서 매 프레임 그 상태를 본다. 그 밖 — 앞 흐름이 다시 보는 글(6073 — 신호를 하나도 내지 않는다) · 즉시 · 이미 끝남 · 트리에서 빠짐 · 풀려남 — 이면 기다리지 않고 바로 흐른다(첫 `_process`에서 첫 글자). 까닭: 짝 손님의 편을 바꾸면 `last_declined`가 남은 채(`day_state.gd`에서 비우는 곳은 `accept`뿐) 카운터가 다시 지어져 `DeclinedLine`이 다시 보는 글이 된다 — 신호를 기다리면 사연이 0자로 멈춘다.
        - `is_flowing()`은 `attach`가 흐를 노드로 정한 때(붙들기 아님)부터 참이고 끝나면(저절로 · 클릭 · 트리를 떠남) 거짓이다 — 첫 `_process`가 아니라 `attach`에서 켠다(같은 `_build`에서 붙은 두 노드의 `_process` 차례에 기대지 않게). 기다리는 노드는 기다리는 동안에도 `is_flowing()` 참이다(클릭이 끝내야 하므로 — 6074). `flow_started`는 실제로 첫 글자를 보이기 시작할 때 내고, 도착 누름 시각 `_started_msec`는 `attach`(붙든 흐름은 `resume`) 때 잡는다 — 기다리는 노드도 앞 화면의 두 번째 클릭을 거르게.
    - 붙들기(`held`): 첫머리 글 판(`ProloguePanel`)이 열린 카운터에서는 사연이 판 뒤에서 흐르지 않고 판이 닫힌 때(`dismissed`) `resume()`으로 흐르기 시작한다. 붙든 동안은 입력을 보지 않는다(판을 닫는 클릭이 사연을 끝내 버리지 않게).
    - 파일 자리: `scripts/ui/`(화면 도우미의 자리 — `help_book.gd` · `quit_confirm.gd`와 같다). 자동 로드 이름을 맨 이름으로 부르지 않는다(6062) — 속도는 `get_node_or_null(^"/root/Settings")`의 `text_speed`를 읽고, 없으면(`--script` 걷기 · 맨 장면 테스트) 보통.
6073. **새 글자의 사건 — 신호 넷, A06은 내기만 한다.**
    - `signal flow_started(speaker: StringName, text: String)` — 흐르기 시작할 때(붙들기가 풀린 때) 한 번.
    - `signal char_shown(speaker: StringName, index: int, ch: String, voiced: bool, resumed: bool, cadence: StringName)` — 글자가 새로 보일 때마다(띄어쓰기 · 문장부호 · 줄바꿈 포함, `start_index` 앞은 내지 않음). `voiced`는 바이블 8.3 "소리 나는 글자"(한글 음절 가~힣, 낱자모 U+3131~U+318E, 영문 · 숫자). `resumed`는 글의 첫 소리 나는 글자와 쉼 뒤 첫 소리 나는 글자에서 참(8.3 "쉼 뒤 … 음절이 난다"). `cadence`는 문장 끝 덩이 바로 앞의 마지막 소리 나는 글자에서 `&"rise"`(덩이에 `?`), `&"lift"`(`!`, `?` 없음), `&"fall"`(`.` · 줄임표), 그 밖은 `&""`(8.3 "억양").
    - `signal flow_finished(speaker: StringName, skipped: bool)` — 저절로 끝나면 `skipped` 거짓, 클릭 · 키 · 노드가 흐르는 중에 트리를 떠남(버튼으로 씬이 바뀜)이면 참(8.3 "건너뛰기 · 넘김" — A04가 30 ms에 닫는다).
    - `signal shown_at_once(speaker: StringName, text: String)` — 속도가 "즉시"이고 처음 보는 글일 때 한 번(8.3 "즉시이면 음절 서넛"). 다시 보는 글은 어떤 신호도 내지 않는다(8.3 "다시 보는 글 — 웅얼거림도 없다").
    - 말하는 이는 `StringName(client_name)`(카운터의 말하는 쪽, 정산 `result["client_name"]`, 돌려보낸 손님 `last_declined["client_name"]`). 바이블 8.2 "이름에서 고른 기본 목소리"가 이름을 열쇠로 삼으니 A04가 그대로 받는다. 인물 id 칸이 의뢰에 생기면 A04가 이 인자를 바꾼다.
    - A04가 받는 길: 노드는 그룹 `&"text_flow"`에 들고, 신호는 `_ready`(붙은 뒤 첫 프레임 — `call_deferred`) 뒤에 처음 난다. A04는 `get_tree().node_added`에서 `TextFlow`를 보고 잇는다 — 화면 코드를 다시 고치지 않아도 된다. 이 계획은 아무 신호도 잇지 않는다(T6073이 잇는 곳 0을 단언하지는 않는다 — 소스 검사 T6075가 `SoundKeys` · `Sound`를 `text_flow.gd`에서 0으로 본다).
6074. **끝까지 보이기 · 입력을 막지 않음.**
    - `TextFlow._input`이 흐르는 중(붙들기 아님)에 왼쪽 마우스 누름 · `ui_accept` 누름 · `ui_cancel` 누름(되풀이 키 아님)을 보면 끝까지 보인다. **`set_input_as_handled`를 부르지 않는다** — 같은 클릭이 버튼에 닿아 그 일(맡는다 · 돌려보낸다 · 흥정 · 편 바꿈 · 다음)이 곧 일어나고, Esc는 멈춤을 연다(바이블 8.4-4). 한 화면의 흐름 노드가 모두 같은 입력을 받으니 클릭 하나에 그 화면의 흐름이 다 끝난다(차례로 기다리던 것도 — `after`를 기다리던 노드도 끝까지 보인다).
    - 도착 누름: `_input`은 자식이 부모보다 먼저 받으므로 화면의 `swallow_arrival_press`보다 앞선다. 그래서 흐름 노드가 스스로 `Ui.is_arrival_press(event, _started_msec, now)`로 거른다(`attach` 또는 `resume` 때부터 `Ui.ARRIVAL_GUARD_MSEC` 400 ms — 6072 "기다리는 규칙") — 앞 화면의 두 번째 클릭이 새 사연을 끝내지 않게. 테스트는 `_started_msec`를 뒤로 돌려 넣는다.
    - 결정 버튼은 흐르는 중에도 보이고 눌린다(지금 그대로 — 카운터는 버튼을 미리 지어 둔다, 286행 주석). 버튼을 누르면 흐름이 끝나고 버튼의 일이 일어난다(따로 기다리지 않는다). 정산의 `Proceed`는 포커스를 가져 Enter/Space가 흐름을 끝내며 곧 다음으로 넘어간다 — 반응은 한두 줄이고 되풀이하는 플레이어를 붙잡지 않는 쪽(8.4-4).
    - 키 바꾸기 탭에는 새 동작이 없다: 끝까지 보이기는 좌클릭(고정)과 `ui_accept` · `ui_cancel`(둘 다 `Controls.RESERVED`의 고정 키)이다. 조작 탭의 안내 글도 그대로.
    - "다음 클릭이 넘긴다"(8.4-3): 다 보인 뒤의 클릭은 흐름이 보지 않는다 — 카운터 · 정산 · 폐점에는 글을 넘기는 클릭이 없고 버튼이 넘긴다.
6075. **흘리지 않는 글은 "붙이는 곳의 목록"으로 지킨다.** 흐름은 `TextFlow.attach`를 부른 `Label`에만 있고, 부르는 곳은 넷뿐이다: `counter.gd`(`Dialogue` · 카운터 `DeclinedLine` · 흥정 뒤 `HaggleLine`), `settlement.gd`(`Reaction`), `closing.gd`(폐점 `DeclinedLine`). `Ui.add_wrapped` · `add_label`에 흐름 인자를 더하지 않는다 — 기본이 "한 번에"이고 새 화면은 흘리려면 일부러 붙여야 한다. T6075가 두 겹으로 지킨다: (가) 소스 검사 — `res://scripts/` 아래 `.gd` 가운데 `TextFlow`를 쓰는 파일이 `text_flow.gd` · `counter.gd` · `settlement.gd` · `closing.gd`뿐이고 `scripts/duel/`에는 0, (나) 화면 검사 — 카운터 · 정산 · 폐점을 열어 그룹 `text_flow`의 노드가 붙은 `Label`의 이름이 위 목록 안.
    - 돌려보낸 손님의 말은 앞머리 `"돌려보낸 손님 — 이름: "`를 바로 보이고(`start_index` = 글 길이 − 말 길이) 말만 흐른다.
    - 흥정 대답은 `_on_haggle`에서 `_refresh_haggle()`이 글을 바꾼 뒤에 붙인다. 흥정 전의 성향 한 줄은 붙이지 않는다. `_build`가 흥정을 이미 마친 상태로 카운터를 다시 지을 때(지금은 그런 길이 없다 — 흥정하면 편을 못 바꾼다)는 붙이지 않는다.
6076. **테스트 · 찍기 · 스모크는 즉시.** `detach_for_run()`이 `text_speed = &"instant"`로 둔다(쓰기는 꺼져 있어 파일에 남지 않고 `_dirty`도 켜지 않는다). 까닭: 창으로 찍는 PNG(`-Shots`)와 실제 입력을 보내는 스모크가 벽시계의 흐름에 흔들리지 않게. 즉시이면 `Label`을 건드리지 않으니(6072) 헤드리스 기록 · 찍기 PNG · 스모크가 바탕과 같다. 흐름을 시험하는 테스트(T6070~T6075)는 자수를 인자로 넘기거나 자동 로드의 값을 잠깐 바꾸고 `detach_for_run()`으로 되돌린다. "처음 값으로 되돌림"이던 `detach_for_run`의 뜻에 "흐름 없음"이 더해진다 — 함수 머리 주석 한 줄.
6077. **기억 · 흐름은 데이터 · 판정에 닿지 않는다.** `TextFlow`는 난수를 쓰지 않고 `DayState` · `Commission` · 저장을 읽거나 쓰지 않는다(범위 글은 화면이 짓는다). `day_state.gd`도 고치지 않는다.

## 작업 목록

코드는 메인이 Sonnet 구현자에게 커밋 단위로 맡긴다(구현자 지시문 꼴 — Edit로만, 새 이름은 Grep, 범위 밖은 보고만). 커밋마다 "확인"의 한 줄을 그 트리에서 돌린다. 6의 diff 0 파일은 어느 커밋에서도 고치지 않는다.

### 작업 0 — 바탕

- `C:\godot\bravi-sound`에서 `git switch -c sound-A06 e43a662`(이미 있으면 그 가지). 믿는 바탕은 `e43a662`의 `-Full` 기록(캐시) — V0을 따로 돌리지 않는다. 빠른 층 수는 A03 보고서의 340(A 76 · B 86 · C 85 · D 93)을 V0으로 쓴다.
- 새 이름 Grep: `TextFlow` · `text_flow` · `text_speed` · `TextSpeed_` · `T607`이 `scripts/` · `tests/` · `scenes/`에 0인지(바탕에서 0 확인함 — `T60[5-9]x`는 쓰이지 않았다).

### C1 — 흐름 노드 · 설정 칸 (화면에는 아직 붙이지 않는다)

| 대상 | 할 일 |
|---|---|
| `scripts/ui/text_flow.gd`(새, `class_name TextFlow`) | 6071 · 6072 · 6073 · 6074. 상수 `CPS_BY_SPEED`(`slow` 30 · `normal` 40 · `fast` 80 · `instant` 0) · `BASE_CPS` 40 · 쉼 다섯(`PAUSE_COMMA` 0.08 · `PAUSE_SENTENCE` 0.2 · `PAUSE_ELLIPSIS` 0.3 · `PAUSE_LINE` 0.2 · `PAUSE_PARAGRAPH` 0.35) · `PAUSE_SCALE` 1.0 · `MAX_STEP` 0.05 · `LEAD_IN` 0.0 · `GROUP` `&"text_flow"`. 공개: `static attach(…)`, `static plan(…)`, `static is_voiced(ch)`, `static forget()`(테스트가 기억을 비움), `static seen_count()`, `resume()`, `finish(skipped := true)`, `is_flowing()`, 신호 넷, 읽기 칸 `speaker` · `cps`. 정적 기억 `_seen` · `_seen_scope` |
| `scripts/settings.gd` | 6070 · 6076: `text_speed` · `_write_text`, `normalize`의 `text` 갈래, `_load` · `save`의 `text`, `set_text_speed`, `static chars_per_sec`, `detach_for_run`에 `text_speed = &"instant"` 한 줄 + 머리 주석 |
| `tests/text_flow_tests.gd`(새) · `tests/run_tests.gd` · `tests/impact.psd1` | T6070~T6074(아래 "테스트"), `TEST_FILES`와 `TestChunks` D에 `text_flow_tests` |

완료 확인: check.ps1 OK. 빠른 층 = 340 + 5. UI 152장 SAME(화면이 바뀌지 않았다), 스모크 · storygold SAME.

### C2 — 설정 화면의 "글 흐름" 줄

| 대상 | 할 일 |
|---|---|
| `scripts/ui/settings_screen.gd` | `_build_display`의 창 크기 줄들 뒤 · `DisplayNow` 앞에 한 줄: 라벨 "글 흐름"(24, 폭 160) + 토글 버튼 넷(`ButtonGroup`, 이름 `TextSpeed_slow` · `_normal` · `_fast` · `_instant`, 글 `느리게` · `보통` · `빠르게` · `즉시`, 18, 폭 120 · 높이 42, 버튼 메타는 `ui_page`가 아니라 기본 `ui_button`). 처음 눌림은 신호 없이 넣고 신호는 뒤에 잇는다(결정 500의 꼴). 누르면 `_settings.set_text_speed(…)` → `_settings.save()`. `_on_settings_changed`가 `&"text"`에도 눌림을 다시 쓴다. 안내 글(`DISPLAY_HINT`)은 늘리지 않는다 — 두 줄을 넘으면 판이 넘칠 수 있고 버튼 글로 충분하다 |
| `tests/text_flow_tests.gd` | T6077 |

완료 확인(차례대로):
1. check.ps1 OK. UI는 `settings-display` 한 장만 다를 수 있다(헤드리스 기록이 탭 안을 잡지 않으면 152장 SAME — A03 보고서 3번). 다른 장이 다르면 실패.
2. PNG: `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn sound-A06 -Ui settings-display -Shots <스크래치패드>\A06-C2`. 메인은 PNG를 Read하지 않는다.
3. 새 sonnet 하위 에이전트에게 PNG의 절대 경로를 주고 "화면 · 창 크기 · 글 흐름 줄과 지금 · 안내 글이 패널(800x480) 안에 들고 서로 겹치거나 잘리지 않는가, 글 흐름 버튼 넷 가운데 하나만 눌려 보이고 그것이 '즉시'인가"(찍기는 `detach_for_run` 뒤라 즉시 — 6076)를 한 줄로 받는다. 넘치면 버튼 폭을 110으로, 그래도 넘치면 창 크기 줄과 같은 들여쓰기의 둘째 줄로 고쳐 1부터.

### C3 — 화면에 걸기

| 대상 | 할 일 |
|---|---|
| `scripts/commission/counter.gd` | `_build`: 범위 글 `_flow_scope()`(`"%d:%d" % [day.get_instance_id(), day.day_number]`). `declined_line`(139행)이 있으면 `TextFlow.attach(declined_line, 말하는 이, 범위, 앞머리 길이)`, `Dialogue`(204행)에 `attach(dialogue, StringName(commission.client_name), 범위, 0, 앞 흐름, held)` — `held`는 `day.story_on()`이고 `day.prologue_text() != ""`일 때(첫머리 판이 설 때). `_add_prologue`가 판의 `dismissed`에 그 흐름의 `resume`을 잇는다(판이 서지 않으면 붙들지 않는다). `_on_haggle`: `_refresh_haggle()` 뒤 `_haggle_line`이 있고 상태가 `AGREED` · `REFUSED`이면 `attach(_haggle_line, …)` |
| `scripts/economy/settlement.gd` | `_build` 117행 뒤 `TextFlow.attach(reaction, StringName(result["client_name"]), 범위)` |
| `scripts/economy/closing.gd` | 124행: `add_declined_line`의 돌려준 `Label`이 있으면 `attach(…, 앞머리 길이)` |
| `tests/text_flow_tests.gd` | T6075 · T6076 |

말하는 이 · 앞머리 길이는 `day.last_declined`의 `client_name` · `line`에서(`label.text.length() - line.length()`). 붙이는 줄마다 주석은 결정 번호 한 줄(`# 6075: 인물의 말만 흐른다`)만.

완료 확인: check.ps1 OK. UI 장 SAME(찍기는 즉시 — 6076), 스모크 · 카운터 걸음 · storygold 42 · 100 SAME. "확인" 절의 diff 0 줄이 빈 출력.

### C4 — 문서

- `docs/style/SOUND_BIBLE.md`(절 번호 그대로): 8.4절 — 2의 값에 "속도 네 칸(느리게 30 · 보통 40 · 빠르게 80 · 즉시), 쉼은 속도에 비례, 문장부호 덩이의 가장 큰 쉼 한 번, 줄표 · 쌍점은 쉼표류(임시)"와 T6076이 찍은 최장 사연의 초, 3에 "좌클릭 · Enter/Space · Esc", 5의 마지막 문장을 "날을 넘겨서는 기억하지 않는다 — 같은 하루 · 같은 인물의 같은 글만(6071)", 6을 "화면 탭의 글 흐름 줄(6070)", 첫 줄의 "A06이 만든다" 뒤에 "→ `scripts/ui/text_flow.gd`". 8.3절 "흘림 속도가 즉시이면" 문장 끝에 "(사건 `shown_at_once`)". 13절 A06 줄 끝에 "→ 계획 A06에서 섬(결정 6070~)", A04 줄의 "A06의 글자 사건"에 "(`TextFlow`의 신호 넷 · 그룹 `text_flow` — 6073)".
- `docs/rules/day-and-reputation.md`: 설정을 적은 줄(음량 칸 넷)에 "화면 탭의 글 흐름(느리게 · 보통 · 빠르게 · 즉시)", 카운터 절에 "손님의 말(사연 · 흥정 대답 · 돌려보낸 말 · 정산의 반응)은 한 자씩 흐르고 클릭 한 번에 다 보인다 — 바이블 8.4".
- `docs/rules/workflow.md`의 소리 줄 옆에 "글의 흐름 — T6070~T6077(`tests/text_flow_tests.gd`), 테스트 · 찍기는 즉시(6076), 보기 좋은가는 사용자".
- `docs/DECISIONS.md`에 "## 계획 A06" 절과 6070~6077 · 실행 줄, `docs/PROGRESS.md` 끝, `docs/reports/A06-text-flow.md`. HANDOFF · CLAUDE.md는 메인이 문서 커밋에서(이 계획은 고치지 않는다).

## 테스트 (`tests/text_flow_tests.gd`)

흐름을 걷는 테스트는 `TextFlow`를 맨 `Label`(테스트가 지은 `Control` 아래)에 붙이고 `_process(1.0 / 60.0)`를 손으로 부른다. 붙인 흐름 노드(화면 테스트 T6075 (나)에서는 그룹 `text_flow`의 노드 모두)에 `set_process(false)`를 걸어 엔진의 프레임이 끼어들지 않게 하고 손으로만 부른다 — 구현 지시에 이 한 줄을 넣는다. 자수는 인자로 정하거나 자동 로드의 `text_speed`를 잠깐 바꾸고 끝에 `detach_for_run()`. 테스트마다 앞에 `TextFlow.forget()`.

| ID | 무엇 |
|---|---|
| T6070 | 시간표 `plan`: ① `is_voiced` — `가` `힣` `ㅋ` `ㅎ` `A` `z` `7` 참, `" "` `.` `,` `?` `!` `…` `~` `—` `·` `"` `(` `\n` 거짓. ② 쉼 — `"가, 나"`(쉼표 뒤 0.08 + 1/40), `"가. 나"` 0.2, `"가… 나"` · `"가... 나"` 0.3, `"가?!\" 나"`는 덩이 끝 `"` 뒤에 한 번 0.2(덩이 안 다른 글자 뒤는 1/40뿐), `"가\n\n나"` 0.35, `"가\n나"` 0.2, `"가 나"` 띄어쓰기 뒤 쉼 없음, `"가."` 끝 쉼 없음. ③ 억양 — `"그래요?"`의 `요`가 `rise`, `"그래요!"` `lift`, `"그래요."` · `"그래요…"` `fall`, 그 밖 `&""`. ④ `resumed` — 첫 소리 나는 글자와 쉼 뒤 첫 소리 나는 글자만 참(띄어쓰기 뒤는 거짓). ⑤ 속도 비례 — 같은 글의 `total`이 80자/초에서 40자/초의 정확히 반(쉼 포함). ⑥ `start_index` 앞 글자는 `delays`에 들지 않는다 |
| T6071 | 걷기: `"여보세요, 칼잡이 양반.\n\n부탁이 있소."`를 40자/초로. ① `label.get_total_character_count() == text.length()`(6072 — 다르면 자리 옮김을 두고 실행 줄). ② 붙인 직후와 흐르는 내내 `label.get_minimum_size()` · `get_line_count()`가 다 보인 글과 같다(AFTER_SHAPING). ③ `visible_characters`가 프레임마다 줄지 않고, `plan.total`의 시각(± 한 프레임)에 −1이 된다. ④ `char_shown`이 글자 수만큼, `voiced` 참의 수가 소리 나는 글자 수, 인자 차례 `(speaker, index, ch, voiced, resumed, cadence)`. ⑤ `flow_started` 한 번 · `flow_finished(speaker, false)` 한 번. ⑥ 한 프레임 delta 1.0을 넣어도 보인 글자 수가 `MAX_STEP`(0.05초)어치를 넘지 않는다. ⑦ `start_index` 5로 붙이면 처음 `visible_characters`가 5이고 `char_shown`은 index 5부터 |
| T6072 | 끝까지 보이기: 흐르는 중 왼쪽 누름(`_started_msec`를 1초 뒤로) → `visible_characters` −1 · `flow_finished(…, true)` · `is_flowing()` 거짓. `ui_accept` 누름 · `ui_cancel` 누름도 같다. 떼기 · 되풀이 키 · 오른쪽 누름 · 휠 · 도착 400 ms 안의 누름 → 그대로 흐름. 붙든(`held`) 흐름은 누름을 보지 않고, `resume()` 뒤에 흐른다. 막지 않음: (가) 소스 검사 — `text_flow.gd`에 `set_input_as_handled` · `accept_event`가 0, (나) 같은 트리에 `ACTION_MODE_BUTTON_PRESS` 버튼을 두고 그 위로 `get_viewport().push_input(누름)` → 버튼의 `pressed`와 흐름의 끝이 둘 다 났다(헤드리스에서 GUI 누름이 닿지 않으면 (나)는 건너뛰고 실행 줄에 적는다 — (가)가 지킨다). 차례: 둘째 흐름(`after`)은 첫째가 끝나기 전 `visible_characters` 0이고 `is_flowing()` 참, 첫째가 끝난 그 프레임이나 다음 프레임부터 흐른다, 누름 하나에 둘 다 −1. 기다리지 않음(6072 "기다리는 규칙", v2): 앞 흐름이 ⓐ 다시 보는 글(T6073 ①의 꼴로 미리 본 글) ⓑ 즉시(자수 0) ⓒ 이미 끝남(`finish()` 뒤) ⓓ 트리에서 뗌 ⓔ 풀려남(`free()` 뒤)일 때 — 다섯 모두 뒤 흐름이 첫 `_process`에서 `visible_characters` ≥ 1이고 `flow_started` 한 번(ⓐ는 앞 흐름이 신호 0, ⓑ는 `shown_at_once`뿐 — `flow_finished` 없이). 흐르는 중 노드를 트리에서 떼면 `flow_finished(…, true)` |
| T6073 | 기억: ① 같은 범위 · 같은 말하는 이 · 같은 글을 끝까지 본 뒤 다시 붙이면 `Label`이 그대로(`visible_characters` −1, behavior가 바탕 값)이고 신호 0. ② 말하는 이만 다르면 흐른다. ③ 범위가 다르면 흐르고 `seen_count()`가 1로 줄었다(앞 범위를 비움). ④ 끝까지 안 본 채 떼어 낸 글은 기억하지 않는다 — 클릭으로 끝낸 글은 기억한다. ⑤ 자수 0(즉시) · 처음 보는 글 → `Label` 그대로, `shown_at_once` 한 번, `char_shown` 0, 기억함. 즉시 · 다시 보는 글 → 신호 0. ⑥ 노드는 늘 그룹 `text_flow`에 든다(즉시 · 다시 보는 글도) |
| T6074 | 설정(새 `Settings` 인스턴스, `settings_tests.gd`의 임시 파일 꼴): ① 처음 값 `normal`, `chars_per_sec` 넷이 30 · 40 · 80 · 0. ② 넷마다 `set_text_speed` → `save` → 새 인스턴스로 읽어 같은 값. ③ 모르는 값(`"warp"`, 숫자, 갈래가 사전이 아님) → `normal`, 오류 줄 0. ④ `text`가 없는 옛 파일(소리 · 조작 · 화면 칸만) → `normal`이고, 음량만 바꿔 저장하면 파일에 `text`가 없다(6070의 쓰기 꼴), `version` 그대로. ⑤ `text`가 있던 파일은 저장 뒤에도 남고 모르는 칸도 남는다. ⑥ `detach_for_run()` → `instant`, `save()`가 거짓(쓰기 꺼짐). ⑦ 자동 로드 `/root/Settings`가 있으면 러너 아래 그 값이 `instant`(러너가 `detach_for_run`을 불렀다 — 6076) |
| T6075 | 붙이는 곳(6075): (가) 소스 검사 — `res://scripts/`의 `.gd`(폴더를 걸어 모음)에서 `TextFlow`를 쓰는 파일 집합 = {`ui/text_flow.gd`, `commission/counter.gd`, `economy/settlement.gd`, `economy/closing.gd`}, `scripts/duel/` 아래 0, `text_flow.gd`에 `SoundKeys` · `Sound.` 0. (나) 화면 — 자동 로드를 `normal`로 두고: 카운터(장 꺼진 하루, `last_declined` 있음) → 그룹 노드 둘, 붙은 `Label` 이름 `DeclinedLine` · `Dialogue`, `Dialogue`의 흐름은 `DeclinedLine` 뒤 차례, 말하는 이가 `client_name`들. 흥정 가능한 손님에서 `_on_haggle` → `HaggleLine`에 하나 더, 흥정 전에는 `HaggleLine`에 없음. 짝 손님(v2, T1): `day.last_declined`가 있는 하루(앞 손님을 돌려보냄 — 테스트가 `decline`을 부르거나 칸을 채움, `day_state.gd`는 고치지 않음)에서 짝 손님 카운터를 열고 `DeclinedLine` 흐름을 끝까지 본 뒤(`finish()`) 편을 바꾼다 → 새로 연 카운터의 `DeclinedLine`은 다시 보는 글(신호 0, `is_flowing()` 거짓), 새 손님의 `Dialogue`는 그 흐름을 `after`로 받았어도 첫 `_process`에서 `visible_characters` ≥ 1(흐르기 시작)이고 `flow_started` 한 번. 다시 편을 바꿔 첫 손님으로 돌아오면 그 사연은 흐르지 않음(같은 `DayState`). 장이 켜진 1일차(첫머리 판이 섬) → `Dialogue` 흐름이 붙들림, 판의 `dismissed` 뒤 흐름. 정산 → `Reaction` 하나뿐. 폐점(`last_declined` 있음) → `DeclinedLine` 하나뿐(이야기 카드 · 장부에는 없음). 화면은 기존 테스트가 스크립트를 `preload`해 짓는 꼴(`client_line_tests` · `pair_tests` · `tale_tests`의 `Counter` 등 — 구현자가 Grep으로 정산 · 폐점의 것도 찾는다)을 옮겨 쓴다 |
| T6076 | 데이터의 흐름 시간: `CommissionLibrary.load_tree("res://data/commissions")`의 모든 `dialogue`를 40자/초 `plan`으로 — 최장 `total` ≤ 10.0초(바이블 8.4-2). 최장 셋의 파일 · 글자 수 · 초를 줄로 찍는다. 넘으면 데이터를 고치지 않고 `PAUSE_SCALE`을 내려(실행 줄) 다시. 정보 줄만(단언 없음): 같은 사연들의 "느리게"(30자/초 — 쉼도 x4/3) 최장 셋의 초(플레이어가 고른 칸이라 10초 상한의 단언에는 넣지 않는다 — v2), `decline_line` · `haggle_agree_line` · `haggle_refuse_line` · 결과 한마디 셋의 최장 초, 장의 열쇠 손님의 끼운 사연(`StoryText.compose_dialogue`)이 있으면 그 최장 초 |
| T6077 | 설정 화면(새 `Settings` 인스턴스를 넘겨 연 `settings_screen` — 기존 `display_tests`의 꼴): 화면 탭에 `TextSpeed_` 버튼 넷이 한 `ButtonGroup`, 지금 값의 버튼만 눌림, `TextSpeed_fast`를 누르면 `text_speed == fast`이고 파일에 `"text": {"speed": "fast"}`, 다른 갈래 신호(`changed(&"text", …)`)로 눌림이 바뀐다 |

## 확인

- 한 줄(커밋마다 그 트리에서): `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn sound-A06 -Budget 450` — `PARTIAL`이면 같은 명령을 다시. C3 뒤 마지막 코드 트리는 `-Full`(`run_tests.gd` · `impact.psd1`이 바뀌어 어차피 Full). C4는 문서뿐이라 그 기록을 쓴다.
- 기대 요약(C3 뒤 `-Full`): `CHECK: OK`. 빠른 층 = 340 + 8(T6070~T6077), 통계 층 9 그대로. 스모크 · 카운터 걸음 · storygold 42 · 100(+ 500 단계가 돌면 그것도) · 상대 · 패턴 SAME, UI는 152장 SAME이거나 `settings-display` 한 장만 다름(C2에서 PNG로 판정 받은 그 장).
- diff 0: `git diff --stat e43a662 -- scripts/duel scripts/ai scripts/commission/commission.gd scripts/commission/commission_condition.gd scripts/commission/*_condition.gd scripts/economy/day_state.gd scripts/day_ui.gd data` 빈 출력.
- 창 확인(playtester)은 두지 않는다. 흐름이 실제로 보기 좋은가 · 속도 · 쉼의 손맛은 사용자가 게임에서(보고서 4번에 "손맛으로 볼 것" 줄 — 아래 "사용자 결정 필요").

## 다른 갈래에 알릴 파일

A03과 함께 공용에 합칠 때 이 표를 HANDOFF의 스토리 · 규칙 갈래 알림 줄로 옮긴다. 판정 · 채점 · 일정 코드와 데이터는 0줄.

| 파일 | 바뀜 | 겹칠 갈래 |
|---|---|---|
| `scripts/ui/text_flow.gd`(새) | 흐름 노드 | — |
| `scripts/commission/counter.gd` | `_build`에 붙이기 두 줄 + 범위 함수, `_add_prologue`에 `resume` 잇기 한 줄, `_on_haggle`에 한 줄 | 스토리(카운터를 자주 고침) — **새 말하는 글 칸을 더하면 `TextFlow.attach`를 붙이고 T6075 (가) · (나)의 목록에 이름을 더한다** |
| `scripts/economy/settlement.gd` · `closing.gd` | 붙이기 한 줄씩 | 스토리 |
| `scripts/settings.gd` · `scripts/ui/settings_screen.gd` | `text` 칸 · `detach_for_run` 한 줄 · 화면 탭 한 줄 | 드묾 |
| `tests/run_tests.gd` · `tests/impact.psd1` | `TEST_FILES` · `TestChunks` D 한 줄씩 | 모두(Full) |
| `data/commissions/`(읽기만) | T6076이 모든 사연의 흐름 시간 ≤ 10초를 단언 | 스토리 — 새 사연이 기본 속도에서 10초를 넘으면 합친 트리에서 T6076이 실패한다. 데이터를 줄이지 말고 `PAUSE_SCALE`(사운드 갈래)로 |

## 위험

- **`Label.visible_characters`의 자리와 글 자리가 다름**(줄바꿈을 세지 않는 엔진 판): T6071 ①이 잡는다. 다르면 `TextFlow`에 글 자리 → 보이는 자리 옮김 함수를 두고 6085~ 실행 줄에.
- **`VC_CHARS_AFTER_SHAPING`이 자동 줄바꿈 `Label`에서 크기를 바꿈**: T6071 ②가 잡는다. 바뀌면 흐르는 동안 `custom_minimum_size`를 다 보인 크기로 묶는 길(실행 줄)로.
- **도착 누름 · 입력 차례**: 흐름 노드가 화면보다 먼저 입력을 받는다는 가정(자식 먼저)이 틀려도, 스스로 거르는 도착 400 ms(6074)가 있어 결과는 같다. 화면이 삼킨 누름은 흐름이 끝내도 버튼에 닿지 않으니 해가 없다.
- **헤드리스 GUI 누름**: T6072 (나)가 헤드리스에서 버튼에 닿지 않을 수 있다 — (가) 소스 검사가 "입력을 막지 않음"을 지킨다.
- **스토리 갈래의 긴 사연**: 다른 갈래 표의 마지막 줄. 끼운 장 사연은 280자를 넘을 수 있어 T6076은 정보 줄로만 본다 — 넘는 초가 크면(예: 14초) 보고서 4번에 적어 사용자가 쉼 배율 · 범위를 고른다.
- **흐름과 정산의 포커스**: 정산의 Enter가 흐름을 끝내며 곧 넘어간다(6074) — 반응을 읽지 않고 넘기는 길이 그대로다(지금도 그렇다).

## 사용자 결정 필요

- 막는 질문은 없다. 바이블이 넘긴 여섯은 6070~6075로 정했고, 보고서 4번에서 뒤집을 수 있다 — 무엇이 달라지는지:
  - 6070 속도 칸(30 · 40 · 80 · 즉시, 화면 탭): 값은 상수 한 줄, 칸 수를 바꾸면 C2의 버튼 줄과 T6074 · T6077.
  - 6071 기억 범위(그날 · 같은 `DayState` · 같은 인물): 날을 넘겨 기억하려면 범위 글을 빈 글로(프로세스 내내 — 저장 0) 한 줄, 게임을 껐다 켜도 기억하려면 저장 칸이 필요해 새 계획(옛 저장 호환 · 골든 걷기 확인이 붙는다).
  - 6074 Esc도 흐름을 끝냄, 정산의 Enter가 끝내며 넘어감.
  - 6075 돌려보낸 손님의 말도 흐름(카운터에서는 사연보다 먼저).
- 손맛으로 볼 것(사용자 — 게임에서): 기본 40자/초와 쉼 다섯이 읽기 좋은가, 280자 사연을 다 흐르게 두었을 때 길게 느껴지는가, 카운터에서 돌려보낸 말 → 사연의 차례가 어색하지 않은가, 클릭 한 번에 끝나는 손맛. 고치면 `TextFlow`의 상수와 바이블 8.4-2.
  - "느리게"(30자/초)에서는 쉼도 x4/3이라 280자 사연이 약 12초로 바이블 8.4-2의 10초를 넘는다(T6076 정보 줄의 실제 초). 플레이어가 고른 칸이라 위반으로 보지 않았다 — 길게 느껴지면 "느리게"의 쉼만 속도 비례에서 빼거나(쉼은 보통 값 그대로) 자수를 올린다. 보고서 4번 "손맛으로 볼 것"에 이 줄을 옮긴다.

## 검토 대응 기록

- v1 → v2 (1회차 design APPROVE · tech REVISE):
  - T1(짝 손님 편 바꿈에서 사연이 0자로 멈춤): 6072 "차례"에 "기다리는 규칙"(`after`가 있고 · 살아 있고 · 트리 안이고 · `is_flowing()`일 때만 기다림, 신호가 아니라 매 프레임 상태를 봄, 그 밖은 바로 흐름)과 `is_flowing()`을 `attach`에서 켬 · `_started_msec`를 `attach`/`resume` 때 잡음을 더함, 6074 도착 누름 시각을 맞춤. T6072에 기다리지 않는 다섯 경우(다시 보는 글 · 즉시 · 끝남 · 뗌 · 풀려남) 단언, T6075 (나)의 짝 손님 줄을 `last_declined`가 있는 편 바꿈으로 고침.
  - 받은 비차단: tech — "테스트" 머리에 흐름 노드 `set_process(false)` 한 줄. design — T6076 정보 줄에 "느리게" 최장 초, "사용자 결정 필요"의 손맛 줄에 "느리게" 약 12초.

## 실행 중 결정 (6085~)

- 6085. 테스트 파일 이름은 `tests/text_reveal_tests.gd` — `text_flow_tests`는 기존 `flow_tests`와 러너의 contains 맞춤으로 겹쳐 check.ps1 표 검사(check 2)가 막았다.
- 6086. `attach`의 끝 인자 `flow_cps := -1.0`(음수면 Settings, 0 이상이면 그 자수 — 테스트용, 화면 코드는 넘기지 않음). `after`는 `Variant`(풀려난 노드를 `TextFlow` 타입 인자로 넘기면 엔진이 인자 검사에서 막아 ⓔ를 시험할 수 없다).
- 6087. `CPS_BY_SPEED`는 `Settings.TEXT_CPS`를 가리킨다(값은 한 곳). `text_flow.gd`가 `settings.gd`를 `preload`한다.
- 6088. 쉼 덩이에 줄바꿈도 든다: `"양반.\n\n부탁"`은 0.2 + 0.35가 아니라 덩이의 가장 큰 쉼 0.35 한 번.
- 6089. 신호는 붙은 뒤 첫 `_process`에서 처음 난다(`call_deferred` 없음, `shown_at_once`도). 붙든 · 기다리던 흐름을 클릭으로 끝내면 `flow_started` 없이 `flow_finished`만 난다 — A04는 이 짝이 어긋날 수 있음을 안다.
- 6090. T6076 실측(2026-12-09): 40자/초 최장 spar 250자 8.97초 · washer_ledger 280자 8.88초 · boar_drive 265자 8.87초, 느리게 최장 11.96초, 그 밖 한마디 최장 2.11초 — `PAUSE_SCALE` 1.0 그대로. 장의 끼운 사연(`StoryText.compose_dialogue`) 정보 줄은 일정 조립이 필요해 넣지 않았다(BACKLOG A06-1).
- 6091. T6075: (가) 소스 검사는 주석 줄을 뺀다(`text_flow.gd` 머리 주석에 "SoundKeys"가 든다), (나)는 흐름의 비공개 `_after`를 본다. 메인이 [판] 단언 한 줄을 고침(붙든 흐름은 `is_flowing()` 거짓 — 6072 v2 · 붙들기 줄과 맞춤).
- 6092. 설정 화면의 눌림 갱신은 `_refresh_display`가 아니라 `_refresh_text_speed`(`_refresh_display`는 `DisplayNow`가 없으면 일찍 돌아간다). T6074 ③의 "오류 줄 0"은 단언하지 않는다(`push_error`를 가로챌 길이 없다).
- 6093. T6072 (나)(`push_input`이 버튼에 닿는가)는 닿지 않으면 조용히 건너뛰는 꼴 — 헤드리스에서 닿았는지는 기록하지 않았다. (가) 소스 검사가 지킨다.
