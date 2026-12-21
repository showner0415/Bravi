# 계획 R13h: 문밖 줄 미리 보기 — 기다리는 손님의 얼굴 · 이름 · 낌새 한 줄

- 버전: **v1.1** (2026-12-22) — 검토 1회차 design APPROVE · tech REVISE(T1 · T2)를 메인이 반영: T1 → C1 #9 · #8 · 기대 요약 · UI 장 표(`run_ui_shots.ps1` 166 → 173, 얼굴 표 장 이름 `door-faces`, 카운터 바탕 장의 DIFF), T2 → T622 ⑨(말풍선 필요 높이 440 이하). 비차단: `SAME_HINT_GROUPS`를 표에서 지음(D4).
- 개발 단계: CLAUDE.md 9장의 단계 밖 갈래(규칙 갈래 R — 여섯째 묶음 "의뢰 재미"). 어느 단계로도 넘어가지 않는다.
- 작업 폴더: `C:\godot\bravi-r02b`, 가지 `R13h-door-preview`(바탕 `d4fe6f2` — R13g 끝). 모든 경로는 이 나무의 것. `C:\godot\bravi`는 읽지 않는다.
- 번호: 결정 **5468~5476**, 시험 **T620 · T621 · T622**(로드맵 8절의 R13h 몫. 두 나무에서 T618~T699 · 5468~5479 쓰인 줄 0 — 2026-12-22 Grep. T618 · T619도 비어 있으나 로드맵의 몫을 따른다).
- 근거:
  - 로드맵 `docs/plans/R13-commission-play-roadmap.md` — 1절 까닭 ③(재미있는 판을 못 만남 — 카운터는 수만 알린다) · E6(251~256행) · 6절 R13h 줄(317행) · 7절 판 R18 ① · 9절(그림 0 — 얼굴은 의뢰인 그림 축소).
  - 계획 R13g "다음 덧계획에 넘기는 것"(326행): 기억 사본은 S0과 같은 의뢰인 · 그림 — 낌새를 사본에 둘지 고르고, 같은 값이면 T598의 판 값 목록에 더한다.
  - 결정 5297(사연만으로 조건을 전부) — 낌새는 조건을 말하지도, 답을 흘리지도 않는다.
  - 코드(2026-12-22 읽음): `scripts/commission/counter.gd` 머리 줄 168~173행 · 말풍선 `BUBBLE_RECT` (410, 70, 830, 440)(바닥 y 510) · 단추 y 588~ · 쪽으로 듣는 동안 숨기는 범위 `self_hold_from`(284행)~`self_hold_to`(334행) · 머리 주석 3~4행("누구인지는 보여 주지 않는다"). `scripts/economy/day_state.gd` `waiting_count()` 465행 · `duels_left()` 460행 · `current_commission()` 406행 · `saved_state()` 641행 · 하루의 목록은 `_begin_day`의 `_line_for`(340행 — 이야기 손님 · 장 열쇠가 이미 끼워진 `data.commissions`). `scripts/day_ui.gd` `CLIENT_POS` · `make_client`(246행) · `client_color`. 의뢰인 그림은 모두 450×675(`assets/MANIFEST.md` — `fitclient.ps1`로 같은 틀).
  - `tests/impact.psd1`: `scripts/commission/commission.gd`는 **Full**(18~21행), `counter.gd` · `day_state.gd` · 새 `door_strip.gd` · `help_book.gd`는 `scripts/*` → **FullFast**(31행). `data/commissions/*`는 규칙 `commissions`(38행).

## 목표와 범위

이번 작업으로 확인할 결과:

1. 카운터에서 문밖에 손님이 있으면 말풍선 아래 띠에 **오는 차례대로** 손님마다 카드 하나(얼굴 · 이름 · 낌새 한 줄)가 서고, 지금 손님을 맡아 가면 **오늘 못 만날 손님은 흐리다**.
2. 낌새 칸(`Commission.door_hint`)이 빈 판은 **이름만**. 짝 손님은 얼굴 둘, 다시 선 이야기 손님 · 장 열쇠 손님도 같은 꼴.
3. 1~30일에 설 수 있는 판(4절의 셈)에 낌새가 **다 참**(T621), 31일 뒤는 INFO 줄로 빈 수만.
4. **저장 0줄** · 걷기 골든 · 이벤트 골든 **0줄**. 판정 · 채점 · 일정 0줄.
5. 판 R18 ①의 재료 — 보이는 정도 넷(얼굴만 / + 이름 / + 낌새(기본) / + 조건 종류)의 장과 물음 초안.

범위 밖: 순서 바꾸기 · 불러들이기(선택은 지금처럼 "돌려보낸다"뿐), 정산 · 폐점 화면, 31일 뒤 판의 낌새 글(뼈대 세션 몫), 판 R18의 글 자체(R13m).

## 설계 결정

### D1 — 띠의 자리와 카드 (5468, 임시 — 판 R18 · 장 눈 판정이 본다)

- 새 파일 `scripts/commission/door_strip.gd`(`class_name DoorStrip`, 정적 함수만 — 상태 0)가 짓고, `counter.gd`는 한 번 부른다.
- **자리** `STRIP_RECT = Rect2(410, 512, 830, 72)` — 말풍선 바닥(510)과 단추 윗변(588) 사이, 말풍선과 같은 왼쪽 끝. 왼쪽(x < 410)은 의뢰인 그림이라 쓰지 않는다. 말풍선 · 머리 줄은 **한 픽셀도 옮기지 않는다**(T562 말풍선 여유 · T601 그대로).
- **카드**: 한 칸 `UNIT_W = 200` · 높이 `CARD_H = 66`(y 515~581) · 사이 `GAP = 10` · 최대 `MAX_UNITS = 4`(4×200 + 3×10 = 830). 바탕은 말풍선과 같은 양피지 판 스타일(새 그림 0).
  - 얼굴 52×52(카드 안 (6, 7)) · 이름 13pt(`Ui.DIM`, 넘치면 말줄임) · 낌새 12pt(`Color.WHITE`가 아니라 본문색, 자동 줄바꿈 두 줄까지 — 20자가 두 줄 안에 든다: 글 칸 폭 ≈ 130px).
  - 낌새가 빈 판은 낌새 라벨을 **만들지 않는다**(이름만).
  - **짝 손님**(목록의 의뢰에 `partner`)은 2칸 카드: 얼굴 둘(둘째는 22px 오른쪽 · `PARTNER_TINT`), 이름 `"%s · %s"`(목록 쪽 · 짝 쪽), 낌새는 **목록 쪽의 것만**.
  - 그림이 없으면(`client_portrait == null`) `Ui.client_color(이름)`의 색 네모.
- **넘침**: 칸 합이 4 이하면 다 세운다. 넘으면 앞에서부터 칸 합 3까지 카드를 세우고 넷째 칸에 `DoorMore` 카드 하나 — 작은 얼굴(24px) 셋까지 + `"뒤에 %d명"`(남은 **손님 자리 수** — 머리 줄의 "문밖에 N명"과 같은 셈, 짝은 한 자리). 작은 얼굴도 저마다 흐림 규칙을 따른다.
- **흐림**: 문밖 차례 p(0부터)가 `p >= reachable_waiting()`(D2)이면 카드 `modulate = DIM_MODULATE`(처음 값 `Color(1, 1, 1, 0.45)`). 뜻: "지금 손님과 그 뒤를 차례로 맡아 가면 오늘 못 만나는 손님". 돌려보내면 그만큼 뒤가 밝아진다 — 이것이 고민의 재료다.
- 문밖이 0이면 띠를 **세우지 않는다**(마지막 손님의 장은 지금과 같다).
- **쪽으로 듣는 동안**(U01)은 숨긴다: 띠 노드를 `self_hold_from`~`self_hold_to` 사이(334행 앞, `_add_tale_note` · 다침 줄 뒤)에 붙여, 사연을 다 들은 뒤 단추와 함께 선다. 사연을 읽는 동안 눈을 뺏지 않고, 띠는 "맡을까 돌려보낼까"의 재료라서.
- **보이는 정도**: `enum Level { FACE, NAME, HINT, KIND }`, 게임은 늘 `DEFAULT_LEVEL = Level.HINT`. FACE는 얼굴만, NAME은 + 이름, KIND는 + 조건 종류 한 줄(`describe_compact()[0]`의 `" — "` 앞, 낌새 자리 아래가 아니라 **낌새 대신**). 판 R18의 장을 찍으려고 두는 것이고, 답이 오면 `DEFAULT_LEVEL` 한 줄로 바뀐다(되돌리기 쉬움).
- 되돌리기: `counter.gd`의 부르는 줄 하나를 지우면 지금 화면.

### D2 — DayState의 읽기 함수 (5469)

- `waiting_guests() -> Array[Commission]`: COUNTER 단계에서 `data.commissions[index + 1 .. commission_count() - 1]`(목록 쪽 — 짝은 `.partner`로 읽는다, `_side`와 상관없음). 다른 단계 · 데이터 없음이면 빈 배열.
- `reachable_waiting() -> int`: `clampi(duels_left() - 1, 0, waiting_count())`. 부상(`duels_lost`) · 막는 물건 · 마지막 결투가 이미 `duels_left()`에 들어 있다.
- 둘 다 **상태 0줄 · 저장 0줄**(새 변수 없음, `saved_state()` 그대로 — T620 ④). 걷기 도구(R13i)도 이 둘을 쓴다.

### D3 — 새 칸 `Commission.door_hint` (5470)

- `@export var door_hint := ""`를 `client_name` **바로 뒤**에 선언한다(Godot가 다시 저장할 때 칸의 차례 = 선언 차례 — 데이터 파일에서도 `client_name =` 줄 바로 아래에 손으로 넣어 차례가 같고, 스토리 갈래와 합칠 때 줄이 부딪히는 자리를 좁힌다). 한 줄 주석: "문밖 띠의 낌새 — 보이는 모습, 조건을 말하지 않는다(5470 · T621)".
- 비면 이름만(D1). 기본값은 `.tres`에 쓰이지 않으므로 C1에서 데이터 줄 0.

### D4 — 낌새 글의 규칙 (5471, T621이 박음)

- **말투**: 손님의 말이 아니라 **보이는 모습**(서술), 끝은 "다". 따옴표 · 줄바꿈 · 숫자(0~9) 없음.
- **길이**: 8~20자(`String.length()`, 빈칸 포함). E6의 "18자 안팎"을 상한으로 굳힘.
- **금지 낱말**(글자 그대로 포함하면 실패 — T621 `FORBIDDEN`):
  - 조건 · 채점: `첫 피` `피 한` `핏` `져 주` `져 달` `대련` `무장` `해제` `넘어` `쓰러` `받아` `버티` `차례` `끌어` `관중` `구경` `박수` `스치` `스침` `유효` `무너` `덤` `몰래` `들키` `티 안`
  - 부위 · 표적: `머리` `얼굴` `몸통` `가슴` `팔` `칼 든` `손등` `손목` `다리` `깃털` `모자` `챙` `소매` `가면` `완장` `밑창` `장화` `리본`
  - 수 · 칼질: `한 번` `두 번` `세 번` `여러 번` `그어` `긋` `베어` `베기` `찌르` `찔러` `잘라` `갈라`
  - 까닭: 조건 이름 · 부위 이름은 판 R18 ④("+ 조건 종류")의 몫이라 기본 안에서 미리 주지 않는다. `모자`는 E6 예시("모자를 쥐고 서성인다")에 있었으나 깃털 · 모자 판의 답을 흘려 막는다(로드맵 예시와 다름 — 보고서 3번에 적는다). `손`은 막지 않는다(손님 · 손에 쥔 것) — `손등` · `손목` · `칼 든`만. `다리`는 `기다린다` 안에도 있어 그런 글은 피해 쓴다.
- **같은 글은 같은 판만**: 서로 다른 판의 낌새는 다르다. 예외는 같은 일의 사본 — R13g `RECALL_COPIES` 다섯과 `milliner_hold_pre_mask`(= `milliner_hold`, 사연 글자까지 같음). 표 `SAME_HINT_GROUPS` — 손 목록이 아니라 `tests/story_tables.gd`의 `RECALL_COPIES`와 `DOOR_SLOTS`(before → same_as, 110~134행)에서 짓고 `milliner_hold_pre_mask`만 손으로 더한다(스토리 갈래가 31일 뒤 낌새를 채울 때 `first_blood_pre_gown` 등 같은 판 사본이 T621 ④에 안 걸리게).
- 상대 이름은 막지 않는다(말풍선의 "상대:" 줄이 이미 보이는 것). 다만 아래 글은 되도록 의뢰인의 모습만 쓴다.

### D5 — 사본과 짝의 낌새 (5472 — R13g가 넘긴 물음의 답)

- **기억 사본**(`RECALL_COPIES` — `first_blood_again` · `feather_cut_again` · `ines_topple_proud` · `sister_hat_topple` · `sister_hat_fair`)은 **S0과 같은 값**. 같은 일 · 같은 사람이고 낌새는 "지난번" 을 모르는 겉모습이라서. T598 `_copy_value_problems`의 한마디 표(`texts`)에 `door_hint` 줄을 더한다(C1 — 그때는 둘 다 비어 같음).
- **S1 사본**(`*_s1_kept` · `*_s1_failed` · `*_s1_done`)은 **제 글**. 일이 달라서 S0의 낌새가 틀린 말이 된다.
- **짝 쪽**(`partner`로만 서는 자원 — 지금 `pair_baker`)은 셈 밖. 띠는 목록 쪽 낌새만 쓴다.

### D6 — "1~30일 판"의 셈 (5473, T621)

- 집합 = n = 1~30마다 `DaySchedule.day_for(n).commissions`(거르기 전 목록 — 문 달린 사본 · S1 사본까지, T598의 "1~30일 자리 자원"과 같은 셈) ∪ `schedule.tales` 가운데 `chapter != &""`이고 `TaleLine.first_day(tale, PackedStringArray()) <= 30`인 이야기의 `commission`(장 열쇠 — 날 파일에 없고 `TaleLine.build`가 끼운다). 짝 쪽은 뺀다(D5).
- 2026-12-22 이 나무의 셈: **76**(5절 표). 날 16 · 20 · 28의 꼬리(`tail_2` · `tail_6` · `tail_7`)가 31일 뒤에도 쓰여 S1 사본 열여섯이 든다.
- 31일 뒤: `data/commissions/` 아래 나머지(`trials`는 `data/trials/`라 밖)의 빈 낌새 수를 `INFO T621 31일 뒤 낌새 빈 판 N/M`으로만.

### D7 — 얼굴 자르기 (5474, 임시)

- 의뢰인 그림(450×675, 모두 같은 틀)의 **머리와 어깨** 칸: `FACE_REGION = Rect2(0.15, 0.04, 0.70, 0.47)`(그림 크기에 곱함 → 약 315×317, 정사각에 가깝다)을 `AtlasTexture`로 잘라 52×52 `STRETCH_KEEP_ASPECT_CENTERED`. 넬라의 장(카운터 300×450 칸)에서 머리가 세로 0.18~0.47 · 가로 0.28~0.83에 든 것을 보고 넉넉히 잡은 값.
- 모든 그림이 이 칸에 드는지는 UI 장 `door-faces`(얼굴 표)를 sonnet이 본다. 잘린 그림이 있으면 값 하나(`FACE_REGION`)를 고쳐 다시 찍는다 — 그림마다 다른 값은 두지 않는다.

### D8 — 도움말 한 줄 (5475)

- `scripts/ui/help_book.gd` "접수" 묶음 끝: `"문밖 줄에 기다리는 손님의 얼굴과 낌새가 보인다 — 흐린 손님은 지금처럼 다 맡으면 오늘 못 만난다"`.
- `counter.gd` 머리 주석 3~4행("누구인지는 보여 주지 않는다")을 "문밖 줄이 차례 · 얼굴 · 낌새를 보여 준다(R13h)"로 고친다.

### D9 — 판 R18 재료 (5476)

- 보이는 정도 넷의 장(같은 날 · 같은 손님 넷): `counter-door-level-face` · `counter-door-level-name` · `counter-door-four`(= 기본 HINT) · `counter-door-level-kind`. C3에서 `docs/reports/boards/R18/`에 복사.
- 물음 초안(R13m이 판 글로 다듬는다): **"문밖 줄은 얼마나 보여야 하나"** — ① 얼굴만 ② 얼굴 + 이름 ③ + 낌새 한 줄(지금) ④ + 조건 종류. 덧물음 "흐린 카드가 '못 만날 손님'으로 읽혔나 — 예 / 헷갈렸다".

## 작업 목록

### 작업 0 — 바탕과 번호 (메인, 코드 0줄)

1. 가지 `R13h-door-preview`가 `d4fe6f2` 위인지, 나무가 깨끗한지.
2. 두 나무(`C:\godot\bravi-r02b` · `C:\godot\bravi-096e2`)의 `docs` · `tests` · `scripts`를 `\bT62[0-2]\b` · `\b54(6[89]|7[0-6])\b`로 Grep — 0이면 이 번호. 차 있으면 다음 빈 번호로 이 파일과 지시문을 바꾼다.
3. `tests/regulars_tests.gd`의 `RECALL_COPIES`(T598 표 — `docs/DECISIONS.md` 5454)가 D5의 다섯과 같은지.
4. 스토리 나무의 같은 파일("스토리 갈래에 알릴 파일" 표)에 `door_hint`가 이미 있는지 Grep(`door_hint` 0이어야 한다).
5. `TaleLine.first_day(chapter_01 열쇠, [])` = 5 · `hearing` 둘 = 20인지 — D6의 장 열쇠 셋(`story/sheath_adele` · `story/hearing_anselmo` · `story/market_silvio`)이 맞는지.

### C1 — 칸 · 읽기 함수 · 띠 · 시험 · 장 (구현자 Sonnet)

| # | 대상 | 할 일 | 완료 확인 |
|---|---|---|---|
| 1 | `scripts/commission/commission.gd` | `door_hint` 칸(D3) | 데이터 줄 0 — `git diff --stat data/` 비어 있음 |
| 2 | `scripts/economy/day_state.gd` | `waiting_guests()` · `reachable_waiting()`(D2) — 새 변수 0, `saved_state()` 0줄 | T620 |
| 3 | `scripts/commission/door_strip.gd`(새) | D1 · D7: `build(parent, guests, reachable, level := DEFAULT_LEVEL) -> Control`(문밖 0이면 null) · `make_face(portrait, client_name, size) -> Control`(얼굴 표도 이것을 쓴다). 노드 이름: 띠 `DoorStrip`, 카드 `DoorCard0`…, 얼굴 `Face0` · `Face1`, 이름 `Name`, 낌새 `Hint`, 조건 종류 `Kind`, 넘침 `DoorMore` | T622 |
| 4 | `scripts/commission/counter.gd` | 334행 앞(`self_hold_to` 앞)에서 `DoorStrip.build(self, day.waiting_guests(), day.reachable_waiting())` 한 번. 머리 주석 3~4행(D8). 다른 줄 0 | T622 ⑦ · counter_pages_tests 그대로 PASS |
| 5 | `scripts/ui/help_book.gd` | "접수" 끝 한 줄(D8) | week_tests · week2_frame_tests · manuscript_tests의 도움말 줄 · 쪽 검사 PASS(쪽에 넘치면 문장을 줄여 메인에게 보고) |
| 6 | `tests/door_preview_tests.gd`(새) | T620 · T622(아래 시험 절) | 둘 다 PASS |
| 7 | `tests/regulars_tests.gd` | `_copy_value_problems`의 `texts`에 `["door_hint", base.door_hint, copy.door_hint]` | T598 PASS |
| 8 | `tests/run_tests.gd` · `tests/impact.psd1` | 새 시험 파일 등록 — 가장 가벼운 조각(psd1 82행 주석의 규칙), 규칙 `commissions`(38행)와 `schedule`(40행)의 `Tests`에 `door_preview_tests`, 규칙 `commissions`의 `Ui`에 조각 `counter-door` · `door-faces`, 규칙 `clients`의 `Ui`에 `door-faces`(T1 나 — 얼굴 표는 카운터 씬이 아니라 `counter-` 이름을 쓰지 않는다: `run_ui_shots.ps1` 300~303행이 `counter-*` 장마다 counterfit 줄을 요구한다) | check의 표 검사(check 3 · 6) 통과 |
| 9 | `tests/ui_shots.gd` · `tests/run_ui_shots.ps1` | 새 장 일곱(아래 "UI 장" — `counter-door-*` 여섯은 카운터 씬 위에서 찍어 counterfit 줄이 하나씩 난다, `door-faces`는 카운터 아닌 빈 화면의 격자). `run_ui_shots.ps1` 91행 `$count = 166` → `173` · 머리 주석에 한 줄(T1 가) | 일곱 NEW · "UI SHOTS OK 173" · 오류 0 |

**C1 확인**: `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-r02b\tests\check.ps1 -Turn rules -Budget 450`(전경, `PARTIAL`이면 같은 명령). `commission.gd`가 Full이라 Full로 골린다.
기대 요약: tests 전부 PASS(T620 · T622 · T598 포함) · storygold · storygold100 **same** · 이벤트 골든이 걸리면 **same** · ui: NEW 7(`counter-door-*` 여섯 · `door-faces`), DIFF는 **`counter-` 장 가운데 문밖이 있는 장 · 도움말 장 · 카운터를 바탕으로 찍는 장(`pair-counter` · `menu-counter` · `quit-confirm` · `pause-day` — 문밖이 있으면)뿐**(T1 다). `select-` · `settle-` · `duel-` · `closing-` · `title-` 장에 DIFF가 하나라도 있으면 멈추고 까닭을 본다. C1의 카드는 이름만(낌새 0).
커밋 C1: "R13h C1: 문밖 줄 — door_hint 칸 · DayState 읽기 둘 · DoorStrip · 도움말 한 줄 · T620 · T622 · T598 줄 · UI 장 일곱".

### C2 — 1~30일 판의 낌새 (구현자 Sonnet — **글은 5절 표를 글자 그대로**, 짓지 않는다)

| # | 대상 | 할 일 | 완료 확인 |
|---|---|---|---|
| 1 | 5절 표의 76 파일 | `client_name = ` 줄 **바로 아래**에 `door_hint = "…"` 한 줄. 다른 줄 0 | `git diff --numstat data/`가 파일마다 `1 0` |
| 2 | `tests/door_preview_tests.gd` | T621(D4 · D6) | PASS · INFO 줄 둘(1~30일 셈 76 · 31일 뒤 빈 수) |
| 3 | 표에 없는 판이 집합에 들면 | 멈추고 메인에게 판 이름 보고(글은 planner · 메인이 짓는다) | — |

**C2 확인**: 같은 check 명령. 기대: tests PASS(T621 새로) · storygold · storygold100 same · ui DIFF는 `counter-` 장(낌새가 생긴 카드)과 `counter-door-*`(C1 대비)뿐.
**장 눈 판정**(메인이 새 sonnet 에이전트에게 장 경로 · 볼 것만 — 메인은 장을 Read하지 않는다): `counter-door-four` · `-pair` · `-many` · `door-faces` · `-level-*` 셋. 볼 것: ① 띠가 말풍선 · 단추 · "오늘은 그만"과 안 겹침 ② 흐린 카드가 밝은 카드와 한눈에 갈림 ③ 이름 · 낌새 글이 읽히고 카드 밖으로 안 넘침(두 줄 안) ④ 이름만 카드가 어색하지 않음 ⑤ 짝 카드에 얼굴 둘 ⑥ `DoorMore`의 "뒤에 N명" ⑦ 얼굴 표에서 머리가 잘리거나 칸이 비는 그림 이름. 판정 줄만 받는다. ①~⑦에 걸리면 D1 · D7의 값(자리 · 크기 · `DIM_MODULATE` · `FACE_REGION`)만 고치고 다시 찍는다 — 두 번째도 걸리면 멈추고 보고.
커밋 C2: "R13h C2: 1~30일 판 76에 낌새 한 줄 · T621".

### C3 — 문서 (메인, 코드 0줄)

- `docs/DECISIONS.md` 5468~5476(위 D1~D9, 실측 값으로).
- `docs/rules/commissions.md` — 필드 표에 `door_hint`(D3 · D4 · D5 요약), `docs/rules/day-and-reputation.md` — 카운터 절에 문밖 줄(D1 흐림의 뜻 · D2).
- 판 R18 재료: 장 넷 + 짝 · 넘침 장을 `docs/reports/boards/R18/`에, 물음 초안(D9)을 보고서에. 판 글 자체는 R13m.
- `docs/BACKLOG.md`(아래 "넘기는 것"의 미룬 것) · `docs/PROGRESS.md` · 보고서 `docs/reports/R13h-door-preview.md` · HANDOFF(다음은 R13i — 같은 번호 R13이라 `/clear` 자리 아님, 200k 규칙만) · 스토리 알림 블록에 9절 글.
- CLAUDE.md 4 · 5장 요약 줄은 R13m이 묶어서(로드맵 6절).

## 시험

`tests/door_preview_tests.gd` — 로드한 자원은 고치지 않는다(사본을 고친다). DayState는 `day_tests.gd`의 꾸밈을 빌려 짓는다.

- **T620 DayState 읽기**(C1): ① `waiting_guests()`가 `data.commissions`의 `index+1`부터 `commission_count()-1`까지 같은 차례 · 수 = `waiting_count()` ② `reachable_waiting()` — 첫 카운터(결투 3 · 손님 5) 2 · 한 판 끝난 뒤 1 · 다친 판(`duel_cost` 1)이 있을 때 줄어듦 · 마지막 결투 0 · 손님이 결투보다 적을 때 = 문밖 수 ③ COUNTER 밖 · 데이터 없음 → 빈 배열 · 0 ④ 두 함수와 카운터 짓기 앞뒤의 `saved_state()`가 같다(저장 0줄) ⑤ 편을 바꿔도(`switch_side`) 목록 쪽 의뢰가 나온다.
- **T622 띠**(C1, `counter.tscn`을 꾸민 날로 — 쪽 듣기는 끈 채, ⑦만 켠 채): ① 문밖 4(손님 5 · 첫 카운터) → `DoorStrip` · 카드 넷, 0 · 1 밝음 · 2 · 3 `DIM_MODULATE` ② `door_hint`가 빈 판의 카드에 `Hint` 없음, 있는 판은 `Hint.text == door_hint` ③ 짝 → `Face0` · `Face1`, 폭 2×`UNIT_W`+`GAP` ④ 넘침(문밖 6, 짝 하나 포함) → 카드 칸 합 ≤ 3 · `DoorMore`의 글 "뒤에 %d명"의 수 = 남은 자리 수 ⑤ 문밖 0 → `DoorStrip` 없음 ⑥ `DoorStrip`의 사각이 화면 안이고 `Proceed` · `Decline` · `Haggle` · `SwitchSide` · `ExtraOrder` · `Quit` · 말풍선 판과 안 겹침 ⑦ 쪽으로 듣는 중 `DoorStrip` 안 보임 → `reveal_all()` 뒤 보임 ⑧ `Level` 넷이 저마다 `Name` · `Hint` · `Kind` 있음/없음 표대로. ⑨ **말풍선이 띠를 덮지 않는다**(T2): D6 집합의 판 저마다를 첫 카운터 꼴(쪽 듣기 끔)로 세워 말풍선 판의 필요 높이(T562의 셈 — `extra_order_tests.gd` 1107행 근처의 길을 빌린다)가 440 이하 — 1~30일 판은 FAIL, `data/commissions`의 나머지는 INFO로 넘는 수만. 실패 줄에 판 경로와 높이. 걸리는 판이 있으면 구현자는 고치지 않고 메인에게 판 이름 · 높이를 보고한다.
- **T621 낌새 글**(C2): ① D6 집합의 모든 판 `door_hint` 비지 않음 ② 8~20자 · 끝 "다" · 따옴표 · 줄바꿈 · 숫자 없음 ③ `FORBIDDEN`(D4) 낱말 0 ④ 같은 글은 `SAME_HINT_GROUPS` 안에서만, 그 묶음 안은 같은 글 ⑤ INFO 줄 둘 — 1~30일 셈의 수 · 31일 뒤 빈 수 / 전체. 실패 줄에 판 경로와 걸린 낱말.
- **T598**(R13g, C1에서 줄 하나): 기억 사본의 `door_hint`가 S0과 같다.

## UI 장 (`tests/ui_shots.gd`, 일곱 — 모두 꾸민 날, 쪽 듣기 끔)

| 장 | 꾸밈 | 보는 것 |
|---|---|---|
| `counter-door-four` | 손님 다섯 — 지금 `first_blood_poor`, 문밖 `legs_only` · `throw_bet` · `feather_cut` · 31일 뒤 판 하나(낌새 빈 — 작업 0이 `variants/silvio_scale` 등에서 고름), 첫 카운터 | 밝음 둘 · 흐림 둘 · 이름만 카드 |
| `counter-door-pair` | 지금 `washer_ledger`, 문밖 `pair_hatter`(짝) · `throw_match` · `ines_fair` | 2칸 짝 카드 |
| `counter-door-many` | 별 다섯 날 — 문밖 여섯(짝 하나 포함) | 넘침 카드 |
| `door-faces` | 화면에 `assets/art/clients/*.png` 전부를 `DoorStrip.make_face`로 격자(그림 이름 작은 글씨) | 얼굴 칸 |
| `counter-door-level-face` · `-name` · `-kind` | `counter-door-four`와 같은 날, `Level`만 다름 | 판 R18 ① |

## 5. 1~30일 판의 낌새 (C2가 글자 그대로 넣는다 — 76)

경로는 `data/commissions/` 아래. 글자 수는 빈칸 포함. "= X"는 같은 일의 사본(D5 · `SAME_HINT_GROUPS`).

| 파일 | 의뢰인 | door_hint | 자 |
|---|---|---|---|
| `first_blood` | 포목상 에밀리오 | 분을 삭이며 장부를 움켜쥐고 있다 | 18 |
| `variants/first_blood_again` | 〃 | = `first_blood` | |
| `feather_cut` | 모자 장인 클라라 | 외상 장부를 들고 발을 동동 구른다 | 19 |
| `variants/feather_cut_again` | 〃 | = `feather_cut` | |
| `throw_match` | 바르톨로의 누이 이네스 | 오라버니 걱정에 손을 비비고 있다 | 18 |
| `spar` | 검술 사범 아고스티노 | 흰 수염을 쓸며 문틀에 기대 있다 | 18 |
| `variants/first_blood_poor` | 품팔이 토마소 | 해진 옷에 동전 몇 닢을 쥐고 있다 | 19 |
| `variants/legs_only` | 무용 교사 오르솔라 | 제자 걱정에 입술을 꼭 다물고 있다 | 19 |
| `variants/throw_bet` | 노름꾼 가스파로 | 판돈 이야기를 낮게 속삭인다 | 15 |
| `variants/first_blood_usurer` | 대금업자 비토리오 | 반지 낀 손으로 돈주머니를 흔든다 | 18 |
| `variants/close_baker` | 제빵사 굴리엘모 | 밀가루 묻은 앞치마로 땀을 훔친다 | 18 |
| `variants/ines_fair` | 이네스 | 눈가가 붉은 채 오라버니를 찾는다 | 18 |
| `variants/ines_topple` | 이네스 | 오라버니 소문에 한숨을 쉬고 있다 | 18 |
| `variants/ines_topple_proud` | 〃 | = `ines_topple` | |
| `variants/court_beehive` | 양봉가 체칠리아 | 법정 서류 뭉치를 품에 안고 있다 | 18 |
| `variants/rival_milliner` | 클라라 | 건너편 가게 쪽을 연신 흘겨본다 | 17 |
| `variants/pair_hatter` | 베아트리체 (+ 굴리엘모) | 두 사람이 문 앞에서 티격태격한다 | 18 |
| `variants/dun_master` | 비토리오 | 차용증을 흔들며 혀를 찬다 | 15 |
| `variants/washer_ledger` | 세탁부 넬라 | 얼룩진 빨래 한 아름을 안고 왔다 | 18 |
| `variants/after_hatter` | 굴리엘모 | 이웃 일로 왔다며 머쓱하게 웃는다 | 19 |
| `variants/after_baker` | 베아트리체 | 광장 소문에 잔뜩 토라져 있다 | 16 |
| `variants/noble_baker` | 젊은 백작 레안드로 | 향수 냄새를 풍기며 장갑을 만진다 | 19 |
| `variants/spice_armband` | 향신료 상인 실비오 | 후추 냄새가 밴 자루를 끌고 왔다 | 18 |
| `variants/return_hatter` | 베아트리체 | 진열대 얘기에 눈썹을 치켜세운다 | 17 |
| `variants/return_baker` | 굴리엘모 | 아이 손을 잡고 문간에 서 있다 | 17 |
| `variants/proxy_challenge` | 건너편 의뢰소 세라피나 | 봉인된 도전장을 든 채 웃고 있다 | 18 |
| `variants/swarm_customs` | 체칠리아 | 벌에 쏘인 손을 감싸 쥐고 있다 | 17 |
| `variants/washer_hand` | 넬라 | 삯 장부를 들고 씩씩거린다 | 14 |
| `variants/customs_boots` | 세관 검사관 코르넬리아 | 제복 차림으로 압수 장부를 넘긴다 | 18 |
| `variants/boar_drive` | 길드장의 아들 마테오 | 축제 깃발을 말아 쥔 채 머뭇거린다 | 19 |
| `variants/dance_beat` | 오르솔라 | 발끝으로 박자를 세며 서성인다 | 16 |
| `variants/bet_falls` | 가스파로 | 새 노름판 이야기에 눈을 빛낸다 | 17 |
| `variants/noble_ledger` | 레안드로 | 구겨진 소문 쪽지를 쥐고 씩씩댄다 | 18 |
| `variants/usurer_hand` | 비토리오 | 밀린 가게 세 장부를 펼쳐 들었다 | 18 |
| `variants/sister_hat` | 이네스 | 오라버니 외상 쪽지를 들고 왔다 | 17 |
| `variants/sister_hat_topple` | 〃 | = `sister_hat` | |
| `variants/sister_hat_fair` | 〃 | = `sister_hat` | |
| `variants/milliner_hold` | 클라라 | 손님 없는 가게 걱정에 한숨짓는다 | 18 |
| `variants/milliner_hold_pre_mask` | 〃 | = `milliner_hold` | |
| `variants/dance_shove` | 오르솔라 | 다친 제자를 데리고 와 서 있다 | 17 |
| `variants/draper_apron` | 에밀리오 | 밀가루 자국 난 비단을 펼쳐 든다 | 18 |
| `variants/draper_silk` | 에밀리오 | 좀 슨 비단 한 필을 들고 왔다 | 17 |
| `variants/bet_head` | 가스파로 | 배당표를 손가락으로 두드린다 | 15 |
| `variants/guild_hat` | 마테오 | 길드 연회 초대장을 쥐고 있다 | 16 |
| `variants/count_toll` | 레안드로 | 포도주 얼룩진 망토를 털고 있다 | 17 |
| `variants/hive_pipe` | 체칠리아 | 매캐한 연기 냄새를 풍긴다 | 14 |
| `variants/dance_booth` | 오르솔라 | 장터 천막 쪽을 노려보고 있다 | 16 |
| `variants/clara_mask` | 클라라 | 가게 계단의 소란에 지쳐 보인다 | 17 |
| `variants/draper_apron_s1_kept` | 에밀리오 | 비단 값을 받았다며 웃는 낯이다 | 17 |
| `variants/draper_apron_s1_failed` | 에밀리오 | 비단 값 얘기에 언짢은 낯이다 | 16 |
| `variants/usurer_hand_s1_done` | 비토리오 | 셈을 끝낸 장부를 겨드랑이에 꼈다 | 18 |
| `variants/legs_only_s1_kept` | 오르솔라 | 광장 조장 이야기에 눈살을 찌푸린다 | 19 |
| `variants/legs_only_s1_failed` | 오르솔라 | 브루노 이야기에 고개를 젓는다 | 16 |
| `variants/throw_match_s1_kept` | 이네스 | 한결 편해진 낯으로 서 있다 | 15 |
| `variants/throw_match_s1_failed` | 이네스 | 오라버니 결투장 뭉치를 들고 왔다 | 18 |
| `variants/dance_shove_s1_done` | 오르솔라 | 도장 소식을 전하려 들떠 있다 | 16 |
| `variants/sister_hat_s1_kept` | 이네스 | 오라버니 일로 조금 밝아진 낯이다 | 19 |
| `variants/sister_hat_s1_failed` | 이네스 | 불어난 외상 쪽지를 세고 있다 | 16 |
| `variants/first_blood_usurer_s1_kept` | 비토리오 | 또 그 멋쟁이 얘기에 혀를 찬다 | 17 |
| `variants/first_blood_usurer_s1_failed` | 비토리오 | 멋쟁이 소문에 눈을 가늘게 뜬다 | 17 |
| `variants/throw_bet_s1_kept` | 가스파로 | 새 배당 소문에 들떠 있다 | 14 |
| `variants/throw_bet_s1_failed` | 가스파로 | 그 녀석 소문에 판돈을 다시 센다 | 18 |
| `variants/clara_mask_s1_kept` | 클라라 | 손님이 늘었다며 들뜬 낯이다 | 15 |
| `variants/clara_mask_s1_failed` | 클라라 | 더 커진 소란에 지친 기색이다 | 16 |
| `chains/dojo_1` | 아고스티노 | 빼앗긴 도장 열쇠를 만지작거린다 | 17 |
| `chains/dojo_2` | 오르솔라 | 도장 마루 이야기에 눈을 흘긴다 | 17 |
| `chains/dojo_3` | 비토리오 | 빚 문서와 시합 벽보를 함께 들었다 | 19 |
| `chains/fathers_sword_1` | 이네스 | 전당표 한 장을 꼭 쥐고 있다 | 16 |
| `chains/fathers_sword_2` | 가스파로 | 남의 몫이 걸린 판이라며 웃는다 | 18 |
| `chains/fathers_sword_3` | 가스파로 | 결투장 한 장을 흔들어 보인다 | 16 |
| `chains/carnival_1` | 가면 공방 주인 피포 | 사육제 종이꽃을 단 채 서성인다 | 17 |
| `chains/carnival_2` | 피포 | 무언가 털어놓을 듯 망설인다 | 15 |
| `chains/carnival_3` | 피포 | 사육제 마지막 날이라며 서두른다 | 18 |
| `story/sheath_adele` | 니노의 누이 아델레 | 동생 일로 창백하게 서 있다 | 15 |
| `story/hearing_anselmo` | 길드장 안셀모 | 길드 문장이 찍힌 서류를 들었다 | 17 |
| `story/market_silvio` | 실비오 | 사프란 물이 든 손끝을 감춘다 | 16 |

- 글을 지을 때 본 것: 사연의 첫 문단(의뢰인이 무엇 때문에 왔나)만 겉모습으로 옮기고, 조건 · 부위 · 수 · 상대의 버릇은 쓰지 않았다. 져 주기 판(`throw_match` · `throw_bet` · `after_baker`)도 "지는 일"을 말하지 않는다 — 가스파로의 판 다섯(`throw_bet` · `bet_falls` · `bet_head` · `fathers_sword_2` · `_3`)은 모두 노름 이야기라 종류가 갈리지 않는다.
- 글자 수는 손으로 센 값이다 — T621이 기계로 다시 센다(20 넘으면 실패 — 그 줄만 메인이 줄인다).

## 위험

- **W1 띠가 빠듯하다**(단추까지 4px): 장 눈 판정 ①. 걸리면 `CARD_H` 62 · y 513으로 — 말풍선은 안 옮긴다.
- **W2 12pt 글이 작다**: 판정 ③. 걸리면 넘침 기준을 칸 셋으로(카드 폭 270, 글 13pt) — 값 몇 개.
- **W3 UI DIFF가 많아 엉뚱한 바뀜을 가린다**: C1 확인의 "DIFF는 `counter-` · 도움말 · 카운터 바탕 장 넷뿐"을 메인이 hash 줄로 센다.
- **W4 Full 고름**(`commission.gd`): C1의 check가 길다 — `PARTIAL`이면 같은 명령으로 이어 간다.
- **W5 낌새가 종류를 흘린다**: D4의 낱말 막기는 글자만 본다. design 검토가 5절 표를 읽고, 판 R18 ①이 사람의 답으로 본다.
- **W6 스토리 갈래와 합칠 때**: 76 파일에 한 줄씩 — `client_name` 바로 아래라 그쪽이 같은 줄을 고쳤을 때만 부딪힌다("스토리 갈래에 알릴 파일").

## 다음 덧계획에 넘기는 것

- **R13i**(1~30일 다시 깔기): 새로 1~30일에 들이는 판 · 새 머리 날 16 · 20 · 28로 옮기는 판은 **낌새를 함께**(T621이 실패로 문다 — 글은 그 계획의 표에 D4 규칙대로). 꼬리 `tail_2` · `_6` · `_7`이 1~30일에서 빠지면 S1 사본 열여섯이 집합에서 빠진다(글은 남겨 둠 — 31일 뒤 INFO가 준다). 걷기의 "문밖을 보고 평범한 앞 손님을 돌려보내는 경로"는 `DayState.waiting_guests()` · `reachable_waiting()`을 쓴다(D2 — 새 셈을 짓지 않는다).
- **R13j**(편 고르기): 새 짝 손님은 2칸 카드 — 목록 쪽에 낌새, 짝 쪽은 셈 밖(D5). UI 장은 `counter-door-pair` 꼴을 빌린다.
- **R13k**(가산 · 첫 닿음): 낌새는 건드리지 않는다. `sister_hat` · `feather_cut`의 사연을 고쳐도 낌새는 그대로(사본 같은 값 — T598).
- **R13m**(점검): 판 R18 ① 물음(D9)과 장 넷(`docs/reports/boards/R18/`) · 덧물음(흐림이 읽혔나). 규칙 문서 · CLAUDE.md 4장의 필드 요약에 "낌새". BACKLOG에 남기는 것: 31일 뒤 판의 낌새(뼈대 세션) · `Level`의 답을 `DEFAULT_LEVEL`로(판 R18 뒤 R13r).

## 스토리 갈래에 알릴 파일 (HANDOFF 스토리 알림 블록에 메인이 옮긴다)

| 파일 | 이쪽이 고친 것 | 그쪽이 할 것 |
|---|---|---|
| `scripts/commission/commission.gd` | `door_hint` 칸(`client_name` 뒤) | 합칠 때 그대로 |
| `scripts/economy/day_state.gd` · `scripts/commission/counter.gd` · `scripts/commission/door_strip.gd`(새) · `scripts/ui/help_book.gd` | 읽기 함수 둘 · 띠 · 도움말 한 줄 | 그쪽 `help_book.gd`에 줄이 늘었으면 줄 단위로 |
| `data/commissions/chains/` 아홉(dojo · fathers_sword · carnival 1~3) · `story/` 셋(sheath_adele · hearing_anselmo · market_silvio) · `variants/*_s1_*` 열여섯 · 그 밖 5절 표 | `client_name` 아래 `door_hint` 한 줄 | 같은 파일을 고쳤으면 줄 단위로. 2막 판 · 31일 뒤 판도 낌새를 쓸 수 있다(D4 — 그쪽 새 판은 INFO 수만 늘어 실패는 안 함). 그쪽이 1~30일 날 파일에 판을 더하면 T621이 그 판의 낌새를 요구한다 |
| `tests/regulars_tests.gd`(T598 줄) · `tests/door_preview_tests.gd`(새) · `tests/run_tests.gd` · `tests/impact.psd1` · `tests/ui_shots.gd` | 시험 · 장 | 합칠 때 줄 단위로, 합친 뒤 check 한 번(UI는 `counter-` DIFF가 정상) |

알릴 글 초안: "R13h가 카운터에 문밖 줄(기다리는 손님의 얼굴 · 이름 · 낌새 한 줄)을 세웠다. 새 칸 `Commission.door_hint` — 보이는 모습 8~20자 · 끝 '다' · 조건 · 부위 낱말 금지(T621). 1~30일 판 76에 글이 있고 31일 뒤는 INFO로 빈 수만 센다. 합치면 2막 판도 이 칸을 쓸 수 있고, 걷기 골든 · 이벤트 골든은 바뀌지 않는다."

## 사용자 결정 필요

없음(이 계획 안에서). 보이는 정도(얼굴만 ~ + 조건 종류)는 판 R18 ①에서 묻는다 — 답에 따라 `DoorStrip.DEFAULT_LEVEL` 한 줄과 T621의 쓰임(FACE · NAME이면 낌새 글이 화면에 안 나와 T621을 INFO로 내릴지)이 달라진다(R13r).
