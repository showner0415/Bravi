# 계획 076b — 되풀이의 폭(되풀이 의뢰인 여섯 × 베아트리체 · 굴리엘모, 꼬리 판 일곱을 다시 섞음)

- 계획 번호: 076b · 버전 **v1** · 2026-12-01
- 개발 단계: 6단계 뒤의 메인 스토리 묶음(진행 중 ①). 로드맵 `docs/plans/074-story-expansion-roadmap.md` v3의 다섯째 계획(076의 덧계획). 메인이 대신 고르는 묶음.
- 번호: 결정 **2087~2096**, 테스트 **T409**(새) + T406(`THIN_FILTERED_DAYS`를 지움)과 표 · 명단 테스트(`story_tables.gd` `CROSSOVER`, `counter_art_tests.gd` `PORTRAITS`, `stage_tests.gd` `ASSIGNED`, `second` · `sixth` · `seventh_opponent_tests.gd`)를 같은 ID로 고쳐 씀. 이 파일을 쓸 때 본 나무에 새 이름(아래 2090의 파일 여섯 · 단계 `wide*` · `T409`)이 0이다(작업 0이 두 나무에서 다시 Grep). 규칙 갈래는 결정 1980~대를 쓴다.

## 근거

- 범위: 로드맵 "계획의 차례" 표 366줄(076b — 기존 되풀이 의뢰인 여섯 × 다른 기존 상대의 되풀이 판 여섯 안팎, 새 그림 0, 2010의 둘까지 안, 꼬리 판에 섞음, 늦은 날의 되풀이가 같은 세 얼굴만이 되지 않게 — 첫 재미 판 앞 2027, 크기 작다, R06 전이라 져 주기 없음). 위험 R1(414줄 — 결투 자리의 60~70%가 되풀이, 되풀이 상대 셋은 15일차부터 끝 단). 결정 2001(날 목록의 꼴 — 머리 날 파일 = 머리 + 그날 꼬리 − 그 의뢰인의 되풀이 판), 2007(단 사다리는 펴지 않음), 2010(같은 조건 · 부위 · 상대 조합은 전체에서 둘까지), 2012(새 상대마다 되풀이 판 하나 — 078~), 2051(꼬리 판 일곱 — "값은 임시, 076b가 되풀이의 폭을 섞는다").
- BACKLOG 076-2 · 결정 2086: 21 · 27일차는 그날 의뢰인의 되풀이 판을 빼면 꼬리에 상대가 둘뿐이라 T406 ③(앞 셋에 같은 상대 없음)을 머리가 걸러진 줄에서 건너뛴다(`tests/week2_frame_tests.gd` 36~37줄 `THIN_FILTERED_DAYS`, 1263줄의 갈래). **이 계획이 목록을 비운다**(완료 기준 1).
- 076이 남긴 것(보고서 `docs/reports/076-chains-dojo-fathers-sword.md`): tests **308**(조각 84 · 65 · 82 · 77), 걷기 늘 해냄 장 첫날 5 · 20 · 33 · 46 · 60 · 엔딩 60, 늘 거절 5 · 20 · 34 · 48 · 62 · 엔딩 66, `walkchain` dojo 15 → 32 · fathers_sword 17 → 37, `walkratio,15-34` 늘 해냄 17% · 반반 13%, `walkgap` 늘 해냄 11, 100일 골든 셋 15일차부터 다름, UI 147(연습 화면 장 다섯은 의뢰 목록이 바뀌면 DIFF — 2083), 바탕의 `data/opponents` 마지막 커밋 `041e939`.
- 코드 · 데이터로 확인한 것(이 파일을 쓸 때):
  - 꼬리 판 `data/days/tail_1~7.tres`: 지금 일곱 모두 같은 되풀이 여섯(`first_blood` 에밀리오 × 01 · `legs_only` 오르솔라 × 02 · `first_blood_usurer` 비토리오 × 03 · `throw_match` 이네스 × 01 · `feather_cut` 클라라 × 01 · `throw_bet` 가스파로 × 01)을 차례만 바꿔 담는다 — 목록 여섯 가운데 넷이 바르톨로. `base_guests 5`. d일차(15~98) = `tail_((d − 15) mod 7 + 1)`.
  - 머리 날 파일과 그날의 꼬리: 15 `tail_1`(머리 `dojo_1` 로렌초 대련, 뺄 것 없음) · 17 `tail_3`(`fathers_sword_1` 브루노 팔, 이네스를 뺌) · 21 `tail_7`(`dojo_2` 베아트리체 다리, 오르솔라) · 24 `tail_3`(`fathers_sword_2` 굴리엘모 첫 피, 가스파로) · 27 `tail_6`(`dojo_3` 아고스티노 몸통, 비토리오) · 30 `tail_2`(`fathers_sword_3` 바르톨로 받아 주기, 가스파로) · 32 `tail_4`(`dojo_4` 로렌초 모자, 뺄 것 없음) · 37 `tail_2`(`sister_sword` 바르톨로 무장 해제, 이네스).
  - T406(`week2_frame_tests.gd` 1236~1289줄): 15~98일차의 줄마다 `_flag_sets()` 갈래와 "그날 머리의 `requires_flags`를 더한" 갈래로 ① 한 의뢰인 하나 ② 별마다 손님 셋 이상 ③ 앞 셋에 같은 상대 없음 ④ 같은 틀(`_class_key` — 조건 스크립트 + 지정 부위)이 이웃하지 않음 ⑤ `base_guests` ≤ 줄의 수 ⑥ 1~34일차 머리 없는 날 넷 이어지지 않음 ⑦ 92~98일차 연계 판 없음. 둘째 판부터의 머리(`requires_flags`가 있는 21 · 24 · 27 · 30 · 32 · 37일차)는 기본 갈래에서 걸러진다 — 그 줄은 머리를 뺀 꼬리다.
  - **T238(`story_tests.gd` 955~1043줄)의 "되풀이 인물" = 날 목록에 서는 이야기 아닌 의뢰의 의뢰인 이름과 상대 파일 전부.** 지금 되풀이 상대는 01 · 02 · 03뿐이다. 새 되풀이 판의 상대가 장 · 연계 이야기의 상대와 같으면 그 이야기마다 `CROSSOVER`(`tests/story_tables.gd`) 줄이 있어야 하고, 표의 줄은 실제로 겹쳐야 한다(낡은 줄 검사).
  - 장 · 연계 이야기의 상대(`data/commissions/story/` · `chains/`): 04 세라피나 — `ledger_serafina`(3장 열쇠), 05 아고스티노 — `sheath_adele`(1장 열쇠) · `dojo_3`, 06 베아트리체 — `market_silvio`(2장 곁) · `dojo_2`, 07 굴리엘모 — `amends_leandro`(3장 곁) · `fathers_sword_2`, 08 코르넬리아 — `hearing_anselmo`(2장 열쇠) · `guild_matteo`(4장 곁), 10 바스티아노 — `scar_nino` · `edict_anselmo`. 09 멧돼지는 장 · 연계에 없다(`boar_drive` — 2주차 이야기, 축제의 짐승).
  - 06 · 07의 기존 조합(조건 · 부위): 06 — 져 주기(`after_baker`) · 대련(`pair_baker`) · 칼 든 팔(`rival_milliner`) · 첫 피(`market_silvio`) · 다리(`dojo_2`). 07 — 받아 주기(`amends_leandro`) · 대련(`bet_falls`) · 다리(`noble_baker`) · 모자(`pair_hatter`) · 첫 피(`fathers_sword_2`). 부위 번호: 0 머리 · 1 모자 · 2 몸통 · 3 칼 든 팔 · 4 칼 든 손 · 5 다리(`dun_master` · `pair_hatter` · `dojo_3` · `fathers_sword_1` · `washer_hand` · `customs_boots`). 짝 표 `PAIRED` 두 줄, T404 둘인 열쇠 2.
  - T198(`stage6_tests.gd` 155~375줄): ② 새 의뢰(`WEEK1` 밖)의 조합이 다른 모든 의뢰와 다르다(짝 표 밖), ③ 같은 의뢰인의 1주차 의뢰와 조건 타입 · 상대가 **둘 다** 같으면 떨어짐 — 클라라의 1주차는 `feather_cut`(지정 부위 × 01) · `rival_milliner`(지정 부위 × 06), 비토리오는 `first_blood_usurer`(첫 피 × 03) · `dun_master`(지정 부위 × 05).
  - 06 · 07의 끝 단: 둘 다 6단, 06은 15일차 · 07은 16일차부터(`week2_frame_tests.gd` 39~42줄 `FROM_DAYS`). 기본 자세 9 · 4(상대 파일 — 의뢰가 `opponent_posture_max` · `opponent_recover_posture`로 덮는다). 06은 모자 그림이 있다(`beatrice_art.tres` `hat`).
  - 버릇 귀띔 낱말(`habit_tests.gd` 595줄 `HINT_WORDS`): 06 "챙" · 07 "붙", 07에는 "크게 휘두"를 쓰지 않는다(597줄 `NO_COMMON_HINT`). 기존 문장: 06 "소매를 두 번 스치면 챙 베기로 위를 두 번 베요"(`dojo_2`), 07 "붙어 있으면 셋째에 밀치오"(`bet_falls`).
  - 되풀이 의뢰인의 말씨 · 흥정 별: 에밀리오 하오체 · 3, 가스파로 하오체 · 2, 비토리오 하오체 · 5(평판 맡음 −4 · 해냄 0), 오르솔라 "-요" · 3, 이네스 "-요" · 4, 클라라 "-요" · 4. 그림 `emilio` · `gasparo` · `vittorio` · `orsola` · `ines` · `clara.png`(있음).
  - 상대별 의뢰 명단 테스트: `sixth_opponent_tests.gd` 226줄(06 — `dojo_2` · `market_silvio` · `after_baker` · `pair_baker` · `rival_milliner`), `seventh_opponent_tests.gd` 255줄(07 — `fathers_sword_2` · `amends_leandro` · `bet_falls` · `noble_baker` · `pair_hatter`), `second_opponent_tests.gd` 168 · 174줄 근처(파일마다 기대 상대, 나머지는 01). `load_tree` 차례 = 바로 아래 파일 → 하위 폴더 이름순(`chains` < `story` < `variants`), 폴더 안 이름순.
  - 규칙 갈래: R05c의 판 R5c가 답을 기다린다 — 답이 "나 · 다 · 라"면 **05 · 06 · 08의 상대 파일**이 바뀐다. R06은 져 주기 의뢰(`throw_match` · `throw_bet`)를 고친다.

## 목표와 범위

이번 작업으로 확인할 결과:

1. 15~98일차의 꼬리 판 일곱이 되풀이 판 **열둘**(기존 여섯 + 새 여섯) 가운데 의뢰인마다 하나씩을 담고, 꼬리 판마다 앞 셋에 01 · 02 · 03 밖의 얼굴(베아트리체 06 · 굴리엘모 07)이 하나 이상 선다. 새 판 여섯은 각각 꼬리 판 셋에, 기존 여섯은 각각 넷에 선다.
2. `THIN_FILTERED_DAYS`가 지워지고 T406 ③이 21 · 27일차의 머리가 걸러진 줄에서도 OK다(BACKLOG 076-2를 닫음).
3. 새 T409가 꼬리 판의 폭(의뢰인 하나씩 · 앞 셋의 얼굴 · 15일차부터 끝 단 · 머리 날 파일 = 머리 + 그날 꼬리 − 머리 의뢰인 · 져 주기는 앞 셋 밖)을 지킨다.
4. 새 의뢰 여섯이 끝 단 봇 판의 띠 안이다(밖이면 의뢰 칸 사다리 두 걸음 안, 남으면 수를 판에).
5. tests **309** ALL PASS, 걷기에서 늘 해냄 · 늘 거절 손의 `band` · `bandend` OK와 `walkchain` 그대로, `OLD14` 42일 골든 셋 SAME, 100일 골든 셋을 다시 쓰고 처음 다른 날 15일차 이상, UI 147은 연습 화면 장만 DIFF.

범위 밖: 한 번뿐인 판 · ⑤ 염색장 · 첫 창의 밀도 30% · 손맛 판(076c), 되풀이 상대의 늦은 단(081 — 2007), 새 상대의 되풀이 판(078~ — 2012), 상대 파일(`data/opponents/`), 져 주기 의뢰, 새 그림 · 새 무대, 1~14일차의 날 파일.

## 설계 결정

2087. **이 계획의 폭과 번호**(**메인이 대신 고름**): 새 되풀이 의뢰 여섯(`data/commissions/variants/`), 꼬리 판 일곱의 목록, 머리 날 파일 여덟의 꼬리 부분, 까닭 표 넷(새 둘 · 고친 둘), 테스트 하나(T409) · 고친 T406 · 표와 명단 테스트, 봇 판 단계 열넷, 100일 골든 셋. 새 그림 · 새 무대 · 새 상대 · 게임 코드(`scripts/`) · 새 조건 · 새 봇 칸은 0이다. `data/opponents/` 0줄.

2088. **새 되풀이 판 여섯 — 상대는 베아트리체(06) · 굴리엘모(07)만**(**메인이 대신 고름**):

| 파일 | 의뢰인 | 상대 | 조건 | 새 조합인가 | T198 ③(같은 의뢰인의 1주차와) |
|---|---|---|---|---|---|
| `draper_apron` | 포목상 에밀리오 | 07 굴리엘모 | 지정 부위 몸통 · 유효타만 | 새(몸통 × 07) | 첫 피 × 01과 다름 |
| `bet_head` | 노름꾼 가스파로 | 07 굴리엘모 | 지정 부위 머리 · 유효타만 | 새(머리 × 07) | 져 주기 × 01과 다름 |
| `dance_shove` | 무용 교사 오르솔라 | 07 굴리엘모 | 지정 부위 칼 든 팔 · 유효타만 | 새(팔 × 07) | 다리 × 02와 상대가 다름 |
| `sister_hat` | 바르톨로의 누이 이네스 | 06 베아트리체 | 지정 부위 모자 · 유효타만(모자를 씌움) | 새(모자 × 06) | 져 주기 × 01과 다름 |
| `milliner_hold` | 모자 장인 클라라 | 06 베아트리체 | 받아 주기 | 새(받아 주기 × 06) | 지정 부위 × 06(`rival_milliner`)과 조건 타입이 다름 |
| `usurer_hand` | 대금업자 비토리오 | 06 베아트리체 | 지정 부위 칼 든 손 · 유효타만 | 새(손 × 06) | 첫 피 × 03 · 머리 × 05와 상대가 다름 |

- 여섯 모두 새 조합이라 짝 표 `PAIRED`는 0줄, T404 둘인 열쇠는 2 그대로(2010의 "둘까지"를 쓰지 않는다). 조건 여섯이 서로 다르다(몸통 · 머리 · 팔 · 모자 · 받아 주기 · 손).
- 까닭(얼굴): 06 · 07은 1주차부터 거리에서 칼을 대는 동네 사람(모자 가게 · 빵집)이라 날마다 서도 어색하지 않고, 둘 다 15 · 16일차부터 끝 단이라 봇 판을 끝 단 하나로 잰다(2007).
- 버린 길: 04 세라피나 · 05 아고스티노 · 08 코르넬리아 · 10 바스티아노 — 장의 **열쇠** 상대(3장 · 1장 · 2장 · 4 · 5장)가 날마다 되풀이에 서면 장의 무게가 흐려지고(premise 둘째 답), 04 · 10은 메인 스토리의 인물이다. 09 멧돼지 — 장 · 연계와 겹치지 않지만 축제의 짐승이 98일차까지 날마다 서는 것이 어색하고 부위 표(`aim_table`)가 달라 조건이 좁다. 되돌리기: 쉽다 — 의뢰 파일 여섯과 꼬리 판의 줄.
- 06에 서는 셋(`sister_hat` · `milliner_hold` · `usurer_hand`)은 판 R5c의 답에 묶인다(2093).

2089. **까닭 표 — 06 · 07이 되풀이 상대가 된다**(T238 · 2009):
- 06 · 07이 되풀이 상대가 되면 그 둘이 상대인 장 · 연계 이야기 넷이 겹친다. `tests/story_tables.gd` `CROSSOVER`: 새 줄 `"market_silvio": {"who": ["opponent_06.tres"], "decision": 2089}` · `"amends_leandro": {"who": ["opponent_07.tres"], "decision": 2089}`, 고친 줄 `dojo_2`의 who에 `"opponent_06.tres"` · `fathers_sword_2`의 who에 `"opponent_07.tres"`를 더하고 결정 번호를 2089로. 표 여덟 줄 → 열 줄.
- 까닭(한 줄씩 — 로드맵 2009 표의 꼴): 베아트리체는 1주차부터 모자 가게 일로 동네에서 칼을 대는 사람이고, 2장 시장 판(`market_silvio`)과 도장 마루 판(`dojo_2`)은 그 칼이 큰일에 불려 나온 날이다. 굴리엘모는 빵집 일로 동네에서 칼을 대는 사람이고, 3장 사과 판(`amends_leandro`)과 광장 시합(`fathers_sword_2`)은 그 칼이 큰일에 불려 나온 날이다. 이야기의 글은 0줄(그들은 상대로 서고 의뢰를 들고 오지 않는다 — premise 둘째 답의 걱정은 의뢰인 쪽이다).
- 앞으로의 계획에 걸리는 것(알림): 076c 이후 06 · 07을 상대로 쓰는 이야기는 `CROSSOVER` 줄이 필요하다. 2012의 새 상대도 되풀이 판을 가지면 같은 길이다(C3에서 로드맵 2009 · 2012 절에 한 줄).

2090. **자리와 이름**(**메인이 대신 고름**):
- 의뢰: `data/commissions/variants/`에 파일 여섯(2088의 이름 + `.tres`). 1주차의 되풀이 사본(`legs_only` · `first_blood_usurer` · `throw_bet`)과 같은 폴더다 — 새 폴더를 만들면 `load_tree` 차례와 명단 테스트가 한 번 더 흔들린다.
- 상대별 명단(`load_tree` 차례 — 오류 문구의 "기대 …"도 같은 명단, 계획 번호에 "076b"):
  - `sixth_opponent_tests.gd`(06): `["dojo_2.tres", "market_silvio.tres", "after_baker.tres", "milliner_hold.tres", "pair_baker.tres", "rival_milliner.tres", "sister_hat.tres", "usurer_hand.tres"]`
  - `seventh_opponent_tests.gd`(07): `["fathers_sword_2.tres", "amends_leandro.tres", "bet_falls.tres", "bet_head.tres", "dance_shove.tres", "draper_apron.tres", "noble_baker.tres", "pair_hatter.tres"]`
  - `second_opponent_tests.gd`: 파일별 기대 상대에 `draper_apron` · `bet_head` · `dance_shove` → 굴리엘모, `sister_hat` · `milliner_hold` · `usurer_hand` → 베아트리체.
  - 작업 0이 `tests/`에서 `load_tree(`를 다시 Grep해 다른 정확한 명단 · 수가 걸리면 이 줄에 더한다.
- 표: `counter_art_tests.gd` `PORTRAITS`에 여섯 줄(의뢰인의 기존 그림), `stage_tests.gd` `ASSIGNED`에 여섯 줄(2094의 무대).

2091. **꼬리 판 일곱의 차례와 머리 날 파일**(**메인이 대신 고름** — 2051을 바꿈):
- 약호: 기존 E1 `first_blood`(01 · 첫 피) · O1 `legs_only`(02 · 다리) · V1 `first_blood_usurer`(03 · 첫 피) · I1 `throw_match`(01 · 져 주기) · C1 `feather_cut`(01 · 모자) · G1 `throw_bet`(01 · 져 주기), 새 E2 `draper_apron`(07 · 몸통) · G2 `bet_head`(07 · 머리) · O2 `dance_shove`(07 · 팔) · I2 `sister_hat`(06 · 모자) · C2 `milliner_hold`(06 · 받아 주기) · V2 `usurer_hand`(06 · 손).

| 꼬리 판 | 목록(차례대로) | 앞 셋의 상대 | 새 판 |
|---|---|---|---|
| `tail_1` | V2 · E1 · O1 · I2 · G1 · C1 | 06 · 01 · 02 | V2 · I2 |
| `tail_2` | E2 · V2 · O1 · G2 · I1 · C1 | 07 · 06 · 02 | E2 · V2 · G2 |
| `tail_3` | C2 · V1 · O2 · G1 · E1 · I2 | 06 · 03 · 07 | C2 · O2 · I2 |
| `tail_4` | V2 · E2 · O1 · G1 · C1 · I1 | 06 · 07 · 02 | V2 · E2 |
| `tail_5` | G2 · C1 · V1 · O2 · I1 · E1 | 07 · 01 · 03 | G2 · O2 |
| `tail_6` | O2 · E1 · I2 · V1 · G1 · C2 | 07 · 01 · 06 | O2 · I2 · C2 |
| `tail_7` | G2 · V1 · O1 · C2 · I1 · E2 | 07 · 03 · 02 | G2 · C2 · E2 |

- 셈: 새 판은 각각 셋, 기존 판은 각각 넷(42칸 = 18 + 24). 꼬리 판마다 의뢰인 여섯이 하나씩. 앞 셋에 01 · 02 · 03 밖의 얼굴이 모든 꼬리 판에 있다.
- 지킨 규칙(이 표를 쓸 때 손으로 다 대 봄 — T406 · T409가 다시 본다): 앞 셋에 같은 상대 없음, 같은 틀(조건 + 부위)이 이웃하지 않음, **07의 판은 `tail_1`에 없다**(15일차에 07은 5단 — 16일차부터 6단), **져 주기(I1 · G1)는 꼬리 판의 앞 셋과 머리 날 줄의 앞 셋(머리가 선 줄 · 걸러진 줄)에 서지 않는다**(075b의 차례가 앞 셋에 져 주기를 두지 않았다 — 걷기 손의 평판 흐름과 R06의 판을 흔들지 않게).
- 머리 날 파일(= 머리 + 그날 꼬리 − 머리 의뢰인의 되풀이 판, 꼬리의 차례 그대로 — 2001 · 2077):

| 날 파일 | 목록 | 머리가 선 줄의 앞 셋 | 머리가 걸러진 줄의 앞 셋 |
|---|---|---|---|
| `day_15` | `dojo_1` · V2 · E1 · O1 · I2 · G1 · C1 | 03 · 06 · 01 | (첫 판 — 걸러지지 않음) |
| `day_17` | `fathers_sword_1` · C2 · V1 · O2 · G1 · E1 | 02 · 06 · 03 | (첫 판) |
| `day_21` | `dojo_2` · G2 · V1 · C2 · I1 · E2 | 06 · 07 · 03 | 07 · 03 · 06 (지금 03 · 01 · 01) |
| `day_24` | `fathers_sword_2` · C2 · V1 · O2 · E1 · I2 | 07 · 06 · 03 | 06 · 03 · 07 |
| `day_27` | `dojo_3` · O2 · E1 · I2 · G1 · C2 | 05 · 07 · 01 | 07 · 01 · 06 (지금 02 · 01 · 01) |
| `day_30` | `fathers_sword_3` · E2 · V2 · O1 · I1 · C1 | 01 · 07 · 06 | 07 · 06 · 02 |
| `day_32` | `dojo_4` · V2 · E2 · O1 · G1 · C1 · I1 | 03 · 06 · 07 | 06 · 07 · 02 |
| `day_37` | `sister_sword` · E2 · V2 · O1 · G2 · C1 | 01 · 07 · 06 | 07 · 06 · 02 |

- 머리와 첫 꼬리의 틀도 이웃하지 않는다(대련 · 팔 · 다리 · 첫 피 · 몸통 · 받아 주기 · 모자 · 무장 해제의 머리 다음이 각각 손 · 받아 주기 · 머리 · 받아 주기 · 팔 · 몸통 · 손 · 몸통). 머리 날의 날 · 머리 · 뺀 의뢰인은 076 그대로이고 `day_schedule.tres`는 0줄(같은 경로의 파일 내용만 바뀐다).
- 구현자가 표대로 넣다가 T406 · T409가 떨어지면 표를 고치지 말고 떨어진 줄을 보고한다(메인이 표를 고르고 보고서 3번에 적는다).

2092. **`THIN_FILTERED_DAYS`를 지우고 T409를 둔다**:
- `week2_frame_tests.gd`: 36~37줄의 주석과 상수, 1263~1264줄의 `thin_filtered` 갈래를 지워 ③이 모든 줄을 본다(빈 배열로 남기지 않는다 — 건너뛰는 틀이 남아 있으면 다음 연계 계획이 조용히 다시 쓴다. 되돌리기는 git 한 번).
- **T409**(`week2_frame_tests.gd`, "꼬리 판의 폭 — 되풀이 의뢰인 여섯 · 앞 셋의 얼굴 · 끝 단 · 머리 날 파일"):
  - ① `tail_1~7`(경로 `res://data/days/tail_%d.tres`)마다 의뢰 여섯, 의뢰인 여섯이 하나씩이고 의뢰인 집합이 일곱 모두 같다.
  - ② 표 `RECURRING_WIDE`(새 여섯 파일 이름)의 의뢰마다 꼬리 판 둘 이상에 선다(INFO로 판마다 몇 판에 서는지).
  - ③ 꼬리 판마다 앞 셋에 `opponent_01` · `02` · `03` 밖의 상대가 하나 이상(2027 — 같은 세 얼굴만이 되지 않게). INFO로 15~98일차 앞 셋의 상대별 수.
  - ④ 15~98일차의 날 파일에 선 되풀이 판(이야기가 아닌 의뢰)의 상대가 그날 끝 단이다(`_tier_of(opp, n) == _tier_of(opp, 999)` — 봇 판을 끝 단 하나로 재는 근거, 2007).
  - ⑤ 15~98일차에서 날 파일이 `tail_k`(k = (n − 15) mod 7 + 1)가 아닌 날마다, 목록 = 그날 머리(이야기의 의뢰)들 + `tail_k`의 목록에서 머리 의뢰인의 판을 뺀 것, 차례까지 같다(2001 · 2077).
  - ⑥ 15~98일차의 날 파일마다, 목록 그대로의 줄과 머리를 뺀 줄의 앞 셋에 져 주기(`ThrowUndetectedCondition`)가 없다(2091).
  - 어김 단언(사본 — 불러온 자원은 고치지 않는다): 꼬리 판 사본의 앞 셋을 01 · 01 · 02로 바꿈 → ③이 잡음, 머리 날 사본의 꼬리 둘의 차례를 바꿈 → ⑤가 잡음, 같은 의뢰인 둘 → ①이 잡음, 앞 셋에 `throw_bet`을 넣음 → ⑥이 잡음.
  - 검사 함수는 일정(`DaySchedule`)과 꼬리 판 목록을 인자로 받아 실제 · 사본을 같은 함수로 본다(T406 · T408의 꼴).

2093. **봇 판 — 단계 · 띠 · 사다리**(076 결정 2081의 꼴):
- 새 판은 모두 끝 단에서만 선다(T409 ④) — 단계는 끝 단 하나, `-Tier 6`(06 · 07 모두). 공통 인자 `-Opening 3 -Nine -Runs 60`, 의뢰 경로 `res://data/commissions/variants/<파일>.tres`.

| 단계 | 의뢰 | 더하는 인자(`-Tier 6` 뒤) | 띠 |
|---|---|---|---|
| `wideapron` | `draper_apron` | (없음 — 몸통, `dojo3`의 꼴) | (가) |
| `wideapronwrong` | `draper_apron` | `-Miss 0.1` | (나) |
| `widehead` | `bet_head` | `-Finisher head`(`dunhead`의 꼴) | (가) |
| `wideheadwrong` | `bet_head` | `-Finisher head -Miss 0.1` | (나) |
| `wideshove` | `dance_shove` | `-Counter arm -Finisher arm`(`father1`의 꼴) | (가) 100점 ≥ 48 |
| `wideshovewrong` | `dance_shove` | `-Counter arm -Finisher arm -Miss 0.1` | (나) |
| `widehat` | `sister_hat` | `-Finisher top`(`dojo4`의 꼴) | (가) |
| `widehatwrong` | `sister_hat` | `-Finisher top -Miss 0.1` | (나) |
| `widehold` | `milliner_hold` | `-Patient`(`father3`의 꼴) | (마) |
| `wideholdwrong` | `milliner_hold` | `-Patient -Miss 0.1` | (바) |
| `wideholdrash` | `milliner_hold` | (없음) | (사) — 수만(아래) |
| `widehand` | `usurer_hand` | `-Counter hand -Finisher top`(`washhand`의 꼴) | (가) |
| `widehandwrong` | `usurer_hand` | `-Counter hand -Finisher top -Miss 0.1` | (나) |
| `widehandnaive` | `usurer_hand` | `-Finisher top`(`washhandnaive`의 꼴) | 수만 |

- 띠는 2081 그대로: (가) 평균 30~80초 · 시간 초과 ≤ 6 · 100점 ≥ 54(팔 ≥ 48), (나) · (바) 시간 초과 ≤ 12 · 조건 종료 ≥ 30(밖이어도 고치지 않음 — 수를 판에), (마) 평균 40~80초 · 시간 초과 ≤ 6 · 100점 ≥ 48 · 채운 판 ≥ 54. (사) `wideholdrash`는 **수만** 적는다 — 076 V2에서 감점 45 → 55 한 걸음이 서두른 손의 100점(20)을 바꾸지 못했고(2081 실행 줄, BACKLOG 076-3), `milliner_hold`는 이미 55에서 시작한다.
- 사다리는 2081의 표 그대로(그 의뢰 `.tres`의 칸만, 걸린 줄마다 두 걸음까지 — 자세 7 · 3에서 시작. 받아 주기는 `blocks_needed` 8 · `early_touch_penalty` 55에서 시작). 걸음은 커밋 없이 밟고 C2 한 커밋.
- 견줌의 줄: 같은 상대 · 같은 단의 076 판(`dojo2` 06 다리 66.4초 · `father2` 07 첫 피 70.7초 · `father1` 02 팔 48.0초)을 보고서 V2 표에 나란히 적는다.
- **판 R5c의 답에 묶인 단계**: `widehat*` · `widehold*` · `widehand*`(06 베아트리체). 답이 "나 · 다 · 라"로 와 규칙 갈래가 06을 바꾸면 그 계획이 이 셋을 `dojo2*`와 함께 다시 재고, 076b의 사다리 걸음이 지나치면 되돌린다. 버릇이 바뀌면 06 판 셋의 사연 첫 문단 귀띔도 바뀐다(T349 ④).
- `verify.ps1`에 더하는 곳(076의 꼴, ASCII만): `-Stats` 단계 목록, `$scripts`, `$extra`(인자 표와 그 위의 설명 주석 한 줄 "Plan 076b decision 2093: …"), 머리 설명 한 줄, 줄 거름 — `wideapron*` · `widehead*` · `wideshove*` · `widehat*` · `widehand*`는 `stat|score|parts`, `widehold*`는 `stat|score|hold|parts`.

2094. **의뢰의 칸과 글**(**메인이 대신 고름** — 값 · 글은 임시):
- 칸(조건의 세부 칸은 본뜰 의뢰를 그대로, 부위만 바꿈. 자세는 076의 시작값 7 · 3. 평판은 그 의뢰인의 기존 되풀이 판의 꼴 — 비토리오만 맡음 −4 · 해냄 0, 나머지는 0 · +3 · −1, 모두 `win` 1. 흥정 별은 그 의뢰인의 기존 되풀이 판과 같다):

| 의뢰 | 조건(본뜰 의뢰) | 자세 | 모자 | 무대 | 그림 | 보수 · 팁 | 평판 맡음 · 해냄 · 못 해냄 · 승리 | 흥정 |
|---|---|---|---|---|---|---|---|---|
| `draper_apron` | 몸통 · 유효타만(`dojo_3` — 부위 2 · 스침 감점 0 · 유효타 감점 30) | 7 · 3 | 아니 | 광장 `piazza` | `emilio.png` | 35 · 15 | 0 · +3 · −1 · 1 | 3 |
| `bet_head` | 머리 · 유효타만(`dun_master` — 부위 0) | 7 · 3 | 아니 | 광장 | `gasparo.png` | 45 · 25 | 0 · +3 · −1 · 1 | 2 |
| `dance_shove` | 칼 든 팔 · 유효타만(`fathers_sword_1` — 부위 3) | 7 · 3 | 아니 | 안뜰 `court` | `orsola.png` | 35 · 20 | 0 · +3 · −1 · 1 | 3 |
| `sister_hat` | 모자 · 유효타만(`dojo_4` — 부위 1) | 7 · 3 | **씌움** | 뒷골목 `alley` | `ines.png` | 35 · 20 | 0 · +3 · −1 · 1 | 4 |
| `milliner_hold` | 받아 주기(`fathers_sword_3` — `blocks_needed` 8 · `early_touch_penalty` 55) | 7 · 3 | 아니 | 뒷골목 | `clara.png` | 40 · 20 | 0 · +3 · −1 · 1 | 4 |
| `usurer_hand` | 칼 든 손 · 유효타만(`dojo_3`의 칸, 부위 4) | 7 · 3 | 아니 | 안뜰 | `vittorio.png` | 50 · 20 | −4 · 0 · −1 · 1 | 5 |

  - 받아 주기의 두 글(`milliner_hold` — `fathers_sword_3`의 두 칸): 이르면 "아직이에요" · 다 차면 "이제 끝내 주세요".
  - 흥정의 대답 둘은 비운다(공통 문구 — 076과 같다).
  - 플래그 · 짝 0(되풀이 판).
- 글의 지킬 것(076 2082를 잇는다):
  - 사연 ≤ 280자 · 문단 둘(T117), 한마디 ≤ 56자. 아라비아 숫자 · 큰따옴표 · 화면의 말(고리 · 칸 · 게이지 · 줄 표지)을 쓰지 않는다.
  - **버릇의 귀띔은 첫 문단의 끝 문장**(T349 ④ — 06 "챙", 07 "붙"). 07의 판에 "크게 휘두"를 쓰지 않는다.
  - **되풀이 판이라 98일차까지 몇 번이고 다시 선다** — 글은 늘 있는 다툼("또", "장날마다")으로 쓰고, 한 번뿐인 사건 · 장 · 연계 · 1주차 이야기의 결과(맡았는지)에 기대지 않는다. 해냄 · 못 해냄 · 돌려보냄 한마디도 다음 번의 같은 판을 부정하지 않는다(사이가 끝났다 · 다시는 안 온다 같은 말 금지).
  - 조건 이름(대련 · 받아 주기 · 져 주기 · 첫 피)을 다른 조건의 판에 쓰지 않는다.
  - 말씨: 에밀리오 · 가스파로 · 비토리오 하오체, 오르솔라 · 이네스 · 클라라 "-요". 피를 보는 묘사 · 다른 작품의 인물 · 이름을 쓰지 않는다.
- 초안(구현자가 넣고 T117 · T349로 잰다. 넘치면 메인이 줄인다. 부분 · 못 해냄 한마디는 위 규칙으로 구현자가 쓰고 메인이 본다):

| 의뢰 | 사연(첫 문단 / 둘째 문단) | 해냄 | 돌려보냄 |
|---|---|---|---|
| `draper_apron` | 제빵사 굴리엘모가 또 밀가루 묻은 손으로 내 비단을 주물러 놓고 값은 못 내겠다 하오. 장날마다 이 꼴이오. 그 양반은 붙어 있으면 셋째에 밀치오. / 앞치마 아래 몸통에 한 줄이면 족하오. 내일도 빵은 구워야 하니 팔과 얼굴은 두시오. 다른 데를 베면 값을 깎겠소. | 앞치마가 갈라졌다 하오. 이제 손부터 씻고 들어오겠지. | 그렇소? 비단은 내가 지키리다. |
| `bet_head` | 광장 노름판에 새 판이 섰소. 제빵사 굴리엘모의 머리에 먼저 줄이 서느냐. 배당이 크니 나는 당신 쪽에 걸었소. 그 양반은 붙어 있으면 셋째에 밀치오. / 그 양반은 얼굴을 쉽게 내주지 않소. 크게 흔들린 뒤에야 머리가 열리니 서두르지 마시오. 다른 데를 먼저 베면 판이 무르게 되오. | 머리에 줄이 섰소! 배당이 두둑하오. 당신 몫이오. | 허, 큰 판을 놓치는군. 칼잡이가 여기뿐이겠소? |
| `dance_shove` | 제빵사 굴리엘모가 또 빵 수레를 끌고 제 연습 마당을 가로지르다 제자를 밀쳐 넘어뜨렸어요. 박자도 못 맞추는 것들이 길을 막는대요. 그 사람은 붙어 있으면 셋째에 밀쳐요. / 밀친 그 팔에 한 줄만 그어 주세요. 다른 데는 건드리지 마시고요. 군더더기 없이 끝내 주시면 덤을 얹을게요. | 팔을 감싸 쥐고 수레를 돌렸대요. 제자들이 손뼉을 쳤어요. | 그래요. 마당 문을 걸어 두는 수밖에요. |
| `sister_hat` | 오라버니가 모자 가게 베아트리체에게 또 외상을 졌어요. 값을 못 받으면 오라버니를 광장에서 망신 주겠대요. 그러면 오라버니는 또 결투장을 내겠지요. 그 여자는 소매를 두 번 스치면 챙 베기로 위를 두 번 베요. / 그 여자 모자만 떨어뜨려 주세요. 모자 가게 주인이 제 모자를 떨어뜨리면 망신은 그쪽 몫이니까요. 살갗에는 상처를 내지 마세요. | 모자가 진흙에 굴렀대요. 외상 얘기는 쏙 들어갔어요. | 알겠어요. 외상은 제가 어떻게든 갚아 볼게요. |
| `milliner_hold` | 건너편 모자 가게 베아트리체가 또 제 진열창 앞에서 결투장을 흔들어요. 손님들이 구경만 하고 모자는 안 사요. 그 여자는 소매를 두 번 스치면 챙 베기로 위를 두 번 베요. / 그 여자 칼을 다 받아 주고 나서 가볍게 끝내 주세요. 먼저 칼을 대면 제 가게가 시비를 건 꼴이 돼요. 그렇다고 지지는 마세요. | 그 여자가 지쳐서 돌아갔어요. 구경하던 손님이 모자를 샀고요. | 그래요. 오늘은 덧문을 내리고 기다릴게요. |
| `usurer_hand` | 모자 가게 베아트리체가 가게 세를 또 미루오. 갚을 날만 되면 칼부터 뽑으니 말이 안 통하오. 그 여자는 소매를 두 번 스치면 챙 베기로 위를 두 번 베오. / 칼 든 손등에 한 줄이면 되오. 얼굴은 두시오, 모자 가게는 얼굴 장사니. 손이 아물 동안은 칼 대신 장부를 펴겠지. | 손등을 싸매고 장부를 펴더군. 세는 다음 장날에 받겠소. | 내 돈이 싫다? 후회나 마시오. |

- 초안을 쓸 때 본 것: 여섯 모두 "또" · "장날마다"로 되풀이에 참이고, 해냄이 다음 번을 닫지 않는다(외상 · 세 · 비단 · 수레는 다시 생긴다). `bet_head` 둘째 문단은 머리 지키기(`docs/rules/duel.md` 54줄 — 무너졌을 때 · 큰 공격 뒤에만 닿음)를 규칙 낱말 없이 말한다. `sister_hat`은 `fathers_sword`의 "아버지 칼"을 말하지 않는다(연계의 결과와 엇갈리지 않게). `usurer_hand`의 "세"는 `dojo` 연계의 도장 마루와 다른 가게다.

2095. **골든 · UI · 걷기의 기대**(076 2083의 꼴):
- `OLD14` 42일 골든 셋: **SAME이어야 한다**(`OLD14`는 1~14일차 날 파일과 075b 시점 이야기의 사본이고 꼬리 판 · 머리 날 파일을 가리키지 않는다). DIFF면 멈추고 무엇이 샜는지 본다.
- 100일 골든 셋(`story_walk_100` · `tale_walk_100` · `tale_walk_100_nostory`)은 C1 뒤에 다시 쓴다. 처음 다른 날이 **15일차 이상**이어야 한다(1~14일차는 0줄). 보고서에 골든마다 처음 다른 날.
- 걷기(`-Mode base -Hands always,half,halfb,declinekey,fail,failhurt`, 실제 일정): 되풀이 판이 바뀌어 맡는 판의 평판이 조금 달라질 수 있다. 기준 — 늘 해냄 · 늘 거절 손의 `band` · `bandend` OK, 늘 해냄 `walkvia` 모두 `gates`, `walkchain`은 076 그대로(① 15 → 32 · ② 17 → 37 — 연계 판의 날 · 머리는 0줄). 장 첫날 다섯 · 엔딩이 076과 다르면 날과 까닭(어느 날 어떤 판을 맡아 평판이 얼마 달라졌나)을 보고서에 — 띠 안이면 고치지 않는다(늘 해냄은 문의 `min_day`가 막아 076보다 이를 수 없다). `walkratio,15-34` · `walkgap` · 반반 손의 `walkvia` · `walkshort`는 **수만** 적는다(되풀이 판은 손으로 짠 판의 수를 바꾸지 않는다 — 다르면 까닭을 적는다. 076c의 완료 확인이 쓴다).
- UI 147: 실제 의뢰 나무를 읽는 연습 화면 장(076에서 DIFF가 난 다섯 — `select` · `select-story` · `select-spare` · `select-bastiano` · `select-posture`)만 DIFF를 받아들인다(**메인 결정 (가)** — 새 의뢰가 목록에 들었으니 보여야 할 변화). 판정은 새 `sonnet` 하위 에이전트가 V0과 같은 장을 두 장씩 견줘 "바뀐 것이 의뢰 목록 · 쪽 수 · 고른 카드뿐인가"의 판정 줄만 돌려준다(메인은 장을 Read하지 않는다). 카운터 장의 DIFF는 BACKLOG 076-4(의뢰인이 제자리에 서기 전에 찍힘)부터 본다 — 대사 · 판이 같으면 데이터 탓이 아니다. 그 밖의 DIFF면 멈춘다.

2096. **커밋 차례**(076 2084의 꼴): 작업 0 → C1 데이터 · 테스트 · 봇 단계 등록 · 100일 골든 → V2 봇 판(커밋 없음) → C2 사다리(필요할 때만, 한 커밋) → C3 문서. 코드 · 데이터 · 테스트를 고친 커밋마다 tests 조각 넷을 전경으로(2061).

## 작업 목록

구현은 Sonnet 구현자(worktree — 메인이 정함, 076은 `C:\godot\bravi-076`)가 하고, Godot를 돌리는 확인은 모두 verifier(Haiku)의 V 단계다. **메인 · 구현자는 테스트 · Godot를 직접 돌리지 않는다**(구현자는 고친 파일과 diff 요약만 돌려준다).

- **차례**: V 단계마다 메인이 먼저 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi\tests\wait_turn.ps1 -Name story-076b -MaxWaitSec 0`을 백그라운드로 걸어 "TURN" 알림을 받고, 같은 이름을 verifier에게 넘긴다(verifier는 한 번만 부르고 기다리지 않는다). 끝나면(실패해도) `-Release`. 폴링 · `sleep` 금지.
- **tests는 조각 넷을 전경으로**(메모리 2GB 안팎 — 결정 2061, 조각 목록은 `docs/reports/075b-long-schedule.md` 2번): `tests/run_tests.ps1 -Only`, PowerShell timeout 600000, 둘째부터 `-SkipImport` — `run_tests.gd`의 `TEST_FILES` 차례로 ① `project_tests`~`manuscript_tests` ② `counter_art_tests`~`feint_tests` ③ `sixth_opponent_tests`~`closing_tests` ④ `tale_tests`~`chain_tests`. 조각마다 PASS 수와 초를 적는다. 백그라운드 verify가 메모리 부족으로 꺼지면 그 단계를 전경 · 한 단계씩 다시 돌고 실패로 세지 않는다.
- verifier의 출력은 UTF-8 파일(`%TEMP%\bravi-076b\`)로 받고 판정 줄만 돌려받는다. 봇 판 단계는 한 번에 하나(timeout 600000).
- 구현자에게: 불러온 자원은 고치지 않는다(사본), 새 이름을 Grep해 겹치지 않게, `.tres`의 `load_steps`와 ext_resource id를 맞춘다, **편집은 파일 하나 · 표 한 줄씩 작게**(큰 편집 중 끊긴 적이 있다), 위험 W1의 떨어짐은 고치지 말고 보고(메인이 고른다), 기존 `walk` · `digest` 줄의 칸 0 변경.

### 작업 0 — 바탕(메인)
- `git status`가 깨끗하고 HEAD가 `757acee`(076 C4) 또는 그 뒤, R05c가 나무에 들었는지(`git merge-base --is-ancestor 572cee5 HEAD`), `data/opponents`의 마지막 커밋(V2가 어느 버릇 값으로 재는지 보고서에 — 076은 `041e939`).
- 두 나무(`C:\godot\bravi` · `C:\godot\bravi-r02b`)에서 결정 2087~2099 · `T409` · 새 이름(2088의 파일 여섯 · `wide` 단계 이름 · `RECURRING_WIDE`)이 0인지, `tests/`의 `load_tree(`가 2090의 명단 셋 밖에 정확한 명단 · 수를 박지 않았는지 Grep.
- 아래 "규칙 갈래에 알릴 파일"을 HANDOFF의 알림 줄로 커밋.
- **V0**(verifier): `tests/verify.ps1 -Only ui -Shots <S0>` → UI 147장(바탕), `tests/run_story_walk.ps1 -Mode base -Hands always,half,halfb,declinekey,fail,failhurt` → 바탕 줄(`band` · `bandend` · `walkvia` · `walkchain` · `walkratio` · `walkgap`)을 파일로.

### C1 — 되풀이 판 여섯 · 꼬리 판 · 테스트 · 봇 단계 · 100일 골든

구현자는 두 걸음으로 나눈다 — **C1a**(아래 표의 ①~⑤, 꼬리 판 · 날 파일 0줄) → 메인이 diff를 보고 → **C1b**(새 구현자에게 경로 · 계획 버전 · C1a의 diff 요약을 넘김, ⑥~⑪). V1은 C1b 뒤에 한 번.

| # | 파일 | 할 일 | 확인 |
|---|---|---|---|
| ① | `data/commissions/variants/draper_apron.tres` 등 여섯 | 2094의 칸 · 글(파일 하나씩) | T117 · T349 · T198 · T404 |
| ② | `tests/counter_art_tests.gd` · `tests/stage_tests.gd` | `PORTRAITS` · `ASSIGNED`에 여섯 줄 | 그 테스트 |
| ③ | `tests/sixth_opponent_tests.gd` · `tests/seventh_opponent_tests.gd` · `tests/second_opponent_tests.gd` | 2090의 명단 · 갈래(오류 문구의 기대도) | 그 테스트 |
| ④ | `tests/story_tables.gd` | `CROSSOVER` 새 줄 둘 · 고친 줄 둘(2089) | T238 |
| ⑤ | `tests/verify.ps1` | 2093의 단계 열넷(다섯 곳) | V2가 뜸 |
| ⑥ | `data/days/tail_1.tres`~`tail_7.tres` | 2091 표의 목록(ext_resource만 바꿈, `base_guests 5` 그대로) | T406 · T409 |
| ⑦ | `data/days/day_15` · `17` · `21` · `24` · `27` · `30` · `32` · `37.tres` | 2091 머리 날 표의 목록(머리 첫째 그대로) | T406 · T408 · T409 ⑤ |
| ⑧ | `tests/week2_frame_tests.gd` | `THIN_FILTERED_DAYS`와 그 갈래 지움(2092), **T409**(목록 등록 · 함수 · 어김 단언) | T406 · T409 |
| ⑨ | `tests/day_smoke.gd` | 긴 일정 다리(30 · 60 · 98)가 줄의 차례 · 손님 수에 기대면 새 값으로(30일차는 076대로 `fathers_sword_3`이 줄에 있는지만) — 구현자가 Grep으로 보고 바꿀 것이 없으면 0줄 | V1 ⑥ |
| ⑩ | `tests/golden/story_walk_100.txt` · `tale_walk_100.txt` · `tale_walk_100_nostory.txt` | V1 ④가 쓴다 | V1 ⑤ |
| ⑪ | (보고) | 구현자가 `load(Session.SCHEDULE_PATH)`를 Grep해 15일차 넘게 실제 일정을 걷는 테스트(075c W1 목록 — `hold_tests` · `week_tests` · `pair_tests` · `injury_tests` · `tale_tests` · `tenth_opponent_tests`)가 꼬리 판의 차례 · 되풀이 의뢰 이름에 기대는 줄을 적어 돌려준다(고치지 않음) | W1 |

- **V1**(verifier, 차례 `story-076b`):
  ① tests 조각 넷 → **309** ALL PASS, 조각마다 수와 초. T409 INFO 줄(판마다 선 꼬리 판 수 · 앞 셋의 상대별 수), T238 "까닭 표 10줄", T404 "둘인 열쇠 2 (짝 표 2줄)", T408 OK를 옮긴다.
  ② `tests/verify.ps1 -Only storygold` → `OLD14` 42일 SAME, 그리고 `tests/run_story_walk.ps1 -Mode base -Old14 -Days 42 -NoStory -Hands calm,hurt,decline` → nostory SAME.
  ③ `tests/run_story_walk.ps1 -Mode base -Hands always,half,halfb,declinekey,fail,failhurt` → `band` · `bandend` · `walkvia` · `walkchain` · `walkknot` · `walkratio` · `walkgap` 줄을 V0과 나란히(2095의 기준).
  ④ V1a — 100일 골든 쓰기(075c V2 ④의 세 명령: `-Mode base -WriteGolden` · `-Mode base -NoStory -WriteGolden` · `-Mode base -Hands always -WriteGolden`) → `RESULT: OK` 셋. 쓰기 전 파일과 견줘 골든마다 처음 다른 날.
  ⑤ `tests/verify.ps1 -Only storygold100` → SAME.
  ⑥ `tests/verify.ps1 -Only smoke` → OK(이야기 다리 다섯 · 긴 일정 다리 30 · 60 · 98).
  ⑦ `tools/play-story-ch1.ps1 -Chapter N -NoPlay`(N = 1~5, `-Chapter 5 -Retry -NoPlay` · `-Chapter 4 -Base -NoPlay`) → `RESULT: OK (written, not started)` 일곱.
  ⑧ `tests/verify.ps1 -Only ui -Shots <S1>` → 147, S0과 기계로 견줌 → 2095의 판정.
  ⑨ `git status --porcelain -- tests/golden` → 100일 셋만.
- 커밋 C1.

### V2 — 봇 판(커밋 없음)
- 한 번에 하나: `tests/verify.ps1 -Stats -Only <단계>`, 2093 표의 차례(`wideapron` … `widehandnaive`). 단계마다 `stat,` · `score,` · `parts,` · `hold,` 줄을 옮긴다.
- 메인이 2093의 띠로 읽고 보고서의 V2 표에 "단계 · 단 · 수 · 띠 판정 · 견줌의 076 판"을 적는다.

### C2 — 사다리(밖일 때만)
| 파일 | 할 일 | 확인 |
|---|---|---|
| `data/commissions/variants/<그 의뢰>.tres` | 2081 사다리 한 걸음(칸 하나) | V2′ |

- **V2′**: 그 의뢰의 띠 단계를 다시(한 번에 하나). 걸음은 커밋 없이(두 걸음까지).
- **V2″**(C2가 있었을 때만, 커밋 전): tests 조각 넷 → 309, `storygold` · `storygold100` SAME(의뢰 칸은 걷기에 닿지 않는다 — 075c V4), UI는 바뀐 의뢰가 연습 카드의 자세 칸에 보이는 장만 달라도 된다(장 이름을 적는다).
- 커밋 C2(한 번).

### C3 — 문서(메인)
- `docs/DECISIONS.md`: "계획 076b" 절 — 2087~2096 한 줄씩 + 실행 줄(V2 표의 요약 · 사다리 걸음 · 골든의 첫 다른 날 · 장 첫날의 변화(있으면) · tests 수와 초).
- `docs/rules/day-and-reputation.md` 16줄: "꼬리 판 일곱(… 되풀이 의뢰 여섯을 한 번씩 …)" → "되풀이 의뢰인 여섯이 한 번씩(의뢰는 열둘 — 1주차의 여섯과 베아트리체 · 굴리엘모를 상대로 한 여섯, 076b), 앞 셋에 져 주기 없음".
- `docs/rules/commissions.md`: 되풀이 의뢰의 목록 · 자세 칸 목록에 새 여섯의 값(사다리 뒤). 연계 절의 "머리 날 파일 = 머리 + 그날 꼬리 − 그 의뢰인의 되풀이 판"은 그대로.
- `docs/plans/074-story-expansion-roadmap.md`: 076b 줄 끝에 "끝", 2009 까닭 표에 "베아트리체 · 굴리엘모(상대) — 동네의 칼, 076b 2089" 한 줄, 2012 절에 "새 상대의 되풀이 판을 넣으면 그 상대가 선 장 · 연계 이야기마다 `CROSSOVER` 줄(T238 — 2089)" 한 줄, 2051을 가리키는 줄이 있으면 "076b가 섞음".
- `docs/BACKLOG.md`: 076-2를 닫음(닫힌 꼴은 그 파일의 관례대로), V2에서 밖으로 남은 수(있으면).
- `docs/HANDOFF_BOARDS.md`: R5c-4 줄 아래 "076b 뒤" 덧줄(`widehat*` · `widehold*` · `widehand*`가 06 값에 묶임 — 2093), 076c 손맛 판의 볼 거리 한 줄(늦은 날 되풀이에 베아트리체 · 굴리엘모가 섬 — 같은 세 얼굴이 거슬리는가의 물음에 이 판이 답한다), 사다리 밖 수(있으면).
- `docs/reports/076b-recurring-breadth.md`(10장 형식): 완료 기준의 줄, V2 표, 골든의 첫 다른 날, 걷기의 수, T409 INFO, UI DIFF 장과 판정 줄, 아래 알림.
- `docs/PROGRESS.md` 끝 · `CLAUDE.md` 9장 진행 줄("076b 끝, 다음은 076c") · `docs/HANDOFF.md`(다음은 076c — 같은 번호의 덧계획이라 이어 가되 컨텍스트가 200k 이상이면 이 커밋 자리에서 끊는다).
- 커밋 C3.

## 완료 기준

1. `THIN_FILTERED_DAYS`(상수와 그 갈래)가 `week2_frame_tests.gd`에 없고 T406 OK — 21 · 27일차의 머리가 걸러진 줄에서도 ③(앞 셋에 같은 상대 없음)이 선다. BACKLOG 076-2가 닫혔다.
2. T409 OK — 꼬리 판 일곱이 의뢰인 여섯을 하나씩, 새 판 여섯이 각각 꼬리 판 둘 이상(표대로면 셋), 꼬리 판마다 앞 셋에 01 · 02 · 03 밖의 얼굴, 15일차부터 되풀이 판은 끝 단, 머리 날 파일 여덟 = 머리 + 그날 꼬리 − 머리 의뢰인, 앞 셋에 져 주기 없음. 어김 단언 넷이 잡는다.
3. T238 OK(까닭 표 10줄), T404 OK(둘인 열쇠 2 = 짝 표 2), T198 OK, T117 · T349 OK, 명단 테스트 셋 · `PORTRAITS` · `ASSIGNED` OK, T408 OK(연계 판의 날 · 머리 그대로).
4. V2: 2093의 띠가 있는 단계가 띠 안, 또는 사다리 두 걸음 뒤의 수가 판에 있다. `wrong` · `wideholdrash` · `widehandnaive`는 수만 적혀 있다.
5. tests **309** ALL PASS(C1 뒤, C2가 있으면 그 뒤에도 — 조각 넷 합의 초를 적는다, 075b 283초의 1.5배 안), 스모크 OK, 저장 도구 일곱 OK, `OLD14` 42일 골든 셋 SAME, 100일 골든 셋을 새로 쓰고 SAME(처음 다른 날 ≥ 15), 걷기에서 늘 해냄 · 늘 거절 `band` · `bandend` OK · 늘 해냄 `walkvia` 모두 `gates` · `walkchain` 076 그대로, UI 147 — DIFF는 연습 화면 장(과 BACKLOG 076-4의 카운터 장) 안뿐이고 바뀐 것이 의뢰 목록 · 카드뿐.

## 위험

- **W1 실제 일정을 15일차 넘게 걷는 테스트의 떨어짐**: 꼬리 판의 차례 · 의뢰가 바뀌었다. C1 ⑪의 목록과 V1 ①에서 드러난다. 옛 14일의 뜻이면 `OLD14`로, 장 없는 사본의 뜻이면 `Walk._plain_schedule`로, 실제 줄이 뜻이면 새 줄로 — 메인이 고르고 보고서 3번에 적는다(단언을 지우지 않는다). `load_tree`로 의뢰 나무 전체를 도는 테스트도 같은 갈래(명단은 `load_tree` 차례로).
- **W2 평판 흐름이 바뀌어 장 첫날이 밀린다**: 앞 셋의 되풀이 판이 바뀌면 걷기 손이 맡는 판의 평판이 달라진다(져 주기 −6을 앞 셋 밖에 둔 까닭 — 2091). 늘 해냄은 `min_day`에 막혀 이를 수 없고, 늦어지면 V1 ③에서 보인다. `band` · `bandend`가 띠 밖이면 멈추고 메인이 꼬리 판의 앞 셋(어느 판이 평판을 깎았나)을 고른다 — 문 칸은 이 계획이 고치지 않는다.
- **W3 판 R5c의 답이 V2 도중에 온다**: 규칙 갈래가 06을 고쳐 공용에 넣었으면 `widehat*` · `widehold*` · `widehand*`를 그 위에서 다시 재고, 사연의 귀띔 문장이 새 버릇과 맞는지 본다(T349 ④).
- **W4 연습 화면의 목록**: 새 의뢰 여섯이 `variants/` 이름순으로 끼어 연습 화면의 쪽 수 · 고른 카드가 바뀐다(2095 — 받아들이는 DIFF). 의뢰 수를 박은 단언은 없다(076 근거 — `practice_screen_tests.gd`).
- **W5 메모리**: 백그라운드 verify가 중단되면 전경 · 한 단계씩(2061). 중단된 단계는 실패로 세지 않고 다시 돈다.

## 규칙 갈래에 알릴 파일(작업 0 — HANDOFF의 알림 줄로)

- `data/days/tail_1~7.tres`(목록 · 차례 — 져 주기 `throw_match` · `throw_bet`는 꼬리 판마다 그대로 하나씩이고 앞 셋 밖, R06이 져 주기 의뢰를 고칠 때 날 목록은 건드리지 않아도 된다) · `data/days/day_15~37`의 머리 날 파일 여덟.
- `data/commissions/variants/`의 새 의뢰 여섯 — 셋(`sister_hat` · `milliner_hold` · `usurer_hand`)이 06 베아트리체를 상대로 한다. **판 R5c의 답으로 06이 바뀌면 그 계획이 `widehat*` · `widehold*` · `widehand*`를 다시 재고 귀띔 문장을 본다**(`dojo2*`와 함께). `load_tree`를 쓰는 R 쪽 테스트(T349 ④의 귀띔 낱말 등)에 새 의뢰 여섯이 든다.
- `tests/verify.ps1`(새 단계 열넷), `tests/week2_frame_tests.gd`(T406의 갈래 지움 · T409), `tests/story_tables.gd`(`CROSSOVER`), `tests/counter_art_tests.gd` · `tests/stage_tests.gd`(표 줄), `tests/second` · `sixth` · `seventh_opponent_tests.gd`(명단 — `sixth`는 R05c가 06을 고칠 때 함께 건드릴 수 있다. 겹치면 076b의 명단 줄을 살려 합친다).
- **상대 파일(`data/opponents/`)은 076b가 건드리지 않는다.** 076b의 새 의뢰에 져 주기 · 무장 해제는 없다.

## 알림(막지 않음 — 보고서 4번에)

- 메인이 대신 고른 것: 2087(폭), 2088(상대를 06 · 07로 — 장의 열쇠 상대 · 멧돼지를 버림, 조건 여섯), 2089(까닭 표 넷 — 06 · 07이 되풀이 상대가 됨), 2090(`variants/`), 2091(꼬리 판 일곱의 차례 · 져 주기는 앞 셋 밖), 2092(`THIN_FILTERED_DAYS`를 빈 채로 두지 않고 지움), 2093(띠 · 사다리), 2094(칸 · 글), 2095 (가)(연습 화면 장의 DIFF).
- 076b 뒤 실제 게임: 15일차부터 날마다 앞 셋에 베아트리체나 굴리엘모가 서고, 바르톨로는 목록 여섯 가운데 넷에서 하나~셋(평균 둘 남짓)으로 준다. 첫 창(15~34)의 손으로 짠 판 비율은 076과 같다(되풀이 판만 바뀜 — 076c가 채운다).
- 앞으로 06 · 07을 상대로 쓰는 장 · 연계 · 한 번뿐인 판은 `CROSSOVER` 줄이 필요하다(2089). 076c의 한 번뿐인 판을 고를 때 이 줄을 본다.

## 사용자에게 물을 것

- **없다.** 단계 넘김 · 묶음 범위는 그대로(로드맵 074 안, 076b 줄 그대로). 2088의 상대 고르기(장의 곁 상대 06 · 07을 되풀이 얼굴로 씀)는 위임대로 메인이 고른다 — 사용자가 076c 끝 손맛 판에서 "같은 얼굴이 거슬리는가"를 볼 때 함께 뒤집을 수 있다(되돌리기: 의뢰 파일 여섯 · 꼬리 판 · 표 넷). 판 R5c는 여전히 사용자 몫이고 076b를 막지 않는다.
