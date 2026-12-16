# 계획 118 — 2막 5장 「칙령의 초안」(10장 `draft` — 열쇠 니노 · 차례(몸통 스침 → 다리 유효타) × 디아만테 · 곁 오도네 · 받아 주기 × 빈첸차 · 9장 뒤 소식 넷)

- 계획 번호: 118 · 버전 **v2** · 2026-12-16
- v2 고침(검토 1회차 — design REVISE D1 · tech APPROVE): **D1** — 열쇠를 몸통 스침도에서 **차례(몸통 스침 → 다리 유효타)**로 바꿈(메인이 통과 조건 (가)를 고름). 고친 자리: 머리 · 알림 ① · 근거(조합 · 코드 · 규칙) · 목표 6 · 3068 · 3071 · 3074 · 3076 · 글의 초안(열쇠 사연 · 한마디 · 10장 해낸 · 못 해낸 끝 글) · 작업 0 ② ③ ⑤ ⑥ · C1a · C1b(T490 · `swap_tests.gd` · `sequence_tests.gd` T514 ③) · C1 확인 · C2 ① ② · C3 · 위험 R2 · R5 · R11(새) · 알릴 파일 · 넘기는 것. 비차단 셋: 열쇠 사연의 칼값 구절(design — "청받은 쪽"), 판 S-L-6에 놀라움 덧물음(design), 알릴 파일에 `story_walk_100.txt` frame 칸 · `ui_shots.gd`(tech). tech가 승인한 문 값 · 매듭 · 증인 줄 · 일정 수(+7 · 소식 넷 · UI +3) · 작업 차례는 그대로다.
- 개발 단계: 6단계 뒤의 메인 스토리 묶음(진행 중 ①, 2막 뼈대)이고 새 단계가 아니다. 로드맵 097 차례표 313행(118 줄). 이름은 099 결정 2780을 따른다(로드맵의 "엘비라" = **디아만테**(opponent_16), "로베르타" = **빈첸차**(opponent_18)). 그림 0장. 메인이 대신 고르는 묶음이라 고름은 결정 번호로 적는다.
- 작업 나무: `C:\godot\bravi-096e2`, 가지 `story-118`(`story-117` 51833e6에서 냄). 이 계획의 모든 경로는 그 나무 아래다(`C:\godot\bravi`의 파일은 읽지도 고치지도 않는다).
- 번호: 결정 **3068~3076**, 테스트 **T472**(10장 데이터 — `tests/chapter_tests.gd`). 이 가지의 테스트 구간은 T471~T489다. 작업 0 ②가 다시 Grep하고 겹치면 다음 빈 번호를 쓴다.
- `scripts/`는 **0줄**이다(작업 0 ③이 고칠 곳을 `scripts/`에서 찾으면 멈추고 메인이 고른다).
- 믿는 바탕: 117 끝의 `check.ps1 -Full -Long` OK(`k1-70814e7` — tests 496 · 테스트 파일 106 · UI 199(`$count` 189) · storylong OK). 합친 수: `ROW_COUNT` 363 · 의뢰 트리 231 · 상대 18 · `load_steps` 379 · `PAIRED` 21줄 · `ONE_OFFS` 43 · `GATED_ONE_OFFS` 11 · 장 9. 바탕 재기는 따로 하지 않는다.

## 알림(사용자 결정 아님 — 막지 않음, 보고서 4번에)

- **① 10장 열쇠는 차례(몸통 스침 → 다리 유효타) × 디아만테 끝 단, 곁은 받아 주기 · 두 판 모두 덤 0**(3068 · 3071): 로드맵 82 · 85행이 이 장에 권한 꼴이다. 115~ 판의 새 종류 몫이 11/36(31%)에서 12/38(32%)로 — 2954 ②의 2할 안팎을 117이 이미 넘겼고 119가 낮춘다. 173일차 `leandro_tally`(몸통 유효타만 × 디아만테) · 183일차 `vineyard_1`(칼 든 손 스침도 × 디아만테)과 끝내는 칸(하단 — 다리)이 다르다(3068 ③).
- **② 곁의 의뢰인 오도네(부두 짐꾼)는 새 사람이고 그림은 색 도형**(3070): 곁 세션 **118b**(의뢰인 그림 하나 — 생성 1장)가 그린다. 합칠 때 `client_portrait` 한 칸과 `NO_PORTRAIT` → `PORTRAITS` 한 줄.
- **③ 니노는 4장을 돌려보낸 손에게도 10장 열쇠로 선다**(3068): 1막의 "거절하면 다시 오지 않는다"는 제 손의 판(4장)의 일이었고, 10장은 필경사로서 칙령 초안 때문에 온다. 사연 글은 4장의 끝을 말하지 않는다.

## 근거

- **로드맵 097**: 82행(10장 — 필경사 니노가 베끼는 초안에 "끝을 보지 않는 판"의 예외 한 줄이 들 수 있는지를 판관이 마지막 본보기 판으로 본다 · 열쇠 니노 × 16 · 법정 · 곁 "없음 또는 +2 항구 의뢰소 로베르타" · 갈래 "9장 끝"), 85행(2막 열쇠 꼴의 차례 — 첫 피 → 받아 주기 → 유효타만 → 대련 → (차례 또는 유효타만) → 무장 해제), 97행 · `tests/story_walk.gd` 806행 `ACT2_GATES` `"ch10": [20, 12, 192, 22, 232]`, 102행 · 2773(`requires_knots`에 2막 연계 id, `min_knots` = 그 수, 278행 마지막 연계 창과 `min_day` 사이 틈, 279행 10장 [㉠ ㉡ ㉢]), 111~117행(울타리 — "위"는 이름 없이, 판관은 말 · 기록으로만, 디아만테는 다툼의 한쪽이 판마다 사는 칼이고 법정의 사람이 아니다), 245행(`bandact` 2막 끝 EARLY는 무시), 313행(118 — 대체값 줄은 닫힘, 열쇠의 꼴은 2954로, 7장 `purse`와 같은 상대라 조건 꼴로 가름, 곁 0~1, 매듭 3, 완료 기준 105와 같음, 검토 둘).
- **본보기 115**(9장): 계획 · 보고서의 꼴 그대로. 보고서 W: 9장 첫날 always · half · halfb · declinekey 164(문) · fail · failhurt 202(늦어도), 곁 +2. 열쇠 사다리 한 걸음(3 · 2 → 3 · 1). `CROSSOVER` 한 줄(`rite_lamberto` — T238이 요구). BACKLOG 115-3(9장이 마지막 장인 동안 9장 끝 뒤 카드에 다음 장 줄 · 소식 없음 — 118이 닫음).
- **117 넘김**(보고서 98행 · BACKLOG 117-1): 192 · 194일차를 비워 둠, 창 181-210 `walkratio2` 늘 해냄 9/90 · `walkgap2` 5, 20%(18/90)까지 남은 9 가운데 **118의 몫 2**(열쇠 · 곁), 119가 7. 117이 쓴 날 182 · 184 · 189 · 191 · 196 · 199 · 205. `walkratio2`의 "손으로 짠 결투"는 받은 이야기 판 모두다(`story_walk.gd` 312행 — 장 이야기도 센다).
- **BACKLOG 111-3**(㉢ ㉣ 결과 소식 — 9장 뒤 소식, 두 매듭 168 · 171), **115-3**(위), **116-3**(빈첸차 2단 164는 임시 — 168로 옮겨도 4단 192는 그대로), **112-1**(로렌초 8단의 까닭 한 문장 — 이 계획은 로렌초를 세우지 않아 넘김).
- **2954 · 3050 · 3059**: 덧조건 없는 유효타만 1할 이하 · 새 종류 2할 안팎 · 받아 주기 하나 이상 · 상대는 15 · 16 · 17 · 02 · 07 · 10 먼저, 06 피함, 같은 (조건 · 부위 · 상대) 둘까지(T404). 3059 — 16 · 18은 118의 상대로 남겨 둠.
- **인물 노트**(`docs/story/characters.md`): `## nino` 386(S2 — 펜을 쥔 손으로 칙령 조문을 베끼고 기록되는 판의 장부를 적는다 〔노트만 → 118〕), `## diamante` 598 · 599(S0 · S1 〔노트만 → 118〕 — 다른 도시 법정의 대리 투사 · 막간에 건너옴), 600(S2 — 10장 열쇠, 판값을 낸 쪽의 셈을 처음 묻는 판), 603(놀라움 — 판을 산 쪽이 부당했음을 알자 받은 판값을 돌려주고 진 쪽 줄 곁에 제 이름을 적음, 복선은 7장 끝 글 "판값은 장부에 적습니다, 누가 냈는지까지"), 604(1단 108 · 2단부터 129 · 150 · 171 · 192 — 192일차 5단 = 끝 단), `## vincenza` 630(S2 — 10장 곁에서 다시 선다, 우고의 칼을 벽에 걸고 팔지 않는 갈림은 118), 634(2단부터 164 · 178 · 192 · 206 — 194일차 4단), `## irene` 645(118 · 121이 한 줄씩), `## nella` · `## modesto` · `## concetta`(증인 줄 · 소식에 이름만).
- **데이터에서 읽은 것**: `data/story/chapter_09.tres`(2막 장 꼴 — 갈래 둘 · 증인 줄 둘 · `act = 2`), `data/story/news/bastiano_copy.tres`(소식 칸), `data/commissions/story/purse_nella.tres`(받아 주기 서브 자원 `blocks_needed 8` · `early_touch_penalty 35` · `early_hint` · `ready_text`, × 16 · `court` · 7 · 3), `story/scar_nino.tres`(니노 — `-요` 말씨 · 그림 `res://assets/art/clients/nino.png` · 칼 든 손 스침도 × 10), `chains/ferry_4.tres`(빈첸차의 귀띔 "붙어서 세 번 버티면 왼 위에서 크게 내리찍는다" · 해냄 · 못 해냄 한마디 "첫 피 판 하나는 이리 보내겠다"), `chains/ferry_3.tres`(우고가 칼을 항구 의뢰소에 맡김), `chains/ferry_1.tres`(무대 `alley`), `chains/leaflet_4.tres`(`success_flags ["leaflet_kept"]`, 의뢰인 "인쇄공 모데스토"), `chains/marketday_4.tres`(`success_flags ["marketday_kept"]`, "광장 노점상 콘체타"). 매듭 날(111 · 116 보고서): ㉡ `inn` 121 · ㉠ `letter` 124 · ㉣ `marketday` 168 · ㉢ `leaflet` 171 · ㉤ `vineyard` 183 · ㉥ `ferry` 187 — 손 여섯 모두 같은 날.
- **조합(T404 `_combo_key` — 조건 스크립트 + 지정 부위 + 덧조건 + 상대 파일)**: × 16은 `purse_nella`(받아 주기) · `leaflet_4`(무장 해제) · `vineyard_1`(칼 든 손 스침도) · `vineyard_4`(첫 피) · `leandro_tally`(몸통 + 금지 덧조건) · `draper_proxy`(다리, 일정 밖) — 차례 판은 0이라 **(차례 첫 단계 몸통, −, 16)은 0**. 실제 차례 판 열(`dyers_2` 팔 → 머리 × 03 · `lace_1` 팔 → 다리 × 08 · `leaflet_2` 다리 → 몸통 × 12 · `rite_lamberto` 다리 → 팔 × 15 · `dandy_refusal` 팔 → 몸통 × 01 · `draper_gown` 팔 → 손 × 12 · `easter_feud` 팔 → 머리 × 06 · `hatter_stairs` 다리 → 팔 × 13 · `hive_pipe` 다리 → 손 × 02 · `lucia_remeasure` 팔 → 몸통 × 10) 가운데 첫 단계가 몸통인 판은 없다. × 18은 `ferry_1`(첫 피) · `ferry_4`(몸통 + 시간 창) · `usurer_wharf`(몸통) — **(받아 주기, 18)은 0**. 둘 다 새 줄이 하나뿐이라 `PAIRED`는 21줄 그대로.
- **차례에서 읽은 것**(v2): `scripts/commission/sequence_condition.gd` `walk` 94~122행(지금 단계 부위의 스침이나 유효타가 단계를 채움 · 뒤 단계 부위를 먼저 닿으면 어김 −25 · 마지막 부위 유효타가 앞 단계를 건너뛰면 −50 · **다른 부위는 유효타만 −30이고 스침은 세지 않음**), `sequence_step.gd`(`part` · `need_hit`), `tests/sequence_tests.gd` T514 ① ③ 162~181행(단계 부위 서로 다름 · 마지막은 유효타 · 감점 칸 > 0 · **사연 둘째 문단**에 "먼저" · "그다음" · "칼끝도 / 스치지도 / 스쳐도" 하나, ④ 의뢰 트리 수), `scripts/story/story_text.gd` 360행(갈래 · 다시 청함이 있는 장 열쇠의 dialogue는 **한 문단**이어야 함 — T514 ③과 부딪힘, 3076), `tests/swap_tests.gd` T526 ① 106~115행(차례 · 끌어내기 조건이 든 판은 모두 `R08F_SWAPPED`에 — `PLANNED_SWAPS`의 단계 · 감점 25 · 50 · 30 · 덧조건 없음 ②, 조건 글 높이 ④), T527(판마다 결투를 띄워 게이지 첫 글 "0/2 다음 <첫 부위> 스침" · 조건 칸 줄 수, `INFO T527 16판`), `tests/story_words_tests.gd` 128~133행(T572 차례 — 단계마다 부위 말 · "먼저" · "그다음"; 다리 말은 "다리를 / 다리에 / 다리만 / 정강이 / 무릎"), `tests/run_duel_stats.ps1` 15 · 21행(`-Counter thrust` = 가운데 중단 · `-Finisher low` = 아래 줄 — `lace1` · `r10aseq`의 꼴), `docs/rules/duel.md` 32행(중단 = 몸통 · 칼 든 팔, 하단은 전부 다리, 디아만테는 `aim_table` 없음), `tests/story_tables.gd` 73행(16은 되풀이 의뢰에 없어 `CROSSOVER` 줄이 없음 — `rite_lamberto`의 줄은 15라서였다).
- **코드 · 테스트에서 읽은 것**: `hold_condition.gd`(받아낸 수를 채운 뒤 이긴다 · 먼저 댄 칼 감점), `scripts/story/story_text.gd` 368~413(`news_problems` — `wait_days`는 1 ~ 다음 장 `min_day` − 이 장 `min_day` − 2 = **26**, 열쇠가 다시 오는 날(2 · 4) 금지, 마지막 장의 소식 금지), `tests/story_words_tests.gd` 100~118(T572 — 지정 부위는 부위 말 · "다른 데" 꼴 · 스침 금함(`스치지도` 등), 받아 주기는 "받아" · 우리말 수 · 먼저 댐 금지(`먼저 칼` · `칼을 대지` · `전엔 칼` · `치지 마`)), `tests/score_script_tests.gd` 19행(`ROW_COUNT` 363) · 169~210행(대본 줄 꼴 — `rite_lamberto` 해냄 100 · "팔 먼저" 75 · `purse_nella` `held` · `rash`), `tests/verify.ps1` 39~41 · 418~428 · 650~654행(봇 단계 꼴 — `purse7` · `league8` · `rite9`), `tests/run_duel_stats.ps1` 21 · 24행(`-Finisher` 값 · `-Patient` · `parts,` · `hold,` 줄).
- **규칙**: `docs/rules/commissions.md` 10행(첫 문단 귀띔 · 이야기 열쇠는 한 문단 끝에 귀띔, 갈래까지 280자 · 5297 · T572 · T349 ④), 33행(`HOLD`), 35행(`SEQUENCE` — 판 목록). 확인 길은 `docs/rules/workflow.md` "확인의 고르기".

## 목표와 범위

이번 작업으로 확인할 결과:

1. **실제 일정에 2막 5장이 선다**: `data/story/chapter_10.tres`(id `draft` · 「칙령의 초안」 · `act = 2` · 문 20 / 12 / 192 / 22 / 232 · `requires_knots ["letter", "inn", "leaflet"]` · `min_knots 3` · 다시 청함 없음). 화면의 이름 "2막 5장". 9장 끝 뒤 폐점 카드에 다음 장 진행 줄이 선다(BACKLOG 115-3 닫음).
2. **손 여섯이 띠 안에서 10장을 연다**: always · declinekey · half · halfb는 232 앞(`walkvia` 문 — 2773), fail · failhurt는 232(늦어도 — 2959와 같은 꼴). 6~9장 줄 · 막 1 줄 · `walkknot`은 118 앞과 같다.
3. **10장 사연이 9장의 끝으로 갈린다**: 열쇠 사연의 둘째 문단이 갈래 둘(`settled` — 9장 해냄 / `base` — 그 밖).
4. **니노 S2와 디아만테의 놀라움이 선다**: 열쇠 사연에서 니노가 칙령 초안을 베끼는 필경사로 오고, 10장 해낸 끝 · 못 해낸 끝 글과 열쇠의 해냄 · 못 해냄 한마디에서 디아만테가 판을 산 쪽의 셈이 니노의 장부와 어긋난 것을 보고 판값을 돌려주며 진 쪽 줄 곁에 제 이름을 적는다(복선 — 7장 끝 글). 9장 뒤 소식이 디아만테의 S0 · S1(다른 도시 법정 · 건너옴)을 비친다.
5. **빈첸차가 10장 곁에 다시 선다**: 곁 `draft_oddone`(10장 첫날 + 2 — 늘 해냄 194일차 기대) 받아 주기 × 빈첸차 4단. 사연이 우고의 칼을 벽에 걸고 팔지 않는다를 말한다(노트 S2의 갈림 — "반만 판").
6. **봇 띠**: 열쇠 차례(몸통 스침 → 다리 유효타) × 디아만테 끝 단 — 아는 손 · 모르는 손(다리 먼저), 곁 받아 주기 × 빈첸차 4단(3074).
7. **9장 뒤 소식 넷**(니노 · 디아만테 · ㉢ 결과 · ㉣ 결과 — BACKLOG 111-3 · 115-3 닫음).
8. **창 181-210의 몫 2**: 늘 해냄 · 반반 · 반반b `walkratio2,<손>,181-210`이 9 → 11(열쇠 192 · 곁 194 — 3073).
9. **골든은 9장 뒤 첫 소식 날부터만 다르다**: `story_walk_500`은 `golden_day_diff -MinDay 172 -SkipFrame` OK(172 = 늘 해냄 9장 첫날 164 + 소식 ①의 8일), `story_walk_100` · `tale_walk_100` · `tale_walk_100_nostory` · OLD14 골든 SAME(`-SkipFrame` 견줌 — `story_walk_100`의 frame 칸은 장 상태 열이 열 칸 · 곁 이야기 목록에 `draft_oddone`으로 바뀌어 다시 쓴다, tech 비차단).
10. **장 밖은 그대로**: `scripts/` 0줄, 상대 파일 · 날 파일 0줄, 다른 의뢰 0줄. 이벤트 골든 72줄은 상대 파일이 그대로라 돌리지 않는다.

**범위 밖**: 10장 뒤 소식(10장이 마지막 장 — 121, BACKLOG 118-2), 오도네의 의뢰인 그림(118b), 로렌초 8단 까닭 한 문장(112-1 — 119 · 120), 빈첸차 2단 날(116-3), 판 S-L-6의 저장 날(123), 11장의 다시 청함 · 한도(121).

## 설계 결정

### 3068. 10장 열쇠 = 필경사 니노 · 차례(몸통 스침 → 다리 유효타) × 16 디아만테(끝 단) · 법정(**메인이 대신 고름** — 로드맵 82 · 85 · 313행, 2954, 검토 D1 (가))

- **조건이 차례인 까닭**: 판의 뜻이 "끝을 보지 않는 판의 예외 한 줄"이고, 판관이 보는 본보기는 절차다 — 먼저 몸통에 칼끝 한 번(물러설 틈을 줌), 그다음 다리에 한 줄(세우지 못하게만 — 목숨까지 가지 않는 결판). 필경사가 베끼는 조문의 차례를 칼로 옮긴 꼴이다. 2막 열쇠의 꼴이 몸통 유효타만(6장) → 받아 주기(7장) → 칼 든 팔 유효타만(8장) → 대련(9장) → **차례**(10장) → 무장 해제(11장)로 로드맵 85행 그대로이고 겹치지 않는다.
- **단계를 고른 까닭**(검토 D1의 ①~③):
  - ① 9장 곁 `rite_lamberto`(다리 스침 → 칼 든 팔 유효타 × 15) · `leaflet_2`(다리 → 몸통 × 12) · `lucia_remeasure`(칼 든 팔 스침 → 몸통 유효타 × 10)와 첫 단계가 다르다 — 실제 차례 판 열 가운데 첫 단계가 몸통인 판이 없다(근거 "조합"). `leaflet_2`의 거꾸로지만 손이 다르다: 몸통은 자세가 남은 상대에게 스치기만 하는 칸이고, 다리는 무너진 뒤 끝내는 칸이다.
  - ② T404(`chapter_tests.gd` `_combo_key` 587행 — 차례는 첫 단계 부위로 가름) · `stage6_tests.gd` `_w2_key` 231행(`s2`) · `sequel_tests.gd` 224행 · `chain_tests.gd` 473행의 열쇠에서 (`sequence_condition.gd`, 2, `opponent_16.tres`)는 0 — × 16의 차례 판이 없다(작업 0 ②가 다시 셈). 새 열쇠 하나라 `PAIRED`는 21줄 그대로.
  - ③ 조준 칸(`duel.md` 32행, 디아만테는 `aim_table` 없음): 173일차 `leandro_tally`는 몸통 유효타로 끝냄(중단 — 가운데 찌르기 · 반대쪽 베기), 183일차 `vineyard_1`은 칼 든 손 유효타로 끝냄(칼 쪽 상단). 192일차의 끝내는 칸은 **하단(다리)** 이라 둘 모두와 다르다. 첫 단계 몸통 스침은 173과 같은 중단 칸이지만 끝내는 칸이 아니고, 자세가 남은 동안 아래 줄을 먼저 스치면 어김(−25)이라 "회수에 몸통 가운데 한 대"가 그대로 통하지 않는다(D1이 짚은 것). 6장 열쇠(몸통 유효타만 × 05)와도 꼴 · 상대 · 날(80 → 192)이 다르다.
- **"다른 데는 스치지도"를 쓰지 않은 까닭**: `SequenceCondition.walk`는 다른 부위의 스침을 세지 않고 유효타만 −30으로 센다(근거 "차례에서 읽은 것"). 금하지 않는 것을 사연이 금하면 5297(사연만으로 조건을 전부 — 없는 조건을 말하지 않음)에 어긋나므로 "다른 데를 깊이 베도 흠"(`rite_lamberto`의 "다른 데를 깊이 베면 그것도 흠"의 꼴)으로 쓴다. T514 ③의 스침 낱말은 "다리를 먼저 스쳐도"(뒤 단계를 먼저 스침 = 어김)가 채운다.
- **버린 것**: 몸통 스침도(v1 — 검토 D1: 173 · 183일차 디아만테 판과 부위 · 꼴이 겹침), 받아 주기(7장 열쇠 × 같은 상대 — 313행이 금함), 대련(9장 열쇠), 칼 든 팔 단계(8장 열쇠의 부위 · `lucia_remeasure`의 첫 단계 · `rite_lamberto`의 끝 단계), 칼 든 손 단계(183일차 `vineyard_1`의 부위), 다리 첫 단계(`rite_lamberto` · `leaflet_2`와 같은 첫 단계), 머리 단계(머리 지키기로 빈틈이 좁아 끝 단 디아만테에 봇 띠가 서기 어렵다), 단계 셋(갈래 문단까지 280자 안에 자리가 없다).
- `data/commissions/story/draft_nino.tres`: 「필경사 니노」 · `SequenceCondition`(단계 둘 — `part = 2`(몸통) · `need_hit` 거짓 / `part = 5`(다리) · `need_hit = true`, 감점 칸은 기본값 25 · 50 · 30 그대로 — T526 ②, `rite_lamberto.tres`의 서브 자원 꼴) × `opponent_16` · `court`, 자세 칸 **7 · 3**(3074의 사다리가 고칠 수 있음), 보수 55 · 팁 25, 평판 `{"accept": 1, "success": 3, "fail": -1, "win": 1}`, `haggle_min_stars = 0`(흥정 대답 없음), 그림 `res://assets/art/clients/nino.png`, 결투 곡 `mus_duel_grave`(T6173 `grave` 목록에 한 줄), 플래그 넷 빔 · 짝 없음 · 덤 없음. 이야기 `data/tales/draft_nino.tres` — `decline_returns` 2 · `decline_wait_days` 2 · `chapter_wait_days` 0 · `until_day` 0(`rite_anselmo`의 칸).
- 사연은 열쇠 한 문단(디아만테 귀띔은 끝 문장 — `purse_nella`와 같은 말) + 갈래 문단. 한 문단 안에 조건의 말이 다 든다(먼저 · 그다음 · 몸통 · 다리에 · 스쳐도 · 깊이 — 5297 · T572 · T514 ③). 갈래 있는 장 열쇠는 한 문단이어야 해서(`story_text.gd` 360행) T514 ③의 "둘째 문단"을 이때는 그 한 문단으로 읽게 고친다(3076).
- **니노의 4장**: 사연은 4장의 끝(놓아 줌 / 말없이 / 거절)을 말하지 않는다 — 셋 모두에게 참인 글(필경사 · 초안 · 장부). 4장을 거절한 손에게도 선다(알림 ③).
- **판의 뜻과 놀라움**: 판관이 고른 본보기는 니노가 베낀 다툼 — 갚은 빚을 또 청받은 사람의 판이고, 청한 쪽이 디아만테를 샀다. 청받은 쪽의 칼값은 니노가 낸다(사연 — "청받은 쪽"으로 써서 니노가 디아만테의 값을 내는 것으로 읽히지 않게, design 비차단). 판이 끝나면 니노의 장부에서 판을 산 쪽의 셈이 어긋난 것이 드러나고, 디아만테가 판값을 돌려주며 진 쪽 줄 곁에 제 이름을 적는다(해낸 끝 — 진 쪽은 그녀 / 못 해낸 끝 — 진 쪽은 이 가게의 손님. 두 끝 모두 놀라움, 거절한 끝은 판이 서지 않아 없음). 해냄 · 못 해냄 한마디가 같은 일을 니노의 입으로 말한다.
- 되돌리기: 쉽다 — 의뢰 한 파일의 조건 서브 자원 · 사연 한 문단 · 한마디 셋, `swap_tests.gd` 두 줄, T490 세 줄, T472 ③ ④. T514 ③의 한 문단 읽기는 차례 판이 아니면 쓰이지 않아 두어도 된다.

### 3069. 10장 데이터와 일정(**메인이 대신 고름**)

- `data/story/chapter_10.tres`(`chapter_09.tres`의 꼴): `id = &"draft"`, `title = "칙령의 초안"`, `key_tale = &"draft_nino"`, `side_tales = [&"draft_oddone"]`, 문 칸 20 · 12 · 192 · 22 · 232(`ACT2_GATES` ch10 그대로), `min_knots = 3` · `requires_knots = [&"letter", &"inn", &"leaflet"]`(2773 — ㉢ `leaflet` 171과 192 사이 21일 틈. ㉣ `marketday`(168)는 11장의 몫으로 둔다 — 2773 279행), `requires_flags` 빔, `retry_limit = 0`, `act = 2`.
- 갈래 둘(첫 맞음): `settled`(`after_chapter = &"rite"` · `after_end = "kept"` · `requires_flags` 빔) → `base`(입력 없음). 로드맵 82행 "9장 끝" 그대로. `base`는 9장 못 해냄(판관이 초안을 다시 펼침) · 거절(끝 칸을 비워 둠) 둘 모두에게 참인 글이다.
- 증인 줄 둘(2779 · 2806 — 끝마다 둘 이하, 둘 다 `ends = ["kept", "failed"]`): ① 넬라(표시 `story.end.purse.kept` — 7장 해낸 손, 디아만테를 받아 준 판의 의뢰인) ② 모데스토(표시 `leaflet_kept` — `chains/leaflet_4.tres`의 `success_flags`, ㉢ 끝 판에서 디아만테의 칼을 떨군 손). 둘 다 디아만테를 겪은 사람이다. `cameo_problems` ②를 지나는지 작업 0 ④가 본다 — 앞 장의 끝 표시가 "바로 앞 장"만 받으면 ①을 빼고 증인 줄 하나로 간다(메인이 고르고 보고서에 적음, 계획 버전은 올리지 않음).
- 일정: `data/day_schedule.tres`의 `chapters` 끝에 10장, `tales`에 두 이야기를 `rite_lamberto` 바로 뒤에, `news`에 소식 넷(3072)을 `bastiano_yard` 뒤에, `load_steps` +7(379 → 386 — 작업 0 ⑤가 실제 수를 셈). 1행은 `load_steps=NNN format=3`처럼 띄어 쓴다(110 R8).
- 되돌리기: 쉽다(새 파일 아홉 · 일정 일곱 줄).

### 3070. 곁 = 부두 짐꾼 오도네(새 의뢰인) · 받아 주기(여섯) × 18 빈첸차 · 뒷골목(**메인이 대신 고름** — 노트 빈첸차 630, `ferry_4` 한마디)

- **판의 뜻**: ㉥ 끝 판(187)에서 빈첸차가 "첫 피 판 하나는 이리 보내겠다"고 했다. 짐삯을 떼먹은 큰 배 쪽이 항구 의뢰소에 판을 맡기자, 빈첸차는 제가 그쪽 칼로 서고 맞은편 짐꾼의 판을 이 가게로 넘긴다 — 간판에서 "끝까지"를 지운 뒤 첫 판을 남의 가게와 서 보는 것(노트 속의 필요 — 첫 피로 간판을 바꿔도 손님이 오는지). 둘째 문단 끝이 "가게 벽엔 순례길 용병이 맡긴 칼이 걸렸는데, 큰 배가 값을 불러도 안 판답디다"로 노트 S2의 갈림(우고의 칼을 벽에 걸고 팔지 않음)을 세운다 — 우고가 칼을 맡긴 것은 `ferry_3`의 도시 일이라 ㉥을 돌려보낸 손에게도 들은 말로 참이다.
- **조건이 받아 주기인 까닭**: 빈첸차는 들이받아 붙고 붙은 채 버티는 손을 누르는 칼이라, "몇 번 받아 낸 다음에 이겨라"가 그녀의 칼을 가장 많이 보게 한다. 부두의 셈("먼저 칼을 대면 겁쟁이 칼")이 먼저 댄 칼의 감점이다. 버린 것 — 첫 피(`ferry_1`과 같은 조합 — 둘이 되어 `PAIRED` · 결정이 늘고 같은 상대의 첫 판과 같은 꼴), 차례(열쇠와 같은 꼴), 무장 해제(11장 열쇠의 꼴을 28일 앞에서 씀), 대련(9장 열쇠). 2954 ④ 받아 주기 하나 이상을 2막 뒤 판에 한 번 더 채운다. 조합 (받아 주기, 18)은 0.
- **의뢰인이 새 사람인 까닭**: 카탈도(㉥ 의뢰인)는 ㉥을 돌려보낸 손에게 "거절하면 다시 오지 않는다"(이야기 손님 규칙)에 걸리고, 빈첸차를 의뢰인으로 세우면 상대가 없다(그녀가 제 판의 칼로 선다). 오도네는 부두 사람으로 이 판에서만 선다(2960 — 새 이름 둘까지). 처음 서는 날 194 ≥ 장 `min_day` 192(T407 ③).
- `data/commissions/story/draft_oddone.tres`: 「부두 짐꾼 오도네」 · `HoldCondition`(`blocks_needed = 6` · `early_touch_penalty = 35` · `early_hint = "아직이오"` · `ready_text = "이제 치시오"` — `purse_nella.tres`의 서브 자원 꼴) × `opponent_18` · `alley`(`ferry_1`과 같은 무대), 자세 칸 7 · 3, 보수 50 · 팁 20, 평판 `{"accept": 0, "success": 2, "fail": -1, "win": 1}`, `haggle_min_stars = 2` · 흥정 대답 둘, **그림 없음**(`client_portrait` 줄과 그 ext_resource 없음 — 알림 ②), 결투 곡 없음, 플래그 넷 빔 · 짝 없음 · 덤 없음. 이야기 `data/tales/draft_oddone.tres` — `chapter_wait_days` 2 · `decline_returns` 0(`rite_lamberto`의 칸).
- 단: 늘 해냄 194일차 빈첸차 **4단**(192부터 — 116-3이 2단을 168로 옮겨도 그대로).
- 되돌리기: 쉽다(의뢰 · 이야기 한 벌, 장 한 줄). 그림이 들면 의뢰 한 칸 · 표 두 줄.

### 3071. 10장 새 종류는 열쇠의 차례 하나, 두 판에 덤 · 시간 창 · 덧조건 0(**메인이 대신 고름** — 2954 ②, 3014의 꼴, 검토 D1)

- 까닭 ① 로드맵 82 · 85행이 이 장에 차례를 권했다. 115~ 판의 새 종류 몫은 11/36(31%)에서 12/38(32%)로 — 열쇠를 스침도로 두어도 11/38(29%)이라 둘 다 2954 ②의 2할 안팎을 이미 넘었고 차이가 작다(검토 D1). 곁은 새 종류를 더하지 않고 받아 주기로 둔다(2954 ④). ② 이야기 열쇠는 한 문단 + 갈래 문단(약 266자)이라 덧조건의 말 규칙(T523 ③ · T553 ⑤)과 덤 말풍선에 자리가 없다(3014 ③과 같음). ③ 곁의 받아 주기는 게이지 판이라 덧조건이 짝 표를 따라야 하는데(`commissions.md` 51~63행), 빈첸차를 잰 덧조건 봇이 없다. ④ 2954 ② "113a 종류를 2막 안에 둘 이상"은 이미 찼다.
- 넘김: 새 종류의 몫은 119(㉦ ㉧ — 연계 판은 두 문단)가 2954 ②의 2할 안팎으로 낮춘다(118 뒤 12/38).
- 되돌리기: 쉽다 — 곁에 덧조건을 얹으려면 `modifiers` 한 칸 · 둘째 문단 한 구절 · 그 종류의 표 한 줄.

### 3072. 9장 뒤 소식 넷(BACKLOG 115-3 · 111-3 — **메인이 대신 고름**)

- 10장이 들어 9장은 마지막 장이 아니다(`news_problems` ③ 밖). `wait_days`는 1~26이고 2 · 4(열쇠 `rite_anselmo`가 다시 오는 날)를 피한다. 날은 9장 첫날 + `wait_days`(늘 해냄 164 → 172 · 174 · 178 · 180, fail · failhurt 202 → 210 · 212 · 216 · 218 — 모두 10장 문 앞).
- ① `data/story/news/nino_pen.tres` — 니노 S2: 필경사 니노가 초안을 베끼다 예외 줄 앞에서 펜을 멈춤, `after_chapter = &"rite"` · `wait_days` 8 · `needs_end` "" · 표시 빔.
- ② `data/story/news/diamante_towns.tres` — 디아만테 S0 · S1: 초안이 먼저 붙은 도시들의 법정을 돌다 건너옴 · 판값은 누가 냈는지까지 적음(놀라움의 복선을 한 번 더), `wait_days` 10 · 표시 빔.
- ③ `data/story/news/leaflet_posted.tres` — ㉢ 결과: 모데스토의 이름 찍힌 낱장이 길목마다, `wait_days` 14 · `requires_flags ["leaflet_kept"]`.
- ④ `data/story/news/market_quiet.tres` — ㉣ 결과: 칼 구경 없는 장날이 섬 · 콘체타의 좌판, `wait_days` 16 · `requires_flags ["marketday_kept"]`.
- ③ ④는 두 매듭(171 · 168) 뒤의 날(늘 해냄 178 · 180)에 서고, 결과 표시가 없는 손은 소식이 없다(111 2912 — 못 해낸 끝은 연계 끝 판의 한마디가 이미 말했다). 표시가 데이터의 `success_flags`라 T411 ⑥을 그대로 지난다.
- 되돌리기: 쉽다(소식 네 파일 · 일정 네 줄).

### 3073. 날의 띠와 창 181-210의 몫 2(**메인이 대신 고름** — BACKLOG 117-1)

- 10장 첫날은 늘 해냄 192(= `min_day`, 9장 첫날 164 + 28 ≥ 뜸 22), 곁 194. 117이 비운 두 날 그대로다 — 117이 쓴 날(182 · 184 · 189 · 191 · 196 · 199 · 205)과 겹치지 않는다. 반반 · 반반b · 열쇠 거절도 192~200 안을 기대한다(문 — 매듭 셋은 171일차까지 모든 손이 맺음).
- 몫: 열쇠와 곁이 모두 창 181-210 안이라 늘 해냄 · 반반 · 반반b `walkratio2`가 9 → **11**(12%). 남은 7은 119(BACKLOG 117-1). 열쇠 거절 손은 열쇠를 받지 않으니 곁만 센다(10). 못 해냄 · 다친 손은 10장이 232라 이 창에 0.
- 9장 끝 → 10장 첫날: 늘 해냄 164(해냄) → 192, 28일. 2막 끝 띠(2163 — 220~240)는 121이 본다(`bandact` 막 2 끝 줄의 EARLY는 무시 — 로드맵 245행).
- 되돌리기: 쉽다 — 곁의 `chapter_wait_days` 하나.

### 3074. 봇 띠와 사다리(**메인이 대신 고름** — 2851 · 2909 · 3017의 꼴)

- **봇 단계 넷**(`tests/verify.ps1` — 머리 주석 한 줄 · `-Stats` 단계 목록 · 단계 → 스크립트 표 `run_duel_stats.ps1` · `$extra`의 네 곳 + 출력 거름):
  - `draft10`(아는 손) = `-Commission res://data/commissions/story/draft_nino.tres -Opening 3 -Nine -Runs 60 -Habits -Tier <끝 단> -Counter thrust -Finisher low` · 거름 `^(stat|score|habit),` — 서 있는 상대에게는 가운데 중단(몸통)으로 받아치고, 무너지면 아래 줄(다리)로 끝낸다(`lace1` · `r10aseq`의 `-Finisher low` 꼴)
  - `draft10wrong`(모르는 손 — 다리 먼저) = `draft10`에서 `-Counter low` · 거름 `^(stat|score),` — 서 있는 상대의 다리를 스쳐 어김이 쌓이고 몸통 단계를 건너뛴다
  - `draft10side` = `-Commission res://data/commissions/story/draft_oddone.tres -Opening 3 -Nine -Runs 60 -Habits -Tier 4 -Patient` · 거름 `^(stat|score|hold|habit),`
  - `draft10rash` = `draft10side`에서 `-Patient`를 뺌 · 거름 `^(stat|score|hold),`
- **띠**(60판): (가) `draft10` 평균 35~150초 · 시간 초과 6판 이하 · 평균 점수 75 이상 · 100점 30판 이상 (가') `draft10wrong`은 보고만 — 평균 점수가 `draft10`보다 25 이상 낮으면(차례의 벌이 섬) 그대로, 아니면 위험 R2로 적고 판 S-L-6 덧물음 (나) `draft10side` 평균 35~150초 · 시간 초과 6판 이하 · 100점 45판 이상 · `hold,`의 받아냄을 다 채운 판 54 이상 (다) `draft10rash`는 보고만 — 평균 점수가 `draft10side`보다 낮으면(먼저 댄 칼의 벌이 섬) 그대로, 아니면 위험 R3으로 적는다.
- **사다리**(최대 두 걸음, 한 걸음마다 그 판의 단계를 다시): 열쇠 — (가)의 길이 · 점수가 모자라면 자세 7 → 6, 그래도면 회복 3 → 2 / 평균 35초 아래면 7 → 8 한 걸음만(단계 · 부위는 사다리로 바꾸지 않는다). 곁 — (나)가 모자라면 `blocks_needed` 6 → 5, 그래도면 자세 7 → 6 / 평균 35초 아래면 6 → 7 한 걸음만. **`blocks_needed`를 옮기면 둘째 문단의 "여섯 번"도 같은 우리말 수로 고친다**(T572 수 묶음). 두 걸음 뒤에도 띠 밖이면 값을 두고 BACKLOG 118-3 · 판 S-L-6 덧물음으로(멈추지 않음).
- 봇 단계는 `impact.psd1`에 넣지 않는다(장 열쇠 봇 단계의 관례).

### 3075. UI 장 셋(**메인이 대신 고름** — 2910 · 3018의 꼴)

- 새 장 셋(`tests/ui_shots.gd`의 9장 열 꼴 그대로): `counter-ch10-key`(10장 첫날 카운터 — 꼬리표 " · 이야기 2막 5장", 갈래 `base`의 둘째 문단 — 두 갈래 가운데 긴 쪽), `closing-ch10-open`(10장이 열린 폐점 191일차 — 머리 "이야기 — 2막 5장 「칙령의 초안」"), `closing-ch10-kept`(10장 해낸 끝 — 끝 글 + 증인 줄 둘). 글이 잘리면 `push_error`(storyfit 접두에 `closing-ch10-`). `run_ui_shots.ps1` `$count` 189 → **192**, check의 UI 묶음 199 → 202.
- 앞 장 표시 `_ch10_prior_flags()` = `_ch9_prior_flags()` + 9장 열림(`StoryLine.open_flag(CH9_ID, CH9_FIRST_DAY, "base")`) · 9장 해냄(`StoryLine.done_flag(CH9_ID, CH9_FIRST_DAY, "kept", CH9_OPEN_DONE + 1)`) · `story.end.rite.kept` · `knot.leaflet` · `leaflet_kept` · `story.end.purse.kept`(사슬에 이미 있으면 더하지 않음 — 작업 0 ④). 갈래는 `open_flag(CH10_ID, …, "base")`가 굳힌다. `CH10_FIRST_DAY = 192`, `CH10_OPEN_DONE = CH9_OPEN_DONE + 1 + 12`.
- 9장 장(`closing-ch9-kept`)에 다음 장 진행 줄이 서는 DIFF는 C1에서 받는다(작업 0 ④가 이름을 적음).

### 3076. 테스트 하나를 새로, 커밋 셋(**메인이 대신 고름**)

- **T472**(`tests/chapter_tests.gd`, T470의 꼴 — 목록의 T470 줄 뒤, 상수 `DRAFT_*`): 10장 데이터 — ① 장(id · 제목 · 열쇠 · 곁 하나 · `act` 2 · `retry_limit` 0 · 문 칸 · `min_knots` 3 · `requires_knots == ["letter", "inn", "leaflet"]` · `requires_flags` 빔 · 갈래 둘의 id · 입력(`settled` = `after_chapter` rite · `after_end` kept / `base` 빔)과 차례 · 끝 글 셋에 "판관"이 들고 "이레네"가 하나 이상 · `kept` · `failed` 끝 글에 "판값을 돌려주" · "제 이름" · 증인 줄 둘의 표시(`story.end.purse.kept` · `leaflet_kept` — 3069에서 하나로 줄었으면 그 하나)와 `ends` · `text_problems` 빔 · 아라비아 숫자 · 큰따옴표 없음) ② 이야기 칸(열쇠 2 · 2 · 0 · `until_day` 0, 곁 0 · 2) ③ 의뢰(열쇠 `SequenceCondition` 하나 · 단계 둘 = 몸통(`need_hit` 거짓) → 다리(`need_hit` 참) · 감점 25 · 50 · 30 · 자세(C2 뒤의 값 — 상수) · 16 · `court` · `nino.png` · `duel_music` grave · 플래그 넷 빔 · 짝 · 덤 · 덧조건 없음 / 곁 받아 주기 `blocks_needed`(C2 뒤의 값 — 상수) · 35 · 자세 · 18 · `alley` · 그림 없음 · 플래그 넷 빔 · 짝 · 덤 · 덧조건 없음) ④ 사연(열쇠 한 문단 · "초안" · "청받은 쪽" · "먼저" · "그다음" · "몸통" · "다리에" · "스쳐도" · "깊이" · 끝 문장에 "세 합" · 열쇠 + 가장 긴 갈래 280자 안 / 곁 두 문단 · 첫 문단에 "빈첸차" · 끝 문장에 "버티면" · 둘째 문단에 "받아" · "먼저 칼" · "안 판답디다") ⑤ 소식 넷(id · `after_chapter` rite · `wait_days` 8 · 10 · 14 · 16 · `needs_end` "" · ① ②의 표시 빔 · ③ `requires_flags == ["leaflet_kept"]` · ④ `requires_flags == ["marketday_kept"]` · ①에 "니노" · ②에 "디아만테" · ③에 "모데스토" · ④에 "콘체타") ⑥ 조합은 T404 꼴(둘까지).
- **T514 ③ 고침**(`tests/sequence_tests.gd` 173~174행, 한 줄): 사연이 한 문단뿐이면 그 문단에서 "먼저" · "그다음" · 스침 낱말을 본다(`var second: String = paragraphs[1] if paragraphs.size() >= 2 else paragraphs[0]` 꼴, 까닭 주석 한 줄 — "갈래 있는 장 열쇠는 한 문단(story_text.gd 360행 · 계획 118 3076)"). 두 문단인 판은 한 줄도 다르게 돌지 않는다. 임시가 아닌 결정이고 되돌리기 쉽다(한 줄) — 규칙 갈래의 테스트라 알릴 파일에 적는다. 다른 길(10장 갈래를 없애 열쇠를 두 문단으로)은 목표 3을 잃어 버렸다.
- 나머지는 기존 테스트의 표 · 단언 고침이다(작업 0 ③의 닫힌 목록).
- 커밋 셋: C1(데이터 · 소식 · 표 · T490 · 골든), C2(봇 띠 · 사다리 · T472 · UI 장), C3(문서).

## 글의 초안

구현자가 글자 그대로 넣는다. 길이는 손으로 센 어림이고 한도(`StoryText` — 제목 12 · 형편 40 · 사건 글 120 · 사연 280 · 문단 둘 · 소식 60 · 소식 id 24 · 증인 줄 60)와 T117 · T349 ④ · T572 · T472가 잰다. 넘치거나 걸리면 메인이 줄인다(뜻 · 귀띔 낱말 · 조건의 말(먼저 · 그다음 · 몸통 · 다리에 · 스쳐도 · 깊이 / 받아 · 여섯 번 · 먼저 칼) · 놀라움 구절은 남긴다). 니노는 "-요" 말씨(`scar_nino`), 오도네는 투박한 하오체. 지킬 것: 큰따옴표 · 아라비아 숫자 · 화면의 말 없음, 피를 그리지 않음, "위"는 이름 없이, 판관은 말 · 기록으로만, 디아만테 · 빈첸차는 누구에게 부림받지 않음(판값을 받는 칼일 뿐), 9장의 갈림을 갈래 밖에서 단정하지 않음, 니노의 4장 끝을 말하지 않음.

**10장 `chapter_10.tres`**
- 제목: "칙령의 초안"
- 형편(약 27자): "법정 판관석 곁에 필경사의 책상이 하나 더 놓였다."
- 열림(약 55자): "문을 닫을 무렵, 필경실의 니노가 베끼던 초안 한 장을 들고 왔다. 예외 한 줄에만 먹이 덜 말라 있었다."
- 해낸 끝(약 103자): "디아만테는 다리에 한 줄을 받고 칼을 내렸다. 판을 산 쪽의 셈이 니노의 장부와 어긋나자 판값을 돌려주고 진 쪽 줄 곁에 제 이름을 적었다. 판관 이레네는 예외 한 줄을 지우지 않았다."
- 못 해낸 끝(약 107자): "판은 디아만테의 셈대로 끝났다. 그런데 판을 산 쪽의 셈이 니노의 장부와 어긋나자, 그녀는 판값을 돌려주고 진 쪽 줄 곁에 제 이름을 적었다. 판관은 예외 한 줄 곁에 점 하나를 찍어 두었다."
- 거절한 끝(약 64자): "가게는 니노의 청을 돌려보냈다. 본보기 판은 서지 않았고, 판관 이레네는 초안의 예외 한 줄을 괄호로 묶어 두었다고 한다."
- 갈래 `settled`(`after_chapter` rite · `after_end` kept, 약 51자): "옛 절차의 끝 칸에도 결판이 적혔으니, 이 판까지 서면 판관도 그 한 줄을 못 지울 거예요."
- 갈래 `base`(약 52자): "옛 절차의 판엔 결판이 적히지 않았어요. 이 판마저 서지 않으면 그 한 줄은 초안에서 빠져요."
- 증인 줄 `story.end.purse.kept`(약 38자): "세탁부 넬라는 법정 뒤 계단에 앉아 디아만테의 합을 손가락으로 셌다."
- 증인 줄 `leaflet_kept`(약 41자): "인쇄공 모데스토는 법정 문간에 서서 판이 끝날 때까지 낱장에 찍을 글을 골랐다."

**열쇠 `draft_nino.tres`**(사연 한 문단, 약 212자 — 가장 긴 갈래 `base`를 끼워 약 266자)
- 사연: "니노예요. 칙령 초안을 베끼는 중이에요. 끝을 보지 않는 판의 예외 한 줄을, 판관이 본보기 판으로 본대요. 본보기는 갚은 빚을 또 청받은 사람의 다툼이고, 맞은편은 디아만테를 샀어요. 청받은 쪽 칼값은 제가 내요. 먼저 몸통에 칼끝 한 번, 그다음 다리에 한 줄이 결판이에요. 다리를 먼저 스쳐도, 다른 데를 깊이 베도 흠이에요. 그 여자는 칼이 세 합 내리 막히면 한 걸음 물러서며 낮게 벤대요."
- 해냄: "몸통에 칼끝, 그다음 다리에 한 줄. 본보기 그대로예요. 디아만테가 장부를 보더니 판값을 돌려줬어요. 약조한 값이에요."
- 돌려보냄: "알겠어요. 그 한 줄은 제 펜으로만 쥐고 있을게요."
- 못 해냄: "결판이 서지 않았어요. 그런데 디아만테가 장부를 보더니 판값을 돌려줬어요. 드릴 값은 없어요."
- 부분: "결판은 났는데 차례가 어긋났어요. 장부엔 그것까지 적혀요. 덜어 드릴게요."

**곁 `draft_oddone.tres`**(사연 두 문단, 약 234자)
- 첫 문단(귀띔은 끝 문장): "부두 짐꾼 오도네요. 짐삯을 떼먹은 큰 배 쪽이 항구 의뢰소에 판을 맡겼소. 빈첸차는 제가 그쪽 칼로 서고, 내 쪽 판은 이 가게로 넘겼소. 끝까지는 이제 안 받는다나. 그 여자는 붙어서 세 번 버티면 왼 위에서 크게 내리찍는다 하오."
- 둘째 문단: "그 여자 칼을 여섯 번 받아 낸 다음에 이겨 주시오. 먼저 칼을 대면 부두에선 겁쟁이 칼이라 하오. 가게 벽엔 순례길 용병이 맡긴 칼이 걸렸는데, 큰 배가 값을 불러도 안 판답디다."
- 해냄: "다 받아 내고 이겼소. 빈첸차가 웃으며 짐삯 셈을 받아 줍디다. 용병의 칼은 벽에 그대로 둔다더군."
- 돌려보냄: "알겠소. 짐삯은 내 등으로 지고 말지."
- 못 해냄: "졌소. 그래도 빈첸차는 끝까지는 안 갑디다. 값은 못 주오."
- 부분: "이기긴 했는데 먼저 댄 칼이 셈에 들었소. 덜겠소."
- 흥정 받음: "짐 한 짝 값을 더 얹으리다."
- 흥정 거절: "짐꾼 삯이 그뿐이오."

**소식**
- `nino_pen`(약 56자): "필경사 니노가 초안을 베끼다 한 줄 앞에서 펜을 멈췄다고 한다. 끝을 보지 않는 판의 예외 줄이라나."
- `diamante_towns`(약 56자): "대리 투사 디아만테는 초안이 먼저 붙은 도시들을 돌다 왔다고 한다. 판값은 누가 냈는지까지 적는다나."
- `leaflet_posted`(약 53자): "인쇄공 모데스토의 이름이 찍힌 낱장이 길목마다 붙었다고 한다. 판관석 앞 기둥에도 한 장이라나."
- `market_quiet`(약 47자): "광장 장날이 칼 구경 없이도 섰다고 한다. 노점상 콘체타의 좌판 앞 줄이 제일 길었다나."

## 작업 목록

구현은 Sonnet 구현자가 한다(묶음 하나에 새로 하나 — 경로 · 계획 버전 · 앞 묶음의 diff 요약을 넘긴다). 메인은 diff를 보고 `tests/check.ps1`을 전경으로 돈다. 골든 쓰기 · 봇 단계처럼 check 밖의 Godot 부름은 verifier(차례 `story118` — 메인이 먼저 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-096e2\tests\wait_turn.ps1 -Name story118 -MaxWaitSec 0`을 백그라운드로 걸어 TURN을 받고 같은 이름을 넘긴다, 끝나면 실패해도 `-Release`, 폴링 · `sleep` 금지, 출력은 스크래치패드의 UTF-8 파일, 스크립트는 `C:\godot\bravi-096e2\tests\…` 절대 경로). 눈 판정은 새 `sonnet` 하위 에이전트가 장 경로를 받아 판정 줄만 돌려준다(메인은 장을 Read하지 않는다).

- **확인 한 줄**: `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-096e2\tests\check.ps1 -Turn story118 -Budget 450`(작업 나무에서, 전경, timeout 600000). `CHECK: PARTIAL`이면 같은 명령을 다시. 기대 요약은 묶음마다 아래에.
- **구현자에게 줄 것**: 불러온 자원은 고치지 않는다. 새 이름은 Grep해 겹치지 않게. `.tres`의 `load_steps`와 ext_resource · sub_resource id를 맞추고 1행 띄어쓰기를 지킨다(`load_steps=NN format=3`). 새 파일은 본뜰 파일(아래)의 칸 차례를 따른다. 편집은 파일 하나 · 몇 줄씩 작게, Edit로 고친 뒤 다시 Read하지 않는다. 작업 나무는 세션 폴더 밖이라 고칠 범위를 먼저 한 번 Read한다. 떨어진 단언은 고치지 말고 보고한다. 글은 "글의 초안"을 글자 그대로. 찍는 줄(`walk,` · `digest,` · `walksum` · `stat,` 등)의 꼴은 바꾸지 않는다. 범위 밖은 고치지 않고 보고만. 30KB 넘는 파일(`tests/ui_shots.gd` · `tests/verify.ps1` · `tests/story_tests.gd` · `tests/chain_tests.gd` · `tests/chapter_tests.gd`)은 Grep으로 자리를 찾아 그 범위만 읽는다.

### 작업 0 — 바탕(메인)

| # | 할 일 | 결과 |
|---|---|---|
| ① | 작업 나무 `git status`가 깨끗하고 가지가 `story-118`(51833e6에서 냄)인지, 다른 가지 · 작업 폴더에 118의 진행분이 없는지(`git branch -a --list "*118*"`) 보고 바탕 커밋 `<B>`를 적는다 | `<B>` |
| ② | Grep(`docs/` 밖, `tests/golden/` 밖): 결정 3068~3076(`docs/DECISIONS.md`), `"T472"`, `draft_nino` · `draft_oddone` · `오도네` · `nino_pen` · `diamante_towns` · `leaflet_posted` · `market_quiet` · `draft10` · `counter-ch10-key` · `closing-ch10-open` · `closing-ch10-kept` · `CH10_ID` · `chapter_10`. **`"draft"`는 `tests/story_walk.gd` 795 · 885행의 `GATE_SETS` 문 세트 이름으로 이미 있다** — 장 id 표(`REAL_GATES` · `CHAPTER_IDS` 등)와 같은 사전을 쓰는 곳이 있는지 본다. 조합: `opponent_16`을 가리키는 의뢰 가운데 차례 판 0(첫 단계 몸통으로 가르는 T404 `_combo_key` · `_w2_key` · `sequel_tests.gd` 224 · `chain_tests.gd` 473의 열쇠 모두), 실제 차례 판 가운데 첫 단계 몸통 0, `opponent_18`을 가리키는 의뢰 가운데 받아 주기 0(계획을 쓸 때 셋 다 0) | 모두 0(문 세트 `"draft"`는 겹쳐도 다른 사전이면 그대로 — 같은 사전이면 멈추고 메인이 장 id를 고른다). 조합이 0이 아니면 멈추고 메인이 3068 · 3070을 다시 고른다 |
| ③ | 고칠 테스트의 닫힌 목록: Grep(`tests/*.gd` · `*.ps1` · `*.psd1`) `chapters.size() == 9` · `real.size() == 9` · `"rite"` · `rite_lamberto` · `rite_anselmo` · `REAL_ORDER` · `REAL_GATES` · `REAL_REQUIRES` · `KNOT_TARGET` · `CHAPTER_IDS` · `MIN_DAYS` · `MIN_DONES` · `PORTRAITS` · `NO_PORTRAIT` · `CROSSOVER` · `ROW_COUNT` · `== 231` · `grave` · `CH9_ID` · `2막 4장` · `purse_nella` · `ferry_1` · `opponent_16` · `opponent_18`(상대별 의뢰 목록 — 115의 `tenth_opponent_tests.gd` 138행 · `second_opponent_tests.gd` 154 · 186행 꼴). 115가 고친 자리(`story_tests.gd` 장 수 · `chapter_of` · `side_ids` · 1267~1272, `story_save.gd` 14 · 15 · 17, `long_frame_tests.gd` 179 · T418 · 235, `story_screen_tests.gd` T441, `counter_art_tests.gd`, `stage_tests.gd` 57, `audio_tests.gd` T6173, `score_script_tests.gd` 19 · 210행 뒤, `provoke_tests.gd` · `sequence_tests.gd` · `timed_tests.gd`의 의뢰 트리 수)를 이번 수로 다시 센다. T238의 `_recurring`(`story_tests.gd` 1000행 둘레)이 `draft_nino`(니노 · 디아만테) · `draft_oddone`(빈첸차)을 되풀이 이름으로 잡는지 본다(잡으면 `CROSSOVER` 줄이 C1b에 든다 — 115는 한 줄). T407 ③이 새 의뢰인 "오도네"의 첫 날을 장 `min_day` 뒤로 보는지 본다. T422~T425(인물 노트 · 자리 표)가 이름 있는 새 의뢰인에게 `characters.md`의 절을 요구하는지 본다 — 요구하면 C1에 `## oddone` 짧은 절(이름 · 겉의 바람 · 나오는 판 — 한 판의 의뢰인, 나머지 칸은 "한 판" 표기의 기존 꼴)과 `characters-audit.md` 한 줄을 메인이 더한다. `PAIRED`(`story_tables.gd`)는 새 조합이 둘 다 하나뿐이라 21줄 그대로임을 적는다. **차례 판이 닿는 표(v2)**: `R08F_SWAPPED` · `PLANNED_SWAPS`(`swap_tests.gd` 17 · 36행) · `INFO T527` · `INFO T514` · `SequenceCondition`(`tests/*.gd` — `pool_mod_tests.gd` 275 · `meter_mod_tests.gd` 78이 판 목록을 요구하는지) · `R09G_FILES` · `R11B_FILES`(T526 ①의 다른 표)를 Grep해 `draft_nino`가 들 자리를 닫힌 목록에 더한다. 16이 되풀이 상대가 아니라 `CROSSOVER` 줄은 기대하지 않는다(`story_tables.gd` 73행 — T238이 요구하면 그때 한 줄) | C1에서 고칠 줄의 닫힌 목록 · `CROSSOVER` 기대 · `PAIRED` 21줄 그대로 |
| ④ | UI: `ui_shots.gd`에서 실제 일정으로 9장 끝 뒤 상태를 짓는 장(`closing-ch9-*`)을 Grep해 10장이 들면 진행 줄이 서는 장을 센다. `_ch9_prior_flags` 사슬에 `story.end.purse.kept` · `knot.leaflet`이 있는지 본다(3075). `scripts/story/story_text.gd` 437~482(`cameo_problems` ②)가 "앞 장의 끝 표시"를 어느 장까지 받는지 읽어 3069의 증인 줄 ①(`story.end.purse.kept` — 7장)이 지나는지 정한다. 의뢰인 찍기(`run_client_shots.ps1`)가 그림 없는 의뢰를 어떻게 찍는지 본다(115와 같은 꼴) | C1 · C2 UI DIFF 기대의 장 이름 · 증인 줄 둘 / 하나 |
| ⑤ | 읽기: `data/day_schedule.tres`의 1행(`load_steps`), `s_ch09` · `t_rite_lamberto` · `n_bastiano_yard` 자리와 배열 세 줄의 끝. `data/opponents/opponent_16.tres`의 `tiers` 수(4 — 끝 단 5, `-Tier` 값). `tests/verify.ps1`의 `rite9` · `purse7` 네 곳(머리 39 · 41행 · 단계 목록 · 표 · `$extra` 418~428)과 거름(650~654행), 봇 단계만 돌리는 인자(`-Stats -StatsOnly -Only …` — 머리 주석에서 확인). 차례 판에서 봇의 `-Counter thrust`가 디아만테의 가운데 중단(몸통)에 닿고 `-Finisher low`가 아래 줄(다리)로 끝내는지(`run_duel_stats.ps1` 15 · 21행 · 봇 스크립트의 `counter` · `finisher` 자리 — 디아만테에 `aim_table`이 없음을 확인), `-Counter low`가 서 있는 상대의 다리를 스치는지(3074 `draft10wrong`). 다르면 3074의 인자를 메인이 고르고 보고서에 적는다(계획 버전은 올리지 않음). 머리 날 파일 · 꼬리 세트에서 192 · 194일차 목록에 `opponent_16` · `opponent_18`이 서는지(`walk,always,192` · `194` 줄은 C1 W에서 다시 봄) | 3069 · 3072의 자리, C2의 명령, R6 어림 |
| ⑥ | `tests/impact.psd1`: 새 데이터 파일(`chapter_10` · `tales/draft_*` · `commissions/story/draft_*` · `news/nino_pen` · `diamante_towns` · `leaflet_posted` · `market_quiet`)이 기존 글롭 · 접두로 고르는 단계(장 · 걷기 골든 · UI 장)와 `chapter_tests.gd`의 조각. 115는 0줄이었다. 새 차례 의뢰가 `swap_tests.gd`(T526 · T527) · `sequence_tests.gd`(T514)를 고르는지도 본다(C1b가 두 파일을 고치니 C1 check는 어차피 돈다 — C2 · C3의 check에서도 고르는지가 쟁점) | C1 · C2의 `impact.psd1` 줄(0이면 0) |

### C1 — 10장 데이터 · 소식 · 표 · T490 · 골든(구현자 A + 구현자 B + verifier)

| # | 누가 | 파일 | 할 일 |
|---|---|---|---|
| C1a | 구현자 A | `data/story/chapter_10.tres`(새 — `chapter_09.tres`의 꼴, 갈래 `settled` · `base`, 증인 줄은 작업 0 ④의 수) · `data/tales/draft_nino.tres` · `data/tales/draft_oddone.tres`(새 — `rite_anselmo.tres` · `rite_lamberto.tres`의 꼴) · `data/commissions/story/draft_nino.tres`(새 — `rite_anselmo.tres`의 칸 차례에 조건 서브 자원은 `story/rite_lamberto.tres`의 `SequenceCondition` · `SequenceStep` 둘(첫 단계 `part = 2`, 끝 단계 `part = 5` · `need_hit = true`, 감점 칸 줄 없음 = 기본값), 상대 `opponent_16` · 무대 `court` · 그림 `nino.png` — `load_steps`는 ext · sub 수로 다시 셈) · `data/commissions/story/draft_oddone.tres`(새 — `rite_lamberto.tres`의 칸 차례(흥정 대답)에 조건 서브 자원은 `story/purse_nella.tres`의 `HoldCondition`, 상대 `opponent_18` · 무대 `alley`, **`client_portrait` 줄과 그 ext_resource 없음** · `sets_flags` 없음) · `data/story/news/nino_pen.tres` · `diamante_towns.tres` · `leaflet_posted.tres` · `market_quiet.tres`(새 — `bastiano_copy.tres`의 꼴, ③ ④는 `requires_flags` 한 칸) · `data/day_schedule.tres`(장 한 줄 · 이야기 두 줄 · 소식 네 줄 · 배열 셋 · `load_steps` +7 · 1행 띄어쓰기) | 3068~3070 · 3072의 칸, "글의 초안" |
| C1b | 구현자 B(새로) | `tests/story_save.gd`(`CHAPTER_IDS`에 `"draft"` · `MIN_DAYS` 192 · `MIN_DONES` 12) · `tests/story_tests.gd`(장 열 · `chapters[9].id == &"draft"` · `chapter_of` 두 줄 · `side_ids`에 `draft_oddone` · `REAL_GATES` `"draft": [20, 12, 192, 22, 232, 3],  # 계획 118 3069: 2막 5장` · `REAL_REQUIRES` `"draft": ["letter", "inn", "leaflet"]` · `KNOT_TARGET` `"draft": 3` · `REAL_ORDER`) · `tests/long_frame_tests.gd`(179 `== 10` · T418에 `chapter_tag(9, real) == " · 이야기 2막 5장"` 한 줄 · 235 목록에 `"draft"`) · `tests/story_screen_tests.gd`(T441 `"draft"` 두 줄 — `"rite"`의 꼴) · `tests/counter_art_tests.gd`(`PORTRAITS`에 `draft_nino.tres` → `nino.png`, `NO_PORTRAIT`에 `draft_oddone.tres`) · `tests/stage_tests.gd`(표에 `draft_nino` → `court` · `draft_oddone` → `alley`) · 상대별 의뢰 목록(작업 0 ③이 찾은 16 · 18의 줄) · `tests/audio_tests.gd`(T6173 `grave`에 `draft_nino.tres` 한 줄) · `tests/score_script_tests.gd`(T490 다섯 줄 · `ROW_COUNT` 363 → 368) · `tests/swap_tests.gd`(`PLANNED_SWAPS`에 `"draft_nino": {"kind": "seq", "steps": [[PART.TORSO, false], [PART.LEGS, true]]}` 한 줄 · `R08F_SWAPPED` 끝에 `"draft_nino"` · 35행 주석 끝에 "118의 draft_nino(3068)가 열일곱.") · `tests/sequence_tests.gd`(T514 ③ 한 문단 읽기 — 3076) · 의뢰 트리 231 → 233(셋) · `tests/story_tables.gd`(`CROSSOVER`는 T238이 요구할 때만 — 작업 0 ③) · `tests/impact.psd1`(작업 0 ⑥) · 작업 0 ③의 나머지 | 아래 T490 줄 |
| C1c | verifier | `tests/golden/` 넷 | 아래 "골든 다시 쓰기" |

- **T490 다섯 줄**(`score_script_tests.gd`의 `rite_lamberto` 둘째 줄 뒤. 주석 "118의 10장 의뢰 둘(결정 3068 · 3070): draft_nino는 rite_lamberto의 차례를 몸통 스침 → 다리 유효타로(뒤 단계를 먼저 스치면 -25 · 다른 곳 유효타 -30), draft_oddone은 purse_nella의 받아 주기(먼저 댄 칼 35)와 같은 대본 — 받아냄 여섯도 여덟 대본이 채운다."): `draft_nino` 해냄 `[_attack(4.0, AR.GRAZE, PART.TORSO), _attack(8.0, AR.HIT, PART.LEGS)]` · `win` → 100 · "다리 먼저" `[_attack(4.0, AR.GRAZE, PART.LEGS), _attack(8.0, AR.GRAZE, PART.TORSO), _attack(12.0, AR.HIT, PART.LEGS)]` · `win` → 75 · "다른 데 깊이" `[_attack(4.0, AR.GRAZE, PART.TORSO), _attack(8.0, AR.HIT, PART.SWORD_ARM), _attack(12.0, AR.HIT, PART.LEGS)]` · `win` → 70(`_row`의 칸은 `rite_lamberto` 줄 그대로) / `draft_oddone` 해냄 `held` · `win` → 100 · 실수 `rash` · `win` → 65(`purse_nella` 줄과 같은 이름). 띠가 다르면 구현자는 고치지 말고 보고한다.
- **먼저 check**(골든 쓰기 전): 확인 한 줄 → 기대는 걷기 골든 단계만 DIFF, 나머지 ALL PASS, UI는 작업 0 ④의 장만 DIFF. 다른 것이 떨어지면 C1b를 고친다(T572 · T349 ④ · T117이 떨어지면 글 — 메인이 "글의 초안"을 줄이거나 고치고 계획 버전은 올리지 않고 보고서에 적는다).
- **골든 다시 쓰기**(verifier, 한 번에 하나, 모두 `C:\godot\bravi-096e2\tests\` 절대 경로): ⓐ `tests\golden\`의 `story_walk_100.txt` · `tale_walk_100.txt` · `tale_walk_100_nostory.txt` · `story_walk_500.txt`를 스크래치패드 `gold118\before\`에 베낌 ⓑ `run_story_walk.ps1 -Mode base -WriteGolden` ⓒ `-Mode base -NoStory -WriteGolden` ⓓ `-Mode base -Hands always -WriteGolden` ⓔ `-Mode base -Long -Hands always -WriteGolden` ⓕ `golden_day_diff.ps1 -Before <스크래치패드>\gold118\before -After C:\godot\bravi-096e2\tests\golden -MinDay 172 -SkipFrame` → `golddays` 줄 넷과 `RESULT` 줄. 기대: `tale_walk_100` · `tale_walk_100_nostory` · `story_walk_100` SAME, `story_walk_500`은 172일차 앞 다름 0(frame 칸 밖 — 9장 끝 카드의 진행 줄은 frame 칸). **172일차 앞에서 frame 칸 밖이 다르면** 멈추고 메인이 까닭을 찾는다(소식의 날 · 일정 자리 — 위험 R4). 보고에 `story_walk_500`의 바뀐 날 범위(첫 · 끝 다름 날)를 적는다.
- **확인**: 확인 한 줄에 `-Long`을 더해 한 번 → `CHECK: OK`. 기대: tests 수 그대로(496) ALL PASS, `INFO T441`의 증인 줄 장마다 끝에 하나 더, `INFO T424`에 nino · diamante · vincenza · nella · modesto · concetta · irene 판 수가 늚, `INFO T404` 둘인 열쇠 21(바탕과 같음), `INFO T527` 16 → 17판 · `INFO T514` 차례 판 +1, 걷기 골든 넷 SAME, OLD14 골든 SAME, UI DIFF는 작업 0 ④의 장뿐(받음), `storylong` 로그를 메인이 W에 쓴다. `git diff --stat <B> -- scripts/ data/opponents/ data/days/` → 빈다. 커밋 C1(골든 넷 포함).

**W — 걷기**(메인, C1 확인의 `-Long` `storylong` 로그에서 줄 읽기만 — 다시 돌리지 않는다):

| 줄 | 판정 |
|---|---|
| `walkchap` · `walksum`의 손마다 10장(`draft`) 첫날 · `walkvia` | 기대 always · declinekey · half · halfb 192~200 · 문(`gates`) — 232(늦어도) 앞(목표 2), fail · failhurt 232 · `latest`(2959 꼴). 늘 해냄 · 반반이 232로 열면 위험 R1 |
| `bandact,<손>,2,…` · `bandact,<손>,1,…` · `bandend` · `ending=` · `ch5=` · 6~9장 첫날 · 앞 장 곁 첫날 · `walkknot` | 118 앞과 같음. 막 2 끝 줄의 `EARLY`는 무시 |
| `walksum`의 `sides=`의 `draft_oddone:<첫날>/…` | 손마다 10장 첫날 + 2(늘 해냄 194) |
| `walkratio2,<손>,181-210` · `walkgap2,<손>,181-210` | 늘 해냄 · 반반 · 반반b 9 → 11/90(3073), 열쇠 거절 +1, 못 해냄 · 다친 손 그대로. `walkgap2` 5 이하. 다르면 까닭을 적음(막지 않음 — 몫은 119가 이어 받음) |
| `walk,always,192` · `walk,always,194`의 목록 | 꼬리 판에 `opponent_16`(192) · `opponent_18`(194)가 서면 R6으로 적음(막지 않음) |
| `walkfoeweek2` · `walkratio2`의 다른 창 | 보고만 |

### C2 — 봇 띠 · T472 · UI 장 셋(구현자 C + verifier + 구현자 D)

| # | 누가 | 파일 | 할 일 |
|---|---|---|---|
| ① | 구현자 C(새로) | `tests/verify.ps1` | 3074 — 단계 넷 `draft10` · `draft10wrong` · `draft10side` · `draft10rash`를 네 곳(머리 주석 한 줄(ASCII, 39행 꼴 — "plan 118 decision 3074; draft_nino.tres sequence torso graze then legs hit vs Diamante last tier, -Counter thrust -Finisher low, wrong = -Counter low; draft_oddone.tres hold vs Vincenza tier 4, side = -Patient, rash drops -Patient; opening 3, -Habits") · `-Stats` 단계 목록 · 단계 → 스크립트 표 `run_duel_stats.ps1` · `$extra` — `rite9wrong` 뒤, 주석 한 줄 "Plan 118 decision 3074")에, 출력 거름 넷(3074의 거름) |
| ② | verifier | — | `C:\godot\bravi-096e2\tests\verify.ps1 -Stats -StatsOnly -Only draft10,draft10wrong,draft10side,draft10rash`(작업 0 ⑤가 확인한 인자) → UTF-8 파일. 메인이 3074의 띠와 견준다 |
| ③ | 구현자 C(같은 호출 또는 새로 — 사다리를 밟을 때만) | `data/commissions/story/draft_nino.tres` · `draft_oddone.tres` | 3074 사다리 한 걸음(자세 칸 · `blocks_needed`만 — `blocks_needed`를 옮기면 곁 둘째 문단의 "여섯 번"을 같은 우리말 수로). 걸음마다 ②의 그 단계를 다시. 두 걸음 뒤에도 띠 밖이면 값을 두고 BACKLOG 118-3으로 |
| ④ | 구현자 D(새로 — ③ 뒤의 값 · C1 diff 요약을 넘긴다) | `tests/chapter_tests.gd` · `tests/impact.psd1`(작업 0 ⑥의 조각) | T472(3076) — 목록의 T470 줄 뒤에 한 줄, 상수 `DRAFT_*`(`RITE_*`의 꼴), ③의 값은 C2 ③ 뒤의 값 |
| ⑤ | 구현자 D(같은 호출) | `tests/ui_shots.gd` · `tests/run_ui_shots.ps1` · `tests/impact.psd1` | 3075의 새 장 셋 — 장 목록에 세 줄, 9장 열 뒤에 10장 열(`CH10_ID := "draft"` · `CH10_KEY_ID := &"draft_nino"` · `CH10_FIRST_DAY := 192` · `CH10_OPEN_DONE` · `_ch10_prior_flags` · `_ch10_day` — 갈래 `base`로 열림 · `_counter_ch10_key` · `_closing_ch10_open` · `_closing_ch10_kept` — 9장 열을 이름만 바꿔, 캐시 변수 `_ch10_scheds`는 `_ch9_scheds` 옆에), storyfit 접두에 `or shot.begins_with("closing-ch10-")`, `$count` 189 → 192와 머리 주석 한 줄, `impact.psd1`의 10장 파일 · 이야기 · 의뢰에 세 장 이름(작업 0 ⑥이 0줄이면 0) |

- **확인**: 확인 한 줄 → `CHECK: OK`. 기대: tests +1(497, T472) ALL PASS, 걷기 골든 SAME, UI 묶음 202장 · 오류 줄 0 · NEW 셋 · 기존 장 DIFF 0(C1에서 받음). verify.ps1이 Full 목록이라 넓게 돈다.
- **눈 판정**(새 `sonnet` — check의 UI 출력 폴더에서 새 장 셋): (가) `counter-ch10-key`의 꼬리표가 "이야기 2막 5장"이고 사연 둘째 문단(`base`)이 말풍선에서 잘리지 않음 (나) `closing-ch10-open`의 머리가 "2막 5장 「칙령의 초안」"이고 제목 · 열림 글이 잘리지 않음 (다) `closing-ch10-kept`에 끝 글과 증인 줄(넬라 · 모데스토)이 서고 겹치지 않음. 판정 줄만.
- 봇 띠 표(단계 · 단 · 자세 / 받아냄 · 평균 초 · 시간 초과 · 평균 점수 · 100점 판 · 0점 판 · 받아냄 다 찬 판 · 사다리 걸음)를 C3 보고서에. 커밋 C2.

### C3 — 문서(메인)

- `docs/DECISIONS.md` 3068~3076 한 줄씩(실행 줄: W의 손마다 10장 첫날 · 곁 첫날 · `walkvia` · `walkratio2` 181-210, 봇 띠 · 사다리 걸음, 증인 줄 수, `CROSSOVER` 줄, 골든 바뀐 날 범위).
- `docs/rules/commissions.md` 장의 손님 단락(115가 9장 구절을 넣은 자리)에 "실제 일정에 2막 5장(10장): 「칙령의 초안」 · id `draft` · `act = 2` · 열쇠 필경사 니노의 차례(몸통 스침 → 다리 유효타) × 디아만테(법정) · 곁 부두 짐꾼 오도네의 받아 주기(여섯) × 빈첸차(뒷골목 — 첫날 + 2, 새 의뢰인 · 그림은 118b 뒤) · 문 20 · 12 · 192 · 22 · 232 · 매듭 ㉠ ㉡ ㉢(`requires_knots ["letter", "inn", "leaflet"]` · `min_knots 3`) · 갈래 `settled` → `base` · 증인 줄 넬라 · 모데스토 · 9장 뒤 소식 넷". 35행 `SEQUENCE`의 판 목록(`rite_lamberto` 뒤)에 "10장 열쇠 `story/draft_nino`(몸통 스침 → 다리 유효타 × 16 — 계획 118, 갈래 있는 장 열쇠라 한 문단 · T514 ③)", 33행 `HOLD` 끝에 "10장 곁 `story/draft_oddone`(받아냄 여섯 × 18 — 계획 118)".
- `docs/story/characters.md`: `## nino` S2 → 〔판〕(10장 열쇠 · 소식 `nino_pen`), 나오는 판, `## diamante` S0 · S1 → 〔판〕(소식 `diamante_towns`), S2의 10장 → 〔판〕, 놀라움 → 〔판〕(10장 해낸 · 못 해낸 끝 글 · 열쇠 한마디), 나오는 판, `## vincenza` S2의 10장 → 〔판〕(곁 상대 · 둘째 문단 "안 판답디다"), 나오는 판, `## irene` S2에 10장 끝 글 한 줄, `## nella` · `## modesto` · `## concetta`(증인 줄 · 소식), 새 사람 오도네는 노트를 만들지 않는다(한 판의 의뢰인 — 2960, 노트의 `## 쓰임` 규칙을 확인해 이름 있는 의뢰인이 노트를 받아야 하면 짧은 줄 하나). 수는 C1 check의 `INFO T424`.
- `docs/story/characters-audit.md`: nino · diamante · vincenza · irene · nella · modesto · concetta 줄, 배정 줄 "118 — 끝".
- `docs/BACKLOG.md`: 115-3 닫음(10장이 들어 9장 끝 카드에 진행 줄 · 9장 뒤 소식 넷, 3072 · 3075), 111-3 닫음(`leaflet_posted` · `market_quiet`), 117-1에 "118이 2를 짐(11/90) — 119가 7", 118-1(오도네 의뢰인 그림 — 118b 합침 때 `draft_oddone.tres`의 `client_portrait` · `NO_PORTRAIT` → `PORTRAITS`, 3070), 118-2(10장이 마지막 장인 동안 10장 끝 뒤 카드에 다음 장 줄 · 소식이 없다 — 121이 닫음), 118-3(사다리가 두 걸음 뒤에도 띠 밖이면 — 없으면 줄 안 만듦), 118-4(192 · 194일차 꼬리에 같은 상대가 섰으면 — W, 없으면 안 만듦), 112-1에 "118은 로렌초를 세우지 않음 — 119 · 120".
- `docs/plans/097-act2-roadmap.md` 313행 118 줄에 "끝(…)" 한 구절(열쇠 차례(몸통 스침 → 다리 유효타) × 디아만테 3068 · 곁 받아 주기 × 빈첸차 · 오도네 3070 · 새 종류는 열쇠의 차례 하나 3071 · 소식 넷 3072 · 창 181-210 11/90 3073).
- `docs/HANDOFF_BOARDS.md`: 판 S-L-6 덧물음(115 · 117의 덧물음 뒤 다음 글자로) — 차례(몸통 스침 → 다리 유효타) × 디아만테 끝 단(10장 열쇠): 서 있는 상대의 몸통을 스친 뒤 무너지면 아래 줄로 끝내는 판이 173일차 몸통 유효타만 × 디아만테 · 183일차 칼 든 손 스침도 × 디아만테 · 7장 받아 주기 × 디아만테와 다르게 느껴지는가 · 그녀의 "낮게 벤다" 뒤에 다리를 먼저 스치는 실수가 잦은가 / 디아만테의 놀라움(판값을 돌려주고 진 쪽 줄에 제 이름)이 해낸 끝 · 못 해낸 끝에서 같아 "내 판이 상관없었다"로 읽히는가 — 갈림은 판관의 끝 줄(지우지 않음 / 점 하나)뿐이다(design 비차단) / 받아 주기 × 빈첸차 4단(10장 곁): 들이받기를 막고 붙은 채 버티는 손이 "받아 냄"으로 세어지는가 · 108일차 · 194일차 받아 주기 둘(넬라 × 디아만테 · 오도네 × 빈첸차)이 같은 판처럼 느껴지는가 · 디아만테의 놀라움(판값을 돌려줌)이 읽히는가.
- `docs/PROGRESS.md` 끝 · 보고서 `docs/reports/118-chapter10-draft.md`(check 요약 · 골든 날 견줌 · W 표 · 봇 띠 표 · UI 눈 판정 · 알림 ①~③ · "규칙 갈래에 알릴 파일" · "넘기는 것").
- `CLAUDE.md` 9장 진행 중 ① 줄에 "118(2막 5장 — 10장 `draft`, 디아만테의 놀라움 · 빈첸차 곁) 끝, 다음은 119".
- **번호가 바뀌는 커밋 앞**: `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-096e2\tests\check.ps1 -Turn story118 -Full -Long -Budget 450`을 OK까지(PARTIAL이면 다시). 그 뒤 `docs/HANDOFF.md` 1번 "다음은 119" 커밋, 멈춰 `/clear`를 청한다(CLAUDE.md 11장).

## 완료 기준

- 목표와 범위 1~10이 모두 확인됨: 끝의 `check.ps1 -Full -Long` `CHECK: OK`(tests 497 ALL PASS · 걷기 골든 넷 SAME · OLD14 SAME · UI 202장 DIFF 0), W 표의 판정이 모두 맞음(손 여섯 10장 첫날 띠 안 · 문 / 늦어도 · 6~9장 · 막 1 줄 그대로 · 늘 해냄 `walkratio2` 181-210이 11/90), C2 봇 띠가 맞거나 사다리 · BACKLOG 118-3으로 넘김, `golden_day_diff -MinDay 172 -SkipFrame`의 172일차 앞 다름 0, `git diff --stat <B> -- scripts/ data/opponents/ data/days/` 빈다.

## 위험

- **R1 — 10장이 늦어도로 열림**: 문 값은 098 시험용 10장과 같은 칸이고 매듭 셋은 171일차까지 모든 손이 맺는다. 해낸 수 12는 9장이 끝난 뒤 28일 안에 찬다(9장의 꼴). 늘 해냄 · 반반이 232로 열면 문 칸을 고치지 말고 멈춰 사용자에게(문 값은 098의 사용자 답).
- **R2 — 차례 × 디아만테 끝 단**: 첫 단계 몸통은 자세가 남은 상대에게 스치기만 하면 되어 쉽고, 판을 가르는 것은 무너진 뒤의 아래 줄과 "다리를 먼저 스치지 않기"다. 디아만테의 버릇(물러서며 낮게 벤다)을 막은 뒤 아래 줄로 받아치면 어김이라 모르는 손이 걸린다 — `draft10wrong`이 `draft10`보다 25 이상 낮지 않으면 벌이 서지 않는 것이니 보고서 · 판 S-L-6으로. 봇의 칸이 작업 0 ⑤와 다르면 메인이 인자를 고른다. 길이 · 점수는 3074의 사다리가 받는다.
- **R3 — 받아 주기 × 빈첸차**: 들이받기를 막으면 밀착으로 끌려가고, 붙은 뒤의 막기 · 밀려난 막기가 받아냄으로 세는지는 판정 그대로다(`HoldCondition.counted_blocks`). `draft10side`의 `hold,` 줄이 받아냄 다 찬 판을 보이고, 모자라면 `blocks_needed` 사다리. `draft10rash`가 `draft10side`보다 점수가 높거나 같으면(먼저 댄 칼이 안 남) 보고에 적고 판 S-L-6 덧물음으로.
- **R4 — 9장 창에 새는 판**: 새 이야기 둘은 장 이야기라 10장 전에는 서지 않는다. 소식 ①은 9장 첫날 + 8(늘 해냄 172) — 그 앞에서 골든이 frame 칸 밖으로 다르면 일정 자리(작업 0 ⑤)나 소식 칸을 의심한다.
- **R5 — 글자 수 · 낱말 표**: 열쇠 + `base`가 약 266자(어림 — 280에 여유 14). T572(몸통 · 다리에 · 먼저 · 그다음 / 받아 · 여섯 번 · 먼저 칼) · T514 ③(먼저 · 그다음 · 스쳐도)이나 T349 ④가 걸리거나 넘치면 메인이 글만 고친다(조건 · 귀띔 낱말은 남기고, 줄일 곳은 "판관이 본보기 판으로 본대요" · "맞은편은 디아만테를 샀어요"의 꾸밈).
- **R11 — T514 ③ 고침이 규칙 갈래의 테스트를 건드림**(v2): 한 줄이고 두 문단 판에는 그대로지만, 규칙 갈래가 같은 줄을 고쳤으면 합칠 때 손으로 맞춘다(알릴 파일). 규칙 갈래가 "차례는 둘째 문단에" 규칙을 지키려 하면 사용자 결정이 아니라 합칠 때의 메인 고름이다.
- **R6 — 같은 날의 같은 상대**: 192 · 194일차 꼬리 판에 디아만테 · 빈첸차가 서면 한 날에 같은 상대가 둘이다. 막지 않고 W에 적어 BACKLOG 118-4 · 119가 본다.
- **R7 — 10장이 마지막 장인 동안**: 10장 끝 뒤 폐점 카드에 다음 장 줄 · 소식이 없다(121까지 — BACKLOG 118-2). 실제 일정 500일 골든의 191일차 뒤가 121에서 다시 바뀐다.
- **R8 — 증인 줄의 손**: 넬라 줄은 7장을 해낸 손, 모데스토 줄은 ㉢을 해낸 손만 본다 — 둘 다 없는 손은 끝 글만(받아들임, 105 · 110 · 115와 같음). `cameo_problems`가 7장 끝 표시를 안 받으면 넬라 줄을 뺀다(작업 0 ④).
- **R9 — 장 id `draft`와 문 세트 이름 `"draft"`**: `story_walk.gd`의 `GATE_SETS`가 같은 낱말을 쓴다. 작업 0 ②가 사전이 다름을 확인하고, 같은 사전이면 멈춘다.
- **R10 — `day_schedule.tres` 1행**: 띄어쓰기를 지키고, Godot가 1행을 달리 읽어 무엇이든 떨어지면 멈추고 메인이 본다.

## 규칙 갈래에 알릴 파일

규칙 갈래(작업 폴더 `bravi-r02b`)가 이 가지를 받을 때(또는 이 가지가 공용을 받을 때) 부딪칠 곳. C3 보고서와 HANDOFF에 이 목록을 적는다.

- **골든**: `tests/golden/story_walk_500.txt`(172일차부터) · `story_walk_100.txt`(frame 칸 — 장 상태 열이 열 칸 · 곁 이야기 목록에 `draft_oddone`), UI 장(`closing-ch9-kept`의 진행 줄 · 새 셋 `counter-ch10-key` · `closing-ch10-open` · `closing-ch10-kept`, `tests/ui_shots.gd`의 10장 열, `run_ui_shots.ps1`의 `$count` 192).
- **표**: `tests/score_script_tests.gd`(T490 다섯 줄 · `ROW_COUNT` 368 — 합칠 때 수를 더한다), `tests/swap_tests.gd`(`PLANNED_SWAPS` · `R08F_SWAPPED`에 `draft_nino` — 규칙 갈래의 표, `INFO T527` 17판), `tests/sequence_tests.gd`(T514 ③ — 한 문단뿐인 사연은 그 문단에서 봄, 3076 · 위험 R11), 의뢰 트리의 수 233(`provoke_tests.gd` · `sequence_tests.gd` · `timed_tests.gd`), `tests/audio_tests.gd`(T6173 `grave` 하나 더), `tests/counter_art_tests.gd`(`PORTRAITS` · `NO_PORTRAIT`), 상대별 의뢰 목록(작업 0 ③), `tests/stage_tests.gd`, `tests/story_tests.gd` · `story_save.gd` · `long_frame_tests.gd` · `story_screen_tests.gd`(장 목록), `tests/chapter_tests.gd`(T472), `tests/verify.ps1`(봇 단계 넷 — 네 곳 + 거름), `tests/story_tables.gd`(`CROSSOVER` — T238이 요구했으면).
- **데이터**: `data/day_schedule.tres`(장 · 이야기 · 소식 · 1행 — 손으로 합침).
- **조합 · 종류**: (차례 첫 단계 몸통, −, 16) · (받아 주기, 18)이 이제 하나씩 — 차례 판 가운데 처음으로 첫 단계가 몸통이고, 갈래 있는 장 열쇠로 선 첫 차례 판이다. 덤 주문 · 시간 창 · 덧조건은 0(3071) — 규칙 갈래의 덤 · 시간 창 띠와 부딪히지 않는다. 두 사연은 T572(5297) · T514 ③을 이 가지에서 지난다.

## 넘기는 것

- **119**(연계 ㉦ ㉧ + 한 번뿐인 판, 185~235일차): 창 181-210의 남은 몫 7(BACKLOG 117-1 — 118 뒤 늘 해냄 11/90), 192 · 194일차는 10장 열쇠 · 곁(니노 · 디아만테 · 오도네 · 빈첸차)이 쓴다 — 머리 날과 사람을 피한다. 새 종류의 몫(3071 — 118 뒤 12/38 = 32%, 2954 ②의 2할 안팎으로 낮춤). 디아만테는 173 · 183 · 192일차에 섰다 — 119의 × 16 판은 몸통 · 칼 든 손 · 다리 끝내기를 되도록 피한다. 9장 뒤 소식이 172 · 174 · 178 · 180(늘 해냄)에 선다 — 소식은 판을 밀지 않는다. 로렌초 8단 까닭 한 문장(112-1).
- **120**(2막 늦은 단 ㄴ): 16 디아만테는 192일차 끝 단(5단)으로 10장 열쇠에 섰다 — 늦은 단을 두면 그 뒤. 18 빈첸차는 194일차 4단으로 곁에 섰다(5단 206).
- **121**(11장): 10장 끝 뒤 소식 · 10장 끝 카드의 진행 줄(BACKLOG 118-2), ㉣ `marketday`를 11장 매듭에(2773 279행). 디아만테가 판값을 돌려준 일이 3막 S3(판값을 낸 쪽 없이 처음 선다)의 앞자리다.
- **곁 세션**: **118b** — 부두 짐꾼 오도네의 의뢰인 그림(생성 1장 — BACKLOG 118-1). 그가 처음 서는 날은 늘 해냄 194일차.
