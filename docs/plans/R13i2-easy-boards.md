# 계획 R13i2 — 새 판 둘: 쉬운 무장 해제 · 쉬운 관중 앞에서

- 계획 번호: R13i2 (R13i의 덧계획 — 같은 번호 R13이라 `/clear` 자리 아님)
- 버전: v3 (2026-12-23) — 검토 1회차(design REVISE D1 · D2, tech REVISE T1) 대응. D1: `straw_credit` 사연 둘째 문단에 헛손질 경고 한 문장(D2 사연 초안 · T572 줄), 베아트리체의 첫선이 5 → 3일차(D1 끝 줄 · "바뀌는 두 날" · W3 · R13m 줄). D2: 확인 ②에 견줄 걸음 둘(`r13gfair` · `r09idojoall`)과 기대(100점 수 ≥ · 평균 초 ≤), 봇 걸음 표 · W1 ④ · 문서 절. T1: 작업 6 ⑧ (가) T136 ⑥ · (나) T78, "걸리는 시험" 표에 두 줄, 확인 ①의 "어긋나면" 칸. 비차단 셋은 "검토 대응" 절.
- 검토 2회차(v3): design APPROVE · tech APPROVE — design 비차단 권고 하나(판 R18 물음 한 줄)를 메인이 W3에 적음. 검토 끝(2회).
- v2 (2026-12-23) — 사용자 답 "사용자 결정 필요" ① = 나(새 의뢰인 둘 + 새 그림): 의뢰인을 새 사람 둘(밀짚 장수 젬마 · 거리 악사 풀비오)로, 판 파일 이름을 `straw_credit` · `busker_song`으로, 그림은 덧계획 R13i2b로(이 계획은 `NO_PORTRAIT`). ② ③은 메인이 닫음(이미 적힌 지시와 같음 — "사용자 결정 필요" 절). 결정 D7(5495) 더함.
- v1 (2026-12-23) — 첫 판(의뢰인 체칠리아 · 레안드로, 판 `hive_wax` · `noble_crowd`)
- 개발 단계: 6단계 끝 뒤 규칙 갈래 · 퀘스트 다양화 — 여섯째 묶음(로드맵 `docs/plans/R13-commission-play-roadmap.md`)
- 작업 나무: `C:\godot\bravi-r02b`, 가지 `R13i2-easy-boards`(바탕 `41972f30` = R13i 끝)
- 검토: 둘 다(조건 값 · 일정 · 사연이 걸림)

## 근거

- 로드맵 E10(295~301행): 무장 해제 · 관중 앞에서의 쉬운 꼴 — 무장 해제 수 2 · 쉬운 상대, 관중 앞에서 박수 둘 · 그 판만의 재주 하나(R09i 위주 규칙은 박수 셋 기준 — 둘에 맞는지 본다), 연계 판을 당기지 않는다. 9절: 새 판의 의뢰인은 그림 있는 사람(새 그림 0) — **사용자 답(2026-12-23, ① 나)이 이 줄을 덮는다**: 새 사람 둘 + 새 그림(D7).
- 새 의뢰인의 앞 예: 콘텐츠 계획이 새 의뢰인을 그림 없이 세우고(`NO_PORTRAIT`) 바로 뒤 덧계획이 그림을 넣었다 — 087 → 087b(`docs/plans/087b-relic-physician-portraits.md` — 사람마다 1장 · 다시 그리기 몫 2, 스케치 판 S0 → 생성 → 굳은 확인 · 눈 확인, 검토 tech), 085 → 085b, 083 → 083b. 스토리 나무도 같은 꼴(`counter_art_tests.gd` `NO_PORTRAIT` 위 주석 "106이 … 더함(106b가 그림을 그리면 PORTRAITS로)").
- `tests/character_tests.gd` 16~24행: 갈래 `guest`의 문턱은 판 1(지금 0명), `MIN_GAMES 3`(2169)은 INFO T424 줄만(`STRICT false`). `tests/client_line_tests.gd` 50 · 51행: 정산 줄 ≤ 56자 · 흥정 줄 ≤ 44자. `tests/door_preview_tests.gd` 22~26행 `FORBIDDEN`(낌새). `tests/habit_tests.gd` 595행 `HINT_WORDS` 06 = "챙"(T572가 첫 문단에서 "챙"이 든 문장을 빼고 낱말을 찾는다 — `story_words_tests.gd` 214~224).
- R13i 계획 W6(318행) · 384행 · BACKLOG R13i-2(1147): 2~4일차 앞 셋에 `throw_bet`이 사흘 내리 — 3일차의 `tb`를 새 쉬운 무장 해제로(못 하면 까닭). 관중 앞에서는 `mh` 칸 하나(9 또는 12일차). `info_disarm` · `info_flourish`를 실패로. R13i 보고서 104행 같은 말.
- R13i D5(85~102행)의 까는 규칙 — 1b 끼우기(`_place`는 둘째를 차지하고 밀린 판을 넷째로), 2 앞 셋(평범 하나까지 · 브루노 둘 없음 · 같은 본 조건 둘 없음 · door의 넷째 칸), 2b 같은 틀 이웃(8일차부터), 3 같은 의뢰인 한 목록에 하나. **목록의 참값은 손셈이 아니라 시험과 걷기의 문이다**(R13i v3).
- BACKLOG R13b-1(1110): 굴리엘모 "버릇을 부르지 마라" 판의 자리(R13i2 / R12c). R13i-1(1146): 한 판 30일에 둘까지는 새 판마다 `MIX_PINS`를 조인다.
- 읽은 코드 · 데이터(2026-12-23, `41972f30`):
  - `tests/story_walk.gd` 1259~1372 `relay_lines` — `info_disarm` · `info_flourish`는 `(12일차까지 날 수, 창의 날 수)`를 INFO로만 낸다(1369 · 1370행), 바닥은 `RELAY_FLOORS`(1264행 — throw 2 · hold 2 · spar 2 · pair 1).
  - `tests/flourish_tests.gd` T551 `_check_recipe`(669~719): ② `common <= 1 and own >= 2`(재주마다의 상한을 더함 — **상한 둘인 그 판 재주 하나면 own 2로 지난다**) · ④ 둘째 문단에 "구경" · "박수" · "박수를 <COUNT_WORDS[claps]>" · 재주 말 · 상한 2 이상이면 그 수의 말 · 없는 머리 · 런지의 말 금지 · 숫자 금지. ⑤(740~758) 표 `R09I_RECIPES`의 판마다 `claps_needed == 3 · per_kind 1 · short_penalty 25`를 단언하고, recipe가 찬 판의 수가 표의 줄 수와 같아야 한다 — **박수 둘인 새 판은 표에 줄을 더해야 하고 그 줄에서 ⑤의 기본값 단언이 걸린다**(BACKLOG R13i-2의 물음의 답).
  - `tests/chain_tests.gd` T404(592~627) · `_combo_key`(455~476): 열쇠 = 본 조건 스크립트(부위) + 덧조건 + 상대. 둘인 열쇠는 `tests/story_tables.gd` `PAIRED`(54~60)에 줄이 있어야 한다. 무장 해제 × 01은 `ines_fair` · `sister_sword`로 둘(5457), 관중 앞에서 × 06은 `dojo_2` 하나, 무장 해제 × 05는 `silvio_scale` 하나, × 08은 `lace_4` 하나, × 06은 0.
  - `tests/chapter_tests.gd` T262 ⑧(1341~1349): 날 목록의 판은 무장 해제를 걸 수 없다 — `ines_fair`(R13g 5402)만 예외.
  - `tests/disarm_tests.gd` T337 ③(444~463: 모든 무장 해제 판 — 모자 없음 · 손 칸 · 1단에 기회인 받아넘김) · T530 `T530_FILES`(978행 — 무장 해제 판의 파일 집합, 값 10 · 25 · 0).
  - `tests/counter_art_tests.gd` T77(139~) `PORTRAITS`(9~47) · `NO_PORTRAIT`(49 — 빔) · T167(220~): 이름 하나에 그림 하나 · 그림 하나에 이름 하나(그림 없는 판은 ①의 역방향에서 빠짐). `tests/stage6_tests.gd` T198 ⑨(350~): 그림 없는 판은 `NO_PORTRAIT`에 있어야 빠짐이 아니다. `tests/modifier_tests.gd` T510(283~): `data/trials/`의 시험 의뢰만 본다(같은 이름의 진짜 의뢰 · 같은 그림) — 이 계획은 시험 의뢰를 더하지 않아 걸리지 않는다.
  - `tests/story_tables.gd` `CHARACTERS`(63~71): 의뢰인 이름의 끝 낱말이 표에 있어야 한다(T422). 새 사람이면 표 · 갈래 · 인물 노트(T423 — 칸 일곱 · S0~S4)가 함께 선다.
  - 상대의 단(`OpponentData.tier_for_day` — `from_day` ≤ 날인 단의 수): 베아트리체(06) 단 문턱 7 · 9 · 11 · 13 · 15 — **3일차 1단 · 9일차 3단 · 12일차 4단**. 04 · 05 · 06 · 07 · 08은 3일차에 모두 1단.
  - 데이터: `data/days/day_03.tres` 17행 `close_baker fbu tm fc fc2 fb fb2 tb lo`, `day_09.tres` 19행 `proxy_challenge tp tpp ms mh fbu tb fb fb2 lo ps`, `day_12.tres` 15행 `boar_drive dance_beat mh fb fb2 ps fbu`. `close_baker`의 의뢰인은 굴리엘모(07), `fbu`는 비토리오 × 로렌초(03). `ines_fair`(01 × 무장 해제 2 — 값의 본), `chains/dojo_2`(오르솔라 × 베아트리체, recipe `feint · habit · head`, 자세 7 · 3 — 꼴의 본).

## 목표와 범위

이 계획이 끝나면 확인할 결과:

1. **3일차**: `throw_bet` 자리에 새 판 `variants/straw_credit`(밀짚 장수 젬마 × 베아트리체, 무장 해제 2)가 서고, 늘 해내는 손(always)의 앞 셋이 `close_baker · first_blood_usurer · straw_credit`가 된다 — 1~4일차 나흘 내리 01 상대 져 주기가 끝난다(W6).
2. **9일차**: `milliner_hold` 자리에 새 판 `variants/busker_song`(거리 악사 풀비오 × 베아트리체, 관중 앞에서 — 박수 둘 · 그 판 재주 "헛손질 뒤 받아넘김" 하나에 상한 둘)가 서고, always 앞 셋이 `proxy_challenge · master_sweep · busker_song`이 된다. `milliner_hold`는 30일 창에 일곱 번 → 여섯 번.
3. 걷기의 문: `floor12_disarm` · `floor12_flourish`(12일차까지 그 종류가 앞 셋에 선 날 ≥ 1)가 1-30 창에서 실패 줄이 된다(always · door 둘 다 OK). 31일 뒤 창은 INFO 그대로.
4. 두 판 다: 새 의뢰인(젬마 · 풀비오 — 이름 표 · 갈래 `guest` · 인물 노트 한 칸씩, 그림은 R13i2b까지 없음 = `NO_PORTRAIT`에 적혀 카운터에 색 도형, D7) · 사연 280자 · 두 문단 · 문단 110자(T117 · T601) · 사연만으로 조건(T572) · 첫 문단에 베아트리체의 버릇 귀띔 · 낌새 한 줄(T621) · 대본 채점 줄 둘씩(T490) · 인물 노트의 "나오는 판"(T423 · T425) · 봇(아는 손 100점 ≥ 30/60 · 평균 30~150초) · **쉬움의 견줌**(v3 — 같은 check에서 `straw_credit` 대 `ines_fair`(`r13gfair`) · `busker_song` 대 `dojo_2`(`r09idojoall`) — 새 판의 100점 수 ≥ · 평균 초 ≤, 확인 ②).
5. 바꾼 두 날이 D5 2(같은 본 조건 둘 없음 · 브루노 둘 없음 · door의 넷째 칸) · 2b · 3과 바닥 길 넷(T627)을 지킨다 — 실측(걷기 `walkrelay` · `walkday3d` · T627 INFO 줄)으로 닫는다.

범위 밖: 새 판정 · 새 조건 타입 · 코드(`scripts/`) 0줄. 새 의뢰인의 그림 · 생성 · `assets/` · MANIFEST 0줄(R13i2b — "R13i2b에 넘기는 것" 절). 다른 날의 목록(1 · 2 · 4~8 · 10~30일차)과 31일 뒤 자리 0줄. 굴리엘모의 "버릇을 부르지 마라" 판(D6 — R12c로). 편 고르기(R13j). 가산 · 첫 닿음(R13k).

## 설계 결정

### D1 — 상대 · 의뢰인 · 날 자리 (5489, 위임된 고름)

| 판 | 의뢰인(그림) | 상대 · 그날 단 | 날 · 자리 | 무대 |
|---|---|---|---|---|
| `variants/straw_credit` 무장 해제 | 밀짚 장수 젬마(새 — 그림은 R13i2b, 그때까지 `NO_PORTRAIT`) | 베아트리체(06) · 1단 | 3일차 `tb` 칸(목록 여덟째, 0부터 7) | `alley` |
| `variants/busker_song` 관중 앞에서 | 거리 악사 풀비오(새 — 같음) | 베아트리체(06) · 3단 | 9일차 `mh` 칸(목록 다섯째, 0부터 4) | `piazza` |

- **상대가 둘 다 베아트리체인 까닭**:
  - 3일차 무장 해제: 01은 T404가 막고(무장 해제 × 01 둘 — 5457), 02는 그날 `close_baker`의 상대라 "앞 셋에 브루노 둘"(D5 2), 03은 `fbu`의 상대(하루 셋에 같은 얼굴 둘), 07 굴리엘모는 그날 `close_baker`의 의뢰인. 남는 04 · 05 · 06 · 08 가운데 무장 해제가 쉬운 칼은 **베기**다(받아넘긴 베기는 칼이 크게 튕겨 손까지 여유가 길고, 받아넘긴 찌르기는 짧은 틈 — R08g · `ines_fair` 사연). 04 층층 찌르기 · 05 엇박 찌르기 · 08 송곳 가림(가린 줄은 틈이 닫힘)은 찌르기 · 가림이고, 06 속임 베기만 베기다. 04는 라이벌(세라피나 — 5일차 `court_beehive`가 첫 소개)이라 당기지 않는다.
  - 9일차 관중 앞에서: 바꾸는 칸 `mh`의 상대가 06이라 **앞 셋의 상대가 그대로**다(T406 · T588 · T192의 상대 단언이 안 움직임). 관중 앞에서의 상대 규칙(T541 — 버릇 · 모든 단에 큰 칼질)과 머리 여유(T542)를 06은 이미 지난다(`dojo_2`). 그 판 재주는 06의 고유 검술 "속임 베기"의 짝인 `feint`(헛손질에 속지 않고 진짜 칼을 받아넘김) — 관찰로 이긴다(원칙 4).
  - 베아트리체는 1~12일차 앞 셋에 3(새) · 5(`rival_milliner`) · 9(새) · 12(`mh`)일차에 선다 — 판 R18 물음(위험 W3).
  - **베아트리체의 첫선이 5일차에서 3일차로 당겨진다(always)**(v3 — D1 검토). 지금 헛손질을 가르치는 판은 5일차 `rival_milliner`의 둘째 문단("휘두르는 척을 섞어요 … 처음 내민 쪽을 덥석 막지 마세요")인데, 1단 공격 가방에도 헛손질 뿌리 `root_t1`(`opponent_06.tres` 470~487행 — 뿌리가 헛손질, 뒤따르는 한 타 `s_real_r_mh`가 진짜)이 있다. 무장 해제는 진짜 베기를 받아넘긴 열린 패리에서만 열리니(duel.md 37행) 헛손질에 패리를 쓰는 것이 이 판의 실패 자리다 — 그래서 `straw_credit` 사연이 헛손질을 직접 경고한다(D2 사연 초안, 원칙 4).
- **9일차를 고른 까닭(12일차가 아님)**: 베아트리체가 3단(12일차는 4단)이라 쉬운 첫선에 맞고, 12일차는 `LAZY_EXEMPT`(R13k가 풂) · T195 ①의 사본 일정(12일차 둘째 · 셋째 맞바꿈 — R13i 판단 ⑤)이 걸려 있어 건드리지 않는다. 9일차 바닥 길은 8(T627 실측)이라 여유가 크다.
- **의뢰인 — 새 사람 둘**(사용자 답 ① 나, D7). 상대를 고른 위 까닭(02 · 03 · 07 빼기)은 그날 다른 판의 상대 · 의뢰인에서 나와 의뢰인이 바뀌어도 그대로다. 둘 다 베아트리체 노트 133행 "외상 · 세는 미루고, 망신을 주거나 피하려 칼을 뽑는다"의 두 얼굴이다.
  - **밀짚 장수 젬마**(id `gemma`): 성 밖에서 밀짚 띠를 엮어 모자 가게에 대는 스무 살 안팎의 처녀. 사람됨 — 셈이 바르고 참을성이 길다(석 달 외상을 기다려 주었다). 베아트리체와의 일: 밀짚 띠를 석 달째 외상으로 가져가고 값을 달라 하자 결투장을 내밀었다. "피는 안 되고 칼만 두 번"의 까닭은 성 안에서 그 밀짚을 사는 가게가 거기뿐이라서 — 이기되 손님을 잃지 않는다. 목소리: 짧고 꾸밈없는 "~어요 · ~네요", 셈을 수로 말한다(석 달 · 두 번). 루치아의 "~대요"(전해 들은 말)는 쓰지 않는다.
  - **거리 악사 풀비오**(id `fulvio`): 광장에서 류트를 켜며 노래로 먹고사는 서른 안팎의 사내. 사람됨 — 남을 웃기는 입이 구경꾼을 모으고 말썽도 부른다. 베아트리체와의 일: 그 여자의 모자 가게를 놀리는 노래를 광장에서 불렀고, 그 여자가 노래를 멈추라며 결투장을 던졌다. "박수 두 번 뒤 한 칼"의 까닭은 그에게 셈은 박수라서 — 박수 없이 이기면 제 노래가 진다. 목소리: 들뜬 "~죠 · ~거든요", "자," 같은 무대 말과 노래 말(소절 · 류트). 레안드로의 "~네 · ~게"와 갈린다.
  - 3일차 `tb`의 의뢰인 가스파로를 그대로 두지 않는 까닭: 2 · 3 · 4일차 같은 얼굴이 남아 W6의 "단조로움"이 그대로이고, 가스파로는 이미 자주 선다(R13i-4 ①).
  - 같은 의뢰인 한 목록에 하나(D5 3): 새 이름이라 모든 날 목록에 젬마 · 풀비오 판은 그 하나씩뿐이다(손셈 — 작업 0 ③이 이름 0을 본다). 그날 다른 판의 상대와도 안 겹친다(둘 다 상대 파일이 없는 의뢰인만의 사람).
  - 이름 겹침(2026-12-23 계획이 Grep): `젬마|풀비오|gemma|fulvio`가 세 나무(`C:\godot\bravi-r02b` · `C:\godot\bravi` — 2막 새 열셋 포함 · `C:\godot\bravi-duel126`) 전부 0, 직업 낱말 "밀짚" · "악사"가 스토리 나무 `data`에 0. 끝 낱말이 T422 표의 어느 이름과도 같지 않다(체칠리아의 "밀짚 챙"은 그림의 말이고 이름이 아니다).

### D2 — `straw_credit`의 값 (5490)

- 조건: `ines_fair`의 `DisarmCondition` 칸 그대로 — `disarms_needed 2 · min_margin 0.5 · hit_penalty 40 · graze_penalty 0 · short_penalty 10 · short_penalty_max 25 · partial_scores (0, 30)`(T530 값 그대로). 덧조건 · 덤 · `moment_lines` · 플래그 · 짝 0(바닥 길 — T627).
- 판: 자세 칸 없음(기본), `base_reward 35 · tip_max 20 · reputation_effect {accept 0, success 2, fail -1} · haggle_min_stars 4`(`ines_fair` 꼴), 음악 칸 없음.
- 사연 초안(작업 0이 글자 수를 셈 — 문단 110 · 전체 280 안이 아니면 메인이 줄여 지시문에):
  - 첫 문단(95자): "모자 가게 베아트리체가 제 밀짚 띠를 석 달째 외상으로 가져가요. 값을 달라 했더니 결투장을 내밀었어요. 그 여자는 소매를 두 번 스치면 챙 베기로 위를 두 번 벤다네요."
  - 둘째 문단(106자, v3): "하나뿐인 단골이라 피를 보면 장사도 끝나요. 칼만 두 번 떨어뜨려 주세요. 휘두르는 척이 섞이니 처음 내민 칼은 받지 마세요. 진짜 베기를 받아넘기면 칼이 튕겨요. 그때 칼 쥔 손을 치세요."
    - 문장별(띄어쓰기 · 부호 포함, 계획이 셈): 24 · 16 · 28 · 20 · 14 + 문장 사이 띄어쓰기 넷 = 106. 작업 0 ⑤가 도구로 다시 센다.
    - v2에서 바뀐 것(D1 검토): 헛손질 경고 "휘두르는 척이 섞이니 처음 내민 칼은 받지 마세요"를 넣고(5일차 `rival_milliner` 21행 "휘두르는 척을 섞어요 … 처음 내민 쪽을 덥석 막지 마세요"와 같은 가르침 — 1단 `root_t1`은 뿌리가 헛손질, 뒤따르는 한 타가 진짜), 자리를 내려고 "찌르기 뒤엔 쳐도 안 놓아요"를 빼고 "베기를" → "진짜 베기를"(찌르기가 아니라 진짜 베기를 받아넘겨야 열림을 한 낱말로) · "크게 튕겨요" → "튕겨요" · 첫 문장 "제 밀짚을 사는 가게는 거기뿐이에요. 피를 보면 장사도 끝나요." → "하나뿐인 단골이라 피를 보면 장사도 끝나요."(뜻 그대로 — D1 젬마 줄 "그 밀짚을 사는 가게가 거기뿐").
  - 사연 202자(95 + 줄바꿈 1 + 106). ≤ 280 · 문단 둘 · 문단 ≤ 110(T117 · T601).
  - T572 낱말: 떨굼 "떨어뜨"(둘째 문장) · 수 "두 번"(둘째 문장) · "받아넘"(넷째 문장) · 피 "피를"(첫 문장) — 모두 둘째 문단(귀띔 문장 밖). 06의 귀띔 낱말 "챙"(`HabitTests.HINT_WORDS`)은 첫 문단 셋째 문장에만 있고 둘째 문단에 0(그 문장만 빠짐 — `story_words_tests.gd` 214~221행).
  - 새 경고 문장의 금지 낱말 확인(v3, 계획이 Grep): T572 표(`story_words_tests.gd` 40~67행)의 `NO_FIRST_HIT`("먼저 칼" · "칼을 대지" · "전엔 칼" · "치지 마") · `LOSE_WORDS`("지는 척" 등) · `FAKE_BLOCK_WORDS`("막는 척" 등) · `FIRST_TOUCH_WORDS`("첫 칼" · "처음 닿" · "처음 대") · `INTENT_BIG_WORDS`("크게 휘두" 등) 어느 것도 들지 않는다("휘두르는 척"은 "지는 척" · "막는 척"이 아니고, "처음 내민"은 "처음 대"가 아님). T551의 재주 낱말 표 `KIND_WORDS`(`flourish_tests.gd` 608행 — "헛손질" · "받아넘기" 등)는 관중 앞에서 판(`FlourishCondition`)에만 걸려 이 판과 무관하고, 경고는 "헛손질"이 아니라 "휘두르는 척"으로 쓴다. T572의 `SIG_WORDS`(장기의 이름 낱말)에 06 줄은 없다.
- 한마디 초안(젬마의 "~어요 · ~네요" — 정산 줄 ≤ 56 · 흥정 줄 ≤ 44, 계획이 셈): 해냄(44) "칼이 두 번 떨어지자 그 여자가 밀짚 값을 셈했어요. 다음 띠도 사 가겠다네요." · 부분(45) "칼이 한 번뿐이었거나 피를 봤다더라고요. 그 가게 눈치가 보여요. 그만큼 덜게요." · 못 함(35) "칼이 그대로였다니 밀짚 값도 그대로 떼였네요. 보수는 어려워요." · 거절(27) "알겠어요. 밀짚은 장터에 따로 내다 팔아 볼게요." · 흥정 받음(20) "그 값에 해요. 대신 피는 안 돼요." · 흥정 거절(30) "그 값은 못 내요. 처음 값으로 해요. 덤도 줄일게요."
- 낌새(T621 — 8~20자 · 끝 "다" · `FORBIDDEN` 0, 18자): "손끝에 밀짚 부스러기가 붙어 있다".

### D3 — `busker_song`의 값 · 박수 둘의 꼴 (5491)

- 조건: `FlourishCondition` — `claps_needed 2 · per_kind 1 · short_penalty 25 · recipe {"feint": 2} · clap_part -1 · labels {}`. 셈은 박수 2 · 1 · 0이 100 · 75 · 50(유효타로 끝낸 판), 유효타 없이 끝나면 0.
- **박수 둘의 꼴 — 그 판 재주 하나에 상한 둘**(v1 "사용자 결정 필요" ②의 가 — 메인이 닫음, 그 절): T551 ② 위주 규칙(`common ≤ 1 · own ≥ 2`)을 **고치지 않고** 지난다(own = 상한의 합 2, common 0). ① `1 ≤ 2 ≤ capacity 2` · `per_kind 1` · `25 × 2 < 100`. ③ 06의 모든 단에 `feint` 뿌리가 있다(`dojo_2`가 이미 지남). ④ 둘째 문단에 "구경" · "박수" · "박수를 두 번" · "헛손질" · 상한 2의 "두 번", "머리" · "뛰어들" 없음, 숫자 없음.
- **T551 ⑤의 기본값 단언**: 표 `R09I_RECIPES`에 `busker_song` 줄을 더하고 그 줄에 `"claps": 2`를 둔다. ⑤의 756행 단언을 `fl.claps_needed == int(want.get("claps", 3))`로(다른 두 값 `per_kind 1 · short_penalty 25`는 그대로) — 옛 네 줄은 칸이 없어 3 그대로라 단언이 넓어지지 않는다. 테스트 이름의 "판 넷"은 "판 다섯"으로.
- 판: `opponent_posture_max 7 · opponent_recover_posture 3`(`dojo_2` · `mh` 꼴 — 박수를 받기 전에 무너뜨리지 않을 여유), `base_reward 40 · tip_max 20 · reputation_effect {accept 0, success 2, fail -1} · haggle_min_stars 4`, 덧조건 · 덤 · 플래그 · 짝 0.
- 사연 초안(풀비오의 "~죠 · ~거든요"):
  - 첫 문단(94자): "광장에서 모자 가게 베아트리체를 놀리는 노래를 불렀거든요. 그 여자가 노래를 멈추라며 결투장을 던졌죠. 그 여자는 소매를 두 번 스치면 챙 베기로 위를 두 번 벤답니다."
  - 둘째 문단(106자): "자, 제 구경꾼들을 광장에 모아 둘게요. 헛손질에 속지 말고 뒤따르는 진짜 칼을 받아넘기면 박수가 터지죠. 박수를 두 번 받은 다음 한 칼로 끝내 주세요. 박수 없이 이기면 제 노래가 져요."
  - 사연 201자. T551 ④: 둘째 문단에 "구경"(구경꾼들) · "박수" · "박수를 두 번" · "헛손질" · 상한 2의 "두 번", "머리" · "뛰어들" · 숫자 0. T572: "박수" · "두 번"이 둘째 문단. "챙"은 첫 문단 셋째 문장에만.
- 한마디 초안(해냄 줄은 박수 수를 말하지 않는다 — 75점도 해냄 줄, R09g. 계획이 셈): 해냄(48) "광장이 박수로 떠나갔다죠. 그 노래 끝에 그 여자 칼솜씨를 기리는 소절을 붙일 겁니다." · 부분(39) "이기긴 했는데 박수가 없었다고요. 노래가 반쯤 졌으니 그만큼 덜게요." · 못 함(41) "끝을 못 봤다니, 이젠 그 여자가 제 노래를 부르겠네요. 값은 못 드려요." · 거절(23) "그래요? 그럼 류트나 더 크게 켜야겠네요." · 흥정 받음(29) "좋아요, 그 값에 하죠. 대신 박수는 꼭 받아 와요." · 흥정 거절(27) "그건 과해요. 처음 값으로 하죠. 덤은 줄일게요."
- 낌새(19자): "류트 줄을 고르며 광장 쪽을 본다".
- 되돌림(봇이 띠 밖일 때만 — 확인 ②): recipe `{"feint": 2, "parry": 1}`(박수 둘 그대로, 기본 받아넘김 하나도 박수 — ② common 1 · own 2로 규칙 안). 둘째 문단은 이미 "받아넘기"가 들어 있어 사연 0줄, 데이터 한 칸 · T551 표 한 칸 · T490 줄 기대만. 그래도 띠 밖이면 멈춤(W1).

### D4 — 걷기의 이른 바닥을 실패로 (5492)

- `tests/story_walk.gd` `relay_lines`의 두 INFO 줄(1369 · 1370행)을 둘씩으로: `_relay_row(lines, fail, hand, label, "floor12_disarm", info_disarm_early, "1", info_disarm_early < 1, gating)`과 `walkrelay,<손>,<창>,info_disarm,<창의 날 수>,-,INFO`(flourish도 같은 꼴). 1-30만 실패(`gating`), 31-60 · 61-90은 INFO 그대로. 상수 `RELAY_EARLY_DAY := 12` 한 줄(1356 · 1359행의 12를 그 이름으로).
- 한도 1의 까닭: E10의 "쉬운 첫선은 12일차까지"를 문으로 — 30일 몫(목표 3)은 새 판이 더 들어올 때(R13j · 뼈대) 따로 올린다(BACKLOG R13i-1과 같은 줄).
- 기대(always · door): `floor12_disarm 1`(3일차) · `floor12_flourish 1`(9일차) · `info_disarm 1` · `info_flourish 2`(9 · 21일차 `dojo_2`) — **참값은 걷기의 실측**(always는 1일차 셋을 완벽히 맡아 `ines.throw_kept`가 서서 `ines_fair`가 걸러진다고 읽었다 — 다르면 실측을 보고서에).
- door 손의 3일차: `fbu`(평범한 단골)를 맡을 때 첫 흐린 카드가 `straw_credit`(평범 아님)라 돌려보내고 `close_baker · straw_credit · legs_only`와 맞붙는다(손셈) — 무장 해제를 만난다. 9일차는 머리가 이야기 판이라 돌려보내지 않는다 — 관중 앞에서를 만난다.

### D5 — 시험의 바뀐 자리 (5493)

- T262 ⑧(chapter_tests 1349행): 예외를 `ines_fair` · `straw_credit` 둘로, 주석 한 줄 "R13i2 쉬운 무장 해제(로드맵 E10 · R13i W6) — 3일차". 바스티아노 단언 · 그 밖의 판은 그대로 막는다.
- T404 `PAIRED`: 관중 앞에서 × 06이 둘(`dojo_2` · `busker_song`) — `[["busker_song.tres", "dojo_2.tres"], 5493]` 한 줄(쌍은 파일 이름 정렬 — `story_tables.gd` 53행 주석, v1의 `dojo_2` 앞 차례는 이름이 바뀌어 뒤집힘). 무장 해제 × 06은 하나라 줄 0.
- T530 `T530_FILES`에 `"straw_credit.tres"`(T572의 A 판 줄기 표가 이 상수를 읽어 함께 따라옴 — story_words_tests 287행).
- 글자로 박힌 기대(날 목록): T157 `WEEK`(week_tests 37행 3일차 — `throw_bet` → `straw_credit`) · T192 ② `WEEK2`(week2_frame_tests 26행 9일차 — `milliner_hold` → `busker_song`) · tale_tests (아) 셋째 줄(1742행 `want_ninth` — `milliner_hold` → `busker_song`; 손셈 — 같은 칸을 갈아 끼워 앞 다섯의 차례가 그대로일 것. 다르면 실행 값으로 두고 보고서에, "첫 손님 꼬리표 없음 · 토마소 없음" 단언은 그대로).
- 전수 표(R13b 작업 6 꼴): T77 `NO_PORTRAIT` 두 줄(`PORTRAITS` 0줄 — D7) · `stage_tests.gd` `ASSIGNED` 두 줄 · 의뢰 트리 수를 박은 줄(`provoke_tests` · `sequence_tests` · `timed_tests`의 `== N`) +2 · 상대별 목록 `second_opponent_tests` T78(162행 베아트리체 갈래) · `sixth_opponent_tests` T136 ⑥(226 · 227행 — v3, 작업 6 ⑧) · `client_line_tests` `PATHS` · `day_tests` · `reputation_tests` `COMMISSION_PATHS` 가운데 모든 의뢰를 세는 표만. **그 밖에 의뢰 수 · 상대별 목록을 박은 표가 실패하면 같은 꼴로 줄을 더하고 표 이름을 보고**(단언을 넓히지 않는다 — 넓혀야 하면 멈춤).
- T490 `ROW_COUNT` 224 → **228**(판마다 두 줄 — 작업 4), `KIND_COUNT` 13 그대로.

### D6 — 굴리엘모 "버릇을 부르지 마라" 판은 R12c로 (5494)

BACKLOG R13b-1 ③의 자리. 이 덧계획은 새 판 둘과 그 자리에서 끝나고(다음은 그림 R13i2b, 그 뒤 R13j), 셋째 판은 대본 줄 · 봇 · 검토를 따로 부른다. 굴리엘모(07)의 1~30일 앞 셋 자리도 아직 세지 않았다(15일 뒤 `bet_head` 다섯 번 — 같은 상대가 많음). R12c(장기 — 로드맵)의 할 일로 BACKLOG 줄을 고친다. 코드 · 데이터 0줄.

### D7 — 새 의뢰인 둘 · 그림은 R13i2b (5495, 사용자 답 ① 나)

- 사람: 밀짚 장수 젬마(`gemma`) · 거리 악사 풀비오(`fulvio`) — D1. `client_name`은 글자 그대로 "밀짚 장수 젬마" · "거리 악사 풀비오"(끝 낱말이 T422 표의 열쇠).
- 갈래 `guest`(문턱 판 1 — `character_tests.gd` 21행, 지금 0명): 날 목록에 판 하나씩뿐이라 `main`(판 4)이나 `recurring_client`(판 4 · 단계 3)의 문턱에 닿지 않는다. 2169의 "판 셋 이상"은 INFO T424 줄(`gemma 판 셋 미만 1` · `fulvio …`)로만 남는다 — 판을 더 줄지는 스토리 갈래(넘기는 것). 되돌리기 쉽다: 갈래 두 칸.
- 인물 노트(T423 — 칸 일곱 · S0~S4 · 보임 표시, 꼴은 `characters.md` `benedetto`(548~560행)): 작업 5의 글. S1~S4는 "(방향)" 한 줄씩 〔노트만 → 3막〕 — 규칙 갈래가 스토리 계획 번호를 잡지 않는다.
- **그림 — 앞 예(087 → 087b)의 길**: 이 계획은 두 판을 그림 없이 세운다 — 의뢰 파일에 `client_portrait` 줄 · 그 ext_resource 0, `counter_art_tests.gd` `NO_PORTRAIT`에 두 줄과 그 위 주석 "R13i2가 젬마 · 풀비오의 둘(straw_credit · busker_song)을 더함(결정 5495 — R13i2b가 그림을 그리면 PORTRAITS로)"(스토리 나무 106 · 111 · 116의 주석 꼴). 카운터 · 문밖 · 정산에는 색 도형이 선다. 그림은 바로 뒤 덧계획 **R13i2b**가 넣는다("R13i2b에 넘기는 것" 절).
- 이 길을 고른 까닭(다른 길 — 이 계획 안에서 그림까지 — 를 버림): ① 검토가 갈린다 — 이 계획은 조건 · 일정 · 사연이라 둘 다, 그림은 tech 하나(CLAUDE.md 11장). 한 계획에 묶으면 그림의 고침마다 design까지 다시 돈다. ② 생성은 메인이 Codex로, 돌리기 전에 장 수를 알리고 스케치 판 S0 → 생성 → 굳은 확인 · 눈 확인을 거친다(087b 꼴) — 봇 · 걷기 골든과 한 확인 묶음에 섞으면 실패의 자리가 흐려진다. ③ 판 · 이름 · 자리가 먼저 서야 그림이 무엇을 들고 있을지(밀짚 띠 · 류트)가 굳는다. 값: 그 사이 3 · 9일차에 색 도형 — R13i2b가 R13j 앞에 끝나면 판 R18(R13m)에 그림이 선다(W4).

## 바뀌는 두 날

줄임말은 R13i 6절(139행)과 같고 `sc` = `straw_credit`, `bs` = `busker_song`(R13i 계획에 없는 줄임말 — Grep 0). "앞 셋"은 always(1일차 셋 완벽 · R13i 6절 137행의 손 플래그)의 손셈 — **참값은 작업 1 뒤 걷기의 `walkday3d` 줄**이다.

| 날 | 지금 목록 | 새 목록 | always 거른 줄(손셈) | 앞 셋 지금 → 새 (종 · 상대 · P) |
|---|---|---|---|---|
| 3 | close_baker fbu tm fc fc2 fb fb2 **tb** lo | close_baker fbu tm fc fc2 fb fb2 **sc** lo | close_baker fbu sc lo(1일차 판 · 사본은 걸러짐 — R13i 6절 201행) | close_baker 버02 · fbu 피03 P · tb 지01 → close_baker 버02 · fbu 피03 P · **sc 무06** |
| 9 | proxy_challenge tp tpp ms **mh** fbu tb fb fb2 lo ps | proxy_challenge tp tpp ms **bs** fbu tb fb fb2 lo ps | proxy ms bs fbu tb lo ps(`tp` · `tpp`는 이네스 플래그, `fb*`는 걸러짐) | proxy 피04 P · ms 끌02 · mh 버06 → proxy 피04 P · ms 끌02 · **bs 관06** |

- 파일: `day_03.tres` 12행의 `c_throw_bet` ext_resource를 `c_straw_credit`(`res://data/commissions/variants/straw_credit.tres`)로, 17행 배열의 그 칸만. `day_09.tres` 9행 `c_milliner_hold` → `c_busker_song`, 19행 그 칸만. 두 파일 다 `load_steps` 그대로(ext_resource 수가 같음). 다른 날 파일 · `day_schedule.tres` 0줄(→ `LATE_SLOTS_HASH` 그대로).
- 끼우기(D5 1b): 3 · 9일차는 곁 이야기가 끼는 날이 아니다(R13i 6절 표의 `[곁]`은 22 · 23 · 27일차뿐). 3일차의 이야기 머리는 없고 9일차는 `proxy_challenge`가 제 자리 머리 — 새 판은 둘 다 셋째라 다른 이야기가 둘째를 차지해도 셋째 그대로(`_place`는 둘째만 차지한다).
- D5 2(always 앞 셋): 평범 하나(3일차 `fbu` · 9일차 `proxy`) · 브루노 하나(3일차 `close_baker` · 9일차 `ms`) · 같은 본 조건 열쇠 0(3: HOLD · FIRST_BLOOD:평범 · DISARM / 9: FIRST_BLOOD:평범 · PROVOKE · FLOURISH).
- D5 2 door의 넷째 칸: 3일차 앞 셋에 평범한 단골 `fbu`가 있다 → always 거른 줄의 넷째 `lo`(TARGET_PART 스침도 — 평범 아님)의 열쇠가 남는 둘(HOLD · DISARM)과 다르다 ✓. 9일차 앞 셋의 평범한 판 `proxy`는 이야기 판이라 door가 돌려보내지 않는다(R13i 5481 — 실측으로 확인).
- D5 2b(8일차부터 같은 틀 이웃): 9일차 `ms`(끌어내기) – `bs`(관중 앞에서) – `fbu`(첫 피) — 같은 틀 0. `fbu`가 걸러지는 갈래는 `bs` – `tb`(져 주기) — 0. 3일차는 2b 밖.
- D5 3: 위 D1 끝 줄.
- **베아트리체의 첫선**(v3 — D1 검토): always에서 그녀가 처음 서는 날이 5일차 `rival_milliner`에서 **3일차 `sc`**로 당겨진다. 헛손질 가르침은 `sc` 사연 둘째 문단이 먼저 맡는다(D1 "상대가 둘 다 베아트리체인 까닭"의 끝 항목 · D2 사연 초안). 판 R18 물음(W3)에 더한다.
- D5 4(8일차부터 첫 피 이웃): 9일차 첫 피 묶음 `fb fb2` 앞뒤가 `tb` · `lo` 그대로 — 바뀐 칸 밖.
- 바닥 길 넷(T627): 새 판 둘은 플래그 · 짝 0이고 `chains/` 밖이라 바닥 길에 그대로 선다 — 3일차 4(close_baker · fbu · sc · lo — `tb` 자리를 `sc`가 이음), 9일차 8 그대로. 실측은 T627의 INFO 줄.
- 단골의 되풀이(R13i 6절 197행에서): `mh` 7 → **6**(12 · 16 · 20 · 24 · 26 · 29), `tb` 5 → **4**(2 · 4 · 8 · 14). 최대 7은 `fbu` · `lo`가 그대로 지켜 `MIX_PINS`의 `repeat_max 7` · `repeated 9` · `gap_min 1`이 그대로일 것(첫 피 · 지정 부위 판이 아니라 `plain` · `fbtp` · 쌍둥이 칸도 그대로) — 나빠지면 멈춤(W1), 좋아지면 그 칸만 조임.
- 종류(날 수, always): 져 주기 8 → 7 · 버티기 11 → 10 · 무장 해제 0 → 1 · 관중 앞에서 1 → 2. 바닥(`RELAY_FLOORS` throw 2 · hold 2)은 그대로 넘음.
- 난이도의 길: 새 판 둘은 덧조건 · 덤이 없어 첫날 띠 영향 0. `mh` · `tb`의 첫날(6 · 2일차)도 그대로.

## 걸리는 시험 (코드 · 데이터를 읽어 셈)

"손셈으로 닫음"은 읽은 코드로 결과가 정해지는 것, "실측으로 닫음"은 작업 1 뒤 check · 걷기의 줄이 참값인 것이다. 어긋나면 마지막 칸의 길로 간다.

| 시험 | 보는 범위 | 이 계획에서 | 닫는 법 · 어긋나면 |
|---|---|---|---|
| T404(chain_tests) | 모든 의뢰의 (조건 · 부위 · 상대) 둘까지, 둘이면 `PAIRED` | 무장 해제 × 06 하나(새 열쇠), 관중 앞에서 × 06 둘 → `PAIRED` 한 줄(D5) | 손셈. 실패 글의 열쇠가 다르면 그 열쇠로 줄을 고침(셋이면 멈춤) |
| T406 · T409 · T429(week2_frame · chain) | 15~98일차 | 3 · 9일차는 범위 밖 | 손셈 — 영향 0 |
| T192(week2_frame) | 8~14일차 목록 · 갈래마다 같은 의뢰인 · 상대 · 스침 · 같은 틀 | 9일차 `WEEK2` 한 칸(D5). 풀비오 하나(새 이름 — 어느 갈래에도 둘째 판 0) · 상대 그대로 · 같은 틀 0(위 2b) | 손셈 + 실측. 다른 갈래에서 걸리면 9일차 안 차례만 바꿈(R13i D5 7 (가)) — `bs`는 셋째 그대로 둘 것 |
| T157 · T158(week_tests) | 1~7일차 목록 · 갈래 | 3일차 `WEEK` 한 칸 | 손셈. 다른 단언이 걸리면 까닭을 보고서에 |
| T588(regulars) | 이네스 사다리 — 경로마다 서는 날 · 창마다 앞 셋 | 3일차 `tm`이 서는 갈래(1일차에 돌려보낸 손)의 앞 셋은 `close_baker · fbu · tm`이라 `sc`가 넷째(01 하나 줄어듦). 9일차 `tpp` 갈래의 앞 셋은 `proxy · tpp · ms`라 `bs`가 넷째 | 손셈 + 실측 |
| T598 · T599(regulars) | 사본 자리 · 에밀리오 · 클라라의 기억 경로 | 새 판은 사본이 없다. 9일차에서 클라라의 판이 빠짐(`fc` 묶음은 9일차 목록에 원래 없음) | 실측. 걸리면 9일차 안 차례만(D5 7 (가)) |
| T623(relay_days) | ① 새 머리 날 ② 31일 뒤 지문 ③ `throw_match` [1, 3] ④ `ms` 6 · `ps` 9 ⑤ | 0줄 — `day_schedule.tres` · 31일 뒤 · 16 · 20 · 28 안 건드림 | 손셈 — `LATE_SLOTS_HASH` 그대로 |
| T624 · T625(story_walk_main) | always · door의 `walkrelay,*,1-30` 문 | 새 줄 `floor12_disarm` · `floor12_flourish`(D4) + 기존 줄 | 실측 — 어느 줄이든 FAIL이면 멈춤 |
| T626(twin_alarm) | `relay_lines`의 문 | ③에 반증 넷(작업 3) | 손셈 |
| T627(relay_days) | 바닥 길 넷 | 3일차 4 · 9일차 8 그대로(위) | 실측(INFO 줄) — 줄면 멈춤 |
| T633(relay_days, 새) | 새 판 둘의 자리 · 문(작업 3) | 새 | 손셈 |
| `MIX_PINS`(story_walk 952) | 창별 평범 · 쌍둥이 · 반복 | 그대로 기대(위) | 실측 `walkpin` — OVER면 멈춤, UNDER면 그 칸만 조임 |
| `LATE_SLOTS_HASH`(T623 ②) | 31일 뒤 날 파일 자리 | 0줄 | 손셈 |
| T551 · T541 · T542(flourish) | 관중 앞에서 데이터 | D3 | 손셈 — ⑤ 표에 줄 · 756행 한 칸 |
| T530 · T337(disarm) | 무장 해제 판의 값 · 1단의 기회인 받아넘김 | D2 — 06은 모자 없음 · 손 칸 있음, 1단 여유는 실측 | T337 ③ 실측 — 여유 < 0.5면 상대를 바꾸는 길(W1 ②) |
| T262 ⑧(chapter) | 날 목록에 무장 해제 판 없음 | 예외 한 줄(D5) | 손셈 |
| T572 · T601 · T117 · T562 · T621 · T622 ⑨ | 사연의 낱말 · 문단 · 길이 · 말풍선 · 낌새 | D2 · D3 초안 | 작업 0 ⑤가 글자 수, 나머지는 check |
| T77 · T167 · T198 ⑨(counter_art · stage6) | 그림 | 그림 0 — 두 판 다 `client_portrait` 줄 없음, `NO_PORTRAIT`에 `straw_credit.tres` · `busker_song.tres`(D7). T77은 `NO_PORTRAIT`의 판에 그림이 없기를, T198 ⑨는 `NO_PORTRAIT`의 판을 그림 빠짐으로 세지 않음, T167 ①(이름 하나에 그림 하나)은 그림 없는 판을 역방향에서 뺌 — 새 이름이 남의 그림을 빌리지 않는다. `PORTRAITS` · `NEW_THREE` 0줄 | 손셈 |
| T422 · T423 · T425(character) | 이름 표 · 노트의 꼴 · 플래그 | T422: `CHARACTERS`에 "젬마" · "풀비오", `CHARACTER_KINDS`에 `gemma` · `fulvio` = `guest`(작업 5). T423: 새 머리 둘(칸 일곱 · S0~S4 · 보임 표시 · 나오는 판 경로가 있음). T425: 궤적에 백틱 플래그 0. beatrice의 나오는 판 두 경로. T424는 INFO만(`guest 판 1/1` · `판 셋 미만 1` 둘 — 기대) | 손셈 |
| T238(tale — `CROSSOVER`) | 이야기 판의 의뢰인 · 상대가 1~30일 되풀이 의뢰와 겹치나 | 새 이름 둘은 이야기 판에 없고, 상대 06은 이미 날 목록의 상대(`rival_milliner` · `mh`)라 겹침이 늘지 않는다 | 손셈 — 영향 0(v1은 체칠리아 · 레안드로가 이야기 판 의뢰인이라 실측이었다) |
| T490(score_script) | 대본 채점 | 판마다 두 줄 · `ROW_COUNT` 228 | 손셈 |
| T136 ⑥(sixth_opponent 222~227) | 베아트리체(06)를 거는 의뢰 파일 목록 — `load_tree` 차례(chains → story → variants, 폴더 안은 이름순) 그대로 배열이 같은지 | 새 판 둘 다 06 — 226행 배열에 두 칸, 227행 메시지에 두 칸 · 계획 목록 끝 "R13i2"(작업 6 ⑧ (가)) | 손셈 — `busker_song`은 `after_baker` 바로 뒤(variants 묶음의 둘째 칸), `straw_credit`은 `sister_hat_topple` 바로 뒤(`usurer_hand` 앞) |
| T78(second_opponent 121~188) | 표에 없는 의뢰의 기대 상대는 바르톨로(`BARTOLO_PATH`) | 162행 베아트리체 갈래 목록에 두 파일(작업 6 ⑧ (나)) | 손셈 |
| tale_tests (아) 셋째 줄 | 9일차 실제 아침의 앞 다섯 | `want_ninth` 한 칸 | 실측 — 차례가 다르면 실행 값, 토마소 · 꼬리표 단언은 그대로 |

## 작업 0 — 바탕 · 번호 · 실측 (메인, 코드 0줄)

1. **바탕**: `git -C C:\godot\bravi-r02b log -1 --format=%h`가 `41972f30`이고 가지가 `R13i2-easy-boards`, 나무가 깨끗한지(이 계획 파일만 새로).
2. **번호**: 세 나무(`C:\godot\bravi-r02b` · `C:\godot\bravi` · `C:\godot\bravi-duel126`)의 `docs` · `tests` · `scripts`를 `\b54(89|9[0-5])\b`와 `\bT63[3-9]\b`로 Grep(한 나무씩 — `C:\godot` 통째는 시간이 넘는다).
   - 0이면 결정 **5489~5495**(D1~D7) · 시험 **T633**.
   - T는 로드맵 8절의 어림 몫(R13j T628~T629 · R13k T630~T632)을 밀지 않으려고 그 뒤 첫 빈 번호를 받는다. 차 있으면 다음 빈 번호로 이 파일과 지시문을 바꾸고, j · k 몫은 건드리지 않는다(보고서에 한 줄).
3. **이름**: `straw_credit` · `busker_song` · `r13i2straw` · `r13i2crowd` · `counter-r13i2` · `gemma` · `fulvio` · `젬마` · `풀비오`가 세 나무의 `data` · `tests` · `docs/story`에 0줄(계획이 2026-12-23에 봄 — `젬마|풀비오|gemma|fulvio`는 세 나무 전부 0, `straw_|busker`는 두 나무의 `data` · `tests` 0).
4. **스토리 나무 견줌**(읽기만 — 로드맵 9절. 스토리 나무는 `C:\godot\bravi`, 가지 `story-120`): `git -C C:\godot\bravi-r02b merge-base R13i2-easy-boards story-120`로 바탕을 얻고 `git -C C:\godot\bravi-r02b diff --stat <바탕> story-120 -- data/days/day_03.tres data/days/day_09.tres docs/story/characters.md tests/story_tables.gd tests/counter_art_tests.gd tests/stage_tests.gd tests/score_script_tests.gd tests/flourish_tests.gd tests/disarm_tests.gd tests/chapter_tests.gd tests/week_tests.gd tests/week2_frame_tests.gd tests/tale_tests.gd` — 줄이 있으면 파일마다 한 줄씩 보고서 "합칠 때"에(이 계획은 그대로 간다).
5. **글자 수**: D2 · D3 사연 초안 네 문단 · 낌새 둘 · 한마디 열둘을 PowerShell `("…").Length`로 센다 — 문단 ≤ 110 · 사연(문단 둘 + 줄바꿈 하나) ≤ 280 · 낌새 8~20 · 정산 줄 ≤ 56 · 흥정 줄 ≤ 44(`client_line_tests.gd` 50 · 51행). 계획이 손으로 센 수는 D2 · D3 괄호(문단 95 · 106(v3) · 94 · 106). 넘으면 메인이 그 문단을 줄여 구현자 지시문에 고친 글을 넘긴다(뜻 · T572 · T551 ④의 낱말은 지킨다). T621의 금지 낱말 목록(`door_preview_tests.gd` T621)을 읽어 낌새 둘이 걸리지 않는지 본다.
6. **새 사람의 자리**: 세 나무의 `tests/story_tables.gd` `CHARACTERS` 끝 줄과 `docs/story/characters.md` 목차 · 끝 머리를 읽어(이 나무는 `ugo` 줄 · `taddeo` 머리가 끝, 스토리 나무는 2막 열셋이 더 있음) 새 두 줄 · 두 칸이 이 나무의 끝에 붙을 자리를 지시문에 적는다. 스토리 나무에 같은 id가 생겼으면 멈추고 planner에게. (v1의 "체칠리아 · 레안드로 첫 등장" 확인은 의뢰인이 바뀌어 없앰.)
7. **날에 박힌 이름**: 이 나무의 `tests`를 `milliner_hold|throw_bet`으로 Grep해(계획이 본 결과 — `week_tests` 37 · `week2_frame_tests` 26 · `tale_tests` 1742가 3 · 9일차의 목록을 글자로 가짐) 그 밖에 3 · 9일차 목록이나 `mh` · `tb`의 날 번호를 박은 줄이 있는지 본다. 있으면 작업 6에 더한다.

## 작업 목록

구현자(Sonnet) 한 번 — 작업 1~7. Godot · 커밋 안 함. 30KB 넘는 파일은 줄 범위만(아래 칸). `scripts/` 0줄. 그 뒤 메인이 verifier에게 "확인" 절의 명령을 하나씩 맡기고, 잰 값이 있으면 작업 8(구현자 한 번 더, 값만).

| # | 대상 | 할 일 | 완료 확인 |
|---|---|---|---|
| 1 | `data/commissions/variants/straw_credit.tres` · `busker_song.tres`(새) | D2 · D3의 값 · 글. 꼴: `straw_credit`는 `variants/ines_fair.tres` 1~50행(ext_resource id 그대로, `6_portrait` · `client_portrait` 줄 · `r13g_moment` · `moment_lines` · 플래그 네 칸은 넣지 않음 — ext 다섯(`1_commission`~`5_stage`) · sub 하나라 `load_steps=7 format=3`), 상대 `opponent_06` · 무대 `alley`. `busker_song`은 `chains/dojo_2.tres` 1~37행(`6_portrait` · `client_portrait` 줄 없음 — ext 다섯 · sub 하나라 `load_steps=7 format=3`, 조건 칸 `claps_needed = 2` · `recipe = Dictionary[String, int]({"feint": 2})` · `labels` 줄 없음 — `per_kind` · `short_penalty`는 기본값이라 줄 0), 무대 `piazza`, 흥정 두 줄 더함, 플래그 칸 0. 두 파일 다 `client_name =` 바로 아래 `door_hint` 한 줄. 의뢰인 이름은 글자 그대로 "밀짚 장수 젬마" · "거리 악사 풀비오"(D7). 1행의 `load_steps=7 format=3` 띄어쓰기(087b 2457a의 실수) | check `import:` · `load:` OK · T541 · T551 · T530 · T337 · T572 · T621 · T77 · T167 PASS |
| 2 | `data/days/day_03.tres` · `day_09.tres` | "바뀌는 두 날"의 파일 줄 — ext_resource 한 줄과 배열의 그 칸만. 다른 줄 0 | `git diff --numstat`가 파일마다 `2 2` · T633 ①② |
| 3 | `tests/story_walk.gd` · `tests/twin_alarm_tests.gd` · `tests/relay_days_tests.gd` | ① `story_walk.gd` 1259~1372행만 읽고 D4대로(`RELAY_EARLY_DAY` · 두 INFO 줄 → `floor12_*` 줄 + `info_*` 줄), 머리 주석 1291행의 줄 꼴 설명에 `floor12_<종류>` 한 구절 ② `twin_alarm_tests.gd` T626 ③(500~541행) 끝에 반증 넷 — 무장 해제가 13일차에만 → `floor12_disarm` FAIL · 3일차 → OK · 관중 앞에서가 21일차에만 → `floor12_flourish` FAIL · 문 꺼짐(`gate_on false`)이면 1-30도 INFO. 기존 `_meta` · `_relay_rows` · `_relay_state`를 쓴다. T626 이름 끝에 " · 이른 바닥" ③ `relay_days_tests.gd`에 **T633**(목록 줄 · 함수 하나): ① `day_03` 줄기 차례 == 새 목록 · `throw_bet` 없음 ② `day_09` 줄기 차례 == 새 목록 · `milliner_hold` 없음 ③ 1~30일 날 파일(`schedule.days` 0~29)에서 `straw_credit`가 선 날 == [3] · `busker_song` == [9] ④ 두 판의 플래그 네 칸 · `partner` · `modifiers` · `extra_order`가 빔이고 경로가 `variants/` ⑤ 반증 — 날 목록을 사본으로 만들어 `straw_credit`를 4일차에도 넣으면 ③의 셈이 [3, 4]를 낸다. 머리 주석(2 · 3행)에 T633 한 구절 | T626 · T633 PASS |
| 4 | `tests/score_script_tests.gd` | 633행 `return rows` 앞에 주석 한 줄(`# R13i2 새 판 둘(5490 · 5491)`) + 네 줄: `straw_credit` "아는 손"(625~631행 `fair_ok` 꼴 — 받아넘긴 틈 둘 → 100) · "게으른 손"(632행 꼴 → 0~70, 끝 timeout) · `busker_song` "박수 참"(392행 꼴 — `_tell` · `_feint` · `_strike PARRIED`를 두 번, 그 뒤 몸통 유효타 → 100) · "속은 칼"(396행 꼴 — 둘째 `_feint(…, true)` · `bitten` → 75). `ROW_COUNT` 224 → 228 | T490 PASS |
| 5 | `docs/story/characters.md` · `tests/story_tables.gd` · `tests/character_tests.gd` | ① `story_tables.gd` `CHARACTERS`(70행 끝 `"우고": "ugo",` 다음 줄)에 `"젬마": "gemma", "풀비오": "fulvio",` 한 줄 · `CHARACTER_KINDS`(80행 다음 줄)에 `"gemma": "guest", "fulvio": "guest",` 한 줄 · 62행 주석 끝에 " R13i2: 곁 의뢰인 둘(guest, 결정 5495)." ② `characters.md` 목차(41행 다음)에 `- 인물(묶음 R13i2): gemma · fulvio`, 파일 끝(`taddeo` 뒤)에 아래 "새 노트 두 칸"의 글 그대로 ③ beatrice — 나오는 판(144행) "꼬리에서 상대로만" 앞에 `data/commissions/variants/straw_credit.tres` · `data/commissions/variants/busker_song.tres` ④ `character_tests.gd` 16행 주석 "guest의 1은 임시(지금 0명)" → "guest의 1은 임시(R13i2의 둘 — 젬마 · 풀비오)". 백틱 경로만, 다른 칸 0줄 | T422 · T423 · T425 PASS · tests 로그에 `INFO T424 gemma guest 판 1/1 모자람 0` · `fulvio` 같은 줄 |
| 6 | 시험 표(D5) | ① `tests/flourish_tests.gd` `R09I_RECIPES`(601~606행)에 `busker_song` 줄(`{"recipe": {"feint": 2}, "part": -1, "labels": {}, "claps": 2}`) · 756행 `fl.claps_needed == int(want.get("claps", 3))` · T551 이름의 "판 넷" → "판 다섯" ② `tests/disarm_tests.gd` 978행 `T530_FILES`에 `"straw_credit.tres"` ③ `tests/story_tables.gd` 60행 끝 `PAIRED`에 `[["busker_song.tres", "dojo_2.tres"], 5493]` ④ `tests/chapter_tests.gd` 1348 · 1349행(D5) ⑤ `tests/counter_art_tests.gd` 49행 `NO_PORTRAIT`를 `["straw_credit.tres", "busker_song.tres"]`로, 48행 주석 뒤에 D7의 주석 한 줄(`PORTRAITS` · `NEW_THREE` 0줄) ⑥ `tests/stage_tests.gd` `ASSIGNED`에 두 줄(`alley` · `piazza`) ⑦ `tests/week_tests.gd` 37행 · `tests/week2_frame_tests.gd` 26행 · `tests/tale_tests.gd` 1742행의 그 칸(D5) ⑧ 의뢰 트리 수 · 모든 의뢰를 세는 표(D5 넷째 줄 — R13b 작업 6이 고친 자리: `provoke_tests` 330 · `sequence_tests` 193 · `timed_tests` 240 근처의 `== N`, `client_line_tests` · `day_tests` · `reputation_tests`의 경로 목록)는 **값을 박은 줄만** +2 · 두 경로. 그리고 상대별 목록 둘(v3 — T1 검토): **(가)** `tests/sixth_opponent_tests.gd` T136 ⑥ — 226행 배열과 227행 메시지의 기대 목록에서 `"busker_song.tres"`를 `"after_baker.tres"` 바로 뒤에, `"straw_credit.tres"`를 `"sister_hat_topple.tres"` 바로 뒤에 넣고(`load_tree`가 chains → story → variants 차례, 폴더 안은 이름순), 227행 메시지 끝 계획 목록 "… · 096b · R13g"에 " · R13i2"를 더한다 **(나)** `tests/second_opponent_tests.gd` T78 — 162행 베아트리체 갈래 목록(`"sister_hat.tres", … "easter_feud.tres"`)에 `"straw_credit.tres"` · `"busker_song.tres"`(142행은 브루노 갈래 — 건드리지 않음). 작업 0 ⑦이 더한 줄 | T551 · T530 · T404 · T262 · T77 · `stage_tests` · T157 · T192 · T136 · T78 · (아) PASS. 다른 표가 실패하면 같은 꼴로 줄을 더하고 표 이름을 보고(넓히는 고침은 멈춤) |
| 7 | `tests/verify.ps1` · `tests/ui_shots.gd` · `tests/impact.psd1` | ① 봇 걸음 둘(아래 표) — 이름 표(121행 줄 끝), 인자 표(566행 `r13gfair` 뒤, 주석 `# Plan R13i2 decisions 5490 5491: easy disarm / easy crowd.` 한 줄 — ASCII), 출력 거름: `r13i2crowd`는 668행 목록에, `r13i2straw`는 679행 목록에 ② `ui_shots.gd` 카운터 장 둘 `counter-r13i2-straw`(3일차) · `counter-r13i2-crowd`(9일차) — R13b의 `counter-r13b-*` 줄(`ui_shots.gd` 201행 등록 · 1435~1444행 — `_counter_last_page`(1428행)로 둘째 문단까지 넘긴 꼴, `_counter_sequel`이 아님)을 본뜸, 찍기 목록에 등록 ③ `impact.psd1` `commissions` 규칙의 `Ui`에 `'counter-r13i2'`, 같은 규칙의 `Tests`에 `flourish_tests` · `disarm_tests` · `chapter_tests` · `relay_days_tests`가 없으면 더함(있는 것은 그대로 — 이 계획의 check는 Full이라 실익은 없고 해롭지 않다, 뒤 계획의 고르기를 위한 것; v3 tech 권고) | `tests\check.ps1 -DryRun` 표 검사 OK |
| 8 | (조건부 — 구현자 한 번 더, 메인이 값만 넘김) | ① 확인 ③의 `walkpin`이 UNDER인 칸만 `tests/story_walk.gd` `MIX_PINS` 그 칸 ② (아)가 손셈과 다르면 `want_ninth`를 실행 값으로 ③ 봇 되돌림(D3 끝 · W1)이면 그 데이터 한 칸 · T551 표 한 칸 · T490 줄 기대 ④ 장 눈 판정이 넘침이면 그 문단을 줄임 ⑤ 확인 ①에서 의뢰 수 · 상대별 목록을 박은 표가 실패하면 같은 꼴로 줄만 더함(D5 마지막 문장 — 표 이름을 보고, 단언을 넓히지 않음; v3 — T1). 다른 줄 0 | 확인 ④ |

### 봇 걸음 (작업 7 — `run_duel_stats.ps1`, 모두 `-Opening 3 -Nine -Runs 60`)

| 이름 | 의뢰 | 다른 인자(본) | 볼 것 |
|---|---|---|---|
| `r13i2straw` | `res://data/commissions/variants/straw_credit.tres` | `-Tier 1 -Guard parry -Jitter 0.15 -Counter disarm -Finisher off`(`r13gfair` 꼴 — 3일차 베아트리체 1단) | 아는 손 100점 ≥ 30/60 · 평균 30~150초 · **견줄 걸음 `r13gfair`(ines_fair, `verify.ps1` 566행 — 있음)보다 100점 수 ≥ · 평균 초 ≤**(v3 — D2) |
| `r13i2crowd` | `res://data/commissions/variants/busker_song.tres` | `-Tier 3 -Guard read -Jitter 0.15 -Provoke recipe -Habits`(`r09idojoall` 꼴 — 9일차 베아트리체 3단) | 같음 + `flourish,` 줄의 feint 박수가 판당 ≥ 1 · **견줄 걸음 `r09idojoall`(dojo_2, `verify.ps1` 498행 — 있음)보다 100점 수 ≥ · 평균 초 ≤**(v3 — D2) |

- 견줌(v3 — D2): 새 봇 0 — 이미 있는 두 걸음을 같은 check에 함께 돌린다(확인 ②). 견줄 걸음의 출력 거름은 이미 있다(`r13gfair` 679행 · `r09idojoall` 668행 — 새 걸음을 같은 목록에 넣으니 `stat,` · `score,` 줄의 꼴이 같다). 견줄 걸음은 단이 더 높은 판(ines_fair 5단 · dojo_2 6단)이라 "쉬운 첫선이 기존 판보다 쉬운가"를 같은 봇 · 같은 인자 꼴로 잰다. 못 미치면 W1 ④.

- 두 걸음이 새 짝(무장 해제 × 06 · 관중 앞에서 × 06의 박수 둘)의 문이다. 모르는 손 걸음은 두지 않는다 — 게으른 손이 100에 못 닿는 것은 T490 줄이 본다.

### 새 노트 두 칸 (작업 5 ② — `characters.md` 끝에 이 글 그대로, 꼴은 `benedetto` 548~560행)

```
## gemma
- 이름: 젬마 — 「밀짚 장수 젬마」 · 곁 의뢰인(날 목록 한 판, R13i2)
- 겉의 바람: 석 달 치 밀짚 띠 값을 받는 것 — 피 없이 칼만 두 번 떨어뜨려 셈을 받아 낸다(`data/commissions/variants/straw_credit.tres`). 〔판〕
- 속의 필요: 값보다 거래가 남는 것. 성 안에서 제 밀짚을 사는 가게가 베아트리체네 하나라 이기되 손님을 잃으면 안 된다 — 같은 판 사연 "피를 보면 장사도 끝나요". 〔판〕
- 장점이 곧 약점: 참을성. 석 달 외상을 기다려 준 참을성이 하나뿐인 손님을 지켰고, 같은 참을성이 값을 석 달이나 떼이게 했다(사연 "석 달째"). 〔비침〕
- 바뀜의 궤적:
  - S0 1막: 3일차 `data/commissions/variants/straw_credit.tres`(× 베아트리체 — 무장 해제 둘). 돌려보내면 밀짚을 장터에 따로 내다 팔고 외상은 그대로 남는다(거절 줄). 〔판〕
  - S1 막간: (방향) 장터에 밀짚 띠 노점을 내 베아트리체 말고도 사는 사람을 찾는다. 〔노트만 → 3막〕
  - S2 2막: (방향) 칙령 뒤 칼 대신 장부로 외상을 받는 길을 배운다. 〔노트만 → 3막〕
  - S3 3막: (방향) 칙령의 날 광장의 구경꾼에게 밀짚 모자를 판다. 〔노트만 → 3막〕
  - S4 엔딩 뒤: (방향) 제 손으로 엮은 밀짚 모자를 파는 작은 가게를 베아트리체네 이웃에 낸다. 〔노트만 → 3막〕
- 한 번의 놀라움: 값을 받아 낸 뒤 그 손님에게 다음 띠도 판다 — 이긴 쪽이 단골을 놓지 않는다. 해냄 "다음 띠도 사 가겠다네요". 〔판〕
- 나오는 판: `data/commissions/variants/straw_credit.tres`

## fulvio
- 이름: 풀비오 — 「거리 악사 풀비오」 · 곁 의뢰인(날 목록 한 판, R13i2)
- 겉의 바람: 광장에서 부른 놀림 노래의 값을 구경꾼 앞에서 박수로 받는 것(`data/commissions/variants/busker_song.tres`). 〔판〕
- 속의 필요: 제 노래가 옳았다고 사람들이 손뼉으로 말해 주는 것 — 그에게는 이기는 것보다 박수가 셈이다(사연 "박수 없이 이기면 제 노래가 져요"). 〔판〕
- 장점이 곧 약점: 남을 웃기는 입. 놀림 노래가 그의 구경꾼을 모았고, 같은 노래가 결투장을 불렀다(사연 첫 문단). 〔판〕
- 바뀜의 궤적:
  - S0 1막: 9일차 `data/commissions/variants/busker_song.tres`(× 베아트리체 — 관중 앞에서 박수 둘). 돌려보내면 노래를 멈추지 않고 류트를 더 크게 켠다(거절 줄). 〔판〕
  - S1 막간: (방향) 의뢰소의 판을 노래로 지어 광장에서 부른다 — 의뢰소의 이름이 노래에 오른다. 〔노트만 → 3막〕
  - S2 2막: (방향) 칙령이 결투를 막자 광장에 칼 대신 노래 겨루기를 연다. 〔노트만 → 3막〕
  - S3 3막: (방향) 칙령의 날 구경꾼 앞에서 노래로 판을 연다. 〔노트만 → 3막〕
  - S4 엔딩 뒤: (방향) 광장의 노래에 의뢰소의 판들이 남는다. 〔노트만 → 3막〕
- 한 번의 놀라움: 이긴 뒤 놀린 사람을 기리는 소절을 노래 끝에 붙인다 — 해냄 "그 여자 칼솜씨를 기리는 소절". 〔판〕
- 나오는 판: `data/commissions/variants/busker_song.tres`
```

- 백틱은 판 경로만(플래그 0 — T425). S1~S4의 계획 표시는 규칙 갈래가 스토리 계획 번호를 잡지 않으려고 모두 〔노트만 → 3막〕(넘기는 것 ⑤).

## 확인 (verifier에게 한 명령씩)

이 세션의 메인(Fable)은 Godot 확인을 직접 돌리지 않는다 — 각 걸음을 verifier(Haiku) 한 번에 **한 명령**으로 맡기고 요약 줄만 받는다. 명령은 모두 `C:\godot\bravi-r02b`에서 전경. `PARTIAL`이면 verifier가 같은 명령을 다시(캐시에서 이어 감). 이 컴퓨터는 느려 `-Budget 300`. 맡기기 전에 다른 나무의 Godot가 도는지 `tests\wait_turn.ps1 -Status`로 본다(BACKLOG R13i-8).

**check 명령**: `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-r02b\tests\check.ps1 -Turn rules -Budget 300`

| # | 언제 | verifier에게 | 기대 요약 | 어긋나면 |
|---|---|---|---|---|
| ① | 작업 1~7 뒤 | check 명령 | 표 검사 OK · `import:` · `load:` OK · tests는 **걷기 골든을 견주는 줄만 FAIL**(R13i C2의 꼴 — 골든 셋과 T231 · T244) · 나머지 PASS(T633 · T626 · T551 · T530 · T337 · T404 · T262 · T490 · T157 · T192 · T588 · T598 · T599 · T623 · T627 · T572 · T621 · T622 · T77 · T167 · T198 · T422 · T423 · T425 · T238 · T136 · T78 · (아)) · storygold DIFF(3일차부터) · ui는 아래 ④의 허용 장만 DIFF · opponent · pattern 장 SAME(v3 — 작업 7이 `Full` 목록의 파일을 고쳐 전부 돈다, 아래 "① · ④는 Full" 점) | 다른 FAIL은 "걸리는 시험" 표의 마지막 칸 길. **의뢰 수나 상대별 목록을 박은 표가 실패하면 구현자를 한 번 더 불러 같은 꼴로 줄만 더하고 표 이름을 보고한다**(D5 마지막 문장 — 작업 8의 ⑤로 셈). 단언을 넓혀야 할 때만 멈춤. 그 밖에 길이 없으면 멈춤 |
| ② | ① 뒤 | check 명령에 `-Bots r13i2straw,r13gfair,r13i2crowd,r09idojoall`(v3 — D2: 새 걸음과 견줄 걸음을 한 check에) | `stat,` · `score,` · `flourish,` 줄 — 새 두 걸음 다 아는 손 100점 ≥ 30/60 · 평균 30~150초 · crowd는 feint 박수 판당 ≥ 1. 그리고 짝마다(`r13i2straw` 대 `r13gfair` · `r13i2crowd` 대 `r09idojoall`) **새 판의 100점 수 ≥ 견줄 판 · 평균 초 ≤ 견줄 판**. 메인은 네 걸음의 100점 수 · 평균 초를 보고서와 DECISIONS 5490 · 5491에 | 띠 밖 → W1 ① · ②, 견줌 미달 → W1 ④ |
| ③ | ② 뒤 | 골든 일곱 쓰기 — 메인이 먼저 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-r02b\tests\wait_turn.ps1 -Name rules -MaxWaitSec 0`을 **백그라운드로** 걸어 "TURN"을 받고, verifier에게 이름 `rules`와 R13i 계획 "골든" 절(286~296행)의 일곱 명령을 차례로 한 번에 넘긴다. 끝나면(실패해도) 메인이 `-Release` | 쓰기 전: 각 골든의 첫 차이가 **3일차 이후**(1 · 2일차 줄 같음), `story_walk_100`의 `walkday3d` 3 · 9일차 앞 셋이 "바뀌는 두 날" 표의 "새"와 같음 | 다르면 쓰지 않고 멈춤 — 무엇이 다른지 verifier가 첫 차이 줄을 돌려줌 |
| ④ | ③ 뒤 | check 명령에 `-Long` | tests 전부 PASS · storygold · storygold100 · storygold500 **same** · `walkpin` OVER 0 · 로그 `storygold100.log`의 `walkrelay,always,1-30,*` · `walkrelay,door,1-30,*` 모두 OK(새 `floor12_disarm` · `floor12_flourish` 포함) · 이벤트 골든 same · ui DIFF는 `counter-*`(문밖 손님이 바뀐 3 · 9일차 둘레) · `closing-*` · `select-*`(연습 목록에 새 판 둘)뿐, 새 장 `counter-r13i2-*` 둘은 처음 찍힘 | `duel-` · `settle-` · `title-` DIFF면 멈춤. `walkpin` UNDER면 작업 8 ① 뒤 ④를 다시 |

- `walkrelay` 줄은 요약에 오르지 않는다 — verifier가 요약 끝 `logs:` 줄의 폴더(`PARTIAL` 뒤라면 그 단계가 돈 check의 폴더)에서 `storygold100.log`를 `walkrelay,` · `walkday3d,` · `walkpin,`으로 걸러 세 묶음을 그대로 돌려준다. 메인은 `walkrelay,*,1-30,floor12_*` · `info_*` 넷의 값을 보고서에(기대는 D4).
- T627의 날마다 수는 tests 로그의 `INFO T627` 줄 — 3일차 4 · 9일차 8이어야 한다(R13i 실측과 같음).
- **① · ④는 Full**(v3 — tech 권고): 작업 7이 고치는 `tests/verify.ps1` · `tests/impact.psd1`이 `impact.psd1`의 `Full` 목록(24행)에 있어 ① · ④는 stats 층 · ui · opponent · pattern 장까지 전부 돈다. Budget 300인 이 PC에서는 `PARTIAL`이 여러 번 난다 — verifier 지시문에 "이 check는 Full이라 PARTIAL이 여러 번 나는 것이 정상, 같은 명령을 OK/FAIL이 날 때까지 다시"를 적는다.
- 새 장 둘(`counter-r13i2-straw` · `-crowd`)은 메인이 PNG를 읽지 않고 새 하위 에이전트(`sonnet`)에게 경로와 볼 것(말풍선 넘침 · 둘째 문단이 보이는가 · 이름 글이 "밀짚 장수 젬마" · "거리 악사 풀비오"이고 그림 자리에 색 도형이 서는가 — 남의 그림이 아닌가)을 주어 판정 줄만 받는다. 이 두 장은 R13i2b에서 그림이 들어가 다시 DIFF가 난다(그쪽의 허용 장).
- **커밋**(셋으로 나눔): 계획(검토 통과 뒤 메인) · 코드/데이터 — ④ OK 뒤에만 "R13i2: 새 판 둘 — straw_credit(3일차 · 무장 해제 2 × 베아트리체, 밀짚 장수 젬마) · busker_song(9일차 · 박수 둘 × 베아트리체, 거리 악사 풀비오) · 새 의뢰인 둘(guest, 그림은 R13i2b — NO_PORTRAIT) · floor12 문 · T633 · 표 · 골든 일곱(3일차부터 — 3 · 9일차 목록)" · 문서(아래 절).

## 문서 (메인, 코드 0줄)

- `docs/DECISIONS.md` 5489~5495(D1~D7, 잰 값으로 — 봇 수 · `walkrelay` 넷 · T627 3 · 9일차 · 되돌림을 했으면 그 값). 5490 · 5491에는 확인 ②의 견줌 — 새 걸음과 견줄 걸음(`r13gfair` · `r09idojoall`)의 100점 수 · 평균 초를 나란히(v3 — D2). 5489에 "베아트리체의 첫선 5 → 3일차(always) — 헛손질 경고는 `straw_credit` 사연"(v3 — D1).
- `docs/rules/commissions.md`: ① `DISARM` 줄(31행)의 무장 해제 판 목록에 `variants/straw_credit`(3일차 — 쉬운 첫선, 베아트리체 1단) ② `FLOURISH` 줄(40행) "판마다의 재주" 끝에 "박수 둘 판 `variants/busker_song`(9일차 — 그 판 재주 하나에 상한 둘, 위주 규칙 그대로)" ③ 164행 "못 닿은 것"의 끝 구절 "무장 해제 · 관중 앞에서의 쉬운 첫선은 R13i2"를 닫는 말로(12일차까지 둘 다 섬 — 문 `floor12_*`). `docs/rules/day-and-reputation.md`는 고칠 줄이 없으면 0.
- `docs/BACKLOG.md`: R13i-2 닫음(어디서 · 남은 것 — 30일 몫 3은 R13j · 뼈대), R13b-1의 남은 것(굴리엘모 판)을 R12c로(D6), R13i-1에 "`mh` 7 → 6 · `tb` 5 → 4(R13i2)" 한 구절, R13i-4 ①에 베아트리체 1~12일 넷 · 첫선 5 → 3일차(W3) · 풀비오의 부분 줄을 75에 둘지(W5).
- `docs/PROGRESS.md` 끝 · 보고서 `docs/reports/R13i2-easy-boards.md`(작업 0 ②의 번호 · ④의 스토리 나무 견줌 · 확인의 수 · 확인 ②의 짝 견줌 넷 줄) · `docs/HANDOFF.md` 규칙 갈래 문단(다음은 R13i2b(그림 — 아래 절), 그 뒤 R13j — 같은 번호 R13이라 `/clear` 자리 아님, 200k 규칙만) · 스토리 알림 블록에 아래 "넘기는 것"의 스토리 나무 줄.
- CLAUDE.md 요약 줄은 R13m이 묶어서(로드맵 6절) — 0줄.

## 위험

- **W1 봇이 띠 밖**: ① `r13i2straw`가 100점 < 30/60이면(베아트리체 1단의 헛손질이 받아넘김을 흐림) 데이터를 바꾸지 않고 멈춰 수를 보고 — 사용자에게 "상대 05 아고스티노(1단 · `PAIRED`에 `silvio_scale` 줄 · 첫 문단 귀띔 바꿈) / 무장 해제 수 1 / 3일차 대신 다른 자리" ② T337 ③이 베아트리체 1단에 기회인 받아넘김(여유 ≥ 0.5)이 없다고 하면 ①과 같은 물음 ③ `r13i2crowd`가 모자라면 D3 끝의 되돌림을 한 번(작업 8 ③), 그래도면 멈춤. 평균이 150초를 넘으면 자세 칸 7 · 3을 손대지 않고 멈춤(원칙 1 — 값 판). ④(v3 — D2) 띠 안이어도 짝 견줌(확인 ② — 새 판의 100점 수 ≥ 견줄 판 · 평균 초 ≤ 견줄 판)에 못 미치면 데이터를 손대지 않고 멈춰 네 걸음의 수를 보고 — 사용자에게 ①과 같은 물음(`straw_credit` 쪽) 또는 "D3 끝 되돌림 / 자세 칸"(`busker_song` 쪽)을 묻는다. "쉬운 첫선"이 기존 판보다 쉽지 않으면 E10의 몫을 채우지 못한 것이라 그대로 커밋하지 않는다.
- **W2 손셈과 실측이 다름**: 걸리는 시험 표의 "실측으로 닫음" 줄이 어긋나면 그 칸의 길(3 · 9일차 안의 차례만 — R13i D5 7 (가))을 한 번, 그래도면 멈춤. 다른 날의 목록은 건드리지 않는다(이 계획의 범위). `walkday3d`의 3 · 9일차 밖 앞 셋이 바뀌면 그 자체가 이상 — 멈춤.
- **W3 베아트리체가 1~12일에 넷**(3 · 5 · 9 · 12일차 앞 셋): 실패가 아니고 판 R18의 물음(R13i-4 ①에 더함 — R13m이 글로). 그녀의 **첫선이 5일차 `rival_milliner`에서 3일차 `straw_credit`로 당겨진다(always)**(v3 — D1) — 헛손질을 처음 가르치는 사연이 `rival_milliner`에서 `straw_credit`로 옮겨 가니(D2 사연 초안), 판 R18 물음에 "3일차에 처음 만난 베아트리체의 헛손질을 사연만으로 읽었는가"를 더한다. 함께 "3일차 무장 해제를 찌르기를 막은 뒤에 노리다 헛친 적이 있는가"도 적는다(검토 2회차 design 비차단 권고 — v3이 뺀 문장 "찌르기 뒤엔 쳐도 안 놓아요"가 손맛에 비었는지 거름, BACKLOG R13i-4 ①에 같이). 관중 앞에서를 다른 상대로 옮기면 앞 셋의 상대가 바뀌어 T406 · T588 · T192를 새로 세고 T541 · T542를 그 상대의 모든 단에 새로 봐야 한다 — 이 계획은 하지 않는다.
- **W4 그림이 늦으면 3 · 9일차에 색 도형**: R13i2 커밋부터 R13i2b 커밋까지 두 판의 의뢰인이 색 도형으로 선다(087 → 087b와 같은 틈). R13i2b가 R13j 앞에 끝나야 판 R18(R13m)이 그림으로 본다 — 몫 안에서 넘지 못한 사람은 `NO_PORTRAIT`에 남고 BACKLOG 한 줄(087b 2530 ④ 꼴), 판 R18 물음에 "그 사람은 도형"을 더한다. 판 · 일정 · 채점은 그림과 무관해 이 계획의 확인은 그대로다.
- **W5 박수 둘 판의 게으른 손 50점**: 박수 없이 이겨도 50(정산의 부분 줄) — 팁 문턱 70 아래라 쌍둥이 · 게으름 래칫(T582)에 안 걸린다. 75(박수 하나)는 해냄 줄이라 "한 번 간파"로도 보수 전액에 가깝다 — 판 R18이 거른다. 판 R18 물음에 "풀비오의 부분 줄(박수 하나)을 75 — 해냄 줄 — 에 둘지"를 미리 적는다(v3 — design 권고; 값은 그대로, 바꾸면 R13m 이후의 값 판).
- **W7 새 사람이 판 하나씩**(W6은 이 계획에서 R13i 계획의 W6을 가리켜 건넘): 2169("모든 이름이 판 셋 이상")에 못 닿는다 — 갈래 `guest`(문턱 1)로 시험은 지나고 INFO T424 줄만 남는다. 판을 더 줄지(되풀이 · 곁 이야기)는 스토리 갈래의 몫(넘기는 것). 이름을 직함만으로(`UNNAMED`) 두는 길은 사용자 답(① 나 — 새 사람 · 새 그림)과 어긋나 버렸다.

## 사용자 결정 필요

없음. v1의 물음 셋은 닫혔다:

- **① 새 판 둘의 의뢰인과 그림 — 사용자 답 나(2026-12-23 선택창)**: 새 사람 둘 + 새 그림. 이 판(v2)이 D1 의뢰인 · D2 · D3의 글 · D7 · 작업 5 · 6 ⑤ · "걸리는 시험"의 T77 · T167 · T198 · T422~T425 · T238 줄 · W4 · W7과 "R13i2b에 넘기는 것"을 고쳤다. 그림의 장 수는 R13i2b의 메인이 돌리기 전에 알린다(묻지 않음 — 어림은 그 절).
- **② 박수 둘의 꼴 — 메인이 닫음, 가**(`recipe {"feint": 2}`): HANDOFF · 로드맵 E10의 "그 판만의 재주 하나"와 같고 위주 규칙(T551 ②)을 건드리지 않는다. D3 그대로.
- **③ 3일차의 첫 무장 해제 — 메인이 닫음, 가(그대로)**: R13i 계획 W6(검토 3회 승인)이 "3일차의 `tb`를 새 쉬운 무장 해제로"를 이미 굳혔다. D5 · T262 ⑧ 예외 그대로.

## R13i2b에 넘기는 것 (그림 둘 — 다음 덧계획, 계획 파일은 그 planner가 씀)

- 본: 087b(`docs/plans/087b-relic-physician-portraits.md` · `docs/reports/087b-relic-physician-portraits.md`, 앞 예 085b · 083b)의 차례 — 스케치 견본(`docs/style/samples/087b-clients.html` 꼴, `docs/style/tools/bake026.ps1`로 `docs/style/generated/in/R13i2b-in-client-<id>.png`) · 판 S0(sonnet) → 생성 전 커밋(생성 감싸개가 깨끗한 git을 요구 — 087b 2457a) → 생성 → 굳은 확인(`docs/style/tools/clientmeasure.ps1` — 450×675 · T167 ③ 틀 · 눈썹 들림 2524) · 눈 확인(sonnet) → 판 S-D 띄움(막지 않음) → 넣기 → 판 S5(`tests\run_client_shots.ps1 -Shots`, playtester 창 — check.ps1은 의뢰인 찍기를 고르지 않는다) → `-Full`.
- **장 수**(메인이 첫 호출 전에 사용자에게 알린다 — 묻지 않음): 사람마다 1장 = **2장**, 다시 그리기 몫 2 → **몫 4**(087b 2520 꼴). 모델 `gpt-6.2-sol` · 추론 `high`를 호출마다. 몫 안에서 넘지 못한 사람은 `NO_PORTRAIT`에 남기고 BACKLOG 한 줄(W4).
- **생김새**(화풍 기준은 `docs/STYLE_BIBLE.md` 4절 "의뢰인" 문단 171행 · G8 511행과 `docs/style/STYLE_SPEC.md`의 의뢰인 "공통"(085b) — 통째로 읽지 않고 그 범위만. 프롬프트 본보기 여 `docs/style/prompts/085b-lucia.txt` · 남 `087b-taddeo.txt`. 색은 이 줄의 말이 아니라 기존 의뢰인 그림을 잰 값으로 고른다 — 085b 2449a. 성격은 표정 · 옷 하나 · 소품 하나, 칼 · 피 · 상처 · 붕대 없음, 허리 위):
  - **젬마**: 스물 안팎 · 작고 다부진 몸 · 볕에 그은 둥근 얼굴과 코 위 주근깨 · 쓰개 없이 귀 뒤로 넘긴 짧은 밀빛 머리 · 표정은 셈을 끝낸 사람의 다문 입과 곧은 눈 · 옷 = 연한 파랑 무명 원피스에 팔꿈치까지 걷은 크림 소매 · 소품 = 한쪽 팔뚝에 둥글게 감아 건 엮은 밀짚 띠 한 타래(틀 안 · 얼굴 상자 밖). 두지 않음: 밀짚 모자 · 넓은 챙(체칠리아의 밀짚 챙과 가른다) · 머릿수건(넬라) · 땋은 머리(아델레) · 모자 · 리본 · 깃털 · 핀(상대 베아트리체 · 클라라의 표지) · 가위 · 낫.
  - **풀비오**: 서른 안팎 · 키 크고 마른 사내 · 긴 얼굴에 크게 웃는 입 · 수염 없음 · 한쪽으로 처진 납작한 천 모자(깃털 · 방울 없음) · 옷 = 가슴 가운데 솔기로 갈린 두 빛 반반 저고리(따뜻한 빛 한쪽 · 크림 한쪽 — 오르솔라의 자두색, 가스파로 · 로렌초의 붉은 목수건 · 띠와 잰 값으로 가른다) · 소품 = 가슴 앞에 비스듬히 안은 작은 류트(목은 보는 쪽 아래로, 줄감개까지 틀 안). 두지 않음: 깃털 · 가면 · 반가면(피포) · 방울 달린 광대 모자 · 분칠 가발(레안드로) · 뾰족 턱수염(로렌초) · 칼 · 동전.
- **그림이 들어가면 고칠 줄**: ① 의뢰 두 파일 — `[ext_resource type="Texture2D" path="res://assets/art/clients/<id>.png" id="6_portrait"]` · `client_portrait = ExtResource("6_portrait")` · `load_steps` 7 → 8 ② `tests/counter_art_tests.gd` — `NO_PORTRAIT`에서 두 줄을 빼고 R13i2 주석 줄을 지움, `PORTRAITS`에 `"straw_credit.tres": "gemma.png"` · `"busker_song.tres": "fulvio.png"`, `NEW_THREE` 끝에 둘과 그 위 T167 ③ 주석 끝에 "R13i2b의 둘" ③ `assets/art/clients/gemma.png` · `fulvio.png` + `.import`(밉맵 끔 — `lucia.png.import` 꼴) ④ 원본 `docs/style/basis/client-gemma.png` · `client-fulvio.png` + `basis/README.md` 두 줄 ⑤ `assets/MANIFEST.md` 의뢰인 절 두 줄 · `docs/style/GENERATION.md` 절 · 프롬프트 `docs/style/prompts/R13i2b-<id>.txt` ⑥ 바이블 4절 "의뢰인" 문단 끝 한 줄 ⑦ 찍기 `tests/client_shots.gd` 두 줄 · `tests/run_client_shots.ps1` `$count` 26 → 28과 머리 주석(ASCII) ⑧ `tests/impact.psd1` — `clients` 규칙(41행)이 `assets/art/clients/*`를 이미 덮어(Ui `counter-` · `door-faces`) 줄 0이 기대, 새 파일 꼴이 안 덮이면 그때 한 줄. ui DIFF는 그 규칙의 장과 `counter-r13i2-*` 둘.
- **검토**: tech 하나(그림 · 도구 · 테스트만 — CLAUDE.md 11장). 판정 · 일정 · 사연 0줄.
- **이 컴퓨터의 사정 — 걸리지 않음**: `docs/style/generated/`는 git이 무시하는 로컬 출력(결정 189, `docs/style/tools/README.md` 42행)이라 스케치를 구우면 새로 생긴다. `docs/style/reference/`(사용자 스크린샷 — 느낌만)는 의뢰인 프롬프트의 입력이 아니다(087b 프롬프트의 "attached image"는 우리 스케치). 견줄 그림(`assets/art/clients/` · `docs/style/basis/client-*.png`)은 이 나무에 있다. 앞 계획의 잰 표(`%TEMP%\bravi-085b\task0.md` 따위)는 이 컴퓨터에 없을 수 있어 R13i2b 작업 0이 다시 잰다(시간만).
- **자리**: R13i2의 코드/데이터 커밋 뒤, R13j 앞(W4). 같은 번호 R13이라 `/clear` 자리 아님. 의뢰 두 파일 · `counter_art_tests.gd`는 R13i2가 만든 꼴 위에서 고친다.

## 다음 덧계획 · 스토리 나무에 넘기는 것

- **R13i2b**(그림 둘 — 바로 다음, planner부터): 위 절.
- **R13j**(편 고르기 — R13i2b 뒤, planner부터): 15~30일 한 날. 이 계획이 남긴 값 — 1~30일 무장 해제 1날 · 관중 앞에서 2날(always), `mh` 6 · `tb` 4. 짝 판을 깔 때 바꾼 날도 D5 2 · 2b · 3 · T627을 지킨다. T628~T629(로드맵 몫).
- **R13k**: `LAZY_EXEMPT` 12일차는 그대로 남겼다(12일차 안 건드림). 30일 몫 3(종류의 바닥 목표)을 무장 해제 · 관중 앞에서에도 올릴지는 새 판이 더 들어온 뒤(BACKLOG R13i-1).
- **R12c**: 굴리엘모 "버릇을 부르지 마라" 판(D6).
- **R13m**: 판 R18 물음 — 베아트리체 1~12일 넷 · 첫선 5 → 3일차의 헛손질을 사연만으로 읽었는가(W3) · 3 · 9일차의 새 얼굴 둘이 그림으로 서는가(W4 — R13i2b가 늦으면 도형) · 박수 하나로 해냄 — 풀비오의 부분 줄을 75에 둘지(W5).
- **스토리 나무**(HANDOFF 알림 블록에 메인이): "R13i2가 3 · 9일차의 한 칸씩을 바꿨다 — `day_03` `throw_bet` → `variants/straw_credit`(밀짚 장수 젬마), `day_09` `milliner_hold` → `variants/busker_song`(거리 악사 풀비오). 새 의뢰인 둘(id `gemma` · `fulvio`, 갈래 `guest`, 그림은 R13i2b — 그때까지 `NO_PORTRAIT`). 합칠 때: ① 그쪽 가지에 `day_03` · `day_09` 고침이 있으면 이쪽 칸 위에서 ② 표 — `PAIRED` `[busker_song, dojo_2]` · `T530_FILES` · T551 `R09I_RECIPES`(`claps` 칸) · T262 ⑧ 예외 · `ROW_COUNT` 228 · `NO_PORTRAIT`(그쪽의 106 · 111 · 116 줄과 합 — R13i2b 뒤면 `PORTRAITS` · `NEW_THREE` · 찍기 수) · `ASSIGNED` · 의뢰 트리 수 +2 · 베아트리체 상대별 목록 둘(T136 ⑥ 226 · 227행 · T78 162행) · `CHARACTERS` · `CHARACTER_KINDS` 두 줄은 행 수의 합으로(R08g-2) ③ `characters.md` — 목차 한 줄 · 끝의 새 머리 둘(그쪽 끝의 2막 열 칸 뒤로) · beatrice의 나오는 판 ④ 걷기 문 `floor12_*`는 1-30만 실패 — 그쪽 2막 판이 1~12일을 바꾸면 이 문이 본다 ⑤ 젬마 · 풀비오의 S1~S4는 〔노트만 → 3막〕 방향뿐이고 판 하나씩(2169 판 셋 미만 — INFO T424) — 스토리 갈래가 판을 더 주거나 S1 · S2를 제 계획 번호로 옮길 수 있다".

## 검토 대응

### 1회차(v2 → v3)

- **D1(design — 첫 만남의 헛손질)**: 받아들임. D2 사연 초안 둘째 문단에 "휘두르는 척이 섞이니 처음 내민 칼은 받지 마세요"(105 → 106자, 사연 201 → 202자, T572 낱말 자리 · 금지 낱말 다시 봄 — D2 그 줄들). D1 "상대가 둘 다 베아트리체인 까닭" 끝 항목 · "바뀌는 두 날"에 첫선 5 → 3일차(always) 한 줄, W3 · R13m · 문서 절(BACKLOG R13i-4 ① · DECISIONS 5489)에 판 R18 물음.
- **D2(design — "쉬움"을 재지 않음)**: 받아들임. 봇 걸음 표의 볼 것 · 그 아래 "견줌" 점 · 확인 ②(`-Bots r13i2straw,r13gfair,r13i2crowd,r09idojoall` — 견줄 두 이름은 `verify.ps1` 566 · 498행에 있음을 계획이 Grep) · W1 ④(못 미치면 데이터 그대로 멈춤) · 문서 절(DECISIONS 5490 · 5491 · 보고서). 새 봇 0.
- **T1(tech — T136 ⑥ · T78)**: 받아들임. 작업 6 ⑧ (가) T136 ⑥ 226 · 227행(`busker_song`은 `after_baker` 뒤, `straw_credit`은 `sister_hat_topple` 뒤, 메시지 끝 " · R13i2") · (나) T78 162행(142행 언급 지움), D5 전수 표 줄, "걸리는 시험" 표에 T136 · T78 두 줄(손셈), 확인 ①의 PASS 목록 · "어긋나면" 칸을 D5 마지막 문장과 맞춤(구현자 한 번 더 = 작업 8 ⑤, 넓힐 때만 멈춤).
- 비차단(tech — Full): 확인 ① 기대에 "opponent · pattern 장 SAME", 확인 절에 "① · ④는 Full — verifier 지시문에 적음" 점, 작업 7 ③에 "실익 없음 · 해롭지 않음".
- 비차단(tech — 찍기 본보기): 작업 7 ②를 `_counter_last_page`(`ui_shots.gd` 1428 · 1435~1444행) 본뜨기로.
- 비차단(design — W5): W5 · R13m · BACKLOG 줄에 "풀비오의 부분 줄을 75에 둘지".
