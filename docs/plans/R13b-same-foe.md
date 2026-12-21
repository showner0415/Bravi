# 계획 R13b: 같은 상대, 다른 의뢰인 — 브루노의 새 판 둘 · 칸 켜기 하나

- 계획 번호: R13b (여섯째 묶음 "의뢰 재미"의 둘째 덧계획) · 버전: v2 · 2026-12-21
- 고침(v2 — 검토 1회차): D1 → D3 `master_sweep` 사연을 아고스티노의 반말로 · 둘째 문단에 "제자들한테 보여 줘라" · D2 → D3 `porter_splash` 둘째 문단 첫 문장을 브루노의 성미로 · T1 → 작업 6 의뢰 수 세 줄 124 → 126 · T2 → 작업 6 `audio_tests.gd` `sly` 목록에 한 줄(음악 칸은 그대로 둠) · T3 → 작업 6 `overlay_tests.gd` `R08E_FILES`의 `graze` 칸(작업 3 완료 확인도) · tech 정보 → 확인 ③ 기대를 `SAME`으로 · tech 제안 → 작업 8 ③ `commissions` 규칙의 `Tests` 넷 · design 제안 → D5 · W1 · 완료 기준 3에 "종을 옮김이 예상된 길"과 옮긴 종의 30~150초 확인.
- 개발 단계: CLAUDE.md 9장의 단계 밖 갈래(규칙 갈래 — 의뢰 재미 묶음). 어느 단계로도 넘어가지 않는다.
- 작업 나무: `C:\godot\bravi-r02b`, 가지 **`R13b-same-foe`**(`R13a-measure-tools`의 끝 커밋 — R13a 문서 커밋까지 — 위에서 낸다). **이 파일의 경로는 모두 이 나무 기준**(`C:\godot\bravi`가 아니다).
- 근거:
  - 로드맵 `docs/plans/R13-commission-play-roadmap.md` v2.1 — 한눈에(R13b 줄), E9(같은 상대의 다른 판 · 칸 켜기), 6절 R13b 줄(완료 기준 ①~③), 8절 번호, 9절(스토리 나무), 10절(막는 테스트). 근거 ②: 과정 채점은 가산이 기본이고 감점만 늘리는 안은 내지 않는다.
  - R13a `docs/plans/R13a-measure-tools.md` D1(대본 A "팔 스침 → 칼 쪽 위" · B "몸통 찌르기"), D2(T582는 목록이 같아야 통과 — 줄면 빼서 조인다), D4(평범한 판), D5(걷기 문 T584).
  - 틀의 사실(이 계획이 Grep · Read로 봄 — 2026-12-21, 이 나무):
    - `TargetPartCondition.evaluate`는 `graze_penalty × (지정 부위 밖 스침 수)`를 깎는다(지정 부위 스침은 0). 대본 A는 칼 든 팔을 자세 칸 P번 스치니 모자 · 손 지정 판에 칸을 켜면 A 만점이 깨진다. 대본 B는 몸통만 스치고 몸통으로 끝내니 **몸통 지정 판은 칸을 켜도 B 만점 그대로**다.
    - `FirstBloodCondition.risky_graze_penalty`는 머리 스침만 깎는다 — 두 대본은 머리를 스치지 않으니 켜도 쌍둥이 목록이 안 준다.
    - `ProvokeCondition`은 받아낸 반응이 모자라면 하나에 −25(대본에는 버릇 반응이 없어 N 2면 50점), `ThrowUndetectedCondition`은 대본이 이겨 버리니 0점 — 두 조건의 새 판은 A · B 어느 쪽으로도 만점이 안 난다.
    - T582는 **실제 일정에 닿는 의뢰만** 본다(`Walk._reachable`) — 날 목록 밖의 새 판은 T582가 못 본다. 그래서 새 판의 "게으른 손 만점 아님"은 새 줄 T586이 지킨다.
    - 1~30일 지정 부위 판(날 목록 Grep)과 `STORY_PENDING`(`tests/story_words_tests.gd` 19~27행)을 견준 결과는 설계 결정 D1의 표.
    - `guild_hat`(22일차 · 한 번뿐인 판 · 마테오 × 브루노 · 모자 · 종 전 75초 · `graze_penalty = 0`)은 스토리 나무(`C:\godot\bravi-096e2`)에서도 같은 글 · 같은 값이다(읽기만 — 2026-12-21). 스토리 나무에는 브루노의 끌어내기 · 져 주기 판이 없다(T404 열쇠가 합칠 때도 안 겹침).
    - 브루노의 지금 판: 받아 주기 `close_baker` · 다리(스침도 봄) `legs_only`(+ S1 사본 둘) · 첫 피 `return_baker` · 대련 `return_hatter` · 모자 + 종 `guild_hat` · 칼 든 팔 `chains/fathers_sword_1` · 차례 `hive_pipe`. 끌어내기는 시험 판 `data/trials/r08d_hive_raise.tres`(체칠리아)에만 있다.

## 목표와 범위

**확인할 결과**

1. **같은 상대 · 다른 손**: 브루노에게 새 의뢰인 둘의 새 판 둘 — 끌어내기(검술 사범 아고스티노)와 져 주기(품팔이 토마소). 두 판은 연습 화면에 서고 날 목록 · 이야기 · 꼬리에는 아직 없다(R13i가 깖).
2. **칸 켜기 하나**: 사연이 "다른 데는 베지 마라"를 이미 말하는 `guild_hat`에 "스침도 본다"(`graze_penalty` 10)를 켜고 사연 둘째 문단 한 문장 · 부분 한마디를 손본다.
3. **쌍둥이 경보가 준다**: T582의 대본 A 만점 목록이 35 → 34(`variants/guild_hat` 빠짐), B는 27 그대로. 새 판 둘과 칸 켠 판은 두 대본 어느 쪽으로도 만점이 아니다(T586).
4. **봇**: 새 짝 둘(끌어내기 × 02 · 져 주기 × 02)과 칸 켠 판의 충실한 길에서 아는 손 100점 ≥ 30/60 · 평균 30~150초. 칸 켠 판은 충실한 길의 시간 손해(E5)를 옛 길과 나란히 적는다.
5. 지킴 테스트 · 걷기 골든 · 걷기 문은 OK(바뀐 값은 까닭을 적고 다시 못 박음).

**범위 밖**(제안으로만): 새 판을 날에 깔기(R13i), 가산 틀(R13d), 첫 닿음 · 첫 피 판 다시 보기(R13f · R13k), 굴리엘모(07)의 "버릇을 부르지 마라" 판(R13i 또는 R12c), 브루노의 다리 판 하나 더(아래 D2).

## 설계 결정

- **D1 칸 켜기는 `guild_hat` 하나**(결정 5410 초안). 1~30일의 지정 부위 판을 전부 보고 사연이 받쳐 주면서 묶음의 다른 몫과 안 겹치는 판만 골랐다.

  | 판(날) | 지정 부위 | 켜는가 | 까닭 |
  |---|---|---|---|
  | `guild_hat`(22) | 모자(군모) | **켬** | 사연이 이미 "군모 말고 다른 데를 베면 길드가 퇴역병을 벤 꼴"이라 말한다 — 스친 자국도 같은 꼴이다. A 만점이 빠져 쌍둥이가 준다 |
  | `feather_cut`(1~30 매일) | 모자 | 안 켬 | `STORY_PENDING`, 첫날의 쌍둥이는 R13k가 클라라의 가산으로 깬다(로드맵 R13k ④) |
  | `sister_hat` · `usurer_hand` · `noble_ledger` · `pair_hatter` · `dun_master` | 모자 · 손 · 머리 | 안 켬 | `STORY_PENDING`(T572가 칸 · 덧조건을 막음). `sister_hat`은 R13g의 이네스 사다리 |
  | `boar_drive`(12) | 리본(모자) | 안 켬 | 사연이 "가볍게 찔러 세우는 건 흠이 아닙니다" — 스침을 허락한다 |
  | `draper_apron` · `draper_silk` | 몸통 | 안 켬 | 에밀리오는 R13g의 손님, 몸통 지정은 켜도 대본 B 만점 그대로(쌍둥이가 안 줆) |
  | `dance_shove` · `rival_milliner` | 칼 든 팔 | 안 켬 | E9 — 게으른 손이 저절로 지킨다 |
  | `legs_only` · `court_beehive` · `spice_armband` · `washer_hand` | — | 이미 켜짐(10) | — |

  - 첫 피의 `risky_graze_penalty`는 켜지 않는다: 두 대본이 머리를 안 스쳐 쌍둥이가 안 줄고, R13f · R13k가 첫 피 판 스물을 첫 닿음으로 다시 보니 지금 켜면 두 번 손댄다.
  - 감점 값은 있는 값 10 그대로(E9). `guild_hat`에는 종 덧조건(−30)이 이미 있어 감점이 둘 겹친다 — 칸 하나로 줄인 까닭이다. 되돌리기 쉬움: 칸 값 · 한 문장 · 한마디 한 줄.
  - **충실한 길의 시간 손해**(E5 — 정하는 것은 R13d): 칸을 켜면 충실한 손은 군모만 스쳐 무너뜨린다. R13a의 클라라 견줌(팔 길 39.1초 · 모자 길 69.3초 — 스침 수의 차)으로 어림 +20~35초. `guild_hat`에는 종 75초가 있어 이것이 가장 큰 위험이다(W1). 옛 걸음 `r11r2lenguild`(지금 L 71.2초)와 새 걸음 `r13bguildhat`(`-Counter hand`)을 나란히 잰다.
- **D2 새 판 둘 — 브루노 × 새 의뢰인**(결정 5411 초안). E9의 "다리 스침도 본다"는 이미 `legs_only`(오르솔라 × 브루노, 다리 · 기본 10)가 그 판이다 — 같은 손을 하나 더 두는 셈이고 T404 열쇠가 겹쳐 짝 표가 든다. 그 자리를 브루노에게 없는 손 둘로 바꾼다.
  - **`variants/master_sweep.tres` — 검술 사범 아고스티노 × 브루노, 끌어내기**: 칸은 시험 판 `r08d_hive_raise`와 같다(`count` 2 · `finish_part` −1 · `short_penalty` 25 · `hit_penalty` 30 · `trigger_note = "상대 다리를 2번 스치면"`). 무대 `piazza`, 자세 7 · 회복 3(`close_baker`와 같음). 까닭: "가르치는 사람"(노트 agostino 속의 필요)이 제자 앞에서 남의 큰 칼을 받아내 보이는 판 — 끌어내기의 뜻 그대로. T404 열쇠 `provoke_condition.gd | opponent_02.tres`는 새 열쇠.
  - **`variants/porter_splash.tres` — 품팔이 토마소 × 브루노, 져 주기**: 칸은 `throw_bet` · `throw_match`와 같은 값(T533의 공통 값), 무대 `alley`, 음악 `mus_duel_sly`. 까닭: 토마소의 "장점이 곧 약점 — 낮춤"(제 몫 앞에서 먼저 물러섬)이 판의 손이 된다. 열쇠 `throw_undetected_condition.gd | opponent_02.tres`는 새 열쇠. 1~30일 "져 주기 둘 이상"(로드맵 목표 3)을 R13i가 깔 거리.
  - 보수 · 팁 · 평판 · 흥정 별(임시 — R13i가 날에 깔 때 띠를 본다): `master_sweep` 30 · 15 · `{"accept": 0, "success": 2, "fail": -1, "win": 1}` · 별 2(빚에 잡힌 도장 — 노트), `porter_splash` 18 · 8 · `{"accept": 1, "success": 2, "fail": -1}` · 별 0(`first_blood_poor`의 가난한 값 꼴). 플래그 칸은 비운다(걸음 · 문은 R13i).
- **D3 사연**(v2 — 검토 1회차 D1 · D2를 받은 글. 구현자는 글자 그대로 옮긴다). 문단마다 110자 안이라 새 판은 쪽 둘(넘김 하나 — T601 평균이 내려간다), 숫자 없음, 첫 문단에 브루노의 귀띔("다리" — `HabitTests.HINT_WORDS[2]`, "크게 휘두" 없음). 글자 수는 계획의 어림이고 작업 0 ③이 센다.
  - `master_sweep`(어림 89 · 89자 — 아고스티노의 스승 반말, 이미 있는 `spar.tres` · `chains/dojo_1.tres` · `dojo_4.tres`의 꼴): "광장의 퇴역병 브루노가 내 도장 앞에서 떠든다. 도장 칼은 춤이고 제 칼은 아무도 못 받는다나. 그 양반은 다리를 두 번 스치면 다리를 베고 위로 치켜 올린다.\n다리를 일부러 스쳐 그 칼을 끌어내라. 물러서 피하지 말고 두 번 받아내서, 받아낼 수 있는 칼이라는 걸 제자들한테 보여 줘라. 그다음 피 한 방울이면 끝이다." — 둘째 문단의 "제자들한테 보여 줘라"가 그의 속의 필요 "끝까지 가르치는 사람"(characters.md agostino)을 이 판의 까닭으로 만든다(시험 판 `r08d_hive_raise`의 문장을 옮기지 않음). T572 끌어내기 낱말("두 번" · "받아내")은 둘째 문단, T526 ③ "피하지 말고"는 둘째 문단, "그다음 피 한 방울"은 둘째 문단 끝.
  - `porter_splash`(어림 94 · 92자): "골목에서 짐을 지고 가다 브루노 나리 장화에 흙탕물을 튀겼습니다. 품팔이 주제에 칼을 받으라 하십니다. 그 나리는 다리를 두 번 스치면 다리를 베고 위로 치켜 올립니다.\n품팔이한테 졌다는 소리가 돌면 그 나리는 짐 부리는 자리마다 와서 칼을 뽑으실 겁니다. 티 안 나게 져 주십시오. 막는 척은 몇 번 하시고, 금방 쓰러지지는 마십시오." — 져야 하는 까닭이 S0 브루노의 "지는 것보다 무시당하는 것을 못 견딘다"(characters.md bruno)에서 나오고, 토마소의 "낮춤"(제 몫 앞에서 먼저 물러섬)과 맞물린다. 퇴역병에게 없는 힘(품팔이 줄을 쫓아냄)은 쓰지 않는다. T572 져 주기 낱말("져 주" · "티 안" · "막는 척")은 둘째 문단에 그대로.
  - `guild_hat` 둘째 문단(96 → 100자): "군모 말고 다른 데를 베면 길드가 퇴역병을 벤 꼴이 돼요." → "군모 말고 **다른 데는 스치기만 해도** 길드가 퇴역병을 벤 꼴이 돼요."(T572 "스침 금함" — "스치기만"). `partial_line`의 "다른 데도 베셨거나" → "다른 데를 스치셨거나". 첫 문단 · `success_line`(T523 인용 "아저씨가 주워 들고 자리에 앉았어요") 그대로.
  - 정산 한마디(`success_line` · `fail_line` · `partial_line` · `decline_line`)는 새 판마다 모델 판(`dance_booth` · `throw_bet`)의 칸을 다 채운다. 흥정 줄은 모델 판에 있으면 같이.
- **D4 새 판의 래칫 T586**(결정 5412 초안 — `tests/twin_alarm_tests.gd`에 더함, 새 파일 없음). 상수 `R13B_BOARDS`(줄기 → `"new"` 또는 `"graze"`): ① 셋 모두 대본 A · B로 만점 아님(`Twin.perfect` — 자세 · 칼 쪽 · 모자는 T582와 같은 셈) ② `"new"`는 `Walk._reachable(실제 일정)`에 없음 — **R13i가 날에 깔면 이 줄을 "있음"으로 뒤집는다** ③ `"new"`는 `CommissionSelect.practice_commissions()`에 있음(완료 기준 ②) ④ `"graze"`는 `graze_penalty` == 10이고 닿는 의뢰에 있음. T587은 쓰지 않는다(다음 덧계획이 받음).
- **D5 `guild_hat`의 종은 그대로가 먼저**(결정 5413 초안 — 조건부). 새 걸음 `r13bguildhat`에서 아는 손 100점 ≥ 30/60이면 종 75초 그대로. 모자라면 종을 `ceil5(1.05 × L_hat)`로 옮긴다(지금 비 75 / 71.2 = 1.05를 지킴 — T573의 띠 1 상한 1.10 · 하한 0.70 안) — 다시 재어도 모자라면 칸을 끄고(값 · 문장 · 한마디를 되돌림) 사용자 결정으로 넘긴다. **예상된 길은 "종을 1.05 L로 옮김"이다**: 옛 걸음의 L이 이미 71.2초이고 충실한 길은 +20~35초로 어림되니(D1) 종 75초 그대로는 거의 못 넘는다 — 어림 L 91~106초면 종 95~115초. 보고서에 이 길을 예상된 길로 적고, 옮긴 종이 판 길이 30~150초(2장 원칙 1 · `time_limit` 150) 안에 들고 종 뒤의 "늦음" 줄 시각(종 + 25)도 150 안인지 함께 적는다 — 넘으면 칸을 끄는 길로 간다. 어느 쪽이든 T573의 `PATH_LEN["guild_hat"]`을 새 손의 L과 걸음 이름 `r13bguildhat`로 고친다(결정 5341 "손이 바뀌면 다시 잰다").
- **D6 카운터 장 셋을 더함**(결정 5414 초안). 이 나무에 `guild_hat`의 카운터 장이 없어 "고치기 전에 먼저 찍기"를 할 수 없다. 대신 작업 0이 문단 길이로 쪽 수가 안 바뀜(110 안)을 보이고, ㄱ이 `counter-r13b-guild` · `counter-r13b-sweep` · `counter-r13b-splash`를 더해(R11c의 `counter-relic-extra` 꼴) 메인이 PNG를 sonnet 눈 판정에 넘긴다. 장은 둘째 문단이 보이는 꼴이어야 한다(`_counter_sequel`의 `_screen`이 첫 쪽만 보이면 끝 쪽까지 넘긴 꼴로 찍는다). 넘치면 ㄴ이 그 문단을 줄인다.

## 작업 0에서 볼 것 (메인)

1. 바탕: `git -C C:\godot\bravi-r02b log -1 --format=%h`가 R13a 문서 커밋인지 보고 가지 `R13b-same-foe`를 낸다. 믿는 키는 R13a 끝의 `-Full`(⑥)을 그대로 — 다시 돌리지 않는다.
2. 번호: 두 나무(`C:\godot\bravi-r02b` · `C:\godot\bravi-096e2`)를 `\b541[0-9]\b` · `T58[67]`로 Grep — 비면 결정 5410~5414 · T586을 쓴다. 차 있으면 다음 빈 번호로 이 파일과 구현자 지시문을 바꾼다.
3. 이름 · 길이: ① `master_sweep` · `porter_splash` · `r13bsweep` · `r13bsplash` · `r13bguildhat` · `counter-r13b`가 두 나무에 0줄(2026-12-21 계획이 봄 — 0, 스토리 나무에는 토마소의 `porter_price` · `porter_stage`가 있어 `porter_splash`와 겹치지 않음) ② `guild_hat` 둘째 문단의 글자 수(지금 96 · 고친 뒤 100 — D3)와 쪽 수가 2 그대로임을 적는다(D6) ③ D3의 새 사연 네 문단의 글자 수를 세어 110 안임을 적는다(계획의 어림 89 · 89 · 94 · 92 — 넘으면 메인이 D3의 그 문단을 줄이고 구현자 지시문에 고친 글을 넘긴다).
4. 스토리 나무 견줌(읽기만): `git -C C:\godot\bravi-096e2 log -1 --format=%h story-120`, 그 가지가 이 계획이 고칠 표(`second_opponent_tests.gd` 142행 · `counter_art_tests.gd` `PORTRAITS` · `stage_tests.gd` `ASSIGNED` · `commission_tests.gd` 832행 · `score_script_tests.gd` `ROW_COUNT` · `swap_tests.gd` · `difficulty_path_tests.gd`)와 `data/commissions/variants/guild_hat.tres`를 이 나무의 바탕 뒤로 고쳤는지 `git diff --stat`으로 보고 보고서 "합칠 때"에 한 줄.

## 작업 목록

구현은 implementer(Sonnet) 두 번 — **ㄱ**(작업 1~9) → 메인이 확인 ①~④로 값을 얻음 → **ㄴ**(작업 10, 잰 값만). 구현자는 아래 줄 범위만 읽는다(30KB 넘는 파일 없음). `scripts/` 0줄.

| # | 대상 | 할 일 | 완료 확인 |
|---|---|---|---|
| 1 | `data/commissions/variants/master_sweep.tres`(새) | D2 · D3. 꼴은 `data/trials/r08d_hive_raise.tres`(1~30행 — 조건 칸)와 `data/commissions/variants/dance_booth.tres`(1~36행 — 자세 · 보수 · 한마디 칸), 의뢰인 이름은 **글자 그대로 "검술 사범 아고스티노"**, 그림 `assets/art/clients/agostino.png` | check `import:` · `load:` OK, T572 · T526 · T545 · T520 · T167 PASS |
| 2 | `data/commissions/variants/porter_splash.tres`(새) | D2 · D3. 꼴은 `data/commissions/variants/throw_bet.tres`(1~47행 — 조건 칸 열넷 그대로 · `excluded_flags`는 넣지 않음), 의뢰인 이름 **"품팔이 토마소"**, 그림 `tomaso.png` | T572 · T533 · T167 PASS |
| 3 | `data/commissions/variants/guild_hat.tres` | 14행 `graze_penalty = 0` → `10`, 27행 둘째 문단 한 문장, 43행 `partial_line`(D3) | T572 PASS, T523은 작업 6의 `overlay_tests.gd` 고침과 함께 PASS |
| 4 | `tests/twin_alarm_tests.gd` | ① `LAZY_A_PERFECT`(15~24행)에서 `"variants/guild_hat"` 한 칸을 뺀다 ② T586(D4)을 `list()`에 한 줄 · 함수 하나로 더한다(T582의 셈 함수를 다시 쓴다 — 그 범위는 구현자가 Grep으로 찾아 읽음) | T582 · T586 PASS |
| 5 | `tests/score_script_tests.gd` | ① `guild_hat` 두 줄(402~405행)의 스침을 `PART.TORSO` → `PART.HAT`(지정 부위 스침 — 100 · 70 그대로) ② 셋째 줄 "다른 곳 스침"(몸통 스침 둘 + 창 안 모자 유효타 → 80) ③ `master_sweep` 두 줄(`dance_booth` 줄 454~459행 꼴 — "해냄" 받아냄 둘 + 몸통 유효타 100 / "물러섬" 헛치게 함 둘 → 50) ④ `porter_splash` 두 줄(이 파일의 `throw_match` 줄 꼴 — "해냄" · "들킴") ⑤ `ROW_COUNT` 197 → **202**, `KIND_COUNT` 13 그대로 | T490 PASS |
| 6 | 전수 표 넷 | `tests/swap_tests.gd` 17~28행 — `PLANNED_SWAPS`에 `"master_sweep": {"kind": "provoke", "finish": -1, "count": 2}`, `R08F_SWAPPED`에 한 칸(27행 주석 끝에 "R13b 하나 — 갈음 아닌 새 판") · `tests/counter_art_tests.gd` 9~46행 `PORTRAITS`에 두 줄 · `tests/stage_tests.gd` `ASSIGNED`(11~49행)에 `piazza` · `alley` · `tests/second_opponent_tests.gd` 142행 목록에 두 파일 · `tests/commission_tests.gd` 832행 `seen == 7` → `8`(메시지 기대 값도). **v2 더함(검토 T1~T3)**: ① 의뢰 트리 수 세 줄 `== 124` → `126`(메시지의 기대 값도) — `tests/provoke_tests.gd` 330행(T520 ④) · `tests/sequence_tests.gd` 193행(T514 ④) · `tests/timed_tests.gd` 240행(T517 ④) ② `tests/audio_tests.gd` 1357~1369행 `sly` 목록에 `"res://data/commissions/variants/porter_splash.tres"` 한 줄(결정 6209의 글자 그대로 나열 — D2의 음악 칸 `mus_duel_sly`는 그대로 둔다) ③ `tests/overlay_tests.gd` `R08E_FILES`(21행 `"guild_hat"`)에 `"graze": 10` 칸, 80행의 `tp.graze_penalty == 0`을 `tp.graze_penalty == int(row.get("graze", 0))`로(메시지도), 그 줄 위에 주석 한 줄 `# R13b decision 5410: guild_hat turns on graze_penalty.` | T526 · T77 · T78 · T533 · T520 · T514 · T517 · T6173 · T523 PASS. 그 밖에 의뢰 수 · 상대별 목록을 박은 표가 실패하면 같은 꼴로 줄을 더하고 표 이름을 보고(범위 밖 고침은 하지 않음) |
| 7 | `docs/story/characters.md` | bruno(114행 "나오는 판")에 두 경로(의뢰인 이름을 괄호로, "날 목록은 R13i"), agostino(216행 "의뢰인" 묶음)에 `master_sweep`, tomaso(275행)에 `porter_splash` — 백틱 경로. 다른 칸 0줄 | T423 · T425 PASS |
| 8 | `tests/ui_shots.gd` · `tests/impact.psd1` | ① 찍기 셋(D6): `_counter_sequel`(1189~1195행)로 `guild_hat` 22일차 · 새 판 둘 12일차, 이름 `counter-r13b-guild` · `-sweep` · `-splash`, 찍기 목록(120~136행 꼴)에 등록. 둘째 문단이 보이는 꼴(D6) ② `impact.psd1` 38행 `commissions` 규칙의 `Ui`에 `'counter-r13b'` ③ 같은 규칙의 `Tests`에 `'twin_alarm_tests'` · `'provoke_tests'` · `'sequence_tests'` · `'audio_tests'`(2026-12-21 38행을 읽음 — 넷 다 그 규칙에 없다. `timed_tests`는 이미 있어 넣지 않음. 의뢰 하나만 고치는 다음 덧계획에서도 쌍둥이 래칫 · 의뢰 수 · 음악 목록이 돈다) | `tests\check.ps1 -DryRun` 표 검사 OK |
| 9 | `tests/verify.ps1` | 걸음 다섯(셋 + 예비 둘) — 이름 표(121행 줄 끝)와 인자 표(`$extra`, 526~532행 r13a 줄 뒤 — 주석 `# Plan R13b decision 5411 · 5413: …` 한 줄), 642행 꼴로 다섯이면 `'^(stat|score|modscore|parts),'` 줄을 내보냄. 인자는 아래 "봇 걸음" | `-DryRun` OK |
| 10 | 구현자 ㄴ — 잰 값 | ① `tests/difficulty_path_tests.gd` 11행 `"guild_hat": [L_hat, 7, "r13bguildhat"]` ② D5가 종을 옮기면 `guild_hat.tres` 20행 `bell_sec`와 작업 5의 "늦음" 줄 시각(종 + 25) ③ (조건부 — 기대는 할 일 없음) 확인 ③의 `walkpin`이 `UNDER`로 줄었을 때만 `tests/story_walk.gd`의 `MIX_PINS` 그 칸만 새 값으로 ④ 장 눈 판정이 넘침이면 그 문단을 줄임. 다른 줄 0 | 확인 ⑤ |

### 봇 걸음 (작업 9 — `run_duel_stats.ps1`, 모두 `-Opening 3 -Nine -Runs 60 -Tier 7` — 브루노의 22일차 화면 단, `r11r2lenguild`와 같음)

| 이름 | 의뢰 | 다른 인자 | 볼 것 |
|---|---|---|---|
| `r13bsweep` | `res://data/commissions/variants/master_sweep.tres` | `-Habits -Provoke low`(`r08dlegwise` 꼴 — 브루노의 트리거는 다리) | 아는 손 100점 ≥ 30/60 · 평균 30~150초 |
| `r13bsplash` | `res://data/commissions/variants/porter_splash.tres` | `-Finisher off -Throw ready`(`r09bbaker` 꼴, `-Nine` 빼도 됨 — 모델과 맞춤) | 같음 |
| `r13bguildhat` | `res://data/commissions/variants/guild_hat.tres` | `-Counter hand -Finisher top -Early 0.2`(모자 판의 칼 쪽 윗줄 = 군모만 스침) | 같음 + 평균 판 길이 L_hat(D5) |
| (기존) `r11r2lenguild` | `guild_hat` | 그대로 | 칸을 켠 뒤 옛 길의 점수 · 길이 — E5 견줌 |

- 예비 걸음 둘 `r13bsweep4` · `r13bsplash4`(위와 같은 인자에 `-Tier 4`)도 작업 9에 함께 넣어 둔다 — 메인이 걸음을 고쳐 돌리지 않게. `-Tier 7`에서 100점 < 30/60일 때만 돌려 "R13i는 단 4 이하의 날에만 깐다"로 적는다. 단 4에서도 모자라면 그 판과 표 줄을 빼고 보고한다.

## 확인 (메인 — 모두 `C:\godot\bravi-r02b`에서 전경, `PARTIAL`이면 같은 명령을 다시)

| # | 명령 | 기대 요약 |
|---|---|---|
| ① | `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-r02b\tests\check.ps1 -Turn rules -Base HEAD -Head HEAD -Tests twin_alarm -Budget 450` (ㄱ 뒤 — 새 `.tres` 둘의 가져오기 먼저) | `import: OK` · `load: OK`, T582 · T586 PASS |
| ② | `… check.ps1 -Turn rules -Budget 450` | `CHECK: OK`(impact.psd1 · verify.ps1이 바뀌어 Full로 돈다) — T490 · T514 · T517 · T520 · T523 · T526 · T533 · T572 · T573 · T582 · T586 · T601 · T6173 PASS, `storygold` · `storygold100` SAME, UI는 `select*` diff · `counter-r13b-*` new 셋만. `pagestat` 평균이 R13a 값 이하. 메인은 `counter-r13b-*` PNG 셋을 새 sonnet 에이전트에게 넘겨 "글이 말풍선 안 · 잘림 없음 · 둘째 문단이 보임"의 판정 줄만 받는다 |
| ③ | `… check.ps1 -Turn rules -Long -Budget 450 -LogDir C:\godot\.bravi-r13b-log1` | `storygold500` SAME, 단계 로그 `main-storygold500\storygold500.log`를 `^walkpin,` · `^walkday3,always,(1-7\|8-30),`로 Grep — 기대는 `SAME`(`MIX_PINS "8-30\|twin_a"`는 A 만점 판이 둘 이상인 날의 수라 22일차 앞 셋 `guild_hat \| market_silvio \| first_blood`에서 `guild_hat`이 빠져도 둘 — 10 그대로, tech 검토 1회차), 다른 칸이 `UNDER`면 작업 10 ③, `FAIL` 없음 |
| ④ | `… check.ps1 -Turn rules -Base HEAD -Head HEAD -Bots r13bsweep,r13bsplash,r13bguildhat,r11r2lenguild -Budget 450` | 걸음마다 OK, `score,` · `stat,` 줄로 위 표의 문 |
| ⑤ | ㄴ 뒤 `… check.ps1 -Turn rules -Budget 450` (③이 UNDER였으면 `-Long … -LogDir C:\godot\.bravi-r13b-log2`도) | `CHECK: OK` — T573이 새 L로 PASS, `walkpin`이 1-7 · 8-30 · 1-30에서 다 `SAME` |
| ⑥ | 문서 커밋 앞 `… check.ps1 -Turn rules -Full -Budget 450` | `CHECK: OK`(다음 덧계획의 바탕 키) |

- 로그 폴더는 나무 밖에 둔다. 커밋은 계획 · 코드/데이터(ㄱ과 ㄴ을 따로 둬도 됨) · 문서로 나눈다.

## 완료 기준

1. 쌍둥이 경보가 준다: `LAZY_A_PERFECT` 34(R13a 35), `LAZY_B_PERFECT` 27 — T582 PASS. 새 판 둘과 `guild_hat`이 두 대본으로 만점 아님 — T586 PASS.
2. 새 판 둘이 연습 화면에 서고 실제 일정에 없다(T586 ② ③), `select*` 장만 diff.
3. 봇: `r13bsweep` · `r13bsplash` · `r13bguildhat` 아는 손 100점 ≥ 30/60 · 평균 30~150초(또는 D5 · 단 4의 길과 그 까닭). 보고서에 `guild_hat`의 옛 길(`r11r2lenguild`)과 새 길의 점수 · 평균 길이를 나란히(E5 — R13d가 정함). 종을 옮겼으면(D5의 예상된 길) 새 종 · "늦음" 줄 시각이 30~150초 안임을 함께 적는다.
4. 사연: 세 판의 문단이 110 안 · 280 안 · 숫자 없음(새 판), T572 · T117 · T601 PASS, 카운터 장 셋 눈 판정 통과.
5. 노트 세 사람의 "나오는 판" 줄 — T423 · T425 PASS. `scripts/` 0줄(`git diff --stat <가지 바탕> -- scripts`가 빔).

## 위험

- **W1 `guild_hat`의 충실한 길이 종을 못 넘김**: 군모만 스치면 스침이 느려(클라라 +30초) 종 75초에 걸릴 수 있다. D5의 차례(그대로 → 종을 1.05 L로 → 칸을 끄고 사용자에게) — 종을 옮기는 둘째 단계가 예상된 길이라 ㄴ(작업 10 ②)은 거의 늘 돈다고 보고 메인이 시간을 잡는다. 칸을 끄면 완료 기준 1의 A 35 → 34가 안 서니 그때는 "1~30일에 켤 판이 없음"을 보고서 4번에 올린다.
- **W2 브루노의 휩쓸기가 져 주기를 어렵게 함**: 단 7의 큰 칼에 "막는 척 · 몇 번 닿기"가 들킬 수 있다 — 봇 표 아래의 단 4 길.
- **W3 합칠 때 표가 부딪침**: 작업 6의 전수 표와 `characters.md`는 스토리 나무도 줄을 더하는 곳 — 합칠 때 두 쪽 줄을 다 남기면 된다(작업 0 ④가 미리 본다). `guild_hat`은 그쪽도 같은 글이라 이쪽 글이 이긴다.

## 사용자 결정 필요

- (비차단) 1~30일 안에서 켤 판이 `guild_hat` 하나뿐이다. 31일 뒤의 지정 부위 판(예: `saffron_hand` 31일차 — 사연 "다른 데를 베면 저까지 시장에서 쫓겨납니다", 다만 찌르기 금지 감점이 이미 있음)까지 넓힐지는 감점을 늘리는 일이라 대신 고르지 않는다. 답이 없으면 넓히지 않고, 쌍둥이를 더 줄이는 몫은 R13d · R13k(가산)가 맡는다. 넓히라는 답이면 그 판마다 D1 표의 한 줄과 봇 한 걸음이 더해진다.
- 다음 단계로 넘어가는 결정은 없다.

## 다음 덧계획에 넘기는 것

- R13i: 새 판 둘을 1~30일에 깔 때 T586 ②를 "있음"으로 뒤집고, 봇이 단 4 길이었으면 그 단의 날까지만, `porter_splash`는 `tomaso_helped` 뒤로 둘지(노트 tomaso S0), 굴리엘모(07)의 "버릇을 부르지 마라" 판의 자리(E9 넷째 자리).
- R13d: `guild_hat`의 시간 손해(완료 기준 3의 견줌)를 E5의 정함에 넣는다.
