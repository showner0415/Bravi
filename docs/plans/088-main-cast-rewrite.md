# 계획 088 — 메인 보강 ㄴ: 1막 메인 인물 다시 쓰기 ① 증인 칸(2 · 5장의 줄) · 088b · 088c의 범위

- 버전: **v2**(2026-12-11 — 검토 1회차 대응. v1 → v2)
- 개발 단계: 6단계(콘텐츠) 안 — 진행 중 ① 메인 스토리 「칼집의 끈」의 1막 다시 쓰기(로드맵 074 2015 · 091 412행). 다음 단계로 넘어가지 않는다.
- 번호: 결정 **2642~2652**(이 나무 `docs/DECISIONS.md`의 끝은 2641, 2700대는 갈래 095가 2739까지 씀), 새 테스트 **T523 · T524**(이 나무의 끝은 T522 — 작업 0 ②가 다른 나무까지 Grep).
- 작업 트리: `C:\godot\bravi-096e2`, 가지 `story-088`(= `story-096e3` `bd26b74` — 문서 트리 `check.ps1 -Full` OK, 이 계획의 믿는 바탕). 차례표 이름 `story-088`. 걷기 바탕 복사 `C:\godot\bravi-088-gold\c0\`(나무 밖).
- 사용자가 결정할 것: 1줄(맨 끝 — 088b 앞에만 걸린다. 088은 답 없이 끝까지 간다).

## 검토 대응(1회차 — design REVISE · tech REVISE)

| ID | 대응 자리 |
|---|---|
| D1 | 2650 (가) · (나)(만나는 때 한 줄씩, "엔딩(60일차)" → "1막 끝(5장) 뒤", 40% 한도의 뜻) · "사용자가 결정할 것" 같은 고침 |
| D2 | 2647 "증인 줄을 내세우는 조건" 단락 · 줄마다 판 +1 → 걷기에 선 줄만 · 2651 아델레 놀라움 칸 · 2652 니노 칸 · V1 b(손마다 서는 줄 · 서지 않는 줄) · C1b ⑥ 뒤 메인 걸음 |
| T1 | C1b ①(`closing-ch2-cameo` = 2장 kept 폐점 · 본문 칸) · 완료 기준 4 · W1 · T524 ⑤가 앞 장 칸 꼴을 지킴 · BACKLOG 줄(C2) |
| T2 | "공통 제약" 단락 · 근거 "장 데이터 규칙" 줄 · 2651 아델레 S1 칸 · 2652 093-5 칸 |
| 받아들인 제안 | 2장 목록 차례 H1 → H3 · H4 → H2 …, H3에 failed · declined 줄(2647) · 늘 해냄 기대 `tomaso_helped|sided_hatter`(2649 · V1 b · W3) · 가져오기 걸음(C1a 뒤) · `.uid` 커밋 · `impact.psd1` 0줄(C1b ④ · 2649 · 알릴 파일) · W2 대상 줄 · 픽스처는 실제로 함께 서는 둘 · "나중에 모아 볼 것" 한 구절 |

## 근거

- 로드맵 074 결정 2015(메인 보강 표 — 088의 몫은 #2 아델레가 돌아온다 · #4 세라피나의 매듭 · #5 증인 칸) · 2018(증인 칸 `StoryChapter.cameos` — 줄마다 플래그 하나 · 글 한 줄 60자 안, 장이 끝난 폐점의 사건 글 끝에 맞는 줄 **둘까지**(목록 차례의 처음 둘), 갈래(1574)와 따로 셈, 2장 공청은 1 · 2주차 이야기의 플래그, 5장 광장은 `knot.*` · `success_flags`, "088이 칸과 2 · 5장의 줄을 둔다") · 392행(088 = 아델레 둘 · 세라피나 둘 · 증인 칸).
- 로드맵 091 412행(088 = 074 + 1막 메인 인물 다시 쓰기 — 아델레 · 안셀모 · 니노 · 바스티아노 · 세라피나 · 마테오), 2167(노트의 여섯 칸 — "나오는 판"에 증인 줄도 든다) · 2168 ③(판의 셈 = 의뢰인으로 선 판 + 이야기의 상대로 선 판 + **이름이 든 소식 · 증인 줄**).
- 자리 표 `docs/story/characters-audit.md` 77행(088의 칸 7: 세라피나 S1 · 놀라움, 아델레 S1 · 놀라움, 안셀모 놀라움, 마테오 S1 · 놀라움 / 판: 아델레 +2 · 안셀모 +1 · 니노 +1 · 바스티아노 +1 · 마테오 +1). 지금 판 수: 아델레 1 · 안셀모 2 · 니노 3 · 바스티아노 3 · 마테오 3 · 세라피나 7(46~51행).
- 판의 셈의 실제(`tests/character_tests.gd` `count_games` 466~483행): 의뢰 파일의 `client_name` 끝 낱말 + 이야기 의뢰의 상대 + 이름이 낱말 머리로 든 **소식 글**. 장 글 · 증인 줄은 지금 세지 않는다 — 2168 ③과 어긋나 이 계획이 잇는다(2646). 그래서 인물의 "판 +N"은 새 결투가 아니라 이름 든 소식 · 증인 줄로도 찬다.
- 손으로 짠 판의 몫: `walkratio`의 made = 그날 받은 **이야기** 수(`tests/story_walk.gd` 243~246행). 085 · 087 실측 늘 해냄 `walkratio,always,1-end` = 72/180 = **40%**(위 한도 40% — 081 결정 2323), `roundi`라 1~60일차에 이야기 판 **하나만 더해도 41%**(73/180). BACKLOG 085-2(822행). 반반 손 band 끝 85와 엔딩 81(087-5, 857행).
- 장 데이터 규칙: 장 이야기 의뢰의 `sets_flags`는 제 연계 표시만(`_chain_flags_only`)이고 짝이 없어야 한다(T239 ③ — `tests/story_tests.gd` 1145~1146행). `requires_flags` · `excluded_flags`는 장 이야기도 가질 수 있고(`TaleLine._t_allowed_by`가 그대로 적용 — `scripts/economy/tale_line.gd` 378~386행, 본보기 dyers_2 · dyers_3 · appeal_2 · appeal_3), 셋 다 비어야 하는 것은 1장 열쇠 `sheath_adele` 하나다(`tests/chapter_tests.gd` 249행). 장 열쇠 의뢰의 `success_flags`도 빈다(`tests/story_tests.gd` 305~312행의 표). 장 끝은 코드가 남기는 글자 그대로의 표시 `story.end.<장>.<끝>`(`scripts/story/story_line.gd` 4 · 12행 — 092 결정 2184)으로 읽는다.
- 화면: 폐점 이야기 카드 `scripts/economy/closing.gd` 239~259행(`STORY_RECT` 480 × 500, 칸 `prior` · `body`는 줄바꿈되는 18pt), 장 끝 글은 `StoryText.closing_card`가 `end_text`로 `prior`(126행 — 다음 장이 같은 폐점에 열림) 또는 `body`(135행)에 둔다. 넘침은 `tests/ui_shots.gd` `_story_lines`(2404행 — `closing-ch2-*` · `closing-ch5-*` 접두는 이미 잰다)와 `tests/run_ui_shots.ps1` 250~256행(`wearhit`) · 323~340행(`storyfit` 표)이 판정한다.
- 도시 소식 칸(077 2116~2121)이 같은 꼴의 본보기다: 순수 함수 `news_for` · 데이터 검사 `news_problems`(`scripts/story/story_text.gd` 163 · 250행), 실제 데이터 T411 · 시험용 T412(`tests/story_screen_tests.gd` 652~730행, 데이터 표시 모음 `_data_flags` 670행), 걷기 줄 `walknews`(`tests/story_walk.gd` 338 · 961행, `tests/run_story_walk.ps1` 76행의 거름).
- 확인의 꼴: `docs/rules/workflow.md` 21~30행(check.ps1 한 줄과 기대 요약, 걷기의 긴 견줌만 verifier, 번호가 바뀌는 커밋 앞에 `-Full`). BACKLOG 093-5(749행) · 085-2 · 087-5는 088b · 088c가 맡는다(아래 표).

## 목표와 범위

088은 세 덩어리로 간다(같은 번호의 덧계획 — 사이에 `/clear` 없이 잇는다, 2642). 이 파일은 **088(첫 덩어리)의 걸음을 다 쓰고**, 088b · 088c는 범위 표만 둔다(제 파일 `088b-*.md` · `088c-*.md`는 그 차례에 planner가 쓴다).

| 덩어리 | 무엇 | 결투 판 | 코드 |
|---|---|---|---|
| **088**(이 파일) | 증인 칸 — `StoryChapter.cameos`와 2장 공청 · 5장 광장의 줄, 판의 셈에 증인 줄. 걷기 바탕(V0)으로 088b의 한도를 잰다 | 0 | `scripts/story/` 셋(새 하나) — 증인 칸에 꼭 필요한 만큼 |
| 088b | 아델레 S1 · 놀라움(+2) · 세라피나 S1 · 놀라움 | 사용자 답에 따라 0~3(늘 해냄 1~60일차) | 0 |
| 088c | 안셀모 놀라움(+1) · 니노 +1 · 바스티아노 +1 · 마테오 S1 · 놀라움(+1) · BACKLOG 093-5 | 1(늘 해냄 61일차 뒤) | 0 |

**088의 완료 기준**(확인 절 2649와 같은 것):
1. 2장 · 5장이 끝난 폐점 카드의 사건 글 아래에 증인 줄이 서고, 그 줄은 장의 끝 · 플래그로 걸러진 목록의 처음 둘이다. 줄이 없는 장 · 날의 카드는 한 글자도 다르지 않다(T524).
2. 실제 데이터의 증인 줄이 2645의 검사를 지나고, 모든 줄에 `CHARACTERS`의 이름이 하나 이상 든다(T523).
3. 걷기에서 늘 해냄 손이 20일차(2장) · 60일차(5장) 폐점에 증인 줄 둘씩을 보고(`walkcameo`), 다른 걷기 줄 · 골든은 V0과 같다. 여섯 손마다 선 줄과 어느 손에도 서지 않은 줄이 보고서에 있다(2647 "내세우는 조건").
4. 1막에서 실제로 가장 긴 꼴의 카드 — 2장이 kept로 끝난 폐점(머리 · 2장 끝 글 + 증인 둘 · 형편 · 진행이 함께 섬, 열림 글 없음) — 가 판 안에 든다(`closing-ch2-cameo`의 `storyfit` · 눈 판정). 앞 장 칸 꼴(장 끝 + 증인 둘 + 같은 폐점의 열림 글)은 1막 일정에서 생기지 않는다(2~5장 `gap_days` 6, 장이 끝나는 날 = `first` — `StoryLine._gates_pass` · `_latest_need`, `scripts/story/story_line.gd` 329~359행). 그 꼴의 논리는 T524 ⑤(시험용 장)가 지킨다.
5. V0의 `walkratio` · `bandend`가 보고서에 있고 2650의 판정 줄이 088b 앞에 사용자 답과 함께 선다.

범위 밖: 아델레 · 세라피나 · 안셀모 · 니노 · 바스티아노 · 마테오의 판 · 글(088b · 088c), 엔딩의 증인 줄(072 — 같은 칸을 쓴다), 새 결투 · 새 의뢰 · 새 이야기 · 새 소식(088에서는 0), 새 그림 · 새 인물 · 새 상대(0), 판정 · 뇌 · 봇 · `closing.gd`(0줄), R08의 조건 · 덧조건(쓰지 않는다).

## 설계 결정

2642. **가름과 088의 폭**(**메인이 대신 고름** — 지시문의 가름 예를 그대로): 088 = 증인 칸(코드 · 테스트 · 2 · 5장의 줄 · 걷기 바탕), 088b = 아델레 · 세라피나, 088c = 안셀모 · 니노 · 바스티아노 · 마테오 · 093-5. 까닭: 증인 칸이 088b · 088c · 072가 함께 쓰는 틀이고, 결투 판이 0이라 늘 해냄의 한도(2650)와 떨어져 먼저 끝낼 수 있다. 088이 고치는 것: 새 `scripts/story/story_cameo.gd`, `story_chapter.gd`(칸 하나), `story_text.gd`(함수 셋 · 상수 셋 · `closing_card` 두 줄), `data/story/chapter_02.tres` · `chapter_05.tres`(줄), 테스트 넷 · 찍기 둘 · 걷기 줄 하나, 노트의 "나오는 판" 줄. 의뢰 · 이야기 · 날 · 소식 파일 0, `closing.gd` 0줄.

2643. **칸 — `StoryCameo`**(새 자원, `scripts/story/story_cameo.gd`, `class_name StoryCameo extends Resource`):
- `flag: String` — 이 표시가 폐점의 플래그에 있어야 선다(하나 — 2018). 데이터가 남기는 표시이거나 앞 장의 끝 표시 `story.end.<장>.<끝>`.
- `text: String` — 60자 안, 문단 하나(`StoryText.CAMEO_MAX := 60`).
- `ends: PackedStringArray` — 빈 목록 = 장의 아무 끝, 아니면 `kept` · `failed` · `declined` 가운데(2018에 더한 칸 — 5장을 돌려보낸 끝에는 광장의 판이 없고, 2장의 모자 줄은 끝마다 글이 다르다. 되돌리기 쉬움 — 칸을 비우면 2018 그대로).
- `StoryChapter`에 `@export var cameos: Array[StoryCameo] = []`(주석 한 줄 — 비면 카드가 지금과 같다, 결정 2643). 줄은 장 파일 안의 `sub_resource`로 둔다(갈래 `branches`와 같은 꼴 — 파일 수 0).
- 저장 표시 0: 장이 끝난 그 폐점에만 서고 다시 보이지 않는다(카드가 그날의 요약 `story_ended`에서 짓는다).

2644. **표시 규칙**(`scripts/story/story_text.gd`, 순수 함수):
- `const CAMEO_LIMIT := 2`, `const CAMEO_ENDS := ["kept", "failed", "declined"]`.
- `static func cameos_for(chapter: StoryChapter, end: String, flags: PackedStringArray) -> Array[StoryCameo]` — 목록 차례로 `flags.has(line.flag)`이고 (`ends`가 비었거나 `end`를 가짐)인 줄의 처음 `CAMEO_LIMIT`개. `chapter`가 null이면 빈 목록.
- `static func end_text_with_cameos(chapter: StoryChapter, end: String, flags: PackedStringArray) -> String` — `end_text(chapter, end)`가 빈 글이면 빈 글, 아니면 그 글 뒤에 줄마다 `PARAGRAPH_GAP` + `text`.
- `closing_card`의 두 자리(126행 `card["prior"]` · 135행 `body`)가 `end_text` 대신 `end_text_with_cameos(…, flags)`를 부른다. 그래서 장 끝 글이 앞 장 칸에 서든 본문에 서든 증인 줄이 따라간다. `closing.gd` · 칸 이름 · 차례는 그대로(줄은 같은 라벨 안의 줄바꿈 — 색 · 머리말 없음, 임시).
- 증인 줄이 맞지 않거나 `cameos`가 빈 장은 카드의 `str()`가 지금과 글자까지 같다(T524 ①).

2645. **데이터 검사** `static func cameo_problems(chapters: Array, all_flags: PackedStringArray) -> PackedStringArray`(077 `news_problems`의 꼴):
- ① 글 1~60자 · 문단 하나 ② `flag`가 비지 않고, `all_flags`에 있거나 `story.end.<id>.<끝>` 꼴이면서 `<id>`가 목록에서 **이 장보다 앞의** 장 id이고 `<끝>`이 `CAMEO_ENDS`에 듦(이 장의 끝 표시는 `ends`로 쓴다) ③ `ends`의 값이 `CAMEO_ENDS` 안이고 겹치지 않음 ④ 한 장 안에서 같은 `flag`의 두 줄은 `ends`가 서로 겹치지 않음(겹치면 뒤 줄이 영영 못 선다).
- 실제 데이터는 T523이, 어김 넷은 T524가 본다. `all_flags`는 T411이 쓰는 `_data_flags(sched)`(`tests/story_screen_tests.gd` 670행)와 같은 목록.

2646. **판의 셈에 증인 줄**(2168 ③을 잇는다): `tests/character_tests.gd` `t424_counts`(561행~)가 `count_games`에 넘기는 글 목록을 `_news_texts(sched)` + 새 도우미 `_cameo_texts(sched)`(일정의 장마다 `cameos`의 `text`)로. `count_games`의 꼴 · 표본 단언(599~605행)은 그대로. INFO 줄의 수만 오르고(이름 든 사람마다 +1) `STRICT` false라 실패는 없다. 노트(`docs/story/characters.md`)는 이름이 든 사람마다 "나오는 판" 줄 끝에 그 장 파일 경로 하나(이미 있으면 0줄 — 2167 ⑥ "증인"). 자리 표의 수 칸은 다음 `INFO T424`가 센다(고치지 않는다). T424는 글이 있는지만 세고 그 줄이 서는지는 보지 않으니, 계획이 판 셈으로 **내세우는** 것은 2647 "내세우는 조건"을 지난 줄뿐이다(노트의 경로도 그 줄만 — C1b ⑥ 뒤 메인 걸음).

2647. **2장 · 5장의 줄**(**메인이 대신 고름** — 글은 임시, 글자 수는 어림이고 T523이 잰다. 바꾸고 싶으면 구현자가 보고):
- 고른 법: 2장 공청은 1 · 2주차 이야기가 남기는 표시(그날 늦은 손에도 있는 것), 5장 광장은 연계의 해냄 표시 넷 → 매듭 하나. 2장의 차례는 H1 → H3 · H4(편 가름 — 짝 판 `pair_hatter` · `pair_baker`를 받은 손에는 `sided_hatter` · `sided_baker` 가운데 정확히 하나, `pair_hatter`의 `excluded_flags`) → H2 …. 걷기는 편을 바꾸지 않으니(`tests/story_walk.gd` 244행 `day.accept()`만 — `_side` 0 = 일정에 든 `pair_hatter`, `day_06.tres`) 늘 해냄 손은 처음 둘로 **토마소 · 베아트리체**를 본다(5장은 브루노 · 산드로와 페루초). 다른 손은 앞 줄의 표시가 없을 때 뒤 줄이 올라온다. 메인 인물(니노 · 아델레 등)의 줄은 088에 두지 않는다 — 처음 둘을 차지하면 2018 #5(일반 손님이 돌아온다)가 줄어든다.
- **내세우는 조건**(D2 — 088 · 088b · 088c · 072 모두): 계획이 인물의 판 셈이나 놀라움으로 내세우는 증인 줄은 `walkcameo`에서 적어도 한 손(가능하면 늘 해냄이나 반반)에 서야 한다. 놀라움은 증인 줄에 두지 않는다(`CAMEO_LIMIT` 2라 목록 뒤쪽 줄은 거의 서지 않는다). 088의 열세 줄은 놀라움이 아니고, 판 +1로 내세우는 것은 V1 b의 여섯 손 가운데 한 손 이상에 선 줄의 이름뿐이다. 어느 손에도 서지 않은 줄(예: 걷기가 고르지 않는 편의 H4)은 글로 남기되(실제 플레이어는 만날 수 있다) 보고서에 "서지 않음"으로 적고 그 이름의 노트 경로를 더하지 않는다.
- 사연 · 노트와 맞는지는 design 검토가 본다.

`chapter_02.tres`(hearing) — 목록 차례:

| # | `flag` | `ends` | 글(어림 자) | 이름(판 +1) |
|---|---|---|---|---|
| H1 | `tomaso_helped` | 빔 | "공청 맨 뒷줄에 품팔이 토마소가 모자를 벗어 쥐고 서 있었다."(34) | 토마소 |
| H3a | `sided_hatter` | `kept` | "모자 가게 베아트리체가 떨어진 원통 모자의 솔기를 오래 눈여겨보았다."(38) | 베아트리체 |
| H3b | `sided_hatter` | `failed` · `declined` | "모자 가게 베아트리체가 공청이 끝나도록 원통 모자 쪽만 바라보고 있었다."(36) | 베아트리체 |
| H4 | `sided_baker` | 빔 | "제빵사 굴리엘모는 빵 바구니를 낀 채 공청 문간에서 끝까지 서 있었다."(38) | 굴리엘모 |
| H2 | `washer_done` | 빔 | "세탁부 넬라가 빨래터 아낙들을 데리고 와 계단 끝에 앉아 있었다."(36) | 넬라 |
| H5 | `sparred_master` | `kept` · `failed` | "검술 사범 아고스티노가 팔짱을 낀 채 판을 끝까지 보고 갔다."(33) | 아고스티노 |
| H6 | `dunned_master` | 빔 | "대금업자 비토리오가 조례 읽는 소리를 들으며 장부에 무언가를 적었다."(37) | 비토리오 |

`chapter_05.tres`(edict) — 모두 `ends` = `kept` · `failed`(돌려보낸 끝에는 광장의 판이 없다):

| # | `flag` | 글(어림 자) | 이름(판 +1) |
|---|---|---|---|
| E1 | `veteran_kept` | "광장 둘레의 줄은 퇴역병 브루노가 쳤다. 그는 끝까지 칼집에 손을 대지 않았다."(44) | 브루노 |
| E2 | `town_gown_kept` | "도제 산드로와 장학생 페루초는 한 줄에 서서 어느 쪽에도 돈을 걸지 않았다."(40) | 산드로 · 페루초 |
| E3 | `dojo_kept` | "아고스티노 사범이 새 문하생 로렌초를 맨 앞줄에 세워 두었다."(32) | 아고스티노 · 로렌초 |
| E4 | `carnival_kept` | "가면 공방 주인 피포가 가면 없이 와 분수 턱에 앉아 있었다."(32) | 피포 |
| E5 | `sister_sword_kept` | "바르톨로의 누이 이네스가 구경꾼 틈에서 두 손을 모으고 있었다."(34) | 이네스 · 바르톨로 |
| E6 | `knot.appeal` | "양봉가 체칠리아가 공증인 탁자 곁에 꿀 한 단지를 두고 갔다."(32) | 체칠리아 |

- 맞물림: H1은 2장 제목 「조례의 모자」, E1은 소식 `veteran_sergeant`("둘레에 줄을 치고, 제 칼집에는 손을 대지 않는다"), E2는 `town_gown_table` · 5장 형편 줄("내기꾼들이 … 돈을 건다"), E3은 `dojo_4`(첫 입문자 로렌초), E4는 `carnival_face`, E6은 5장이 기다리는 매듭 `appeal`. 4장의 끝 표시로 가르는 줄(예: 니노)은 088c의 몫이다.

2648. **걷기 줄 `walkcameo`**(이 계획의 증거 — 골든 밖): `tests/story_walk.gd`의 frame 칸(338~340행, `news_card`를 짓는 자리)에서 그날 요약의 `story_ended`가 있으면 `StoryText.cameos_for(그 장, 끝, 폐점 플래그)`의 `flag`들을 `row["cameo"]`에, 새 `cameo_lines(hand, rows)`가 `walkcameo,<손>,<날>,<장 id>,<끝>,<flag|flag 또는 ->`를 장이 끝난 날마다 낸다. `walk_line` · `digest_line`은 이 칸을 읽지 않는다(골든 그대로). `tests/story_walk_main.gd`가 `news_lines`를 부르는 자리 옆에서 부르고, `tests/run_story_walk.ps1` 76행 거름에 `walkcameo`.

2649. **확인 — 싼 길부터**(workflow "확인의 고르기"):
- 자동 확인은 메인이 `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn story-088 -Budget 450`을 전경으로(마지막 줄이 `CHECK: PARTIAL`이면 같은 명령을 다시). 바뀐 파일(`scripts/story/` · 장 데이터 · 테스트 · 찍기 · `run_ui_shots.ps1` — `impact.psd1`은 고치지 않는다: `schedule` 규칙의 Ui 접두 `closing-ch`가 새 장을 덮는다)로 check.ps1이 층을 고른다 — 빠른 층 전부나 Full로 골라져도 받아들인다. **기대 요약**: tests 바탕 + 2(T523 · T524) ALL PASS(T411 · T412 · T422~T425 · T239 · T117 그대로 PASS, T424 INFO 줄의 수만 오름), `storygold` · `nostory` SAME(`OLD14`), `storygold100` SAME, 이야기 걷기 골든 SAME, 이벤트 골든 OK, 결투 골든 · 상대 찍기는 골라지면 SAME, UI는 받아들이는 장만 다름(아래), `storyfit` · `wearhit` 판정 0, `CHECK: OK`. 긴 골든은 같은 명령에 `-Long`을 한 번(`storygold500` SAME).
- **골든은 다시 쓰지 않는다** — 088은 플래그 · 날 · 판을 바꾸지 않는다. 골든이 하나라도 DIFF면 멈추고 메인에게(증인 칸이 걷기 · 다이제스트로 샌 것 — `-WriteGolden` 하지 않는다). 처음 다른 날은 "없음"이 기대다.
- **UI**(받아들이는 다름 — **메인이 대신 고름**): ① 새 장 둘 `closing-ch2-cameo`(1막에서 가장 긴 꼴 — 완료 기준 4) · `closing-ch5-cameo` ② 픽스처의 플래그에 증인 표시가 든 기존 장 — 후보는 `closing-ch2-kept` · `-failed` · `-declined` · `closing-ch5-kept` · `-failed`(구현자가 각 장의 픽스처 플래그로 서는지 미리 적어 둔다 — C1b ③). 그 밖의 장이 다르면 멈춘다. 눈 판정은 새 `sonnet` 하위 에이전트(메인은 장을 Read하지 않는다)가 바탕과 두 장씩: 글이 잘리지 않음, 증인 줄이 장 끝 글 바로 아래, 카드가 장부와 겹치지 않음, 깨진 글자 없음 — 판정 줄만.
- **걷기는 verifier**(요약으로 안 되는 긴 견줌): V0(작업 0) · V1(C1 뒤)의 명령은 작업 목록에. V1의 기대: `walkcameo`를 뺀 모든 줄이 V0과 글자까지 같고, `walkcameo,always,20,hearing,kept,tomaso_helped|sided_hatter` · `walkcameo,always,60,edict,kept,veteran_kept|town_gown_kept`(날은 V0의 장 첫날 · 엔딩이 다르면 그 날), 여섯 손의 `walkcameo` 줄과 거기서 뽑은 "손마다 선 줄 / 어느 손에도 서지 않은 줄"(2647 "내세우는 조건")을 보고서에.
- **번호가 바뀌는 커밋 앞의 `-Full`**: 088 끝(커밋 C2)의 HANDOFF는 "다음은 088b"(같은 번호 — 더 돌리지 않음). 088 묶음의 마지막 덩어리(088c, 088c가 서지 않으면 088b) 끝에 HANDOFF를 "다음은 089"로 고치는 커밋 앞에 `check.ps1 -Turn story-088 -Full -Budget 450`을 OK까지.

2650. **늘 해냄 `1-end` 40%와 088b의 자리**(**메인이 대신 고름 1**의 결과 — 고르지 못한 한 줄은 사용자에게):
- 088 · 088c는 늘 해냄 손의 1~60일차에 이야기 판을 더하지 않는다(088은 판 0, 088c의 마테오 판은 5장 끝 표시로 서서 늘 해냄 61일차 뒤). 088c의 소식 · 증인 줄은 결투가 아니다.
- 088b는 2015가 "장 묶음 이야기 둘 · 둘"(아델레 1장 뒤 · 4장 뒤, 세라피나 4장 뒤 둘)로 적었고, 늘 해냄 손에서 모두 1~60일차다. V0이 085 · 087 실측 그대로(72/180)면 `roundi` 때문에 **하나만 더해도 41%**라 40%를 지키는 자리가 없다. 찾은 갈래 둘:
  - (가) **40% 그대로** — 088b의 1~60일차 몫을 결투 아닌 판으로: 아델레는 1장 뒤 소식(공증인 사무소의 심부름 — 놀라움의 복선, `needs_end`로 1장 끝을 가름) · 5장 끝 글 한 구절(받아 적는 견습 — 놀라움, 증인 줄에는 두지 않는다 — 2647 "내세우는 조건"), 부탁의 판은 5장 끝 표시로 서는 장 밖 이야기 하나(늘 해냄 61일차 뒤 — 072의 아델레 +1과 합칠지 088b가 본다). 세라피나는 간판 소식 하나 · "정정하겠습니다"의 판 하나를 5장 끝 표시 뒤에. 판 셈: 아델레 1 → 3(소식 · 판), 세라피나 7 → 8. 잃는 것: 2015의 "장 사이에 돌아오는" 꼴 — 두 사람의 결투 판이 **1막 끝(5장) 뒤**로 간다. 지금 빌드에서는 늘 해냄 손의 이야기 마지막 날 60일차 뒤이고, 091의 긴 틀(엔딩 380~420일)에서 2막이 들어오면 그 자리는 1막과 2막 사이의 막간이 된다(이야기가 끝난 뒤의 덤이 아니다).
    - 만나는 때 (가): 늘 해냄 — 아델레 소식은 1장 뒤(6~19일차) · 5장 끝 글 한 구절은 60일차 · 판은 61일차부터, 세라피나 간판 소식은 3장 뒤(33~45일차) · 판은 61일차부터. 반반 — 소식은 같은 장 뒤 자리, 판은 5장이 끝난 76~78일차 뒤(반반의 이야기 마지막 날 81 앞뒤).
  - (나) **한도를 42%로** — 088b가 1~60일차에 판 **셋까지**(아델레 1장 뒤 · 4장 뒤, 세라피나 4장 뒤 하나 — 간판은 소식): 72 + 3 = 75/180 = 41.7% → 42. 하나 더(76/180 = 42.2%)도 42라 089 · 090에 판 하나의 여유가 남는다. 2015의 꼴을 거의 지킨다(세라피나 둘 가운데 간판만 소식).
    - 만나는 때 (나): 늘 해냄 — 아델레 판은 1장 뒤(6~19일차) · 4장 뒤(46~59일차), 세라피나 간판 소식은 3장 뒤(33~45일차) · 판은 4장 뒤(46~59일차). 반반 — 같은 장 뒤 자리(장 첫날이 늦은 만큼 늦다 — 정확한 날은 088b의 걷기).
- 40% 한도가 지키는 것(081 2323): **날 목록의 손님이 결투의 바탕으로 남는다** — 손으로 지은 이야기 판이 하루 판의 몫을 넘어 일반 손님을 밀어내지 않게.
- **추천 (나)**: 40 → 42는 늘 해냄 손의 60일 180판에서 지어 둔 판이 넷 늘어나는 차이이고, 창마다의 아래 한도(25%)는 그대로다. 180판 가운데 105판 이상이 여전히 날 목록의 손님이라 위의 뜻 안이다.
- **답이 오기 전에 088b가 시작되면 (가)로 간다**(한도를 바꾸지 않는 쪽 — 뒤에 (나)가 오면 088b의 판을 61일차 앞으로 옮기기만 하면 된다: 이야기의 `chapter` · `chapter_wait_days` · `requires_flags` 칸뿐).
- V0의 수가 72/180이 아니면 여유 판 수 k = `roundi(100 × (made + k) / fought) ≤ 40`인 가장 큰 k로 다시 셈하고(k ≥ 3이면 이 결정이 빠진다 — 사용자 결정 줄을 지운다), 보고서와 088b 계획의 머리에 적는다.
- 반반 손의 band 끝(087-5 — 엔딩 81, band 85)은 088b가 제 걷기로 다시 본다. 088은 판 0이라 V1에서 그대로여야 한다.

## 작업 목록

구현은 Sonnet 구현자가 하고 고친 파일과 diff 요약만 돌려준다(Edit로만 고치고 다시 읽지 않음 · 로드한 자원을 고치지 않음 · 새 이름은 Grep · `.tres`의 `load_steps` · ext_resource id를 맞춤 · 글은 2647 그대로(바꾸고 싶으면 보고) · 떨어질 단언은 고치지 말고 보고 · 범위 밖은 보고만). **구현자는 테스트 · Godot를 돌리지 않는다.** check.ps1은 메인이 전경으로, 걷기는 verifier가 차례(`story-088`)를 받아 돌린다 — verifier 묶음 앞에 메인이 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi\tests\wait_turn.ps1 -Name story-088 -MaxWaitSec 0`을 **백그라운드로** 걸어 "TURN"을 받고 같은 이름을 넘긴다(verifier는 한 번만 부르고 기다리지 않음). 끝나면(실패해도) `-Release`. 폴링 · `sleep` 금지. verifier의 출력은 UTF-8 파일로 받고 판정 줄만 돌려받는다.

### 작업 0 — 바탕(메인)

| # | 할 일 | 확인 |
|---|---|---|
| ① | `git status` 깨끗, HEAD `bd26b74`(가지 `story-088`) | 출력 |
| ② | Grep(이 나무 · `C:\godot\bravi` · `C:\godot\bravi-r02b` · `C:\godot\bravi-095` 가운데 있는 것): 결정 2642~2652 · `T523` · `T524` · 새 이름(`StoryCameo` · `story_cameo` · `cameos_for` · `cameo_problems` · `end_text_with_cameos` · `CAMEO_` · `walkcameo` · `closing-ch2-cameo` · `closing-ch5-cameo` · `bravi-088-gold`) | 0. 겹치면 다음 빈 번호 · 이름으로 이 파일 · 지시문을 고친다 |
| ③ | 2647의 표시 열둘이 데이터에 있음(`data/commissions`에서 `sets_flags` · `success_flags`를 Grep — 이 파일을 쓸 때 모두 있었다: `first_blood_poor` · `washer_ledger` · `pair_hatter` · `pair_baker` · `spar` · `dun_master` · `veteran_4` · `town_gown_4` · `dojo_4` · `carnival_3` · `sister_sword` · `appeal_3`). `tests/ui_shots.gd`의 `closing-ch2-*` · `closing-ch3-open` · `closing-ch5-kept` 함수 이름(C1b ①이 본뜬다) | 다르면 2647 표를 고치고 C1a 지시문에 |
| ④ | **V0**(verifier — 차례를 메인이 먼저): `powershell -ExecutionPolicy Bypass -File tests\run_story_walk.ps1 -Mode base -Hands always,half,halfb,declinekey,fail,failhurt` → `C:\godot\bravi-088-gold\c0\walk.txt`(UTF-8). 돌려받을 줄: `walkratio` 전부 · `bandend` · `band` · `walkvia` · `walkqueue` · 손마다 장 첫날 다섯과 엔딩 날 | 기대(085 · 087 실측, 096은 61일차 뒤 · 꼬리만 고쳤다): `walkratio,always,1-end,72,180,40`, `bandend,half,81,60-85,OK`, 늘 해냄 장 첫날 5 · 20 · 33 · 46 · 60 · 엔딩 60. 다르면 멈추지 않고 그 수로 2650의 k를 셈해 보고서에 — 088은 판이 0이라 이 수에 기대지 않는다 |
| ⑤ | 이 계획 파일(검토 뒤의 판)과 "규칙 갈래에 알릴 파일"을 `docs/HANDOFF.md`의 알림 줄로 커밋 | 커밋 |

### C1a — 칸 · 데이터 · 테스트(구현자 1, 커밋 없음)

| 걸음 | 파일 | 할 일 | 확인 |
|---|---|---|---|
| ① | `scripts/story/story_cameo.gd`(새) | 2643의 칸 셋, 칸마다 한 줄 주석(까닭만) | T524 |
| ② | `scripts/story/story_chapter.gd` | 2643의 `cameos` 칸(`retry_text` 뒤 · `act` 앞, 주석 한 줄) | T524 ① |
| ③ | `scripts/story/story_text.gd` | 2644의 상수 둘 · `CAMEO_MAX := 60` · `cameos_for` · `end_text_with_cameos` · `closing_card` 126 · 135행, 2645의 `cameo_problems`(한도 검사 절 — `news_problems` 아래) | T523 · T524 |
| ④ | `data/story/chapter_02.tres` · `chapter_05.tres` | 2647의 표 — `sub_resource` 줄마다(`script` = story_cameo.gd의 ext_resource), `[resource]`에 `cameos = Array[ExtResource("…")]([…])`, `load_steps` 맞춤. 다른 칸은 한 글자도 바꾸지 않는다 | T523 · T117 · `text_problems` |
| ⑤ | `tests/story_screen_tests.gd` | `list`의 T412 다음에 **T523** · **T524**(아래), 절 머리 `# === T523 · T524`는 T412 함수 뒤 | V1 a |
| ⑥ | `tests/character_tests.gd` | 2646 — `_cameo_texts(sched)`(131행 `_news_texts` 아래) · `t424_counts` 568행의 셋째 인자를 두 목록의 합으로. 1행 머리 주석에 "증인 줄도 센다(088 2646)" 한 구절 | V1 a의 T424 INFO |

- **T523**(실제 데이터): ① `Text.cameo_problems(sched.chapters, _data_flags(sched))`가 빔 ② 줄마다 `Tables.CHARACTERS`의 이름 하나 이상이 낱말 머리로 든다(`character_tests.gd` `has_word_head`와 같은 셈 — 불러 쓰거나 같은 꼴의 도우미) ③ `hearing` 4줄 이상 · `edict` 4줄 이상, `edict` 줄의 `ends`는 비지 않고 `declined`가 없다 ④ `sheath` · `ledger` · `scar`는 0줄(088 범위 — 088b · 088c가 줄을 더하면 그 계획이 이 단언을 고친다) ⑤ INFO `증인 줄 — 장마다 0/7/0/0/6`.
- **T524**(시험용 장 — `StoryChapter.new()`로 짓는다, T412의 꼴): ① `cameos`가 빈 장의 끝난 폐점 카드는 `str(card)`가 줄을 지운 사본의 카드와 같고 `body == end_text` ② 표시가 있으면 `body == end_text + "\n" + text`, 없으면 `end_text` 그대로 ③ `ends ["kept"]` 줄은 kept에만, 빈 `ends`는 끝 셋 모두 ④ 맞는 줄이 셋이면 목록 차례의 처음 둘 ⑤ 장 A가 끝나고 장 B가 같은 폐점에 열리면 증인 줄은 `card["prior"]`에 있고 `card["body"]`(열림 글)에는 없다 ⑥ 끝난 날이 아닌 폐점(열림 · 기다림 · 다시 청함 · 마지막 장 뒤)에는 증인 글이 카드 어디에도 없다 ⑦ `cameo_problems`가 어김을 하나씩 잡는다 — 61자 · 두 문단 · 빈 `flag` · 모르는 `flag` · 같은 장이나 뒤 장의 `story.end` · 모르는 끝 · `ends` 안의 겹침 · 같은 `flag` 두 줄의 `ends` 겹침, 앞 장의 `story.end.<id>.kept`는 받는다 ⑧ `cameos_for(null, …)`은 빈 목록.
- 메인이 C1a diff를 보고(`closing.gd` · 의뢰 · 이야기 · 날 · 소식 파일 0줄인지 `git diff --name-only`) C1b로.
- **가져오기 걸음**(메인, C1a diff를 본 뒤 C1b 앞 — 어쨌든 V1 a 앞): `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn story-088 -Base HEAD -Head HEAD -Tests <파일 하나 — 예: story_screen_tests>`(전경) — 새 `class_name StoryCameo`가 가져와지고 `scripts/story/story_cameo.gd.uid`가 생긴다. 생기지 않거나 가져오기 오류면 멈춘다.

### C1b — 찍기 · 걷기 · 노트(구현자 2 — 경로 · 계획 버전 · C1a diff 요약을 넘겨 새로 부른다)

| 걸음 | 파일 | 할 일 | 확인 |
|---|---|---|---|
| ① | `tests/ui_shots.gd` | 목록 끝에 `closing-ch2-cameo`(실제 일정 — 1막에서 가장 긴 꼴: 2장 kept 폐점, `StoryBody` = 2장 끝 글 + 증인 둘, 머리 · 형편(mood) · 진행(progress)이 함께 섬, `StoryPrior` 빔 · 열림 글 없음. 증인 표시는 kept에서 **실제로 함께 설 수 있는** 가장 긴 둘만 — 초안 H3a · H6(38 · 37자. H3a · H4는 `pair_hatter`의 `excluded_flags` 때문에 실제 판에서 함께 서지 못하니 쓰지 않는다)) · `closing-ch5-cameo`(실제 일정 — 5장 kept, `StoryBody` = 끝 글 + 가장 긴 둘(초안 E1 · E2)). 각 장이 `StoryBody`에 증인 글 둘을 다 갖지 않거나 `StoryPrior`에 가지면 `push_error`. 픽스처는 작업 0 ③의 `closing-ch2-kept` · `closing-ch5-kept` 함수를 본뜬다. 앞 장 칸 꼴은 찍지 않는다(1막 일정에서 생기지 않음 — 완료 기준 4, 논리는 T524 ⑤) | V1 a의 UI |
| ② | `tests/run_ui_shots.ps1` | 250~256행 `$storyShots`와 323~340행 `$storyKinds`(`closing`)에 새 장 둘, 머리 주석에 한 줄("Plan 088 added two closing shots with cameo lines") · 장 수를 세는 곳이 있으면 +2 | V1 a의 `storyfit` · `wearhit` |
| ③ | (보고) | 기존 `closing-ch2-kept` · `-failed` · `-declined` · `closing-ch5-kept` · `-failed` · `-declined`의 픽스처 플래그에 2647의 표시가 드는지 — 들면 그 장은 증인 줄이 서서 다르게 찍힌다(받아들이는 다름 목록) | 메인이 V1 a 판정에 씀 |
| ④ | `tests/impact.psd1` | **고치지 않는다** — `schedule` 규칙의 Ui 접두 `closing-ch`가 새 장 둘을 덮는다 | `check.ps1 -DryRun` 종료 0 · 새 장이 골라짐 |
| ⑤ | `tests/story_walk.gd` · `tests/story_walk_main.gd` · `tests/run_story_walk.ps1` | 2648의 `walkcameo` | V1 b |
| ⑥ | `docs/story/characters.md` | 2646 — 2647 표의 이름 든 사람마다 "나오는 판" 줄 끝에 `data/story/chapter_02.tres` 또는 `chapter_05.tres`(이미 있으면 0줄). 다른 칸 · 보임 표시는 건드리지 않는다. V1 b 뒤 메인이 어느 손에도 서지 않은 줄의 이름(그 이름의 다른 증인 줄도 서지 않았을 때)의 경로를 되돌린다(2647 "내세우는 조건" — 되돌렸으면 커밋 C1 앞에 V1 a의 check.ps1을 한 번 더, 캐시에서 이어 감) | V1 a의 T423 · T425 |

### V1 — 확인(커밋 C1 앞)

| # | 누가 | 무엇 | 기대 |
|---|---|---|---|
| a | 메인 | `check.ps1 -Turn story-088 -Budget 450`(PARTIAL이면 다시), 그다음 `-Long` 한 번 | 2649의 기대 요약 · `CHECK: OK` |
| b | verifier | 작업 0 ④의 명령 그대로 → `C:\godot\bravi-088-gold\c1\walk.txt`, `walkcameo` 줄을 뺀 두 파일을 기계로 견줌(`Compare-Object`) | 다름 0, `walkcameo` 줄 — 늘 해냄 20일차 `hearing,kept,tomaso_helped|sided_hatter` · 60일차 `edict,kept,veteran_kept|town_gown_kept`(어림 — 다른 둘이면 보고서에, 장이 끝난 날에 0줄이면 멈추고 메인에게). 여섯 손 줄 전부와 "줄마다 선 손 / 어느 손에도 서지 않은 줄"(2647 "내세우는 조건" — 기대: H4는 서지 않음)을 보고서에 |
| c | `sonnet` 하위 에이전트 | 2649 UI 줄의 눈 판정 — `closing-ch2-cameo` · `closing-ch5-cameo` · C1b ③에서 달라진 장 하나 | 판정 줄만 · 넘침 0 |

→ **커밋 C1**(코드 · 데이터 · 테스트 · 찍기 · 걷기 줄 · 노트, 그리고 `scripts/story/story_cameo.gd.uid`).

### C2 — 문서(메인, 코드 0줄)

| 파일 | 할 일 |
|---|---|
| `docs/DECISIONS.md` | 2642~2652 한 줄씩 + 실행 줄(V0의 수 · 2650의 k) |
| `docs/reports/088-main-cast-rewrite.md` | 보고서 — V0의 `walkratio` · `bandend` · 장 첫날, `walkcameo` 여섯 손, UI 다름 목록, T424 INFO의 오른 수 |
| `docs/rules/commissions.md` 59행 끝 | "장이 끝난 폐점의 사건 글 아래에 증인 줄 둘까지(`StoryChapter.cameos` · `StoryCameo` — 표시 하나 · 끝 칸 · 60자, 목록 차례의 처음 둘, 앞 장 칸에 서도 따라간다. 데이터 규칙은 `StoryText.cameo_problems`와 T523 — 계획 088 결정 2643~2645)" 한 구절 |
| `docs/BACKLOG.md` | 085-2를 "2650으로 넘김 — 088b 앞 사용자 답"으로, 실행에서 찾은 것(예: 증인 줄이 서지 않는 손 · 어느 손에도 서지 않은 줄), 그리고 "앞 장 칸 꼴(장 끝 + 증인 줄 + 같은 폐점의 열림 글)은 1막에 없다 — 같은 폐점에 다음 장이 열리는 일정(`gap_days` 0)을 처음 짓는 계획이 시험용 장(`closing-story-*` 계열)의 찍기를 더하고 `run_ui_shots.ps1`의 두 표에 넣는다" 한 줄 |
| `docs/story/characters-audit.md` | 77행 088 줄 머리에 "088 **끝**(증인 칸 — 칸 0, 판은 INFO T424로) · 088b · 088c 남음" |
| `docs/plans/074-story-expansion-roadmap.md` 392행 · `091-long-run-roadmap.md` 412행 | "088 끝(증인 칸 · 2 · 5장 줄) · 다음 088b" |
| `docs/HANDOFF_BOARDS.md` | 판 줄 하나(아래 "나중에 모아 볼 것") · 2650의 사용자 결정 줄 |
| `docs/PROGRESS.md` · `docs/HANDOFF.md`("다음은 088b" — 같은 번호라 `/clear` 없이 잇되, 컨텍스트가 200k 이상이면 이 커밋 뒤에서 끊는다) | 끝 |

- 나중에 모아 볼 것(판 — 막지 않음): 2장 · 5장이 끝난 폐점의 증인 줄이 "그 손님이 왔다"로 읽히는가, 둘이 많거나 적은가, 2장 kept 카드(가장 긴 꼴)가 붐비는가, 장 끝 글의 마지막 문장(고리 · 마지막 그림)이 증인 줄 뒤로 묻히지 않는가.

## 088b · 088c의 범위

제 계획 파일은 그 차례에 planner가 쓴다(이 표가 범위다 — 세부의 고름은 그 계획). 둘 다 새 그림 · 새 인물 · 새 상대 · `scripts/` 0줄, R08의 조건 · 덧조건은 쓰지 않는다. 새 의뢰는 봇 단계 대신 대본 채점 줄(T490 — `ROW_COUNT` 지금 74), 의뢰 나무의 수를 세는 단언(지금 125 — T514 · T517 · T520)을 같은 커밋에서 고친다. 사연은 280자 · 문단 둘(T117), 상대의 버릇 귀띔은 첫 문단(T349 ④). 이야기 손님은 못 만나면 다시 서고 돌려보내면 닫힌다.

**공통 제약(v2에서 고침 — 근거 "장 데이터 규칙")**: 장 이야기(`chapter`가 있는 이야기)의 의뢰는 `sets_flags`가 제 연계 표시만이고 짝이 없어야 한다(T239 ③ — `tests/story_tests.gd` 1145~1146행). `requires_flags` · `excluded_flags`는 장 이야기도 가질 수 있다(`TaleLine._t_allowed_by` — 본보기 dyers_2 · dyers_3 · appeal_2 · appeal_3의 `requires_flags chain.*.N`, appeal_3의 `excluded_flags knot.appeal`). 셋 다 비어야 하는 것은 1장 열쇠 `sheath_adele` 하나다(`tests/chapter_tests.gd` 249행). 그래서 "앞 장의 끝으로 가르는" 판은 세 길로 지을 수 있다 — (ㄱ) 장 밖 이야기(`chapter` 빔, `from_day` + `requires_flags story.end.<장>.<끝>` — 끝마다 사본) (ㄴ) 장 묶음 이야기 + `requires_flags story.end.<앞 장>.<끝>` 사본 (ㄷ) 장 묶음 이야기 하나의 글이 그 장의 세 끝 모두에 맞게. 고름은 088b · 088c 계획이 한다. 그 계획 작업 0이 확인할 것: `story.end.*`를 요구하는 장 곁 이야기는 다른 끝의 손에서 영영 서지 않는다 — 끝마다 사본을 두지 않으면 그 손의 장 곁 이야기가 하나 빠지고(장 열쇠 문 · `walkqueue`에 걸리는지), 사본을 두면 의뢰 수(T490 · T514 · T517 · T520)가 사본만큼 오른다. 소식은 `needs_end`로, 증인 줄은 `flag` = `story.end.<앞 장>.<끝>`(2645 ②)으로 가를 수 있다(증인 줄은 2647 "내세우는 조건").

2651. **088b — 아델레 · 세라피나**(BACKLOG 085-2 · 087-5):

| 인물 · 칸 | 판의 꼴(2650 (나) 기준 · (가)면 괄호) | 판 셈 |
|---|---|---|
| 아델레 S1 | 1장 뒤 판 — 니노의 소식과 가벼운 부탁(공통 제약의 (ㄱ) · (ㄴ) 사본 또는 (ㄷ) 1장의 세 끝에 맞는 글 — 088b가 고름). 4장 뒤 판 — 공증인 견습이 된 소식과 부탁(같은 고름) ((가): 1장 뒤 소식 · 5장 뒤 판 하나) | 1 → 3 |
| 아델레 놀라움 | 4장 뒤 판의 첫 문장(견습으로 다시 온다), 복선은 `sheath_adele` 정산 줄 · 1장 해낸 끝 "길드에도 이 판 이야기가 들어갔다". 5장 끝 글(`end_text_kept` — 120자 안) 한 구절 "받아 적는 견습"((가): 이 5장 한 구절이 놀라움의 자리). 증인 줄에는 두지 않는다(2647 "내세우는 조건") | — |
| 세라피나 S1 | 간판을 고친다 → 소식 하나(`after_chapter ledger` · `needs_end`로 3장 끝을 가름 — `cross_notice`를 받는 줄). "정정하겠습니다"를 받는다 → 판 하나(4장 뒤 — 3장 끝으로 가르면 공통 제약의 (ㄱ) 또는 (ㄴ)) ((가): 판은 5장 끝 뒤) | 7 → 8 |
| 세라피나 놀라움 | 끝을 보는 판을 청하러 온 손님을 이쪽으로 돌려보낸다 — 위 판의 의뢰인 · 사연(손님은 직함만 `UNNAMED` 또는 세라피나 자신 — 그림은 기존 것, 088b 작업 0이 고름). 고리: `noble_ledger` 해냄("한동안 펜을 못 쥔다")과 3장 `bent` 갈래 문단 — `story.oath_bent`로 가르는 글 한 구절 | — |

- 확인: 088b의 V0이 이 파일 V1 b의 파일(`c1\walk.txt`)이고, 088b 뒤 늘 해냄 `1-end` ≤ 한도(2650의 답), 창마다 ≥ 25%, 반반 `bandend` OK(85 안 — 087-5), `walkqueue` · `walkgap` 3 이하, 골든 넷을 다시 쓰고 처음 다른 날(아델레 1장 뒤 판이면 6~19일차 — 088b가 정함).
- 고칠 테스트(그 계획 작업 0이 Grep): T490 · T239(장 이야기를 더하면 `story_tests.gd` 300행 `side_ids` · 303행 문구) · T403 · T410 · T411 · T422~T425 · `story_tables.gd` · `counter_art_tests.gd` · `stage_tests.gd` · T523 ④(증인 줄을 더하면).

2652. **088c — 안셀모 · 니노 · 바스티아노 · 마테오 · BACKLOG 093-5**(늘 해냄 1~60일차 판 0):

| 인물 · 칸 | 판의 꼴 | 판 셈 |
|---|---|---|
| 안셀모 놀라움 | 소식 하나(`after_chapter scar` — 비어 있는 `wait_days` 2 · 4 · 5 · 6 가운데, 지금 1 · 3 · 7~12가 쓰임): 길드장이 제 안에 표를 넣지 않았다 — `guild_vote`("한 표가 모자라")와 `guild_matteo`("조례를 업신여긴 셈")가 복선 | 2 → 3 |
| 니노 +1 | 소식(`after_chapter ledger` — 3장 끝 줄 "그 이름은 곧 니노에게도 닿을 것이다"를 받는 줄, `wait_days` 3 · 6 · 11 밖). 증인 줄로 바꾸려면 2647 "내세우는 조건"을 지나는 자리(늘 해냄이나 반반에서 처음 둘에 드는 차례)여야 하고 2018 #5와 저울질한다 — 088c가 고름 | 3 → 4 |
| 바스티아노 +1 | 소식(`after_chapter scar` · `needs_end`로 4장 끝을 가름 — 손등의 줄 / "칼을 무서워한다고 떠든다") | 3 → 4 |
| 마테오 S1 · 놀라움 | 장 밖 이야기 — `requires_flags` `story.end.edict.kept`(고쳐진 조례의 장부에 증인으로 제 이름) / `story.end.edict.failed` · `.declined`(아버지가 다시 낼 안에 첫 서명) 사본, 거절 = 플래그 없음. 늘 해냄 61일차 뒤. 놀라움(브루노 군모를 쓴 채 두자고 청함)은 이 판의 사연 한 구절 — `guild_hat.tres`는 R08e 목록이라 고치지 않고 복선으로 둔다 | 3 → 4(사본 수만큼 오를 수 있음) |
| BACKLOG 093-5 | `guild_matteo` 끝 문장 "필경사 니노가 이 가게를 일러 줬어요" — 4장 곁 이야기(`chapter_04.tres` `side_tales`)이고 지금 플래그 칸이 모두 비었다. 장 곁 이야기도 `requires_flags`로 가를 수 있으니(공통 제약 (ㄴ) — 앞 장 끝 사본) 고름은 088c: (ㄴ) 3장 끝 사본 / (ㄷ) 끝에 상관없는 글 하나(v1의 고름 — 니노가 4장 열쇠 앞에 장부에서 이 가게 이름을 짚어 준 일). 077의 "4장 곁 사연 한 줄"(2015 #3)은 지킨다 | — |

- 072와의 경계: 아델레 +1 · 안셀모 S1 · 니노 S1 · 바스티아노 S1(후일담)은 072다. 088c의 마테오 판이 072의 엔딩 뒤 날과 겹치면 088c 작업 0이 날을 고른다.
- 088 묶음의 마지막 덩어리가 `CLAUDE.md` 9장 진행 줄(088 끝)과 자리 표 088 줄을 닫고, HANDOFF "다음은 089" 앞에 `-Full`(2649).

## 규칙 갈래에 알릴 파일

- **088**: `scripts/story/story_text.gd`(함수 셋 · `closing_card` 두 줄) · `scripts/story/story_chapter.gd`(칸 하나) · 새 `scripts/story/story_cameo.gd`, `data/story/chapter_02.tres` · `chapter_05.tres`, `tests/story_screen_tests.gd` · `tests/character_tests.gd` · `tests/ui_shots.gd`(목록 끝 두 장) · `tests/run_ui_shots.ps1`(`tests/impact.psd1`은 0줄) · `tests/story_walk.gd` · `tests/story_walk_main.gd` · `tests/run_story_walk.ps1`. R08e · f가 바꿀 의뢰 16판(17파일 — `docs/plans/R08-quest-variety-roadmap.md` 139~154행)과 겹치는 의뢰 파일은 **0**. 규칙 갈래가 UI 장을 더하면 목록 끝 차례가 겹치니 먼저 든 쪽 뒤에 붙인다.
- **088b · 088c(미리 알림)**: 088c의 마테오 판은 R08e 목록의 `variants/guild_hat.tres` · `variants/boar_drive.tres`를 **고치지 않는다**(복선으로만 읽음). 093-5는 `data/commissions/story/guild_matteo.tres`(목록 밖). 088b가 `variants/noble_ledger.tres`(장 끝을 가르는 `success_flags` 판 — R08 2207이 바꾸지 않는 판)를 고칠 수 있다. T490 · 의뢰 나무 수(T514 · T517 · T520)는 088b · 088c가 새 의뢰만큼 올린다 — R08e · f와 같은 단언을 만지니 늦게 드는 쪽이 줄을 합친다.

## 위험

| # | 위험 | 대응 |
|---|---|---|
| W1 | 1막에서 가장 긴 꼴(2장 kept 폐점 — 머리 · 2장 끝 글 + 증인 둘 · 형편 · 진행)이 480 × 500 판을 넘침 | `closing-ch2-cameo`가 그 꼴을 찍고 `storyfit`이 판정. 넘치면 멈추고 메인에게 — 갈래: 증인 줄을 하나로(`CAMEO_LIMIT` 1) / 증인 줄을 60 → 48자로. 앞 장 칸 꼴은 1막에 없다(완료 기준 4 — 논리는 T524 ⑤, 찍기는 BACKLOG 줄로 넘김 — C2). 글 길이로 판정을 느슨하게 하지 않는다(`run_ui_shots.ps1` `$knownFit`은 비운 채) |
| W2 | 기존 장 이야기 UI 장 · 테스트의 단언이 픽스처 플래그에 증인 표시가 있어 달라짐 — 대상은 실제 장을 쓰는 `tests/chapter_tests.gd` 1475행(2장 끝) · 1302행(5장 failed)의 `body ==` 단언(`story_screen_tests.gd` 242 · 264행은 시험용 장이라 `cameos`가 비어 깨지지 않는다) | 구현자는 고치지 말고 보고 — 메인이 그 픽스처의 플래그에서 증인 표시를 뺄지(단언의 뜻이 "끝 글이 선다"면) 단언을 `begins_with`로 할지 고른다. UI 다름은 2649의 받아들이는 목록 |
| W3 | 늘 해냄 손이 20일차에 `tomaso_helped` · `sided_hatter`를 아직 갖지 않음 | 처음 둘이 아니면 다른 줄이 선다 — 받아들이고 보고서에. 장이 끝난 날 줄 0이면 멈춤(V1 b) |
| W4 | 갈래 095(`C:\godot\bravi-095`, 공용에 안 듦)가 같은 노트(토마소 · 넬라 · 굴리엘모 · 베아트리체 · 아고스티노 · 비토리오 등)를 고침 — 합칠 때 겹침 | C1b ⑥은 "나오는 판" 줄 끝에 경로 하나만 더한다(겹침을 줄 하나로). 095를 합치는 쪽이 그 줄을 맞춘다 |
| W5 | 증인 줄의 인물 사실이 노트 · 판과 어긋남(예: E3 로렌초가 문하생, E5 이네스) | 글은 2647 초안 그대로 · design 검토가 본다. 고칠 때는 글만(표시 · 차례는 그대로) |
| W6 | 2장 · 5장 증인 줄로 판 수가 오른 사람이 노트의 "판 N" · 자리 표와 다름 | 자리 표의 수 칸은 고치지 않는다(다음 `INFO T424`가 셈 — 093 이래 관례) |

## 메인이 대신 고름

- 지시문에서 받은 것: 가름(2642), 새 그림 · 새 인물 · 새 상대 0, `scripts/`는 증인 칸만(2642), 40%를 바꾸지 않는 길을 먼저(2650 — 088 · 088c는 지킴, 088b만 사용자 줄).
- 이 계획에서 고른 것(모두 데이터 · 글 · 작은 칸이라 되돌리기 쉽다): `StoryCameo`에 `ends` 칸을 더함(2643), 증인 줄을 장 끝 글과 같은 라벨에 줄바꿈으로 붙여 `closing.gd` 0줄(2644), 앞 장 칸에서도 따라감(2644), 앞 장의 `story.end` 표시를 `flag`로 받음(2645 ②), T424 셈에 증인 줄(2646 — 2168 ③을 잇는다), 2장 · 5장의 줄과 차례(2647 — v2: H1 → H3 · H4 편 가름 → H2 …, H3는 끝마다 글), 증인 줄을 판 셈으로 내세우는 조건(2647 — 걷기에 선 줄만), `walkcameo`(2648), 골든을 다시 쓰지 않음(2649), 답이 없을 때 088b는 (가)(2650).

## 사용자가 결정할 것

- **088b 앞 — 늘 해냄 `walkratio,1-end`의 위 한도**(2650): 한도가 지키는 것은 "날 목록의 손님이 결투의 바탕으로 남는다"(081 2323). (가) 40% 그대로 — 아델레 · 세라피나의 결투 판을 1막 끝(5장) 뒤로 보내고(지금 빌드에서는 늘 해냄 손의 마지막 날 60일차 뒤, 2막이 들어오면 1 · 2막 사이의 막간), 1~60일차는 소식 · 장 끝 글로 채운다. 플레이어는 두 사람을 1~60일차에 소식 · 글로만 만나고 판은 61일차부터(반반 손은 5장이 끝난 76~78일차 뒤) / (나) **42%로(추천)** — 088b가 1~60일차에 판 셋까지(아델레 1장 뒤 · 4장 뒤, 세라피나 4장 뒤 하나 — 72/180 → 75/180 = 42%), 2015의 "장 사이에 돌아온다"를 지킨다. 플레이어는 아델레를 6~19 · 46~59일차, 세라피나를 46~59일차에 판으로 만난다(반반 손은 장 첫날만큼 늦게). 180판 가운데 105판 이상은 날 목록의 손님 그대로다. 답에 따라 088b의 판 자리(이야기의 `chapter` · `requires_flags`)와 BACKLOG 085-2의 닫는 꼴이 달라진다. 088은 이 답과 상관없이 끝까지 간다. 답 전에 088b가 시작되면 (가)로 간다. V0의 수가 72/180보다 낮아 여유가 셋 이상이면 이 줄은 빠진다.
