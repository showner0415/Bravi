# 090 — 견습 고용: 줄 밖 손님을 화면 밖에서 맡는 일손 · 견습 탭 · 장부 줄 · 걷기

- 계획 번호 090, 버전 **v1.1**(2026-12-11)
- **실행 끝(2026-12-11)** — 결정 2677~2688 · 보고서 `docs/reports/090-apprentice.md` · 커밋 C1 `0d85453` · C2 `68a2db5` · C3 `ef70df6` · C4 `8ff743f` · C4b `fec0789`. 구현 중 `APPRENTICE_HEAD` 글은 "그중 견습이 맡은 일 — "로 맞춤.
- v1.1 고침(메인 — 결정 7110): tech T1(장부 판 넘침 — 남는 높이 약 42px에 두 줄 약 77px) → 2683의 배치를 줄 수가 늘지 않는 꼴로 바꿈(견습 글은 `MissedLine`의 꼬리, 견습의 돈은 `Income` · `Rent` 줄에 실음, 넘칠 때의 줄인 꼴은 수만 적는 꼬리), 2b · 2c(T448 ① ② ③)를 그 배치에 맞춤. 비차단 제안 셋을 받음: `apprentice_takes` ④는 `reputation_effect.get("success", 0) >= 0`, T447 ②는 `side_tales`도 봄, V2 보고에 half · halfb의 "견습 순몫 ÷ 플레이어 하루 순이익" 정보 줄(기준 아님)
- 단계: 1~6단계 끝, 진행 중 ① 메인 스토리(로드맵 `docs/plans/074-story-expansion-roadmap.md` 2026 · 397행의 090 줄, `docs/plans/091-long-run-roadmap.md` 2178 · 333~339행). 단계를 넘지 않는다.
- 번호: 결정 **2677~2688**(후보), 새 테스트 id **T446 · T447 · T448**
- 작업 나무 `C:\godot\bravi-096e2`, 가지 `story-090`(바탕 `story-089` f9287ab — 089의 `-Full` OK, 테스트 416 · UI 162). 차례표 이름 `story-096e2`. 걷기 산출 폴더 `C:\godot\bravi-090-gold\`(나무 밖)
- 검토: **두 검토**(판정 · 경제 · 하루 규칙이 걸린다 — 074 397행)

## 사용자에게 물을 것

없음. 견습의 규칙 · 값 · 첫 얼굴은 074 2026(354행 "니노가 견습 고용의 첫 얼굴인지는 090이 고르고 072가 받는다")이 090에 맡겼고, 아래 결정은 모두 **메인이 대신 고름**이다. 값의 느낌은 1막 끝 판 S-L-2(091 370행)에 물음 한 줄로 얹는다(C5).

## 근거

- **074 2026**(352~354행) · 결정 2026: 견습은 **화면 밖의 되풀이 판만** 맡고(결과를 수로 정함 — 돈이 들고 들어옴), 플레이어의 하루 결투 셋은 그대로(완료 기준 8), **이야기 · 장의 손님은 맡지 않는다**(비율 · 매듭의 셈이 흔들리지 않게). 조건 협상은 규칙 갈래. 074 397행의 완료 확인: 하루 결투 셋 그대로(걷기), 비율 · 매듭이 견습 전후로 같다(`walkratio` · `walkknot`), 저장 예산 테스트 통과, UI 찍기 장. 그림 0(고르면 1 · 2 — 결정 2023). R16(441행): 견습이 이야기 · 장 손님을 맡으면 비율 · 매듭이 흔들린다.
- **091 2178**(333~339행): 견습은 **2막의 장치** — 니노의 견습 청함(072 — 1막 `kept`)과 이어지되 줄거리의 축이 아니라 가게의 일손. 경제 · 하루 규칙이라 규칙 갈래에 알린다.
- **072가 받을 것**(074 398행): 엔딩 · `story.apprentice_asked` · 니노 견습의 자리(① 도장과 이음)는 072가 만든다 — 090은 그 표시를 만들지 않는다. 인물 노트(`docs/story/characters.md` 378~387행): 니노는 **칼 든 손을 잃은** 옛 결투사로 필경사가 되었고(385행), 엔딩 뒤 방향은 "카운터에서 사연을 받아 적는다"(387행). 이름 있는 인물은 모두 입체 노트가 있어야 한다(결정 2156~2160).
- **089가 깔아 둔 것**(계획 · 보고서 `docs/plans/089-shop-goods-and-daily-spend.md` · `docs/reports/089-…`, 결정 2666~2676): `Closing.BRANCH_TABS`의 `apprentice`(물건이 들어오면 탭이 저절로 선다 — 2674), 탭마다 여섯 줄(`SHOP_TAB_ROWS`, T444 ③은 실제 목록의 갈래를 장비 · 훈련 · 가게로 묶음 — 090이 푼다), T444(움직이면 안 되는 속성 — 2671), 걷기 `run_story_walk.ps1 -Shop lasting|daily`(`walkbuy` · `walkshop` · `walkshopend`, 사는 손은 열린 오래 가는 물건을 싼 것부터). 089의 걷기: 늘 해냄 다 산 날 78(명장의 칼 9500), 사범 6 · 임대 13 · 간판 31일차. 089 D(사는 · 안 사는 걷기의 줄 327줄 SAME)가 090 D의 바탕.
- **지금의 하루**(`scripts/economy/day_state.gd`): 손님은 차례로 오고 결투가 차면 **남은 손님은 돌아간다**(8행). 폐점 요약의 `missed` = 손님 수 − 결과 − 돌려보냄(935행) = 줄 끝의 만나지 못한 손님. 못 만난 **이야기** 손님만 다른 날 다시 선다(`TaleLine`) — 되풀이 손님은 표시 없이 그냥 돌아간다(`tale_line.gd` 131행 주석). 평판 · 표시 · 해낸 수(`StoryLine.tally`)는 `finish_duel`(750~805행)에서만 움직이고, 손님 수는 그날 아침의 별로 정한다(`_guests_for` 393행).
- **장 5의 끝**(`data/story/chapter_05.tres` id `edict`, `min_day = 60` · `latest_day = 80`): 끝마다 `story.end.edict.<kept|failed|declined>`가 선다(`StoryLine._closed` 401~407행 — 열쇠 판의 정산 · 돌려보냄 · 폐점에서). 1막이 끝났다는 표시로 쓸 수 있는 것이 이 셋뿐이다(2막의 장이 아직 없어 `story.act.2`는 서지 않는다).
- **물건의 틀**(`scripts/economy/upgrade_data.gd`): 물건 하나 = 대상 규칙의 숫자 속성 하나(결정 47), 잠금은 `unlock_flag` 하나(정확히 그 글). 가진 것은 열림과 상관없이 일한다(1261). 오늘 열린 물건(`_unlocked_today`)은 부상 표시(`_mark_injury_lost` 886~897행)만 센다.
- **저장**: 꼴 `{"version":1, day, money, owned, reputation, dice_seed, flags}`(639~651행, T318 627행이 열쇠 일곱을 본다), 표시 예산 T236(`tests/story_tests.gd` 802~858행 — ④는 물건의 `unlock_flag` 수를 센다).
- **2650**(사용자 답 없음 — (가) 늘 해냄 `walkratio,1-end` 40%): 090이 손으로 짠 판의 비율을 묽히지 않는지 견습 있음 · 없음으로 견준다 → 2685 기준 D.
- 경제의 크기(089 걷기): 늘 해냄 하루 순이익 약 150~160, 반반 약 40. 되풀이 의뢰의 기본 보수는 대개 35~70(`data/commissions/variants/*.tres`).

## 목표와 범위

이번 계획으로 확인할 결과:

1. **1막이 끝난 그 폐점**(장 5 `edict`의 끝 표시 셋 가운데 하나가 선 날)에 가게의 **견습 탭**이 "새로 들어왔다"로 열리고, 거기서 **견습 들이기**(하루 둘을 맡음)와 그 뒤의 **견습의 수련**(해낼 때가 늘어남)을 산다.
2. 견습을 들인 가게는 폐점마다 **그날 줄 끝에서 돌아간 되풀이 손님** 가운데 둘까지를 화면 밖에서 맡는다. 해내면 그 의뢰의 기본 보수 일부가 들어오고, 맡은 판마다 품삯이 나간다. 장부 쪽에 누구의 일을 해냈는지 · 놓쳤는지 한 줄과 견습의 손익 한 줄이 선다.
3. **플레이어의 하루는 한 줄도 다르지 않다**: 하루 결투 셋, 손님 수 · 차례, 평판, 표시(이야기 · 장 · 연계의 매듭), 해낸 수가 견습 있음 · 없음에서 같다 — 걷기의 `walk` · `walkchap` · `band` · `bandend` · `walkratio` · `walkgap` · `walkqueue` · `walkknot` · `walkfoe*` 줄이 글자까지 같다(돈 칸만 다르다).
4. 견습의 몫은 **잘 해내는 가게에 크고, 못 해내는 가게에 손해가 아니다**: 늘 해냄 손의 견습 하루 순몫이 +15 ~ +45(플레이어 하루의 1/3 아래), 반반 손은 0 이상(2685).
5. 저장 꼴 · 버전 · 표시 예산이 그대로다(견습의 하루는 저장하지 않고 주사위로 다시 지어진다 — 2682). 견습이 없는 가게(물건 없음)는 지금과 한 줄도 다르게 돌지 않는다(`storygold` · `storygold100` SAME).

범위 밖: 견습의 이름 · 얼굴 · 그림(2684 — 대안으로만), 니노의 견습 청함과 `story.apprentice_asked`(072), 카운터 · 정산 화면의 견습(카운터는 규칙 갈래의 파일 `scripts/commission/counter.gd` — 0줄), 플레이어가 손님을 골라 견습에게 넘기기(카운터를 고쳐야 한다 — 2678 대안), 견습이 평판 · 표시를 움직이는 길, 결투 판정(`scripts/duel/` 0줄), 견습 둘째 · 품삯 깎는 물건(2687 — 막 로드맵이 더할 때).

## 설계 결정

모두 **메인이 대신 고름**(074 2026이 090에 맡김). 값은 2686의 걷기로 한 번 다듬는다.

### 2677. 견습이 맡는 손님 — 그날 줄 끝에서 돌아간 되풀이 손님만

- 폐점에 들어설 때 **만나지 못한 손님**(요약의 `missed` — 줄의 끝 `missed`자리, `commission_count() − missed` ~ `commission_count() − 1`) 가운데, 줄 차례로 **맡을 수 있는 손님**을 `apprentice_jobs`(2679)까지 맡는다. 손님이 아무도 없이 곧바로 폐점한 날(`_begin_day` 878행)은 줄 전부가 `missed`라 셈이 그대로 맞는다.
- 맡을 수 있는 손님(`DayState.apprentice_takes(commission, tales) -> bool`, static): ① null이 아님 ② **짝 자리가 아님**(`partner == null` — 편 들기는 플레이어의 선택) ③ **이야기 · 장의 손님이 아님**(`TaleLine.find(tales, commission) == null` — 074 2026 · R16. 장의 열쇠 · 곁은 이야기라 함께 걸린다, T447 ②가 실제 데이터로 지킨다) ④ **궂은일이 아님**(`reputation_effect["success"] >= 0` — 평판을 안 움직이는 견습이 궂은일을 해내면 이름 없이 남의 몫을 깎는 길이 된다) ⑤ `base_reward > 0`.
- 맡지 않는 것: **돌려보낸 손님**(플레이어가 거절한 일을 견습이 하지 않는다 — 돌려보냄은 `missed`에 안 든다), **그날 오지 않은 손님**(손님 수 밖 — `commission_count()` 뒤), 앞자리에서 플레이어가 만난 손님.
- 까닭: 이 손님들은 견습이 없어도 그냥 돌아가는 손님이다(되풀이 손님은 표시 없이 돌아가고 다른 날 다시 서지 않는다). 그래서 견습이 맡아도 **줄 · 이야기 · 표시가 하나도 안 바뀐다** — 074 397행 완료 확인의 "비율 · 매듭이 견습 전후로 같다"가 셈이 아니라 구조로 선다. 부상으로 결투를 잃은 날은 돌아가는 손님이 늘어 견습이 조금 메운다(받아들임 — 치료비 · 평판은 그대로).
- 대안(기각): 카운터에 "견습에게 맡긴다" 버튼으로 플레이어가 고르게 하기 — 고를 거리가 생기지만 카운터(`counter.gd` — 규칙 갈래의 파일)를 고치고, 고른 손님이 플레이어의 줄에서 빠져 걷기의 줄이 갈린다. 2막에서 견습이 더 자라면 다시 볼 거리로 BACKLOG(C5).
- 되돌리기: 쉽다(static 함수 하나의 조건).

### 2678. 견습의 하루 — 주사위 하나, 해내면 기본 보수의 몫, 판마다 품삯. 평판 · 표시는 0

- 맡은 손님마다(줄의 자리 `slot`): 주사위 `apprentice_roll(slot)` = `RandomNumberGenerator` 씨앗 `dice_seed * 1000003 + day_number * 1009 + 600 + slot`, `randi_range(0, 99)`(흥정 `haggle_roll` 610행의 꼴 — 600을 더해 그날 흥정 주사위의 씨앗과 겹치지 않는다. 손님 수는 600보다 훨씬 작다). **해냄** = 주사위 < `clampi(apprentice_skill, 0, 100)`.
- 해내면 **몫** = `round_div(commission.base_reward, clampi(apprentice_pay_percent, 0, 100), 100)`. 팁 · 별의 덧붙임 · 물건의 덧붙임(`base_bonus_percent` · `tip_bonus_percent`)은 없다 — 견습의 수는 다른 물건과 섞이지 않게 따로 읽히고 따로 다듬는다. 못 해내면 0.
- **품삯** = 맡은 판마다 `maxi(apprentice_wage, 0)`(해내든 못 해내든). 쉰 날(맡을 손님 없음)은 품삯도 0 — 견습이 못 해내는 가게에 덫이 되지 않게(2685 F).
- 폐점에서 `money += 몫 − 품삯`(지출을 뺀 바로 뒤). 요약의 `profit`에 더하고 `money_after`가 그 뒤의 소지금. `income`(결투 수입) · `expenses`는 그대로다.
- **움직이지 않는 것**: 평판, `flags`(의뢰의 `sets_flags` · `success_flags`를 적지 않는다 — 그 손님의 속편은 견습으로 열리지 않는다), 해낸 수(`StoryLine.tally`), 이야기 줄(`TaleLine`), 다친 판 · 치료비 · 남은 결투. 견습의 결과는 `results`에 들지 않는다.
- 까닭: 평판이 움직이면 내일의 별 → 손님 수 → 줄이 바뀐다(`_guests_for`). 표시가 움직이면 속편 · 매듭이 바뀐다. 둘 다 막아야 "견습 전후로 같다"가 선다. 이야기로는 "손님은 이 가게의 대리인이 아니라 견습에게 맡긴 것을 안다 — 이름이 오가지 않는다".
- 결투는 돌리지 않는다(`scripts/duel/` 0줄 · 봇 0). 결과는 수로만 정한다(074 2026 "결과를 수로 정함").
- 되돌리기: 쉽다(함수 하나 · 규칙 칸 넷).

### 2679. 경제 규칙의 새 칸 넷 (`EconomyRules`, 값은 `data/economy_rules.tres`)

| 칸 | 스크립트 기본 | `.tres` 값 | 뜻 |
|---|---|---|---|
| `apprentice_jobs` | 0 | (적지 않음 — 0) | 견습이 하루에 맡는 손님 수. 0이면 견습이 없다 — 물건(2680)이 더한다 |
| `apprentice_skill` | 0 | **60** | 해낼 확률(%). 수련(2680)이 더한다 |
| `apprentice_pay_percent` | 0 | **80** | 해냈을 때 기본 보수의 몫(%) |
| `apprentice_wage` | 0 | **8** | 맡은 판마다의 품삯 |

- 기본 0: 칸이 없던 옛 규칙 · 테스트의 사본 규칙에서 견습은 없고 한 줄도 다르게 돌지 않는다. `apprentice_jobs`가 0이면 `_apprentice_day()`는 빈 사전을 돌려주고 요약에 열쇠가 서지 않는다.
- 손셈(기본 보수 45 — 되풀이 의뢰의 가운데): 한 판의 기대 = 0.6 × 36 − 8 = **+13.6**, 수련 뒤(80%) 0.8 × 36 − 8 = **+20.8**. 하루 둘이면 +27 · +41.6 — 늘 해냄의 하루 순이익(~150)의 1/3 아래(2685 E2의 상한 45의 까닭: 견습이 플레이어의 결투보다 큰 돈줄이 되면 재미의 중심이 비는 쪽으로 기운다).
- 되돌리기: 쉽다(`.tres` 값).

### 2680. 물건 둘과 자리

| id (`data/upgrades/`) | 이름 | 갈래 | 대상 · 속성 · 양 | 값 | 설명 | 잠김(2681) · 잠긴 글 |
|---|---|---|---|---|---|---|
| `apprentice_hire` | 견습 들이기 | 견습 | ECONOMY `apprentice_jobs` +2 | **1500** | 젊은 검사를 들인다 — 그날 돌아간 손님 둘의 판을 대신 맡는다 | `unlock_any` = `story.end.edict.kept` · `.failed` · `.declined` / "큰 판 하나가 매듭지어지면 사람을 들일 수 있다" |
| `apprentice_drill` | 견습의 수련 | 견습 | ECONOMY `apprentice_skill` +20 | **1000** | 견습을 가르친다 — 맡은 판을 해낼 때가 늘어난다 | `requires_owned` = `apprentice_hire` / "견습을 들인 뒤에 가르칠 수 있다" |

- 카탈로그 차례(`data/upgrade_catalog.tres`): `…, signboard, apprentice_hire, apprentice_drill, fencing_manual` — **교본이 끝**(415 · 1241, T310 241행이 지킨다). 견습 탭 안은 들이기 → 수련.
- 열림을 1막의 끝으로: 2막의 장치(2178)이고, 1막의 끝 표시는 장 5의 끝 셋뿐이다(근거). 해냄 · 못 해냄 · 거절 어느 끝에도 선다 — 니노의 청함(072, kept)과 따로 선다(2684). 장 5가 끝나지 않는 가게는 견습이 서지 않는다(위험 R6).
- 값: 들이기 1500 · 수련 1000 → 늘 해냄 손이 연 밤에 둘 다 산다(089 걷기 — 60일대의 소지금은 수천). 둘의 합 2500은 2685 E2의 하루 +41에서 60일쯤이면 돌아온다(긴 일정 ~400일).
- 이름 · 설명 · 잠긴 글의 폭: "견습 들이기 — 값 1500 · 새로 들어왔다"가 `BUY_BUTTON_WIDTH` 500에 든다(089 2666과 같은 길이). 잠긴 글에 금지어("다치 · 부상 · 결투" — T318) · 조건을 곧이곧대로 적은 말("1막" · "5장") 없음(1271 · 1272).
- 갈래 줄 수: 장비 4 · 훈련 3 · 가게 4 · **견습 2**(T444 ③ — 탭마다 5 이하).
- 되돌리기: 쉽다(`.tres` 둘 · 목록 두 줄).

### 2681. 물건의 새 칸 둘 — `unlock_any` · `requires_owned`, 그리고 "새로 들어왔다"

- `UpgradeData`에 `@export var unlock_any := PackedStringArray()`(비지 않으면 이 표시 가운데 **하나라도** `flags`에 있을 때 선다) · `@export var requires_owned: StringName = &""`(비지 않으면 그 id의 물건을 **가진 뒤에** 선다). 둘 다 비면 지금과 같다.
- `DayState.is_unlocked`(489~490행)는 세 조건의 곱: `unlock_flag`(지금 그대로) · `unlock_any` · `requires_owned`. 가진 것은 열림과 상관없이 일한다(1261 그대로).
- `unlock_flag` 하나로 안 되는 까닭: 1막의 끝 표시가 셋이다. 접두 맞춤(`story.end.edict.`)은 있는 칸의 뜻을 바꾸므로 새 칸으로 적는다.
- **"새로 들어왔다"**: 끝 표시는 낮(열쇠 판의 정산 · 돌려보냄) 또는 폐점(`StoryLine.on_close`)에 선다. 지금의 `_unlocked_today`는 부상 표시만 센다(`_mark_injury_lost`). 새 하루 변수 `_open_morning_any: Array[StringName]`(저장 안 함)를 `_begin_day`에서(876행 `_guest_count` 뒤, 곧바로 폐점하는 갈래 앞) **`unlock_any`가 있는 물건 가운데 열린 것**의 id로 채우고, `_enter_closing`에서 장의 셈(903~909행) 뒤에 `unlock_any`가 있고 지금 열렸고 아침 목록에 없고 `_unlocked_today`에 없는 물건을 목록 차례로 더한다. `unlock_any`가 빈 물건은 이 셈에 안 들어 **부상 표시 · 옛 물건의 길은 한 줄도 다르지 않다**.
- 그래서 1막이 끝난 그 폐점은: 장부 쪽 앞 버튼 "새 물건을 본다"(`_front_shop_text` 465행) → 가게 쪽이 견습 탭으로 열림(`_tab_for_open` 396~398행 — 이 폐점에서 고른 탭이 없으면 오늘 열린 첫 물건의 탭) → "견습 들이기 — 값 1500 · 새로 들어왔다". `closing.gd`의 이 길은 고치지 않는다(089 그대로 읽는다).
- `requires_owned`는 폐점에서 들이기를 사는 순간 수련 줄을 연다 — `refresh_shop`(410~436행)이 살 때마다 열림을 다시 읽으므로 화면 코드는 그대로. 수련은 "새로 들어왔다"를 달지 않는다(산 손이 바로 보고 있다).
- 되돌리기: 쉽다(필드 둘 · 함수 하나의 조건 · 변수 하나).

### 2682. 저장 — 꼴 · 버전 그대로, 견습의 하루는 저장하지 않는다

- 새 열쇠 없음 · `SAVE_VERSION` 1 그대로. 들인 물건은 `owned`의 id(목록 13을 넘지 않음). 견습의 결과는 폐점 요약에만 있고 저장하지 않는다 — 소지금에 이미 들어 있다.
- 하루 중에 그만두고 그날 아침부터 다시 하면 견습의 주사위는 같은 씨앗(가게 · 날 · 자리)이라 **같은 자리의 손님이면 같은 결과**다. 플레이어가 다르게 맡아 줄 끝이 달라지면 맡는 손님이 달라진다(받아들임 — 흥정 주사위와 같은 성질).
- 표시 예산: 견습은 표시를 쓰지 않고, `unlock_any`의 셋은 장의 끝 표시 그대로라 새 표시 0 — T236 ④의 셈(물건의 `unlock_flag` 수)은 그대로 맞다. 옛 저장(물건 열하나의 `owned`)은 그대로 읽힌다(`_known_ids`가 목록에 있는 것만 받음).
- 완료 확인 "저장 예산 테스트 통과" = T236 · T318(열쇠 일곱) · T446 ⑦.

### 2683. 장부 쪽의 견습 줄 두 줄

- 요약에 열쇠 **`apprentice`** = `{"jobs": [{"client_name", "done", "pay"}…], "pay", "wage"}` — `effective_rules().apprentice_jobs > 0`일 때만 선다(없으면 열쇠 자체가 없다 — 장의 칸과 같은 꼴, 942행 주석). 사전은 숫자와 글뿐(347).
- **배치(v1.1 — T1): 줄 수를 늘리지 않는다.** 가장 줄이 많은 폐점(`closing-tale-full`)의 글 바닥이 526, 내용 바닥이 568이라 남는 높이가 약 42px뿐이다. `Closing._build_book`(198~251행), 요약에 `apprentice`가 있을 때만(없으면 아래 모두 지금과 한 글자도 같다):
  - ① **맡은 손님이 있으면** 따로 줄을 세우지 않고 `MissedLine`(221~228행 — 맡은 손님은 `missed`에서 나오니 이 줄은 늘 선다)의 글 꼬리에 `" · "` + `APPRENTICE_HEAD` + 손님마다 "루치아 해냄 +36" / "피포 놓침"을 `", "`로 붙인다. 이때만 `MissedLine`을 `Ui.add_wrapped`로 세운다(글이 길어 한 줄을 넘으면 접힌다 — 접혀도 +25px씩). 노드 이름은 `MissedLine` 그대로.
  - ② **맡은 손님이 없으면**(쉰 날) `ReturnLine` 뒤에 `ApprenticeLine`(18 · DIM) = `APPRENTICE_IDLE`("견습은 맡을 손님이 없어 쉬었다") 한 줄.
  - ③ 요약에 `apprentice`가 있으면 장부 줄 앞의 빈 칸 `gap`(235~237행)을 10 → 0으로(①의 접힘 · ②의 한 줄 몫을 낸다 — 최악 526 + 50 − 10 = 566 ≤ 568).
  - ④ **장부 줄은 더하지 않는다.** 맡은 손님이 있으면 `Income` 줄의 글을 `APPRENTICE_INCOME`("수입  (견습 +%d)" — 견습의 몫), 값을 `income + pay`로, `Rent` 줄의 글을 `APPRENTICE_RENT`("임대료 · 품삯  (%d)" — 품삯), 값을 `rent + wage`로 적는다(노드 이름 `Income` · `Rent` 그대로 — 줄을 더하면 눈으로 셈이 맞는다: 수입 − 임대료 · 품삯 − 치료비 = 손익). 쉰 날은 두 줄 다 지금 글. `Profit`은 요약의 `profit`(이미 견습을 더한 값)을 그대로 읽는다.
- 상수(`closing.gd` 상수 9~24행 곁): `APPRENTICE_HEAD := "그중 견습이 맡은 일 — "` · `APPRENTICE_DONE := "%s 해냄 +%d"` · `APPRENTICE_MISSED := "%s 놓침"` · `APPRENTICE_IDLE` · `APPRENTICE_INCOME := "수입  (견습 +%d)"` · `APPRENTICE_RENT := "임대료 · 품삯  (%d)"` · `APPRENTICE_SHORT := "해냄 %d · 놓침 %d"`.
- 그래도 판이 넘칠 때(`closing-result-apprentice-full`의 `book,` 줄이 584를 넘으면): ①의 꼬리에서 손님 이름을 빼고 `APPRENTICE_HEAD` + `APPRENTICE_SHORT`로 줄인다(글이 짧아져 접힌 줄이 줄어든다 — 구현자가 바꾸고 보고, 이 계획 안의 갈래).
- 소리: 새 소리 0. 장부 줄 소리(`_play_sounds` 118행 — rent · medical · profit)는 그대로.
- 072의 자리: `APPRENTICE_HEAD`는 상수 하나 — 072가 `story.apprentice_asked`일 때 니노가 적는 줄로 바꿀 수 있는 자리(2684). 090은 그 갈래를 만들지 않는다.

### 2684. 첫 얼굴과 글 — 이름 없는 젊은 검사, 니노가 아니다 (그림 0)

- 견습 고용의 첫 얼굴은 **니노가 아니다**(074 354행이 090에 맡긴 고름). 까닭: ① 니노는 칼 든 손을 잃었다(노트 385행) — 화면 밖에서 판을 치르는 일손이 될 수 없다. ② 견습은 1막의 세 끝 모두에서 선다 — 니노의 청함은 `kept`에만 있다(072). ③ 이름 있는 인물이면 입체 노트 · 그림이 따라온다(2156~2160 · 2023) — 일손은 이름이 없어도 장부 줄로 읽힌다.
- **니노와 맞물림**: 니노의 청함(072)은 **펜 쪽 견습**(장부와 카운터 — 노트 387행 "카운터에서 사연을 받아 적는다")으로 받을 수 있게 남긴다. 090의 글은 그것과 부딪히지 않게: 견습은 "젊은 검사"이고 어디서 왔는지 적지 않는다(① 도장 연계 `knot.dojo`가 못 해냄으로 끝난 가게에도 서야 한다), 장부 줄의 머리는 한 상수(2683). C5가 노트의 니노 S1 줄에 "090: 칼 쓰는 견습은 이름 없는 젊은 검사 — 니노의 청함은 펜 쪽으로(072)" 한 구절.
- 도움말(`scripts/ui/help_book.gd` "가게" 절, 104행 뒤): "나중에 들이는 견습은 그날 돌아간 손님의 판을 대신 맡는다 — 이야기 손님은 맡지 않는다" 한 줄("1막" 같은 말을 쓰지 않는다).
- **대안(기본 0장)**: 견습의 얼굴 1장(장부 줄 곁의 작은 머리) 또는 2장(+ 견습 탭 머리의 그림). 화면 밖의 일손이라 얼굴 없이 읽히고, 072가 니노를 펜 쪽 견습으로 세우면 그때 그 그림이 견습 갈래의 얼굴이 될 수 있다 — 메인이 그림을 고르면 덧계획 090b로.

### 2685. 걷기의 견습 줄과 기준 (재기 전에 정함)

- `-Shop lasting`이 열린 견습 물건을 다른 물건처럼 싼 것부터 산다(사는 손 정책은 그대로 — 수련은 들이기를 가진 뒤에야 열려 순서가 저절로 맞다). 새 줄(점수 손 · `-Shop`일 때만):
  - `walkapp,<손>,<날>,<누계 맡음>,<누계 해냄>,<누계 몫>,<누계 품삯>` — 들인 다음 날부터 7일마다 + 마지막 날.
  - `walkappend,<손>,<연 날|->,<들인 날|->,<수련 날|->,<일한 날>,<쉰 날>,<맡음>,<해냄>,<몫>,<품삯>,<하루 순몫×10|->` — "연 날" = `open_ids`에 `apprentice_hire`가 처음 든 날, "일한 날" = 요약에 `apprentice`가 선 날 수, "쉰 날" = 그 가운데 맡은 손님 0인 날, 하루 순몫×10 = `round((몫 − 품삯) × 10 / 일한 날)`.
- 기준:
  - **A**(089 그대로): `-Shop lasting` always의 `walkshopend` — 다 산 날 `-` 또는 ≥ 75, 66일차에 못 산 것 ≥ 1(물건이 늘어 쉬워질 뿐 — 깨지면 셈의 버그).
  - **D**(줄이 같다 — 074 397행 · 2650): 같은 손에서 `-Shop lasting`과 안 사는 실행의 `walk,` 줄(소지금 칸을 뺀 나머지) · `walkchap` · `band` · `bandend` · `walkratio` · `walkgap` · `walkqueue` · `walkknot` · `walkfoe*` 줄이 **글자까지 같다**. 089 D의 327줄과 같은 고름. `walk,` 줄의 결투 수 칸이 "하루 결투 셋 그대로"를, `walkratio`가 2650의 비율을 본다.
  - **E1**(늘 해냄이 연 밤에 들임): always `들인 날 − 연 날 ≤ 1`.
  - **E2**(잘 해내는 가게의 몫): always 하루 순몫 **+15 ~ +45**(×10이면 150 ~ 450).
  - **E3**(쉬지 않음): always `쉰 날 ≤ 일한 날 / 3`.
  - **F**(못 해내는 가게의 덫이 아님): half · halfb가 들였으면 하루 순몫 **≥ 0**. 100일 안에 못 들였으면 실패가 아니라 보고(들인 날 `-`).
  - **G**(정보, 기준 아님): 손마다 "연 날"이 장 5가 끝난 날과 같다(`walkchap`의 `edict` 끝 날). 다르면 2681의 열림 셈을 보고.
- 걷기는 견습의 일을 따로 흉내내지 않는다 — 게임과 같은 `DayState._enter_closing`이 돌고 걷기는 요약만 읽는다.

### 2686. 값을 다듬는 차례 (메인이 대신 고름 — 한 번만)

- V2에서: E2가 아래면 `apprentice_pay_percent`를 10씩 올린다(100까지), 위면 10씩 내린다(50까지) — `-Shop lasting`만 다시 걷는다. F가 안 서면 `apprentice_wage`를 2씩 내린다(2까지). E1이 안 서면 들이기의 값을 300씩 내린다(900까지). E3가 안 서면 다듬지 않고 보고한다(줄 밖 손님이 적다는 구조의 문제 — 막 로드맵의 몫). 한계까지 가도 안 서면 보고.
- 다듬은 값은 2679 · 2680 표 · T447 · 규칙 문서 · 보고서에 옮긴다.

### 2687. 물건이 움직이면 안 되는 속성 · 견습 갈래의 규칙 (T444 넓힘)

- 2671의 ECONOMY 막을 목록에 `apprentice_pay_percent` · `apprentice_wage`를 더한다(값의 손잡이 — 물건으로 움직이면 E2의 띠를 우회한다. 품삯 깎는 물건이 필요하면 그 계획이 목록을 고친다).
- **견습 갈래 ⇔ `apprentice_` 속성**: `property`가 `apprentice_`로 시작하는 물건은 견습 갈래이고, 견습 갈래의 물건은 `apprentice_` 속성만 움직인다. 견습 물건은 하루치가 아니다.
- T444 ③의 갈래 목록에 견습을 더한다(089가 "견습은 090"으로 남긴 자리).

### 2688. 규칙 갈래에 알림

- 아래 "규칙 갈래에 알릴 파일" 절을 C5의 보고서와 `docs/HANDOFF_BOARDS.md` S-K-4 줄에 옮긴다. BACKLOG R01-5에 "090 끝: 견습 고용(화면 밖 · 줄 밖 되풀이 손님 · 평판 · 표시 0)" 한 구절.

## 작업 목록

구현은 implementer(Sonnet), 커밋 묶음마다 새로. Edit로만 고치고 고친 뒤 다시 읽지 않는다. 세션 폴더 밖의 나무라 고칠 범위를 먼저 한 번 Read한다(`day_state.gd`는 ~960줄 · `closing.gd`는 ~590줄 — 아래 함수와 줄 범위만 읽는다). 범위 밖은 고치지 않고 보고만. 커밋은 메인. 줄 번호는 v1을 쓸 때 읽은 자리(`story-089` f9287ab)다.

### C1 — 견습의 하루와 물건의 새 칸 (코드 · 테스트, 데이터 0)

| # | 대상 | 할 일 | 완료 확인 |
|---|---|---|---|
| 1a | `scripts/economy/economy_rules.gd` 56~58행(`tale_*`) 뒤, 61행 `func` 앞 | 2679의 칸 넷(`@export var … := 0`) + 칸마다 한 줄 주석(뜻 · "0이면 견습이 없다 — 090 2679") | T446 ⑨ |
| 1b | `scripts/economy/upgrade_data.gd` 28~29행(`daily`) 뒤 | `unlock_any` · `requires_owned` + 한 줄 주석씩(2681) | T446 ⑨ |
| 1c | `scripts/economy/day_state.gd` `is_unlocked()` 488~490행 | 2681의 세 조건(주석 488행에 "unlock_any는 하나라도 · requires_owned는 가진 뒤(2681)") | T446 ⑧ |
| 1d | 같은 파일 변수 73~74행(`_unlocked_today`) 뒤 | `_open_morning_any: Array[StringName] = []` + 한 줄 주석(하루의 변수 · 저장 안 함) | T446 ⑧ |
| 1e | 같은 파일 `_begin_day()` 855~881행 | 876행 `_guest_count = …` 뒤 · 878행 `if` 앞에서 `_open_morning_any`를 채운다(`catalog`가 null이면 빈 목록, `unlock_any`가 빈 물건은 건너뜀) | T446 ⑧ |
| 1f | 같은 파일 새 함수(`_mark_injury_lost` 886~897행 뒤): `static func apprentice_takes(commission: Commission, tales: Array) -> bool` · `func apprentice_roll(slot: int) -> int` · `func _apprentice_day() -> Dictionary` · `func _note_opened_any() -> void` | 2677 · 2678 · 2681 그대로. `_apprentice_day`의 `tales`는 `schedule.tales if _tales_on() else []`. 주석은 결정 번호와 "평판 · 표시를 움직이지 않는다(줄이 갈리지 않게 — 2678)" 한 줄 | T446 ② ③ ④ ⑤ ⑥ |
| 1g | 같은 파일 `_enter_closing()` 901~947행 | ① 909행(장의 셈) 뒤에 `_note_opened_any()` ② 921행 `money -= expenses` 뒤에 `var apprentice := _apprentice_day()`, 비지 않으면 `money += pay − wage` ③ `_summary`의 `profit`을 `income − expenses + (pay − wage)`로(견습이 없으면 0을 더함 — 같은 값), 견습이 있으면 `_summary["apprentice"] = apprentice`(`_expire_daily()` 946행 앞) ④ `closing_summary()` 머리 주석(475~478행)에 `apprentice` 한 줄, 파일 머리 주석(12행 근처)에 "견습의 몫과 품삯은 폐점에 들어설 때 한 번(2678)" 한 줄 | T446 ② ⑥ · `storygold` SAME |
| 1h | 새 `tests/apprentice_tests.gd` + `tests/run_tests.gd` `TEST_FILES`(목록 **끝**에 한 줄) + `tests/impact.psd1` `TestChunks` `C` 줄의 **끝**(`'shop_tests'` 뒤) | **T446** 견습의 하루(사본만 — `data/`를 읽지 않는다. 꼴은 `tests/shop_tests.gd`의 `_item` · `_rules` · `_three_fixed`를 본뜬다): 사본 규칙(skill · pay 80 · wage 8을 테스트가 정함), 사본 목록 H(견습 · `apprentice_jobs` +2 · `unlock_any ["t.open"]`) · R(견습 · `apprentice_skill` +40 · `requires_owned` H) · I(가게 · 팁 +0, 탭이 둘이 되게), 사본 하루(의뢰 여섯 c0~c5 · 기본 보수 50 · `base_guests` 0 = 목록 전부) — ① H를 안 가진 하루: 요약에 `apprentice` 없음, 같은 하루를 목록 없이(`catalog` null) 돌린 요약과 열쇠 집합 · 값이 같다 ② H를 가진 하루 · skill 100: c0~c2를 맡아 치르고 폐점 → c3 · c4를 차례로 맡음(c5 안 맡음 — 둘까지), 몫 40 · 40 · 품삯 16, `money_after == money_before − expenses + 64`, `profit == income − expenses + 64` ③ `apprentice_takes`: 짝 자리 · 궂은일(`success` −4) · 이야기(사본 `TaleData`의 `commission`) · 기본 보수 0은 거짓, 맨 의뢰는 참. 하루에서도: c3이 짝 · c4가 궂은일이면 c5만 맡음 ④ 돌려보낸 손님: c0 · c1 맡고 c2 돌려보내고 c3 맡음 → 맡는 것은 c4 · c5(c2 아님) ⑤ skill 0 → 모두 놓침 · 몫 0 · 품삯 16 · 순 −16. 같은 `dice_seed` · 날의 두 `DayState`는 `apprentice` 요약이 같다 ⑥ **줄이 안 갈림**: 같은 하루를 H 있음 · 없음으로 돌려 `flags` · `reputation` · `results` · `tomorrow_guests()` · `saved_state()`의 `money` 밖 칸이 같다. 사본 의뢰 c3에 `sets_flags ["t.seq"]` · `success_flags`를 달아도 견습이 맡은 뒤 `flags`에 없다 ⑦ 저장: 폐점의 `saved_state()` 열쇠 일곱 그대로 · `owned`에 "h", JSON 왕복 → 새 `DayState.restore` → 다음 날 폐점에도 견습이 일함 ⑧ 열림: H는 표시 전 `is_unlocked` 거짓. 아침에 표시가 없고 낮에 `flags.append("t.open")`(장의 끝을 흉내) → 폐점의 `unlocked_today()`에 H. 아침부터 표시가 있으면 `unlocked_today()`에 H 없음. R은 H를 사기 전 잠김, 폐점에서 `buy(H)` 뒤 `can_buy(R)` 참(소지금 넉넉) ⑨ 기본: `UpgradeData.new()`의 `unlock_any` 빔 · `requires_owned == &""`, `EconomyRules.new()`의 새 칸 넷 0 ⑩ 손님 수 밖: 의뢰 여섯 · `base_guests` 4(평판 없음 → 넷이 옴)면 c3 하나만 맡음 | check.ps1 테스트 줄 T446 OK · `storygold` · `storygold100` SAME |

### C2 — 장부 쪽의 견습 줄 (화면 · 테스트)

| # | 대상 | 할 일 | 완료 확인 |
|---|---|---|---|
| 2a | `scripts/economy/closing.gd` 상수 9~24행 곁 | 2683의 상수 다섯 | T448 |
| 2b | 같은 파일 `_build_book()` 198~251행 | 2683의 배치 ①~④(v1.1): `MissedLine`의 꼬리(221~228행) · 쉰 날의 `ApprenticeLine`(233행 뒤) · `gap` 0(235~237행) · `Income` · `Rent` 줄의 글과 값(239 · 240행). 새 장부 줄 없음. 요약에 `apprentice`가 없으면 한 글자도 다르지 않다 | T448 ① ② ③ |
| 2c | `tests/closing_tests.gd` 목록 끝 · 파일 끝 새 **T448** | 사본(T446의 꼴을 이 파일의 `_spawn` · `_node` · `_text` · `_press`로): ① H 없는 폐점 — `ApprenticeLine` 없음, `MissedLine`에 `APPRENTICE_HEAD` 없음, `Income` · `Rent` 줄의 글이 "수입" · "임대료" ② H 있음 · skill 100 — `ApprenticeLine` 없음, `MissedLine` 글이 `APPRENTICE_HEAD`와 c3 · c4의 이름 · "해냄 +40"을 품음, `Income` 줄 글이 `APPRENTICE_INCOME % 80` · 값이 `ledger_amount(income + 80, "+")`, `Rent` 줄 글이 `APPRENTICE_RENT % 16` · 값이 `ledger_amount(rent + 16, "-")`, `Profit` 줄이 요약의 `profit`, `Money` 줄이 `money_start → money_after` ③ 쉰 날(맡을 손님 없음) — `ApprenticeLine == APPRENTICE_IDLE`, `Income` · `Rent` 줄의 글이 "수입" · "임대료" ④ 낮에 `t.open`이 선 폐점 — 앞 버튼 `TO_SHOP_NEW_TEXT`, 가게 쪽이 견습 탭(`ShopTab_apprentice` 눌림)으로 열리고 `Buy_h`가 `NEW_ITEM_TAIL`로 끝남 ⑤ 그 화면에서 `Buy_h`를 누르면 `Desc_r`가 잠긴 글에서 설명으로, `Buy_r`가 눌림(소지금 넉넉) | check.ps1 테스트 줄 T448 OK |

### C3 — 물건 둘 · 규칙 값 · 실제 목록의 단언 · 찍기 · 도움말

| # | 대상 | 할 일 | 완료 확인 |
|---|---|---|---|
| 3a | `data/upgrades/` 새 `apprentice_hire.tres` · `apprentice_drill.tres` | 2680 표 그대로(꼴은 `fencing_manual.tres`, `branch = 3`) | T447 · T444 · T318 |
| 3b | `data/upgrade_catalog.tres` | 2680의 차례(교본 앞), `ext_resource` 둘 · `load_steps` | T310 241행 · `opening_chance_tests`(415) OK |
| 3c | `data/economy_rules.tres` 끝 | `apprentice_skill = 60` · `apprentice_pay_percent = 80` · `apprentice_wage = 8`(`apprentice_jobs`는 적지 않음) | T447 ③ |
| 3d | 실제 목록의 수 · 뜻을 박은 단언 — 아래 **3d 표** | 표의 줄 전부 | check.ps1 OK(T34 · T310 · T313 · T318 · T444 · T445) |
| 3e | `tests/shop_tests.gd` T444 127~164행 | 2687: 132~133행 막을 목록에 둘 더함, 149행 갈래 목록에 `APPRENTICE`(글 "(견습은 090)" 뺌), 새 단언 "`apprentice_` 속성 ⇔ 견습 갈래 · 견습 물건은 하루치 아님" | T444 OK |
| 3f | `tests/apprentice_tests.gd` 새 **T447**(실제 데이터) | ① 견습 갈래의 물건은 둘 — `apprentice_hire`(ECONOMY `apprentice_jobs` · 양 2 · `unlock_flag` 빔 · `unlock_any` = `StoryLine.end_flag("edict", e)`를 e ∈ kept · failed · declined로 지은 셋, 차례 무관) · `apprentice_drill`(ECONOMY `apprentice_skill` · `requires_owned == &"apprentice_hire"` · `unlock_any` 빔), 수련이 들이기 뒤 · 교본이 끝, 둘 다 `lock_note`가 있고 `closing_tests`의 금지어 · "1막" · "5장"을 안 씀 ② 실제 일정(`Session.SCHEDULE_PATH`)의 장에 id `edict`가 있다 · 장마다 `key_tale`의 이야기가 `schedule.tales`에 있어 그 의뢰의 `apprentice_takes(…, schedule.tales)`가 거짓 ③ `data/economy_rules.tres`: `apprentice_jobs == 0`, `1 ≤ apprentice_skill` 이고 `apprentice_skill + 수련의 양 ≤ 100`, `1 ≤ apprentice_pay_percent ≤ 100`, `apprentice_wage ≥ 0` ④ 꼬리 날(`data/days/tail_*.tres` · `tail_b*.tres`)마다 `apprentice_takes(…, schedule.tales)`가 참인 의뢰가 둘 이상(견습이 일할 거리가 있다 — 플래그로 거르기 전의 목록) ⑤ 도움말 "가게" 절에 견습 줄이 있다(`help_book.gd`의 쪽 표에서 "견습" 글) | T447 OK |
| 3g | `tests/impact.psd1` `Rules` 끝(56행 `hand-upgrades` 뒤) | T447이 `data/days/`를 `"%s/%s"`처럼 지은 경로로 읽으면 `@{ Name = 'hand-apprentice'; Glob = @('data/days/*', 'data/upgrades/*'); Tests = @('apprentice_tests'); Steps = @(); Ui = @(); Sim = $false }` 한 줄(`workflow.md` 33행 — 표 검사가 막는다) | 표 검사 통과 |
| 3h | `scripts/ui/help_book.gd` 104행 뒤 | 2684의 한 줄(도움말 판 높이 테스트가 넘치면 보고) | 도움말 테스트 OK |
| 3i | `tests/ui_shots.gd` 장 목록 125~126행 끝 · 1393~1409행 곁 · `_book_lines` 2489~2496행 | 새 장 셋: `closing-shop-tab-apprentice`(`_closing_shop_tab`의 꼴 — 3일차 · 소지금 2000, `_screen` 앞에 `day.flags.append("story.end.edict.kept")` → 들이기 열림 · 수련 잠김) · `closing-result-apprentice`(`_real_closing(false, ["apprentice_hire"], 3)` — 그날의 줄 끝이 비면 쉰 날 줄이 찍힌다, 설명 글에 맡은 수) · `closing-result-apprentice-full`(`_closing_tale_full` 1553~1561행의 하루에 줄 끝 맨 의뢰 둘을 더하고 `day.owned.append(&"apprentice_hire")`를 폐점 앞에 — 가장 줄이 많은 장부 + 견습 둘). `_book_lines`가 이 장에도 `book,` 줄을 찍는다 | check.ps1 `ui` 장 +3 · 표 검사 |
| 3j | `tests/run_ui_shots.ps1` 214~244행 | `$shopRules`: `closing-shop-ward` · `-locked` · `-done` · `-tab-*`의 `buttons` 11 → **13**, `-six` 12 → **14**, `-done`의 `minOff` 10 → **12**, 새 줄 `@{ name = 'closing-shop-tab-apprentice'; buttons = 13; minOff = 1 }`(수련 잠김). 책 판 검사(238~244행)를 `closing-result-apprentice-full`에도(같은 584 한도 — 넘으면 2683의 줄인 꼴로 고치고 보고). 214행 주석의 수를 맞춤. **ASCII만** | check.ps1 `ui` OK |
| 3k | `tests/day_smoke.gd` `_count_shop()` 956~965행 | 960행 갈래를 `upgrade.unlock_flag == "" and upgrade.unlock_any.is_empty() and upgrade.requires_owned == &""`로, `elif`를 `upgrade.unlock_flag != "" and _day1_bit`로(견습 둘은 1일차 가게에 안 섬 — 세지 않음). 그 밖의 스모크 줄은 열림을 `can_buy`로 보므로 그대로 | check.ps1 `smoke` OK |

#### 3d 표 — 실제 목록의 수 · 뜻을 박은 단언

"목록 수" = `catalog.upgrades.size()`(13), "잠김 없는 수" = `unlock_flag == ""` **이고** `unlock_any`가 비고 `requires_owned`가 빈 물건 수(9 — 견습 둘이 빠짐), "표시로 잠긴 것" = 지금 그대로(`unlock_flag == event.injury_duel_lost` — 붕대 · 낙법).

| 파일 · 행 | 지금 | 바꾼 단언 |
|---|---|---|
| `day_tests.gd` T34 605행 | `== 11` | `== 13` |
| `ward_tests.gd` T310 227행 | `size() == 11` | `== 13` |
| T310 243~254행 | `want` 아홉 · "알려진 아홉이 아님" | `want`에 `apprentice_hire [1500, 2.0]` · `apprentice_drill [1000, 20.0]`, 글 "알려진 열하나가 아님". 250행(`unlock_flag == ""`)은 그대로 선다(견습은 `unlock_any` · `requires_owned`로 잠김). 2686으로 값이 바뀌면 이 표도 |
| `ward_tests.gd` `_open_count()` 144~150행 | `unlock_flag == ""` | 위 "잠김 없는 수"의 정의(주석 "잠김 칸 셋이 모두 빈 물건") |
| T313 664~665행 | 다친 1일차 폐점 `shop_upgrades().size() == _list_count()`("목록 전부") | `== _open_count() + _marked_ids().size()`, 글 "(기대 … 잠김 없는 것 + 표시로 잠긴 것)" — 견습 둘은 1일차에 잠긴 채 |
| `closing_tests.gd` T318 614~617행 | `unlock_flag`가 있으면 `lock_note` 있음, 없으면 빈 글 | "잠김 칸(`unlock_flag` · `unlock_any` · `requires_owned`) 가운데 하나라도 있으면 `lock_note`가 있음, 셋 다 비면 빈 글" |
| `closing_tests.gd` T445 ① 770행 | 실제 목록에 `ShopTab_apprentice == null`("물건 없는 갈래(견습)에 탭이 섬") | `ShopTab_apprentice != null` — 실제 목록의 탭 넷(글 "견습"). T317 ③의 머리 줄 최소 폭(탭 넷)이 판 안쪽 폭 안인지는 T317이 그대로 잰다 — 넘으면 보고 |

- 구현자는 C3 앞에 Grep(`upgrades.size()` · `shop_upgrades().size()` · `unlock_flag ==` · `unlock_flag !=` · `ShopTab_` · `"Buy_` · `== 11` · `_all_upgrade_ids`)을 다시 돌려, 이 표 · 3i · 3j · 3k 밖에서 실제 목록의 수 · 잠김을 박은 곳을 찾으면 **고치지 말고 보고**한다. 표시 예산의 셈(`story_tests.gd` 760 · 851행, `tale_tests.gd` 409행, `week2_frame_tests.gd` 1106행 — `unlock_flag != ""`를 셈)은 견습이 새 표시를 쓰지 않으므로 그대로 둔다(2682).
- 물건을 다 가진 폐점(T319 ⑤ · `ui_shots`의 `_all_upgrade_ids()` 1325행을 쓰는 장 — `closing-shop-done` · `closing-result-done` · `closing-result-daily-only`)은 이제 견습이 일해 장부에 견습 줄이 설 수 있다 — 뜻이 그대로면 고치지 않는다(깨지면 보고).

### C4 — 걷기의 견습 줄과 값 재기

| # | 대상 | 할 일 | 완료 확인 |
|---|---|---|---|
| 4a | `tests/story_walk.gd` `walk()` 304~391행 · 새 `static func apprentice_lines(hand: String, rows: Array[Dictionary]) -> PackedStringArray`(`shop_lines` 1098~1140행 뒤) | `shop != ""`일 때 `_play`(345행) 뒤 `day.closing_summary().get("apprentice", {})`를 `row["app"]`에(385~391행의 shop 칸 곁). 2685의 두 줄. 상수 `APPRENTICE_HIRE_ID` · `APPRENTICE_DRILL_ID`. `walk_line` · `digest_line`은 새 칸을 읽지 않는다(골든) | `storygold` · `storygold100` SAME |
| 4b | `tests/story_walk_main.gd` 222행(`shop_lines` 고리) 뒤 · `tests/run_story_walk.ps1` 79행 거름 정규식 | `-Shop`일 때 손마다 `apprentice_lines` 찍기. 정규식에 `walkapp|walkappend`. **ps1은 ASCII만** | `-Shop lasting` 실행이 오류 0 · 두 줄이 나옴 |
| 4c | 값 다듬기(2686) | V2의 결과로 `data/economy_rules.tres`의 견습 값 · `data/upgrades/apprentice_*.tres`의 `price`만. 바뀌면 2679 · 2680 표 · T310의 `want`(3d 표) · T447 ③을 같은 값으로 | V2 기준 · check.ps1 OK |

### C5 — 문서 (메인)

- `docs/rules/day-and-reputation.md` 11 · 13 · 16행: 견습 고용의 규칙 한 문단(2677 · 2678 — 1막이 끝나면 열림, 줄 끝에서 돌아간 되풀이 손님 둘까지, 해내면 기본 보수의 80% · 판마다 품삯 8, 평판 · 표시 0), 물건 열셋 · 견습 탭, 13행의 "견습 탭은 090이…"를 지금 꼴로.
- `docs/DECISIONS.md` 2677~2688. `docs/BACKLOG.md`: R01-5 한 구절(2688), 새 줄 090-1 "카운터에서 견습에게 넘기기(2677 대안 — 카운터는 규칙 갈래 파일)", 090-2 "견습 둘째 · 품삯 물건(2687 — 막 로드맵)". `docs/HANDOFF_BOARDS.md` S-K-4 줄(090 끝) · S-L-2에 물음 한 줄 "**견습의 몫이 느껴지는가 · 장부의 견습 줄이 읽히는가**"(값 답이면 `.tres`만 — 결정 7110의 작은 고침). `docs/story/characters.md` 니노 S1 줄(384행)에 2684의 한 구절. `docs/PROGRESS.md` 끝, 보고서 `docs/reports/090-apprentice.md`(걷기 표 A · D · E · F · G · 다듬은 값 · "072가 받을 것" 셋: `apprentice_hire` id · `Closing.APPRENTICE_HEAD` 자리 · 견습은 이름 없음), `docs/plans/074` 397행 "끝", HANDOFF "다음은 072".

## 확인

- 커밋마다(C1 · C2 · C3 · C4 뒤): `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn story-096e2 -Budget 450` (전경, `PARTIAL`이면 같은 명령)
  - 기대: `CHECK: OK`. C1 뒤 테스트 **417**(T446) · `storygold` · `storygold100` SAME(견습이 없는 걷기는 한 줄도 안 바뀐다), C2 뒤 **418**(T448), C3 뒤 **419**(T447) · `ui` 장 **165**(+3) · `smoke` OK · 골든 SAME, C4 뒤 골든 SAME.
  - 고름(`tests/impact.psd1` · `workflow.md` 31행 ①): C1~C3은 `scripts/*` · `data/upgrades/*` · `data/upgrade_catalog.tres` · `data/economy_rules.tres`가 `FullFast`라 테스트 전부 · `smoke` · `ui`를 돈다. C1의 `run_tests.gd`(등록 줄만) · `impact.psd1`(`TestChunks`만)과 C3의 `impact.psd1`(`Rules` 한 줄만)은 좁은 고름 ①의 꼴이라 `Full`로 넓히지 않는다(요약의 `tool-diff:` 줄로 확인 — 꼴이 아니면 전부로 넓어지고 그대로 받는다). C4는 `tests/story_walk*.gd` · `run_story_walk.ps1`만(`golden-walk` — `storygold` · `storygold100`).
  - 계획 번호가 바뀌는 커밋 앞(C5 뒤): 같은 줄에 `-Full` — 이 계획의 유일한 전부 부름.
- **V1 찍기 장의 눈**(C3 뒤, 메인): 새 장 셋과 `closing-shop-done` · `closing-result-daily-only`(이제 견습 줄이 설 수 있다)를 새 sonnet 하위 에이전트에게 — 볼 것: 견습 탭이 탭 줄에서 제목 · 소지금과 겹치지 않음, 잠긴 수련 줄의 글, 장부의 견습 두 줄이 판 안 · 수입 줄과 헷갈리지 않음(부호), 가장 줄이 많은 장부가 판 바닥을 넘지 않음. 사용자에게는 `start`로만.
- **V2 걷기**(C4 뒤, verifier — 차례는 메인이 `wait_turn.ps1 -Name story-096e2`를 백그라운드로 받고 넘김, 출력은 `C:\godot\bravi-090-gold\v2\`에 UTF-8):
  1. `tests\run_story_walk.ps1 -SkipImport -Mode base -Days 100 -Hands always,half,halfb` → `base.txt`(안 사는 실행 — 견습 없음)
  2. 같은 줄 + `-Shop lasting` → `lasting.txt`
  - 보고할 것: `walkappend` 줄 전부, always의 `walkapp` 줄 전부, `walkbuy` 줄 가운데 `apprentice_*`, `walkshopend` 줄(A), 기준 A · D · E1 · E2 · E3 · F의 판정 줄, G(손마다 연 날과 `walkchap`의 `edict` 끝 날), D — 1과 2의 견줌(2685 D의 줄 머리만 골라, `walk,` 줄은 소지금 칸을 빼고) SAME|DIFF와 DIFF면 첫 다른 줄.
  - 기준이 안 서면 메인이 2686대로 값을 고치고 2만 다시(한 번). 089의 `-Shop daily`(기준 C — 꽃)는 견습과 만나지 않아 다시 걷지 않는다.
- 봇 판 없음: 견습은 결투를 돌리지 않고(2678), 플레이어의 결투 규칙(DUEL 대상)을 움직이는 물건이 없다(T444 ① — 조끼 · 교본 둘 그대로).
- playtester는 부르지 않는다(견습 탭 · 사기 · 장부 줄은 T448 · T446이 누르기로, 보이는 꼴은 V1). 값의 느낌은 사용자 — S-L-2(C5).

## 규칙 갈래에 알릴 파일

088 · 089 · 090은 공용 `stage6-content`에 아직 안 들었다(스토리 갈래의 차례). 규칙 갈래(다른 세션)와 합칠 때 메인이 이 표로 본다. 090은 `scripts/commission/` · `scripts/duel/`을 고치지 않는다.

| 파일 | 090이 고치는 것 | 겹침 |
|---|---|---|
| `scripts/economy/day_state.gd` | `is_unlocked` 조건 · `_open_morning_any` · `_begin_day` 한 덩이 · 새 함수 넷(`apprentice_takes` · `apprentice_roll` · `_apprentice_day` · `_note_opened_any`) · `_enter_closing`(장의 셈 뒤 한 줄 · 지출 뒤 견습 · 요약의 `profit` · `apprentice` 열쇠) | R03 갈래의 파일 — `_enter_closing` · `_begin_day`를 고치면 합칠 때 손으로. **하루의 규칙 알림**: 폐점에 견습의 몫 − 품삯이 소지금에 든다(요약 `profit`에 포함, `income`은 결투 수입 그대로) |
| `scripts/economy/economy_rules.gd` · `data/economy_rules.tres` | 칸 넷(끝에) · 값 셋(끝에) | 규칙 갈래가 경제 칸을 더하면 끝끼리 — 합칠 때 두 덩이 다 남김 |
| `scripts/economy/upgrade_data.gd` | `unlock_any` · `requires_owned` | 물건 잠금의 뜻이 넓어짐 — 규칙 갈래가 잠긴 물건을 더하면 세 칸을 안다 |
| `scripts/economy/closing.gd` | 상수 다섯 · `_build_book`의 두 줄 | R03d의 파일 |
| `data/upgrades/apprentice_*.tres` · `data/upgrade_catalog.tres` | 물건 둘 · 차례(교본 앞) | T444가 견습 갈래 ⇔ `apprentice_` 속성을 지킨다 |
| `tests/run_tests.gd` · `tests/impact.psd1` | `TEST_FILES` 끝 `apprentice_tests`, `TestChunks` `C` 끝 `apprentice_tests`, `Rules` 끝 `hand-apprentice`(3g — 지으면) | **새 줄은 목록 끝에**(089와 같은 약속) — 끝끼리 겹치면 두 줄 다 남김 |
| `tests/shop_tests.gd` · `closing_tests.gd` · `ward_tests.gd` · `day_tests.gd`(T34) · `day_smoke.gd` | T444 넓힘 · T448 · 3d 표 · `_count_shop` | R03 갈래의 테스트 |
| `tests/ui_shots.gd` · `tests/run_ui_shots.ps1` | 새 장 셋(목록 끝) · `_book_lines` · 가게 장의 버튼 수 13 · 14 | 장 목록 끝끼리 |
| `scripts/ui/help_book.gd` | "가게" 절 한 줄 | 다른 절이면 안 겹침 |
| `tests/story_walk.gd` · `story_walk_main.gd` · `run_story_walk.ps1` | `walkapp` · `walkappend`(`-Shop`일 때만) | 걷기 도구 — 인자 · 줄 끝끼리 |
| 고치지 않음 | `scripts/commission/*`(카운터 0줄) · `scripts/duel/*` · `tests/verify.ps1` · `tests/duel_stats.gd` · `tests/score_script_tests.gd` | — |
| `docs/rules/day-and-reputation.md` | 견습 문단 · 물건 열셋 | 합칠 때 그 줄만 |

알릴 말: "090이 경제 규칙에 `apprentice_*` 칸 넷과 폐점의 견습 셈을 더했다 — 그날 줄 끝에서 돌아간 되풀이 손님(짝 · 이야기 · 궂은일 제외) 둘까지를 화면 밖에서 맡아 몫 − 품삯이 소지금에 든다. 평판 · 표시 · 결과 목록 · 손님 수는 움직이지 않는다(하루 결투 셋 그대로). 물건 잠금에 `unlock_any`(하나라도) · `requires_owned`(가진 뒤) 두 칸이 생겼다. 경제 칸을 더하면 T444의 막을 목록(2671 · 2687)도 봐 달라. `run_tests.gd` · `impact.psd1`의 새 줄은 서로 목록 끝에."

## 위험

- **R1 견습이 재미의 중심을 비운다** — 견습은 플레이어가 만나지 못한 손님만 맡고 결투를 대신 치르지 않는다(2677). 돈의 크기는 E2의 상한(+45 — 늘 해냄 하루의 1/3 아래)이 막는다. 그래도 "치르지 않아도 돈이 들어온다"가 거슬리면 S-L-2의 답으로 `apprentice_pay_percent`를 내린다(`.tres` 한 줄).
- **R2 줄 밖 손님이 적어 견습이 쉰다** — 별이 낮거나 이야기 손님이 줄을 채우는 날. E3가 늘 해냄에서 재고, 반반은 쉬어도 품삯이 없어 손해가 아니다(2678). 2막의 날 목록이 줄을 짧게 하면 막 로드맵이 E3를 다시 본다.
- **R3 줄이 갈린다** — 견습이 평판 · 표시 · 결과를 건드리면 내일의 줄이 바뀐다. 구조로 막고(2678 — 셈은 소지금에만), T446 ⑥(사본) · V2 D(실제 100일 · 손 셋)가 둘 다 본다.
- **R4 실제 목록의 수 · 잠김을 박은 테스트가 더 있다** — 3d 표는 Grep(`upgrades.size()` · `shop_upgrades().size()` · `unlock_flag ==` · `!=` · `ShopTab_` · `_all_upgrade_ids`)과 그 행을 읽어 지었다. 표 밖은 구현자가 고치지 않고 보고한다. 물건을 다 가진 폐점(T319 ⑤ · `_all_upgrade_ids` 장)에 견습 줄이 서는 것은 뜻이 같으면 그대로.
- **R5 장부 판이 넘친다** — 가장 줄이 많은 폐점에 두 줄이 더해진다. `closing-result-apprentice-full`의 `book,` 검사(584)와 2683의 줄인 꼴.
- **R6 장 5가 끝나지 않는 가게는 견습이 없다** — `edict`의 `latest_day 80`이 있지만 끝나는 날은 플레이에 달렸다. 받아들인다(2막의 장치 — 2막에 못 든 가게). 2막 로드맵이 다른 열쇠를 원하면 `unlock_any`에 표시 하나를 더하면 된다. G가 손마다 연 날을 보고한다.
- **R7 `_unlocked_today`의 새 길이 옛 길을 흔든다** — 셈을 `unlock_any`가 있는 물건으로만 묶었다(2681). 부상 표시로 열리는 붕대 · 낙법의 T312 · T313 · T314 · T319는 그대로 서야 한다.
- **R8 견습이 맡은 손님의 속편이 열리지 않는다** — 견습은 `sets_flags` · `success_flags`를 적지 않는다(2678). 그 손님은 견습이 없어도 그냥 돌아갔을 손님이라 잃는 것은 없다.
- **R9 규칙 갈래와 합칠 때** — 위 표. 특히 `_enter_closing`(090 · 089 · R03 셋이 고친 함수).
