# 계획 R13k3 — 무장 해제 30일 셋 · 순간 줄 넓히기 ㄱ

- 계획 번호: R13k3 (로드맵 R13의 덧계획 — 같은 번호 R13이라 `/clear` 자리 아님, 200k 규칙만)
- 버전: v1.1 (2026-12-24)
  - v1.1 · 검토 1회차(design REVISE D1 · D2 / tech APPROVE) — 메인이 직접 고침(차단 둘 · 통과 조건이 구체적 · 그 절 안): **D1**(새 판의 사연이 `porter_splash`의 진흙 사고와 같은 꼴 · 26일차에 다시 서면 모순) → D2 절의 사연 · `door_hint` · 한마디를 되풀이될 수 있는 시비(짐 수가 모자랄 때마다 도둑으로 몲 — 노트의 "도둑이 아니라는 이름")로, "칼만 두 번"의 까닭(짐주인이 건 셈) 한 구절. **D2**(UNTOUCHED 줄 셋이 같은 틀) → D5 절의 줄 넷을 판의 걸린 것으로(도장 · 제자 / 배당 / 도둑 소리), `bet_head` PARRIED에서 "밀치고"를 뺌, D4 고르는 규칙에 한 줄. tech 권고: `fourth_opponent_tests` 296의 끼울 자리를 못 박음.
- 개발 단계: 6단계 끝 뒤 규칙 갈래 · 퀘스트 다양화 — 여섯째 묶음 "의뢰 재미"(로드맵 `docs/plans/R13-commission-play-roadmap.md`). 단계를 넘지 않는다.
- 작업 나무: `C:\godot\bravi-r02b`, 가지 `R13k3-moment-disarm`(바탕 `0ebded5e` = R13k2 끝). 파일 이름은 범위와 맞다.
- 검토: 둘 다(새 판의 사연 · 순간 줄의 글 · 상대 고름 — design, 날 목록 · 걷기 문 · 핀 · 봇 걸음 · 걸릴 시험 — tech)
- **메인이 물을 것: 없음.** 범위 · 플레이 규칙 · 완료 기준은 묶음의 위임(로드맵 194행)으로 메인이 대신 고를 수 있는 것뿐이다(끝 절 "메인이 대신 고른 것"). BACKLOG R13k2-3 · R13k2-6은 판 R18 물음 후보로 남긴다(이 계획이 닫지 않음).

## 근거

- 넘겨받은 것: `docs/plans/R13k2-real-touch.md` 233~237("R13k3에 넘길 것"), BACKLOG R13k2-1 · R13k2-2(1168 · 1169), R13i-1 · R13j-3(1146 · 1162 — 무장 해제 30일 셋, 결정 5513 · 5520), R13k-4의 나머지(1167). "`share`가 25를 넘었으면 남은 몫"은 **해당 없음** — R13k2가 잰 1-30 `share` always 22 · door 18, `RELAY_SHARE_MAX = 25` 실패 문(`story_walk.gd` 1270).
- 판 R17-4 ㄱ "한마디가 한 손을 짚었다"(결정 5522) — 진짜 판에 순간 줄을 넓혀도 된다. 물음의 ㄷ이 "아무 손에나 하는 말 같았다"였다 — 넓힐 때 잴 것은 **두 손에서 갈리는가**다(D4).
- 순간 줄의 틀(`docs/rules/commissions.md` 123~143, `scripts/commission/moment_line.gd`): 열쇠 아홉, `holds`는 기록의 기존 키만 읽는다. 짝 규칙(`moment_tests.gd` `_key_pairing` 497~535): ONLY_PART = 지정 부위 판 · FELL_* = 져 주기 판 · BIG_FINISH = 큰 칼질이 있는 상대 · INTENT_* = 가산 판 · FIRST_TOUCH_MISSED = 첫 닿음 판, **UNTOUCHED · PARRIED는 어느 판에나**. 말 규칙 T593(56자 · 두 줄 · "뜻대로" 없음 · 돈 말은 INTENT_DONE에만 · 반쯤 줄에 "팁" 없음). 진짜 판 표 `REAL_TABLE`(37행) 열둘.
- 봇: `--moments`가 `moment,<…>,runs=N,fired=<열쇠>:<n>;…|none:<n>,holds=<열쇠>:<n>;…`(R13k 5521 — 줄마다 holds를 세니 한 걸음이 판의 줄 전부를 잰다). 캐시에는 안 남아 그 걸음이 돈 실행의 `logs:` 폴더에서 읽는다(BACKLOG R13k-2).
- **걷기 always 손의 1~30일 앞 셋**(`tests/golden/story_walk_100.txt` 1~30행, 지금 트리): 무장 해제는 3일차 `straw_credit` 하나. 앞 셋에 가장 자주 서는 규칙 판은 `master_sweep`(9 · 14 · 18 · 21 · 24) · `bet_head`(17 · 20 · 22 · 25 · 28) 다섯 날씩, `first_blood_usurer`(3 · 10 · 17 · 26 · 28 · 29). 17일차 앞 셋 `fathers_sword_1/02 | bet_head/07 | first_blood_usurer/03`, 26일차 `hive_pipe/02 | milliner_hold/06 | first_blood_usurer/03`.
- **`return_baker`는 걷기에 안 닿는다**: 6일차 짝에서 always · door 손이 모자 가게 편을 들어 `sided_hatter`가 서고(`story_walk_42.txt` 50행 digest), 8일차에 서는 것은 `return_hatter`다. `return_baker`(`requires_flags sided_baker`)를 무장 해제로 바꿔도(ㄹ) 걷기의 셈은 0날 — BACKLOG의 후보는 `floor_disarm`을 못 올린다(D1).
- 무장 해제의 조합 열쇠(T404 `chain_tests.gd` 458~480 — 조건 스크립트 + 상대): DISARM × 01 `sister_sword` · `ines_fair`(꽉 참) · × 03 `busker_ballad` · `town_gown_2`(꽉 참) · × 06 `straw_credit` 하나 · × 05 `silvio_scale` 하나 · × 08 `lace_4` 하나 · × 13 · 14 · 10 각 하나 · **× 02 · × 04 0**. 스토리 나무(`C:\godot\bravi-story120d`, Grep — 메인이 git으로 다시 볼 것)에는 새 무장 해제 판 중 × 06 `silvio_band` · × 01 `silvio_pepper`가 있다(× 04 · × 02 0).
- 세라피나(04) — 단 `from_day` 7 · 9 · 11 · 13 · 15(`opponent_04.tres` 542~562)라 17 · 26일차는 6단. 버릇(117~123): 헛치게 함 → 파고드는 찌르기, 귀띔 글 "물러서서 헛치게 하는 걸 한 번 보면 다음엔 파고들어 찌른다".
- 무장 해제 판의 꼴 선례: `variants/straw_credit.tres`(R13i2 — `disarms_needed 2` · `min_margin 0.5` · `hit_penalty 40` · `graze 0` · `short 10/25` · `partial_scores (0, 30)`, 플래그 · 짝 · 덧조건 · 덤 0, T633이 그 꼴을 단언), 봇 `r13i2straw`(`verify.ps1` 569 — `-Tier 1 -Guard parry -Jitter 0.15 -Counter disarm -Finisher off`).
- 걷기의 문: `relay_lines`(`story_walk.gd` 1300~1383) — `RELAY_FLOORS`(1268)의 `floor_<종류>`는 1-30 창에서 실패 문, `info_disarm`(1378)은 INFO, `floor12_disarm`(1377)은 실패 문. 문의 반증은 T626(`twin_alarm_tests.gd`, R13k D5 선례 — `floor_flourish`). 핀 `MIX_PINS`(985~989): `8-30|fbtp 36` · `1-30|repeated 9` 등, 늘면 T584 실패. `_repeat_stats`(1106~1133)의 `repeated`는 앞 셋에 두 번 이상 선 판의 수.
- 번호: 결정 **5533~5539**, 시험 **T638**(메인이 스토리 나무 `story-130`까지 Grep 0 확인). 판 번호는 R18(R13m 뒤).

## 목표와 범위

이 계획이 끝나면 확인할 결과:

1. **무장 해제가 1~30일 앞 셋에 세 날**: 새 판 `variants/porter_bolt`(품팔이 토마소 × 세라피나 6단, 무장 해제 2)가 17 · 26일차 목록의 `first_blood_usurer` 바로 앞에 서서 always 손의 앞 셋에 든다 — 무장 해제 날 3 · 17 · 26. 걷기의 새 실패 문 `floor_disarm ≥ 3`(1-30, always · door)이 OK.
2. **새 판이 쉬운 꼴로 선다**: 봇 60판 — 아는 손(받아넘기고 손) 100점 ≥ 30 · 평균 30~150초. 사연만으로 조건을 전부(5297), 280자 · 문단 둘(T117), 버릇 귀띔은 첫 문단.
3. **순간 줄이 가장 자주 만나는 판에 선다**: `master_sweep` · `bet_head` · `porter_bolt`에 줄 둘씩, 판마다 두 손(아는 손 · 다른 길의 손) 60판의 `fired` · `holds`가 보고서 표에 선다(R17-4 "판마다 열쇠 · 빈도"). 1~30일 규칙 판 전부의 열쇠 표(D4)가 선다 — 나머지 판은 R13k4.
4. **목록의 참값이 문으로 선다**: 새 T638(새 판의 날 · 꼴 · 반증), 걷기 `same_kind` · `plain_over` · `lazy_*_over` 0 · `share` ≤ 25 그대로, `MIX_PINS`는 잰 값(D6).

범위 밖: 31일 뒤 판 · `STORY_PENDING` 판 · `story/` · `chains/` 판(0줄 — 열쇠 표의 권고만), `bet_head_pre_hand`(문 자리 사본 — D5), `return_baker`(그대로 — D1), 새 조건 타입 · 새 화면 코드 · `scripts/` 0줄, 순간 줄 넓히기의 나머지 판(R13k4 — 끝 절).

## 설계 결정

### D1 — 무장 해제 셋의 길: 새 판 하나를 두 날에 (5533, 메인이 대신 고름 ①②③)

| 길 | 걷기의 무장 해제 날 | 막는 것 |
|---|---|---|
| ㄹ `return_baker`(8일차) → 무장 해제 | 0 늘어남 | always · door 손이 6일차에 모자 가게 편(`sided_hatter`)이라 이 판이 안 선다(근거). 모든 손이 보는 셈이 아니다 |
| ㄹ `return_hatter`(8일차 대련 × 02) | 1 늘어남(8) — 셋에 하나 모자람 | 베아트리체의 "넘어질 때마다 모자를 씌운다"가 판의 뼈다 |
| ㄹ `porter_splash`(11 · 13 져 주기 × 02) | 2(11 · 13) | R13b · R13i가 이네스 밖의 져 주기로 세운 판(T623 ④ — 세 날 이상), 사이 이틀 |
| ㄹ `master_sweep` · `bet_head`(끌어내기, 다섯 날씩) | 5 | 끌어내기 판 다섯을 둘로 — R11 · R13b가 세운 종류를 되돌림 |
| **새 판 하나를 두 날(고름)** | **2(17 · 26)** | 판 하나 · 날 파일 둘 · 시험 표 여럿(아래 "걸릴 시험") — 손이 크지만 다른 판의 뜻을 안 건드린다 |

- **날 17 · 26**: 두 날 모두 앞 셋 셋째가 `first_blood_usurer`(가산 ② — 평범 아님)이고 새 판을 그 바로 앞에 끼우면 always의 셋째가 바뀐다. 대금업자는 넷째로 내려가 목록에는 남는다(1~30일 앞 셋 여섯 → 넷 — 반복 최대 7(`legs_only`)은 그대로, R13i-1의 "한 판 둘까지"에 다가감). 사이 9일(E10 "간격 이레"). 15일 뒤 "상대가 모두 다름": 17일차 02 · 07 · **04**, 26일차 02 · 06 · **04**. 같은 의뢰인 · 같은 틀 이웃 없음(17: 끌어내기 | 무장 해제 | 첫 피, 26: 받아 주기 | 무장 해제 | 첫 피). 28 · 29일차는 목록에 `draper_apron_s1_kept`(× 04)가 있어 다른 플래그 길에서 앞 셋 04 둘이 될 수 있어 뺐다.
- **상대 04 세라피나 6단**: DISARM × 04가 두 나무 모두 0이라 T404 짝 표(`PAIRED`)가 안 는다. 02(브루노)도 0이지만 15일 뒤 앞 셋에 브루노가 거의 날마다 있어(15~30일 열여섯 날 가운데 열둘) 날을 못 찾는다. 01 · 03은 꽉 차고, 06은 합친 뒤 `silvio_band`와 둘이 된다. 6단이 쉬운 꼴(E10)에 버거우면 W1.
- **의뢰인 품팔이 토마소**(그림 `tomaso.png` 있음, 규칙 판 `first_blood_poor` · `porter_splash`의 의뢰인 — R13i 5485 "되풀이 의뢰인"): 17 · 26일차 목록에 토마소 판이 없다. 새 이름 · 새 그림 0(T422 · `counter_art_tests` `NO_PORTRAIT` 0 그대로). 세라피나는 "건너편 의뢰소"의 대리인으로 선다(라이벌의 자리 — `proxy_challenge`와 같은 얼굴).
- 되돌리기 쉬움: 새 파일 하나 · 날 파일 두 줄씩 · 시험 표의 줄(아래). 되돌리면 `floor_disarm`도 뺀다(D3).

### D2 — 새 판 `data/commissions/variants/porter_bolt.tres` (5534)

- 꼴은 `straw_credit`을 따른다: 조건 `DisarmCondition` 하나(`disarms_needed 2` · `min_margin 0.5` · `hit_penalty 40` · `graze_penalty 0` · `short_penalty 10` · `short_penalty_max 25` · `partial_scores (0, 30)`), 플래그 · 짝 · 덧조건 · 덤 · 가산 · 첫 닿음 0, `opponent` `opponent_04.tres`, `stage` `alley.tres`, `client_portrait` `tomaso.png`, 음악 기본.
- 값(임시 — 판 R18이 거른다): `base_reward 24` · `tip_max 12`(토마소의 `porter_splash` 18 · 8과 `straw_credit` 35 · 20 사이 — 가난한 의뢰인), `reputation_effect {"accept": 0, "success": 2, "fail": -1, "win": 1}`(`busker_ballad`와 같은 무장 해제 판의 꼴), `haggle_min_stars 0`(`porter_splash`와 같이).
- `client_name` 「품팔이 토마소」 · `door_hint` 「짐 수 적힌 나무패를 품에 안고 있다」(v1.1 — `porter_splash`의 "짐 끈을" 꼴을 안 씀).
- 사연(v1.1 — 첫 문단에 버릇 귀띔, 280자 · 문단 둘 안, 어림 약 200자. **되풀이될 수 있는 시비**라 17 · 26일차에 같은 글로 서도 읽힌다 — 진흙 · 튀김 · 빠뜨림 꼴 0, 노트 `characters.md` tomaso의 "도둑이 아니라는 이름"):
  - 첫 문단: 「짐주인이 짐 수가 모자랄 때마다 저를 도둑이라 부릅니다. 이번엔 건너편 의뢰소 세라피나 아가씨를 대리로 세워 결투장까지 보냈습니다. 그 아가씨는 물러서서 헛치게 하면 다음엔 파고들어 찌른답니다.」
  - 둘째 문단: 「짐주인이 걸었습니다. 그 칼을 두 번 떨어뜨리면 도둑 소리를 거두겠답니다. 피를 보면 치료비는 제 몫입니다. 찌르기를 받아넘기면 칼이 튕긴다지요. 그때 칼 쥔 손을 치십시오.」
  - T572: 떨어뜨림("떨어뜨") · 수("두 번") · 피("피를") · 손("손을") — 귀띔 문장 밖, 모두 둘째 문단. 5297: 무장 해제 둘 · 피 감점 · 받아넘긴 뒤 손을 사연만으로 찾는다. "칼만 두 번"의 까닭은 "짐주인이 걸었습니다"(design D1).
- 한마디(v1.1 — `client_line_tests` 길이 · 금지 글자를 지남. 사건을 닫지 않는 말 — 다음 셈이 안 맞으면 또 온다): `success_line` 「칼이 두 번 떨어지자 짐주인이 입을 다물었습니다. 다음 셈이 안 맞는 날까지는요.」 · `decline_line` 「그렇습니까. 그럼 한동안 더 도둑으로 불리겠습니다.」 · `fail_line` 「칼이 그대로였답니다. 짐주인이 또 저를 도둑이라 하겠지요. 보수는 못 드립니다.」 · `partial_line` 「칼이 한 번뿐이었거나 피를 봤답니다. 치료비가 붙으니 그만큼 덜어 드리겠습니다.」 · `haggle_agree_line` 「그 값이면 되겠습니다. 대신 피는 한 방울도 안 됩니다.」 · `haggle_refuse_line` 「더는 어렵습니다. 처음 값으로 하지요. 덤도 줄이겠습니다.」
- 순간 줄 둘(D5 표의 `porter_bolt` 줄).
- 날 파일: `data/days/day_17.tres` · `day_26.tres`의 `commissions`에서 `first_blood_usurer` 바로 앞(둘 다 셋째 칸 — 인덱스 2)에 끼우고 `ext_resource` 한 줄 · `load_steps` +1. `day_schedule.tres` 0줄(날 파일을 가리킬 뿐).

### D3 — 걷기의 문 `floor_disarm ≥ 3` (5535)

- `story_walk.gd`: `RELAY_FLOORS`(1268)에 `["disarm", 3]`, `relay_lines`의 `floors` 초기값(1315)에 `"disarm": 0`. `has["disarm"]`(1344)는 이미 있다. `floor12_disarm`(1377) · `info_disarm`(1378) 줄은 그대로 둔다(R13k D5의 `flourish` 꼴 — 보고서 · 비교의 꼴 유지). 주석: "R13k3(5535): 무장 해제 30일 셋 — 3 · 17 · 26일차".
- door 손의 무장 해제 날이 3 미만이면(확인 ①에서 처음 보임) R13k D5 선례대로 **`["disarm", 3]` 줄을 빼고 INFO 그대로** 두고 보고서에 수 — 문을 손마다 다르게 만들지 않는다.
- T626(`twin_alarm_tests.gd` — `relay_lines` 반증)에 하나: 무장 해제가 두 날뿐인 가짜 행 → `floor_disarm` FAIL, `gate_on = false` → INFO. 바탕(세 날)은 OK를 먼저 단언.

### D4 — 순간 줄의 열쇠 표 · "짚는가"의 잼 (5536)

- **고르는 규칙**: 판마다 줄 둘까지 — 그 판의 손님이 바란 길 가운데 **두 갈래로 해낼 수 있는 곳**을 짚는 열쇠(같은 100점이 길에 따라 다른 말 — 로드맵 R13e ③). 짝 규칙이 묶은 열쇠(ONLY_PART · FELL_* · BIG_FINISH)는 그 판에만, 나머지는 UNTOUCHED(맞지 않음) · PARRIED(받아넘김 수). 줄은 SUCCESS 구간만(PARTIAL은 판의 `partial_line`이 이미 까닭을 말한다). 돈 말 · "팁" 0(T593). **UNTOUCHED · PARRIED 줄은 그 판의 걸린 것(사연의 낱말)을 한 낱말 이상 짚고, 판끼리 같은 문장 틀("옷자락 하나 못 건드렸다" · "안 닿았다")을 나눠 쓰지 않는다**(v1.1 design D2 — R17-4 ㄷ "아무 손에나 하는 말"이 다시 나지 않게. R13k4의 ㄴ 판도 이 줄을 따른다).
- **"짚는가"의 잼**(R17-4 ㄷ "아무 손에나"를 숫자로): 판마다 두 손 A(아는 손 — 그 판을 해내는 봇) · B(다른 길의 손 — 같은 판을 다르게 해내는 봇) 60판씩 `-Moments`. 줄마다 **"닿음"** = 두 손의 `holds` 합 ≥ 10, 판마다 **"갈림"** = 어떤 열쇠 k(none 포함)에서 |fired_A(k) − fired_B(k)| ≥ 20. 이 계획에서는 **적기만** 한다(문 아님 — 확인은 한 번, 되돌리면 확인을 다시 돌아야 한다). 못 닿은 줄 · 안 갈린 판은 BACKLOG에 적고 R13k4가 열쇠를 바꾼다.
- 1~30일 규칙 판(always 앞 셋에 서는, `STORY_PENDING` · `story/` · `chains/` 밖, 지금 줄 0) 전부의 표 — **ㄱ = 이 계획, ㄴ = R13k4**:

| 판 | 종류 × 상대 | always 앞 셋 날 | 열쇠(첫 · 둘째) | B 손(봇) | 묶음 |
|---|---|---|---|---|---|
| `master_sweep` | 끌어내기 × 02 | 9 · 14 · 18 · 21 · 24 | PARRIED 2 · UNTOUCHED 3 | `-Guard parry -Jitter 0.15` | **ㄱ** |
| `bet_head` | 끌어내기 × 07 | 17 · 20 · 22 · 25 · 28 | UNTOUCHED 3 · PARRIED 2 | `-Guard parry -Jitter 0.15` | **ㄱ**(문 자리 사본 `bet_head_pre_hand`는 0줄 — D5) |
| `porter_bolt`(새) | 무장 해제 × 04 | 17 · 26 | UNTOUCHED 3 · PARRIED 4 | `-Miss 0.15` | **ㄱ** |
| `porter_splash` | 져 주기 × 02 | 11 · 13 | FELL_GUARDING · FELL_ATTACKING(`throw_match` 꼴) | 질 때를 늦춘 손(`-Throw <초>`) | ㄴ |
| `straw_credit` | 무장 해제 × 06 | 3 | UNTOUCHED 3 · BIG_FINISH | `-Miss 0.15` | ㄴ |
| `swarm_customs` · `return_hatter` | 대련 × 08 · × 02 | 10 · 8 | UNTOUCHED 3 · PARRIED 3 | `-Guard parry` | ㄴ |
| `customs_boots` · `after_hatter` · `dance_booth` | 끌어내기 × 03 · 03 · 08 | 11 · 7 · 29 | PARRIED 2 · UNTOUCHED 3 | `-Guard parry` | ㄴ |
| `washer_ledger` | 받아 주기 × 03(+ 금지 · 덤) | 6 | UNTOUCHED · PARRIED(덤 놓친 판은 안 실음 — 규칙) | `-Guard parry` | ㄴ |
| `busker_song` · `straw_stall` | 관중 앞에서 × 06 · × 08 | 9 · 19 | BIG_FINISH(상대에 큰 칼질이 있으면) · UNTOUCHED | `-Guard parry` | ㄴ |
| `hive_pipe` · `pair_busker` | 차례 × 02 · × 05(짝) | 26 · 16 | UNTOUCHED · PARRIED | `-Guard parry` | ㄴ(짝 판은 건너편 `pair_straw`도 함께) |
| `guild_hat` · `draper_silk` | 지정 부위 × 02(+ 시간 창) · × 06(+ 금지) | 22 · 19 | ONLY_PART · UNTOUCHED | 다른 부위를 스치는 손 | ㄴ |
| `boar_drive` · `dance_beat` | 첫 피 × 09 · × 05(+ 금지) | 12 | UNTOUCHED · PARRIED | `-Guard parry` | ㄴ |
| `sister_hat` · `_topple` · `_fair` | 지정 부위 모자 × 06 | 27(`_topple`) | ONLY_PART(모자) · UNTOUCHED — 셋이 같은 줄 | 다른 부위를 스치는 손 | ㄴ |

- 스토리 나무에 권고만(그쪽 몫 · 그쪽이 고친 판 — "스토리 나무에 알릴 것" ④): `first_blood_poor` · `bet_falls`(그쪽이 고침), `draper_apron` 가족(그쪽 사본 `_pre_act2` · `_s2`), 앞 셋에 서는 `STORY_PENDING` 판(`legs_only` · `usurer_hand` · `milliner_hold` · `throw_bet` · `close_baker` · `spar` · `court_beehive` · `rival_milliner` · `pair_hatter` · `dun_master` · `noble_baker` · `noble_ledger` · `spice_armband` · `washer_hand` · `count_toll`), `chains/`(`dojo_*` · `carnival_*` · `fathers_sword_*` · `dyers_*`).
- 열쇠 표의 상대 · 큰 칼질 유무는 R13k4의 작업 0이 데이터로 다시 본다(이 표는 그 계획의 바탕).

### D5 — ㄱ 묶음의 줄 (5537)

`moment_lines`에 차례대로(첫 줄이 먼저 선다 — `Commission.moment_words`). 모두 `band = SUCCESS`(기본). 글은 초안 — 56자 · 말풍선 두 줄은 T593이 잰다(넘으면 같은 뜻으로 줄여 보고서에 전 · 후).

| 판 | 줄 1 | 줄 2 |
|---|---|---|
| `master_sweep`(아고스티노, 해라체) | PARRIED `count 2` 「그 큰 칼을 막는 데서 그치지 않고 받아넘겼다지. 제자들이 입을 못 다물더라.」 | UNTOUCHED `count 3` 「제자들 보는 앞에서 그 양반 칼이 허공만 갈랐다더구나. 도장 칼이 춤이란 소리는 이제 없겠다.」 |
| `bet_head`(가스파로, 하오체) | UNTOUCHED `count 3` 「그 양반이 당신 몸에 줄 하나 못 세웠다는구려. 반대쪽에 건 사람들이 배당표를 찢었소.」 | PARRIED `count 2` 「제빵사 팔뚝에서 나온 칼을 죄다 받아넘겼다지? 노름판이 벌써 그 얘기로 다음 판을 걸고 있소.」 |
| `porter_bolt`(토마소, 합쇼체) | UNTOUCHED `count 3` 「그 아가씨가 한 번도 못 찔렀다는 말에 짐주인 얼굴이 벌게졌답니다. 한동안은 도둑 소리가 없겠지요.」(55자 — 2회차 신규 · 비차단: "제 대리가"는 토마소에게 플레이어로 읽혀 "그 아가씨가"로) | PARRIED `count 4` 「찌르는 족족 받아넘기셨다지요. 건너편 의뢰소 장부에 뭐라 적힐지 궁금합니다.」 |

- v1.1(design D2): UNTOUCHED 줄 셋은 걸린 것이 다르다 — `master_sweep` 도장 · 제자 앞 / `bet_head` 머리에 서는 줄 · 배당 / `porter_bolt` 짐주인 · 도둑 소리. `bet_head` PARRIED는 "밀치고"를 뺐다(사연은 밀치기를 "한 칸만 빠져서 막으시오"라고 한다 — 받아넘김의 말과 섞이지 않게). **구현자 작업 0에 한 줄**: `opponent_07.tres`의 타격 가운데 받아넘길 수 있는 베기가 있는지(밀치기 말고) 데이터로 확인해 보고 — 없으면 `bet_head`의 PARRIED 줄을 빼고 UNTOUCHED 하나만 싣는다(메인에게 알림).
- PARRIED의 `count`: 끌어내기는 버릇의 반응 둘을 받아내야 하니 2(받아넘김으로 받아낸 손만), 무장 해제는 받아넘김 둘이 이미 조건이라 4(조건보다 두 번 더 — 둘이면 해낸 판마다 서서 갈리지 않는다).
- `bet_head_pre_hand`(문 자리 사본, 31일 뒤 자리)는 **0줄**: `character_tests` ⑧은 사연 · 한마디 · 조건 · 값만 견주고 `moment_lines`를 안 본다(Grep 0), T598은 기억 사본(`RECALL_COPIES`)만 본다. R13k2 D4의 예외(`first_blood_usurer_pre_exam` — 가산이 값이라 따라야 했다)와 달리 따를 까닭이 없다 — 알림에 권고(그쪽이 사본에 같은 줄을 넣을지).
- `moment_tests.gd` `REAL_TABLE`(37)에 `master_sweep` · `bet_head` · `porter_bolt`(열둘 → 열다섯).

### D6 — `MIX_PINS`의 움직임 (5538, 메인이 대신 고름 ⑤)

| 핀 | 지금 | 어림 | 까닭 · 할 일 |
|---|---|---|---|
| `8-30\|fbtp` | 36 | 34 | 대금업자(첫 피)가 17 · 26일차 앞 셋에서 빠짐 — 잰 값으로 내림(래칫) |
| `1-30\|repeated` | 9 | **10** | 새 판이 두 날 서서 "두 번 선 판"이 하나 는다(대금업자는 넷으로 여전히 둘 이상) — **잰 값으로 올림**. R13i-1의 바람은 "한 판 30일에 둘까지"(다른 판이 많아지는 쪽)이고 `repeat_max` 7 · `gap_min` 1은 그대로라 뜻을 거스르지 않는다. 핀 줄 주석에 까닭 한 줄 |
| `1-30\|repeat_max` · `gap_min` · `plain*` · `twin_*` | 7 · 1 · 그대로 | 그대로 | 새 판은 평범 아님 · 게으른 손 만점 아님(대본 A · B는 무장 해제를 못 한다) |

- 위 둘 밖의 핀이 움직이거나 `repeated`가 11 이상이면 멈추고 원인 날을 보고(W3).

### D7 — 봇 (5539)

걸음 여섯(모두 `-Opening 3 -Nine -Runs 60 -Moments`, 판 데이터 그대로). `verify.ps1`의 **세 자리**에 걸음마다(R13k2 D8 꼴): ⓐ 122행 걸음 → 스크립트 표(`r13k2proxylate` 줄 다음 줄에 `r13k3bolt = 'run_duel_stats.ps1'; …`) ⓑ 인자 표(600행 `r13k2proxylate` 뒤, ASCII 주석 `# Plan R13k3 decision 5539: disarm board porter_bolt, moment lines on master_sweep / bet_head / porter_bolt (two hands each).`) ⓒ 출력 거름 한 줄(717행 뒤 — `^(stat|score|disarm|habit|moment),`).

| 걸음 | 판 | 인자(공통 뒤) | 문 / 잼 |
|---|---|---|---|
| `r13k3bolt` | `variants/porter_bolt.tres` | `-Tier 6 -Guard parry -Jitter 0.15 -Counter disarm -Finisher off`(`r13i2straw` 꼴) | **문**: 100점 ≥ 30/60 · 평균 30~150초. `moment,` A |
| `r13k3boltmiss` | 같음 | 위 + `-Miss 0.15`(작업 0 ⑦이 안 먹는다고 보면 `-Jitter 0.3`으로 바꿈) | 잼: `moment,` B(D4) |
| `r13k3sweep` | `variants/master_sweep.tres` | `-Tier 7 -Habits -Provoke low`(`r13bsweep` 꼴) | 잼: A |
| `r13k3sweepparry` | 같음 | 위 + `-Guard parry -Jitter 0.15` | 잼: B |
| `r13k3bet` | `variants/bet_head.tres` | `-Tier 6 -Finisher head -Habits -Route close -ShoveStep -Provoke on`(`r08fbetwise` 꼴) | 잼: A |
| `r13k3betparry` | 같음 | 위 + `-Guard parry -Jitter 0.15` | 잼: B |

- 예비 걸음 `r13k3boltalt`(같은 세 자리에 적되 **확인 ②에서는 안 돈다**): `r13k3bolt`의 인자 + `-Opponent res://data/opponents/opponent_05.tres,res://data/opponents/opponent_08.tres -Tier <작업 0 ②가 고른 17일차의 단>` — W1에서만.
- 시간을 줄일 차례(W6): `r13k3betparry` · `r13k3bet`(뺀 판은 줄을 되돌려 ㄴ으로) → `r13k3boltmiss` → `r13k3sweepparry` · `r13k3sweep`. `r13k3bolt`는 안 뺀다(새 판의 문).
- 잼은 적기만(D4). 문을 못 넘으면 W1.

### D8 — T638: 새 무장 해제 판의 날 · 꼴 (5534의 시험)

새 시험 **T638**(`tests/relay_days_tests.gd`, "R13k3 무장 해제 판: porter_bolt는 17 · 26일차 · 대금업자 바로 앞 · 꼴 · 반증", T633의 도우미 `_real_days` · `_stem_days` · `_stem`을 그대로):

1. 1~30번째 날 목록(플래그로 거르기 전)에서 `porter_bolt`가 선 날 == `[17, 26]`.
2. 두 날 모두 그 목록에서 `porter_bolt` 바로 뒤가 `first_blood_usurer`.
3. 꼴: 조건 `DisarmCondition` 하나 · `disarms_needed == 2` · 상대 `opponent_04.tres` · `requires_flags` · `sets_flags` · `excluded_flags` · `partner` · `modifiers` · `extra_order` · `intent` 모두 빔 · `door_hint` 있음.
4. 반증(사본만): 18일차 목록 사본에 `porter_bolt`를 더하면 ①이 `[17, 18, 26]`을 낸다 · 조건을 `FirstBloodCondition`으로 바꾼 의뢰 사본을 ③의 도우미에 넘기면 문다. 도우미는 의뢰를 인자로 받는 순수 함수(`_bolt_shape_problems(c: Commission) -> Array[String]`)로 본 줄과 반증이 같은 길을 탄다.

## 걸릴 시험 (R13k2-5 — 진짜 판 트리 · 날 목록 · 상대별 명단 · 트리 수를 Grep으로 먼저 훑음)

판을 새로 들이고 날 목록 둘 · 순간 줄 셋을 고치는 계획이다. 아래 "고침"은 구현자가 고치는 줄, "기대 PASS"는 고치지 않고 지나야 하는 줄(실패하면 W2 · W3).

| 시험 · 표 | 자리 | 고침 / 기대 |
|---|---|---|
| T262 ⑧ 무장 해제 허용 목록 | `chapter_tests.gd` 1350 | **고침** — `ends_with("/variants/porter_bolt.tres")` 하나 더 |
| T530 `T530_FILES` | `disarm_tests.gd` 978 | **고침** — `"porter_bolt.tres"` |
| T78 상대별 명단(세라피나) | `second_opponent_tests.gd` 140 | **고침** — `"porter_bolt.tres"` |
| 넷째 상대의 의뢰 명단(`users`) | `fourth_opponent_tests.gd` 296 | **고침** — `"porter_bolt.tres"`를 **`"pair_straw.tres"` 뒤 · `"proxy_challenge.tres"` 앞**에(`users != [...]`가 차례까지 견준다 — `load_tree` 차례, variants 안은 이름 차례. v1.1 tech 권고) |
| 그림 표 `PORTRAITS` | `counter_art_tests.gd` 45~47 꼴 | **고침** — `"porter_bolt.tres": "tomaso.png"` |
| 무대 표 `ASSIGNED` | `stage_tests.gd` 11~48 꼴 | **고침** — `"porter_bolt.tres": "alley.tres"` |
| T490 대본 채점 줄 · `ROW_COUNT` | `score_script_tests.gd` 18 · `straw_credit` 줄(634 언저리)의 꼴 | **고침** — 해냄(무장 해제 둘 · 피 0) · 피 봄(무장 해제 둘 · 유효타 하나) 두 줄, 기대 점수 · 돈은 `straw_credit` 줄과 같은 조건 값이라 그 줄의 셈을 따른다. `ROW_COUNT` 236 → 238(줄 수는 작업 0 ⑤가 꼴을 보고 정함) |
| 의뢰 트리의 수 139 | `provoke_tests.gd` 332 · `sequence_tests.gd` 195 · `timed_tests.gd` 241 | **고침** — 140 |
| T593 `REAL_TABLE` | `moment_tests.gd` 37 | **고침** — 셋 더함(D5) |
| T626 `relay_lines` 반증 | `twin_alarm_tests.gd` | **고침** — 하나 더함(D3) |
| T584 · `walkpin` 핀 | `story_walk.gd` 985~989 | **고침** — D6 |
| T638 | `relay_days_tests.gd` 새 줄 | **새로** — D8 |
| T404 조합 둘까지 | `chain_tests.gd` 596~602 | 기대 PASS — DISARM × 04 단위 하나, 둘인 열쇠 수(`PAIRED` 줄 수) 그대로 |
| T623(1~30일 자리) · T633(쉬운 판 둘) | `relay_days_tests.gd` 90~159 · 213~252 | 기대 PASS — 17 · 26일차는 새 머리 날이 아니고, ②는 31일 뒤 지문 |
| T588 ⑥ · T599 ⑤(기억 경로: 손님 셋 · 같은 의뢰인 · 앞 셋 같은 상대 · 같은 틀 이웃) | `regulars_tests.gd` | 기대 PASS — 실패하면 W2 |
| T627(손님 넷 이상) · T621 | `week2_frame_tests.gd` · `regulars_tests.gd` | 기대 PASS — 손님은 늘기만 |
| 17일차 목록 사본의 져 주기 반증 | `week2_frame_tests.gd` 1732~1735 | 기대 PASS — 목록이 하나 늘 뿐 |
| T637(같은 날 같은 가산) · T636 · T596 · T582(쌍둥이 표) · T198 ③ | `intent_tests` · `first_touch_tests` · `twin_alarm_tests` · `stage6_tests` | 기대 PASS — 새 판은 가산 · 첫 닿음 0 · 게으른 손 만점 아님 · 조합 새것 |
| T598 · `character_tests` ⑧ | `regulars_tests` · `character_tests` | 기대 PASS — 줄을 얹은 판 셋은 기억 사본 · 문 자리 사본의 S0이 아니거나(`master_sweep`), ⑧이 `moment_lines`를 안 본다(`bet_head`) |
| 새 판이 지나는 일반 검사 | T117 · T572(`story_words_tests`) · `client_line_tests` · `style_tests` · `text_reveal_tests` · `murmur_tests` · `day_tests` INFO · T422~T425(`character_tests` — 토마소는 이미 표에 있음, 노트에 없는 판은 `INFO T424`) | 기대 PASS |
| 걷기 골든 | `tests/golden/story_walk_100.txt` · `story_walk_500.txt` | **다시 씀** — 17 · 26일차 앞 셋 · 그 뒤 돈 · 평판 누적 · door 손의 길. `story_walk_42` · `tale_walk_42` · `_nostory`(`-Old14` — 15일 뒤가 8~14일의 되풀이라 17 · 26일차 파일을 안 씀)는 same 기대 |
| UI | `ui_shots.gd` 208~210 · 1490~1495 꼴 | **새 장 하나**(작업 6 — 자리가 셋을 넘으면 뺌) |

- `impact.psd1`: 걸음 이름 0줄(R13k2 선례). 새 데이터 파일은 경로 묶음으로 고른다 — 작업 0 ③이 Grep으로 확인.
- 작업 0 ③이 아래 열쇠로 한 번 더 Grep해 표에 없는 자리가 나오면 표를 보고서에서 늘린다(계획은 그대로): `porter_splash.tres"` · `straw_credit.tres"`가 함께 적힌 표(토마소 · 무장 해제 판의 명단) · `opponent_04` 명단 · `load_tree(COMMISSION_DIR)`의 `size() ==` · `DisarmCondition`을 세는 줄.

## 작업 목록

**차례**: 작업 0~10 → 작업 11(골든 쓰기 — verifier) → 확인 ① → (핀만 어긋나면) 메인이 핀 한 줄 → 확인 ② → 커밋 C1 · C2(둘 다 확인 뒤). C1 홀로는 골든이 안 맞는 중간 커밋이라 C1에서 끊지 않는다(R13k2 선례).

| # | 대상 | 할 일 | 완료 확인 |
|---|---|---|---|
| 0 | 읽기만(구현자) | ① `day_17.tres` · `day_26.tres`의 `commissions` 차례와 `first_blood_usurer`의 인덱스(둘 다 2 기대) ② `opponent_05.tres` · `opponent_08.tres` `tiers`의 `from_day` — 17 · 26일차의 단(예비 걸음의 `-Tier`) ③ "걸릴 시험" 끝 줄의 Grep ④ `git -C C:\godot\bravi-r02b log -S "counter-r13i2-straw" --oneline`의 커밋이 `counter-r13i2-straw`를 더할 때 고친 자리(`ui_shots.gd` 표 · 함수 · `run_ui_shots.ps1` 92 `$count` · 그 밖) ⑤ `score_script_tests.gd`의 `straw_credit` 줄 꼴 ⑥ T626의 `floor_flourish` 반증 자리 ⑦ `tests/duel_stats.gd`에서 `miss`가 `-Guard parry`(받아넘김 손)에도 먹는지 Grep — 안 먹으면 `r13k3boltmiss`의 `-Miss 0.15`를 `-Jitter 0.3`으로(D7) | 보고서 "작업 0"에 일곱 줄 |
| 1 | `data/commissions/variants/porter_bolt.tres`(새) | D2 | T117 · T572 · `client_line_tests` PASS, 사연 · 한마디 글자 수 보고 |
| 2 | `data/days/day_17.tres` · `day_26.tres` | D2 날 파일 — `first_blood_usurer` 바로 앞 · `ext_resource` · `load_steps` | T638 ① ② · T627 · T588 · T599 · T623 PASS |
| 3 | 시험 표 여덟 자리(파일 열) | "걸릴 시험"의 **고침** 줄 가운데 T593 · T626 · 핀 · T638 밖 전부 | 그 시험들 PASS |
| 4 | `tests/relay_days_tests.gd` | T638(D8 — 본 줄 · 반증) | T638 PASS · 반증 둘이 문다 |
| 5 | `variants/master_sweep.tres` · `variants/bet_head.tres` · `porter_bolt.tres` · `tests/moment_tests.gd` 37 | D5(`moment_lines` 둘씩 — `MomentLine` `ext_resource`는 `first_blood.tres` 꼴) · `REAL_TABLE` | T593 PASS(INFO 줄의 "가장 긴 줄"을 보고) |
| 6 | `tests/ui_shots.gd`(+ 작업 0 ④의 자리) | 새 장 `counter-r13k3-bolt` — `_counter_last_page(PORTER_BOLT_PATH, 17, "카운터: 17일차 — 품팔이 토마소의 무장 해제(세라피나 6단, 둘째 문단)")`. 작업 0 ④의 자리가 셋을 넘으면 **안 한다**(보고서 "창에서 안 봄") | 확인 ①의 ui 줄에 NEW 1 |
| — | **커밋 C1**(작업 1~6 — 데이터 · 시험) — 확인 뒤 | | |
| 7 | `tests/story_walk.gd` · `tests/twin_alarm_tests.gd` T626 | D3(`RELAY_FLOORS` · `floors` · 주석) · T626 반증 | T626 PASS · 확인 ①의 `walkrelay,*,1-30,floor_disarm` 두 손 |
| 8 | `tests/story_walk.gd` 985~989 | D6 — 어림 값(`8-30\|fbtp` 34 · `1-30\|repeated` 10)과 주석 한 줄. 확인 ①의 `walkpin`이 다르면 메인이 잰 값으로 한 줄 | 확인 ① 또는 ②의 `walkpin` 모두 SAME |
| 9 | `tests/verify.ps1` | D7 걸음 일곱(여섯 + 예비) — 세 자리 | `check.ps1 -DryRun`의 표 검사 OK · 확인 ①에 걸음마다 줄 |
| 10 | 읽기만(메인) | 작업 1~9의 `git -C C:\godot\bravi-r02b diff --stat`이 이 계획의 파일 밖을 안 건드림 | 보고서 "한 일"의 파일 목록 |
| 11 | 골든(verifier 묶음 — 메인이 차례를 받아 verifier에 넘김. 구현자 · 메인은 Godot을 안 돌린다) | 작업 0~9 뒤, R13k2 작업 12의 다섯 명령 그대로(`run_story_walk.ps1` ⓐ `-Mode base -Old14 -Days 42 -Hands always -WriteGolden` ⓑ `-Mode base -Days 100 -Hands always -WriteGolden` ⓒ `-Mode base -Long -Hands always -WriteGolden` ⓓ `-Mode base -Old14 -Days 42 -WriteGolden` ⓔ `-Mode base -Old14 -Days 42 -NoStory -WriteGolden`). 그 뒤 `git -C C:\godot\bravi-r02b diff --stat -- tests/golden`과 파일마다 바뀐 줄의 첫 · 끝 날 | 기대: 바뀌는 것은 `story_walk_100` · `story_walk_500`, 첫 날 17. ⓐ · ⓓ · ⓔ가 바뀌면 멈춤(W3) |
| — | **커밋 C2**(작업 7~11 — 걷기 · 봇 · 골든). 커밋 글에 골든 diff의 까닭(17 · 26일차 앞 셋이 바뀌어 그 날의 판 · 돈 · 평판과 door 손의 길이 달라짐) | | |
| 12 | 문서 | 아래 "문서" | — |
| — | **커밋 C3**(문서 — 메인) | | |

## 확인 (verifier — 메인은 요약만 받는다)

| # | 언제 | 명령(한 줄) | 기대 요약 |
|---|---|---|---|
| ① | 작업 11 뒤 | `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn rules -Budget 240 -TestJobs 2 -Long -Bots r13k3bolt,r13k3boltmiss,r13k3sweep,r13k3sweepparry,r13k3bet,r13k3betparry` | `CHECK: OK`(`PARTIAL`이면 같은 명령 다시). tests ALL PASS · storygold · storygold100 · storygold500 same. 걷기: `walkrelay,always,1-30,floor_disarm,3,3,OK` · door도 OK(아니면 D3의 규칙) · `floor12_disarm` OK · `same_kind` · `plain_over` · `lazy_a_over` · `lazy_b_over` 0 · `share` ≤ 25, `walkpin` SAME. verifier는 걸음마다 `stat,` · `score,` · `disarm,` · `moment,` 줄을 **그 걸음이 돈 실행의 `logs:` 폴더에서 Grep**해 전한다(캐시에는 `moment` · `disarm`이 안 남음 — BACKLOG R13k-2). UI는 DIFF가 아래 목록 안이면 기대 |
| ② | ①에서 `walkpin`만 어긋나 메인이 핀을 고친 뒤(그때만) | ①과 같은 명령(봇은 캐시에서) | `CHECK: OK` |
| ③ | W1에서만 | `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn rules -Budget 240 -TestJobs 2 -Long -Bots r13k3boltalt` | 05 · 08 각각의 100점 · 평균(`logs:`에서) |

- **UI DIFF 기대 목록**: 새 장 `counter-r13k3-bolt`(NEW — 메인이 새 `sonnet` 하위 에이전트에게 "말풍선 · 둘째 문단 끝 문장까지 보이는가 · 넘침"만 묻는다), 연습 고름 장 가운데 세라피나 · 브루노 · 굴리엘모의 판 카드가 실린 장(`select-*` — R13k2 보고서 3절의 선례). 목록 밖 DIFF는 멈춤.
- 못 넘으면: 봇 문은 W1, 걷기 문은 W2 · W3.

## 문서 (C3 — 메인)

- `docs/DECISIONS.md` 5533~5539(D1~D8 — 잰 값으로: 글자 수 · 봇 표 · 두 손의 `fired` · 핀 값).
- `docs/rules/commissions.md`: 142행 줄 얹은 판에 `variants/master_sweep` · `bet_head` · `porter_bolt`(R13k3 5537), 165행 "못 닿은 것"의 무장 해제를 "1~30일 3날(3 · 17 · 26) — 1-30 창의 실패 문 `floor_disarm ≥ 3`(R13k3 5535)"로, 167행 "무장 해제 30일 셋은 R13k3"을 닫음, 순간 줄 절에 D4의 고르는 규칙 · "짚는가"의 잼 한 줄.
- `docs/story/characters.md`: tomaso · serafina의 "나오는 판"에 `variants/porter_bolt.tres`(17 · 26일차 — T424 INFO를 막음).
- `docs/BACKLOG.md`: R13k2-1(ㄱ 셋 — 나머지는 새 R13k3-1), R13k2-2(닫음 — 새 판 · `floor_disarm`), R13i-1 · R13j-3(무장 해제 30일 셋 닫음)에 끝맺음 한 줄씩. 새 줄: R13k3-1 [R13k4] 열쇠 표 ㄴ의 판 · 이 계획의 잼에서 못 닿은 줄 · 안 갈린 판, R13k3-2 [스토리 나무 · R13m] 합칠 때의 무장 해제 조합(아래 알림 ⑤).
- 로드맵 37행 R13k 줄의 덧계획 꼬리에 R13k3 · R13k4.
- `docs/PROGRESS.md` 끝 · 보고서 `docs/reports/R13k3-moment-disarm.md`(D1의 표 · 봇 표 · 두 손의 `fired` 표 · 핀 · 글자 수) · `docs/HANDOFF.md` 규칙 갈래 문단(다음은 R13k4) · 스토리 알림 블록(아래 절). CLAUDE.md 0줄(R13m).

## 위험

- **W1 새 판의 봇 문 미달**(세라피나 6단 — 쉬운 꼴 E10은 "10일차 앞뒤"를 말했고 17 · 26일차는 늦은 날이라 6단은 날의 결이지만 받아넘김의 틈이 좁을 수 있다): 확인 ③(`r13k3boltalt` — 05 아고스티노 · 08 코르넬리아, 17일차의 단)을 한 번 더. 하나가 넘으면 그 상대로 바꾼다 — `opponent` · 첫 문단의 버릇 귀띔 한 문장(그 상대 `habit.description`에서 메인이 지시문에 초안) · T404 `PAIRED`에 한 줄(× 05는 `silvio_scale`, × 08은 `lace_4`와 짝 — 결정 5534) · 상대별 명단 두 자리(`second_opponent_tests` · 그 상대의 시험) · T638 ③, 그리고 확인 ①을 다시. 둘 다 못 넘으면 **새 판을 통째로 되돌린다**(새 파일 · 날 두 줄 · 표의 줄 · T638 · `REAL_TABLE` 한 줄 · `floor_disarm` 줄 — `info_disarm` INFO는 남음), 보고서에 수, 메인이 사용자에게 묻는다(R13f D5 선례). `master_sweep` · `bet_head`의 줄은 그대로 커밋.
- **W2 날 목록의 불변식**(T588 · T599 · `same_kind` · 앞 셋 같은 상대 — 플래그 길에 따라 앞 셋이 다를 수 있다): 실패 글의 날 · 길을 보고, 17 · 26일차 가운데 문 날을 **10일차**(`swarm_customs/08 | washer_hand/01 | first_blood_usurer/03`의 대금업자 앞, 세라피나 3단 — 무장 해제 날 3 · 10 · 17, 사이 이레)로 옮긴다. 그때 `r13k3bolt`에 `-Tier 3` 걸음 하나(`r13k3bolt3`)를 더해 확인 ①을 다시. 그것도 물면 멈추고 보고.
- **W3 핀 · 골든이 어림 밖**: D6의 두 핀 밖이 움직이거나, `-Old14` 골든(ⓐ · ⓓ · ⓔ)이 바뀌거나, 17일차 앞이 바뀌면 원인 날을 보고하고 멈춤(17 · 26일차 파일 밖은 안 건드렸으니 다른 날이 바뀌면 걷기의 길이 갈린 것 — door 손의 돌려보내기가 가장 그럴듯함).
- **W4 스토리 나무와 합칠 때**: 이 계획의 표 고침 가운데 그쪽도 고친 파일이 여럿이다(알림 ②) — 행의 합으로. 이 계획과 상관없이 합칠 때 무는 것 하나를 미리 적는다(알림 ⑤).
- **W5 세라피나의 얼굴**: 라이벌이 남의 대리로 토마소를 치는 판 — `characters.md`의 serafina 노트와 어긋나면(design 검토) 상대를 W1의 05 · 08로 바꾸는 같은 길.
- **W6 봇 시간**(이 컴퓨터 — BACKLOG R13i2-4): 걸음 여섯 × 60판. 줄일 차례는 D7.
- **W7 UI 새 장의 자리**: 작업 0 ④에서 셋을 넘으면 장을 빼고, 사연의 넘침은 T117 · `counterfit` 줄로만 본다(보고서 "창에서 안 봄").

## R13k4에 넘길 것 (이 계획의 끝 — 그리고 R13k3가 크다는 검토가 나오면 끊을 자리)

- **R13k4 = 순간 줄 넓히기 ㄴ**: D4 표의 ㄴ 판 전부(줄 둘씩 · 두 손 잼), 이 계획의 잼에서 못 닿은 줄 · 안 갈린 판의 열쇠 바꿈(BACKLOG R13k3-1), `straw_credit`(무장 해제 첫선의 줄 — BIG_FINISH의 베아트리체 큰 칼질 유무를 작업 0에서). 사본이 딸린 판(`sister_hat` 셋 — 같은 줄)은 그 계획에서 한 묶음으로. 그 뒤 R13m(점검 · 묶음의 `-Full -Long` · 공용 ff) → 판 R18.
- **끊을 자리**(검토가 이 계획을 크다고 보면): R13k3 = 무장 해제(D1~D3 · D6 · D8 · `porter_bolt`의 줄 둘 · 걸음 `r13k3bolt` · `r13k3boltmiss`)만 남기고, D4 표 · D5의 `master_sweep` · `bet_head` · 걸음 넷을 R13k4로 옮긴다(R13k4의 ㄴ은 R13k5로). 옮겨도 작업 차례 · 확인 명령은 걸음 이름만 준다.

## 스토리 나무에 알릴 것 (메인이 HANDOFF 스토리 알림 블록에)

"R13k3가 1~30일 무장 해제를 세 날로 세우고 진짜 판 셋에 순간 줄을 얹었다 — ① 새 판 `data/commissions/variants/porter_bolt.tres`(품팔이 토마소 × 세라피나 6단, 무장 해제 2)가 **17 · 26일차 목록의 `first_blood_usurer` 바로 앞**에 선다(`data/days/day_17.tres` · `day_26.tres` — 그쪽 변경 0). 걷기의 새 실패 문 `floor_disarm ≥ 3`(1-30 창, always · door — 3 · 17 · 26일차), 31일 뒤 창은 INFO. ② 고친 파일과 그쪽 가지(`story-130`, 갈림점 `7a712c1b`)의 변경 견줌: **그쪽 0** — `day_17` · `day_26` · `variants/master_sweep` · `variants/bet_head` · 새 `porter_bolt` · `relay_days_tests.gd`(T638) · `moment_tests.gd`(`REAL_TABLE`) · `twin_alarm_tests.gd`(T626) / **그쪽도 고침 — 행의 합으로**: `chapter_tests.gd`(T262 ⑧ 무장 해제 허용 목록 — 그쪽 780줄) · `disarm_tests.gd`(`T530_FILES` — 그쪽 4줄) · `second_opponent_tests.gd`(세라피나 명단 — 34줄) · `fourth_opponent_tests.gd`(04의 의뢰 명단 — 8줄) · `counter_art_tests.gd`(`PORTRAITS` — 53줄) · `stage_tests.gd`(`ASSIGNED` — 40줄) · `score_script_tests.gd`(T490 두 줄 · `ROW_COUNT` — 534줄, 수는 두 쪽이 더한 합) · `provoke_tests.gd` · `sequence_tests.gd` · `timed_tests.gd`(의뢰 트리 수 139 → 140 — 그쪽이 더한 수와 합) · `story_walk.gd`(`RELAY_FLOORS` · `MIX_PINS` — 650줄) · `verify.ps1`(걸음 일곱 — 151줄) · `ui_shots.gd`(새 장 — 826줄, 작업 6을 했을 때) · 골든 `story_walk_100` · `story_walk_500`(그쪽도 다시 씀 — 합친 뒤 한 번 더). ③ 순간 줄: `master_sweep` · `bet_head`에 줄 둘씩(UNTOUCHED · PARRIED) — **`bet_head_pre_hand`(그쪽 문 자리 사본)는 0줄**이다. `character_tests` ⑧은 `moment_lines`를 안 보니 시험은 안 문다. 같은 말을 사본에도 둘지는 그쪽이 고른다(권고: 둔다 — S0을 맡은 손과 사본을 맡은 손이 같은 판에서 다른 정산 말을 듣지 않게). ④ 순간 줄 열쇠 표(계획 D4)의 그쪽 몫 — `first_blood_poor` · `bet_falls` · `draper_apron` 가족 · 앞 셋에 서는 `STORY_PENDING` 판 열다섯 · `chains/` — 권고만: 판마다 줄 둘, UNTOUCHED · PARRIED를 바탕으로 짝 규칙이 허락하는 열쇠(지정 부위 = ONLY_PART, 져 주기 = FELL_*), 두 손에서 갈리는지 봇 `-Moments`로 잼. ⑤ **이 계획과 상관없이 합칠 때 무는 것**(Grep — 메인이 git으로 다시 확인): 그쪽의 새 무장 해제 판 `variants/silvio_pepper`(× 01)는 이쪽 `ines_fair` · `sister_sword`와 DISARM × 01 단위 셋이 되어 T404 ①이 문다(둘까지) · `variants/silvio_band`(× 06)는 이쪽 `straw_credit`과 둘이라 `PAIRED`에 한 줄이 든다. 이 계획이 × 04를 고른 까닭이기도 하다(× 04는 두 쪽 0). ⑥ 합친 뒤 걷기 골든 · `run_event_digest.ps1 -Write`를 한 번."

## 메인이 대신 고른 것 (묶음 규칙 — 답에 따라 달라지는 것)

- ① **ㄹ 대신 새 판**(D1): 나(ㄹ `return_baker`)면 걷기의 무장 해제 날이 안 는다(근거) — `floor_disarm`을 못 세우고 INFO로 남는다.
- ② **날 17 · 26 · 상대 04**(D1): 나(다른 날 · 상대)면 W2 · W1의 길(10일차 · 05 · 08)로 같은 작업을 다시.
- ③ **의뢰인 토마소**(D1): 나(다른 인물)면 사연 · 한마디 · 그림 · 노트 줄만 바뀐다.
- ④ **`floor_disarm`을 실패 문으로**(D3): 나(INFO 그대로)면 작업 7과 T626 줄을 뺀다.
- ⑤ **`1-30|repeated` 핀을 올림**(D6): 나(올리지 않음)면 새 판을 한 날에만 세우고 무장 해제 셋째 날을 다른 새 판으로 — 계획을 다시 쓴다.
- ⑥ **순간 줄 ㄱ = 앞 셋에 가장 자주 서는 판 셋 · 잼은 적기만**(D4): 나(문으로)면 안 갈린 판의 줄을 되돌리고 확인을 한 번 더.
- ⑦ **`bet_head_pre_hand` 0줄**(D5): 나(따름)면 31일 뒤 자리 파일 하나를 R13k2 D4처럼 고친다(스토리 나무와 겹침 하나 늘어남).
