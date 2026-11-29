# 계획 063: 도움말 화면 다시 짜기 — 쪽으로 나누고 내용을 고른다

- 버전: v2 (2026-11-30. v1의 1회차 검토 — 디자인 APPROVE, 기술 REVISE T1 · T2 · T3와 비차단을 반영. 끝의 "검토 대응")
- 개발 단계: 9장의 단계와 별개(062의 U3에 대한 사용자 답 — "미룬 것 정리"의 이어짐). 새 규칙 · 새 콘텐츠 0.
- 가지: `stage6-content`(끝 `b49a77a`). 번호: 결정 1520~(062가 1449까지, 규칙 세션 R04 1450~1477 · R05a 1480~1519 — 실행 전에 두 나무 `C:\godot\bravi` · `C:\godot\bravi-r02b`의 `docs/DECISIONS.md`를 Grep), 테스트 T229 · T230(T225는 R02c가 비워 둠, 규칙 세션은 T340대).
- 위임: **없다.** 화면의 꼴과 내용의 가름은 사용자가 정한다(6절 U1 · U2 — 막는 물음). 1부가 고를 장을 만들고, 2부는 답 뒤에만 간다.

## 1. 근거

- 사용자 지시(2026-11-30, 062 U3의 답): "판을 가시성이 높아지게 만들거야. 그렇게 하기 위해선 정리와 공간 배분이 중요해. 따라서 도움말을 여러 페이지에 나눠서 만들면 좋을거 같아. 아니면 스크롤해서 내릴 수 있게 하던지. 그 과정에서 필요한 내용을 늘리거나 줄이는것도 괜찮아."
- 062 결정 1449a · BACKLOG 062-1: `helpfit,help,634,634,650,636,0,620` — 판 바닥 650 > `HELP_RECT` 바닥 620, "돌아간다" 위 636을 14px 덮는다. 지금 `$knownFit = @('help:helpfit')`. 결정 1444: 판정을 느슨하게 하지 않는다.
- 지금의 도움말(`scripts/title.gd`): `HELP_RECT` Rect2(140, 60, 1000, 560), 글 18, 묶음 다섯 — `DuelHud.help_text(바르톨로, 레이피어)`의 네 줄(조작 여섯 · 공방 일곱 · 2칸 부위 둘 · 선공 둘)과 `HELP_GUIDE` 셋. 열 때마다 새로 짓는다(결정 521 — 바꾼 키가 반영된다). F1 디버그는 뺀다(결정 906). 상대별 막는 법은 연습 화면이 싣고 도움말은 길만 가리킨다(결정 791). 결투 화면에는 조작 안내가 없다(결정 323, CLAUDE.md 5장 "결투의 조작 안내는 여기서만 본다").
- 코드에서 읽은 것(기술 검토가 확인):
  - `DuelHud.help_text`를 부르는 게임 코드는 `title.gd:142` 하나다(결투 · 연습은 부르지 않는다. 연습의 막는 법은 `scripts/commission/commission_select.gd`의 다른 `help_text`). 테스트 열넷이 `DuelHud.help_text`를 직접 본다 — **063은 `duel_hud.gd`를 한 줄도 고치지 않는다**(그 테스트들과 규칙 세션의 파일을 그대로 둔다).
  - `HELP_BIND`가 `" ·밀착은 …"`(가운뎃점 뒤 띄어쓰기 없음)라 `split(" · ")`가 앞 항목에 붙인다: 지금 화면의 공방 묶음 마지막 줄이 "밀착에서 맞으면 자세 2칸 ·밀착은 엉킴이 차면 밀려난다 — …" 한 줄이다(실제 결함). 063은 쪼개는 쪽에서 받는다(작업 1), 상수 고침은 BACKLOG 063-1.
  - `Title.help_groups()` · `help_groups_for()`를 보는 테스트: T160 · T197(묶음 수와 차례를 박음), `manuscript_tests`(정적 높이 셈 — 실제로는 넘쳤는데 통과했다: 셈이 틀린 그물), `part_effect_tests` (라)(F1 없음 + 같은 정적 높이 셈), `opening_chance_tests`("틈을 안 줄 때가 있다" 있음), `pattern_cell_tests`("번호 차례대로" · "고리가 뜬 칸" 있음), `controls_tests` `_check_help`(열린 화면 전체 글에 "좌클릭 공격", 키를 J로 바꿔 다시 열면 "J 공격", `HelpScreen` 하나).
  - 탭의 선례: `scripts/ui/settings_screen.gd`(결정 502) — 탭 줄(`ButtonGroup`, 토글, `Tab<Key>`), 몸(`TabBody`)은 탭을 고를 때마다 비우고 다시 짓는다, 닫기 `SettingsClose` (540, 636, 200×54)에 첫 초점, Esc(`ui_cancel`) · 닫기에서 `closed` 신호 후 떼고 `queue_free`, 덮개는 `MOUSE_FILTER_STOP`(결정 314).
  - 저장소에 `ScrollContainer`를 쓰는 화면이 없다. 테마에 스크롤 막대의 꼴이 없다(슬라이더도 033b 뒤로 코드가 덮는다 — `_style_slider`).
  - 글 크기 기준(STYLE_SPEC 4부): 본문 20 · 보조 18 · 설명 16, 패널 안 여백 좌우 22 · 위아래 16, 버튼 최소 160×42.

## 2. 목표와 범위

1. **1부(고를 장)**: 쪽 나눔의 내용 표(`help_book.gd`)와 두 꼴을 다 지을 수 있는 화면 스크립트(`help_screen.gd`)를 만들고, 게임에는 아직 걸지 않은 채 헤드리스 아닌 찍기로 **목업 여덟 장**을 낸다. 게임의 화면은 한 픽셀도 다르지 않다(UI 83장 해시 같음). 메인이 장을 띄워 U1(꼴) · U2(내용)를 묻는다.
2. **2부(답 뒤)**: 고른 꼴을 처음 화면에 걸고, 고르지 않은 꼴과 목업 도구를 걷고, 테스트 · UI 찍기 · 넘침 판정을 새 꼴에 맞춘다. `$knownFit`에서 `help:helpfit`을 빼고 **쪽마다** 판 안에 든다.

확인할 결과: 도움말의 모든 쪽이 1280×720의 정해진 판(바닥 620, 버튼 위 636) 안에 글 20으로 들고, 키를 바꾸면 조작 쪽이 따라가고, 마우스 · 키보드(초점 테두리 · Enter · Esc)로 쪽을 넘기고 닫는다.

범위 밖: 결투 중의 F1 디버그, 연습 화면의 "막는 법", `duel_hud.gd`(상수 · `help_text` · `heavy_parts`), 결투 화면에 안내를 띄우는 일(BACKLOG 062-2), 그림 · 소리. 고친 글이 규칙과 어긋나지 않는지는 이 계획이 지키지만, 규칙 자체는 바꾸지 않는다.

## 3. 설계 결정

- **D1 (1520) 꼴의 권고는 "가 — 쪽 탭"이다.** 견줌:

  | | 가. 쪽 탭(설정 화면의 꼴) | 나. 스크롤 한 판 | 다. 탭 + 쪽 안 스크롤 |
  |---|---|---|---|
  | 가시성 | 한 쪽이 한눈에 든다 · 쪽 이름이 목차다 | 한 줄로 이어 읽지만 판 아래는 늘 숨는다 | 가와 같음(넘칠 때만 막대) |
  | 선례 · 꼴 | 설정 화면과 같은 탭 줄 · 같은 버튼 · 같은 닫기 | 저장소에 처음. 스크롤 막대의 그린 꼴을 새로 지어야 한다(7장) | 둘 다 |
  | 입력 | 클릭 · 초점 이동 + Enter/Space · Esc — 다 있는 길 | 휠 · PageUp/Down을 더 받아야 하고 초점이 글에 가지 않는다 | 둘 다 |
  | 넘침 판정 | 쪽마다 062의 `helpfit` 그대로 | "판 바닥 ≤ 620"만 남고 글의 양에 울타리가 없다 | 넘침을 막대가 숨긴다 |
  | 늘어날 때 | 쪽을 더하거나 쪽 안을 줄인다(울타리가 정리를 강제) | 끝없이 길어질 수 있다 | 같음 |

  까닭: 사용자의 목표가 "정리와 공간 배분"이고, 쪽마다 판 안에 든다는 울타리가 그 정리를 테스트로 지킨다. 되돌리기 쉽다(내용 표가 꼴과 갈려 있어 나 · 다로 바꿔도 글은 그대로).
- **D2 (1521) 내용과 화면을 가른다.** `scripts/ui/help_book.gd`(내용 — 정적 함수와 상수 표, `class_name` 없음, 쓰는 곳마다 `const HelpBook := preload("res://scripts/ui/help_book.gd")`)와 `scripts/ui/help_screen.gd`(덮개 화면, **`class_name HelpOverlay`** — 선례 셋 `SettingsScreen` · `PauseMenu` · `QuitConfirm`과 같은 꼴. 이름은 Grep으로 비어 있음을 확인했다). 노드 이름은 `HelpScreen` 그대로다(테스트가 찾는다 — 클래스 이름과 따로 선다). `static func open(parent: Control, form := &"tabs") -> HelpOverlay`가 `HelpOverlay.new()`로 짓고 `form`을 넣은 뒤 붙인다. 부르는 쪽은 `var screen := HelpOverlay.open(self)` → `screen.closed.connect(…)`(설정의 `_show_settings`와 똑같이). class_name이 없으면 반환이 `Control`로 잡혀 `closed`가 파스 오류다(기술 T3).
  - **1부의 "UI 83장 해시 그대로"는 class_name과 함께 선다**: 새 class_name은 `.godot/global_script_class_cache.cfg`에 이름 한 줄을 더할 뿐, 83장을 짓는 씬 · 스크립트(`title.gd` 포함) 어느 것도 그 이름을 부르지 않으니 지어지는 노드와 그림이 같다. 다만 캐시가 갱신된 뒤에 찍어야 목업이 그 이름을 읽는다 — 그래서 V1의 "뒤" 찍기는 가져오기를 겸하는 `verify.ps1` **다음에** `-SkipImport`로 돈다(작업 순서 그대로). 바탕은 코드 앞의 `verify.ps1` 다음에 찍으므로 두 찍기 모두 "가져오기 직후의 첫 찍기"가 아니다(결정 1441b). 같지 않으면 class_name 탓인지를 가리려고 그 장의 목록을 보고 멈춘다.
- **D3 (1522) 글은 `.tres`가 아니라 스크립트의 상수 표다(사용자에게 묻지 않는 기술 선택).** 까닭: ① 조작 쪽의 글은 바꾼 키 이름을 끼워 넣는다(`{attack}` 등 — 결정 521), ② 규칙의 줄은 상대 · 무기 데이터에서 `DuelHud.help_text`가 짓는 것을 그대로 받아 쪽으로 나눈다(장치를 끈 상대에게 틀린 안내를 하지 않는 결정 377의 길을 잇는다), ③ 도움말은 의뢰 · 상대처럼 파일을 더해 느는 콘텐츠가 아니다(원칙 5의 대상 밖). 테스트는 상수를 바로 읽는다. 되돌리기 쉽다(표를 Resource로 옮기는 일은 기계적이다).
- **D4 (1523) 손으로 쓴 줄에는 게임의 값(초 · 칸 · 점 · 확률)을 적지 않는다.** 값이 있는 줄은 데이터에서 짓는 줄(`DuelHud.help_text`가 내는 "자세 2칸", "(한 판에 한 번)" 등)만이다. 까닭: 값이 바뀌어도 도움말이 거짓말하지 않는다(061이 제한 시간을 90 → 150으로 바꾼 일이 그 예). T229가 손 줄에 아라비아 숫자가 없음을 본다("여드레째" 같은 날의 말과 키 이름 "F11"은 값이 아니다 — 잴 때 `replace("F11", "")`로 키 이름을 지운 뒤 `RegEx "\\d"`로 잰다).
- **D5 (1524) 데이터 줄의 출처는 하루의 두 상대다.** 바르톨로(`opponent_01.tres`, 지금처럼 전부)와 브루노(`opponent_02.tres` — 1일차 오르솔라의 상대. **상대 읽기 쪽으로 가는 줄 가운데 바르톨로에 없는 것만**, 지금은 휩쓸기 한 줄). 무기는 레이피어. 셋 다 지금처럼 `DuelScene`의 경로 상수와 `opponent_02`의 경로 한 줄.
- **D6 (1525) 데이터 줄은 길잡이 표(`_routes()`)로 쪽에 간다.** `DuelHud.help_text(상대, false, false, 무기)`의 **둘째 줄부터**(첫 줄 — 조작 — 은 손 줄이 대신한다)를 정규식 `" ·\\s?"`로 쪼갠다(`HELP_BIND`의 붙은 가운데점까지 갈라진다. 낱말 사이의 "팔·손"은 앞에 띄어쓰기가 없어 갈리지 않는다). **선공 줄도 쪼갠다** — `HELP_LUNGE`(`duel_hud.gd:17`) 안의 " · " 때문에 "…런지(한 판에 한 번)"과 "예비 동작 중에는 뛰어들지 않는다" 두 항목이 되고, 둘째에도 길이 있다(아래 표). 각 항목은 표의 첫 맞는 길로 간다; **맞는 길이 없는 항목이 하나라도 있으면 T229가 실패한다**(규칙 세션이 `help_text`에 줄을 더하면 합칠 때 길을 하나 더한다 — 조용히 잘못된 쪽에 서지 않게). 열쇠는 `DuelHud` 상수에서 짓는다: ① `trim_prefix("\n")`(`HELP_SECOND`가 `"\n빈틈이 …"`로 시작한다 — `:70`) ② 앞의 `" · "` · `" ·"`를 벗긴다 ③ 형식 문자열은 첫 `%` 앞까지. 길:

  | 쪽 | 맞춤 | 열쇠 |
  |---|---|---|
  | 자세와 빈틈 | 시작 | `HELP_SECOND`(①②를 거친 것), `HELP_OPENING`의 `%` 앞 |
  | 간격과 부위 | 시작 | "밀착에서 맞으면"(`help_text` 171행의 글), `HELP_BIND` · `HELP_LUNGE` · `HELP_PART`, `HEAD_HELP_BIG` · `HEAD_HELP_PARRY`, **`HELP_LUNGE.get_slice(" · ", 1)`**("예비 동작 중에는 뛰어들지 않는다") |
  | 간격과 부위 | 정규식 | `^\d+칸:`(셋째 줄의 부위 칸) |
  | 상대 읽기 | 포함 | "막기를 뗐다 다시 올려야"(올려 막기 — 앞에 공격 이름이 붙는다) |
  | 상대 읽기 | 시작 | `HELP_CHAIN` · `HELP_SWEEP` · `HELP_FEINT` · `HELP_HEIGHT` · `HELP_DIVE` · `HELP_WITHDRAW` · `HELP_COVER` · `HELP_MEET` |

  같은 글의 항목은 한 번만 싣는다(바르톨로 · 브루노의 겹침).
- **D7 (1526) 판은 넓히고 바닥은 그대로다.** `HELP_RECT` Rect2(140, 60, 1000, 560) → **Rect2(100, 40, 1080, 580)**(바닥 620 그대로, 안쪽 폭 1036). 까닭: 탭 여섯 × 160 + 사이 10 × 5 = 1010이 안쪽 1036에 든다(지금 폭 956에는 안 든다). 닫기 "돌아간다"는 (540, 636, 200×54) 그대로(설정과 같은 자리).
- **D8 (1527) 쪽의 꼴**: 머리 "도움말"(제목 글꼴 28) → 탭 줄(`HelpTabRow`, 버튼 `HelpTab<Key>` 160×44 · 글 20 · 토글 · `ButtonGroup`) → 몸(`HelpBody`, VBox 사이 8). 몸은 쪽의 절마다 `Ui.add_panel_head`(붉은 20 · 밑줄)와 항목마다 `Ui.add_wrapped(…, 20)`의 "· 항목". **글은 20(본문 단계)** — 지금의 18보다 크다(가시성). 쪽을 고를 때마다 몸을 비우고 다시 짓는다(설정의 꼴). 열 때는 늘 첫 쪽(조작) · 첫 초점은 "돌아간다"(Space · Enter가 아래 버튼을 누르지 않게 — 지금 그대로). 닫으면(버튼 · Esc) `closed`를 내고 떼고 `queue_free`; 처음 화면은 `closed`에 "도움말" 버튼의 초점을 잇는다. 열 때마다 새로 짓는다(결정 521).
- **D9 (1528) 쪽이 넘치면 글을 줄인다.** 1부의 목업 찍기가 쪽마다 넘침을 수로 잰다(`mockfit` — 넘친 쪽도 줄을 내고 `RESULT`에 그 쪽과 넘친 px를 적는다). 넘치는 쪽은 ① 낱말을 줄이고 ② 그래도 넘치면 절 하나를 덜 찬 쪽으로 옮긴다. 글 크기를 줄이거나 판을 키우거나 일곱째 탭을 더하지 않는다(7 × 160 + 60 = 1120 > 1036 — 폭에 들지 않는다). ③ 옮길 곳이 없어 **줄을 빼야 하면 메인이 대신 고르지 않는다** — 뺄 후보와 그 쪽의 넘친 px를 U2의 표에 행으로 올려 묻고, 그 쪽은 넘친 채로 판에 낸다. 어림 셈(글 20 · 항목마다 Label · 사이 8)으로는 "상대 읽기"가 몸 높이 약 436px을 넘을 수 있다. 고친 것(①②)은 메인이 보고에 적는다.

## 4. 쪽 나눔과 글의 초안

쪽 여섯(열쇠 · 탭 글): `controls` 조작 · `posture` 자세와 빈틈 · `range` 간격과 부위 · `read` 상대 읽기 · `work` 의뢰 · `shop` 하루와 가게. **[데이터]**는 D6의 길로 오는 줄, 나머지는 손 줄(초안 — 메인이 1부에서 넘침에 맞춰 다듬고 U2로 사용자에게 보인다). `{attack}` · `{guard}` · `{forward}` · `{back}`은 `Controls.help_name`.

- **조작** — 절 "손": `{attack} 공격 — 지금 조준으로 친다` · `마우스 위치가 칼의 방향(왼쪽 베기 · 찌르기 · 오른쪽 베기)과 높이(위 · 가운데 · 아래)를 고른다` · `{guard} 막기 — 누르고 있는 동안 막고, 누른 채 옮기면 막는 칸이 따라간다` · `패리 — 막기를 떼고 있다가 고리가 띠에 들어올 때 새로 누른다` · `{forward}/{back} 간격 한 걸음 — 멀리 · 교전 · 밀착` · `Esc 멈춤(창을 떠나도 멈춘다) · F11 전체 화면 · R 다시 하기(연습 결투에서만)` · `키와 버튼은 설정의 조작 탭에서 바꾼다` (+ 빈 동작이 있으면 `DuelHud.empty_note(DuelHud.HELP_EMPTY)`를 벗긴 줄). 절 "어디를 노리나": `윗줄 — 찌르기는 머리, 칼 쪽 베기는 칼 든 손, 반대쪽 베기는 머리` · `가운뎃줄 — 칼 쪽 베기는 칼 든 팔, 나머지는 몸통 · 아랫줄은 다리` · `모자를 쓴 상대는 윗줄의 두 베기가 모자다 · 노린 곳의 이름은 결투 화면의 조준 칸에 뜬다`.
- **자세와 빈틈** — 절 "자세": `양쪽은 자세 칸을 가진다 — 자세가 남은 쪽을 치면 스침이고 자세만 깎인다` · `상대의 자세가 다하면 무너진다(보라) — 그때 넣은 칼이 유효타다. 놓치면 자세를 조금 되찾고 일어난다` · `내 자세가 다한 채 맞으면 진다` · `시간이 다하면 판이 끝난다`. 절 "빈틈": `내 칼은 상대가 친 뒤 칼을 거두는 동안(빈틈 — 파랗게 보인다)과 무너졌을 때만 닿고, 한 빈틈에 한 번이다` · `막거나 패리하면 빈틈이 열린다 — 패리가 더 잘 연다` · [데이터] `막아도 틈을 안 줄 때가 있다(낮은 소리)` · [데이터] `빈틈이 아닐 때 공격하면 상대가 자세를 되찾는다`.
- **간격과 부위** — 절 "간격": `멀리에서는 런지 말고 아무것도 닿지 않는다 · 교전이 기본 거리다` · `밀착에서는 양쪽의 예비 동작이 짧아진다` · [데이터] `밀착에서 맞으면 자세 2칸` · [데이터] `밀착은 엉킴이 차면 밀려난다 — 차기 전에 먼저 물러난다(S)`. 절 "부위": `스치면 깎이는 자세가 부위마다 다르다` · [데이터] `2칸: …` · [데이터] `머리는 큰 공격 뒤 잠깐만 닿는다` · [데이터] `팔을 스치면 …`. 절 "선공": [데이터] `방심한 상대(칼끝을 내린다)에게는 물러나(S) 멀리에서 좌클릭 — 런지(한 판에 한 번)` · [데이터] `예비 동작 중에는 뛰어들지 않는다`(D6 — `HELP_LUNGE`가 두 항목으로 갈린다).
- **상대 읽기** — 절 "예비 동작": `상대는 치기 전에 늘 같은 예비 동작을 크게 보인다 — 빨리 누르기보다 보고 맞춘다` · `예비 동작이 시작될 때 칠 자리마다 번호 고리가 뜬다 — 그때 다 보인다` · [데이터] `고리가 뜬 칸(방향과 높이)에 마우스를 두고 막는다` · `타격이 오는 칸에 테두리가 서고, 맞게 막고 있으면 초록이다` · [데이터] `큰 베기는 막기를 뗐다 다시 올려야 받아낸다` · [데이터] `이어 치기는 …` · [데이터, 브루노] `휩쓸기는 …` · `위의 글자가 공격의 이름과 칸을, 그 곁의 귀띔이 할 일을 알린다`. 절 "처음 보는 것": `처음 보는 고리나 표지는 그 상대의 검술이다 — 연습에서 그 상대를 고르면 막는 법이 보인다`(지금 `HELP_GUIDE` 첫 줄을 고쳐 씀) · `의뢰인의 사연이 상대의 버릇을 귀띔한다` · `날이 가면 상대의 검술이 오른다 — 카운터의 "상대:" 줄이 단을 알린다`.
- **의뢰** — 절 "조건": `이기는 것보다 부탁대로 치르는 것이 값이다 — 조건을 채운 만큼 보수와 팁을 받는다` · `첫 피 — 머리 말고 아무 곳에 유효타 하나` · `부위 — 그 부위에 유효타. 다른 곳의 유효타는 깎인다(스침까지 보는 일은 조건 글이 말한다)` · `져 주기 — 지되, 일부러 지는 티(치지 않기 · 막지 않기)를 덜 낸다` · `대련 — 스치기만으로 몇 번 무너뜨린다. 무너진 상대를 치면 그르친다` · `받아 주기 — 정한 만큼 받아낸 뒤에 이긴다. 먼저 댄 칼은 깎인다`. 절 "접수": `값을 올려 부르면 보수가 오르지만 흠 없이 해내야 다 받는다 — 거절당하면 팁이 준다. 대가는 누르기 전에 보인다` · `돌려보내도 평판은 움직이지 않는다` · `둘이 함께 온 손님은 다른 쪽 말도 듣고 한쪽 편을 든다`(지금 `HELP_GUIDE` 둘째 줄).
- **하루와 가게** — 절 "하루": `하루에 치를 결투는 정해져 있다 — 다 치르면 남은 손님은 돌아간다` · `평판의 별이 다음 날의 손님 수와 기본 보수를 바꾼다 — 카운터의 소문 줄이 오를 일인지 깎일 일인지 알린다` · `유효타를 맞고 진 판은 치료비와 그날 남은 결투 하나를 가져간다 — 걸리는 판이면 "맡는다" 아래 줄이 미리 알린다` · `이야기가 있는 손님은 돌려보내도 다른 날 다시 올 때가 있다 — 카운터가 알린다` · `여드레째부터는 낯익은 얼굴이 다른 부탁을 들고 온다`(지금 `HELP_GUIDE` 셋째 줄 — T197). 절 "가게": `폐점에서 장부(임대료 · 치료비)를 본 뒤 가게에서 물건을 산다 — 효과는 다음 날부터` · `폐점에 들어설 때와 물건을 살 때 다음 날 아침이 남는다 — 하루 중에 그만두면 그날 아침부터 다시 한다`.

### 늘릴 것 · 줄일 것 (U2의 표 — 권고 열)

| # | 무엇 | 지금 | 권고 | 까닭 |
|---|---|---|---|---|
| N1 | 조준 표(어디를 노리나) | 없음 | 넣는다 | 부위 의뢰의 바탕이다. 조준 칸이 이름을 보이니 짧게 |
| N2 | 자세 · 스침 · 무너짐 · 유효타 | 없음 | 넣는다 | 의뢰가 스침과 유효타를 가른다 — 모르면 첫 의뢰를 못 읽는다 |
| N3 | 빈틈의 뜻(거두는 동안 · 한 번 · 파랑 · 패리가 더 잘 연다) | "틈을 안 줄 때"만 | 넣는다 | 확률의 수와 "날마다 덜 열림"은 넣지 않는다(지킴) |
| N4 | 간격 셋의 뜻 | 밀착의 둘만 | 넣는다 | |
| N5 | 예비 동작 · 번호 고리 · 칸 테두리 · 글자와 귀띔 | 높이 한 줄 | 넣는다 | 원칙 4 — 무엇을 보라는지는 알리고, 상대의 수는 알리지 않는다 |
| N6 | 휩쓸기 한 줄(브루노 — 1일차) | 없음 | 넣는다 | 첫날 만나는 수다. 오르솔라의 사연도 귀띔한다 |
| N7 | 의뢰의 조건 다섯 갈래 한 줄씩 | 없음 | 넣는다 | "주문 = 결투 조건"(원칙 2)의 안내. 수는 적지 않는다(D4) |
| N8 | 흥정 · 돌려보내기 · 둘이 함께 | 둘이 함께만 | 넣는다 | |
| N9 | 평판 · 부상 · 폐점 · 저장 · 이야기 손님 | 여드레째만 | 넣는다 | 부상은 R03 때 도움말을 고치지 않았다 |
| N10 | F11 · 키 바꾸는 길 | 빈 동작일 때만 | 넣는다 | 설정 화면의 길을 가리킨다 |
| N11 | 고유 검술의 표지 이름(점선 고리 · 꺾쇠 · 송곳 줄 · 과녁 틀 · 박자 막대) | 없음 | **넣지 않는다** | 결정 791(도움말은 길만), 처음 만나는 상대를 사연과 표지로 읽는 맛. "처음 보는 표지는 연습에서" 한 줄이 대신한다. 넣는다면 이름과 뜻만, 막는 법 없이 |
| N12 | 무장 해제 | 없음 | 넣지 않는다 | 지금은 연습에만 선다(결정 1466). 하루에 앉히는 계획이 넣는다 |
| K1 | 확률의 수 · 날마다 덜 열림 · 조준이 닿는지 · 상대별 막는 법 | 없음 | 넣지 않는다(고를 것 아님) | 기존 결정(3장 빈틈의 확률 · 부위별 반격 · 791) |
| C1 | F1 디버그 | 뺐음 | 그대로 뺀다 | 결정 906 |
| C2 | "R 다시 하기" | 그대로 | "(연습 결투에서만)"을 붙인다 | 하루의 결투에서는 안 된다 |
| C3 | "밀착에서 맞으면 자세 2칸 ·밀착은 엉킴…" 한 줄 | 붙어 있음 | 두 줄로 | D6 |
| C4 | "2칸: 칼 든 팔·칼 든 손·머리" | 뜻 없이 | 앞에 "스치면 깎이는 자세가 부위마다 다르다" | |
| C5 | `HELP_GUIDE` 셋 · 공방 일곱 줄의 한 묶음 | 한 판 | 제 쪽으로 흩는다 | 정리와 공간 배분 |

## 5. 작업 목록

### 0. 겹침 확인 (메인, Godot 없음)

- 규칙 세션 나무(`C:\godot\bravi-r02b`)에서 `git diff stage6-content -- scripts/title.gd scripts/duel/duel_hud.gd tests/ui_shots.gd tests/run_ui_shots.ps1 tests/week_tests.gd tests/week2_frame_tests.gd tests/manuscript_tests.gd tests/part_effect_tests.gd tests/controls_tests.gd`를 본다. `duel_hud.gd`의 `help_text`가 줄을 더하면(예: 버릇의 안내) D6의 길 표에 그 열쇠를 1부에서 미리 넣는다. UI 찍기에 장을 더하면 합칠 때의 `$count`를 적어 둔다.
- 완료 확인: 보고에 겹침 유무 한 줄.

### 1부 — 고를 장

**1. `scripts/ui/help_book.gd` (새, 내용)**
- 상수 `PAGES: Array` = `[[&"controls", "조작"], [&"posture", "자세와 빈틈"], [&"range", "간격과 부위"], [&"read", "상대 읽기"], [&"work", "의뢰"], [&"shop", "하루와 가게"]]`; 상수 `HAND: Dictionary` — 쪽 열쇠 → `[[절 머리, [줄, …]], …]`(4절의 손 줄, 데이터 줄이 설 자리는 표지 `"@data"` 한 줄로 둔다 — 그 절의 끝에 그 쪽으로 길 찾은 데이터 줄을 차례대로 넣는다. 절마다 데이터 줄이 어느 절에 서는지는 4절대로 — `_routes()`의 셋째 칸이 절 머리).
- `static func pages(opponents: Array, weapon: WeaponData) -> Array` — 원소는 `{"key", "title", "sections": [{"head", "items": Array[String]}]}`. 손 줄의 `{attack}` 등은 `String.format`으로 `Controls.help_name`을 끼운다. **`items`에는 "· "를 붙이지 않는다** — 붙이는 곳은 화면(`help_screen.gd`)과 `Title.help_groups()` 둘뿐이다(T197의 글자 비교가 여기에 달렸다).
- `static func routed_items(opponents, weapon) -> Array` — `[[항목, 쪽 열쇠 또는 &""], …]`(테스트가 "길 없음"을 본다). `static func _routes() -> Array`(D6의 표 — 정규식은 `RegEx`를 함수 안에서 짓는다).
- `static func default_pages() -> Array` — 바르톨로 · 브루노 · 레이피어를 읽어 `pages`.
- 함정: 타입 있는 배열에 삼항 · `+`의 배열 리터럴 금지, `:=`의 오른쪽이 Variant(사전 조회 · `load`)면 타입을 적는다, `Controls`는 `preload("res://scripts/controls.gd")`, `DuelHud` · `DuelScene`은 `class_name`이 있다(Grep으로 확인), `opponent_02.tres`의 경로는 Grep으로 확인.
- 완료 확인: 2부의 T229. 1부에서는 목업이 여섯 쪽을 다 그리고 `mockroute,` 줄의 "길 없음"이 0(작업 3).

**2. `scripts/ui/help_screen.gd` (새, 화면 — 두 꼴)**
- `class_name HelpOverlay`, `extends Control`, `signal closed`, `var form := &"tabs"`, `static func open(parent: Control, p_form := &"tabs") -> HelpOverlay`(설정의 `open` 꼴 — `var screen := HelpOverlay.new()`, `screen.form = p_form`, 붙이기 전에 `set_anchors_and_offsets_preset(PRESET_FULL_RECT)`, `parent.add_child(screen)`, 돌려준다. D2). `_ready`: 이름 `HelpScreen`, `MOUSE_FILTER_STOP`, 배경, `Ui.add_panel(self, HELP_RECT, 14)`(상수 `HELP_RECT` = D7 — 이 스크립트에 둔다), 머리 "도움말" 28, 그다음 꼴에 따라:
  - `&"tabs"`: D8대로. `HelpTabRow` · `HelpTab<Key>`(`String(key).capitalize()`) · `HelpBody`, `_select_page(i)`(눌림은 `set_pressed_no_signal`로 하나만 — 설정의 `_select_tab` 꼴).
  - `&"scroll"`: `ScrollContainer`(이름 `HelpScroll`, 가로 스크롤 끔, 세로 채움) 안의 VBox에 여섯 쪽의 절을 차례로(쪽마다 머리 `Ui.add_title(…, 24)`). 막대는 엔진 기본 꼴 그대로(목업용).
- 닫기 `HelpClose` "돌아간다" (540, 636, 200×54) — 첫 초점. `_close()`: `closed.emit()` → 떼고 `queue_free`. `_unhandled_input`: 보일 때 `ui_cancel`이면 뷰포트를 먼저 쥐고 닫고 `set_input_as_handled`(설정 460~465행 꼴).
- 1부에서는 아무도 부르지 않는다(`title.gd` 0줄).
- 완료 확인: 작업 3의 장.

**3. 목업 도구 — `tests/help_mock.gd` · `tests/help_mock.tscn` · `tests/run_help_mock.ps1` (새, 2부에서 지운다)**
- 씬은 `ui_shots`처럼 설정 쓰기를 끄고(`detach_for_run`), 차례로 지어 3프레임 · 900ms 뒤 찍는다: `mock-tabs-controls` · `mock-tabs-posture` · `mock-tabs-range` · `mock-tabs-read` · `mock-tabs-work` · `mock-tabs-shop`(탭 꼴, 그 탭을 누름) · `mock-scroll-top` · `mock-scroll-mid`(스크롤 꼴). **`mock-scroll-mid`는 배치가 끝난 뒤 — 찍기 직전 프레임에 — `scroll_vertical`을 세로 막대의 최대의 절반으로 넣는다**(지을 때 넣으면 최대가 0이라 top과 같은 장이 된다). 목업은 `HelpOverlay.open(…)`과 `const HelpBook := preload(…)`로 부른다.
- 줄: 탭 장마다 `mockfit,<장>,<글 바닥>,<VBox 바닥>,<판 바닥>,<버튼 위>,<HELP_RECT 바닥>,<판 오른끝>,<HELP_RECT 오른끝>`(062 `_help_lines`의 셈 — `_labels_bottom` 꼴을 옮겨 쓴다. 판 = 첫 `PanelContainer`의 전역 상자), 한 번 `mockroute,<길 없음 수>,<데이터 항목 수>`(길 없음이 있으면 그 항목들도 `mocknoroute,<항목>`으로), 끝에 `HELP MOCK OK 8`.
- 러너(ASCII만, `godot_path.ps1`의 `Find-Godot`, `-SkipImport` · `-Shots` 필수, 헤드리스 아님 — 그림이 있어야 한다): 종료 코드 0 · `HELP MOCK OK 8` 하나 · 오류 줄 0 · `size,` 여덟이 1280x720 · `mockfit` 여섯이 글 바닥 ≤ VBox 바닥 · 판 바닥 ≤ 620 · 판 바닥 ≤ 버튼 위 · **판 오른끝 ≤ 1180**(탭이 넘치면 판이 같이 커지므로 판으로 잰다) · `mockroute`의 길 없음 0이면 `RESULT: OK`. 실패면 넘친 쪽과 px를 `RESULT: FAIL (…)`에 적는다.
- 완료 확인: `RESULT: OK`. 넘치는 쪽이 있으면 D9대로 글을 고쳐 다시 찍는다(메인이 고친 줄을 적는다). D9 ③에 닿으면 넘친 채로 U2에 낸다.

**V1 (verifier, 차례표)**: ① 코드 앞에 바탕 — `tests/verify.ps1`(가져오기를 겸한다. 249/249 · UI 83), 이어 `tests/run_ui_shots.ps1 -SkipImport -Shots <base>`(062 결정 1441b — 가져오기 직후의 찍기는 견줌에 쓰지 않는다). ② 1 · 2 · 3 뒤 — `tests/verify.ps1`(249/249 · 66파일 · UI 83 그대로), `tests/run_ui_shots.ps1 -SkipImport -Shots <v1>`, `tests/run_ui_shots.ps1 -CompareOnly -Baseline <base> -Shots <v1>` → **SAME 83 DIFF 0 NEW 0 GONE 0**, `tests/run_help_mock.ps1 -SkipImport -Shots <mock>` → `RESULT: OK`. 명령 하나씩, 3분 안, 백그라운드 금지.

**판 U(메인이 장을 띄우고 묻는다)** — 6절.

### 2부 — 답 뒤 (U1 = 가 일 때. 나 · 다면 6절대로 이 계획의 v2를 쓴다)

**4. `scripts/ui/help_screen.gd` — 스크롤 꼴을 걷는다.** `open`의 `p_form` 인자 · `form` 칸과 `&"scroll"` 갈래를 지운다(`open(parent: Control) -> HelpOverlay`). U2의 답대로 `help_book.gd`의 줄을 고친다.
- 완료 확인: `Grep "scroll" scripts/ui/help_screen.gd` 0.

**5. `scripts/title.gd` — 새 화면을 건다.**
- `HELP_RECT` · `HELP_GUIDE` · `HELP_CLOSE_TEXT` · `_help_screen` · `_build_help` · `_hide_help` · `_unhandled_input`을 걷고, `_show_help`는 `var screen := HelpOverlay.open(self)` 뒤 `screen.closed.connect(_help_button.grab_focus)`(설정의 `_show_settings`와 똑같이 — D2. `help_groups`가 쓰는 `HelpBook`은 `const HelpBook := preload("res://scripts/ui/help_book.gd")`). 열 때마다 새 덮개(결정 521).
- `help_groups()` · `help_groups_for(opponent, weapon)`는 남긴다 — 모든 쪽의 절을 `"· 항목\n· 항목"` 글로 펴서 돌려준다(`help_groups_for`는 그 상대 하나와 무기로 `HelpBook.pages([opponent], weapon)`). 그래서 `opening_chance_tests` · `pattern_cell_tests` · `part_effect_tests`의 "글이 있는가"는 그대로 돈다.
- 맨 위 주석(3행)의 "도움말 화면은 처음 열 때 만든다"를 그 줄을 고칠 때 줄인다.
- 완료 확인: T230, `controls_tests`의 `_check_help` 그대로 통과.

**6. 테스트(`tests/week_tests.gd`에 T229 · T230 — 파일 수 66 그대로, `run_tests.gd` 0줄 / 그 밖 고침)**
- `tests/week_tests.gd`와 `tests/week2_frame_tests.gd`(T197은 이 파일의 1117행) 머리에 `const HelpBook := preload("res://scripts/ui/help_book.gd")`. `HelpOverlay`는 class_name이라 따로 부르지 않는다.
- **T160 고침**(뜻: "안내 셋이 제 쪽에 있다"): `HelpBook.default_pages()`에서 `read` 쪽에 "연습" · "막는 법"을 가진 줄, `work` 쪽에 "둘이 함께", `shop` 쪽에 여드레째 줄. `Title.HELP_GUIDE` 참조를 걷는다.
- **T197 고침**(뜻: 2주차 줄 — 결정 1324): `shop` 쪽의 줄 가운데 "· 여드레째부터는 낯익은 얼굴이 다른 부탁을 들고 온다"와 글자까지 같은 것이 하나. 묶음 수 · 차례의 기대를 걷는다.
- **T229 (새) 도움말 쪽의 내용**: ① 쪽 여섯이 `PAGES`의 차례 · 쪽마다 절 하나 이상 · 항목 셋 이상 ② `routed_items(바르톨로 · 브루노, 레이피어)`의 길 없음 0 ③ 바르톨로의 `help_text` 둘째 줄부터의 모든 항목(D6으로 쪼갠 것 — 선공 줄은 둘, 기대 수는 쪼갠 결과에서 센다)이 모든 쪽을 통틀어 정확히 한 번, 길 표가 말한 쪽에("예비 동작 중에는 뛰어들지 않는다"는 `range`) ④ 브루노의 휩쓸기 줄(`HELP_SWEEP` 벗긴 것)이 `read` 쪽에 하나 ⑤ 손 줄(`HAND`)을 `replace("F11", "")`한 뒤 `RegEx "\\d"`에 맞는 것 0(D4) ⑥ 어느 쪽의 항목에도 `DuelHud.HELP_DEBUG.trim_prefix(" · ")`(= "F1 디버그")가 없다("F11 전체 화면"은 서 있다 — `contains("F1")`로 재지 않는다) ⑦ `controls` 쪽에 처음 값의 네 키 이름("좌클릭 공격" 등)과 "연습 결투에서만" ⑧ 키를 J · Up/K로 바꾸면(`Controls.apply_codes` — `controls_tests` 792행 꼴, 끝에 처음 값으로 되돌림) `controls` 쪽에 "J 공격" · "Up/K" ⑨ "밀착에서 맞으면"과 "밀착은 엉킴"이 다른 항목(C3).
- **T230 (새) 도움말 화면의 입력**: 처음 화면(저장 없음)에서 `Help`를 누르면 `HelpScreen` 하나 · `MOUSE_FILTER_STOP` · `HelpTab*` 여섯 · 첫 탭만 눌림 · `HelpClose`가 초점 · `HelpBody`의 글에 `controls` 쪽 첫 줄; `HelpTabRead`를 누르면 눌린 탭이 그것 하나 · 몸의 글이 `read` 쪽과 같고 `controls` 쪽의 줄이 없다; 탭 버튼마다 `focus_mode == FOCUS_ALL`; `ui_cancel` 누름(`InputEventAction`을 덮개의 `_unhandled_input`에 직접)으로 `HelpScreen`이 사라지고 `Help`가 초점; 다시 열면 첫 쪽; `HelpClose`로도 사라지고 `Help`가 초점. 저장이 있는 처음 화면에서도 열고 닫힌다.
- **`tests/manuscript_tests.gd`**: 정적 높이 셈(137~143행)을 걷는다(실제 넘침을 놓친 셈 — 넘침은 UI 찍기의 `helpfit`이 쪽마다 본다). `HELP_BUTTONS`에 `HelpTab<Key>` 여섯을 160×44로 더하고, 탭마다 눌러 `_check_text`(글 크기 단계) · `_check_buttons`를 지난다. 닫은 뒤의 기대를 "`HelpScreen` 없음"으로.
- **`tests/part_effect_tests.gd` (라)**: F1 검사(396행 `group.contains("F1")`)를 `group.contains(DuelHud.HELP_DEBUG.trim_prefix(" · "))`로 바꾼다(`help_groups_for`가 이제 조작 쪽의 "F11 전체 화면"까지 펴서 옛 검사는 늘 걸린다). 정적 높이 셈(398~402행)을 걷는다(같은 까닭).
- 완료 확인: V2의 251/251.

**7. UI 찍기(`tests/ui_shots.gd` · `tests/run_ui_shots.ps1`)**
- 장: `help`는 그대로(조작 쪽), 뒤에 `help-posture` · `help-range` · `help-read` · `help-work` · `help-shop`(각각 `_help()` 뒤 `HelpTab<Key>`를 누른다). `$count` 83 → **88**, 머리 주석의 장 수와 `UI SHOTS OK`.
- `_help_lines`: `shot == "help" or shot.begins_with("help-")`에서 `helpfit,<장>,<글 바닥>,<VBox 바닥>,<판 바닥>,<버튼 위>,<틈>,<판의 바닥 기준>,<판 오른끝>,<판의 오른끝 기준>`(둘째 칸이 장 이름이 된다, 뒤 두 칸은 덧붙임 — 앞 칸의 자리는 그대로). 기준은 `HelpOverlay.HELP_RECT.end.y` · `.end.x`(620 · 1180 — `TitleScript.HELP_RECT` 참조를 옮긴다).
- 러너: `helpfit` 줄이 장 여섯 각각 하나(`$helpShots` 목록), 각 줄에 지금의 세 판정 + 판 오른끝 ≤ 판의 오른끝 기준(탭이 넘치면 판이 같이 커지므로 탭 줄과 VBox를 견주지 않는다). **`$knownFit = @()`**(`help:helpfit`을 뺀다 — 판정은 그대로). `helpFitNote`는 여섯의 가장 좁은 틈. 도움말 여섯 장을 `wearhit` 0 목록에 더한다(헤진 가장자리가 글 · 버튼을 건드리지 않는다 — 7장).
- 완료 확인: V2의 `RESULT: OK`와 해시 견줌.

**8. 목업 도구를 지운다**: `tests/help_mock.gd` · `.tscn` · `tests/run_help_mock.ps1`. 완료 확인: `Glob tests/*help_mock*` 0.

**V2 (verifier)**: `tests/verify.ps1` → **251/251 · 66파일 · 골든 36 · 스모크 OK · UI 88**(`helpfit` 여섯 판정됨), `tests/run_ui_shots.ps1 -SkipImport -Shots <v2>`, `-CompareOnly -Baseline <base> -Shots <v2>` → **SAME 82 · DIFF 1(`help`) · NEW 5(`help-*`) · GONE 0**(처음 화면 두 장 `title` · `title-save`는 같다 — 버튼은 그대로). 메인이 도움말 여섯 장을 읽는다(글이 판 안 · 탭 줄 · 초점 테두리가 닫기에).

**9. 문서(메인)**: `docs/DECISIONS.md` 1520~, BACKLOG 062-1 닫음 · 063-1(`HELP_BIND`의 띄어쓰기 — `duel_hud.gd`를 고치는 계획이 설 때, 규칙 세션과 겹침) · 063-2(N11을 넣지 않았다면 "표지의 이름" 후보), CLAUDE.md 5장의 도움말 문장("처음 화면의 도움말에 … 안내 한 묶음" → 쪽 여섯)과 9장의 실행 줄, 11장의 표에 목업 도구는 남기지 않는다. HANDOFF.

## 6. 사용자 결정 필요

### 막는 것 (2부 앞, 1부의 장으로 묻는다)

- **U1 꼴** — 보기: 가 쪽 탭 / 나 스크롤 한 판 / 다 탭 + 넘치는 쪽만 스크롤. **권고 가**(D1). 띄울 장: `mock-tabs-controls.png`와 `mock-scroll-top.png` · `mock-scroll-mid.png`를 나란히(셋), 다는 가와 겉모습이 같아 장이 없다고 적는다. 스크롤 막대는 엔진 기본 꼴이고 고르면 그린 꼴로 칠한다고 적는다.
  - 가 → 2부 그대로.
  - 나 → 이 계획 v2: 탭 갈래를 걷고, 스크롤 막대의 꼴(테마 또는 코드 덮개 — `_style_slider` 꼴), 휠 · PageUp/Down · ↑↓, 넘침 판정을 "판 바닥 ≤ 620 · 마지막 줄까지 내려간다(세로 최대 ≥ 글 − 창)"로, 장은 `help` · `help-end` 둘(`$count` 85), T230의 입력이 바뀐다 — 기술 검토 다시.
  - 다 → 가 + 쪽 몸을 `ScrollContainer`로 감싼다. `helpfit`은 그대로(넘치지 않는 것이 목표라 막대는 그물일 뿐) — 디자인 · 기술 검토 다시(작은 v2).
- **U2 내용** — 4절의 표(N1~N12 · C1~C5)를 행마다 "그대로 / 빼기 / 고치기"로. **권고는 표의 권고 열**(N11 · N12는 넣지 않음). 띄울 장: `mock-tabs-*` 여섯(조작 · 자세와 빈틈 · 간격과 부위 · 상대 읽기 · 의뢰 · 하루와 가게). 답에 따라 `help_book.gd`의 줄만 달라지고(작업 4), 쪽이 비거나 넘치면 메인이 D9 ① · ②대로 옮긴다. 1부에서 D9 ③(옮길 곳이 없어 줄을 빼야 함)에 닿은 쪽은 뺄 후보 줄과 넘친 px를 이 표의 행으로 더해 묻는다 — 메인이 대신 빼지 않는다. N11을 넣으면 `read` 쪽에 절 "표지" 하나(이름과 뜻만, 막는 법 없이 — 결정 791과의 경계는 디자인 검토가 본다).

### 막지 않는 것 (권고대로 가고, 사용자가 말하면 고친다)

- 글 크기 20(지금 18). 장을 보고 크거나 작다고 하면 바꾼다 — 넘침은 D9의 울타리.
- 열 때 늘 첫 쪽(조작). 마지막으로 본 쪽을 기억하게 하려면 처음 화면에 칸 하나.
- 쪽 이름과 차례(4절). 

## 7. 위험

- **규칙 세션과 겹치는 파일**: 063은 `duel_hud.gd` · 상대 `.tres`를 고치지 않는다. 그러나 R05a가 `DuelHud.help_text`에 줄을 더하면(버릇의 안내 등) 합친 뒤 T229 ②가 실패한다 — 의도한 그물이다(D6). 합치는 쪽이 길 표에 한 줄을 더한다. 같이 손대는 테스트 · 도구: `tests/ui_shots.gd` · `tests/run_ui_shots.ps1`(R05a가 장을 더하면 `_plan` 목록 · `$count`가 줄 단위로 부딪힌다 — 합칠 때 두 수를 더한다), `tests/week_tests.gd`(같은 파일이면 테스트 목록 줄). 작업 0이 확인한다.
- 목업 찍기는 헤드리스가 아니라 창이 한 번 뜬다(UI 찍기의 `-Shots`와 같다). 차례표 안에서 돈다.
- 손 줄이 규칙과 어긋날 위험: 손 줄은 규칙을 다시 말한 것이라 테스트가 뜻을 지키지 못한다. 줄마다 CLAUDE.md 3~6장의 근거 문장을 메인이 1부에서 대조하고(판에 장과 함께 낸다) 디자인 검토가 본다. 값은 적지 않는다(D4).
- `HelpScreen`을 닫으면 `queue_free`라 같은 프레임의 `find_child`가 아직 찾을 수 있다 — 떼기(`remove_child`)를 먼저 한다(설정 `_close`의 차례).
- 정적 높이 셈(`manuscript_tests` · `part_effect_tests` (라))을 걷으면 `verify.ps1 -Only tests`로만 돌릴 때 도움말 넘침의 그물이 없다(넘침은 UI 찍기의 `helpfit`만 본다). 그 셈은 062에서 실제 넘침을 놓쳤으니 잃는 것은 거짓 안심이지만, 도움말 글을 고친 커밋은 UI 찍기까지 돌린다(V2가 그렇게 한다).
- 새 class_name(`HelpOverlay`)은 1부의 해시 기대에 닿지 않는다(D2의 따짐). 어긋나면 V1에서 멈춘다.

## 검토 대응 (v1 → v2)

- **T1** (기술): D6 — 열쇠 짓기에 ① `trim_prefix("\n")`를 앞세우고, "간격과 부위"의 시작 길에 `HELP_LUNGE.get_slice(" · ", 1)`을 더했다(선공 줄은 쪼갠다 — 고른 길). 4절의 선공 절을 두 항목으로, T229 ③의 기대 수를 쪼갠 결과에서 세게 고쳤다.
- **T2** (기술): D4에 "키 이름(F11)은 값이 아니다"와 잼(`replace("F11", "")` 뒤 `RegEx "\\d"`). T229 ⑤ · ⑥과 `part_effect_tests` (라)의 F1 검사를 `HELP_DEBUG.trim_prefix(" · ")`(= "F1 디버그") 없음으로 바꿨다(작업 6).
- **T3** (기술): 길 (가)를 골랐다 — `class_name HelpOverlay`(D2, 작업 2 · 3 · 5). `open(parent, p_form) -> HelpOverlay`가 `HelpOverlay.new()`로 짓고 `form`을 붙이기 전에 넣는다; 부르는 쪽은 설정과 똑같다. 1부의 "UI 83장 해시 그대로"가 서는 근거는 D2의 둘째 점.
- 비차단(모두 받음): 빈틈의 손 줄(4절 — 디자인) · `mockfit` · `helpfit`의 판정을 판 오른끝 ≤ 1180으로(작업 3 · 7) · `HelpBook` preload를 두 테스트 파일에 · `items`에 "· " 없음(작업 1 · 6) · `mock-scroll-mid`는 찍기 직전 프레임에(작업 3) · 줄을 빼야 하면 U2로 묻는다(D9 ③) · 정적 셈을 걷은 그물의 빈자리(7절).
