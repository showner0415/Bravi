# 계획 062: 미룬 것 정리 II — 몰이의 "리본", UI 찍기의 흔들림, 넘침 판정, 가림 빈틈의 장

- 버전: **v2** (2026-11-30. v1의 1회차 검토 — 디자인 APPROVE · 기술 REVISE T1 · T2 · T3 — 와 사용자 답 U2 "결투 화면도 리본"을 반영. 끝의 "검토 대응")
- 개발 단계: 9장의 단계와 별개(061에 이은 "미룬 것 정리" — 061 보고서 4번 U4에 사용자 답 "이어서 진행해줘", 2026-11-30). 새 규칙 · 새 콘텐츠 0. 게임 코드는 조건 클래스 한 파일(작업 3)과 결투 HUD의 이름 두 자리(작업 3c)뿐이다.
- 가지: `stage6-content`(끝 `8344c1d`). 번호: **결정 1440~1449**, 테스트 **T227 · T228**(T225는 R02c 몫으로 비워 둔다).
  - 1440대로 잡은 까닭: 061이 1363~1376을 이 가지에 썼고, 규칙 세션의 R04는 처음 잡은 1370~1399가 겹쳐 **1450~1479로 옮겼다**(규칙 세션이 확인 — R04의 테스트는 T335~T338). 1440~1449는 어느 쪽과도 겹치지 않는다.
- 위임: **없다.** 화면의 꼴을 바꾸는 것과 넘침이 나왔을 때 고칠지는 사용자가 정한다(6절).

## 1. 근거

- 061 보고서 5번의 후보 "가 정리 II"와 BACKLOG 061-4: 059-3 · 055-5(+ 060-5) · 059-4 · 053b-1.
- **059-3의 사용자 답**(DECISIONS 결정 1372, 2026-11-30): "조건 글을 '리본'으로 — 의뢰가 조건 문구의 부위 이름을 덮어쓸 수 있게 합니다(의뢰 데이터에 칸 하나). 다른 의뢰는 그대로입니다."
- **U2의 사용자 답**(2026-11-30, 이 계획의 v1 뒤): 물음 "멧돼지 몰이에서 조건 글은 '리본'이 됩니다. 같은 결투 화면의 조준 줄('→ 모자')과 맞힌 기록('모자')도 '리본'으로 바꿀까요?" → **"결투 화면도 리본"** — "그 의뢰의 결투에서는 조준 줄 · 기록 줄도 조건의 이름(리본)을 씁니다. 결투 화면 코드 몇 줄, 이 계획(062) 안에서 합니다. 다른 의뢰 · 연습의 자유 결투는 그대로 '모자'입니다." 뜻: 같은 판에서 "모자"와 "리본"이 섞이지 않게.
- 코드에서 읽은 것(이 계획의 전제 — 기술 검토가 확인):
  - **조건 글은 한 함수에서 나온다**: `scripts/commission/target_part_condition.gd`의 `_target_name()`(52행 — `DuelTypes.PART_NAMES[target_part]`)을 `describe()`(18 · 20행) · `check_end()`(25행 — 판의 `end_detail`이 되어 결과 패널 `result_panel.gd:87`에 선다) · `explain()`(42 · 44행 — 결과 패널 `result_panel.gd:68`과 정산 `day_state.gd:167`)이 쓴다. `describe()`는 카운터(`counter.gd:192`) · 결투 HUD의 조건 줄(`duel_hud.gd:587`) · 연습 카드(`commission_select.gd:682 · 744`)가 부른다. 조사 "로/으로"는 `_ro()`가 붙인다("리본" → "리본으로").
  - 조건은 `Commission`을 모른다(`describe()`에 인자가 없다). 의뢰 쪽에 칸을 두면 기반 클래스의 꼴을 바꿔야 하고 그 파일(`commission_condition.gd`)은 R04가 훅 셋을 더하는 중이다.
  - **결투 화면의 부위 이름**: 플레이어가 보는 `PART_NAMES`는 `duel_hud.gd`의 세 자리뿐이다(`scripts/` Grep — 그 밖은 `first_blood_condition.gd`). ① 조준 줄 666행(인스턴스 함수, `_aim_label`) ② 기록 줄 817행(`_describe` — 인스턴스 함수, 835 · 838 · 846 · 848 · 849 · 851행의 글이 이 `part`를 쓴다) ③ `heavy_parts` 255행(static). HUD는 `set_commission`(585행)으로 받은 `_commission`(496행)을 쥐고 있다. **③의 유일한 화면은 처음 화면의 도움말이다**: `heavy_parts`를 부르는 곳은 `help_text`(176행) 하나이고, `help_text`를 화면에 내는 곳은 `title.gd:142`(`help_text(opponent, false, false, weapon)` — 의뢰 없음 · 모자 거짓)뿐이다. 결투 화면은 조작 안내를 띄우지 않는다(CLAUDE.md 5장 "결투의 조작 안내는 여기서만 본다", `duel_hud.gd`에 `help_text` 호출 0). 그래서 ③은 어느 판에서도 "모자"를 화면에 내지 않는다.
  - **골든에 닿지 않는다**: `tests/event_digest.gd`는 의뢰 · 조건 없이 판을 돌리고 `data_sha`는 상대 · 규칙 · 칼 · 부위별 반격 파일만 해시한다(139~151행). 봇 통계의 줄에도 조건 글이 없다(`duel_stats.gd`에 `describe` · `detail` 0).
  - **몰이의 글을 띄우는 찍기 장**: UI 찍기의 카운터 장 가운데 지금 손님이 `boar_drive`인 것은 `counter-boar-drive`(`ui_shots.gd:825`)와 `counter-week2-day12`(`_counter_week2(12)` — `data/days/day_12.tres:15`의 첫 칸, HANDOFF 303행)다. `counter-week2-day14`의 첫 손님은 `noble_ledger`다(`week2_frame_tests.gd:1045`). 연습 장(`select` · `select-spare` · `select-story` · `select-posture`)은 `CommissionLibrary.load_tree`의 차례(폴더 바로 아래 파일을 이름순으로 먼저, 그다음 하위 폴더) 번호로 의뢰를 고른다 — `select` · `select-spare`는 0번(윗 폴더의 파일), `select-posture`는 `spar.tres`, `select-story`는 가장 긴 사연(그 번호는 `state,` 줄에 찍힌다). `select-many`는 `first_blood.tres`를 복사한 시험 의뢰다. 몰이의 **결투** 장은 UI · 패턴(기본 실행은 의뢰 없음) · 타격감 찍기 어디에도 없다(`tests/`의 `boar_drive` Grep — `client_shots.gd`의 `counter-matteo`는 `verify.ps1` 밖의 의뢰인 찍기다).
  - **UI 찍기의 기다림은 벽시계다**: `tests/ui_shots.gd:151`이 `_frames >= 3`과 `SETTLE_MSEC`(900ms)만 본다. 카운터의 의뢰인 그림은 `counter.gd:182~184`의 트윈(0.45초)으로 들어오는데, 무거운 첫 장면에서는 Godot가 한 프레임의 긴 시간을 다 넘겨주지 않아(물리 걸음 상한) 트윈이 벽시계보다 늦는다 — 900ms가 지나도 그림이 도중일 수 있다. 트윈은 이 게임에서 이것 하나다(`create_tween` Grep 1곳). 트리를 멈추는 화면은 없다(`paused = true`는 `duel_scene.gd`의 제 변수뿐).
  - UI 장의 해시를 견주는 도구가 없다(060-5 — 수와 이름만 견줬다).
  - **넘침 판정의 본보기**: `run_ui_shots.ps1`의 `fit,` · `shop,` · `book,` 줄(69~154행)과 `ui_shots.gd`의 `_shop_lines` · `_book_lines`(404 · 1184행). 도움말은 `title.gd:189~209`(판 `HELP_RECT` = (140, 60, 1000, 560) → 바닥 620, "돌아간다" 버튼 위 636). 카운터의 말풍선은 `Ui.add_panel`(`day_ui.gd:204~219` — `PanelContainer` → `MarginContainer` → `VBoxContainer`)이 지은 판 (410, 70, 830, 440) → 바닥 510이고 `Dialogue`는 그 VBox의 자식이다(`counter.gd:188~191` — 판은 `Dialogue`의 **증조부모**). 말풍선 아래에는 화면에 바로 붙은 버튼 · 귀띔들이 있다(`counter.gd:217~265` — `Haggle` · `SwitchSide` · `Proceed` · `Decline` · `Quit` · `DeclineNote` · `TaleNote`(오른쪽 맞춤, `TALE_NOTE_RECT` 340~900) · `AcceptNote`(910, 670) · `QuitNote`). 말풍선 위에는 머리 줄이 있다(`counter.gd:125~161` — `Header` (32, 16) · `ReputationLabel` (848, 18) · 그 아래 (32, 42)의 `GuestNote` · `InjuryNote` · `WardNote` — 줄 상자가 글자보다 커서 헛겹침이 날 수 있다). `Ui.add_label`은 줄을 바꾸지 않으니 한 줄에 안 드는 글은 판을 넓힌다.
  - **053b-1**: `tests/pattern_shots.gd`는 예비 동작의 순간만 찍는다(`_pose` 227행). 가림 빈틈의 표지는 `CoverMarks.cover_marks_of(core)`(`cover_marks.gd:23` — 예비 동작이면 `live` 거짓, `core.spike_live()`면 참)로 읽힌다. 058b가 같은 꼴로 `-early` · `-hit` 장과 `meet,` 줄을 더했다(115~125 · 228~248 · 372행, 러너 74~85행). 코르넬리아의 가림 길은 모두 `chain`이 있어 지금도 계획에 든다(`opponent_08.tres` `p_b` 등).
- 규칙 세션의 R04가 고치는 파일: `commission_condition.gd`(훅) · 새 `disarm_condition.gd` · `opponent_view.gd` · `duel_scene.gd` · `hit_feel.gd` · `sound_bank.gd` · `duel_stats.gd` · `run_duel_stats.ps1` · `feel_shots.gd` · `run_feel_shots.ps1` · 새 `disarm_tests.gd` · `counter_art_tests.gd` · `stage_tests.gd` · `run_tests.gd` · 새 의뢰 `sister_sword.tres`. **`duel_hud.gd`는 없다**(R04의 게이지 줄 "`duel_hud.gd:689~694` 코드 0줄"). 이 계획이 고치는 파일과 겹치는 것은 0이다(4절 끝의 표).

## 2. 목표와 범위

| # | 항목 | 가름 | 확인할 결과 |
|---|---|---|---|
| 가 | 055-5 · 060-5 UI 찍기의 흔들림 | **넣음** | 같은 코드로 UI를 거푸 찍은 두 번의 83장이 해시까지 같다. 해시를 견주는 길이 러너에 있다 |
| 나 | 059-4 넘침 판정 | **넣음 — 도구만** | 도움말과 모든 카운터 장에 "판 안 · 한 줄 · 아래 줄 겹침 0" 판정이 서고 지금의 장이 통과한다(못 통과하는 장은 고치지 않고 알린다). 059-10의 10픽셀 틈은 수로 보인다 |
| 다 | 059-3 몰이의 조건 줄 + U2 결투 화면 | **넣음** | 몰이의 카운터 · 결투 HUD의 조건 줄 · **조준 줄 · 기록 줄** · 연습 카드 · 결과 패널 · 정산이 모두 "리본"이고 그 판에 "모자"가 한 군데도 서지 않는다. 다른 28 의뢰와 자유 결투의 글은 글자까지 같고, 판정과 화면의 자리 · 크기는 그대로다 |
| 라 | 053b-1 가림 빈틈의 장 | **넣음 — 작다**(찍기 도구에 장 한 갈래와 줄 하나, 058b의 `-hit`과 같은 꼴) | 코르넬리아의 가림 길마다 "끝 판정 뒤 빈틈" 장이 서고, 그 장의 표지가 실선(`live`)임을 러너가 판정한다 |

범위 밖: 059-10 카운터 귀띔의 자리 고침(규칙 세션의 몫 — 판정만 더한다), 처음 화면 도움말의 부위 이름(D7 — 의뢰가 없는 화면이다), 상대 데이터의 부위 이름 칸(연습의 자유 결투까지 "리본"으로 — 사용자가 고르지 않았다), 넘치는 장의 화면 고침(6절 U3), 061-1~3의 값(2주차를 걸어 볼 때의 판), 그림 · 소리.

## 3. 설계 결정

- **D1 (1440) 이름의 칸은 조건에 둔다 — `TargetPartCondition.target_label: String`(기본 "")**. 새 공개 함수 `label_for(part: int) -> String`(그 부위가 `target_part`이고 `target_label`이 비지 않았으면 그것, 아니면 "")가 규칙 하나를 쥐고, `_target_name()`은 `label_for(target_part)`가 비지 않으면 그것, 비면 지금처럼 `PART_NAMES[target_part]`다. 판정에 쓰는 `target_part` · `_count()`는 그대로다.
  - 까닭: 조건 하위 자원은 의뢰 `.tres` 안에 있어(`boar_drive.tres`의 `condition_ribbon`) 사용자 답의 "의뢰 데이터에 칸 하나"를 그대로 지키고(원칙 5 — 다른 의뢰가 같은 꼴로 이름을 덮어쓸 수 있다), 조건 글을 짓는 곳이 `_target_name()` 하나라 카운터 · HUD의 조건 줄 · 카드 · 결과 · 정산이 한 줄로 다 바뀐다. `Commission`에 두면 조건이 의뢰를 몰라 `describe()` · `check_end()` · `explain()`의 꼴(기반 클래스 — R04가 고치는 파일)을 바꿔야 한다.
  - 되돌리기 쉽다: 칸 하나 · 함수 하나와 `.tres` 한 줄.
  - 몰이 데이터: `boar_drive.tres`의 `condition_ribbon`에 `target_label = "리본"` 한 줄. 사연 · 한마디는 이미 "리본"이라 0줄.
- **D7 (1446) 결투 HUD도 그 판의 의뢰의 이름을 쓴다**(사용자 답 U2). `duel_hud.gd`에 static `part_name(commission: Commission, part: int) -> String` 하나 — 의뢰의 조건 가운데 `TargetPartCondition`의 `label_for(part)`가 비지 않은 첫 것, 없거나 의뢰가 없으면 `DT.PART_NAMES[part]`. 이것을 **두 자리**가 쓴다: 조준 줄(666행)과 기록 줄(817행)의 `part`. 둘 다 인스턴스 함수라 `part_name(_commission, …)`이다.
  - **255행(`heavy_parts`)은 고치지 않는다.** 그 글("2칸: 머리·모자")이 서는 화면은 처음 화면의 도움말 하나이고 그 도움말은 의뢰 없이 · 모자 거짓으로 지어져(`title.gd:142`) 어느 판에서도 "모자"를 내지 않는다. 결투 화면은 조작 안내를 띄우지 않는다. 그래서 몰이의 판에서 "모자"와 "리본"이 섞일 자리가 255행에는 없고, 의뢰를 인자로 끌어오면 보는 사람이 없는 글 때문에 static 함수 셋(`help_text` · `heavy_parts` · 그 테스트들)의 꼴이 바뀐다. 결투 화면이 조작 안내를 띄우게 되는 날 그 계획이 같은 `part_name`을 쓴다(BACKLOG에 한 줄).
  - 까닭(결정 줄에 남긴다): 조건 글만 바꾸면 같은 HUD 안에서 조건 줄은 "리본", 조준 줄은 "→ 모자"로 갈려 노리는 칸이 같은 것인지 플레이어가 짐작해야 한다. CLAUDE.md 3장도 몰이의 윗줄을 "머리 · 리본 · 리본"이라 적는다. 사용자 답으로 닫혔다.
  - 원칙 4(읽기를 가리지 않는다): 글의 한 낱말만 바뀐다 — 조준 패널의 자리(`offset_top`)와 조준 글의 줄 수는 칸이 빈 사본과 같아야 한다(T228 ③).
  - 되돌리기 쉽다: 함수 하나와 두 자리.
- **D2 (1441) UI 찍기는 트윈이 끝난 뒤에 찍는다 — 게임 코드 0줄.** `ui_shots.gd`의 찍는 조건에 둘을 더한다: ① 트리에 도는 트윈이 없다(`get_tree().get_processed_tweens()` 가운데 `is_running()`이 0) ② 카운터 장이면 `Client` 노드의 `position.is_equal_approx(Ui.CLIENT_POS)`(`Ui = preload("res://scripts/day_ui.gd")`). 지금의 두 조건(3프레임 · 900ms)은 그대로 두어 다른 장의 기다림이 줄지 않게 한다. 상한 5000ms를 넘으면 그대로 찍고 `settle,<장>,timeout` 한 줄을 낸다 — 러너는 그 줄이 하나라도 있으면 실패다. ②가 그물이라 트윈 API가 이 판에서 엇나가도 선다.
  - 구현자 지시: `SceneTree.get_processed_tweens()` · `Tween.is_running()`은 검토자의 지식으로만 확인됐다 — 엔진에 없으면 파싱 단계에서 깨지니 먼저 문서(엔진 판의 클래스 참조)로 확인하고, 없으면 ①을 빼고 ②만으로 간다(보고서에 적는다).
  - 사다리(한 번만): 고친 뒤에도 거푸 찍은 두 번이 다른 장이 남고 그 장이 트윈과 무관하면(결투 장의 간격 보간 등) — 창으로 찍는 줄에 `--fixed-fps 60`을 주고 기다림을 프레임으로 센다(`SETTLE_FRAMES` 54 ≈ 900ms, ① · ②는 그대로). 그래도 남으면 멈추고 장의 이름과 화소 차를 보고한다(6절 U4). 사다리 둘째 칸은 다른 찍기 도구에 옮기지 않는다.
- **D3 (1442) 해시 견줌은 러너의 보고이고 판정이 아니다.** `run_ui_shots.ps1`에 `-Baseline <폴더>`(`-Shots`와 함께)와 `-CompareOnly`를 더한다. PNG마다 SHA-256으로 `hash,<장>,same|diff|new|gone`, 끝에 `HASH SAME a DIFF b NEW c GONE d` 한 줄. 찍는 실행에서는 `RESULT:` 줄에 닿지 않는다(고친 장이 다른 것은 바라는 일이라서 — 어느 장이 달라야 하는지는 계획이 적고 메인이 견준다). ASCII만.
  - `-CompareOnly`는 **Godot 찾기와 가져오기보다 앞에서** 갈라진다(Godot를 돌리지 않는다). 끝 줄은 `COMPARE: OK (SAME a DIFF b NEW c GONE d)`이고 종료 코드 0이다 — 다름이 있어도 0이다(판정은 메인이 한다). 두 폴더 가운데 하나가 없거나 `-Shots` · `-Baseline`이 빠지면 `COMPARE: FAIL (<까닭>)`과 종료 코드 1이다.
  - **가져오기 직후의 첫 찍기**(055-5의 둘째 꼴 — 버튼의 종이 무늬 화소)는 고치지 않고 잰다(V1 ③). 거기서만 다르면 러너 머리 주석에 "바탕은 가져오기 뒤 한 번 찍고 버린 다음 찍는다" 한 줄을 남기고 BACKLOG에 장의 이름을 적는다. `paper_grain.gd`는 동기로 짓는 그림이라 까닭이 아니다(읽음).
- **D4 (1443) 넘침 판정은 두 줄 `helpfit,` · `counterfit,`**(`counter,`은 `part_counter_shots.gd`가 쓰는 이름이라 피한다). `-Resolution`을 준 실행에서는 판정하지 않는다(`fit,`의 꼴). 판정의 대상과 정의는 실행 전에 여기서 굳힌다.
  - `helpfit,help,<글 바닥>,<VBox 바닥>,<판 바닥>,<버튼 위>,<틈>` — 판 = `HelpScreen` 아래 첫 `PanelContainer`, VBox = 그 안의 `VBoxContainer`(`Ui.add_panel`이 돌려준 단), 글 바닥 = VBox 안 모든 보이는 `Label`의 전역 바닥의 최대, 버튼 = `HelpClose`, **틈 = VBox 바닥 − 글 바닥**(StyleBox · 여백이 섞이지 않게). **판정**: 글 바닥 ≤ VBox 바닥 · 판 바닥 ≤ `HELP_RECT`의 바닥(620 — `title.gd`를 `preload`해 상수에서 읽는다, 판이 자라지 않았다) · 판 바닥 ≤ 버튼 위. 틈은 판정하지 않고 RESULT 줄에 적는다(059의 "바짝 붙는다"를 수로).
  - `counterfit,<장>,<말풍선 폭>,<말풍선 높이>,<말풍선 글 바닥>,<아래 줄 겹침 수>,<아래 줄 가장 좁은 틈>,<먼 끝 x>,<먼 끝 y>` — 카운터 씬인 장마다 한 줄(`_node.scene_file_path == Session.COUNTER_PATH`).
    - **말풍선** = `Dialogue` 글에서 위로 올라가 **처음 만나는 `PanelContainer`**(지금 나무에서는 증조부모). 못 찾으면 `counterfit,<장>,nopanel` 한 줄을 내고 러너는 실패로 본다. 말풍선 글 바닥 = 그 판 안 모든 보이는 `Label`의 전역 바닥의 최대.
    - **아래 줄** = 카운터 노드에 **바로 붙은** 보이는 `Label`(글이 빈 것은 뺀다)과 `Button` 가운데 **전역 상자의 위가 y ≥ 510(말풍선 바닥)인 것**. 지금 나무에서는 `Haggle` · `SwitchSide` · `Proceed` · `Decline` · `Quit` · `DeclineNote` · `TaleNote` · `AcceptNote` · `QuitNote`다. 머리 줄(`Header` · `ReputationLabel` · `GuestNote` · `InjuryNote` · `WardNote`)은 재지 않는다.
    - **상자**: 버튼과 줄바꿈 글은 전역 사각형이다. 줄바꿈 없는 `Label`은 글자가 차지하는 가로 폭(`get_theme_font("font")`의 `get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, get_theme_font_size("font_size"))`)을 `horizontal_alignment`대로 사각형 안에 놓은 상자이고 높이는 사각형 그대로다. 오른쪽 맞춤의 `TaleNote`는 사각형이 560px라 사각형으로 재면 `QuitNote`와 헛겹침이 나기 때문이다.
    - **겹침** = 두 상자의 교차 폭 ≥ 2px **그리고** 교차 높이 ≥ 2px인 쌍(줄 상자의 1px 맞닿음 — `DeclineNote`(662) 바로 아래 684의 `TaleNote` 같은 — 을 겹침으로 세지 않는다). **틈** = 겹치지 않는 쌍 가운데 가로 또는 세로로 마주 선 두 상자 사이의 가장 작은 거리(맞닿으면 0 이하로 적힌다).
    - **판정**: 말풍선 폭 · 높이가 정한 값(830 · 440 — 줄이 한 줄에 안 들면 판이 자란다) · 말풍선 글 바닥 ≤ 510 − 16 · 아래 줄 겹침 0 · 먼 끝 ≤ 1280 · 720. 틈은 판정하지 않고 장마다 적는다(059-10의 10픽셀).
  - 러너는 `state,` 줄의 장 이름이 `counter-`로 시작하거나 `pair-counter` · `menu-counter` · `quit-confirm`인 장마다 `counterfit,` 줄이 정확히 하나인지도 본다(기대 수는 `state,` 줄에서 센다 — 박지 않는다).
  - **넘치는 장이 나오면**: 화면은 고치지 않는다. 그 장의 이름과 줄을 러너의 `$knownFit` 목록(처음에는 비었다)에 넣고 주석으로 BACKLOG의 새 줄을 가리킨다 — 판정은 그 장의 그 칸만 건너뛰고 줄은 그대로 낸다. 사용자에게 묻는다(6절 U3). 위의 정의(대상 · 2px)를 실행 뒤에 바꿔 통과시키지 않는다.
- **D5 (1444) 가림 빈틈의 장 `-open`**(053b-1). 뿌리 · 변주의 `cover_columns`가 빈 것이 아닌 길마다 **교전에서 하나**를 더한다(`<기존 이름>-open`). 놓는 법: 지금의 `_pose`대로 예비 동작 `PROGRESS`까지 가서 뷰를 `setup`한 뒤(`-hit`과 같은 차례 — 판정 뒤에는 `setup`을 다시 부르지 않는다), tick마다 지금 타격의 칸(`brain.current_attack.direction`, `current_height()` · 없으면 중단)에 조준하고 막기를 쥔 채 `core.spike_live()`가 참이 될 때까지 걷고(상한 6초), 참이 된 뒤 `OPEN_SETTLE` 0.15초 더 걸어 `_display_time` · `_update_views(0.0)`로 찍는다. 빈틈이 확률로 안 열리면 장이 서지 않으니 이 장의 상대 사본은 `with_opening(1.0)`이다(상대 데이터는 고치지 않는다). 줄 `cover,<장>,<가린 줄>,<tell|live|none>` — 가린 줄은 방향 번호를 `+`로 잇는다(예 `0+2`, 칸 구분자 `,`와 부딪히지 않게). 가림 길의 모든 장(멀리 · 교전 · 밀착 · `-open`)에 낸다(`CoverMarks.cover_marks_of`에서). **러너 판정**은 마지막 칸(`$cols[-1]`)으로 한다: `-open` 장은 `live`, 교전 · 밀착 장은 `tell`, 멀리는 판정하지 않는다(`meet,`의 꼴). 장 수는 데이터에서 나온다(1단 코르넬리아의 가림 길 수만큼 늘고, `-Tier`를 주면 그 단의 수).
  - 판 W2-C-16(빈틈의 실선이 그녀의 몸 위 · 무대 위에서 읽히는가)은 사용자가 나중에 본다 — 이 계획은 볼 장을 만든다.
- **D6 (1445) 차례는 기댐을 따른다**: 가(찍기가 해시로 같아야 다 · 라의 "다른 장" 견줌이 선다) → 나(같은 실행에 얹는 판정) → 다 → 라. 재미를 더하는 일이 아니라 앞당길 것이 없다.

## 4. 작업 목록

코드는 Sonnet 하위 에이전트가 쓰고 메인이 diff를 읽는다. 구현자 지시에 박을 것: ① 타입 있는 배열에 삼항 · `+`로 배열 리터럴을 넣지 않는다(`Array[int]`에 `[a] if c else [b]` 금지 — 059의 1313b) ② `class_name` 없는 스크립트는 `preload`로 부른다(`title.gd` · `day_ui.gd` · `game_session.gd` — T197의 1313h) ③ `:=`의 오른쪽이 Variant(`get()` · `call()` · 사전 값)면 타입을 적는다 ④ 쓰려는 새 이름(`target_label` · `label_for` · `part_name` · `helpfit` · `counterfit` · `nopanel` · `settle,` · `HASH SAME` · `COMPARE:` · `-Baseline` · `-CompareOnly` · `$knownFit` · `OPEN_SETTLE` · `-open` · `cover,`)과 쓰려는 엔진 함수(`get_processed_tweens` · `is_running` — D2의 지시)를 Grep · 문서로 확인한다 ⑤ 기대 수는 상수로 박지 않고 데이터 · 출력에서 센다 ⑥ 고친 자리를 다시 읽는다 · 로드한 자원은 고치지 않고 `duplicate()` 사본을 고친다 · 러너는 ASCII만 · 범위 밖은 보고만. 주석은 "왜"만 한 줄(결정 번호).

| # | 작업 | 대상 | 완료 확인 |
|---|---|---|---|
| 0 | 사실 다시 세기: `TEST_FILES`의 파일 · 테스트 수(기대 65 · 243), 조각 표(HANDOFF의 스물셋 + `measure_bot_tests`), UI 장 83과 그 가운데 카운터 씬인 장의 수(`_plan`에서), `TargetPartCondition`을 쓰는 의뢰 수와 그 가운데 `target_part = 1`(모자)인 것, 코르넬리아 1단 · 마지막 단의 가림 길 수, 두 나무의 DECISIONS에 `^- 144\d\.` 0 · `tests/`에 `T22[78]` 0, **몰이의 글을 띄우는 장의 집합 S**(아래), 규칙 세션에 알림(4절 끝) | 읽기만(+ S의 `select-story` 칸은 V0의 `state,` 줄) | 다른 수는 보고서 3번에 적고 그 수로 간다. S를 보고서에 적는다 |
| V0 | 바탕(코드 전): 가져오기 한 번 → UI 창 찍기 **두 번**(B1 · B2, `-SkipImport`, 각 `-Shots`), 패턴 찍기 헤드리스 기본과 `-Only opponent_08 -Tier last` 헤드리스의 출력을 UTF-8 파일로. 한 호출에 실행 하나 | verifier | 파일 넷 · B1과 B2의 해시 차(`-CompareOnly`가 생기기 전이라 verifier가 `Get-FileHash`로 장 이름만 센다 — 055-5의 흔들림의 지금 수) |
| 1 | 트윈 · 자리를 기다리는 찍기(D2) · `settle,` 줄 | `tests/ui_shots.gd`(147~173행의 `_process`, 상수 둘, `Ui` preload) | V1 |
| 1b | 해시 견줌(D3 — `-CompareOnly`는 Godot 찾기 앞) · `settle,…,timeout` 판정 · 머리 주석 | `tests/run_ui_shots.ps1` | V1 |
| 2 | 넘침 판정(D4): `_help_lines` · `_counter_lines`를 `_book_lines` 곁에 · `_process`에서 부름 / 러너의 판정 둘과 장 수 견줌 · `nopanel` 실패, `$knownFit` 빈 목록 | `tests/ui_shots.gd`, `tests/run_ui_shots.ps1` | V1 |
| V1 | ① `run_ui_shots.ps1`(창) R1 → R2 → R3, 모두 `-SkipImport`, 가져오기는 R1 앞에 한 번 ② `-CompareOnly`로 R2 : R3 — **`COMPARE: OK (SAME 83 DIFF 0 NEW 0 GONE 0)`** ③ R1 : R2와 B2 : R2의 diff 장 이름을 적는다(R1 : R2가 다르면 D3의 가져오기 꼴, B2 : R2가 다른 장은 카운터 씬 장 안이어야 한다 — 밖이면 멈추고 까닭부터) ④ R2의 `RESULT: OK`(새 판정 포함) · `settle` 줄 0 · `nopanel` 0 · `helpfit` 한 줄 · `counterfit` 줄 수 = 카운터 씬 장 수 · 틈의 수(도움말 하나 · 카운터 장마다)를 표로 ⑤ 헤드리스 실행도 `RESULT: OK`(`helpfit` · `counterfit`은 헤드리스에서도 나온다 — 글꼴 셈이 같은지 창 실행의 줄과 기계로 견줘 다른 줄 0) | verifier | 전부. ②가 안 되면 D2의 사다리 한 칸 → 다시 V1 ①②. 넘치는 장이 나오면 D4의 끝대로 |
| — | 커밋 C1(작업 1 · 1b · 2) | 메인 | — |
| 3 | 조건의 이름 칸(D1) | `scripts/commission/target_part_condition.gd`(칸 하나 · `label_for` · `_target_name()`의 한 갈래, 머리 주석 한 줄), `data/commissions/variants/boar_drive.tres`(`condition_ribbon`에 한 줄) | T227 |
| 3c | 결투 HUD의 이름(D7): static `part_name` 하나, 666행 · 817행의 `DT.PART_NAMES[…]`를 `part_name(_commission, …)`으로. 255행 0줄 | `scripts/duel/duel_hud.gd` | T228 · diff가 함수 하나와 두 줄 |
| 3b | **T227 "조건 글의 부위 이름을 의뢰가 덮어쓴다"** — ① 칸이 빈 조건의 글이 지금과 글자까지 같다: 모자 · 유효타만의 `describe()` = `"모자로 끝내기 — 유효타만 본다. 모자에 유효타 한 번. 스침은 어디든 괜찮고, 다른 곳의 유효타는 감점."`, 다리 · 스침도 = `"다리만 — 스침도 본다. 다리에 유효타 한 번. 다른 곳은 스치기만 해도 감점."`, 모자 유효타 기록의 `check_end()` = `"모자에 유효타"`, `label_for(어느 부위든)` = "" ② 사본에 `target_label = "리본"`: `describe()` = `"리본으로 끝내기 — 유효타만 본다. 리본에 유효타 한 번. 스침은 어디든 괜찮고, 다른 곳의 유효타는 감점."`, `check_end()` = `"리본에 유효타"`, `explain()`의 모든 줄에 "모자"가 없고 부위 이름 자리가 "리본"(넣음 · 못 넣음 두 기록), 스침도 갈래는 `"리본만 — …"`, `label_for(모자)` = "리본" · `label_for(몸통)` = "" ③ 판정 그대로: 손으로 지은 기록 여섯(모자 유효타 · 몸통 유효타 뒤 모자 · 스침만 · 빈 기록 · 다른 부위 스침 여럿 뒤 모자 · 유효타 없음)에서 칸이 빈 사본과 "리본" 사본의 `evaluate()`가 같고 `check_end()`의 빔/참이 같다 ④ 데이터: `boar_drive.tres`의 조건이 `target_part` 모자 · `target_label` "리본"이고, 의뢰 나무(`CommissionLibrary.load_tree`) 전체에서 `target_label`이 빈 것이 아닌 `TargetPartCondition`을 가진 의뢰 파일이 `boar_drive.tres` 하나뿐이다(다른 의뢰는 그대로 — 수는 나무에서 센다). 기록의 `ATTACK` 이벤트 꼴은 `boar_drive_tests.gd`가 이미 쓰는 꼴을 따른다 | `tests/boar_drive_tests.gd`(`list()`에 한 줄) | 조각 통과 |
| 3d | **T228 "몰이의 결투 화면은 '리본'만 쓴다, 다른 판은 그대로"** — ① `DuelHud.part_name`: `boar_drive`(모자) → "리본", 그 의뢰의 다른 부위(머리 · 몸통 · 다리) → `PART_NAMES` 그대로, `feather_cut`(모자를 노리나 칸이 빔) · 의뢰 없음(`null`) → "모자" ② 결투 씬으로(`scene_tests.gd`의 `_spawn_duel` · `_aim_text` 꼴을 이 파일에 옮겨 쓴다 — 그 파일은 부르지 않는다): 몰이 판에서 모자 칸(윗줄의 모자 갈래 — 칸은 `core.current_aim_part() == 모자`로 찾는다)의 조준 글이 "→ 리본"을 담고 "모자"를 담지 않는다. 깃털 자르기 판과 자유 결투(모자 없음 → 같은 칸이 다른 부위)의 같은 칸 조준 글은 지금 꼴 그대로(깃털은 "→ 모자") ③ 몰이 판의 모자 칸에서 조준 패널의 `offset_top`과 조준 글의 줄 수(`get_line_count()`)가 `target_label`을 비운 의뢰 사본의 판과 같다(원칙 4 — 자리 · 줄이 그대로) ④ 기록 줄: 몰이 판의 HUD에 손으로 지은 `ATTACK` 이벤트(모자 · 스침 1칸 / 스침 2칸 / 유효타 / 막힘(피함 · 섣부름 · 런지 아님) / 런지 스침)를 `_describe`로 돌린 글이 "리본"을 담고 "모자"를 담지 않으며, 깃털 판의 같은 이벤트 글은 "모자"를 담고, 두 글은 그 낱말을 빼면 같다. 이벤트의 칸은 `_describe`가 읽는 열쇠를 다 채운다(817~851행을 읽고) | `tests/boar_drive_tests.gd`(`list()`에 한 줄) | 조각 통과 · 테스트 수 = 작업 0의 수 + 2 |
| V2 | ① 전체 조각 전부 통과(작업 0의 수 + 2, 어림 245) ② 골든 `EVENT DIGEST OK 36 skipped 0`(데이터 해시에 닿지 않는다 — `data_sha`까지 같아야 한다) ③ 스모크 `VERIFY: OK (smoke)` ④ UI 창 찍기 R4(`-SkipImport`) : R3 `-CompareOnly` — **diff 장이 정확히 S**이고 그 밖은 0(NEW · GONE 0). R4의 `RESULT: OK`와 S의 카운터 장의 `counterfit` 판정 통과 ⑤ 패턴 찍기 헤드리스 기본 출력이 V0와 글자까지 같다(몰이 결투 장이 없다 — HUD의 갈래가 다른 판에 새지 않는다) ⑥ `git diff --stat C1 -- scripts scenes data assets`가 세 파일(`target_part_condition.gd` · `boar_drive.tres` · `duel_hud.gd`) | verifier (+ 메인이 `counter-boar-drive.png` · `counter-week2-day12.png` 두 장을 읽는다 — 조건 줄이 "리본으로 끝내기 — … 리본에 유효타 한 번") | 전부 |
| — | 커밋 C2(작업 3 · 3b · 3c · 3d) | 메인 | — |
| 4 | 가림 빈틈의 장(D5): `-open` 장의 계획 · `_pose`의 갈래 · `_report_cover` · 상수 `OPEN_SETTLE` | `tests/pattern_shots.gd` | V3 |
| 4b | `cover,` 판정(마지막 칸) · 머리 주석(ASCII) | `tests/run_pattern_shots.ps1` | V3 |
| V3 | ① 헤드리스 기본 실행 `RESULT: OK` — V0의 출력에서 `-open` 장의 줄 · `cover,` 줄 · `PATTERN SHOTS OK n` 줄 · `RESULT:` 줄을 뺀 나머지가 글자까지 같다(기계 견줌). 뺀 두 줄은 따로 본다: n = V0의 n + 작업 0의 1단 가림 길 수, `RESULT: OK` ② `-Only opponent_08 -Tier last` 헤드리스 — 같은 견줌(n은 마지막 단의 가림 길 수만큼), `-open` 장마다 `cover,…,live` ③ 같은 인자로 창 실행 `-Shots` 한 번 — 메인이 `-open` 장 한 장과 그 길의 교전 장 한 장을 읽는다(점선 → 실선 · 빗금이 서고, 귀띔 "송곳 — 빈 줄: …"이 선다) | verifier (+ 메인이 두 장) | 전부 |
| — | 커밋 C3(작업 4 · 4b) | 메인 | — |
| 5 | 문서: DECISIONS("계획 062" 절 1440~ · 실행 줄), CLAUDE.md(4장 `TARGET_PART` 줄에 "의뢰가 조건 글 · 결투 화면의 조준 줄 · 기록 줄의 부위 이름을 덮어쓸 수 있다(`target_label` — 몰이의 리본, 계획 062)", 9장의 062 마디, 11장 확인 표의 UI 줄에 `-Baseline` · `-CompareOnly`, 패턴 줄에 `-open`), BACKLOG(닫음 059-3 · 055-5(둘째 꼴이 남으면 그 줄만 남김) · 060-5 · 059-4 · 053b-1, 528~529행의 넘겨받은 055-5에 꼬리, 059-10에 "틈의 수는 `counterfit` 줄" 꼬리, 새 절 "계획 062에서 미룬 것" — 결투 화면이 조작 안내를 띄울 때의 `heavy_parts`(D7), 카운터 머리 줄의 겹침은 재지 않는다(D4), U3 · U4의 답이 없으면 그 줄), HANDOFF(1번 맨 위 문단 · 3번에 판 W2-C-16의 장 명령), 보고서 `docs/reports/062-cleanup-2.md` | 문서 | 커밋 C4 |

**몰이의 글을 띄우는 장의 집합 S**(작업 0이 코드에서 세고 V2 ④의 기대로 쓴다): 카운터 장 가운데 지금 손님이 `boar_drive`인 것 — `counter-boar-drive` · `counter-week2-day12`(작업 0이 `_plan`의 함수와 일정 · 플래그를 읽어 다른 장이 없는지 확인) — 그리고 연습 장 `select` · `select-spare` · `select-story` · `select-posture` 가운데 고른 의뢰(`load_tree` 차례의 번호 — `select-story`는 V0의 `state,` 줄의 번호)가 `boar_drive.tres`인 것. `select-many`는 시험 의뢰라 들지 않는다. 몰이의 결투 장은 어느 찍기에도 없으니 D7이 더하는 장은 0이다.

**고칠 파일과 규칙 세션(R04)의 파일**:

| 이 계획 | 줄 | R04가 고치는가 |
|---|---|---|
| `scripts/commission/target_part_condition.gd` | 9~13행 곁에 칸 하나, 새 `label_for`, 52~53행 `_target_name()` | 아니다(R04는 `commission_condition.gd` · 새 `disarm_condition.gd`) |
| `scripts/duel/duel_hud.gd` | 새 static `part_name`(`heavy_parts` 곁), 666행 · 817행 | 아니다(R04의 게이지 줄은 "`duel_hud.gd:689~694` 코드 0줄") |
| `data/commissions/variants/boar_drive.tres` | 10~14행의 `condition_ribbon`에 한 줄 | 아니다 |
| `tests/boar_drive_tests.gd` | `list()`(31~34행)에 두 줄 · 끝에 T227 · T228 | 아니다 |
| `tests/ui_shots.gd` | 40~41행 곁 상수, 147~173행 `_process`, 1184행 곁에 함수 둘 | 아니다(R04는 `feel_shots.gd`) |
| `tests/run_ui_shots.ps1` | 머리 주석 · `param` · Godot 찾기 앞의 `-CompareOnly` 갈래 · 끝의 판정 묶음 | 아니다 |
| `tests/pattern_shots.gd` · `tests/run_pattern_shots.ps1` | 계획 짓기(101~126행) · `_pose` · `_process` · 새 `_report_cover` / 판정 | 아니다 |

**규칙 세션(`C:\godot\bravi-r02b`)에 알릴 것**(메인이 작업 0에서): ① 062는 결정 1440~1449 · 테스트 T227 · T228을 쓴다(R04는 1450~1479 · T335~T338로 옮겼다 — 확인됨) ② `target_part_condition.gd`에 칸 `target_label`과 `label_for` — `DisarmCondition`이 `_target_name`의 꼴을 빌려 쓰면 그 갈래를 안다 ③ `duel_hud.gd`에 static `part_name`과 666 · 817행 — R04가 HUD의 기록 줄에 무장 해제의 글을 더한다면 부위 이름은 `part_name(_commission, …)`을 쓴다 ④ UI 찍기가 트윈 · 자리를 기다리고 넘침 판정 둘(`helpfit,` · `counterfit,`)이 선다 — R04의 새 의뢰는 카운터 장이 없어 닿지 않지만 연습 화면의 장(`select-*`)의 해시는 합칠 때 바뀐다(바라는 일) ⑤ 패턴 찍기에 `-open` 장과 `cover,` 줄.

## 5. 위험

- **트윈 목록이 그 트윈을 못 볼 수 있다**(엔진 함수의 뜻이 이 판에서 다르면): `Client` 자리 조건이 그물이고, 둘 다 못 잡으면 D2의 사다리.
- **넘침 판정이 지금의 장에서 깨질 수 있다**(059는 "든다"고 읽었지만 수로 잰 적이 없다): 화면을 고치지 않고 알린다(D4 끝, U3). 대상과 2px 정의는 실행 전에 굳혔다.
- **글꼴 셈이 헤드리스와 창에서 다를 수 있다**: V1 ⑤가 견준다. 다르면 판정을 창 실행에만 걸고 그 사실을 러너 주석과 보고서에 적는다.
- **"리본"과 "모자"의 글자 폭이 달라 조준 글의 폭이 몇 px 다를 수 있다**: 자리(`offset_top`)와 줄 수는 같아야 하고(T228 ③), 폭은 판정하지 않는다 — 조준 패널은 글에 맞춰 자라는 판이 아니다(바뀌면 V2 ④가 다른 장으로 잡는다 — 몰이 결투 장은 없다).
- **가림 빈틈의 장이 안 설 수 있다**(막기를 쥐고 따라가는 손이 어느 길에서 칸을 놓치면): 상한 6초 뒤에도 `spike_live()`가 거짓이면 `cover,…,none`이 나와 러너가 실패로 본다 — 그 길을 보고하고 장의 놓는 법만 고친다(판정 · 데이터는 그대로).
- **합칠 때**: R04와 겹치는 파일은 0이고 번호도 갈렸다(위 알림).

## 6. 사용자 결정 필요

**막는 것**: 없다(059-3 · U2는 답이 있고, 나머지는 도구다).

**막지 않는 것**(답이 없으면 적힌 대로)
- **U3 넘치는 장이 나오면**(V1 ④에서만): 그 장을 고칠지(화면을 고치는 새 계획 — 판 줄이기 · 글 줄이기) / 그대로 둘지. 답이 없으면 `$knownFit`에 남긴 채 BACKLOG에 둔다. 059-10(카운터 귀띔의 10픽셀)은 이 판정에서 겹침이 아니라 틈으로만 보이며 판 W2-J-7 · 규칙 세션의 몫 그대로다.
- **U4 사다리 끝에도 흔들리는 장이 남으면**: 장의 이름과 화소 차를 보이고 "그 장은 해시 밖으로 / 더 판다" 가운데 묻는다. 답이 없으면 해시 밖 목록(러너 주석)에 둔다.
- 판 W2-C-16(가림 빈틈의 실선이 읽히는가)은 이 계획이 만든 장으로 사용자가 2주차의 판과 함께 본다. 몰이의 결투 화면에서 "리본"이 손에 맞는지는 판 W2-I(058c)를 볼 때 함께 본다.

(U2는 닫혔다 — 1절의 사용자 답, D7.)

## 7. 검증

- 차례표: Godot 묶음 앞에 `tests/wait_turn.ps1 -Name plan-062`(메인이 먼저 받는다), 끝나면(실패해도) `-Release`. V0~V3 사이에 다른 세션이 기다리면 반납하고 다시 받는다.
- verifier: 한 번에 Godot 하나, 한 호출 3분 안(timeout 175000), 백그라운드 금지, 명령 하나씩, 출력은 UTF-8 파일, 바탕(V0)을 코드 앞에 찍고 기계로 견준다. UI 창 찍기 한 번이 3분에 못 들면 멈추고 메인에게 알린다(장을 둘로 가르는 인자는 이 계획에 없다). `-CompareOnly`는 Godot를 돌리지 않아 차례표 밖이어도 되지만 같은 묶음 안에서 부른다.
- playtester는 부르지 않는다. 장은 메인이 읽는다(V2 두 장 · V3 두 장).
- 커밋: C0 계획 → C1 찍기의 기다림 · 해시 · 넘침 판정 → C2 리본(조건 · HUD · 테스트) → C3 가림 빈틈의 장 → C4 문서. push는 사용자가 시킬 때만.

## 8. 검토 대응 (v1 → v2)

| ID | 대응한 자리 |
|---|---|
| T1 | 3절 D4 `counterfit`의 "말풍선" — `Dialogue`에서 위로 올라가 처음 만나는 `PanelContainer`(지금은 증조부모), 못 찾으면 `counterfit,<장>,nopanel`로 러너 실패. 1절에 `add_panel`의 나무. 4절 작업 2 · V1 ④에 `nopanel` 0 |
| T2 | 4절 "몰이의 글을 띄우는 장의 집합 S"(`counter-boar-drive` · `counter-week2-day12` + 연습 장 넷 가운데 몰이를 고른 것 — `select-story`는 V0의 `state,` 줄), 작업 0이 S를 센다, V2 ④의 기대 = 정확히 S, 메인이 읽는 장에 `counter-week2-day12.png`. 1절에 근거(`day_12.tres:15` · `load_tree`의 차례) |
| T3 | 3절 D4 — 아래 줄의 대상을 "직계 보이는 Label · Button 가운데 상자의 위가 y ≥ 510"으로 실행 전에 굳히고 머리 줄은 재지 않는다. 겹침은 교차 폭 · 높이 모두 ≥ 2px(줄 상자의 1px 맞닿음 — `DeclineNote` 아래의 `TaleNote` — 도 헛겹침이 되지 않게). 1절에 머리 줄의 노드 |
| 사용자 답 U2 | 1절(답 원문 · 결투 화면의 세 자리와 255행의 화면), 2절 가름 다, 3절 D7(1446 — `part_name` 하나 · 666 · 817행, 255행은 고치지 않는 까닭, 원칙 4), 4절 작업 3c · 3d(T228) · V2 ⑤ ⑥, 4절 끝의 파일 표와 알림 ③, 6절에서 U2를 닫음 |
| 비차단(디자인) | D7의 "까닭" 줄 — 조건 줄과 조준 줄의 이름이 갈리는 것, CLAUDE.md 3장의 "머리 · 리본 · 리본" |
| 비차단(기술) | 머리의 번호 줄과 알림 ① — R04는 1450~1479 · T335~T338. D2 — 트윈 없음 그리고 `Client.position.is_equal_approx(Ui.CLIENT_POS)`, 상한 5초, `Ui` preload, 엔진 함수가 없으면 자리 조건만으로. D5 — 가린 줄은 `+`로 잇고 러너는 `$cols[-1]`. V3 ① — `PATTERN SHOTS OK n` · `RESULT:` 줄을 빼고 따로 본다. D4 — `helpfit`의 틈은 VBox 바닥 − 글 바닥. D3 — `-CompareOnly`는 Godot 찾기 · 가져오기 앞에서 갈라지고 끝 줄 `COMPARE: OK (…)` · 종료 코드 0, 폴더가 없으면 `COMPARE: FAIL` · 1 |
