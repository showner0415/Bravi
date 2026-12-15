# 계획 115 — 2막 4장 「옛 판의 절차」(9장 `rite` — 열쇠 안셀모 · 대련 × 바스티아노 · 곁 람베르토(의뢰인) · 차례 × 자노비 · 8장 뒤 소식 셋)

- 계획 번호: 115 · 버전 **v1.1** · 2026-12-15
- 고침 v1.1(메인 — 검토 1회차 tech REVISE T1): 소식 ② ③의 `story.end.edict.kept`가 T411(`news_problems` ⑥)에 걸리는 것을 3016의 "T411의 고침" 줄과 C1b의 `story_screen_tests.gd` 칸에 못 박음. 권고 반영: 3018의 `flags_list.erase` 구절을 뺌 · C1b에 `tenth_opponent_tests.gd` 138행 · C3 보고서 4번에 `SHOP_SAVE_HANDS` 164 · 165 한 줄 · 판 S-L-6 덧물음 하나(design 권고 — 9장 곁 대 8장 열쇠).
- 개발 단계: 6단계 뒤의 메인 스토리 묶음(진행 중 ①, 2막 뼈대)이고 9장의 새 단계가 아니다. 로드맵 097 차례표 310행(115 줄). 이름은 099 결정 2780을 따른다(로드맵의 "루도비코" = **자노비**(opponent_15), "체사레" = **람베르토**(opponent_17)). 그림 0장. 메인이 대신 고르는 묶음이라 고름은 결정 번호로 적는다.
- 작업 나무: `C:\godot\bravi-096e2`, 가지 `story-115`(`story-114` ca07b15에서 냄). 이 계획의 모든 경로는 그 나무 아래다(`C:\godot\bravi`의 파일은 읽지도 고치지도 않는다).
- 번호: 결정 **3011~3019**, 테스트 **T470**(9장 데이터 — `tests/chapter_tests.gd`). 작업 0 ②가 다시 Grep하고 겹치면 다음 빈 번호를 쓴다.
- `scripts/`는 **0줄**이다(작업 0 ③이 고칠 곳을 `scripts/`에서 찾으면 멈추고 메인이 고른다).
- 믿는 바탕: 114 끝의 `check.ps1 -Full -Long` OK(k1-a43f88f — tests 479 · UI 190 · 이벤트 골든 72 · storylong OK). 바탕 재기는 따로 하지 않는다.

## 알림(사용자 결정 아님 — 막지 않음, 보고서 4번에)

- **① 113a 종류(관중 앞에서 · 밀착에서 끝내기 · 버릇을 부름 금지 · 덤 주문)를 9장에 얹지 않는다**(3014): 113의 "권함"을 받지 않은 까닭과 되돌리는 길은 3014. 곁이 이미 새 종류(차례)다.
- **② 람베르토가 의뢰인으로 처음 서지만 그림은 색 도형**(3015): 의뢰인 그림은 곁 109b(가지 `art-109b`, 이 가지에 아직 안 듦)에 있다. 합칠 때 `client_portrait` 한 칸과 `NO_PORTRAIT` 한 줄만 바뀐다.

## 근거

- **로드맵 097**: 310행(115 — `chapter_09` · 열쇠 안셀모 × 바스티아노 대련 · 곁 체사레(람베르토) 의뢰 · 갈래 `after_end` 5장 · 매듭 2(2773 — `requires_knots` 2막 연계 둘) · 113이 "열쇠 · 곁 2판에 113a 종류 하나를 권함", 머리 날 164 · 166은 111 R2 그대로 · 완료 기준 105와 같음 · 검토 둘 · 알림(골든)), 81행(9장 줄 — 자노비가 옛 절차대로 끝을 보는 판을 청하고, 절차를 아는 바스티아노가 1막의 끝에 따라 다른 쪽에 선다 · 무대 광장 · 갈래 `kept` 고친 조례의 증인 / 그 밖 자노비 곁의 절차 아는 사람), 85행(열쇠 조건의 차례 — 9장은 대련), 96행(9장 문 20 · 12 · 164 · 22 · 202), 102행 · 2773(2막 장은 `requires_knots`에 연계 id, `min_knots` = 그 수), 111~117행(울타리 — "위"는 이름 없이, 판관은 말 · 기록으로만, 람베르토 · 자노비는 누구에게 부림받지 않음), 279행(9장 [㉠ ㉡] — id `letter` · `inn`), 289행(매듭이 찬 손이 `gates`로 여는 쪽은 115의 걷기가 본다), 315행(07 굴리엘모의 궤적 판은 115 — 120이 그 뒤에 늦은 단).
- **`tests/story_walk.gd` 805행 `ACT2_GATES`** `"ch9": [20, 12, 164, 22, 202]`, 810행 `ACT2_LEAK_KNOTS` `"ch9": ["t2a", "t2b"]`(시험용). `long_frame_tests.gd` 472~521행(T452)은 실제 2막 장 k가 4가 되면 ③을 건너뛰고 ②는 남은 시험용 장(10 · 11장)만 본다 — 이 계획으로 고칠 곳이 아니다.
- **110**(본보기 — 8장): 장 · 이야기 · 의뢰 · 소식 · 일정 · 표 · T465 · 골든(`-SkipFrame`) · 봇 단계 · UI 장 셋 · 문서의 꼴. 보고서 W: 8장 첫날 always · declinekey 136 · half 139 · halfb 142 · fail · failhurt 172(늦어도 — 113 2959 "설계대로"), 곁 + 2, `CROSSOVER` 0줄. BACKLOG 110-3(8장이 마지막 장인 동안 8장 끝 뒤 카드에 다음 장 줄 · 소식 없음 — 115가 닫음).
- **106 · 111 · 113**: ㉡ `inn` 121 · ㉠ `letter` 124일차에 손 여섯 모두 맺음. 111 R2 — 머리 날 159(세라피나) · 163(아고스티노) · 168(코르넬리아)을 피하고 164 · 166을 9장에 비워 둠. BACKLOG 111-3(㉢ ㉣ 결과 소식은 115 · 118) — 두 매듭이 168 · 171일차라 9장(164) 뒤이고, 9장이 마지막 장인 동안 9장 뒤 소식은 `news_problems` ③에 걸리므로 118로 넘긴다(3016). 113 2954 ② — 113a 종류를 2막에 둘 이상: 113c `draper_tent` · 113d `pippo_smoke`(둘 다 밀착에서 끝내기)로 이미 둘.
- **113d · 114 넘김**: T404 같은 열쇠 둘이 셋(셋째는 못 섬), 07 × 밀착 상한 2, `PAIRED` 15줄을 C1 표에, 빈첸차의 첫 얼굴 · 155~158일차는 116(3010 — 115는 건드리지 않음).
- **인물 노트**(`docs/story/characters.md`): `## anselmo` 372(S2 — 칙령 앞에서 고친 조례를 대련 판 하나로 맡기거나 / 조례째 칼을 빼앗길 처지에서 다시 찾는다 〔노트만 → 115〕), `## bastiano` 343(S2 — 처음 위의 법과 맞선다, 고친 손은 증인 / 남은 손은 자노비 곁의 절차 아는 사람 〔노트만 → 115〕), `## lamberto` 614(S1 — 자노비가 처음 찾아왔을 때 한 번 문을 닫음 〔노트만 → 115〕) · 615(S2 — 9장 곁 의뢰인 · 옛 절차 판에 바스티아노와 함께) · 618(놀라움 — 제 절차를 맡기되 마지막 줄만 빼고 청함, 복선 "그다음은 늙은이가 잊었소" — `league_leandro.tres` 둘째 문단), `## zanobi` 585(9장 옛 절차 판에 람베르토 · 바스티아노가 곁에), `## guglielmo` 125(S2 — 9장 증인 줄로 〔노트만 → 115〕), `## irene` 645(115가 한 줄).
- **데이터에서 읽은 것**: `data/story/chapter_06.tres`(5장 끝으로 갈리는 갈래 — `after_chapter = &"edict"` · `after_end = "kept"`), `chapter_08.tres`(2막 장 꼴 · 증인 줄 `ends`), `data/commissions/story/purse_tomaso.tres`(대련 서브 자원 `topples_needed 3` · `partial_scores (0, 25, 50)` · `wound_score 0` · `hold_hint`), `league_leandro.tres`(곁 꼴 · 흥정 대답), `variants/hatter_stairs.tres`(차례 다리 스침 → 칼 든 팔 유효타 — 칸과 말 규칙), `variants/anselmo_bastiano_kept.tres` · `story/edict_anselmo.tres`(안셀모 하오체 · 바스티아노 귀띔 "공격이 막히면 크게 휘두르오"), `variants/dojo_zanobi.tres`(대련 × 자노비 149일차 · 귀띔 "두 번 물러서 헛치게 하면 곧장 다시 든다"), `data/story/news/yard_gate.tres` · `bastiano_after_kept.tres`(소식 칸 — `requires_flags` · `excluded_flags` 있음). `opponent_10`을 가리키는 의뢰는 `scar_nino` · `edict_anselmo` · `anselmo_bastiano_*` 셋 — 대련 0. 대련 의뢰는 19파일이고 바스티아노 상대는 없다. `opponent_15`의 차례 판 0. 그림 `assets/art/clients/anselmo.png` 있음 · `lamberto.png` 없음. 이름 `rite*` · `yard_writ` · `bastiano_copy` · `bastiano_yard`는 `data/`에 0.
- **코드 · 테스트에서 읽은 것**: `StoryText.cameo_problems`(`story_text.gd` 437~482 — 증인 줄 표시는 데이터의 `sets_flags` · `success_flags`이거나 앞 장의 끝 표시여야 한다. `knot.wedding`은 `chains/wedding_3.tres`의 `sets_flags`, `lamberto_met`은 `league_leandro.tres`의 `sets_flags`라 통과), `DayState.offered_extra`(덤 주문은 짝 자리만 빼고 모든 손님에게 — 3014의 되돌리기 길), `tests/extra_order_tests.gd` 26 · 851~857(T561 — 진짜 덤 판은 `REAL_EXTRA` 표 · 감점 25 · 종 50초만).
- **규칙**: `docs/rules/commissions.md` 10행(첫 문단 귀띔 · 이야기 열쇠는 한 문단 끝에 귀띔, 갈래까지 280자), 32행(`SPAR`), 35행(`SEQUENCE` — 말 규칙 T514 ③: 둘째 문단에 "먼저 … 그다음 …", 뒤 단계 부위에 "칼끝도" · "스치지도" · "스쳐도", "다른 데는 건드리지 마라" 꼴 금지), 51~63행(게이지 판의 덧조건 짝 표), 69행(덤 주문). 확인 길은 `docs/rules/workflow.md` "확인의 고르기". 봇 띠는 결정 662(대련 — `spar` 평균 35~60초 · 100점 54/60 이상 · 시간 초과 6 이하, `sparwrong` 100점 30 이상 · 시간 초과 12 이하).

## 목표와 범위

이번 작업으로 확인할 결과:

1. **실제 일정에 2막 4장이 선다**: `data/story/chapter_09.tres`(id `rite` · 「옛 판의 절차」 · `act = 2` · 문 20 / 12 / 164 / 22 / 202 · `requires_knots ["letter", "inn"]` · `min_knots 2` · 다시 청함 없음). 화면의 이름 "2막 4장". 8장 끝 뒤 폐점 카드에 다음 장 진행 줄이 선다(BACKLOG 110-3 닫음).
2. **손 여섯이 띠 안에서 9장을 연다**: always · declinekey · half · halfb는 202 앞(`walkvia` 문 — 2773, 로드맵 289행의 "매듭이 찬 손이 `gates`로 연다"), fail · failhurt는 202(늦어도 — 2959와 같은 꼴). 6 · 7 · 8장 줄 · 막 1 줄 · `walkknot`은 115 앞과 같다.
3. **9장 사연이 1막의 끝으로 갈린다**: 열쇠 사연의 둘째 문단이 갈래 둘(`amended` — 5장 해냄 / `base` — 그 밖). 바스티아노가 고친 손에서는 고친 조례의 증인, 남은 손에서는 자노비 곁의 절차 아는 사람이다. 8장 뒤 소식 셋 가운데 둘이 같은 갈림을 먼저 비친다.
4. **람베르토의 놀라움이 선다**: 곁 `rite_lamberto`(9장 첫날 + 2 — 늘 해냄 166일차 기대)에서 람베르토가 의뢰인으로, 제 절차를 맡기되 마지막 줄을 "잊은 게 아니라 내 손으로 지웠소". 8장 곁의 복선 "그다음은 늙은이가 잊었소"를 받는다. 노트 S1(처음 한 번 문을 닫음)도 같은 사연에 선다.
5. **열쇠 대련 × 바스티아노(끝 단)의 봇 띠가 선다**(3017). 곁 차례 × 자노비 5단은 대본 채점 줄로 확인한다(봇은 차례를 모른다 — 3017).
6. **증인 줄 둘**: 굴리엘모(S2 — 07의 궤적, 120의 늦은 단 앞자리)와 람베르토(바스티아노와 함께 옛 절차 판에).
7. **골든은 8장 뒤 첫 소식 날부터만 다르다**: `story_walk_500`은 `golden_day_diff -MinDay 144 -SkipFrame` OK(144 = 늘 해냄 8장 첫날 136 + 소식 ①의 8일, 실제 첫 다름은 9장이 열리는 폐점 163일차 안팎), `story_walk_100` · `tale_walk_100` · `tale_walk_100_nostory` · OLD14 골든 SAME.
8. **장 밖은 그대로**: `scripts/` 0줄, 상대 파일 · 날 파일 0줄, 다른 의뢰 0줄. 이벤트 골든 72줄은 상대 파일이 그대로라 돌리지 않는다.

**범위 밖**: 9장 뒤 소식 · ㉢ ㉣ 결과 소식(9장이 마지막 장 — 118, BACKLOG 111-3), 람베르토의 의뢰인 그림(109b 합침), 바스티아노 · 굴리엘모의 2막 늦은 단(120), 빈첸차의 첫 얼굴 · 155~158일차(116), 판 S-L-6의 저장 날(123).

## 설계 결정

### 3011. 9장 열쇠 = 길드장 안셀모 · 대련 × 10 바스티아노 · 광장(**메인이 대신 고름** — 로드맵 81 · 85행 그대로)

- 조합 (대련, −, 10)은 비어 있다(T404 — 작업 0 ②가 다시 셈). 2막 열쇠의 꼴이 몸통 유효타만(6장) → 받아 주기(7장) → 칼 든 팔 유효타만(8장) → **대련**(9장)으로 겹치지 않는다. 149일차 `dojo_zanobi`(대련 × 자노비)와 상대가 다르다.
- 판의 뜻: 칙령이 조례째 칼을 거두려는 참에 자노비가 옛 절차대로 끝을 보는 도전장을 낸다. 안셀모는 판관 앞에서 "절차가 끝을 보지 않고도 선다"를 대련 한 판으로 보이려 하고, 절차를 아는 바스티아노가 그 상대로 선다(노트 안셀모 S2 · 바스티아노 S2 — 처음 위의 법과 맞섬). 대련은 바스티아노가 세 번 주저앉고 제 발로 걸어 나가는 판이라 그의 속의 필요(조례 말고도 칼을 묶는 끈)에 닿는다.
- 바스티아노의 단: 1막 단(17 · 23일차)이 다 오른 끝 단(작업 0 ⑤가 `tiers.size() + 1`로 확인 — 계획을 쓸 때 어림 3). 2막 단은 120(9장 바로 뒤 — 로드맵 183행).
- `data/commissions/story/rite_anselmo.tres`: 「길드장 안셀모」(`edict_anselmo`와 같은 이름 글) · `SparCondition`(`topples_needed = 3` · `partial_scores = PackedInt32Array(0, 25, 50)` · `wound_score = 0` · `hold_hint = "치지 마시오"` — `purse_tomaso`의 칸) × `opponent_10` · `piazza`, 자세 칸 **3 · 2**(3017의 사다리가 고칠 수 있음), 보수 55 · 팁 25, 평판 `{"accept": 1, "success": 3, "fail": -1, "win": 1}`, `haggle_min_stars = 0`(흥정 대답 없음), 그림 `anselmo.png`, 결투 곡 `mus_duel_grave`(열쇠의 꼴 — T6173 `grave` 목록에 한 줄), 플래그 넷 빔 · 짝 없음 · 덤 없음. 이야기 `data/tales/rite_anselmo.tres` — `decline_returns` 2 · `decline_wait_days` 2 · `chapter_wait_days` 0 · `until_day` 0.
- 사연은 열쇠 한 문단(바스티아노 귀띔 "막히면"은 끝 문장) + 갈래 문단 — "글의 초안". 한 문단 안에 대련의 칸이 다 든다(스치기만 · 세 번 무너뜨림 · 무너진 상대를 치면 깨짐 — 5297).
- 되돌리기: 쉽다 — 의뢰 한 파일의 칸.

### 3012. 9장 데이터(**메인이 대신 고름**)

- `data/story/chapter_09.tres`(`chapter_08.tres`의 꼴): `id = &"rite"`, `title = "옛 판의 절차"`, `key_tale = &"rite_anselmo"`, `side_tales = [&"rite_lamberto"]`, 문 칸 20 · 12 · 164 · 22 · 202(`ACT2_GATES` ch9 그대로), `min_knots = 2` · `requires_knots = [&"letter", &"inn"]`(2773 — ㉡ 121 · ㉠ 124일차와 164 사이 40일 틈), `requires_flags` 빔, `retry_limit = 0`, `act = 2`.
- 갈래 둘(6장의 `amended` → `base` 꼴, 첫 맞음): `amended`(`after_chapter = &"edict"` · `after_end = "kept"` · `requires_flags` 빔) → `base`(입력 없음). 로드맵 81행 "after_end 5장" 그대로.
- 증인 줄 둘(2779 · 2806 — 끝마다 둘 이하, 둘 다 `ends = ["kept", "failed"]`): ① 굴리엘모(표시 `knot.wedding` — 그의 ⑩ 끝 판 `wedding_3`의 `sets_flags`, 노트 S2 "광장 판의 증인") ② 람베르토(표시 `lamberto_met` — 8장 곁을 맡은 손, 노트 S2 "옛 절차 판에 바스티아노와 함께"). 둘 다 `cameo_problems` ②를 지난다(근거 — 데이터의 `sets_flags`). 람베르토의 증인 줄은 그가 판을 지켜보는 말뿐이고 "마지막 줄"을 말하지 않는다(놀라움은 곁 사연에).
- 일정: `data/day_schedule.tres`의 `chapters` 끝에 9장, `tales`에 두 이야기를 `league_leandro` 바로 뒤에, `news`에 소식 셋(3016)을 `yard_gate` 뒤에, `load_steps` +6(330 → 336 — 작업 0 ⑤가 실제 수를 셈). 1행은 `load_steps=NNN format=3`처럼 띄어 쓴다(110 R8).
- 되돌리기: 쉽다(새 파일 여덟 · 일정 여섯 줄).

### 3013. 곁 = 람베르토(의뢰인) · 차례(다리 스침 → 칼 든 팔 유효타) × 15 자노비 · 안뜰("옛 결투장 터")(**메인이 대신 고름** — 노트 람베르토 615 · 618 · 자노비 585)

- **판의 뜻**: 자노비가 람베르토에게 배운 절차대로 이 가게에 끝을 보는 도전장을 내고, 마지막 입회인 람베르토가 그 판을 가게에 맡긴다. 절차의 합은 "먼저 다리에 칼끝 한 번, 그다음 크게 흔들린 뒤 칼 든 팔에 한 줄이 결판"이고, 끝을 보는 마지막 줄은 "잊은 게 아니오. 내 손으로 지웠소"(놀라움 — 8장 곁 복선을 받는다). 절차의 두 합이 이 가게가 자노비에게 낸 줄(다리 — 6장 곁 · ㉠ 끝, 칼 든 팔 — 8장 열쇠)과 같은 자리다 — 받은 줄을 절차로 한 판에 다시 읽는다. 11장 무장 해제(121)의 앞자리.
- **조건이 차례인 까닭**: "절차"가 곧 차례다. 버린 것 — 첫 피(8장 곁과 같은 꼴), 받아 주기(7장 열쇠와 같은 꼴), 대련(열쇠와 같은 꼴 · `dojo_zanobi`와 같은 조합), 유효타만(8장 열쇠와 같은 꼴). 차례 단계는 `hatter_stairs`(13 마르치아)와 같다(상대가 달라 T404 조합이 다름). 조합 (차례 · 첫 단계 다리, 15)는 비어 있다.
- `data/commissions/story/rite_lamberto.tres`: 「옛 결투장 터의 람베르토」 · `SequenceCondition`(단계 둘 — 다리 `need_hit = false` → 칼 든 팔 `need_hit = true`, 감점 칸은 클래스 기본값 — `hatter_stairs.tres`의 서브 자원 꼴) × `opponent_15` · `court`, 자세 칸 7 · 3(`league_serafina`와 같은 줄 — 자노비 5단의 봇 판 길이를 110에서 쟀다), 보수 50 · 팁 20, 평판 `{"accept": 0, "success": 2, "fail": -1, "win": 1}`, `haggle_min_stars = 2` · 흥정 대답 둘, **그림 없음**(3015), 결투 곡 없음, 플래그 넷 빔 · 짝 없음 · 덤 없음. 이야기 `data/tales/rite_lamberto.tres` — `chapter_wait_days` 2 · `decline_returns` 0.
- 사연 두 문단: 첫 문단 — 이름 · 처음 한 번 문을 닫음(S1) · 도전장 · 입회인 · 자노비 귀띔 "다시 든"(끝 문장). 둘째 문단 — 차례 말 규칙(T514 ③) · 다른 곳 유효타의 흠 · 놀라움. 다른 곳 유효타 감점은 "다른 데를 깊이 베면 그것도 흠이오"로 말한다(5297 — "건드리지" 꼴이 아님).
- 단: 늘 해냄 166일차 자노비 **5단**(138일차부터 끝 단). 모든 손이 5단.
- 되돌리기: 쉽다(의뢰 · 이야기 한 벌, 장 한 줄).

### 3014. 113a 종류를 9장에 얹지 않는다(**메인이 대신 고름** — 113 2954 ②의 "권함"을 받지 않음)

- 까닭 ① 2954 ②의 수(113a 종류를 2막 안에 둘 이상)는 113c `draper_tent` · 113d `pippo_smoke`로 이미 찼다. ② 덤 주문 · 시간 창의 값은 규칙 갈래가 판의 첫날 띠로 다시 정하는 중이다(CLAUDE.md 4장 "난이도의 길" — 이 가지에 아직 안 든 R11). 164일차 판에 지금 값(T561 — 감점 25 · 종 50초만)으로 진짜 덤을 세우면 합칠 때 값과 표가 함께 부딪힌다. ③ 이야기 열쇠는 한 문단 + 갈래 문단이라(266자 안팎) 덧조건의 말 규칙(둘째 문단 — T523 ③ · T553 ⑤)과 덤 말풍선(T558 ②)에 자리가 없다. ④ 곁은 이미 새 종류(차례)다 — 9장 두 판 가운데 하나가 새 종류(2954 ② "2할 안팎"의 장 몫).
- 버린 길: 곁에 밀착에서 끝내기(차례 + 밀착 ○) — 짝 표의 시험 ③이 "스스로 붙는 상대에게는 손을 거의 안 가른다"(5236)였고 자노비의 밀착 손을 잰 봇이 없다. 열쇠에 덤 맞음 금지 — ②와 ③.
- 넘김: 113a 종류 몫은 116(㉤ ㉥ — 연계 판은 한 문단 제약이 없다)이 규칙 갈래 R11을 받은 뒤 고른다(넘기는 것).
- 되돌리기: 쉽다 — 곁에 밀착에서 끝내기를 얹으려면 `rite_lamberto.tres`의 `modifiers` 한 칸 · 둘째 문단에 "코앞" 한 구절(T537 ④) · `R09F_FILES` 한 줄.

### 3015. 람베르토의 의뢰인 그림 — 109b를 합칠 때까지 색 도형(**메인이 대신 고름**)

- 곁 109b(가지 `art-109b`)가 그린 람베르토의 의뢰인 그림은 이 가지에 없다. 이 계획은 그림 가지를 합치지 않는다(합침은 이웃 그림 가지 다섯과 한 번에 — 113a의 꼴, 메인이 고를 때). `rite_lamberto.tres`는 `client_portrait`를 비우고 `tests/counter_art_tests.gd`의 `NO_PORTRAIT`에 한 줄(083 · 085 · 087의 꼴). BACKLOG 115-1.
- 되돌리기: 쉽다 — 합친 뒤 의뢰 한 칸 · 표 두 줄(`NO_PORTRAIT` 빼고 `PORTRAITS`에).

### 3016. 8장 뒤 소식 셋(BACKLOG 110-3 — **메인이 대신 고름**)

- 9장이 들어 8장은 마지막 장이 아니다(`news_problems` ③ 밖). 창은 8장 첫날 + 1 ~ 9장 문(늘 해냄 136 → 164).
- ① `data/story/news/yard_writ.tres` — 자노비가 옛 절차대로 도전장을 다시 씀 · 입회인 람베르토(9장의 막), `after_chapter = &"league"` · `wait_days` 8 · `needs_end` "" · 표시 빔. 늘 해냄 144 · half 147 · halfb 150 · fail 180.
- ② `data/story/news/bastiano_copy.tres` — 고친 조례 사본을 든 바스티아노가 판관석 앞에 섬(S2 — 처음 위의 법과 맞섬), `wait_days` 18 · `requires_flags ["story.end.edict.kept"]`. ③ `data/story/news/bastiano_yard.tres` — 바스티아노가 옛 결투장 터에 드나들며 자노비에게 조례의 절차를 일러 줌, `wait_days` 18 · `excluded_flags ["story.end.edict.kept"]`. ② ③은 손마다 하나만 선다. 늘 해냄 154 · fail 190(9장 202 앞).
- **T411의 고침(v1.1 — T1)**: `story.end.edict.kept`는 어느 의뢰도 `sets_flags` · `success_flags`로 남기지 않고 `StoryLine.with_marks`가 실행 중에 단다 — `news_problems` ⑥이 "데이터가 남기지 않는다"로 잡는다(소식이 장의 끝 표시를 쓰는 첫 자리). `scripts/` 0줄을 지켜 **테스트 쪽에서만** 받는다: `tests/story_screen_tests.gd`의 `t411_news_data`(698행~)에서 `_data_flags(sched)`의 사본에 실제 장 모두의 끝 표시 `StoryLine.end_flag(<장 id>, "kept" | "failed" | "declined")`를 더해 `news_problems`에 넘긴다(새 도우미 `_news_flags(sched)` — `_data_flags`는 T523이 함께 쓰니 그대로 둔다). 느슨해진 몫은 T411에 새 줄 하나로 죈다: 소식의 `requires_flags` · `excluded_flags`에 든 `story.end.<id>.` 표시는 그 `<id>` 장이 `sched.chapters`에서 소식의 `after_chapter` 장과 같거나 앞이어야 한다(뒤 장의 끝을 묻는 소식은 `"[끝 표시] <소식> — <표시>가 after_chapter보다 뒤 장"`으로 실패). 끝 이름 셋은 `StoryLine`의 상수 · 기존 테스트의 꼴을 Grep해 맞춘다. 데이터 · T470 ⑤의 기대는 v1 그대로.
- ㉢ ㉣ 결과 소식(111-3)은 매듭이 9장 뒤(168 · 171)라 9장 뒤 소식이 되고, 9장이 마지막 장인 동안은 설 수 없다 — 118로.
- 되돌리기: 쉽다(소식 세 파일 · 일정 세 줄).

### 3017. 봇 띠와 사다리(**메인이 대신 고름** — 662 · 2249의 꼴, 띠는 9장의 날에 맞게 늦춤)

- **봇 단계 둘**(`tests/verify.ps1` — 머리 주석 한 줄 · `-Stats` 단계 목록 · 단계 → 스크립트 표 `run_duel_stats.ps1` · `$extra`의 네 곳 + 출력 거름):
  - `rite9` = `-Commission res://data/commissions/story/rite_anselmo.tres -Opening 3 -Nine -Finisher off -Runs 60 -Tier <끝 단>` · 거름 `^(stat|score),`
  - `rite9wrong` = `rite9` + `-Miss 0.1` · 거름 `^(stat|score),`
- **띠**(60판): (가) `rite9` 평균 35~90초 · 100점 45판 이상 · 시간 초과 6판 이하 (나) `rite9wrong` 100점 30판 이상 · 시간 초과 12판 이하. 662보다 평균 위끝 · 100점 문턱을 늦췄다 — 164일차 열쇠라 4일차 대련보다 어렵게(사용자 지시 "날이 갈수록 어렵게").
- **사다리**(최대 두 걸음, 한 걸음마다 둘 다 다시): 길거나 100점이 모자라면 자세 3 · 2 → 3 · 1 → 2 · 1, 평균 35초 아래면 3 · 2 → 3 · 3 한 걸음만. 두 걸음 뒤에도 띠 밖이면 값을 두고 BACKLOG 115-2 · 판 S-L-6 덧물음으로(멈추지 않음).
- **곁은 봇 단계 없음**: 봇은 차례를 모른다(`commissions.md` 35행). 자세 칸 7 · 3 · 자노비 5단의 판 길이는 110 `league8` 5단(평균 73.9초 · 시간 초과 0 · 칼 든 팔 끝내기)을 어림으로 쓰고, 차례 셈은 T490 대본 줄이 지킨다. 손맛은 판 S-L-6 덧물음.
- 봇 단계는 `impact.psd1`에 넣지 않는다(장 열쇠 봇 단계의 관례).

### 3018. UI 장 셋(**메인이 대신 고름** — 2910의 꼴)

- 새 장 셋(`tests/ui_shots.gd` 2899~2955행 8장 열의 꼴 그대로): `counter-ch9-key`(9장 첫날 카운터 — 꼬리표 " · 이야기 2막 4장", 갈래 `base`의 둘째 문단 — 두 갈래 가운데 긴 쪽), `closing-ch9-open`(9장이 열린 폐점 163일차 — 머리 "이야기 — 2막 4장 「옛 판의 절차」"), `closing-ch9-kept`(9장 해낸 끝 — 끝 글 + 증인 줄 둘). 글이 잘리면 `push_error`(storyfit 접두에 `closing-ch9-`). `run_ui_shots.ps1` `$count` 180 → **183**, check의 UI 묶음 190 → 193.
- 앞 장 표시 `_ch9_prior_flags()` = `_ch8_prior_flags()` + 8장 열림(`StoryLine.open_flag(CH8_ID, CH8_FIRST_DAY, "bent")`) · 8장 해냄(`StoryLine.done_flag(CH8_ID, CH8_FIRST_DAY, "kept", CH8_OPEN_DONE + 1)`) · `story.end.league.kept` · `knot.inn` · `inn_kept` · `knot.wedding` · `lamberto_met`(갈래는 아래 `open_flag(CH9_ID, …, "base")`가 굳힌다 — 표시를 지우는 줄은 넣지 않는다). `CH9_FIRST_DAY = 164`, `CH9_OPEN_DONE = CH8_OPEN_DONE + 1 + 12`, 열림 갈래 `"base"`.
- 8장 장(`closing-ch8-kept`)에 다음 장 진행 줄이 서는 DIFF는 C1에서 받는다(작업 0 ④가 이름을 적음).

### 3019. 테스트 하나를 새로, 커밋 셋(**메인이 대신 고름**)

- **T470**(`tests/chapter_tests.gd`, T465의 꼴 — 목록의 T465 줄 뒤, 상수 `RITE_*`): 9장 데이터 — ① 장(id · 제목 · 열쇠 · 곁 하나 · `act` 2 · `retry_limit` 0 · 문 칸 · `min_knots` 2 · `requires_knots == ["letter", "inn"]` · `requires_flags` 빔 · 갈래 둘의 id · 입력(`amended` = `after_chapter` edict · `after_end` kept / `base` 빔)과 차례 · 끝 글 셋에 "판관"이 들고 "이레네"가 하나 이상 · `kept` 끝 글에 "결판" · 증인 줄 둘의 표시(`knot.wedding` · `lamberto_met`)와 `ends` · `text_problems` 빔 · 아라비아 숫자 · 큰따옴표 없음) ② 이야기 칸(열쇠 2 · 2 · 0 · `until_day` 0, 곁 0 · 2) ③ 의뢰(열쇠 대련 3 · `(0, 25, 50)` · 0 · 자세(C2 뒤의 값 — 상수) · 10 · `piazza` · `anselmo.png` · 의뢰인 글이 `edict_anselmo`와 같음 · `duel_music` grave · 플래그 넷 빔 · 짝 · 덤 없음 / 곁 차례 단계 둘(다리 스침 → 칼 든 팔 유효타) · 7 · 3 · 15 · `court` · 그림 없음 · 플래그 넷 빔 · 짝 · 덤 없음) ④ 사연(열쇠 한 문단 · "대련" · "세 번" · "무너진" · 끝 문장에 "막히면" · 열쇠 + 가장 긴 갈래 280자 안 / 곁 두 문단 · 첫 문단에 "문을 닫았소" · 끝 문장에 "다시 든" · 둘째 문단에 "먼저" · "그다음" · "스쳐도" · "내 손으로 지웠소") ⑤ 소식 셋(id · `after_chapter` league · `wait_days` 8 · 18 · 18 · `needs_end` "" · ①의 표시 빔 · ② `requires_flags == ["story.end.edict.kept"]` · ③ `excluded_flags == ["story.end.edict.kept"]` · ①에 "람베르토" · ② ③에 "바스티아노") ⑥ 조합은 T404 꼴(둘까지).
- 나머지는 기존 테스트의 표 · 단언 고침이다(작업 0 ③의 닫힌 목록).
- 커밋 셋: C1(데이터 · 소식 · 표 · T490 · 골든), C2(봇 띠 · 사다리 · T470 · UI 장), C3(문서).

## 글의 초안

구현자가 글자 그대로 넣는다. 길이는 손으로 센 어림이고 한도(`StoryText` — 제목 12 · 형편 40 · 사건 글 120 · 사연 280 · 문단 둘 · 소식 60 · 소식 id 24 · 증인 줄 60)와 T117 · T349 ④ · T514 ③ · T470이 잰다. 넘치면 메인이 줄인다(뜻 · 귀띔 낱말 · 조건의 말 · 놀라움 구절은 남긴다). 안셀모는 하오체("-오 · -소 · -구려"), 람베르토는 느린 하오체에 옛 낱말(입회 · 결판 · 합 · 약조 · 명부). 지킬 것: 큰따옴표 · 아라비아 숫자 · 화면의 말 없음, 피를 그리지 않음, "위"는 이름 없이, 판관은 말 · 기록으로만, 람베르토 · 자노비 · 바스티아노는 누구에게 부림받지 않음, 5장의 갈림을 갈래 · 표시 달린 소식 밖에서 단정하지 않음.

**9장 `chapter_09.tres`**
- 제목: "옛 판의 절차"
- 형편(약 30자): "광장 판관석 맞은편에 옛 결투장의 입회인 의자가 놓였다."
- 열림(약 66자): "문을 닫을 무렵, 길드 사환이 쪽지 둘을 두고 갔다. 길드장의 대련 청과, 옛 결투장 터에서 베껴 온 도전장 한 장이었다."
- 해낸 끝(약 66자): "바스티아노는 세 번 주저앉고 세 번 일어나 제 발로 광장을 걸어 나갔다. 판관 이레네는 절차의 끝 칸에 결판이라고만 적었다."
- 못 해낸 끝(약 62자): "대련은 끝내 서지 않았다. 바스티아노는 칼을 거두고 판관석을 오래 보았다. 판관 이레네는 칙령의 초안을 다시 펼쳤다."
- 거절한 끝(약 64자): "가게는 길드의 대련을 돌려보냈다. 안셀모는 다른 칼을 세우지 않았고, 판관은 그날 절차의 끝 칸을 비워 두었다고 한다."
- 갈래 `amended`(`after_chapter` edict · `after_end` kept, 약 70자): "바스티아노는 고친 조례에 증인으로 이름을 올린 사람이오. 고친 절차로도 판이 끝까지 선다는 걸 제 몸으로 보이겠다 했소."
- 갈래 `base`(약 88자): "조례가 옛 그대로라 바스티아노는 자노비 곁에서 옛 절차를 일러 주고 있소. 그가 세 번 주저앉고도 걸어 나가면 옛 절차에도 끝 없는 결판이 서는 셈이오."
- 증인 줄 `knot.wedding`(약 44자): "제빵사 굴리엘모는 광장 끝에 빵 바구니를 내려놓고 판이 끝날 때까지 떠나지 않았다."
- 증인 줄 `lamberto_met`(약 37자): "람베르토 노인은 입회인 의자에서 판 앞의 절차를 한 줄씩 따라 읊었다."

**열쇠 `rite_anselmo.tres`**(사연 한 문단, 약 181자 — 가장 긴 갈래 `base`를 끼워 약 270자)
- 사연: "길드장 안셀모요. 칙령이 조례째 칼을 거두려는 참에, 자노비가 옛 절차대로 끝을 보는 도전장을 냈소. 판관 앞에서 절차가 끝을 보지 않고도 선다는 걸 보이시오. 절차를 아는 바스티아노와 대련이오. 스치기만으로 세 번 무너뜨리되, 무너진 그를 치면 판이 깨지오. 그 사람은 공격이 세 번 막히면 크게 휘두르오."
- 해냄: "세 번 주저앉고 세 번 일어났소. 판관이 절차의 끝 칸에 결판이라고만 적었소. 약조한 값이오."
- 돌려보냄: "알겠소. 길드는 다른 칼을 세우지 않겠소."
- 못 해냄: "대련이 깨졌거나 그가 끝내 버텼소. 판관이 칙령 초안을 다시 펼쳤다오. 드릴 것이 없구려."
- 부분: "무너지긴 했소만 세 번은 못 됐소. 모자란 만큼 덜어 드리리다."

**곁 `rite_lamberto.tres`**(사연 두 문단, 약 264자)
- 첫 문단(귀띔은 끝 문장): "옛 결투장 터의 람베르토요. 자노비가 처음 찾아왔을 땐 문을 닫았소. 이제 그가 내게 배운 절차대로 이 가게에 끝을 보는 도전장을 냈소. 입회인은 이 늙은이요. 그 젊은이는 두 번 물러서 헛치게 하면 곧장 칼을 다시 든다오."
- 둘째 문단: "절차의 합은 이렇소. 먼저 다리에 칼끝 한 번, 그다음 크게 흔들린 뒤 칼 든 팔에 한 줄이 결판이오. 팔은 다리보다 먼저 스쳐도 합이 어긋나오. 다른 데를 깊이 베면 그것도 흠이오. 마지막 줄은 잊은 게 아니오. 내 손으로 지웠소."
- 해냄: "다리에 한 합, 칼 든 팔에 결판. 입회인으로 그 줄까지만 읽었소. 약조한 값이오."
- 돌려보냄: "알겠소. 도전장은 늙은이가 명부에 끼워 두겠소."
- 못 해냄: "결판이 나지 않았소. 젊은이는 지운 줄을 다시 써 달라 하겠지. 값은 없소."
- 부분: "결판은 났소만 합이 절차대로는 아니었소. 명부에 그대로 적고 덜어 드리겠소."
- 흥정 받음: "옛 결투장엔 값 흥정도 절차에 있었소. 한 닢 더 얹지."
- 흥정 거절: "입회인은 값을 두 번 읽지 않소. 처음 값이오."

**소식**
- `yard_writ`(약 48자): "자노비가 옛 결투장의 절차대로 도전장을 다시 썼다고 한다. 입회인은 람베르토 노인이라나."
- `bastiano_copy`(약 56자): "바스티아노가 고친 조례 사본을 들고 판관석 앞에 섰다고 한다. 칼을 거두는 칙령엔 증인으로 못 서겠다나."
- `bastiano_yard`(약 46자): "바스티아노가 옛 결투장 터에 드나든다고 한다. 자노비에게 조례의 절차를 일러 준다나."

## 작업 목록

구현은 Sonnet 구현자가 한다(묶음 하나에 새로 하나 — 경로 · 계획 버전 · 앞 묶음의 diff 요약을 넘긴다). 메인은 diff를 보고 `tests/check.ps1`을 전경으로 돈다. 골든 쓰기 · 봇 단계처럼 check 밖의 Godot 부름은 verifier(차례 `story115` — 메인이 먼저 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-096e2\tests\wait_turn.ps1 -Name story115 -MaxWaitSec 0`을 백그라운드로 걸어 TURN을 받고 같은 이름을 넘긴다, 끝나면 실패해도 `-Release`, 폴링 · `sleep` 금지, 출력은 스크래치패드의 UTF-8 파일, 스크립트는 `C:\godot\bravi-096e2\tests\…` 절대 경로). 눈 판정은 새 `sonnet` 하위 에이전트가 장 경로를 받아 판정 줄만 돌려준다(메인은 장을 Read하지 않는다).

- **확인 한 줄**: `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-096e2\tests\check.ps1 -Turn story115 -Budget 450`(작업 나무에서, 전경, timeout 600000). `CHECK: PARTIAL`이면 같은 명령을 다시. 기대 요약은 묶음마다 아래에.
- **구현자에게 줄 것**: 불러온 자원은 고치지 않는다. 새 이름은 Grep해 겹치지 않게. `.tres`의 `load_steps`와 ext_resource · sub_resource id를 맞추고 1행 띄어쓰기를 지킨다(`load_steps=NN format=3`). 새 파일은 본뜰 파일(아래)의 칸 차례를 따른다. 편집은 파일 하나 · 몇 줄씩 작게, Edit로 고친 뒤 다시 Read하지 않는다. 작업 나무는 세션 폴더 밖이라 고칠 범위를 먼저 한 번 Read한다. 떨어진 단언은 고치지 말고 보고한다. 글은 "글의 초안"을 글자 그대로. 찍는 줄(`walk,` · `digest,` · `walksum` · `stat,` 등)의 꼴은 바꾸지 않는다. 범위 밖은 고치지 않고 보고만. 30KB 넘는 파일(`tests/ui_shots.gd` · `tests/verify.ps1` · `tests/story_tests.gd` · `tests/chain_tests.gd` · `tests/chapter_tests.gd`)은 Grep으로 자리를 찾아 그 범위만 읽는다.

### 작업 0 — 바탕(메인)

| # | 할 일 | 결과 |
|---|---|---|
| ① | 작업 나무 `git status`가 깨끗하고 가지가 `story-115`(ca07b15에서 냄)인지, 다른 가지 · 작업 폴더에 115의 진행분이 없는지(`git branch -a --list "*115*"`) 보고 바탕 커밋 `<B>`를 적는다 | `<B>` |
| ② | Grep(`docs/` 밖, `tests/golden/` 밖): 결정 3011~3019(`docs/DECISIONS.md`), `"T470"`, `rite` · `rite_anselmo` · `rite_lamberto` · `yard_writ` · `bastiano_copy` · `bastiano_yard` · `rite9` · `counter-ch9-key` · `closing-ch9-open` · `closing-ch9-kept` · `CH9_ID`. 조합: `opponent_10`을 가리키는 의뢰 가운데 대련 0, `opponent_15`를 가리키는 의뢰 가운데 차례 0(계획을 쓸 때 둘 다 0) | 모두 0. 조합이 0이 아니면 멈추고 메인이 3011 · 3013을 다시 고른다 |
| ③ | 고칠 테스트의 닫힌 목록: Grep(`tests/*.gd` · `*.ps1` · `*.psd1`) `chapters.size() == 8` · `real.size() == 8` · `"league"` · `league_leandro` · `hatter_stairs` · `REAL_ORDER` · `REAL_GATES` · `REAL_REQUIRES` · `KNOT_TARGET` · `CHAPTER_IDS` · `MIN_DAYS` · `MIN_DONES` · `PORTRAITS` · `NO_PORTRAIT` · `CROSSOVER` · `ROW_COUNT` · `== 206` · `R08F_SWAPPED` · `PLANNED_SWAPS` · `grave` · `CH8_ID` · `2막 3장` · `edict_anselmo`. 계획을 쓸 때 안 자리: `story_tests.gd` 296(장 여덟) · 299(`chapter_of`) · 300(`side_ids`) · 1267 · 1270 · 1271 · 1272, `story_save.gd` 14 · 15 · 17, `long_frame_tests.gd` 179(`== 8`) · T418(다음 장 꼬리표) · 235(`act` 2 목록), `story_screen_tests.gd` 905(T441 `"league"`), `counter_art_tests.gd` 54(`PORTRAITS`) · `NO_PORTRAIT`, `stage_tests.gd` 57, `second_opponent_tests.gd` 154(`BASTIANO_PATH` 목록) · 186(15 목록), `audio_tests.gd` T6173 `grave`, `score_script_tests.gd` 19(`ROW_COUNT` 299) · 195~201(8장 줄), `swap_tests.gd` 16~30(`PLANNED_SWAPS` · `R08F_SWAPPED` — 111이 `leaflet_2`를 넣은 꼴), 의뢰 트리 206(`provoke_tests.gd` 330 · `sequence_tests.gd` 193 · `timed_tests.gd` 240). T238의 `_recurring`(`story_tests.gd` 1000행 둘레)이 의뢰인 "옛 결투장 터의 람베르토"와 상대 "람베르토"를 되풀이 이름으로 잡는지 본다(잡으면 `CROSSOVER` 줄이 C1b에 든다). `PAIRED`(`story_tables.gd` 74)는 새 조합이 둘 다 하나뿐이라 그대로임을 적는다 | C1에서 고칠 줄의 닫힌 목록 · `CROSSOVER` 기대 · `PAIRED` 15줄 그대로 |
| ④ | UI: `ui_shots.gd`에서 실제 일정으로 8장 끝 뒤 상태를 짓는 장(`closing-ch8-*` · 장 목록을 그리는 장)을 Grep해 9장이 들면 진행 줄이 서는 장을 센다. `_ch8_prior_flags` 사슬에 `story.end.edict.kept`가 있는지 본다(3018의 `erase`가 필요한지). 의뢰인 찍기(`run_client_shots.ps1`)가 일정의 의뢰를 돌면 그림 없는 의뢰가 어떻게 찍히는지 본다 | C1 · C2 UI DIFF 기대의 장 이름 |
| ⑤ | 읽기: `data/day_schedule.tres`의 1행(`load_steps`), `s_ch08` · `t_league_leandro` · `n_yard_gate` 자리와 배열 세 줄의 끝. `data/opponents/opponent_10.tres`의 `tiers` 수(끝 단 = 수 + 1 — `-Tier` 값). `tests/verify.ps1`의 `league8` 네 곳(머리 39 · 단계 목록 · 표 · `$extra` 422~424)과 거름(602~604행), 봇 단계만 돌리는 인자(`-Stats -StatsOnly -Only …` — 머리 주석에서 확인). 머리 날 파일 · 꼬리 세트에서 164 · 166일차 목록에 `opponent_10` · `opponent_15` · 안셀모 · 람베르토가 서는지(`walk,always,164` · `166` 줄은 C1 W에서 다시 봄) | 3012 · 3016의 자리, C2의 명령, R6 어림 |
| ⑥ | `tests/impact.psd1`: 새 데이터 파일(`chapter_09` · `tales/rite_*` · `commissions/story/rite_*` · `news/yard_writ` · `bastiano_copy` · `bastiano_yard`)이 기존 글롭 · 접두로 고르는 단계(장 · 걷기 골든 · UI 장)와 `chapter_tests.gd`의 조각. 110은 0줄이었다 | C1 · C2의 `impact.psd1` 줄(0이면 0) |

### C1 — 9장 데이터 · 소식 · 표 · T490 · 골든(구현자 A + 구현자 B + verifier)

| # | 누가 | 파일 | 할 일 |
|---|---|---|---|
| C1a | 구현자 A | `data/story/chapter_09.tres`(새 — `chapter_08.tres`의 꼴, 갈래 서브 자원은 `chapter_06.tres`의 `amended` · `base` 꼴) · `data/tales/rite_anselmo.tres` · `data/tales/rite_lamberto.tres`(새 — `league_serafina.tres` · `league_leandro.tres`의 꼴) · `data/commissions/story/rite_anselmo.tres`(새 — `league_serafina.tres`의 칸 차례에 조건 서브 자원은 `purse_tomaso.tres`의 `SparCondition`, 상대 `opponent_10` · 무대 `piazza` · 그림 `anselmo.png`) · `data/commissions/story/rite_lamberto.tres`(새 — `league_leandro.tres`의 칸 차례(흥정 대답)에 조건 서브 자원은 `variants/hatter_stairs.tres`의 `SequenceCondition` · `SequenceStep` 둘, 상대 `opponent_15` · 무대 `court`, **`client_portrait` 줄과 그 ext_resource 없음** · `sets_flags` 없음) · `data/story/news/yard_writ.tres` · `bastiano_copy.tres` · `bastiano_yard.tres`(새 — `yard_gate.tres`의 꼴, ② ③은 `requires_flags` / `excluded_flags` 한 칸) · `data/day_schedule.tres`(장 한 줄 · 이야기 두 줄 · 소식 세 줄 · 배열 셋 · `load_steps` +6 · 1행 띄어쓰기) | 3011~3013 · 3016의 칸, "글의 초안" |
| C1b | 구현자 B(새로) | `tests/story_save.gd`(`CHAPTER_IDS`에 `"rite"` · `MIN_DAYS` 164 · `MIN_DONES` 12) · `tests/story_tests.gd`(296 장 아홉 · `chapters[8].id == &"rite"` · 299 `chapter_of` 두 줄 · 300 `side_ids`에 `rite_lamberto` · `REAL_GATES` `"rite": [20, 12, 164, 22, 202, 2],  # 계획 115 3012: 2막 4장` · `REAL_REQUIRES` `"rite": ["letter", "inn"]` · `KNOT_TARGET` `"rite": 2` · `REAL_ORDER`) · `tests/long_frame_tests.gd`(179 `== 9` · T418에 `chapter_tag(8, real) == " · 이야기 2막 4장"` 한 줄 · 235 목록에 `"rite"`) · `tests/story_screen_tests.gd`(T441 `"rite"` 두 줄 — `"league"`의 꼴 · **T411: 3016 "T411의 고침" — 새 도우미 `_news_flags` · 끝 표시 줄 하나, `_data_flags`는 그대로**) · `tests/tenth_opponent_tests.gd`(138행 둘레의 바스티아노를 쓰는 의뢰 목록 — `"edict_anselmo.tres"` 바로 뒤에 `"rite_anselmo.tres"`) · `tests/counter_art_tests.gd`(`PORTRAITS`에 `rite_anselmo.tres` → `anselmo.png`, `NO_PORTRAIT`에 `rite_lamberto.tres`) · `tests/stage_tests.gd`(57 표에 `rite_anselmo` → `piazza` · `rite_lamberto` → `court`) · `tests/second_opponent_tests.gd`(154 목록에 `rite_anselmo.tres`, 186 목록에 `rite_lamberto.tres`) · `tests/audio_tests.gd`(T6173 `grave`에 `rite_anselmo.tres` 한 줄) · `tests/swap_tests.gd`(`PLANNED_SWAPS`에 `"rite_lamberto": {"kind": "seq", "steps": [[PART.LEGS, false], [PART.SWORD_ARM, true]]}` · `R08F_SWAPPED` 끝에 `"rite_lamberto"` · 29행 주석 끝에 " 115의 rite_lamberto(3013)가 열둘.") · `tests/score_script_tests.gd`(T490 네 줄 · `ROW_COUNT` 299 → 303) · 의뢰 트리 206 → 208(셋) · `tests/story_tables.gd`(`CROSSOVER`는 T238이 요구할 때만 — 작업 0 ③) · `tests/impact.psd1`(작업 0 ⑥) · 작업 0 ③의 나머지 | 아래 T490 줄 |
| C1c | verifier | `tests/golden/` 넷 | 아래 "골든 다시 쓰기" |

- **T490 네 줄**(`score_script_tests.gd` **201행 — `league_leandro` 둘째 줄 — 뒤**. `win` · `timeout` · `_stagger`는 그 앞에서 쓰이는 이름이다. 주석 "115의 9장 의뢰 둘(결정 3011 · 3013): rite_anselmo는 purse_tomaso의 대련(세 번 · 무너진 상대를 치면 실패)과 같은 칸, rite_lamberto는 hatter_stairs의 차례(다리 스침 → 칼 든 팔 유효타)와 같은 단계라 같은 대본 · 띠."): `rite_anselmo` 해냄 `[_attack(2.0, AR.GRAZE, PART.HEAD), _stagger(5.0), _attack(6.0, AR.GRAZE, PART.TORSO), _stagger(12.0), _stagger(19.0)]` · `win` → 100 · 실수 `[_stagger(5.0), _attack(7.0, AR.BLOCKED, PART.TORSO), _stagger(12.0)]` · `timeout` → 50(`false`) / `rite_lamberto` 해냄 `[_attack(4.0, AR.GRAZE, PART.LEGS), _attack(8.0, AR.HIT, PART.SWORD_ARM)]` → 100 · "팔 먼저" `[_attack(4.0, AR.GRAZE, PART.SWORD_ARM), _attack(8.0, AR.GRAZE, PART.LEGS), _attack(12.0, AR.HIT, PART.SWORD_ARM)]` → 75. 띠가 다르면 구현자는 고치지 말고 보고한다.
- **먼저 check**(골든 쓰기 전): 확인 한 줄 → 기대는 걷기 골든 단계만 DIFF, 나머지 ALL PASS, UI는 작업 0 ④의 장만 DIFF. 다른 것이 떨어지면 C1b를 고친다(T514 ③ · T349 ④ · T117이 떨어지면 글 — 메인이 "글의 초안"을 줄이거나 고치고 계획 버전은 올리지 않고 보고서에 적는다).
- **골든 다시 쓰기**(verifier, 한 번에 하나, 모두 `C:\godot\bravi-096e2\tests\` 절대 경로): ⓐ `tests\golden\`의 `story_walk_100.txt` · `tale_walk_100.txt` · `tale_walk_100_nostory.txt` · `story_walk_500.txt`를 스크래치패드 `gold115\before\`에 베낌 ⓑ `run_story_walk.ps1 -Mode base -WriteGolden` ⓒ `-Mode base -NoStory -WriteGolden` ⓓ `-Mode base -Hands always -WriteGolden` ⓔ `-Mode base -Long -Hands always -WriteGolden` ⓕ `golden_day_diff.ps1 -Before <스크래치패드>\gold115\before -After C:\godot\bravi-096e2\tests\golden -MinDay 144 -SkipFrame` → `golddays` 줄 넷과 `RESULT` 줄. 기대: `tale_walk_100` · `tale_walk_100_nostory` · `story_walk_100` SAME, `story_walk_500`은 144일차 앞 다름 0(frame 칸 밖 — 실제 첫 다름은 9장이 열리는 폐점 163일차 안팎). **144일차 앞에서 frame 칸 밖이 다르면** 멈추고 메인이 까닭을 찾는다(소식의 날 · 일정 자리 — 위험 R4). 보고에 `story_walk_500`의 바뀐 날 범위(첫 · 끝 다름 날)를 적는다.
- **확인**: 확인 한 줄에 `-Long`을 더해 한 번 → `CHECK: OK`. 기대: tests 수 그대로(479) ALL PASS, `INFO T441`의 증인 줄 장마다 끝에 `/2`가 하나 더, `INFO T424`에 anselmo · bastiano · lamberto · zanobi · guglielmo · irene 판 수가 늚, `INFO T404` 둘인 열쇠 수가 바탕과 같음, 걷기 골든 넷 SAME, OLD14 골든 SAME, UI DIFF는 작업 0 ④의 장뿐(받음), `storylong` 로그를 메인이 W에 쓴다. `git diff --stat <B> -- scripts/ data/opponents/ data/days/` → 빈다. 커밋 C1(골든 넷 포함).

**W — 걷기**(메인, C1 확인의 `-Long` `storylong` 로그에서 줄 읽기만 — 다시 돌리지 않는다):

| 줄 | 판정 |
|---|---|
| `walkchap` · `walksum`의 손마다 9장(`rite`) 첫날 · `walkvia` | 기대 always · declinekey · half · halfb 164~172 · 문(`gates`) — 202(늦어도) 앞(목표 2 · 로드맵 289행), fail · failhurt 202 · `latest`(2959 꼴). 늘 해냄 · 반반이 202로 열면 위험 R1 |
| `bandact,<손>,2,…` · `bandact,<손>,1,…` · `bandend` · `ending=` · `ch5=` · 6 · 7 · 8장 첫날 · 앞 장 곁 첫날 · `walkknot` | 115 앞과 같음. 막 2 끝 줄의 `EARLY`는 무시 |
| `walksum`의 `sides=`의 `rite_lamberto:<첫날>/…` | 손마다 9장 첫날 + 2(늘 해냄 166) |
| `walk,always,164` · `walk,always,166`의 목록 | 꼬리 판에 `opponent_10`(164) · `opponent_15`(166)가 서면 R6으로 적음(막지 않음) |
| `walkfoeweek2` · `walkratio2` · `walkgap2` | 보고만(장 이야기는 머리 날 판이 아니다 — 다르면 까닭을 적음) |

### C2 — 봇 띠 · T470 · UI 장 셋(구현자 C + verifier + 구현자 D)

| # | 누가 | 파일 | 할 일 |
|---|---|---|---|
| ① | 구현자 C(새로) | `tests/verify.ps1` | 3017 — 단계 둘 `rite9` · `rite9wrong`을 네 곳(머리 주석 한 줄(ASCII, 39행 꼴 — "plan 115 decision 3017; rite_anselmo.tres spar vs Bastiano last tier, opening 3, -Finisher off; wrong adds -Miss 0.1") · `-Stats` 단계 목록 · 단계 → 스크립트 표 `run_duel_stats.ps1` · `$extra` — 424행 `league8side` 뒤, 주석 한 줄 "Plan 115 decision 3017")에, 출력 거름 한 줄(`if (@('rite9', 'rite9wrong') -contains $step) { … '^(stat|score),' … }`). `-Tier`는 작업 0 ⑤의 끝 단 |
| ② | verifier | — | `C:\godot\bravi-096e2\tests\verify.ps1 -Stats -StatsOnly -Only rite9,rite9wrong`(작업 0 ⑤가 확인한 인자) → UTF-8 파일. 메인이 3017의 띠와 견준다 |
| ③ | 구현자 C(같은 호출 또는 새로 — 사다리를 밟을 때만) | `data/commissions/story/rite_anselmo.tres` | 3017 사다리 한 걸음(자세 칸만 — 사연 글은 그대로). 걸음마다 ②를 다시. 두 걸음 뒤에도 띠 밖이면 값을 두고 BACKLOG 115-2로 |
| ④ | 구현자 D(새로 — ③ 뒤의 자세 값 · C1 diff 요약을 넘긴다) | `tests/chapter_tests.gd` · `tests/impact.psd1`(작업 0 ⑥의 조각) | T470(3019) — 목록의 T465 줄 뒤에 한 줄, 상수 `RITE_*`(`LEAGUE_*`의 꼴), ③의 자세 칸은 C2 ③ 뒤의 값 |
| ⑤ | 구현자 D(같은 호출) | `tests/ui_shots.gd` · `tests/run_ui_shots.ps1` · `tests/impact.psd1` | 3018의 새 장 셋 — 206행 목록에 세 줄, 2955행 뒤에 9장 열(`CH9_ID := "rite"` · `CH9_KEY_ID := &"rite_anselmo"` · `CH9_FIRST_DAY := 164` · `CH9_OPEN_DONE` · `_ch9_prior_flags` · `_ch9_day` — 갈래 `base`로 열림 · `_counter_ch9_key` · `_closing_ch9_open` · `_closing_ch9_kept` — 8장 열을 이름만 바꿔, 캐시 변수 `_ch9_scheds`는 2515행 `_ch8_scheds` 옆에), 3014행 storyfit 접두에 `or shot.begins_with("closing-ch9-")`, `$count` 180 → 183과 머리 주석 한 줄, `impact.psd1`의 9장 파일 · 이야기 · 의뢰에 세 장 이름(작업 0 ⑥이 0줄이면 0) |

- **확인**: 확인 한 줄 → `CHECK: OK`. 기대: tests +1(480, T470) ALL PASS, 걷기 골든 SAME, UI 묶음 193장 · 오류 줄 0 · NEW 셋 · 기존 장 DIFF 0(C1에서 받음). verify.ps1이 Full 목록이라 넓게 돈다.
- **눈 판정**(새 `sonnet` — check의 UI 출력 폴더에서 새 장 셋): (가) `counter-ch9-key`의 꼬리표가 "이야기 2막 4장"이고 사연 둘째 문단(`base`)이 말풍선에서 잘리지 않음 (나) `closing-ch9-open`의 머리가 "2막 4장 「옛 판의 절차」"이고 제목 · 열림 글이 잘리지 않음 (다) `closing-ch9-kept`에 끝 글과 증인 줄 둘(굴리엘모 · 람베르토)이 서고 겹치지 않음. 판정 줄만.
- 봇 띠 표(단계 · 자세 · 평균 초 · 시간 초과 · 100점 판 · 사다리 걸음)를 C3 보고서에. 커밋 C2.

### C3 — 문서(메인)

- `docs/DECISIONS.md` 3011~3019 한 줄씩(실행 줄: W의 손마다 9장 첫날 · 곁 첫날 · `walkvia`, 봇 띠 · 사다리 걸음, `CROSSOVER` 줄, 골든 바뀐 날 범위).
- `docs/rules/commissions.md` 61행(장의 손님 — 실제 일정에 2막 4장(9장): 「옛 판의 절차」 · id `rite` · `act = 2` · 열쇠 길드장 안셀모의 대련 × 바스티아노(광장) · 곁 옛 결투장 터의 람베르토의 차례(다리 스침 → 칼 든 팔 유효타) × 자노비(안뜰 — 첫날 + 2, 람베르토가 의뢰인으로 처음 · 그림은 109b 합침 뒤) · 문 20 · 12 · 164 · 22 · 202 · 매듭 ㉠ ㉡(`requires_knots ["letter", "inn"]` · `min_knots 2`) · 갈래 `amended` → `base` · 증인 줄 굴리엘모 · 람베르토 · 8장 뒤 소식 셋). 35행 `SEQUENCE`의 진짜 판 끝에 "115(결정 3013)가 진짜 판 하나를 더했다 — `story/rite_lamberto`(15 자노비 — 다리 → 칼 든 팔, 9장 곁)."
- `docs/story/characters.md`: `## anselmo` S2 → 〔판〕(9장 열쇠 · 갈래 둘), `## bastiano` S2 → 〔판〕(9장 열쇠 상대 · 갈래 `amended` 증인 / `base` 자노비 곁 · 소식 ② ③), 나오는 판, `## lamberto` S1 → 〔판〕(곁 첫 문단 "처음 찾아왔을 땐 문을 닫았소"), S2의 9장 → 〔판〕(곁 의뢰인 · 증인 줄), 놀라움 → 〔판〕(곁 둘째 문단 "마지막 줄은 잊은 게 아니오. 내 손으로 지웠소"), 나오는 판, `## zanobi` S2의 9장 → 〔판〕(곁 상대 — 다리 · 칼 든 팔을 절차로 다시), 나오는 판, `## guglielmo` S2 → 〔판〕(9장 증인 줄 — 120의 늦은 단 앞자리), `## irene` S2에 9장 끝 글 한 줄. 수는 C1 check의 `INFO T424`.
- `docs/story/characters-audit.md`: anselmo · bastiano · lamberto · zanobi · guglielmo · irene 줄, 배정 줄 "115 — 끝".
- (v1.1) 보고서 4번에 한 줄: `tests/story_save.gd` `SHOP_SAVE_HANDS`의 164 · 165(판 S-L-5 저장)가 이제 9장 첫날과 겹친다(테스트는 그대로, 판의 뜻이 바뀜). `docs/HANDOFF_BOARDS.md` 판 S-L-6 덧물음에 하나 더: "9장 곁(차례 × 자노비 5단 · 칼 든 팔 유효타로 끝)이 8장 열쇠(× 자노비 · 칼 든 팔 유효타만, 18일 앞)와 다르게 느껴지는가".
- `docs/BACKLOG.md`: 110-3 닫음(9장이 들어 8장 끝 카드에 진행 줄 · 8장 뒤 소식 셋, 3016 · 3018), 111-3 → "[118] 9장 뒤 소식(9장이 마지막 장인 동안 못 섬 — 3016)", 115-1(람베르토 의뢰인 그림 — 109b 합침 때 `rite_lamberto.tres`의 `client_portrait` · `NO_PORTRAIT` → `PORTRAITS`, 3015), 115-2(열쇠 사다리가 두 걸음 뒤에도 띠 밖이면 — 없으면 줄 안 만듦), 115-3(9장이 마지막 장인 동안 9장 끝 뒤 카드에 다음 장 줄 · 소식이 없다 — 118이 닫음), 115-4(164 · 166일차 꼬리에 같은 상대가 섰으면 — W, 없으면 안 만듦).
- `docs/plans/097-act2-roadmap.md` 310행 115 줄에 "끝(…)" 한 구절(열쇠 대련 × 바스티아노 3011 · 곁 차례 × 자노비 · 람베르토 의뢰인 3013 · 113a 종류 없음 3014 · 소식 셋 3016).
- `docs/HANDOFF_BOARDS.md`: 판 S-L-6 덧물음(114의 (가)~(아) 뒤 다음 글자로) — 대련 × 바스티아노 끝 단(9장 열쇠): 막힘 셋 뒤 큰 베기의 틈에 스쳐 무너뜨리는 판이 "읽기"인가 · 149일차 대련 × 자노비와 같은 판처럼 느껴지는가 / 차례 × 자노비 5단(9장 곁): 다리를 먼저 스치려다 팔을 건드리는 실수가 잦은가 · 람베르토의 "지운 줄"이 읽히는가 · 판 길이(봇 없음 — 3017).
- `docs/PROGRESS.md` 끝 · 보고서 `docs/reports/115-chapter9-rite.md`(check 요약 · 골든 날 견줌 · W 표 · 봇 띠 표 · UI 눈 판정 · 알림 ① ② · "규칙 갈래에 알릴 파일" · "넘기는 것").
- `CLAUDE.md` 9장 진행 중 ① 줄에 "115(2막 4장 — 9장 `rite`, 람베르토 의뢰인) 끝, 다음은 116".
- **번호가 바뀌는 커밋 앞**: `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-096e2\tests\check.ps1 -Turn story115 -Full -Long -Budget 450`을 OK까지(PARTIAL이면 다시). 그 뒤 `docs/HANDOFF.md` 1번 "다음은 116" 커밋, 멈춰 `/clear`를 청한다(CLAUDE.md 11장).

## 완료 기준

- 목표와 범위 1~8이 모두 확인됨: 끝의 `check.ps1 -Full -Long` `CHECK: OK`(tests 480 ALL PASS · 걷기 골든 넷 SAME · OLD14 SAME · UI 193장 DIFF 0), W 표의 판정이 모두 맞음(손 여섯 9장 첫날 띠 안 · 문 / 늦어도 · 6~8장 · 막 1 줄 그대로), C2 봇 띠가 맞거나 사다리 · BACKLOG 115-2로 넘김, `golden_day_diff -MinDay 144 -SkipFrame`의 144일차 앞 다름 0, `git diff --stat <B> -- scripts/ data/opponents/ data/days/` 빈다.

## 위험

- **R1 — 9장이 늦어도로 열림**: 문 값은 098 시험용 9장과 같은 칸이고, 다른 것은 매듭 ㉠ ㉡뿐이며 손 여섯 모두 124일차까지 맺는다. 늘 해냄 · 반반이 202로 열면 문 칸을 고치지 말고 멈춰 사용자에게(문 값은 098의 사용자 답).
- **R2 — 대련 × 바스티아노 끝 단**: 빌린 손(쪽빛)의 패턴이 많아 스침이 늦을 수 있다. 3017의 사다리가 받고, 띠 밖이면 값은 두고 판 S-L-6으로.
- **R3 — 곁에 봇 띠가 없다**: 차례 × 자노비 5단의 판 길이는 110 `league8` 5단(73.9초)을 어림으로 쓴다. 다리 스침은 아래 줄이라 보통 판 안에 나지만, 팔을 먼저 건드리는 어김이 잦으면(자노비의 다 연 어깨가 가운데 높이를 고름) 손맛 판에서 잡는다.
- **R4 — 8장 창에 새는 판**: 새 이야기 둘은 장 이야기라 9장 전에는 서지 않는다. 소식 ①은 8장 첫날 + 8(늘 해냄 144) — 그 앞에서 골든이 frame 칸 밖으로 다르면 일정 자리(작업 0 ⑤)나 소식 칸을 의심한다.
- **R5 — 글자 수**: 열쇠 + `base`가 약 270자로 280에 가깝다. 넘치면 메인이 `base`의 "옛 절차에도"를 "절차에도"로 줄이는 것부터(뜻 · 귀띔 · 대련의 칸은 남김).
- **R6 — 같은 날의 같은 상대**: 164 · 166일차 꼬리 판에 바스티아노 · 자노비가 서면 한 날에 같은 상대가 둘이다(꼬리 세트 `tail_d*`가 `dance_dawn`을 가진다). 막지 않고 W에 적어 BACKLOG 115-4 · 116이 본다.
- **R7 — 9장이 마지막 장인 동안**: 9장 끝 뒤 폐점 카드에 다음 장 줄 · 소식이 없다(118까지 — BACKLOG 115-3). 실제 일정 500일 골든의 163일차 뒤가 118에서 다시 바뀐다.
- **R8 — 증인 줄의 손**: 굴리엘모 줄은 ⑩을 맺은 손(`knot.wedding`), 람베르토 줄은 8장 곁을 맡은 손(`lamberto_met`)만 본다 — 둘 다 없는 손은 끝 글만(받아들임, 105 · 110과 같음). 120이 굴리엘모의 늦은 단 까닭을 이 줄에 기댈 때 줄을 못 본 손을 본다.
- **R9 — `day_schedule.tres` 1행**: 띄어쓰기를 지키고, Godot가 1행을 달리 읽어 무엇이든 떨어지면 멈추고 메인이 본다.

## 규칙 갈래에 알릴 파일

규칙 갈래(작업 폴더 `bravi-r02b`)가 이 가지를 받을 때(또는 이 가지가 공용을 받을 때) 부딪칠 곳. C3 보고서와 HANDOFF에 이 목록을 적는다.

- **골든**: `tests/golden/story_walk_500.txt`(144일차 · 실제로는 163일차 안팎부터), UI 장(`closing-ch8-kept`의 진행 줄 · 새 셋 `counter-ch9-key` · `closing-ch9-open` · `closing-ch9-kept`, `run_ui_shots.ps1`의 `$count` 183).
- **표**: `tests/score_script_tests.gd`(T490 네 줄 · `ROW_COUNT` 303 — 합칠 때 수를 더한다), `tests/swap_tests.gd`(`PLANNED_SWAPS` · `R08F_SWAPPED`에 `rite_lamberto` — 규칙 갈래의 표), 의뢰 트리의 수 208(`provoke_tests.gd` · `sequence_tests.gd` · `timed_tests.gd`), `tests/audio_tests.gd`(T6173 `grave` 하나 더), `tests/counter_art_tests.gd`(`PORTRAITS` · `NO_PORTRAIT`), `tests/second_opponent_tests.gd`(T78), `tests/stage_tests.gd`, `tests/story_tests.gd` · `story_save.gd` · `long_frame_tests.gd` · `story_screen_tests.gd`(장 목록), `tests/chapter_tests.gd`(T470), `tests/verify.ps1`(봇 단계 둘 — 네 곳 + 거름), `tests/story_tables.gd`(`CROSSOVER` — T238이 요구했으면).
- **데이터**: `data/day_schedule.tres`(장 · 이야기 · 소식 · 1행 — 손으로 합침).
- **조합 · 종류**: (대련, −, 10) · (차례 첫 단계 다리, 15)가 이제 하나씩. 덤 주문 · 시간 창 · 덧조건은 0(3014) — 규칙 갈래의 덤 · 시간 창 띠(R11)와 부딪히지 않는다. 규칙 갈래가 "사연만으로 조건을 전부"(5297)를 테스트로 재게 했으면 합친 뒤 두 사연(대련 · 차례)이 그 낱말 규칙을 지나는지 본다.

## 넘기는 것

- **116**(연계 ㉤ ㉥, 150~205일차): 113a 종류 몫(3014 — 규칙 갈래 R11을 받은 뒤 덤 · 시간 창의 띠 값으로), 164 · 166일차는 9장 열쇠 · 곁(안셀모 · 바스티아노 · 람베르토 · 자노비)이 쓴다 — 머리 날과 사람을 피한다. 8장 뒤 소식 ② ③이 154일차(늘 해냄)에 선다 — 소식은 판을 밀지 않는다. 빈첸차의 첫 얼굴 · 155~158일차(3010) 그대로.
- **118**(10장 — 9장 끝 갈래): 9장 뒤 소식 · 9장 끝 카드의 진행 줄(BACKLOG 115-3), ㉢ ㉣ 결과 소식(111-3).
- **120**(2막 늦은 단 ㄴ): 07 굴리엘모의 궤적 = 9장 증인 줄(`knot.wedding` 손만 — R8), 10 바스티아노의 2막 단은 9장(164) 바로 뒤, 자노비는 9장 곁에서 5단으로 섰다.
- **121**(11장): 자노비가 받은 줄이 다리 → 다리 → 칼 든 팔 → (9장) 다리 · 칼 든 팔을 절차로 다시 — 무장 해제의 앞자리. 람베르토의 "지운 줄"이 11장의 "끝까지에 줄을 긋는" 자노비의 놀라움(노트 588)과 짝이다.
- **곁 세션 · 합침**: 람베르토의 의뢰인 그림(109b — BACKLOG 115-1). 그가 의뢰인으로 처음 서는 날은 늘 해냄 166일차(W).
