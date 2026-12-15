# 계획 115 — 2막 4장 「옛 판의 절차」 (2026-12-15)

계획 `docs/plans/115-chapter9-rite.md` v1.1(검토 2회 — 1회차 design APPROVE · tech REVISE(T1), 2회차 tech APPROVE · design 이전 승인 유지). 가지 `story-115`(`story-114` ca07b15에서 냄), 작업 폴더 `C:\godot\bravi-096e2`. 결정 3011~3019(다음 빈 결정 3020), 테스트 T470(다음 빈 테스트 T471). 커밋: 계획 1f5faf9 · C1 daee800 · C2 b06953a · C3(문서). 공용에 안 듦 · push 안 함.

## 1. 한 일

- **C1 daee800 — 9장 데이터 · 소식 · 표 · 골든**: 새 파일 여덟.
  - `data/story/chapter_09.tres` — id `rite` · 「옛 판의 절차」 · `act = 2` · 문 20 · 12 · 164 · 22 · 202 · `requires_knots ["letter", "inn"]` · `min_knots 2` · 갈래 `amended`(5장을 해낸 손) → `base` · 증인 줄 둘(굴리엘모 · 람베르토) · 다시 청함 없음.
  - 열쇠 `data/tales/rite_anselmo.tres` · `data/commissions/story/rite_anselmo.tres` — 길드장 안셀모 · 대련(세 번 무너뜨림) × 바스티아노 끝 단 · 광장.
  - 곁 `data/tales/rite_lamberto.tres` · `data/commissions/story/rite_lamberto.tres` — 옛 결투장 터의 람베르토(의뢰인으로 처음, 그림은 색 도형) · 차례(다리 스침 → 칼 든 팔 유효타) × 자노비 5단 · 안뜰 · 9장 첫날 + 2.
  - 8장 뒤 소식 셋 `data/story/news/yard_writ.tres` · `bastiano_copy.tres` · `bastiano_yard.tres`(뒤의 둘은 5장의 끝으로 갈려 손마다 하나만).
  - `data/day_schedule.tres`(장 · 이야기 둘 · 소식 셋 · `load_steps` 330 → 336).
  - 테스트 표: 장 아홉(`story_tests.gd` · `story_save.gd` · `long_frame_tests.gd` · `story_screen_tests.gd`) · `counter_art_tests.gd`(`PORTRAITS` · `NO_PORTRAIT`) · `stage_tests.gd` · `second_opponent_tests.gd` · `audio_tests.gd`(T6173 `grave`) · `swap_tests.gd` · `tenth_opponent_tests.gd` · `story_tables.gd`(`CROSSOVER` 한 줄) · `score_script_tests.gd`(T490 네 줄 · `ROW_COUNT` 303) · 의뢰 트리 208(`provoke_tests` · `sequence_tests` · `timed_tests`). T411은 장의 끝 표시를 받고 뒤 장의 끝을 묻는 소식을 막는다(3016). 걷기 골든 `story_walk_500` · `story_walk_100`을 다시 씀.
- **C2 b06953a — 봇 띠 · T470 · UI 장**: `tests/verify.ps1`에 봇 단계 둘 `rite9` · `rite9wrong`, 사다리 한 걸음으로 열쇠의 자세 3 · 2 → **3 · 1**, `tests/chapter_tests.gd`에 T470(9장 데이터 ①~⑥), `tests/ui_shots.gd` · `run_ui_shots.ps1`에 UI 장 셋(`counter-ch9-key` · `closing-ch9-open` · `closing-ch9-kept`, `$count` 180 → 183).
- **C3 — 문서**: `docs/DECISIONS.md`(3011~3019 + 실행 줄) · `docs/rules/commissions.md`(장의 손님 — 8장 뒤 소식 · 9장 구절, `SEQUENCE`의 진짜 판 하나) · `docs/story/characters.md`(안셀모 · 바스티아노 · 람베르토 · 자노비 · 굴리엘모 · 이레네) · `characters-audit.md` · `docs/BACKLOG.md`(110-3 닫음 · 111-3을 118로 · 115-1 · 115-3) · `docs/plans/097-act2-roadmap.md`(115 줄) · `docs/HANDOFF_BOARDS.md`(판 S-L-6 덧물음 (자)~(타)) · `docs/PROGRESS.md` · 이 보고서 · `CLAUDE.md` 9장 한 구절 · `docs/HANDOFF.md` · `docs/HANDOFF_HISTORY.md`.
- `scripts/` 0줄 · `data/opponents/` 0줄 · `data/days/` 0줄 · `tests/impact.psd1` · `run_tests.gd` 0줄(기존 글롭이 덮음).

바뀐 파일(`git diff --stat ca07b15 HEAD` — 31파일 · +1667 −969, 문서 커밋 앞): `data/commissions/story/rite_anselmo.tres`(새) · `rite_lamberto.tres`(새) · `data/story/chapter_09.tres`(새) · `data/story/news/yard_writ.tres` · `bastiano_copy.tres` · `bastiano_yard.tres`(새) · `data/tales/rite_anselmo.tres` · `rite_lamberto.tres`(새) · `data/day_schedule.tres` · `docs/plans/115-chapter9-rite.md`(새) · `tests/audio_tests.gd` · `chapter_tests.gd` · `counter_art_tests.gd` · `golden/story_walk_100.txt` · `golden/story_walk_500.txt` · `long_frame_tests.gd` · `provoke_tests.gd` · `run_ui_shots.ps1` · `score_script_tests.gd` · `second_opponent_tests.gd` · `sequence_tests.gd` · `stage_tests.gd` · `story_save.gd` · `story_screen_tests.gd` · `story_tables.gd` · `story_tests.gd` · `swap_tests.gd` · `tenth_opponent_tests.gd` · `timed_tests.gd` · `ui_shots.gd` · `verify.ps1` + C3의 문서.

## 2. 확인한 것 · 확인 못 한 것

**확인한 것**

- C1 `check.ps1 -Long` OK(k1-e867ea3): tests fast A 92 · B 87 · C 142 · D 84 ALL PASS, storygold · storygold100 · storygold500 OK, storylong OK 3000, UI 82장 — 다른 장은 둘(`closing-ch8-open` · `closing-ch8-kept` — 9장이 들어 다음 장 진행 줄이 섬, 받음. BACKLOG 110-3 닫힘).
- 골든 날 견줌(`golden_day_diff -MinDay 144 -SkipFrame`) `RESULT: OK`:

| 골든 | 결과 |
|---|---|
| `story_walk_500.txt` | first 163 · last 500 · keys 340 · other 0(163 = 9장이 열리는 폐점) |
| `story_walk_100.txt` | first − · last − · keys 0 · other 0(날 다름 0 — 파일은 frame 칸이 달라짐, 3번) |
| `tale_walk_100.txt` · `tale_walk_100_nostory.txt` | 같음(파일까지) |

- 걷기(`-Long`의 storylong 로그):

| 손 | 9장 첫날 | 열린 길(`walkvia`) | 곁 `rite_lamberto` 첫날 |
|---|---|---|---|
| always | 164(kept) | 문(`gates`) | 166 |
| half | 164(failed) | 문 | 166 |
| halfb | 164(kept) | 문 | 166 |
| declinekey | 164(declined, 끝 169) | 문 | 166 |
| fail · failhurt | 202 | 늦어도(`latest`) | 204 |

  늘 해냄 · 반반 손은 늦어도로 열리지 않았다(위험 R1 없음). 곁은 모두 9장 첫날 + 2. `bandact` 1막 · 6장 줄은 115 앞과 같다(always edict 60 · circuit 80, half 77 · 95, halfb 80 · 98, fail · failhurt 86 · 115, declinekey 68 · 82 — 모두 OK). 막 2 끝 줄(`rite`)의 EARLY는 9장이 마지막 장인 동안 무시한다. 늘 해냄 164일차의 목록 `rite_anselmo/opponent_10 | first_blood/opponent_01 | bet_hand/opponent_14`, 166일차 `draper_gown/opponent_12 | rite_lamberto/opponent_15 | first_blood_usurer_s2/opponent_03` — 같은 날 같은 상대 없음(R6 해당 없음, BACKLOG 115-4는 만들지 않음).
- 봇 띠(60판, 바스티아노 끝 단 `-Tier 3`) — 사다리 한 걸음 뒤 띠 (가) (나) 안:

| 단계 | 자세 | 평균 초 | 100점 판 | 부분 | 0점 | 패배 | 시간 초과 | 판정 |
|---|---|---|---|---|---|---|---|---|
| `rite9` | 3 · 2 | 54.9 | 60 | — | — | — | 0 | (가) 안(무너뜨림 판당 3.00) |
| `rite9wrong` | 3 · 2 | 51.6 | 28 | 21 | 11 | 32 | 0 | **(나) 30 아래** |
| `rite9` | **3 · 1** | 40.6 | 60 | — | — | — | 0 | (가) 안 |
| `rite9wrong` | **3 · 1** | 43.3 | 39 | 10 | 11 | 21 | 0 | (나) 안 |

  띠: (가) `rite9` 평균 35~90초 · 100점 45판 이상 · 시간 초과 6 이하 (나) `rite9wrong` 100점 30판 이상 · 시간 초과 12 이하(3017). 열쇠의 자세 칸은 3 · 1로 섰다(`opponent_recover_posture` 1, T470 상수 `RITE_KEY_POSTURE_RECOVER` 1). BACKLOG 115-2는 만들지 않았다.
- C2 check OK(k1-a252d7d): tests ALL PASS(T470 더함), 걸음 smoke · counter · storygold · storygold100 OK, 상대 찍기 57 · 패턴 167 · UI 193(새 장 셋).
- UI 눈 판정(새 sonnet, 새 장 셋) — 모두 통과: (가) `counter-ch9-key` — 꼬리표 "길드장 안셀모 · 이야기 2막 4장", 사연 둘째 문단이 잘리지 않음 (나) `closing-ch9-open` — 머리 "이야기 — 2막 4장「옛 판의 절차」" (다) `closing-ch9-kept` — 끝 글 + 증인 줄(굴리엘모 · 람베르토 — 바스티아노 · 이레네 줄과 함께) 겹침 없음. 주의 하나: 카운터 사연의 문단 사이에 줄 간격이 없다(기존 꼴 — 깨짐 아님).
- `INFO T424`(check 로그, 문서 앞 트리): anselmo 7/4 · bastiano 12/4 · lamberto 5/4 · zanobi 9/4 · guglielmo 19/4 · irene 4/4 — 모자람 모두 0. "노트에 없는 판" 줄(`rite_anselmo` · `rite_lamberto`)은 C3의 노트 고침으로 닫는다.

**확인 못 한 것**

- 곁 판(차례 × 자노비 5단)의 길이 · 손맛: 봇은 차례를 모른다(3017) — 재지 않음. 어림은 110 `league8` 5단(73.9초)이고 차례 셈은 T490 대본 줄이 지킨다. 판 S-L-6 덧물음 (차) (타).
- 열쇠 대련의 손맛(막힘 셋 뒤 큰 베기의 틈을 "읽는" 판인가, 149일차 대련 × 자노비와 다르게 느껴지는가) — 판 S-L-6 덧물음 (자).
- 창에서 플레이하지 않았다(playtester 안 부름) — 화면은 UI 장 셋의 눈 판정까지.
- 계획 끝의 `check.ps1 -Full -Long`: 아래 "끝 확인" 줄.

**끝 확인**: 문서 뒤 `check.ps1 -Turn story115 -Full -Long -Budget 450` → `CHECK: OK`(k1-8f27ab3 — 메인이 채움. 테스트 480은 이 확인이 다시 센다). 이 트리가 116의 믿는 바탕이다.

## 3. 계획과 다르게 한 것

- **`story_walk_100.txt`가 SAME이 아니다**: 계획은 SAME을 기대했으나 파일은 줄마다 달라졌다(200줄 가운데 100줄 — 장 상태 칸이 여덟 자에서 아홉 자로, 곁 칸에 `rite_lamberto:0/0/0|`이 끼어듦). frame 칸뿐이라 날 견줌은 다름 0이다 — 받았다(110에서 8장이 들 때와 같은 꼴). tale 골든 둘은 파일까지 같다.
- **열쇠의 자세 칸 3 · 2 → 3 · 1**: 계획의 처음 값은 3 · 2였고, 놓치는 손의 100점이 28판(띠 30 아래)이라 3017의 사다리를 한 걸음 탔다.
- **`CROSSOVER` 한 줄**: `tests/story_tables.gd`에 `"rite_lamberto": {"who": ["opponent_15.tres"], "decision": 3013}`이 들었다(T238 — 자노비가 되풀이 상대라). 계획은 "T238이 요구했으면"으로만 적었다.
- `tests/impact.psd1` · `run_tests.gd`는 0줄 — 기존 글롭이 9장 파일 · 새 장 셋을 이미 고른다.
- 검토 T1(v1.1에서 고침): 소식 ② ③의 `story.end.edict.kept`는 어느 의뢰도 남기지 않아 T411 `news_problems` ⑥에 걸렸다. `scripts/` 0줄을 지켜 T411에서만 `_news_flags`로 장의 끝 표시를 받고, 소식이 `after_chapter`보다 뒤 장의 끝을 묻지 못하게 확인 줄 하나를 더했다.
- 인물 노트: 로렌초 S2의 "`knot.dojo` 없는 손의 자노비 쪽"(106이 〔노트만 → 115〕로 적은 칸)은 115의 계획에 들지 않아 서지 않았다 — 표시는 그대로 두었다(받을 계획은 메인이 고른다).

## 4. 사용자가 결정해야 할 것

꼭 필요한 결정은 **없다**. 아래는 알림이다(모두 막지 않음 — 기본값으로 갔다).

- ① **113a 종류를 9장에 얹지 않았다**(3014): 113의 "권함"(열쇠 · 곁 두 판에 관중 앞에서 · 밀착에서 끝내기 · 버릇을 부름 금지 · 덤 주문 가운데 하나)을 받지 않고 116으로 넘겼다. 까닭 — 2막 안의 수는 `draper_tent` · `pippo_smoke`로 이미 찼고, 덤 · 시간 창의 값은 규칙 갈래가 다시 정하는 중(R11)이며, 열쇠 사연에는 덧조건의 말이 들 자리가 없고, 곁이 이미 새 종류(차례)다. 되돌리려면 곁에 밀착에서 끝내기 — 의뢰 한 칸 · 둘째 문단 한 구절 · 표 한 줄.
- ② **람베르토의 의뢰인 그림은 색 도형**(3015 · BACKLOG 115-1): 그림은 곁 109b(가지 `art-109b`)에 있고 이 가지에 아직 안 들었다. 합칠 때 의뢰 한 칸 · 표 두 줄만 바뀐다. 그가 의뢰인으로 처음 서는 날은 늘 해냄 166일차.
- ③ **열쇠 자세 3 · 2 → 3 · 1**(사다리 한 걸음): 깨끗한 손은 54.9초 → 40.6초로 짧아졌다(띠 아래끝 35초 위). 너무 쉬우면 3 · 2로 — 판 S-L-6 덧물음 (자).
- ④ **`story_walk_100` 골든이 frame 칸만 달라졌다**(계획의 SAME 기대와 다름 — 3번).
- ⑤ **`tests/story_save.gd` `SHOP_SAVE_HANDS`의 164 · 165**(판 S-L-5의 저장 날)가 이제 9장 첫날과 겹친다 — 테스트는 그대로이고 판의 뜻이 바뀐다.
- ⑥ **T411을 느슨하게 + 죄는 줄 하나**: 소식이 장의 끝 표시를 쓸 수 있게 테스트가 받고, 뒤 장의 끝을 묻는 소식은 막는다(3016).
- ⑦ **곁(차례 × 자노비)은 봇 띠가 없다** — 손맛은 판 S-L-6 덧물음 (차) (카) (타).

## 5. 다음 작업 제안

- **116**(연계 ㉤ 포도밭의 물길 · ㉥ 나루의 셈, 150~205일차 — planner부터). 계획 번호가 바뀌니 `/clear` 뒤 "메인 계획 계속".
- 곁 세션: 114b · 111b · 109b · 106b · 104b · 101b는 그대로 시작 가능. 109b를 합치면 람베르토의 의뢰인 그림이 선다(115-1).

## 규칙 갈래에 알릴 파일

HANDOFF의 "규칙 갈래에게 — 115" 문단과 같다.

- **골든**: `tests/golden/story_walk_500.txt`(163일차부터) · `story_walk_100.txt`(frame 칸), UI 장(`closing-ch8-open` · `closing-ch8-kept`의 진행 줄 · 새 셋 `counter-ch9-key` · `closing-ch9-open` · `closing-ch9-kept`, `run_ui_shots.ps1`의 `$count` 183 — check 묶음 193).
- **표**: `tests/score_script_tests.gd`(T490 네 줄 · `ROW_COUNT` 303 — 합칠 때 수를 더한다), `tests/swap_tests.gd`(`PLANNED_SWAPS` · `R08F_SWAPPED`에 `rite_lamberto` — 규칙 갈래의 표), 의뢰 트리 208(`provoke_tests.gd` · `sequence_tests.gd` · `timed_tests.gd`), `tests/story_tables.gd`(`CROSSOVER`에 `rite_lamberto` 한 줄), `tests/story_screen_tests.gd`(T441 · T411의 `_news_flags`), `tests/audio_tests.gd`(T6173 `grave` 하나 더), `tests/counter_art_tests.gd`(`PORTRAITS` · `NO_PORTRAIT`), `tests/second_opponent_tests.gd`(T78), `tests/stage_tests.gd`, `tests/story_tests.gd` · `story_save.gd` · `long_frame_tests.gd` · `tenth_opponent_tests.gd`(장 목록 · 수), `tests/chapter_tests.gd`(T470), `tests/verify.ps1`(봇 단계 둘 — 네 곳 + 거름), `tests/ui_shots.gd`(9장 열).
- **데이터**: `data/day_schedule.tres`(장 · 이야기 · 소식 · 1행 `load_steps=336 format=3` — 손으로 합침).
- **조합 · 종류**: (대련, −, 10) · (차례 첫 단계 다리, 15)가 이제 하나씩 — 같은 조합의 판을 더하면 T404. 덤 주문 · 시간 창 · 덧조건은 0(3014)이라 규칙 갈래의 덤 · 시간 창 띠(R11)와 부딪히지 않는다. 규칙 갈래가 "사연만으로 조건을 전부"(5297)를 테스트로 재게 했으면 합친 뒤 두 사연(대련 · 차례)이 그 낱말 규칙을 지나는지 본다.
- `scripts/` 0줄.

## 넘기는 것

- **116**(연계 ㉤ ㉥, 150~205일차): 113a 종류의 몫(3014 — 규칙 갈래 R11을 받은 뒤 덤 · 시간 창의 띠 값으로). 164 · 166일차는 9장 열쇠 · 곁(안셀모 · 바스티아노 · 람베르토 · 자노비)이 쓴다 — 머리 날과 사람을 피한다. 8장 뒤 소식 ② ③이 늘 해냄 154일차에 선다 — 소식은 판을 밀지 않는다. 빈첸차의 첫 얼굴 · `NEW_FACES` · 155~158일차(3010), 단의 날 164 · 178 · 192 · 206(임시), T404 같은 열쇠 둘 셋, 07 × 밀착 상한 2, BACKLOG 114-3은 114에서 그대로.
- **118**(10장 — 9장 끝 갈래): 9장 뒤 소식 · 9장 끝 카드의 진행 줄(BACKLOG 115-3), ㉢ ㉣ 결과 소식(111-3).
- **120**(2막 늦은 단 ㄴ): 07 굴리엘모의 궤적 = 9장 증인 줄(`knot.wedding` 손만 — 줄을 못 본 손을 본다, R8), 10 바스티아노의 2막 단은 9장(164) 바로 뒤, 자노비는 9장 곁에서 5단으로 섰다.
- **121**(11장): 자노비가 받은 줄이 다리 → 다리 → 칼 든 팔 → (9장) 다리 · 칼 든 팔을 절차로 다시 — 무장 해제의 앞자리. 람베르토의 "지운 줄"이 11장의 "끝까지에 줄을 긋는" 자노비의 놀라움(노트)과 짝이다.
- **곁 세션 · 합침**: 람베르토의 의뢰인 그림(109b — BACKLOG 115-1). 그가 의뢰인으로 처음 서는 날은 늘 해냄 166일차.

## 라운드 수 · 최종 판정

- 검토 2회(상한 안). 1회차: design APPROVE(권고 — 판 S-L-6 덧물음 하나: 9장 곁 대 8장 열쇠) · tech REVISE(T1 — 소식 ② ③의 `story.end.edict.kept`를 어느 의뢰도 남기지 않아 T411 `news_problems` ⑥에 걸림). v1.1: 메인이 통과 조건대로 고침. 2회차: tech APPROVE · design 이전 승인 유지.
- 최종 판정: **design APPROVE · tech APPROVE**. 남은 차단 없음.
