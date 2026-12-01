# 계획 077 보고서 — 메인 보강 ㄱ(바스티아노 신념형 · 니노 필경사 · 주인공의 과거 · 도시 소식 칸)

계획 `docs/plans/077-main-story-reinforce-a.md` v1. 결정 2112~2123. 검토 1회차에 두 검토자 모두 APPROVE(차단 0, 비차단 제안 둘은 받아들였다). 커밋은 계획 `288ef41` → C1 `222e011` → C2 `1ecc8d5` → C3 `10169ac` → C4(문서)이고, 가지 `story-077`을 공용 `stage6-content`에 빨리 감기로 넣었다.

## 1. 한 일

- **바스티아노 신념형(2112)**: 그를 주어로 "조례의 이름으로 스스로 청했다"를 쓴다. "조례 쪽이 그를 세웠다 · 앞세운다"로 읽히던 글을 모두 고쳤다(데이터에 0).
  - 고친 칸: `data/story/chapter_04.tres`(갈래 `page` · `base`의 문단, 끝 글 셋의 마지막 문장), `data/commissions/story/edict_anselmo.tres`(사연 — "젊어서 조례 덕에 칼 든 손을 지킨 사람이라, 조례를 칼의 끈이라 믿소"), `data/story/chapter_05.tres`(`retry_paragraphs[0]` · `retry_text` · `open_text`).
- **니노 필경사(2113)**: 2장 `open_text`는 쪽지의 떨리는 글씨로만 비친다. 이름은 도시 소식이 처음 말한다. `guild_matteo` 사연 끝에 "아버지 곁에서 장부를 적는 필경사 니노가 이 가게를 일러 줬어요", 5장 `letgo`는 "필경을 하다 말고 내게 왔소"로 고쳤다.
- **주인공의 과거(2114)**: 5장 도전장 끝에 "그날처럼 먼저 들어오시오. 당신 칼은 늘 그랬소."를 넣었다. 첫머리의 "먼저 들어간 칼"을 받는 문장이다.
- **3장 글은 그대로 뒀다(2115)**: 장부의 "꾸몄다"와 그의 "조례대로 세웠다"를 맞서는 두 말로 두고, 4장 `page` 갈래가 둘을 잇는다.
- **디자인 검토 제안**: `scar_nino`의 "이 도시 칼잡이들의 손을 빌려 써요"를 "수를 섞어 써요"로 고쳤다. 부리는 사람으로 읽히지 않게 하려는 것이다.
- **도시 소식 칸(2116~2120)**:
  - 새 파일: `scripts/story/story_news.gd`(`StoryNews`), `data/story/news/` 여섯 개(`sign_scrawl` · `nino_scribe` · `cross_notice` · `bastiano_tavern` · `nino_ledger` · `guild_vote`).
  - 고친 파일: `scripts/economy/day_schedule.gd`(`news`), `data/day_schedule.tres`, `scripts/story/story_text.gd`(`news_for` · `news_problems` · `closing_card`의 마지막 인자 `news`), `scripts/economy/closing.gd`(카드의 `StoryNews` 줄 — 형편 줄 아래, 사건 글 위).
- **테스트 · 도구**:
  - `tests/story_screen_tests.gd`: T411(실제 소식 데이터, 고아 0, 규칙 값 사본이 같음), T412(시험용 장에서 표시 규칙 ①~⑩).
  - `tests/story_walk.gd` · `story_walk_main.gd` · `run_story_walk.ps1`: 걷기 줄 `walknews`. 기술 검토 제안대로 게임과 같은 `closing_card` 길로 읽는다.
  - `tests/ui_shots.gd`: 장 이야기 장을 실제 일정 · 새 날로 옮겼다(BACKLOG 075c-3 닫음). 새 장 `closing-story-news`를 더했다.
  - `tests/run_ui_shots.ps1`: 장 수를 148로 올렸다.
- **문서**: `docs/DECISIONS.md`(2112~2123과 실행 줄), `docs/rules/commissions.md`(5장 도전장 줄 · 소식 칸), 로드맵 074의 077 줄(끝), `docs/BACKLOG.md`(075c-3 닫음), `docs/PROGRESS.md`, `docs/HANDOFF_BOARDS.md`(판 S-L), `CLAUDE.md` 9장, `docs/HANDOFF.md`.

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

확인은 모두 verifier가 했다. 메인은 테스트와 게임을 돌리지 않았다.

- **V0(바탕, 077 전)**: UI 147 OK.
- **V1(C1 뒤)**: tests 310 ALL PASS(조각 84 · 65 · 82 · 79). `OLD14` 42일 storygold SAME, nostory SAME, storygold100 SAME.
  - 골든에는 글이 없어서, 장 글을 고쳐도 다시 쓰지 않고 비교로 갈음했다(2122).
- **V2(C2 뒤)**: tests 312 ALL PASS(조각 D 79 → 81). T411 INFO는 "소식 6줄 · 장마다 1/2/1/2/0"이다. 골든 셋은 SAME, 스모크는 OK다.
  - `walknews`(손마다 날:id)

    | 손 | 소식이 선 날 |
    |---|---|
    | 늘 해냄 | 8 sign_scrawl · 21 nino_scribe · 23 cross_notice · 36 bastiano_tavern · 47 nino_ledger · 49 guild_vote — 계획한 여섯 날과 같다 |
    | 반반 | 10 · 27 · 29 · 45 · 61(nino_ledger 없음) |
    | 반반(b) | 10 · 27 · 29 · 46 · 62 |
    | 늘 못 해냄 · 못 해냄+다침 | 19 · 35 · 37 · 53 · 69 |
    | 열쇠 거절 | 8 · 21 · 23 · 52(bastiano_tavern · nino_ledger 없음 — 계획 위험 R2의 손) |

  - `?` id는 0이다.
- **V3(C3 뒤)**: 처음 돌렸을 때는 FAIL이었다. 찍기 도구가 장 수를 147로 기대해서 새 장 하나를 몰랐기 때문이다. 도구를 148로 고친 뒤 UI 148 OK(오류 0 · storyfit 42).
  - S0과 견줌: SAME 107 · DIFF 40 · NEW 1(`closing-story-news`) · GONE 0.
  - DIFF 40장은 2~5장의 장 이야기 장, 1장의 끝 셋(kept · failed · declined — 다음 장까지의 수가 바뀜), 제목 2~5다. 1장의 일곱 장은 첫날 5가 그대로라 SAME이다(계획이 어림한 47 − 7).
  - 다시 찍은 장은 모두 SAME 148이다.
- **눈 판정**(새 sonnet 하위 에이전트, 메인은 장을 열지 않음): `closing-story-news` · `counter-ch5-letgo` · `counter-ch4-base` · `counter-ch4-side` · `closing-ch5-open` 다섯 모두 OK다.
- `walkratio` · `walkgap` · `walkqueue`: 연계 판을 더하지 않았으므로 076c와 같다(따로 다시 재지 않았다).
- **확인 못 한 것**: 새 글을 게임 창에서 읽는 느낌(판 S-L — 사용자 몫), 소식 줄의 색 · 자리의 손맛.

## 3. 설계 문서와 다르게 구현한 부분과 이유

- `news_for`는 `after_chapter`가 일정에 없는 줄도 건너뛴다. 구현자가 `chapters` 인자를 쓰려고 더한 것으로, 결과는 같다.
- 열쇠가 다시 오는 날의 셈은 규칙 자원 값의 사본(`NEWS_DEFAULT_DECLINE_WAIT` 7)을 쓴다. `news_problems`가 규칙 인자를 받지 않기 때문이다. 두 값이 같은지는 T411이 본다.
- T411의 INFO는 장 다섯 칸(계획은 넷)으로 찍힌다. 마지막 장 칸 0이 하나 더 있을 뿐이다.
- 찍기 도구 `run_ui_shots.ps1`의 장 수와 명단은 계획에 없던 고침이다. 계획 W3의 꼴(도구만 고침)을 따랐다.
- `scar_nino` 한 줄 고침은 디자인 검토 제안이다(계획 밖, 글 칸만).

## 4. 사용자가 결정해야 할 것

- 막는 것은 없다.
- 판 S-L(새 글 읽기)은 원하실 때 보시면 된다. 077을 막지 않는다.
- 판 S-K-3(076c의 첫 재미 판)은 여전히 답을 기다린다.

## 5. 다음 작업 제안

- 다음은 078(새 상대 N1 로산나 — 검술 · 단 · 버릇 · 색 · 연습 · 되풀이 판 하나 · 색 도형)이다. 계획 번호가 바뀌므로 `/clear` 뒤 "계획 계속 진행해줘"로 잇는다.
- 연계 계획(079~)은 제 도시 소식 줄 하나~둘을 `requires_flags`의 `knot.<연계>`로 걸러 더한다(2119 · 옴니버스 2111).
