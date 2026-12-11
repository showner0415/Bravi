# 072 — 1막의 끝: 막간 판 · 칼집의 끝 모습 · 막간 카드와 이름 · 막간 손님 판(안셀모 × 바스티아노)

- 계획 번호 072, 버전 **v1.1**(2026-12-11)
- 고침 v1.1(메인 — 결정 7110, 1회차 design APPROVE · tech REVISE): **T1** storyfit의 이름 목록 둘 · 작은 글 위 끝 칸과 판정(C2 ④ · R1) · **T2** `_untied` · `_sign`을 `add_child` 앞에 · 오리 꼴은 `parent.get("day")` · 찍기 장의 `push_error`(C1 ⑤ ⑥ · C2 ④)
- 단계: 1~6단계 끝, 진행 중 ① 메인 스토리(로드맵 `docs/plans/074-story-expansion-roadmap.md` 398행의 072 줄을 `docs/plans/091-long-run-roadmap.md` 2161 · 2164 · 2180 · R5가 "1막의 끝"으로 고침). 6단계 안의 묶음 — 단계를 넘지 않는다.
- 번호: 결정 **2689~2700**(후보 — `DECISIONS.md`에 `^- 2689.`~`^- 2700.` 0건 확인함), 새 테스트 id **T449 · T450**(다음 빈 번호 **T451**)
- 작업 나무 `C:\godot\bravi-096e2`, 가지 `story-072`(바탕 11180bd — 090 끝). 차례표 이름 `story-096e2`. 걷기 · 골든 산출 폴더 `C:\godot\bravi-072-gold\`(나무 밖)
- 검토: **두 검토** — 일정(날 목록 밖 이야기 하나 · 다시 온 몫의 줄), 저장의 표시 하나(`story.interlude.1`), 화면 넷(카운터 글 판 · 벽 칼집 · 폐점 카드 · 처음 화면)이 걸린다. 판정 규칙 0줄.
- 같은 번호의 다른 파일 `docs/plans/072-act1-ending.md`(겹쳐 시작한 세션 bravi-72의 계획 — 그 세션은 손을 뗌)는 이 파일이 대신한다 — 메인이 지웠다.

## 사용자에게 물을 것

**없음(막는 물음 0).** 072의 뜻(게임의 끝이 아닌 1막의 끝)은 091 2161 · 2180이, 이름 · 자리 · 글은 2180("064의 `story.ending.*` 이름은 072가 막에 맞게 고른다")이 072에 맡겼다. 아래 결정은 모두 **메인이 대신 고름**이다.

사용자 판(074 398행 "처음 화면 · 저장의 표시")은 1막 끝 판 **S-L-2**(073이 연다)에 물음으로 얹는다(C4). 답이 없으면 이 계획의 값 그대로 간다.

| # | 물음(S-L-2) | 이 계획의 값(권함) | 다른 답이면 바뀌는 것(되돌리기) |
|---|---|---|---|
| Q-a | 처음 화면 저장 줄 끝 " · 이야기 막간 — 「칼집의 끈」 뒤"가 "이어진다"로 읽히는가 | 그대로 | `StoryText.INTERLUDE_TITLE_FMT` 한 줄(예: " · 이야기 막간"). 테스트는 상수를 읽어 그대로 |
| Q-b | 막간 판(다음 날 아침 한 번)이 게임의 끝처럼 읽히지 않는가(091 R5) | 그대로 | 작은 글 `interlude_sign`(`.tres` 한 칸)이나 판 글 |
| Q-c | 벽의 칼집이 끈 없는 그림으로 바뀐 것이 보이는가 | 그대로 | 그림 0 — 안 보이면 덧계획 072b(칼집 그림 1장, 결정 2023의 몫) |
| Q-d | 니노의 청함이 "칼이 아니라 펜"으로 읽히는가 · 견습 들이기(090)와 엇갈리지 않는가 | 그대로 | 줄 글(`interlude_lines` 한 줄) |

## 근거

- **072의 몫**(074 398행 + 091 2180 363~366행): 막간 화면 · 칼집의 끝 모습 · 갈래 글 · 니노의 견습 청함 · `story.end.edict.*`로 서는 막간 손님. 074에서 남은 것: 보강 7(074 251행 — 4장 `failed`의 "그의 손이었는지 내 칼이었는지"를 "묶인 채로"가 받음), 엔딩 장면의 증인 줄(249 · 267행), 니노 견습의 자리(① 도장 · 090의 견습과 이음 — 354행). 064 1558의 "후일담 둘"(첫 피 × 바스티아노 · 아델레의 가벼운 부탁) 가운데 아델레 판은 088b(`notary_adele_*`)가 이미 섰다.
- **091**: 2161 · R5(446행) "072가 막간의 말과 화면으로 쓴다", 2164 "1막 끝 → 2막 첫 장의 쉼(15~20일)은 ⑪ ⑫와 072의 막간 손님이 채운다", 2165 장 끝 표시는 고정 이름 `story.end.<장>.<끝>` — 읽는 접두는 점까지라 `story.ending.*`과 안 겹침. 2022("98일차 뒤 92~98 되돌이")는 2164 · 2182(날 목록 518 · `loop_from` 512)가 대신한다 → 072는 날 목록을 건드리지 않는다.
- **2185**(DECISIONS 3668행): "1막"이라는 말은 화면에 쓰지 않는다 — 막간의 화면 글은 막 번호 대신 막의 이름 「칼집의 끈」을 쓴다.
- **BACKLOG 071-1 · 결정 1862 · T262 ⑥**(`tests/chapter_tests.gd` 1333~1338행): 5장이 끝난 다음 날 폐점 카드가 비고 처음 화면의 장 이름이 빈 글 — "072가 엔딩을 넣으면 이 줄을 고친다".
- **088 · 088b · 088c**: 5장 증인 줄 여섯(`data/story/chapter_05.tres` `cameos`), 막 끝 이야기 셋(`notary_adele_*` · `redirect_serafina_*` · `matteo_signature_*` — `tests/story_tables.gd` 85~93행 `ACT_END_TALES`, T440, 규칙 `docs/rules/commissions.md` 59행). 088 220행 · 088c 290행: **072의 몫 = 안셀모 S1 · 니노 S1 · 바스티아노 S1**(아델레 +1은 노트 359행대로 3막 S4). 088c 297행: 막 끝 이야기 셋이 5장이 끝난 폐점에 함께 줄에 서 `walkqueue` 3(로드맵 한도는 ≤ 5 — 081 계획 128행 · 074 R2).
- **인물 노트**(`docs/story/characters.md`): 바스티아노 S1(341행), 안셀모 S1(370행), 니노 S1(384행 — "니노의 청함은 펜 쪽으로(072)"), 타데오 S1(569행 — "1막 끝 장면의 증인 한 줄(`knot.physician`)").
- **090**(결정 2680 · 2684): 칼 쓰는 견습은 이름 없는 젊은 검사(`apprentice_hire` — `unlock_any` = `story.end.edict.*` 셋), 니노는 칼 든 손을 잃어 펜 쪽.
- **그림**: `assets/art/counter/scabbard_tied.png` · `scabbard_untied.png` 둘 다 있다(`scripts/day_ui.gd` 35~37행 "끈 없는 것은 072가 엔딩 뒤에 쓴다"). 의뢰인 `clients/anselmo.png` · 상대 `opponent_10`도 있다. **새 그림 0**.
- **지금 코드의 자리**(이 계획이 읽은 줄):
  - 글 판: `DayState.prologue_text()`(`scripts/economy/day_state.gd` 251~261행 — 장 켜짐 · 마지막 장 안 끝남 · `story.prologue` 없음 · 그날의 첫 카운터(`phase == COUNTER` · `index == 0` · `results` · `declined` 빔)) · `mark_prologue_seen()`(264~269행). 카운터(`scripts/commission/counter.gd` 246 · 371~392행 — **규칙 갈래 파일**)가 `ProloguePanel.open(self, text, sign_text)`(간판 줄은 1일차만)로 띄우고 `dismissed`에 `mark_prologue_seen()`.
  - `ProloguePanel`(`scripts/story/prologue_panel.gd`): 판 800×520, 글 왼쪽 170 · 폭 586, 작은 글 `SIGN_Y` 340, 버튼 412. 칼집 자리 `_make_scabbard()`(80~102행 — 묶인 그림만). `_on_go()`(114~119행)가 `dismissed.emit()` 뒤 스스로 떼어 낸다.
  - 벽 칼집: `Ui.add_room(parent)`(`day_ui.gd` 300~308행 — 묶인 그림만, 노드 이름 `ScabbardWall`). 부르는 곳: `counter.gd` 156행 · `closing.gd` 140행 · `settlement.gd` 98행(셋 다 `var day: DayState`를 가짐 — counter 80 · closing 63 · settlement 24행).
  - 처음 화면: `StoryText.title_name`(`story_text.gd` 84~90행 — 마지막 장이 끝나면 빈 글), `scripts/title.gd` 103행이 저장 줄 끝에 붙인다.
  - 폐점 카드: `StoryText.closing_card`(136~189행) — 145~146행 "마지막 장이 끝났고 오늘 끝난 장이 없으면 빈 사전".
  - 증인 줄: `StoryCameo`(flag · text · ends), `StoryText.cameos_for`(108~120행, `CAMEO_LIMIT` 2), `cameo_problems`(349~394행).
  - 장 상태: `StoryLine.state` · `finished` · `ending`(255~263행), `act_flag` · `end_flag`(40~45행), `StoryChapter.act`(49행).
- **걷기는 카운터를 거치지 않는다** — `mark_prologue_seen`을 부르지 않아 골든에 `story.prologue`가 없다(`tests/story_walk*.gd`에 Grep 0건). 막간의 본 표시도 골든에 들지 않는다. 폐점 카드 · 처음 화면 이름도 골든 줄(`walk_line` · `digest_line`)이 읽지 않는다(`story_walk.gd` 403 · 406행 주석). → C1 · C2는 골든 SAME, C3만 골든을 다시 쓴다.
- **2650**(사용자 답 없음 — (가) 늘 해냄 `walkratio,1-end` 40%): 072는 그 기준을 그대로 둔다. 막간 손님 판은 모든 손에서 그 손의 엔딩 날 뒤에 서서 `1-end`에 들지 않는다(088c 2660과 같은 까닭).

## 목표와 범위

이번 계획으로 확인할 결과:

1. **5장(`edict`)이 끝난 다음 날 아침의 첫 카운터**에 **막간 판**이 한 번 선다. 판은 첫머리 판과 같은 꼴이다.
   - 끝마다 본문이 다르다: 해냄 "끈을 풀다" / 못 해냄 · 거절 "묶인 채로".
   - 그 가게의 표시로 고른 줄이 둘까지 붙는다: 니노의 청함 · 보강 7 · 지켜보는 바스티아노 · 도장의 젊은 검사 · 의사 타데오.
   - 작은 글은 "이야기는 다음 막에서 이어진다."이고, 해냄이면 판의 칼집이 끈 없는 그림이다.
   - "문을 연다"로 닫으면 `story.interlude.1`이 적혀 다시 서지 않는다.
2. **칼집의 끝 모습**: 해냄으로 끝나 막간 판을 본 가게는 카운터 · 폐점 · 정산의 벽 칼집이 끈 없는 그림이다(판을 닫는 순간 카운터의 벽도 바뀐다). 못 해냄 · 거절은 묶인 채다.
3. **막간이 이어짐으로 읽힌다**(091 R5):
   - 그 뒤의 폐점 카드가 비지 않는다 — 머리 "막간 — 「칼집의 끈」 뒤"와 끝마다 형편 한 줄.
   - 처음 화면의 저장 줄 끝은 " · 이야기 막간 — 「칼집의 끈」 뒤"다.
   - "1막"이라는 말은 화면에 쓰지 않는다(2185).
4. **막간 손님 판 하나**(사본 셋): 길드장 안셀모가 바스티아노와의 **첫 피** 판을 청한다.
   - 해냄 손: 고친 조례의 첫 판. 못 해냄 · 거절 손: 그대로인 조례 밖에서 조례 쪽 칼이 이 가게를 재 보는 판. 사본 사이에는 글만 다르다.
   - 088b · 088c의 막 끝 이야기 셋 뒤에 다시 온 이야기 길로 선다(날 목록 0줄).
5. **새 칸이 없으면 한 줄도 다르지 않다**: 막간 칸이 빈 장 목록(fixture · `OLD14`)은 판 · 카드 · 이름 · 벽 그림이 지금과 같다. 걷기의 다음 줄은 C1 · C2에서 그대로다: 골든 · `1-end` 비율 · `bandend` · `walkchap` · `walkcameo` · `walkgap`. C3에서 다른 것은 판 하나에서 따라오는 줄뿐이다.

**범위 밖**:
- 2막 — 내용 · 2막 첫 장과 그 `gap_days` · 막이 바뀌는 순간의 알림(097 · 2185).
- 최종 엔딩(3막 로드맵).
- 새 것 — 연계 · 소식 · 상대 · 그림 · 조건. R08의 조건 · 덧조건도 쓰지 않는다.
- 소리(막간 판은 첫머리 판처럼 소리 0).
- 증인 줄 돌려 뽑기(BACKLOG 그대로 — 2697).
- 견습 고용의 규칙 · 값(090).
- 날 목록 · `loop_from`(2182).
- 0줄로 두는 파일: `scripts/commission/*` · `scripts/duel/*` · `scripts/economy/closing.gd` · `settlement.gd` · `scripts/title.gd`.

## 설계 결정

모두 **메인이 대신 고름**.

**2689. 막간 판의 자리 — 끝난 다음 날의 첫 카운터, 첫머리 판을 다시 쓴다. 규칙 갈래 파일은 0줄.**
- `DayState.prologue_text()`가 막간이 남아 있으면 막간 글을 돌려준다(그날의 첫 카운터 조건은 지금 그대로).
  - 그래서 카운터의 `_add_prologue` · `_flow_held` · `_on_prologue_dismissed`(→ `mark_prologue_seen`)가 한 줄도 안 바뀐 채 막간 판을 띄우고 닫는다.
  - 같은 날 장이 끝나는 길(열쇠의 정산 · 돌려보냄)은 그 뒤 `index`나 `results` · `declined`가 차서 판이 그날 안에 서지 않는다. 날 표시를 따로 두지 않는다.
- 작은 글과 끈 없는 그림: `ProloguePanel.open`이 `parent`의 `day`를 읽어 정한다. 벽 칼집: `Ui.add_room`이 `parent`의 `day`를 읽어 정한다.
  - 둘 다 `"day" in parent`이고 `has_method` 확인 뒤 부른다 — 오리 꼴.
  - 까닭: 카운터 · 폐점 · 정산(규칙 갈래 · R03의 파일)을 0줄로 둔다.
  - 깨지는 길: 그 화면들이 `day` 칸 이름을 바꾸면 벽이 조용히 묶인 그림으로 돌아간다 → C2의 찍기 장 둘이 `push_error`로 잡는다.
- 판을 닫는 순간: `ProloguePanel._on_go`가 `dismissed.emit()`(여기서 카운터가 표시를 적는다) 뒤에 `Ui.refresh_scabbard(host)`를 불러 같은 화면의 벽 그림을 바꾼다.
- 대안(기각): 막간 전용 판 · 폐점 화면의 판. 첫머리 판과 같은 꼴이 "가게의 아침"으로 읽히고, 규칙 갈래 파일을 고쳐야 한다.
- 되돌리기 쉬움: 데이터 칸을 비우면 막간이 서지 않는다.

**2690. 표시 이름 — `story.interlude.<막>` 하나만. `story.ending.*` · `story.apprentice_asked`는 만들지 않는다.**
- 갈래는 이미 있는 `story.end.edict.<끝>`(2165)이 진다. 니노의 청함은 "해냄 ∧ 4장 해냄 ∧ 막간을 봄"과 같아 따로 적으면 겹친다.
- `StoryLine.INTERLUDE_PREFIX` = `"story.interlude."`, `interlude_flag(act)` = `"story.interlude.%d"`. 막간 판을 본 표시이고 `story.prologue`와 같은 꼴이다.
- 저장: 새 열쇠 0 · `SAVE_VERSION` 1 · 표시 +1. 예산 테스트(`tests/story_tests.gd` 769행)의 예약 이름 `"story.ending.kept"` · `"story.apprentice_asked"` 둘을 `"story.interlude.1"` · `"story.interlude.2"` · `"story.interlude.3"`(막 셋)으로 바꾼다.
- 되돌리기: 097이 청함 표시를 원하면 `StoryChapter`에 `interlude_flags_kept` 칸 하나를 더한다.

**2691. 막간의 조건 — 막의 마지막 장이 끝났고 다음 장이 아직 안 열림 + 그 장에 막간 칸이 있음.**
- `StoryLine.interlude_now(flags, chapters)`가 조건에 맞는 장을 돌려준다.
  - 지금 장 = 열렸거나 끝난 장 가운데 목록의 가장 뒤(`StoryText.current_index`와 같은 규칙).
  - 그 장이 done이고, 그 막의 마지막 장(`act_last`)이고, `interlude_text_kept != ""`이면 그 장이다. 아니면 null.
- `interlude_pending`은 거기에 "`interlude_flag(그 장의 act)`가 없음"을 더한다.
- 2막 첫 장이 열리면 지금 장이 바뀌어 막간이 저절로 끝난다(097이 아무것도 고치지 않아도 된다).
- 막간 칸이 빈 장 목록(fixture · `OLD14`)은 늘 null이다 — 지금과 같다.

**2692. 칼집 — `unties_scabbard` 칸.**
- `StoryLine.scabbard_untied(flags, chapters)`: `unties_scabbard`가 참인 장 가운데 하나라도 다음 셋을 다 채우면 참이다.
  - done · `kept`.
  - `interlude_flag(그 장의 act)`가 있다.
- 벽은 막간 판을 본 뒤에 바뀐다 — 판이 "그 아침"이다. 막간 판의 그림은 판을 보기 전이라도 해냄이면 끈 없는 그림이다(`DayState.interlude_untied()`).
- 5장이 끝난 그날의 폐점 벽은 묶인 그대로다 — 5장 열림 글 "끈을 맨 그대로"와 어긋나지 않는다.
- 그림 파일이 없으면 지금처럼 묶인 그림이나 코드 도형으로 돌아간다.

**2693. 폐점 카드와 처음 화면.**
- 카드(막간인 날, 오늘 끝난 장이 없을 때):
  - 칸 `head`: `INTERLUDE_HEAD_FMT` "막간 — 「%s」 뒤".
  - 칸 `mood`: 끝마다 형편 한 줄. 안셀모 S1의 두 갈래를 여기 둔다 — 해냄 "고친 조례의 사본" / 못 해냄 "옛 조례를 그대로 읽는다".
  - 칸 `progress`: 다음 장이 있으면 지금 꼴 그대로. 지금은 없음.
  - 칸 `news`: 지금 규칙 그대로. 막의 마지막 장 뒤 소식은 `news_problems` ④가 막아 지금은 0줄.
  - `body` · `prior`는 없다.
- 처음 화면: `INTERLUDE_TITLE_FMT` " · 이야기 막간 — 「%s」 뒤". `%s`는 그 장의 `interlude_title`(데이터 — 「칼집의 끈」)이고, 막 번호는 화면에 쓰지 않는다(2185).
- 5장이 끝난 그날의 폐점(끝 글 + 증인 줄)은 지금 그대로다.

**2694. 판의 글 — 본문 셋 · 줄 다섯(둘까지) · 한도.**
- 본문 `interlude_text_kept` · `_failed` · `_declined`: 110자 · 세 문단 안, 아라비아 숫자 · 큰따옴표 없음.
- 줄 `interlude_lines`: `StoryCameo`를 그대로 쓴다. 줄 하나 40자 · 문단 하나이고, `INTERLUDE_LINE_LIMIT` 2 — 목록 차례로 처음 맞는 둘.
- 판의 글 = 본문 + `PARAGRAPH_GAP` + 줄마다 — 증인 줄과 같은 붙임이다.
- 최악은 110 + 2 × 41 = 192자. 첫머리 판의 160자보다 길어서, 판 안에 드는지를 C2의 storyfit 장 둘이 본다(가장 긴 두 줄을 붙인 꼴).
- 줄의 flag가 될 수 있는 것: 데이터가 남기는 표시(`all_flags`), 앞 장의 끝 표시(`_cameo_end_flag_ok`), **그리고 `story.act.<k>`(k ≤ 그 장의 막)**. `story.act.1`은 1막이 열린 모든 가게에 있으니 "끝으로만 가르는 늘 서는 줄"이 된다.
- 막간 칸은 그 막의 마지막 장만 가진다. 칸이 하나라도 있으면 여덟 글 칸(title · 본문 셋 · sign · mood 셋)이 모두 비지 않아야 한다(`interlude_problems`).

**2695. 니노의 청함 — 줄 하나, 4장 해냄 + 5장 해냄에서만, 펜 쪽.**
- 줄 L1(flag `story.end.scar.kept`, ends kept). 해냄 본문만으로 세우지 않는다 — 4장을 못 해냈거나 거절한 가게의 니노는 말없이 돌아갔거나 다시 오지 않았다(`chapter_04.tres` 40 · 41행). 5장 `letgo` 갈래도 같은 표시로 갈린다.
- 칼 든 손을 잃은 사람이라 "펜을 쥐겠다 · 사연을 받아 적겠다"다(노트 384 · 387행, 2684).
- 090의 견습(칼 쓰는 젊은 검사)과의 이음은 줄 L4가 진다(flag `knot.dojo`) — "아고스티노 사범이 칼 쥘 젊은이 하나를 보내겠다는 쪽지".
  - 도장 연계를 맺은 가게에만 견습의 출처를 귀띔하고, 견습의 글 자체는 출처를 적지 않는다(2684 그대로).
  - 074 354행 "① 도장 · 090의 견습과 이음"이 이것이다.

**2696. 보강 7 · 바스티아노 S1(못 해냄 · 거절) · 타데오 S1 — 줄로.**
- L2(flag `story.end.scar.failed`, ends failed · declined): 4장 못 해냄 끝 글의 "그의 손이었는지 내 칼이었는지"를 받는다(보강 7). 074 251행이 "엔딩의 폐점 줄"이라 한 자리를 막간 판으로 옮긴다 — 폐점 형편 줄은 40자 · 날마다 되풀이라 그 물음을 담기에 맞지 않다.
- L3(flag `story.act.1`, ends failed · declined): 광장 건너에서 가게 문을 보는 바스티아노 — 노트 341행 "조례 쪽 결투사로 남아 이 가게를 지켜본다".
- L5(flag `knot.physician`, ends 빔): 의사 타데오 — 노트 569행.
- 차례 L1 · L2 · L3 · L4 · L5. 2647 "내세우는 조건"(판 셈에 넣는 줄은 걷기의 한 손 이상에 선다)으로 C2 V2가 손마다 본다. 어림:
  - 늘 해냄: L1 · L4.
  - 반반 · 반반b(5장 해냄 · 4장 못 해냄): L4 · L5.
  - 못 해냄 · 다친 손: L2 · L3.
  - 열쇠 거절: L3 · L4.

**2697. 증인 줄 돌려 뽑기(BACKLOG 088c 2664의 새 줄)는 그대로 둔다.** 막간 줄은 5장 `cameos`와 다른 칸이고 둘까지라 5장 증인 줄의 경쟁을 늘리지 않는다.

**2698. 막간 손님 — 안셀모 × 바스티아노 · 첫 피 · piazza, 사본 셋(088b 2653의 길), 글 묶음 둘(088c 2661의 `texts`).**
- 사본 셋 `anselmo_bastiano_kept` · `_failed` · `_declined`: `from_day` 60, 날 목록 밖, 돌려보내면 닫힘. 의뢰 `requires_flags` = [제 끝], `excluded_flags` = 나머지 둘.
- 표 줄의 `texts` = `{"kept": "kept", "failed": "failed", "declined": "failed"}`. 글 칸 `dialogue` · `success_line`만 묶음끼리 다르고, 나머지는 셋이 같다.
- 누가 무엇을 받나:
  - 안셀모 S1(두 갈래)은 사연이 받는다.
  - 바스티아노 S1(해냄 — "고친 조례대로 첫 피의 판")은 판이 받는다.
    - 노트의 "사러 온다"는 "제 이름으로 첫 피의 결투장을 낸다"로 고친다. 바스티아노의 의뢰인 그림이 없고(그림 0) 그는 결투사라 상대로 선다 — 064 1558 "첫 피의 판에 바스티아노가 상대로 돌아온다"와 같다.
  - 못 해냄 · 거절의 그는 조례 쪽 칼로 이 가게를 재러 온다(L3와 같은 사람).
- 조건 `FirstBloodCondition` 기본값(`first_blood_usurer_s1_kept.tres`와 같은 칸) → 대본 줄 `first_ok` · `first_bad`(100 / 40)를 경로만 바꿔 쓴다.
- T404: `opponent_10 × first_blood_condition.gd`는 데이터에 없는 열쇠라 단위 하나이고 `PAIRED` 0줄(`data/`에서 opponent_10은 `scar_nino` · `edict_anselmo`뿐 — Grep 확인).
- 차례는 `day_schedule.tres` `tales` 끝(마테오 셋 다음)이다. 다시 온 몫이 하루 하나라 어림으로 늘 해냄 64 · 반반 85 · 반반b 82 · 열쇠 거절 72 · 못 해냄 90일차다.
- `walkqueue`: 5장이 끝난 폐점의 막 끝 이야기가 셋 → 넷. 로드맵 한도 ≤ 5(081 128행 · 074 R2) 안이다.
- 되돌리기 쉬움: 데이터 6파일 · 표 한 줄 · `day_schedule` 셋.

**2699. 걷기 줄 `walkinterlude`.**
- 꼴: `walkinterlude,<손>,<끝난 날 + 1>,<끝>,<줄 flag | 또는 ->`.
- 5장이 끝난 폐점의 flags로 다음 아침 판의 줄을 셈한다. 판의 줄은 그 밤과 다음 아침의 flags가 같다.
- `-Mode base`(카드 칸을 읽는 모드)에서만 나오고, `walk_line` · `digest_line`은 읽지 않는다(골든 0).

**2700. 테스트 번호.**
- T449(틀 — 시험용 장)와 T450(실제 5장의 막간)을 `tests/story_screen_tests.gd` `list()` 끝(T442 줄 다음)에 둔다. 새 파일이 아니라 `run_tests.gd` · `impact.psd1`의 줄은 0이다.
- C3은 새 id 없이 T440 · T490의 표를 넓힌다.
- 다음 빈 번호 T451.

**판 셈(T424 INFO — 파일마다 하나):**
- 안셀모 +3 · 바스티아노 +3: 사본 셋.
- 니노 · 타데오 · 아고스티노: 줄이 `chapter_05.tres`에 들어 그 파일이 "나오는 판"에 들면 +1. 니노 · 바스티아노 · 아고스티노는 이미 들어 있을 수 있으니 노트를 Grep해 없을 때만 더한다.
- 보고서에는 "플레이어가 만나는 판"으로: 안셀모 3 → 4, 바스티아노 4 → 5(L3 포함), 니노 4 → 5, 타데오 +1.

## 새 데이터 전문

글자 수는 공백 · 문장부호를 넣은 어림이다. 구현자는 글을 고치지 않는다 — 한도에 걸리면 테스트가 잡고, 그때 메인에게 넘긴다.

### ① `data/story/chapter_05.tres`에 더하는 것(C2)

`load_steps` = 지금 값 + 5. `[resource]` 앞, `Resource_cameo_e6` 다음에 sub_resource 다섯:

```
[sub_resource type="Resource" id="Resource_inter_l1"]
script = ExtResource("3_cameo")
flag = "story.end.scar.kept"
text = "니노가 와서 펜을 쥐겠다 했다. 카운터 곁에서 사연을 받아 적겠다고."
ends = PackedStringArray("kept")

[sub_resource type="Resource" id="Resource_inter_l2"]
script = ExtResource("3_cameo")
flag = "story.end.scar.failed"
text = "니노의 그날이 그의 손 탓이었는지 내 칼 탓이었는지, 끈은 답이 없다."
ends = PackedStringArray("failed", "declined")

[sub_resource type="Resource" id="Resource_inter_l3"]
script = ExtResource("3_cameo")
flag = "story.act.1"
text = "광장 건너에서 바스티아노가 가게 문을 오래 보다 갔다."
ends = PackedStringArray("failed", "declined")

[sub_resource type="Resource" id="Resource_inter_l4"]
script = ExtResource("3_cameo")
flag = "knot.dojo"
text = "아고스티노 사범이 칼 쥘 젊은이 하나를 보내겠다는 쪽지를 두고 갔다."
ends = PackedStringArray()

[sub_resource type="Resource" id="Resource_inter_l5"]
script = ExtResource("3_cameo")
flag = "knot.physician"
text = "의사 타데오가 들러 붕대 한 꾸러미를 선반에 얹었다."
ends = PackedStringArray()
```

`[resource]` 끝(`end_text_declined` 줄 다음)에:

```
interlude_title = "칼집의 끈"
interlude_text_kept = "조례가 고쳐진 다음 날 아침, 벽의 칼집에서 세 번 감은 끈을 풀었다. 칼집만 끈 없이 다시 걸었다.
끝을 보지 않는 판이 이제 조례에도 적혔다. 손님은 내일도 온다."
interlude_text_failed = "조례는 그대로 남았다. 광장의 공증인 탁자도 하룻밤 새 치워졌다.
칼집의 끈을 한 번 더 감았다. 그래도 이 가게의 결투는 끝을 보지 않는다."
interlude_text_declined = "끝을 보는 판은 끝내 받지 않았다. 조례는 그대로 남았다.
칼집의 끈을 한 번 더 감았다. 그래도 이 가게의 결투는 끝을 보지 않는다."
interlude_sign = "이야기는 다음 막에서 이어진다."
interlude_mood_kept = "가게 문에 고친 조례의 사본이 붙어 있다."
interlude_mood_failed = "길드 회관에서는 오늘도 옛 조례를 그대로 읽는다."
interlude_mood_declined = "광장에서는 이 가게가 끝을 보는 칼을 피했다는 말이 아직 돈다."
interlude_lines = Array[ExtResource("3_cameo")]([SubResource("Resource_inter_l1"), SubResource("Resource_inter_l2"), SubResource("Resource_inter_l3"), SubResource("Resource_inter_l4"), SubResource("Resource_inter_l5")])
unties_scabbard = true
```

어림: 본문 해냄 ~95 · 못 해냄 ~83 · 거절 ~76, 줄 38 · 39 · 30 · 38 · 29, sign 16, mood 21 · 25 · 33. Godot가 저장할 때 칸 차례를 바꿔도 뜻은 같다.

### ② 막간 손님 의뢰(C3) — `data/commissions/variants/anselmo_bastiano_kept.tres`

```
[gd_resource type="Resource" script_class="Commission" load_steps=8 format=3]

[ext_resource type="Script" path="res://scripts/commission/commission.gd" id="1_commission"]
[ext_resource type="Script" path="res://scripts/commission/commission_condition.gd" id="2_condition"]
[ext_resource type="Script" path="res://scripts/commission/first_blood_condition.gd" id="3_first_blood"]
[ext_resource type="Resource" path="res://data/opponents/opponent_10.tres" id="4_opponent"]
[ext_resource type="Resource" path="res://data/stages/piazza.tres" id="5_stage"]
[ext_resource type="Texture2D" path="res://assets/art/clients/anselmo.png" id="6_portrait"]

[sub_resource type="Resource" id="condition_first_blood"]
script = ExtResource("3_first_blood")

[resource]
script = ExtResource("1_commission")
client_name = "길드장 안셀모"
dialogue = "고친 조례의 첫 판이오. 바스티아노가 제 이름으로 첫 피까지의 결투장을 냈소. 상대는 칼집을 묶었던 이 가게라야 한다더군. 그 사람은 세 번 막히면 크게 휘두르니 그 틈을 보시오.
공증인 앞에서 피 한 방울로 멈추는 판이 서야 조례가 종이에서 내려오오. 얼굴은 두시오. 칼을 떨군 사람이 다시 칼을 드는 판이니, 이번엔 그 사람도 걸어 나가야 하오."
opponent = ExtResource("4_opponent")
stage = ExtResource("5_stage")
client_portrait = ExtResource("6_portrait")
conditions = Array[ExtResource("2_condition")]([SubResource("condition_first_blood")])
base_reward = 60
tip_max = 25
reputation_effect = {"accept": 0, "success": 3, "fail": -1, "win": 1}
haggle_min_stars = 3
success_line = "첫 피에서 멈췄소. 공증인이 고친 조례 첫 장에 이 판을 적었소."
decline_line = "알겠소. 그 결투장은 길드가 따로 돌려보내리다."
fail_line = "피를 보지 못했소. 바스티아노는 고개를 젓고 갔다오. 드릴 것이 없구려."
partial_line = "얼굴은 두라 했소. 본보기 판에 흉이 남았으니 덜어 드리겠소."
haggle_agree_line = "값을 더 달라? 길드 장부에서 치르리다. 대신 흠 없이 끝내 주시오."
haggle_refuse_line = "길드 장부가 허락하지 않소. 처음 값 그대로요."
requires_flags = PackedStringArray("story.end.edict.kept")
excluded_flags = PackedStringArray("story.end.edict.failed", "story.end.edict.declined")
```

`_failed.tres` · `_declined.tres`는 위와 네 칸만 다르다 — `dialogue` · `success_line` · `requires_flags` · `excluded_flags`.

```
dialogue = "조례는 그대로요. 그런데 바스티아노가 제 이름으로 결투장을 또 냈소. 이번엔 첫 피까지만이라 적었더군. 조례 쪽 칼이 이 가게의 판을 제 눈으로 재 보겠다는 거요. 그 사람은 세 번 막히면 크게 휘두르니 그 틈을 보시오.
길드는 아직 그 판을 본보기로 세울 수 없소. 그래도 첫 피에서 멈춘 판 하나가 공증인의 장부에 남으면, 다음 안에는 한 표가 모자라지 않을 거요."
success_line = "첫 피에서 멈췄소. 조례 쪽 칼이 제 눈으로 봤으니, 다음 안에 적겠소."
```

- `_failed`: `requires_flags = PackedStringArray("story.end.edict.failed")` · `excluded_flags = PackedStringArray("story.end.edict.kept", "story.end.edict.declined")`.
- `_declined`: `requires_flags = PackedStringArray("story.end.edict.declined")` · `excluded_flags = PackedStringArray("story.end.edict.kept", "story.end.edict.failed")`.

지키는 규칙:
- 사연: 두 문단 · 280자 안(어림 kept ~199 · failed ~210), 첫 문단에 귀띔 "막히면"(`habit_tests.gd` 595행 `HINT_WORDS[10]`), 아라비아 숫자 · 큰따옴표 없음.
- 정산 · 흥정 줄: 56자 이하. 숫자 · 큰따옴표 · 역슬래시 · "치료비" · "%" 없음. `client_line_tests.gd` `PATHS`에는 넣지 않는다(088b · 088c와 같음).
- `duel_music`은 두지 않는다. `client_name`은 `edict_anselmo` · `hearing_anselmo`와 같은 글이다(그림 하나에 이름 하나 — T167, `RENAMED` 0줄).

### ③ 이야기 셋(C3) — `data/tales/anselmo_bastiano_kept.tres`

```
[gd_resource type="Resource" script_class="TaleData" load_steps=3 format=3]

[ext_resource type="Script" path="res://scripts/economy/tale_data.gd" id="1_tale"]
[ext_resource type="Resource" path="res://data/commissions/variants/anselmo_bastiano_kept.tres" id="2_commission"]

[resource]
script = ExtResource("1_tale")
id = &"anselmo_bastiano_kept"
commission = ExtResource("2_commission")
from_day = 60
until_day = 0
decline_returns = 0
decline_wait_days = 0
```

`_failed` · `_declined`는 경로와 `id`만 다르다.

## 작업 목록

### 작업 0 — 메인(커밋 없음)

| # | 무엇 | 기대 |
|---|---|---|
| ① | `docs/plans/072-act1-ending.md`(빈 뼈대)를 지운다 — 이 파일이 대신함 | 072 계획 파일 하나 |
| ② | 이 나무와 `C:\godot\bravi-r02b`의 `tests/`에서 `"id": "T4(49\|50)"` Grep · `DECISIONS.md`에서 `^- (2689\|269[0-9]\|2700)\.` Grep | 0건(있으면 다음 빈 자리로 밀고 이 계획의 번호를 한꺼번에 고친다) |
| ③ | 새 이름 Grep(`data/` · `tests/` · `scripts/`): `interlude` · `scabbard_untied` · `refresh_scabbard` · `anselmo_bastiano` · `walkinterlude` | 0건 |
| ④ | 골든 바탕 복사(C3 앞에 한 번): `C:\godot\bravi-096e2\tests\golden\*.txt` → `C:\godot\bravi-072-gold\golden_before\` | 파일 수가 원본과 같음 |
| ⑤ | R08 16판 목록(`docs/plans/R08-quest-variety-roadmap.md` 139~154행)에 이 계획이 고치는 의뢰가 없음을 본다(새 의뢰뿐 — 본뜨는 `first_blood_usurer_s1_kept`는 고치지 않는다) | 해당 없음 |

### C1 — 막간의 틀(코드 · 테스트, 실제 데이터 0줄)

실제 `chapter_05.tres`에 칸이 아직 없어 실제 게임 · 골든 · T262는 한 줄도 다르지 않다.

| # | 파일 | 고침 | 확인 |
|---|---|---|---|
| 1 | `scripts/story/story_chapter.gd` | 49행 `act` 다음에 칸 열(한 줄 주석 "막의 마지막 장만 — 비면 막간이 서지 않는다(결정 2691)"): `@export var interlude_title := ""` · `@export_multiline var interlude_text_kept := ""` · `interlude_text_failed` · `interlude_text_declined`(같은 꼴) · `@export var interlude_sign := ""` · `@export var interlude_mood_kept := ""` · `interlude_mood_failed` · `interlude_mood_declined` · `@export var interlude_lines: Array[StoryCameo] = []` · `@export var unties_scabbard := false` | T449 |
| 2 | `scripts/story/story_line.gd` | 상수 `INTERLUDE_PREFIX := "story.interlude."`(23행 `PROLOGUE_FLAG` 다음). 함수 넷 — `finished`(255행) 앞에:<br>`static func interlude_flag(act: int) -> String` — `"%s%d" % [INTERLUDE_PREFIX, act]`<br>`static func act_last(chapters: Array, act: int) -> StoryChapter` — 목록에서 `act`가 같은 마지막 장, 없으면 null<br>`static func interlude_now(flags, chapters) -> StoryChapter` — 2691(지금 장은 이 파일 안의 고리로 셈 — `StoryText`를 부르지 않는다)<br>`static func interlude_pending(flags, chapters) -> StoryChapter`<br>`static func scabbard_untied(flags, chapters) -> bool` — 2692<br>모두 받은 flags를 고치지 않는다 | T449 ①~④ |
| 3 | `scripts/story/story_text.gd` | (a) 상수(41행 `CAMEO_ENDS` 다음): `INTERLUDE_HEAD_FMT := "막간 — 「%s」 뒤"` · `INTERLUDE_TITLE_FMT := " · 이야기 막간 — 「%s」 뒤"` · `INTERLUDE_MAX := 110` · `INTERLUDE_PARAGRAPHS := 3` · `INTERLUDE_LINE_MAX := 40` · `INTERLUDE_LINE_LIMIT := 2`.<br>(b) 새 함수: `interlude_lines_for(chapter, end, flags) -> Array[StoryCameo]`(`cameos_for`와 같은 규칙, 칸 `interlude_lines` · 한도 `INTERLUDE_LINE_LIMIT`) · `interlude_body(chapter, end) -> String`(끝의 본문 — `end_text`와 같은 match) · `interlude_text(chapter, end, flags) -> String`(본문 + 줄마다 `PARAGRAPH_GAP` + 글, 본문이 비면 빈 글) · `interlude_mood(chapter, end) -> String`.<br>(c) `title_name`(84행): 빈 목록 검사 다음, `finished` 검사 앞에 `var interlude := StoryLine.interlude_now(flags, chapters)` — null이 아니면 `INTERLUDE_TITLE_FMT % interlude.interlude_title`.<br>(d) `closing_card`(145~146행): 그 두 줄 앞에 — `ended_chapter == null`이고 `interlude_now`가 있으면 `_interlude_card(...)`를 돌려준다. `_interlude_card`는 `{head, mood}` + 진행(지금 173~183행과 같은 글 — 그 덩이를 `_progress_line(progress) -> String` 하나로 뽑아 두 곳이 같이 쓴다. 지금 경로의 글은 한 글자도 바뀌지 않는다) + 소식(`news_for`, event 거짓). `mood`는 빈 글이면 칸을 두지 않는다.<br>(e) `interlude_problems(chapters: Array, all_flags: PackedStringArray) -> PackedStringArray`(`cameo_problems` 다음) — 2694의 규칙: 칸이 있는 장이 `StoryLine.act_last(chapters, 그 장의 act)`가 아님, 여덟 글 칸 가운데 빈 칸, 길이 · 문단(본문 `INTERLUDE_MAX` · `INTERLUDE_PARAGRAPHS`, title `TITLE_MAX` 1, sign `SIGN_MAX` 1, mood `MOOD_MAX` 1), 줄의 ①~④(`cameo_problems`와 같은 뜻, 길이 `INTERLUDE_LINE_MAX`, flag는 `all_flags` · `_cameo_end_flag_ok` · `story.act.<k>`(1 ≤ k ≤ 그 장의 act)). 메시지 머리는 `"%s 막간 줄 %d번"` · `"%s.interlude_*"`. **`cameo_problems`의 몸 · 메시지는 한 글자도 바꾸지 않는다**(뽑아 쓰는 도움 함수는 써도 된다) | T449 ⑤ ⑥, T240 · T243 · T412 · T441 · T442 그대로 통과 |
| 4 | `scripts/economy/day_state.gd` | (a) 새 함수 넷(`story_on` 뒤): `interlude_chapter() -> StoryChapter`(`_story_on()`이고 `StoryLine.interlude_pending(flags, schedule.chapters)`) · `interlude_sign() -> String`(그 장의 `interlude_sign`, 없으면 "") · `interlude_untied() -> bool`(그 장이 `unties_scabbard`이고 끝이 kept) · `scabbard_untied() -> bool`(`_story_on()`이고 `StoryLine.scabbard_untied`).<br>(b) `prologue_text()`(253행): 첫 줄 앞에 — 장이 켜졌고 첫 카운터 조건(256행과 같은 넷)이 맞고 `interlude_chapter()`가 있으면 `StoryText.interlude_text(그 장, 그 장의 끝, flags)`. 주석 251~252행에 "막간이 남았으면 막간 글(결정 2689)" 한 구절.<br>(c) `mark_prologue_seen()`(265행): 첫 줄 앞에 — `interlude_chapter()`가 있으면 `flags.append(StoryLine.interlude_flag(그 장의 act))` 하고 true. 나머지는 그대로 | T449 ⑦ |
| 5 | `scripts/story/prologue_panel.gd` | 칸 `var _untied := false`. `open`: `var day = parent.get("day")`로 받아 null이 아니고 `day.has_method("interlude_untied")`가 참일 때만 `panel._untied = day.interlude_untied()`. `sign_text == ""`이면 `panel._sign = day.interlude_sign()`(같은 확인 — null 아님 · `has_method("interlude_sign")`). **이 둘은 `panel._text` · `panel._sign`을 정한 다음, `parent.add_child(panel)` 앞에서 정한다**(v1.1 T2 — `add_child`가 `_ready`를 돌려 `_make_scabbard`와 작은 글을 그 자리에서 짓는다. 뒤에 정하면 묶인 그림이 서고 작은 글이 빠지는데 테스트가 못 잡는다). `_make_scabbard`: `_untied`이고 `Ui.SCABBARD_UNTIED_PATH`가 있으면 그 그림(노드 이름 `ScabbardSlot` 그대로). `_on_go`: `dismissed.emit()` 다음 줄, `host` 떼기 전에 `if host is Control: Ui.refresh_scabbard(host)`. 머리 주석 3행에 "막간 판도 같은 판이다(072 — 2689)" 한 구절 | C2 찍기 · T242 그대로 |
| 6 | `scripts/day_ui.gd` | 35행 주석을 "벽의 칼집 둘(계획 067 결정 1705). 끈 없는 것은 막간 판을 본 해냄의 가게(072 — 2692)."로. `add_room`(306~308행): 그림 경로를 `_scabbard_path(parent)`로 — `parent`의 `day`(`parent.get("day")`로 받아 null이 아니고 `has_method("scabbard_untied")`가 참일 때만 부른다 — v1.1 T2)가 참을 주고 끈 없는 그림이 있으면 `SCABBARD_UNTIED_PATH`, 아니면 `SCABBARD_TIED_PATH`(지금 그대로 — 묶인 그림이 없으면 벽 칼집도 없음). 새 `static func refresh_scabbard(parent: Control) -> void` — `parent`의 자식 `ScabbardWall`(TextureRect)이 있으면 그 텍스처를 `_scabbard_path(parent)`의 그림으로 바꾼다. 주석 한 줄 "부르는 화면의 day를 읽는다 — 카운터 · 폐점 · 정산 파일을 0줄로(결정 2689)" | `counter_art_tests` 그대로 통과, C2 찍기 |
| 7 | `tests/story_tests.gd` 769행 | 예약 이름 `"story.ending.kept", "story.apprentice_asked"` → `"story.interlude.1", "story.interlude.2", "story.interlude.3"`. 748행 주석의 "story. 넷"을 지금 수로 | T236 통과 |
| 8 | `tests/story_screen_tests.gd` | `list()`의 T442 줄 다음에 **T449** "막간의 틀(072 2689~2694): 막의 마지막 장 · 판 글 · 본 표시 · 칼집 · 카드 · 이름 — 칸 없으면 그대로"(`t449_interlude_frame`). 아래 꼴 | T449 OK |

**T449**(시험용 장 — 코드로 짓는다. 장 셋: c1 · c2는 막 1이고 c2에 막간 칸 전부 · `unties_scabbard` 참, c3은 막 2. 줄 셋은 끝 가름 · 차례 · 한도를 보려고 둔다):
- ① **칸 없음**: 막간 칸이 빈 같은 목록(c2 칸 비움)에서 c1 · c2가 끝나면 다음이 다 지금과 같다 — `interlude_now` null, `title_name` "", `closing_card(…, {})` 빈 사전, `scabbard_untied` 거짓.
- ② **막간**: c1 done · c2 done kept(c3 none)이면
  - `interlude_now` = c2 · `interlude_pending` = c2이고, `interlude_flag(1)`을 더하면 pending은 null이고 now는 c2.
  - `title_name` = `INTERLUDE_TITLE_FMT % c2.interlude_title`.
  - 카드 = 열쇠가 `head` · `mood`(+ 진행 — c3의 `StoryLine.progress`가 비지 않으면 `progress`)이고 `body` · `prior`가 없다. `mood`는 끝마다(kept · failed · declined 셋을 다 돈다).
- ③ **줄**: `interlude_lines_for`가 ends로 가르고, 목록 차례이고, 둘까지다. `interlude_text` = 본문 + 줄. 본문이 빈 끝이면 빈 글.
- ④ **칼집**: kept이고 본 표시가 있으면 `scabbard_untied` 참. 본 표시가 없거나 failed · declined이면 거짓. `unties_scabbard` 거짓이면 늘 거짓.
- ⑤ **2막이 열림**: c3 open이면 `interlude_now` null이고 `title_name`이 "2막 1장" 꼴(`TITLE_FMT` · `chapter_label`).
- ⑥ **데이터 어김**(각각 잡는다 — 복제로): c1에 막간 칸(마지막 장 아님) · c2의 mood 하나 비움 · 본문 111자 · 줄 41자 · 줄 flag가 모르는 표시 · `story.act.2`(장의 막 1보다 큼). 바른 줄 `story.act.1`은 통과.
- ⑦ **DayState**(시험용 일정에 c1~c3, 손님 하나인 날):
  - 막간이 남은 날 첫 카운터에서 `prologue_text()` = `interlude_text(c2, end, flags)`이고, `interlude_sign()` = c2의 sign이며, `interlude_untied()`는 kept에서만 참이다.
  - `mark_prologue_seen()` 뒤에는 표시 `story.interlude.1`이 있고 `prologue_text()`는 "", `scabbard_untied()`는 kept에서 참이다.
  - 장이 꺼진 일정(`_story_on` 거짓)에서는 넷 다 빈 값이다.
  - 표시를 적기 전에 결과를 하나 넣으면(첫 카운터가 아님) `prologue_text()` "".

→ **커밋 C1** "072 C1 — 막간의 틀: StoryChapter 칸 · StoryLine 막간 · StoryText 카드 · 이름 · 판 글 · 한도, DayState 넷, 판 · 벽 칼집, T449, 결정 2689~2694".

### C2 — 실제 5장의 막간(데이터 · 테스트 · 찍기 · 걷기 줄)

| # | 파일 | 고침 | 확인 |
|---|---|---|---|
| 1 | `data/story/chapter_05.tres` | "새 데이터 전문" ① 그대로 | T450 · T262 · T243 |
| 2 | `tests/chapter_tests.gd` 1305~1338행(T262 ⑤ ⑥) | ⑥ 주석을 "5장이 끝난 다음 날: 막간(072 2689~2693)"으로, `if tag == "a":`를 없애 네 손 모두. `after`(1335행)에서 다음을 본다(`fifth` = 5장, `end` = 그 줄의 끝).<br>(i) 막간 판:<br>• `after.prologue_text()` = `StoryText.interlude_text(fifth, end, after.flags)`이고 `fifth`의 그 끝 본문으로 시작한다.<br>• `after.interlude_sign()` = `fifth.interlude_sign`, `after.interlude_untied()` == (end == "kept").<br>(ii) 본 뒤: `after.mark_prologue_seen()` 뒤 `after.flags.has("story.interlude.1")`, `after.prologue_text() == ""`, `after.scabbard_untied()` == (end == "kept").<br>(iii) 폐점과 이름:<br>• `_to_closing(after)` 뒤 카드 = `{"head": StoryText.INTERLUDE_HEAD_FMT % fifth.interlude_title, "mood": StoryText.interlude_mood(fifth, end)}`(정확히 두 열쇠 — 그날 소식 없음).<br>• `title_name` = `StoryText.INTERLUDE_TITLE_FMT % fifth.interlude_title`.<br>T262 이름(35행)의 "5장 뒤의 조용함"을 "5장 뒤의 막간"으로 | T262 OK |
| 3 | `tests/story_screen_tests.gd` | T449 줄 다음에 **T450** "실제 5장의 막간(072 2694~2696): 칸 · 한도 · 줄 다섯의 가름 · 숫자 · '1막' 없음"(`t450_interlude_data`). 아래 꼴 | T450 OK |
| 4 | `tests/ui_shots.gd` · `tests/run_ui_shots.ps1` | 목록 끝에 새 장 다섯(주석 "계획 072 C2: 막간 판 · 벽 칼집 · 막간 카드 · 처음 화면(결정 2689~2693) — 목록 끝"). 도움 함수 `_ch5_after_day(end: String, scar_end: String, extra: Array, seen: bool) -> DayState` — `_ch5_prior_flags(scar_end)` + 5장 done(끝 `end`, 첫날 `CH5_FIRST_DAY`) + `extra` + (`seen`이면 `story.interlude.1`)을 `StoryLine.with_marks`로 채워 `_ch5_day(CH5_FIRST_DAY + 1, …)`(`STORY_SEEN` 포함 — 첫머리 판은 안 섬):<br>• `counter-interlude-kept` — kept · scar kept · `["knot.dojo"]` · 안 봄: 판(L1 · L4 — 가장 긴 두 줄), 끈 없는 그림<br>• `counter-interlude-failed` — failed · scar failed · `["knot.dojo", "knot.physician"]` · 안 봄: 판(L2 · L3)<br>• `counter-interlude-dismissed` — `counter-interlude-kept`와 같은 날에서 `PrologueGo`를 눌러 닫은 뒤의 카운터. `ScabbardWall`의 텍스처 경로가 `SCABBARD_UNTIED_PATH`가 아니면 `push_error`<br>• `closing-interlude-kept` — kept · scar kept · 봄, 하루를 폐점까지(`_story_to_closing`의 꼴로 끝난 장이 없는 날): 카드 열쇠가 `head` · `mood`뿐이 아니거나 벽이 끈 없는 그림이 아니면 `push_error`<br>• `title-interlude` — kept · 봄인 저장의 처음 화면(`_title_ch5`의 꼴): 저장 줄 끝이 `INTERLUDE_TITLE_FMT % "칼집의 끈"`<br>**storyfit(v1.1 T1)**: 이름 목록이 두 곳이다 — `ui_shots.gd` 2492행의 `shot ==` 줄과 `run_ui_shots.ps1` 334~351행의 `$storyKinds` — 두 곳 모두에 `counter-interlude-kept` · `counter-interlude-failed` = `'prologue'`를 더한다(한쪽만 더하면 353행 "storyfit lines N, not M"으로 `ui`가 실패한다). storyfit prologue 줄(`ui_shots.gd` 2503~2511행)에 칸 하나 "작은 글(`PrologueSign`)의 위 끝 y — 없으면 0"을 끝에 더하고, 러너의 prologue `$need`를 12 → 13으로. 러너의 prologue 판정(362~366행)에 "작은 글 위 끝 > 0이면 글 바닥 > 작은 글 위 − 8은 실패"를 더한다(기존 넷은 그대로 — 기존 storyfit 장 넷은 그대로 통과해야 한다). **`push_error`(v1.1 T2)**: `counter-interlude-kept` 장에서 ① 판의 `ScabbardSlot`이 TextureRect가 아니거나 그 텍스처의 `resource_path`가 `Ui.SCABBARD_UNTIED_PATH`가 아니면 ② `PrologueSign`이 없거나 그 글이 `chapter_05.tres`의 `interlude_sign`과 다르면 각각 `push_error`. `counter-interlude-failed` 장에서는 `ScabbardSlot`의 텍스처가 `Ui.SCABBARD_TIED_PATH`가 아니면 `push_error`(작은 글 검사는 같은 꼴). `tests/impact.psd1`에서 `closing-ch5-cameo`가 든 줄(Grep)이 있으면 같은 줄 끝에 새 장 다섯 | `ui` 장 지금 + 5, storyfit 통과 |
| 5 | `tests/story_walk.gd` · `tests/story_walk_main.gd` · `tests/run_story_walk.ps1` | `story_walk.gd` 406~414행(증인 줄 칸) 다음에 — 오늘 끝난 장이 `StoryLine.interlude_now(day.flags, …)`와 같은 장이면 `row["interlude"] = {"end": 끝, "flags": interlude_lines_for(…)의 flag 목록}`(주석 "072 2699: 다음 아침 막간 판의 줄 — walk_line · digest_line은 이 칸을 읽지 않는다(골든)"). `cameo_lines` 다음에 `static func interlude_lines(hand, rows) -> PackedStringArray` — `walkinterlude,<손>,<날 + 1>,<끝>,<flag | 또는 ->`. `story_walk_main.gd`에서 `cameo_lines(`를 부르는 자리(Grep) 바로 다음에 같은 꼴로 부른다. `run_story_walk.ps1` 79행 정규식에 `walkinterlude`(`walkcameo` 다음), 15행 주석에 한 낱말 | V2 |
| 6 | `docs/story/characters.md` | V2 뒤, 서는 줄만(2647 "내세우는 조건").<br>• **nino** 384행(S1)의 "072가 견습을 청하게 한다(… 072가 더함)."를 "072 — 1막 끝 다음 날 막간 판의 줄(4장 · 5장을 해낸 가게): 펜을 쥐겠다, 카운터 곁에서 사연을 받아 적겠다(`data/story/chapter_05.tres` `interlude_lines`). 칼 쓰는 견습은 090의 이름 없는 젊은 검사 — 도장 연계를 맺은 가게에는 사범이 보낸다는 쪽지 줄."로. 줄 끝 `〔노트만 → 072〕` → `〔판〕`.<br>• **bastiano** 341행: "못 해냄 · 거절의 손에서는 조례 쪽 결투사로 남아 이 가게를 지켜본다"를 "못 해냄 · 거절의 손에서는 막간 판에서 광장 건너 가게 문을 보고(`chapter_05.tres` `interlude_lines`), 해낸 손의 판은 C3"로. 표시는 C3에서 `〔판〕`.<br>• **taddeo** 569행: `(방향)` 앞부분을 "072 — 막간 판의 줄(`knot.physician`): 들러 붕대 한 꾸러미를 선반에 얹는다."로 바꾸고 `〔판〕`. 575행 근처 나오는 판에 `data/story/chapter_05.tres`가 없으면 더한다.<br>• **agostino**: 나오는 판에 `chapter_05.tres`가 없으면 ` · data/story/chapter_05.tres`.<br>서지 않은 줄은 글을 남기되 노트에 더하지 않고 보고서에 "서지 않음"으로 | T423 · T425 OK |

**T450**(실제 일정):
- `StoryText.interlude_problems(sched.chapters, _data_flags(sched))` 빔.
- 막간 칸을 가진 장이 `edict` 하나이고 `StoryLine.act_last(chapters, 1)` == edict, `unties_scabbard` 참, 줄 다섯의 flag가 위 전문 차례.
- 대표 flags 넷으로 `interlude_lines_for`의 flag 목록을 본다(끝 · 앞 표시 → 기대):
  - kept + `story.end.scar.kept` · `knot.dojo` → [L1, L4].
  - kept + `story.end.scar.failed` · `knot.dojo` · `knot.physician` → [L4, L5].
  - failed + `story.end.scar.failed` · `knot.dojo` · `knot.physician` · `story.act.1` → [L2, L3].
  - declined + `story.end.scar.declined` · `knot.dojo` · `story.act.1` → [L3, L4].
- 여덟 글 칸 · 줄 글에 아라비아 숫자 · 큰따옴표 · `"1막"`이 없다. `INTERLUDE_HEAD_FMT` · `INTERLUDE_TITLE_FMT`에도 `"1막"`이 없다(2185).
- `print("  INFO T450 막간 본문 %d · %d · %d자, 줄 %d")`.

**V1 — 찍기 장의 눈**(C2 뒤, 메인): 새 다섯 장을 새 `sonnet` 하위 에이전트에게 경로와 볼 것만 준다. 볼 것:
- 판 안에 글 · 줄 둘 · 작은 글이 겹치지 않고 버튼 위에서 끝나는지.
- 끈 없는 칼집 그림이 판과 벽에 보이는지.
- 폐점 카드의 머리 · 형편 줄이 장부 판과 겹치지 않는지.
- 처음 화면 저장 줄이 한 줄 안에 드는지.

판정 줄만 받는다. 사용자에게는 `start`로만 띄운다.

**V2 — 걷기**(C2 뒤, verifier — 차례는 메인이 `wait_turn.ps1 -Name story-096e2`를 백그라운드로 받고 넘김, 명령 하나씩, 출력은 UTF-8로 `C:\godot\bravi-072-gold\c2\`에):
- 명령: `powershell -ExecutionPolicy Bypass -File tests\run_story_walk.ps1 -Mode base -Hands always,half,halfb,declinekey,fail,failhurt` → `walk.txt`.
- 보고할 것: `walkinterlude` 여섯 줄 전부, `walkqueue` 여섯 줄.
- 기대: 줄 다섯이 각각 적어도 한 손에 선다(2696의 어림).
- 바탕: **커밋 C1 뒤 · C2 고침 앞**에 같은 명령을 한 번 → `C:\godot\bravi-072-gold\c1\walk.txt`(이때는 `walkinterlude` 줄이 없다). 메인이 C2를 구현자에게 넘기기 전에 이 바탕을 받아 둔다.
- 같아야 할 줄: `walkinterlude`를 뺀 모든 줄이 `c1\walk.txt`와 같다(`Compare-Object`) — C2는 판 · 표시를 더하지 않는다. `walknews`도 같아야 한다(막간 카드의 소식 칸은 지금 0줄). 다르면 멈추고 메인에게.

→ **커밋 C2** "072 C2 — 실제 5장의 막간: 판 글 셋 · 줄 다섯 · 카드 · 이름, T262 ⑥ · T450 · 찍기 다섯 · walkinterlude, 결정 2694~2696 · 2699".

### C3 — 막간 손님 판(안셀모 × 바스티아노 · 첫 피)

| # | 파일 | 고침 | 확인 |
|---|---|---|---|
| 1 | 새 `data/commissions/variants/anselmo_bastiano_kept.tres` · `_failed.tres` · `_declined.tres` | "새 데이터 전문" ② 그대로 | T117 · T349 · T440 · T490 |
| 2 | 새 `data/tales/anselmo_bastiano_kept.tres` · `_failed.tres` · `_declined.tres` | ③ 그대로 | T305 · T440 |
| 3 | `data/day_schedule.tres` | ext_resource 셋(id `t_anselmo_bastiano_kept` · `_failed` · `_declined`)을 `t_matteo_signature_declined` 줄 다음에, `tales` 배열 끝(마테오 셋 다음)에 `ExtResource` 셋, `load_steps` +3 | T440 ⑤ |
| 4 | `tests/story_tables.gd` 85~93행 | `]` 앞에 넷째 줄: `{"person": "anselmo", "chapter": "edict", "from_day": 60, "decision": 2698, "tales": {"kept": "anselmo_bastiano_kept", "failed": "anselmo_bastiano_failed", "declined": "anselmo_bastiano_declined"}, "texts": {"kept": "kept", "failed": "failed", "declined": "failed"}},` | T440 · T404 |
| 5 | `tests/score_script_tests.gd` | `ROW_COUNT` 지금 값 + 2, T490 이름의 의뢰 수 + 1(지금 "스물아홉"이면 "서른"). `matteo_signature_kept` "실수" 줄 다음에 — 주석 한 줄 "072의 막간 손님 판(결정 2698): 조건 칸이 first_blood_usurer_s1_kept(첫 피 기본값)와 같아 first_ok · first_bad(100 / 40)를 경로만 바꿔 쓴다. failed · declined 사본은 T440이 kept와 글 칸 밖이 같음을 본다." + `rows.append(_row(VARIANTS + "anselmo_bastiano_kept.tres", "해냄", first_ok, win, 100, 100, true))` · `rows.append(_row(VARIANTS + "anselmo_bastiano_kept.tres", "실수", first_bad, win, 40, 40, true))` | T490 OK |
| 6 | 나무 수 단언 `tests/provoke_tests.gd` · `tests/sequence_tests.gd` · `tests/timed_tests.gd`(088c가 134로 고친 줄 — Grep `134`) | 지금 값 + 3(단언 값과 메시지의 "기대" 둘 다) | T514 · T517 · T520 OK |
| 7 | `tests/counter_art_tests.gd` `PORTRAITS` 끝 줄 · `tests/stage_tests.gd` `ASSIGNED` 끝 줄(둘 다 `matteo_signature_declined.tres`가 있는 줄 — Grep) | 그림: 셋 → `"anselmo.png"`, 무대: 셋 → `"piazza.tres"` | 두 테스트 OK |
| 8 | 상대별 쓰임 목록 | `tests/`에서 `BASTIANO_PATH`를 쓰는 테스트 가운데 "바스티아노를 거는 의뢰(파일) 목록 · 수"를 박은 단언을 Grep(`second_opponent_tests.gd` 180행의 페루초 목록과 같은 꼴). 있으면 그 목록 끝에 사본 셋 — 표 밖의 단언이 걸리면 고치지 말고 보고 | 그 테스트 OK |
| 9 | `docs/story/characters.md` | **anselmo** 370행(S1): "072가 두 갈래로 받는다 … 088도 한 판. 〔노트만 → 072〕" → "072 — 막간의 폐점 형편 줄(고친 조례의 사본 / 옛 조례를 그대로 읽음)과 1막 끝 뒤 판 하나: 바스티아노의 첫 피 결투장을 이 가게에 맡긴다 — 해낸 손은 고친 조례의 첫 판, 못 해냄 · 거절 손은 '다음 안에 한 표가 모자라지 않게'(`data/commissions/variants/anselmo_bastiano_kept.tres` · `data/commissions/variants/anselmo_bastiano_failed.tres` · `data/commissions/variants/anselmo_bastiano_declined.tres`). 〔판〕". 375행 나오는 판의 ` / 이름만` 앞에 사본 셋. **bastiano** 341행: "072의 후일담 의뢰인 — 해낸 손에서는 고친 조례대로 첫 피의 판을 사러 오고"를 "072 — 1막 끝 뒤 제 이름으로 첫 피의 결투장을 내고 이 가게와 선다(상대 — 의뢰인은 안셀모, 사본 셋)"로, 줄 끝 `〔노트만 → 072〕` → `〔판〕`. 347행 나오는 판의 ` / 이름만` 앞에 사본 셋 | T423 · T425 OK |

**V3 — 커밋 C3 앞**

| # | 누가 | 무엇 | 기대 |
|---|---|---|---|
| a | verifier(V2와 같은 꼴, 출력 `C:\godot\bravi-072-gold\c3\`) | 골든 넷 다시 쓰기: `tests\run_story_walk.ps1 -Mode base -Hands always -WriteGolden` · `… -Mode base -Long -Hands always -WriteGolden` · `… -Mode base -WriteGolden` · `… -Mode base -NoStory -WriteGolden`, 그다음 `tests\golden_day_diff.ps1 -Before C:\godot\bravi-072-gold\golden_before -After C:\godot\bravi-096e2\tests\golden -MinDay 60` | `RESULT` OK. 파일마다(`story_walk_100` · `story_walk_500` · `tale_walk_100` · `tale_walk_100_nostory`) 처음 다른 날이 60 이상이다 — 60일차 폐점의 `tale_missed.anselmo_bastiano_*`부터. 42일 골든(`storygold`)은 SAME. 60 앞에서 다르면 멈추고 메인에게 |
| b | verifier(같은 차례) | 걷기 여섯 손 — V2의 명령 → `c3\walk.txt`, `c2\walk.txt`와 `Compare-Object` | 같아야 할 줄과 받아들이는 다름은 아래 목록 |
| c | 메인 | `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn story-096e2 -Budget 450`(전경, `PARTIAL`이면 같은 명령), 그다음 `-Long` 한 번 | `CHECK: OK` — 테스트 지금 수(C2 뒤와 같음) ALL PASS(T440 · T490 · T404 INFO · T117 · T349 · T305 · T410 · T167 · T422~T425 그대로), storygold SAME, storygold100 · storygold500 SAME(a에서 다시 씀). UI 다름은 연습 목록 `select-*`(새 의뢰가 목록에 들면)만 받아들인다 |

V3 b의 기대:
- **같아야 할 줄**: `walkratio,<손>,1-end`(늘 해냄 `72,180,40`) · 잘리는 창(`15-34` · `35-54` · `55-74` · `75-end`) · `bandend`(반반 81 OK) · `walkchap` · `walkcameo` · `walkinterlude` · `walkgap`. 하나라도 다르면 멈추고 메인에게.
- **받아들이는 다름**:
  - `walkratio,<손>,1-98` 여섯 줄 — made가 c2 + 1 이하, fought 그대로.
  - `walkgapwin,*,1-98`, `walkfoe` · `walkmoney` · `walksum`.
  - `walkqueue` — 여섯 손 모두 **5 이하**(어림 4 — 넘으면 멈추고 메인에게).
- **2647 내세우는 조건**: 사본 셋이 각각 적어도 한 손에 선다 — kept = 늘 해냄 · 반반 · 반반b, failed = 못 해냄 · 다친 손, declined = 열쇠 거절. 보고서에 손마다 판 날과 사본을 적는다.

→ **커밋 C3** "072 C3 — 막간 손님 판: 안셀모 × 바스티아노 첫 피, 사본 셋 · 골든 넷 · 노트, 결정 2697~2698".

### C4 — 문서(메인, 코드 0줄)

- `docs/DECISIONS.md`: 계획 072 절 — 2689~2700 한 줄씩 + 실행에서 달라진 것.
- `docs/rules/commissions.md` 59행(막 끝 이야기): "지금 셋" → "지금 넷: … · `anselmo_bastiano_*`".
- `docs/rules/day-and-reputation.md` 하루 루프 절(Grep "첫머리"나 "prologue"로 자리): "막의 마지막 장이 끝난 다음 날 첫 카운터에 막간 판이 한 번 서고(`story.interlude.<막>`), 그 막간 동안 폐점 카드는 막간 머리 · 형편 줄, 처음 화면은 막간 이름. 해냄으로 끝난 1막 뒤 벽의 칼집은 끈 없는 그림(072)." 한 문단.
- `docs/BACKLOG.md`:
  - 071-1 닫음(072 — 막간 판 · 카드 · 이름, T262 ⑥ 고침).
  - 증인 줄 돌려 뽑기 줄에 "072: 막간 줄은 다른 칸 — 그대로(2697)" 한 구절.
- `docs/HANDOFF_BOARDS.md` S-L-2(371행 다음): "**S-L-2에 072가 더한 물음 넷**" — 위 "사용자에게 물을 것" 표의 Q-a~Q-d(값 · 되돌리기 그대로). 그리고 "073이 짓는 S-L-2 저장에 61일차 아침(늘 해냄 — 막간 판) · 못 해냄 손의 5장이 끝난 다음 날 아침을 더한다"는 한 줄.
- `docs/story/characters-audit.md`: 안셀모 · 니노 · 바스티아노 · 타데오의 수가 있는 줄(Grep).
- 로드맵 줄 "끝": `docs/plans/074-story-expansion-roadmap.md` 398행 · `docs/plans/091-long-run-roadmap.md` 414행.
- 기록과 넘김:
  - `docs/PROGRESS.md` 끝.
  - 보고서 `docs/reports/072-act1-end.md` — V2 · V3 표, 줄 다섯 · 사본 셋의 손마다 날, "097이 받을 것": 막간이 2막 첫 장 열림으로 끝남 · `story.interlude.1` · 청함 표시는 만들지 않음 — 원하면 `interlude_flags_kept` · 2막 열림 뒤 `story.prologue` 없는 옛 저장에 `prologue_resume_text`가 설 수 있음(R6).
  - HANDOFF "다음은 073".
- 커밋 뒤 `check.ps1 -Turn story-096e2 -Full`(계획 번호가 바뀌는 커밋 앞 — 이 계획의 유일한 전부 부름).

## 확인

- **커밋마다**(C1 · C2 · C3 뒤): `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn story-096e2 -Budget 450`(작업 폴더에서 전경, `PARTIAL`이면 같은 명령)
  - C1 기대: `CHECK: OK` · 테스트 **지금 + 1**(T449 — 090 끝 419면 420) ALL PASS · `storygold` · `storygold100` SAME(실제 데이터 0줄) · `ui` 다름 0(막간 칸이 빈 실제 5장 — 벽 · 판 · 카드가 같다) · `smoke` OK.
  - C2 기대: `CHECK: OK` · 테스트 **C1 + 1**(T450) · 골든 SAME(골든 줄은 카드 · 판 · 이름을 읽지 않는다) · `ui` 장 **지금 + 5**, 다른 장 다름 0 · storyfit 통과.
  - C3 기대: V3 c.
  - 고름(`tests/impact.psd1` · `workflow.md` 31행 ①): `scripts/*`는 `FullFast`라 C1 · C2는 테스트 전부 · `smoke` · `ui`. C2의 `tests/story_walk*.gd` · `run_story_walk.ps1`은 `golden-walk`를 더한다.
- 새 의뢰(C3)는 봇 단계 대신 **대본 채점 줄**(T490 — 해냄 100 · 실수 40). 판정 규칙이 안 바뀌어 봇 판은 없다.
- **playtester는 부르지 않는다.** 판이 서고 닫히는 길 · 벽이 바뀌는 순간은 T449 ⑦ · T262 ⑥ · 찍기 `counter-interlude-dismissed`가 누르기로 본다. 보이는 꼴은 V1이 본다. 느낌은 사용자 판(S-L-2 Q-a~Q-d)이다.
- **사용자 판**(손맛 · 글의 느낌): S-L-2에 얹는다 — 073이 연다.

## 규칙 갈래에 알릴 파일

088 · 089 · 090 · 072는 공용 `stage6-content`에 아직 안 들었다(스토리 갈래의 차례). 규칙 갈래(다른 세션 — `C:\godot\bravi-r02b`)와 합칠 때 메인이 이 표로 본다. **072는 `scripts/commission/*` · `scripts/duel/*` · `closing.gd` · `settlement.gd` · `title.gd`를 고치지 않는다.**

| 파일 | 072가 고치는 것 | 겹침 |
|---|---|---|
| `scripts/economy/day_state.gd` | `prologue_text` · `mark_prologue_seen` 머리에 막간 한 덩이씩, 새 함수 넷(`interlude_chapter` · `interlude_sign` · `interlude_untied` · `scabbard_untied`) | R03 갈래의 파일 — 두 함수를 고치면 합칠 때 손으로 |
| `scripts/day_ui.gd` | `add_room`의 그림 고름 · 새 `refresh_scabbard` · `_scabbard_path` | **알릴 말**: 카운터 · 폐점 · 정산은 `day` 칸 이름을 지켜 달라(`add_room` · `ProloguePanel`이 오리 꼴로 읽는다 — 결정 2689) |
| `scripts/story/*`(`story_chapter` · `story_line` · `story_text` · `prologue_panel`) | 막간 칸 · 함수 | 이야기 세션의 파일 |
| `data/story/chapter_05.tres` · `data/day_schedule.tres` · 새 의뢰 · 이야기 여섯 | 칸 · 줄 · 사본 | `day_schedule.tres`의 `tales` 끝 — 끝끼리 겹치면 두 덩이 다 남김 |
| `tests/story_screen_tests.gd` · `chapter_tests.gd`(T262) · `story_tests.gd`(예산) · `story_tables.gd` · `ui_shots.gd` · `run_ui_shots.ps1` · 걷기 도구 | T449 · T450 · ⑥ · 예약 이름 · 표 한 줄 · 장 다섯 · `walkinterlude` | 장 · 줄 · 표 끝끼리 |
| `tests/score_script_tests.gd` · `provoke_tests.gd` · `sequence_tests.gd` · `timed_tests.gd` · `counter_art_tests.gd` · `stage_tests.gd` | 대본 줄 둘 · 나무 수 +3 · 그림 · 무대 줄 | R08 갈래가 의뢰를 더하면 나무 수가 둘 다 오른다 — 합칠 때 두 수를 더함 |
| 고치지 않음 | `scripts/commission/*` · `scripts/duel/*` · `closing.gd` · `settlement.gd` · `title.gd` · `run_tests.gd` · `impact.psd1`(찍기 장 이름 줄 하나뿐일 수 있음 — C2 ④) · `verify.ps1` | — |

알릴 말: "072가 막간 판(첫머리 판과 같은 판, `DayState.prologue_text`가 막간 글을 줌)과 벽 칼집의 끈 없는 그림을 더했다. 카운터 · 폐점 · 정산 파일은 0줄이고, `Ui.add_room` · `ProloguePanel.open`이 부르는 화면의 `day`를 오리 꼴로 읽는다 — 그 칸 이름을 바꾸면 벽이 묶인 그림으로 돌아간다(찍기 장 둘이 잡음). 새 표시 `story.interlude.<막>`(저장 열쇠 0). 의뢰 셋을 더해 나무 수 단언이 +3."

## 위험

- **R1 판이 넘친다**: 본문 + 줄 둘이 첫머리보다 길다(최악 192자). 막간 판에는 늘 작은 글이 서서(`SIGN_Y` 340) 넘친 글이 먼저 부딪히는 곳은 버튼이 아니라 작은 글이다 — 지금 러너는 글 바닥을 버튼 위와만 견주므로 C2 ④가 "글 바닥 ≤ 작은 글 위 − 8" 판정을 더하고(v1.1 T1), storyfit 장 둘(가장 긴 줄 조합)이 그 판정으로 잡는다. 넘치면 메인이 본문을 줄인다(`.tres` — 작은 고침).
- **R2 오리 꼴의 숨은 이음**(2689): 규칙 갈래가 `day` 칸 이름을 바꾸면 조용히 묶인 그림 → `counter-interlude-dismissed` · `closing-interlude-kept`의 `push_error`가 잡는다. 알릴 말에 적었다.
- **R3 옛 저장**: 5장이 오래전에 끝난 저장(예: 90일차)을 불러도 다음 첫 카운터에 막간 판이 한 번 선다. 늦지만 한 번이라 받아들인다.
- **R4 `walkqueue`**: 3 → 4(한도 5). 다른 계획이 5장 끝에 이야기를 더 얹으면 넘는다 — 그때 그 계획이 막 끝 이야기의 `from_day`를 미룬다.
- **R5 막간이 끝처럼 읽힌다**(091 R5): 작은 글 · 처음 화면 이름 · 폐점 머리가 "막간"을 말한다. 느낌은 S-L-2 Q-b.
- **R6 097에 남는 것**: 2막 첫 장이 열리면 막간은 저절로 끝난다. 다만 `story.prologue` 없는 옛 저장은 그 뒤 `prologue_text`의 이어 하는 글(`prologue_resume_text`)이 설 수 있다 — 지금은 `finished`가 막아 안 선다. 보고서 "097이 받을 것"에 적는다.
- **R7 줄이 어느 손에도 서지 않는다**: V2가 손마다 본다. 서지 않은 줄은 글로 남기고(실제 플레이어는 만날 수 있다) 노트의 판 셈에 넣지 않는다(2647).
- **R8 규칙 갈래와 합칠 때**: `day_state.gd`의 두 함수 · 나무 수 단언(위 표).
