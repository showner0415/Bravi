# 계획 R13g: 단골의 기억 — 해내면 다음 이야기, 못 해내면 "지난번에는…" (이네스 사다리 1~3 · 에밀리오 · 클라라)

- 계획 번호: R13g (여섯째 묶음 "의뢰 재미"의 덧계획) · 버전: v2 · 2026-12-21
- 고침(v1 → v2, 검토 1회차 대응):
  - 사용자 답(2026-12-21): "이네스 사다리의 표"는 고칠 곳 없음 — 표 칸은 v1 그대로, 바뀐 것은 표 아래 줄에만.
  - design D1 · D2: 메인이 "사연 초안"(`ines_fair` 둘째 문단에 짧은 틈 감점 · 조준 자리, 새 판 둘의 반쯤 · 못 함 한마디가 구간을 다 덮게)을 통과 조건대로 고침(v1 안에서).
  - design 권고(자세): 받아들임 — `ines_topple` 자세 2 · 1로 시작, D9 물러설 자리에서 자세 단계를 뺌(D3 · D9 · 표 아래 줄).
  - tech T1: 작업 0 ⑦(Grep 한 번) · "1~30일 목록을 박은 테스트" 절(새 — 줄마다 표 · 고침 규칙 (가) (나)) · C2a #16 · C3 #6 · 확인 ④⑤의 기대 · D10.
  - tech T2: 7일차는 `noble_baker` 바로 뒤, 6일차는 `washer_ledger` 바로 뒤로 옮김(T157 ③ 귀족 · 넬라 셋째 안을 지키려고 — v1 자리는 그 단언도 깸), 8일차는 `first_blood_usurer` 바로 뒤로(편 판 `return_hatter`가 대련이라 2가와 이웃한 같은 틀이 됨 — v2에서 새로 봄) · T588 단언을 "날 파일의 닻 바로 뒤 + 창마다 앞 셋인 날 하루 이상 + 7일차 경로 표"로(사다리 표 아래 줄 · C2a #8 · C2b #2).
  - tech T3: (b) — 31일 뒤에도 다시 쓰이는 꼬리(`tail_2` · `tail_6` · `tail_7`)에서 사본이 같은 자리로 서는 것을 받아들임(D11 · 에밀리오 · 클라라 절 아래 줄 · 범위 밖 · T598 자리 단언 · 알림 ③ · R13i 넘김).
  - tech T4: 2~30일 손님 수 손셈(새 절 "하루 손님 셋") — 셋 미만은 11일차 하나(2), 있는 판 `legs_only`를 11일차 목록 끝에 더해 채움(D13 새 · C3 #3), 기억 플래그 경로의 불변식을 T588 · T599가 돌림(C2b #2 · C3 #5), W1 지움.
  - tech 권고: C1 #5 · C2a #13의 본뜰 자리를 고침.
- 개발 단계: CLAUDE.md 9장의 단계 밖 갈래(규칙 갈래 — 의뢰 재미 묶음). 어느 단계로도 넘어가지 않는다.
- 작업 나무: `C:\godot\bravi-r02b`, 가지 **`R13g-regulars`**(`R13f-first-touch` 9eeef02 위). **이 파일의 경로는 모두 이 나무 기준**(`C:\godot\bravi`가 아니다). 믿는 바탕: R13f 끝의 `-Full` OK `k1-a58e2fc`.
- **검토 앞에 메인이 "이네스 사다리의 표" 절을 그대로 사용자에게 보인다**(S3 답 5402 "두 갈래를 종합해 새로" — 로드맵 6절 R13g 줄). 고치라는 답이면 그 절부터 고친 뒤 검토.
- 근거:
  - 로드맵 `docs/plans/R13-commission-play-roadmap.md` — 32행(한눈에 R13g), E7 258~263행(데이터의 길 · 완벽 · 사본이냐 칸이냐 · 누구부터), E7a 265~284행(걸음 1~6 · 겹침의 합침 · 지킴의 셈 · 꼬리에 번지는 것 · 노트의 줄 · 노트 고침의 주인), 6절 316행(R13g 완료 기준 ①~⑤), 8절 351행(T 몫 — g는 T588 · T598~T600), 9절 364~367행(인물 노트 · 이네스 사다리 · 되풀이 사본 · 걷기 골든의 알릴 글), 10절 380 · 384 · 386 · 389행(T404 · T490 · T423/T425 · 골든), W8 · W9 400~401행.
  - 계획 R13e 162행(`throw_match`의 `moment_lines`를 지킴 · "지난번에는…"은 순간 줄이 아니라 판 · 사본의 글 · T593 표에 새 판), 계획 R13f 184행(T588은 R13g 몫 · `throw_match` · 사다리는 첫 닿음과 안 겹침, T596 `REAL_TOUCH_TABLE`은 빈 채 — R13k).
  - 굳은 사용자 결정(바꾸지 않음): S3 답 5402(이네스는 노트의 차례 + 개선안의 사다리를 엮은 새 사다리, 31일 뒤는 뼈대 몫) · 첫 방문(1일차 져 주기)은 지금 판 그대로(1단계 완료 기준) · 사연만으로 조건을 전부(5297 · T572) · 칸이 빈 판은 한 줄도 다르게 돌지 않음 · 새 그림 0(의뢰인은 그림 있는 사람).
  - 틀의 사실(이 계획이 Read · Grep으로 봄 — 2026-12-21, 이 나무):
    - 플래그의 길: `Commission`(`scripts/commission/commission.gd` 159~179행) — `sets_flags`(맡아 정산하면 결과와 상관없이) · `requires_flags` · `excluded_flags` · `success_flags`(충족도 > 팁 문턱 70). 하루 목록은 `DayData.for_flags`(`scripts/economy/day_data.gd` 13~23행)로 **먼저 거르고** 앞에서부터 손님 수만큼 온다 — 거른 판의 자리는 뒤 판이 잇는다. 정산의 플래그는 `DayState.finish_duel`(`scripts/economy/day_state.gd`) 862~873행. 돌려보냄은 플래그를 남기지 않는다(같은 판이 다음 목록에 다시 선다).
    - `throw_match`(01 바르톨로 · 져 주기): 플래그는 `excluded_flags = ["knot.fathers_sword"]` 하나, `moment_lines` 둘(FELL_GUARDING · FELL_ATTACKING). 1~14일 목록 전부와 16(tail_2) · 18 · 19 · 21 · 23 · 25 · 26 · 28(tail_7) · 30일 목록에 있다(R13a 실측 — 1~30에 6번 섬: 1 · 3 · 8 · 11 · 12 · 14). `tests/story_tables.gd` `RECURRING_STEPS` 첫 줄의 S0(done `knot.fathers_sword` · kept `sister_sword_kept`)이고 `throw_match_s1_late`가 그 `late_base`다 — **T426 `late_problems`(character_tests.gd 860행)가 late의 문 칸이 S0과 글자까지 같기를 요구**한다.
    - `sister_hat`(06 베아트리체 · 모자): `excluded_flags = ["knot.fathers_sword"]`, 1~30일에는 15 · 20(tail_6) · 22 · 24 · 27 · 29일 목록, 31일 뒤는 tail_1 · tail_3 · tail_6. `RECURRING_STEPS` 둘째 줄 S0. `STORY_PENDING`(T572)에 있다.
    - `first_blood`(에밀리오 × 01 · 첫 피) · `feather_cut`(클라라 × 01 · 모자): 플래그 0, `moment_lines` 있음(T593 `REAL_TABLE`). 1~30에 `first_blood` 8번 · `feather_cut` 7번 선다(R13a). 둘 다 `WEEK1`(T198) — 이 판의 `sets_flags`는 T198 ⑪ 셈 밖. `feather_cut`은 `STORY_PENDING`, `first_blood`는 아님. `first_blood`는 문 자리 `first_blood_pre_gown`(79일 뒤)의 `same_as`.
    - 같은 열쇠의 단위(T404 `chain_tests.gd` 446~595행 · T198 ② `stage6_tests.gd` 250~257행): 열쇠 = 조건 스크립트 + 부위 + 상대. **지금 `spar_condition` × 01은 `throw_match_s1_kept` 하나, `disarm_condition` × 01은 `sister_sword` 하나** — 이 계획의 새 판 둘이 각각 둘째 단위가 되어 짝 표 `PAIRED`(story_tables.gd 53~58행)에 두 줄이 는다(T404 한도 둘 — 꽉 참). 같은 판 사본은 `_same_duel_base`(chain_tests.gd 492~509행) · `_without_same_duel_copies`(stage6_tests.gd 184~204행)가 S0과 한 단위로 친다 — 지금은 `RECURRING_STEPS` · `DOOR_SLOTS`만 읽는다.
    - T198 ⑪(`stage6_tests.gd` 408~419행): `WEEK1` 밖 판의 새 `sets_flags`(chain · knot 빼고)가 **둘 이하** — 지금 `clara_mask_done` · `draper_silk_done` 둘로 꽉 차 있다.
    - 바르톨로의 단(`data/opponents/opponent_01.tres` tiers의 `from_day` 4 · 5 · 6 · 7 · 9 · 11 · 38): 1단 1~3일 · 2단 4 · 3단 5 · 4단 6 · 5단 7~8 · 6단 9~10 · 7단 11~37(봇 `father4`가 37일차 `sister_sword`를 `-Tier 7`로 돈다 — `tests/verify.ps1` 267행).
    - 데이터 표(새 판마다 줄): 그림 `tests/counter_art_tests.gd`(13~38행 표) · 무대 `tests/stage_tests.gd`(16~42행 표) · 베아트리체를 거는 의뢰 `tests/sixth_opponent_tests.gd` 226~227행(글자 그대로의 목록) · 짧은 틈 무장 해제 `tests/disarm_tests.gd` 978행 `T530_FILES`(무장 해제 판은 `short_penalty` 10 · `short_penalty_max` 25 · `graze_penalty` 0) · 순간 줄 `tests/moment_tests.gd` 37행 `REAL_TABLE` · 쌍둥이 `tests/twin_alarm_tests.gd` 16~37행 `LAZY_A_PERFECT` · `LAZY_B_PERFECT`(래칫) · 대본 채점 `tests/score_script_tests.gd` 18행 `ROW_COUNT` 220 · 곡 `tests/audio_tests.gd` 1347~1370행(새 판 · 사본은 `duel_music` 빈 칸이면 0줄).
    - T572 낱말(`tests/story_words_tests.gd` 133~145행): 대련 = 수("세 번") · 무너뜨림("무너뜨" · "넘어뜨" · "쓰러뜨") · 피 낱말("피는" 등) 또는 "스치기만", 무장 해제 = 칼 떨굼 `DROP_WORDS`("떨어뜨" · "쳐내" · "쳐 내" · "놓치" — **"떨궈"는 안 든다**) · 수("두 번") · "받아넘" · 피 낱말. `STORY_PENDING`(19~27행)의 판은 지금 걸려야 하고 A 판(`T530_FILES` 등)은 들 수 없다.
    - 걷기(`tests/story_walk.gd`): 손 `always`는 판마다 100점(`WIN_SCORE`), `half`는 90 · 0을 번갈아, `fail`은 0 — `DayState.finish_duel`을 그대로 부르니 새 플래그 칸도 걷기에 그대로 선다.

## 목표와 범위

**확인할 결과**

1. **해내면 같은 부탁은 다시 안 온다**: 이네스의 `throw_match` · `sister_hat`, 에밀리오의 `first_blood`, 클라라의 `feather_cut`은 한 번 맡아 정산하면(결과와 상관없이) 같은 사연으로 다시 서지 않고, 그 자리는 그 사람의 다음 이야기(이네스 사다리의 다음 걸음 · 에밀리오의 `draper_apron` · 클라라의 `milliner_hold` 등 있는 판)나 다른 손님이 잇는다.
2. **못 해냈거나 들켰을 때만 "지난번에는…"**: 이네스는 져 주기를 못 해내거나 들키면 2나(정정당당하게 — 새 판), 에밀리오 · 클라라는 같은 판 사본(첫 문단만 "지난번…")이 **한 번** 더 선다. 해냄은 그 사본을 거르고, 돌려보냄은 지금처럼 같은 판이 다시 선다(플래그 없음).
3. **이네스 사다리 1~3**("이네스 사다리의 표" 절): 1 몰래 져 주기 → 2가 몰래 세 번 넘어뜨리기 / 2나 정정당당하게 칼만 → 3 모자 떨구기(첫 문장이 2가 · 2나를 되받는 사본 둘). 4(아버지 칼)는 그대로, 5 · 6은 뼈대 몫(알림).
4. **완벽 갈래**: 새 칸 `Commission.perfect_flags`(충족도 100 — 가산이 있는 판은 가산까지 — 에서만 남음). `throw_match`를 100점으로 해내면 2가가 "정말 제 힘으로 이긴 줄 알고 술집마다 자랑이에요"로 시작하는 사본으로 선다.
5. **칸이 빈 판은 같음**: `perfect_flags`가 빈 판은 정산의 결과 사전 · 플래그가 글자까지 같다(C1 뒤 골든 전부 그대로).
6. **같은 사연 30일에 둘까지**: 걷기의 해냄 손 · 못 함 손 경로에서 이네스 · 클라라 · 에밀리오의 같은 사연(같은 판 파일)이 1~30일에 두 번 넘게 서지 않는다(T588 · T599가 플래그로, `-Long` 걷기가 날로 본다).
7. **새 짝의 손**: 이네스 2가(01 × 대련) · 2나(01 × 무장 해제 2)는 대본 채점 줄에서 아는 손 100 · 게으른 손 100 아님, 봇 60판에서 아는 손 100점 ≥ 30/60 · 평균 30~150초(그 창의 마지막 날 단으로).
8. **기억이 카운터를 비우지 않는다**(v2 — tech T4): 1일차 셋을 다 맡은 손(가장 흔한 손)도 2~30일 날마다 손님 셋 이상(별 1~5 모두), 그 경로에서도 같은 의뢰인 둘 없음 · 6일차 넬라 · 7일차 귀족 셋째 안 · 날 띠마다 기존 테스트가 보는 불변식("하루 손님 셋" 절). 모자란 날은 새 판 없이 있는 판으로 채운다.

**범위 밖**: 31일 뒤의 날 · 꼬리 재배치와 사본(걸음 5 · 6, 31일 뒤 머리 날 목록의 기억 사본 — 1~30일 꼬리가 31일 뒤에 다시 쓰여 거기 서는 사본은 D11, `first_blood_pre_gown` · `throw_match_s1_late`의 글 — 뼈대 몫, 알림만), 돌려보낸 손의 되풀이 줄이기(이네스 같은 사연 둘까지의 "1일차 + 돌려보낸 손의 한 번" — R13i), 1~30일 날 목록의 재배치(R13i — 이 계획은 판을 끼워 넣기만), 진짜 판의 가산 · 첫 닿음(R13k), `feather_cut` · `sister_hat` 사연의 T572 빚(R13k — 사본은 S0과 함께 `STORY_PENDING`), 클라라 · 에밀리오의 완벽 갈래(이네스만), 새 그림 · 새 소리.

## 이네스 사다리의 표 (메인이 검토 앞에 이 절을 그대로 사용자에게 보인다)

몰래 → 들킴 → 터놓음 한 줄(로드맵 E7a — 인물 노트의 "몰래 지키는 손"과 개선안의 사다리를 엮음). 1일차 져 주기는 지금 판 그대로다. 플래그는 맡음(`_taken` — 결과와 상관없이) · 해냄(`_kept` — 충족도 > 70) · 완벽(`_perfect` — 100). **돌려보내면 플래그가 안 남아 같은 판이 다음 목록에 다시 선다**(지금처럼 — 그 걸음의 창이 끝나면 그만).

| 걸음 | 날 | 판 id | 상대 | 조건 타입 | 서는 문(요구 / 거름) | 맡은 뒤 다음에 서는 것 | 사연의 한 줄 요지 |
|---|---|---|---|---|---|---|---|
| 1 몰래 져 주기 | 1일차(맡을 때까지 지금 자리 그대로 — 1~14 · 16 · 18 · 19 · 21 · 23 · 25 · 26 · 28 · 30일 목록) | `throw_match`(있는 판 — 플래그 칸만 더함) | 01 바르톨로 | 져 주기 `THROW_UNDETECTED` | 요구 없음 / 거름 `knot.fathers_sword` · `ines.throw_taken` | 해냄 → **2가**(100점이면 2가′) · 못 해냄 · 들킴 → **2나** · 맡았으면 `throw_match`는 다시 안 옴 | (지금 글 그대로) "한 번만 이기면 이 결투질을 그만둘 거예요. 봐줬다는 걸 모르게, 제대로 싸우다 진 것처럼 져 주세요" |
| 2가 몰래 세 번 넘어뜨리기 | **7~9일차** | `ines_topple`(새) | 01 바르톨로 | 대련 `SPAR` — 넘어뜨리기 3, 자세 3 · 1 | 요구 `ines.throw_kept` / 거름 `ines.throw_perfect` · `ines.topple_taken` | 해냄 → **3가** · 못 해냄 → **3**(지금 그대로) | "그날 이기고 나서 오라버니가 더 설치고 다녀요. 다치지 않게, 피는 보지 말고 세 번만 넘어뜨려 주세요. 제가 보낸 건 모르게요" |
| 2가′ (완벽 갈래) | 7~9일차 | `ines_topple_proud`(새 — 2가의 같은 판 사본, 첫 문단만 다름) | 01 | 2가와 같음(보수 · 자세 · 조건 그대로) | 요구 `ines.throw_perfect` / 거름 `ines.topple_taken` | 2가와 같음 | "오라버니가 정말 제 힘으로 이긴 줄 알고 술집마다 자랑이에요. (뒤는 2가와 같음)" |
| 2나 정정당당하게, 칼만 | 4~7일차 | `ines_fair`(새) | 01 바르톨로 | 무장 해제 `DISARM` — 2번 | 요구 `ines.throw_taken` / 거름 `ines.throw_kept` · `ines.fair_taken` | 해냄 → **3나** · 못 해냄 → **3**(지금 그대로) | "지난번 일로 오라버니가 더 성을 내요 — 봐준 거냐고, 날 놀리는 거냐고요. 이번엔 정정당당하게, 피는 보지 말고 칼만 두 번 떨어뜨려 주세요" |
| 3 모자 떨구기 | 15 · 20 · 22 · 24 · 27 · 29일차 목록(지금 자리) | `sister_hat`(있는 판 — 플래그 칸만 더함) | 06 베아트리체 | 지정 부위 모자 | 거름 `knot.fathers_sword` · `ines.topple_kept` · `ines.fair_kept` · `ines.hat_taken` | 맡으면(결과와 상관없이) 다시 안 옴 → **4**(17일차부터 아버지 칼 — 그대로) | (지금 글 그대로) "오라버니가 모자 가게 베아트리체에게 또 외상을 졌어요… 그 여자 모자만 떨어뜨려 주세요" |
| 3가 (2가를 해낸 손) | 3과 같은 날 | `sister_hat_topple`(새 — 3의 같은 판 사본, 첫 문장만 다름) | 06 | 3과 같음 | 요구 `ines.topple_kept` / 거름 `knot.fathers_sword` · `ines.hat_taken` | 3과 같음 | "세 번이나 넘어지고도 오라버니가 모자 가게 베아트리체에게 또 외상을 졌어요. (뒤는 3과 같음)" |
| 3나 (2나를 해낸 손) | 3과 같은 날 | `sister_hat_fair`(새 — 3의 같은 판 사본, 첫 문장만 다름) | 06 | 3과 같음 | 요구 `ines.fair_kept` / 거름 `knot.fathers_sword` · `ines.hat_taken` · `ines.topple_kept` | 3과 같음 | "칼을 떨군 뒤로 칼 대신 외상 자랑이더니, 오라버니가 모자 가게 베아트리체에게 또 외상을 졌어요. (뒤는 3과 같음)" |
| 4 아버지 칼 → 매듭 | 17 · 24 · 30 → 37일차 | `fathers_sword_1~3` · `sister_sword` | — | — | — | (안 고침) | (안 고침) |
| 5 터놓고 | 38일차~ | `throw_match_s1_kept` · `_failed`(있는 판) | 01 | 해냄 대련 3 / 못 함 져 주기 | (안 고침) | — | **뼈대 몫**(알림 ①): 해냄 사본 첫 문단이 2가를 되받게("그때 몰래 넘어뜨린 것도 이제 오라버니가 알아요") |
| 6 오라버니가 직접 | 2막 | (뼈대가 정함) | — | 받아 주기 또는 대련 | — | — | **뼈대 몫**(알림 ②): "누이가 다 말해 줬소. 내 칼이 진짜인지 끝까지 받아 보시오" |

갈림을 한눈에(1~30일):

```
1일차 throw_match ─ 돌려보냄 ─→ 다음 목록에 throw_match 다시(지금 자리 그대로 — 줄이기는 R13i)
                 ├ 100점 ───→ 7~9일차 2가′ ─┬ 해냄 ─→ 15일차~ 3가
                 ├ 해냄 ────→ 7~9일차 2가  ─┴ 못 함 ─→ 15일차~ 3
                 └ 못 함·들킴 → 4~7일차 2나 ─┬ 해냄 ─→ 15일차~ 3나
                                             └ 못 함 ─→ 15일차~ 3
(2가 · 2나를 돌려보내 창이 지났으면 15일차~ 3 그대로 — 해낸 일만 되받는다)
3 · 3가 · 3나는 한 번 맡으면 끝 → 17일차 아버지 칼 연계(그대로)
```

- **로드맵 E7a와 다른 곳 하나**: 2가의 창을 6~9일차에서 **7~9일차**로 줄였다 — 6일차는 편 고르기(`pair_hatter` · `pair_baker`) 날이고 제빵사 편이 같은 대련(넘어뜨리기 3)이라, 하루 앞 셋에 대련 둘이 서는 날을 피한다(되돌리기 쉬움 — 목록 한 줄).
- **2가 · 2나는 그날 목록의 앞쪽**에 선다 — 앞 셋을 맡는 손도 만나게. 3 · 3가 · 3나와 에밀리오 · 클라라의 사본은 원래 판이 서던 자리를 그대로 잇는다.
  - **(v2 — tech T2) 날마다의 닻**: 4 · 5 · 9일차는 첫 판 바로 뒤(둘째 자리), **6일차는 `washer_ledger` 바로 뒤, 7일차는 `noble_baker` 바로 뒤, 8일차는 `first_blood_usurer` 바로 뒤**(8일차의 편 판 `return_hatter`가 대련이라 2가가 그 곁에 서면 이웃한 같은 틀 · 앞 셋에 대련 둘 — week2 ⑥의 규칙). 7일차의 첫 판 `after_hatter`(`sided_hatter` 요구) · 둘째 `after_baker`(`sided_baker` 요구)는 편에 따라 걸러지므로 "둘째 자리"가 경로마다 달라지고, v1 자리(첫 판 바로 뒤)는 기존 단언 T157 ③(6일차 넬라 · 7일차 귀족이 거른 목록의 셋째 안 — `week_tests.gd` 168 · 171행)을 기억 플래그 경로에서 깼다. 닻을 그 둘 뒤로 두면 귀족 · 넬라는 v1 전과 같은 자리를 지킨다.
  - 앞 셋을 맡는 손이 만나는지(1일차 셋을 다 맡은 경로 — C3 뒤): 2나는 4 · 5일차에 언제나 둘째(첫 판 `spar` · `court_beehive`는 거르는 칸이 없다), 6일차는 편 · 토마소 · 대련 갈래에 따라 둘째~넷째, 7일차는 편 없음 둘째 · 편 있음 셋째. 2가는 7일차 편 없음 둘째 · 편 있음 셋째, 8일차 편 없음 셋째 · 편 있음 넷째, 9일차 언제나 둘째(첫 판 `proxy_challenge`는 거르는 칸이 없다). 그래서 창마다 앞 셋인 날이 하루 이상이다(T588 ⑤가 박음).
  - **(v2 — design 권고) 2가의 자세는 2 · 1로 시작**한다 — 38일차 거울 `throw_match_s1_kept`의 2 · 1보다 7~9일차가 두꺼우면 난이도의 길(뒤 날일수록 빡빡)과 거꾸로다. 위 표 2가 칸의 "자세 3 · 1"은 사용자가 본 v1 글 그대로 두고 이 줄이 앞선다(사용자 결정 필요 ④ — 알림).
- **완벽 갈래는 첫 문단만**: 2가′는 보수 · 자세 · 조건이 2가와 같은 사본이다(T404 · T198이 한 단위로 센다). 로드맵 E7의 "보수가 큰 부탁 · 사람을 데려옴"은 이 사다리에서 쓰지 않는다 — E7a 표가 "첫 문장이 갈림"으로 정했다.
- **2나의 첫 문장**은 들킴(반쯤 점수 — "봐준 거냐")과 이겨 버림(0점 — "날 놀리는 거냐") 둘 다를 받는다. E7a의 "지난번엔 오라버니가 눈치챘어요"는 이겨 버린 손에 맞지 않아서다.
- **같은 손의 거울**: 2가(몰래 넘어뜨림 — 오라버니가 모름)와 5의 해냄(같은 넘어뜨리기 — 오라버니가 앎)은 같은 조건이다. 30일쯤 떨어져 뜻이 뒤집히는 것이 이 인물의 바뀜이라 둘 다 둔다(E7a "겹침의 처리").
- **T404**: 01 × 대련은 `throw_match_s1_kept` + 2가, 01 × 무장 해제는 `sister_sword` + 2나 — 둘 다 한도 둘로 꽉 찬다. R13b · R13i · R13j · 뼈대의 2막 판은 바르톨로에게 대련 · 무장 해제를 더 놓지 못한다.

## 에밀리오 · 클라라의 기억 (로드맵 E7 "v1 그대로" — 있는 판을 당기고 사이를 메움)

있는 S1 사본은 문이 1~30일에 서지 않아 당기지 않는다(`draper_apron_s1_*`는 이미 19일차 `draper_silk`로 갈림 · `clara_mask*`의 문 `knot.carnival`은 30일차). 그래서 첫날 판 둘에 맡음 · 해냄 플래그를 달고, 못 해낸 손에게만 "지난번…" 사본이 한 번 선다. 해낸 손의 다음 이야기는 있는 판(에밀리오 `draper_apron`(16일차~) · `draper_silk`(19일차) / 클라라 `milliner_hold` · `rival_milliner`)이 맡는다.

| 판 id | 상대 · 조건 | 서는 문(요구 / 거름) | 남기는 것 | 사연의 첫 문장(뒤는 S0 그대로) |
|---|---|---|---|---|
| `first_blood`(있는 판 — 플래그 칸만) | 01 · 첫 피 | — / `emilio.first_taken` | 맡음 `emilio.first_taken` · 해냄 `emilio.first_kept` | (그대로) "바르톨로 그 작자가 장터 한복판에서 내 이름을 더럽혔소." |
| `first_blood_again`(새 — 같은 판 사본) | 같음 | `emilio.first_taken` / `emilio.first_kept` · `emilio.first_again` | 맡음 `emilio.first_again` · 해냄 `emilio.first_kept` | "지난번 일은 셈이 맞지 않았소. 바르톨로 그 작자는 장터에서 더 떠들고 다니오." |
| `feather_cut`(있는 판 — 플래그 칸만) | 01 · 모자(깃털) | — / `clara.feather_taken` | 맡음 `clara.feather_taken` · 해냄 `clara.feather_kept` | (그대로) "바르톨로가 쓰고 다니는 그 모자, 값도 안 치르고 가져간 제 물건이에요." |
| `feather_cut_again`(새 — 같은 판 사본) | 같음 | `clara.feather_taken` / `clara.feather_kept` · `clara.feather_again` | 맡음 `clara.feather_again` · 해냄 `clara.feather_kept` | "지난번 일로 제가 곤란해졌어요. 바르톨로는 값도 안 치른 제 모자를 아직도 쓰고 다녀요." |

- 사본은 1일차를 뺀 **1~30일에 서는 목록**(일정의 2~30번째 자리 — `day_02`~`day_30` 머리 날 파일과 꼬리 `tail_2`(16) · `tail_6`(20) · `tail_7`(28))에서 S0이 있는 목록마다 S0 바로 뒤에 선다. 31일 뒤 **머리 날** 목록에는 사본을 두지 않는다(뼈대 몫 — 알림 ③). 다만 꼬리 `tail_2` · `tail_6` · `tail_7`은 31일 뒤에도 다시 쓰이므로(`data/day_schedule.tres`의 `days` — tech 1회차 셈 2 · 3 · 4번) 그 날에도 같은 자리에 선다 — 문이 같으니 뜻이 맞고, `*_again`은 한 번 맡으면 끝난다(D11 v2).
- `first_blood`는 1일차 기본 판(R13f "첫날과 첫선" ①)이라 첫 닿음 · 가산이 없다. 사본도 칸 0 — T596 `REAL_TOUCH_TABLE`은 빈 채.

## 설계 결정 (결정 번호는 초안 — 작업 0이 빈 자리를 다시 본다)

번호: `docs/DECISIONS.md` 끝은 5435(R13f). **5436~5449는 판 R17의 답 자리로 비운다**(물음 R17-1~R17-11 열하나 + 여유 셋 — `docs/HANDOFF_BOARDS.md` 472~496행). 이 계획은 **5450~5462**(v2에 D13 하나 더함). 테스트는 로드맵 8절 몫대로 **T588 · T598 · T599 · T600**(두 나무 0줄 — 작업 0이 다시 Grep).

- **D1 `perfect_flags` 칸**(결정 5450): `Commission`에 `@export var perfect_flags := PackedStringArray()`(168행 `success_flags` 바로 뒤). `DayState.finish_duel`은 `success_flags`를 얹은 뒤(871행 다음) **충족도가 100이고, 판에 뜻(`intent`)이 있으면 `result["intent_state"] == "done"`일 때만** `perfect_flags`를 얹는다(이미 있는 플래그는 다시 안 넣음 — 같은 꼴). 문턱 100은 `DayState`의 상수 하나(`PERFECT_SCORE := 100`). 칸이 비면 결과 사전 · 플래그가 글자까지 같다. 저장에 새 칸 0(플래그 배열에 든다). `TaleLine._makes_flag`(`tale_line.gd` 432~440행)는 `perfect_flags`도 만드는 길로 센다(주석의 "두 길" → "세 길"). T425의 `_entry_of`(`character_tests.gd` 88~97행)도 `perfect_flags`를 읽는다. 되돌리기 쉬움(칸 하나 · 줄 넷).
- **D2 기억 플래그의 꼴**(5451): `<인물 id>.<판 낱말>_<taken|kept|perfect|again>` — 인물 id는 `tests/story_tables.gd` `CHARACTER_KINDS`의 열쇠(`ines` · `emilio` · `clara`). 이 계획의 플래그 열넷: `ines.throw_taken` · `ines.throw_kept` · `ines.throw_perfect` · `ines.topple_taken` · `ines.topple_kept` · `ines.fair_taken` · `ines.fair_kept` · `ines.hat_taken` · `emilio.first_taken` · `emilio.first_kept` · `emilio.first_again` · `clara.feather_taken` · `clara.feather_kept` · `clara.feather_again`. **T198 ⑪은 머리가 인물 id인 플래그를 셈 밖에 둔다**(⑪은 2주차 묶음 "새 플래그 둘"의 잣대 — 기억 플래그는 그 묶음의 이야기 플래그가 아니다). 장 · 소식은 이 플래그를 읽지 않는다.
- **D3 이네스 사다리 1~3**(5452): "이네스 사다리의 표" 그대로. 2가 창 7~9일차(편 고르기 날 6을 피함), 2나 4~7일차, 3은 지금 자리. 새 판 둘의 값: `ines_topple` — `spar_condition`(`topples_needed` 3 · `partial_scores` (0, 25, 50) · `wound_score` 0 · `hold_hint`는 `pair_baker` 꼴로 "오라버니를 베지 마세요"), 자세 2 · 1(v2 — design 권고, 사다리 표 아래 줄), 보수 35 · 팁 20, 평판 `{"accept": 0, "success": 3, "fail": -1, "win": 1}`, 흥정 별 4, 무대 `court`, 그림 `ines.png`, 곡 빈 칸. `ines_fair` — `disarm_condition`(`disarms_needed` 2 · `min_margin` 0.5 · `hit_penalty` 40 · `graze_penalty` 0 · `short_penalty` 10 · `short_penalty_max` 25 · `partial_scores` (0, 30)), 자세 칸 없음(`sister_sword`처럼 상대 기본), 보수 35 · 팁 20, 평판은 `sister_sword`의 값, 흥정 별 4, 무대 `piazza`(정정당당하게 — 사람들 앞), 그림 `ines.png`, 곡 빈 칸. 둘 다 순간 줄 하나씩(D7).
- **D4 `throw_match` · `throw_match_s1_late`의 거름**(5453): `throw_match` — `sets_flags ["ines.throw_taken"]` · `success_flags ["ines.throw_kept"]` · `perfect_flags ["ines.throw_perfect"]` · `excluded_flags ["knot.fathers_sword", "ines.throw_taken"]`(이 차례). `moment_lines` · 사연 · 값은 그대로(R13e). **`throw_match_s1_late`의 `excluded_flags`도 글자까지 같게**(T426 `late_problems` ① — 79일차 뒤 막간 꼬리에서 맡은 손에게 late 사본도 안 선다. 로드맵 E7a의 "작업 0이 고른다"는 T426이 정해 준다). `sister_hat` — `sets_flags ["ines.hat_taken"]` · `excluded_flags ["knot.fathers_sword", "ines.topple_kept", "ines.fair_kept", "ines.hat_taken"]`. 두 판 모두 `RECURRING_STEPS`의 S0으로 T426 ①(done · kept 경우의 표)을 그대로 지난다.
- **D5 기억 사본**(5454): 첫 문단(사본마다 첫 문장)만 다른 **같은 판 사본** 다섯 — `ines_topple_proud`(2가), `sister_hat_topple` · `sister_hat_fair`(3), `first_blood_again`, `feather_cut_again`. 표 `tests/story_tables.gd`에 새 상수 `RECALL_COPIES`(줄마다 `{"copy", "base", "decision"}`)를 두고:
  - 판 값(조건 · 자세 · 모자 · 상대 · 무대 · 보수 · 팁 · 평판 · 흥정 별 · 곡 · 그림 · 의뢰인 이름) · 한마디 여섯(해냄 · 반쯤 · 못 함 · 거절 · 흥정 둘) · `moment_lines` · `success_flags`가 S0과 같고, **사연의 둘째 문단이 S0과 글자까지 같고 첫 문단은 다르다**.
  - 문: 사본은 요구 플래그 하나를 가지고, 사본과 S0(그리고 같은 S0의 다른 사본)은 그 판들의 문 칸에 나오는 플래그의 모든 조합에서 **둘 이상 함께 서지 않는다**.
  - 자리: 1~30일 목록(일정 2~30번째 자리)에서 S0 묶음(S0 + 그 `RECURRING_STEPS`의 kept · failed + 앞선 사본) 바로 뒤에 잇고, S0이 있는 그 목록에는 빠짐없이 둔다. S0이 없는 목록에는 두지 않는다(`ines_topple_proud`의 S0은 `ines_topple`). **사본이 든 날 파일은 1~30일 자리에 서는 파일뿐**이고, 그 파일이 31일 뒤 자리에 다시 쓰이면(지금 `tail_2` · `tail_6` · `tail_7`) 거기서도 같은 파일이라 같은 자리다(v2 — tech T3 (b), D11).
  - T404 `_same_duel_base` · T198 `_without_same_duel_copies`가 이 표를 읽어 사본을 S0과 한 단위로 센다. T572: 사본은 S0이 `STORY_PENDING`이면 함께 든다(`sister_hat_*` · `feather_cut_again`), 아니면 지나야 한다.
  - 사본의 맡음 플래그: "지난번…" 사본(`*_again`)은 제 플래그(`*_again`)를 남겨 한 번만 선다. 사다리를 되받는 사본(`ines_topple_proud` · `sister_hat_*`)은 S0과 같은 `sets_flags`를 가진다(어느 갈래로 맡아도 그 걸음은 끝).
  - 사본이 열을 넘으면 첫 문장 칸(로드맵 E7 가칭 `recall_lines`)으로 바꿀지 다시 본다 — 지금 다섯.
- **D6 에밀리오 · 클라라**(5455): "에밀리오 · 클라라의 기억" 표 그대로. `first_blood` · `feather_cut`은 `WEEK1`이라 새 `sets_flags`가 T198 ⑪에 안 걸린다. `first_blood_pre_gown`(79일 뒤 문 자리의 before)은 고치지 않는다 — T426 ⑧이 그 `excluded_flags`를 문 하나로 박는다(맡은 손에게 79일 뒤 같은 사연이 한 번 설 수 있음 — 알림 ④).
- **D7 순간 줄**(5456): 새 판 둘에 한 줄씩(56자 · 두 줄 · 돈 말 없음 — T593), 사본은 S0의 줄을 그대로. `ines_topple` UNTOUCHED(`count` 3, SUCCESS): "오라버니 칼이 한 번도 안 닿았대요. 그래서 발이 미끄러졌다고 우겨요." · `ines_fair` PARRIED(SUCCESS): "받아넘기자마자 칼이 날아갔대요. 오라버니가 이번엔 할 말이 없대요." T593 `REAL_TABLE`은 넷 → 아홉(`feather_cut` · `feather_cut_again` · `first_blood` · `first_blood_again` · `first_blood_pre_gown` · `ines_fair` · `ines_topple` · `ines_topple_proud` · `throw_match`). `throw_match`의 줄 둘은 그대로. 판 R17-4의 답이 "아무 손에나 하는 말"이면 R13r이 이 두 줄도 함께 본다(막지 않음).
- **D8 T404 짝 두 줄**(5457): `PAIRED`에 `[["ines_topple.tres", "throw_match_s1_kept.tres"], 5457]` · `[["ines_fair.tres", "sister_sword.tres"], 5457]`. 같은 조건 · 상대를 둘 가진 까닭은 D3(같은 손의 거울 · 정정당당하게의 첫선).
- **D9 봇 문과 물러설 자리**(5458 — W9): 판마다 60판, **그 창의 마지막 날 단**으로(2가 9일차 = 6단, 2나 7일차 = 5단). 문: 아는 손 100점 ≥ 30/60 · 평균 30~150초. 못 넘으면 차례로(메인이 대신 고름, 한 걸음마다 봇 다시): ① 수를 하나 줄임(2가 넘어뜨리기 3 → 2 · 사연 "두 번"으로, 2나 무장 해제 2 → 1 · 사연 "한 번"으로 — T490 줄 · T572 낱말 함께) ② 창을 앞당김(단이 날마다 오르니 늦출수록 봇 문은 어려워진다 — 로드맵 W9의 "15일차 뒤로"는 사람의 손을 기다리는 길이라 봇 문을 못 고친다): 2가 5~7일차(3~5단) · 2나 2~4일차(1~2단) — 사다리 표의 날 칸 · 날마다의 닻 · T588 표를 함께 고침 ③ 그래도 못 넘으면 **멈추고** 사용자에게: 그 걸음을 15일차 뒤로 미루고 3의 사본을 그 걸음 뒤로 옮길지 / 그 걸음을 빼고 3 그대로 둘지. **2가 자세는 2 · 1로 시작하고 3 · 1로 올리지 않는다**(v2 — design 1회차 권고 받아들임: 7~9일차 5~6단의 2가가 38일차 7단 거울 `throw_match_s1_kept`의 2 · 1보다 두꺼우면 난이도의 길과 거꾸로다. 봇 문에 여유가 커도 올리지 않는다 — 두께를 더할 자리는 38일차 쪽이고 그것은 뼈대 몫이다. 되돌리기 쉬움, 값 하나). 그래서 v1의 물러설 자리 ① "자세 3 · 1 → 2 · 1"은 없앴다.
- **D10 래칫 · 골든을 다시 씀**(5459): 1~30일 목록에서 맡은 판이 빠지고 그 자리를 뒤 판이 잇는 것은 이 계획의 뜻이다. 그래서 T584 `MIX_PINS`(1-7 · 8-30 · 1-30)와 걷기 골든 · (옛 달력의) 장 시나리오 골든 · T582 쌍둥이 목록이 바뀔 수 있다. 다시 쓸 때마다 **바뀐 날 · 바뀐 판 · 까닭(기억 플래그로 거른 자리)**을 커밋 글과 보고서에 적는다. `MIX_PINS`에서 **오른 칸**(평범한 판 · 쌍둥이 날 · 반복)이 있으면 그 날의 목록에서 자리를 이은 판을 적고, 한 칸이 3 넘게 오르면 메인이 "그날 목록의 차례를 고친다 / R13i가 내린다고 적고 다시 못 박는다" 가운데 고른다(대신 고름 — 보고서 4번). 쌍둥이 목록에는 기억 사본만 더해질 수 있다(사본은 S0과 같은 판 — 새 손 판이 아니다). **새 판 `ines_topple` · `ines_fair`가 쌍둥이 목록에 들면 실패**(완료 ⑦). **(v2 — tech T1) 골든 밖에서 1~30일 목록을 박은 테스트**도 이 계획이 바꾼다 — 걸리는 줄과 고침 규칙 (가) 날 파일 표는 정해진 자리에 더함 · (나) 걷기의 앞자리는 다시 박음은 "1~30일 목록을 박은 테스트" 절. (나)로 다시 박을 때도 위와 같이 바뀐 날 · 판 · 까닭을 적는다.
- **D11 31일 뒤**(5460, v2 — tech T3 (b)): 31일 뒤 **머리 날** 목록에는 기억 사본을 두지 않는다(S0이 맡은 손에게 걸러진 자리는 뒤 판이 잇는다). 1~30일 꼬리 `tail_2` · `tail_6` · `tail_7`은 31일 뒤에도 다시 쓰이므로(`data/day_schedule.tres` `days` — tech 셈 2 · 3 · 4번, 작업 0 ⑧이 다시 셈) 그 날에도 `first_blood_again`(tail_6) · `feather_cut_again`(tail_2) · `sister_hat_topple` · `sister_hat_fair`(tail_6)가 같은 자리로 선다 — **받아들인다**: 문(플래그)이 1~30일과 같아 뜻이 맞고, `*_again`은 한 번 맡으면 끝나고, `sister_hat_*`은 `knot.fathers_sword`(37일차)로 S0과 함께 걸러진다. 그래서 `-Long` 걷기 골든의 31일 뒤 차이는 "S0이 걸러진 자리를 뒤 판이 이음" + "못 해낸 손에게 그 꼬리 날 사본이 섬(아직 안 맡았으면)" 둘이다(D10의 까닭 칸에 둘을 가른다). 따로 1~30일 전용 꼬리를 만드는 길((a))은 일정 · T426 ⑤ · 골든을 함께 흔들어 R13i(1~30일 다시 깔기)에 맡긴다. 걸음 5 · 6과 `first_blood_pre_gown` · `throw_match_s1_late`의 글은 뼈대 몫으로 알림("스토리 갈래에게" 절).
- **D12 노트**(5461): `docs/story/characters.md`를 로드맵 E7a "노트의 줄"대로 고치되, 31일 뒤 몫 두 문장(5의 해냄 사본이 2가를 되받음 · 6 오라버니가 직접)은 S1 줄이 아니라 **S2 줄(이미 〔노트만 → 097〕)의 끝에** "(뼈대에 넘김)"으로 붙인다 — 한 줄에 보임 표시가 둘이면 T423의 꼴이 깨질 수 있어서다(로드맵 E7a의 "66 S1 끝에"와 다른 곳).
- **D13 하루 손님 셋**(5462, v2 — tech T4): 기억 플래그가 1~30일 목록을 줄여도 **하루 손님 셋 미만인 날을 만들지 않는다**(가장 흔한 손 — 1일차 셋을 다 맡는 손 — 이 빈 카운터를 보면 "의뢰 재미" 묶음의 뜻과 거꾸로). 모자란 날은 새 판 없이 **이미 1~30일에 서는 있는 판**을 그날 목록 **끝**에 더해 채운다(같은 의뢰인 · 같은 상대(앞 셋) · 이웃한 같은 틀 · T404 안). 손셈은 "하루 손님 셋" 절 — 모자란 날은 11일차 하나, `legs_only`로 채움. 목록 끝이라 기억 플래그가 없는 손에게는 평판이 높아 손님이 기준 다섯을 넘을 때만 보인다(골든 차이는 D10대로 적음). 종류 쏠림 · 되풀이의 본격 손질과 "정확히 셋인 날"(고를 거리가 없는 날)은 R13i 몫.

## 하루 손님 셋 (v2 — tech T4의 손셈, 2026-12-21 이 나무의 `data/days`를 Grep)

셈의 틀: 그날 손님 = `ReputationRules.guest_count(거른 목록 길이, 5, 별의 증감, 결투 3)` = min(목록 길이, max(5 + 증감, 3)) — **거른 목록이 셋 이상이면 별과 상관없이 셋 이상**이다(`reputation_rules.gd` 145~148행). 이야기 손님은 `TaleLine.build`가 못 만난 이야기를 **끼우기만** 하고, 거르는 것은 닫힌 · 미룬 이야기의 판(`_base_for_t` 217~232행 — 연계의 머리 `dojo_*` · `fathers_sword_*` · `carnival_*`)뿐이라, 아래 바닥 셈은 연계 판을 **모두 뺀** 값이다(셈에 넣지 않음 — 가장 나쁜 손).

바닥 경로: 1일차 셋을 다 맡아 해낸 손(`ines.throw_taken` · `_kept` · `emilio.first_taken` · `_kept` · `clara.feather_taken` · `_kept`, 15일차 뒤로는 `ines.hat_taken`도) — C3 뒤 `throw_match` · `first_blood` · `feather_cut`이 2~30일 목록에서 다 빠지고 `*_again`도 안 선다. 요구 플래그가 있는 판(`dun_master` · `washer_ledger` · `washer_hand` · `after_*` · `return_*` · 연계 둘째 뒤)은 없다고 친다. `draper_apron`은 19일차 `draper_silk` 뒤 그 S1 사본(kept · failed 가운데 하나)이 잇는다 — 하나로 센다. 31일 앞에 `knot.dojo` · `knot.veteran` · `knot.carnival`은 안 선다(`dojo_4` · `veteran_4`는 일정 밖 · 30일차 `carnival_3`은 31일부터).

| 날 | 남는 판(바닥) | 수 | 덧(경로에 따라) |
|---|---|---|---|
| 2 | first_blood_poor · legs_only · throw_bet · first_blood_usurer | 4 | |
| 3 | first_blood_usurer · close_baker · first_blood_poor · throw_bet · legs_only | 5 | |
| 4 | spar · throw_bet · first_blood_usurer · first_blood_poor · legs_only | 5 | 못 함 손 `ines_fair` |
| 5 | court_beehive · first_blood_poor · rival_milliner · throw_bet · legs_only · first_blood_usurer | 6 | 〃 |
| 6 | pair_hatter · throw_bet · legs_only | **3** | `dun_master` · `washer_ledger` · `ines_fair` |
| 7 | noble_baker · first_blood_poor · throw_bet · first_blood_usurer | 4 | `after_*` · `ines_*` |
| 8 | spice_armband · first_blood_usurer · throw_bet | **3** | `return_*` · `ines_topple*` |
| 9 | proxy_challenge · throw_bet · first_blood_usurer | **3** | `ines_topple*` |
| 10 | swarm_customs · first_blood_usurer · throw_bet | **3** | `washer_hand` |
| **11** | customs_boots · throw_bet | **2 — 모자람** | (못 함 손만 `*_again`) |
| 12 | boar_drive · dance_beat · throw_bet · first_blood_usurer | 4 | |
| 13 | bet_falls · first_blood_usurer · legs_only | **3** | |
| 14 | noble_ledger · first_blood_usurer · legs_only · throw_bet | 4 | |
| 15 | usurer_hand · legs_only · sister_hat류 · throw_bet | 4 | `dojo_1` |
| 16 (tail_2) | draper_apron · usurer_hand · legs_only · bet_head | 4 | |
| 17 | milliner_hold · first_blood_usurer · dance_shove · throw_bet | 4 | `fathers_sword_1` |
| 18 | usurer_hand · draper_apron · legs_only · throw_bet | 4 | `carnival_1` |
| 19 | draper_silk · bet_head · first_blood_usurer · dance_shove | 4 | |
| 20 (tail_6) | dance_shove · first_blood_usurer · throw_bet · milliner_hold_pre_mask | 4 | |
| 21 | bet_head · first_blood_usurer · milliner_hold_pre_mask · draper류 | 4 | `dojo_2` |
| 22 | guild_hat · usurer_hand · legs_only · throw_bet | 4 | |
| 23 | count_toll · draper류 · usurer_hand · legs_only · bet_head | 5 | |
| 24 | milliner_hold · first_blood_usurer · dance_shove | **3** | `fathers_sword_2` |
| 25 | usurer_hand · draper류 · legs_only · throw_bet | 4 | `carnival_2` |
| 26 | hive_pipe · bet_head · first_blood_usurer · dance_shove | 4 | |
| 27 | dance_shove · throw_bet · milliner_hold_pre_mask | **3** | `dojo_3` |
| 28 (tail_7) | bet_head · first_blood_usurer · legs_only · milliner_hold_pre_mask · draper류 | 5 | |
| 29 | dance_booth · usurer_hand · throw_bet | **3** | |
| 30 | draper류 · usurer_hand · legs_only | **3** | `fathers_sword_3` · `carnival_3` |

- **모자란 날은 11일차 하나**(지금 목록 `customs_boots` · `throw_match` · `feather_cut` · `first_blood` · `throw_bet` — 다섯 가운데 셋이 1일차 판). **채움: `day_11` 목록 끝에 `legs_only`**(오르솔라 × 02 · 지정 부위 다리). 고른 까닭: 11일차 남는 둘(코르넬리아 × 03 도발 · 가스파로 × 01 져 주기)과 의뢰인 · 상대 · 틀이 다 다르고, 10 · 12일차 목록에 없어 이웃한 날에 되풀이되지 않고, 1~30일에 이미 열다섯 날(2~6 · 13~16 · 18 · 22 · 23 · 25 · 28 · 30) 서는 판이라 새 얼굴 · 새 이야기의 첫선을 당기지 않는다. 버린 후보: `first_blood_poor`(상대 01 — `throw_bet`과 앞 셋 같은 상대) · `first_blood_usurer`(상대 03 — `customs_boots`와 같은 상대) · `dance_beat` · `boar_drive`(12일차에 또 섬) · `swarm_customs`(10일차에 섬) · `noble_ledger`(레안드로의 첫선이 14일차 — 당기면 이야기 차례가 흔들림). 되돌리기 쉬움(목록 한 줄) — R13i가 1~30일을 다시 깔 때 이 덧자리를 거둘 수 있다.
- **정확히 셋인 날**(고를 거리 없이 다 맡는 날): 6 · 8 · 9 · 10 · 13 · 24 · 27 · 29 · 30(바닥 경로, 덧이 없을 때). 셋 미만이 아니라 이 계획은 채우지 않는다 — 보고서와 R13i 넘김에 적는다(종류 쏠림 · 되풀이와 함께 R13i가 다시 깐다).
- **손셈으로 미리 본 불변식 깨짐 하나**(손님 수가 아니라 T406의 "앞 셋에 같은 상대 둘 없음"): 29일차 — `first_blood`가 빠지고 `ines.hat_taken`이 없는 손(3을 돌려보내 온 손)에게 앞 셋이 `dance_booth`(08) · `usurer_hand`(06) · `sister_hat`류(06 베아트리체). 지금은 `first_blood`가 둘 사이에 있어 안 걸린다. T588 ⑥ · T599 ⑤가 이 날을 잡으면 그 절의 차례(D13 규칙 먼저 — 있는 판 하나를 `first_blood` 바로 뒤에 넣어 기억 플래그 없는 손의 앞 셋은 그대로 · 이웃한 같은 틀(`sister_hat` · `feather_cut`은 모자 부위)을 피함, 안 되면 `RECALL_ACCEPTED`에 박고 R13i로)로 메인이 고른다. 이 밖의 상대 · 틀 겹침은 손셈하지 않았다(다른 판의 상대 · 틀을 다 읽지 않음) — 테스트가 본다.
- 이 표는 손셈이다. **T599 ⑤가 같은 경로를 데이터로 돌려** 셋 미만인 날이 없음을 박는다 — 손셈과 다르게 셋 미만인 날이 나오면 같은 규칙(있는 판을 목록 끝에, 위 네 조건)으로 채우고, 있는 판으로 못 채우는 날이면 **멈추고** 메인 → 사용자 결정 필요 ⑤.

## 1~30일 목록을 박은 테스트 (v2 — tech T1)

골든 밖에서 1~30일 목록 · 걷기의 앞자리를 글자로 박은 테스트가 C2a · C3 뒤에 깨진다. 작업 0 ⑦의 Grep이 이 표를 다시 본다(표에 없는 줄이 걸리면 같은 두 규칙으로 고르고 줄을 더해 보고서에).

**고침 규칙 둘**:
- **(가) 날 파일을 글자로 박은 표**(날 파일 줄기 목록 · 거르지 않은 목록을 읽는 단언): 새 줄기를 데이터와 **같은 자리**(사다리 표 아래 "날마다의 닻" · D5 자리 · D13 끝)에 더한다. 단언의 뜻이 "기존 플래그는 거르지 않는다" · "플래그 없는 손이 보는 것"이면 기억 판(요구 플래그의 머리가 `Tables.CHARACTER_KINDS` 열쇠인 판)을 빼고 견주거나 빈 플래그로 거른 목록을 읽게 고친다 — 뜻은 그대로 남는다.
- **(나) 걷기의 기대 앞자리**(실제로 맡아 걸은 뒤의 앞 셋 · 앞 다섯 · 첫째): D10처럼 **바뀐 날 · 판 · 까닭**(어느 기억 플래그가 어느 판을 걸렀나)을 적고 실제 값으로 다시 박는다. 아래 "예상"은 이 계획의 손셈이다 — 실제가 다르면 실제로 박고 다른 까닭을 보고서에.

| # | 파일 · 줄 | 박은 것 | C2a 뒤 | C3 뒤 | 규칙 |
|---|---|---|---|---|---|
| 1 | `tests/pair_tests.gd` 265~269 (T148 ②) | `day_01`~`day_05`가 `ALL_FLAGS`의 어느 플래그(하나씩 · 전부)에도 `for_flags(...) == real`(같은 객체) | `day_04` · `day_05` 깨짐(`ines_fair`가 `ines.throw_taken`을 요구해 걸러져 새 객체) | `day_02`~`day_05` 깨짐(`*_again`) | (가) 뜻을 고침 — "`ALL_FLAGS`의 플래그는 1~5일 목록에서 **기억 판 밖의** 어느 판도 거르지 않는다": `for_flags(F)`의 줄기 = 날 파일 줄기에서 기억 판을 뺀 것. 기억 판이 없는 `day_01`은 같은 객체 단언 그대로. 이 쪽을 고른 까닭: 본뜻(편 · 토마소 · 대련 플래그가 1~5일을 안 거름)이 그대로 남는다 |
| 2 | `tests/week_tests.gd` 34~42 `WEEK` (T157 ① 142~144행) | `day_01`~`day_07` 줄기 그대로 | `day_04`~`day_07`에 `ines_fair`, `day_07`에 `ines_topple` · `ines_topple_proud`(닻 뒤 이 차례) | `day_02`~`day_07`에 `first_blood_again`(`first_blood` 뒤) · `feather_cut_again`(`feather_cut` 뒤) | (가) |
| 3 | `tests/week_tests.gd` 199~206 (T157 ⑥ `_base_five(schedule.day_for(n))` — 거르지 않음) | 스침도 보는 판이 기준 다섯에 서는 날 `[2, 5]`(주석 "플래그 없음") | 4 · 5일차 기준 다섯이 밀림(`ines_fair`가 둘째) | 2~5일차에 `*_again`이 끼어 밀림 | (가) 뜻대로 `_base_five(schedule.day_for(n).for_flags(PackedStringArray()))` — 기억 판은 요구 플래그가 있어 빠지고 값은 `[2, 5]` 그대로(⑦은 이미 거른 목록을 읽는다) |
| 4 | `tests/week_tests.gd` 251~320 (T158 `_walk` — 1~8일 0점 걷기) | ② 306행 6일차 앞 셋 · ③ 309행 7일차 앞 셋 · ⑤ 320행 토마소를 돌려보낸 6일차 앞 셋 | 예상: ② 그대로(4일차에 맡은 `ines_fair`가 `ines.fair_taken`으로 걸러지고, 6일차 닻은 `washer_ledger` 뒤) · ③ 그대로 · ⑤ `pair_hatter · dun_master · first_blood`(1일차에 맡은 `throw_match`가 `ines.throw_taken`으로 빠짐) | 예상: ② 그대로 · ③ `after_hatter · noble_baker · first_blood_poor`(`first_blood` · `first_blood_again`이 `emilio.*`로 빠짐) · ⑤ `pair_hatter · dun_master · throw_bet` | (나) |
| 5 | `tests/week2_frame_tests.gd` 24~32 `WEEK2` · 902~905 (T192 ②) | `day_08`~`day_14` 줄기 그대로 · 기준 손님 5 | `day_08`(`first_blood_usurer` 뒤) · `day_09`(첫 판 뒤)에 `ines_topple` · `ines_topple_proud` | `*_again`(S0 뒤) · `day_11` 끝에 `legs_only`(D13) | (가) — 기준 손님 5는 그대로 |
| 6 | `tests/week2_frame_tests.gd` 1037~1041 (걷기 ② 8일차 앞 셋 `want_front`) | `[spice_armband, 편, throw_match]` / 편 없음 `[spice_armband, throw_match, first_blood]` | 그 걷기가 1일차 `throw_match`를 맡았으면 빠지고 뒤 판(`first_blood` 등)이 잇는다(`ines_topple`은 8일차 `first_blood_usurer` 뒤라 앞 셋에 들 수도 있음) | `first_blood`도 빠짐 | (나) — 기대를 편 · 기억 플래그로 가르는 식으로 다시(편 판 `return_*`이 앞 셋 안인지는 그대로 단언) |
| 7 | `tests/week2_frame_tests.gd` 1236~1238 (④ ㉯ 19일차 줄의 첫째 `throw_match`) | 첫째 `throw_match` · 몰이 없음 | 그 가게 플래그에 `ines.throw_taken`이 있으면 첫째가 바뀜 | 〃 | (나) — "몰이 없음"은 그대로 |
| 8 | `tests/tale_tests.gd` 1521~1525 (old14 다친 걷기 7일차 앞 다섯 built · base) | built `[after_hatter, washer_ledger, noble_baker, first_blood, first_blood_poor]` · base `[after_hatter, first_blood, noble_baker, first_blood_poor, feather_cut]` | `ines_*`이 `noble_baker` 바로 뒤에 들 수 있음(그 걷기 플래그대로) | `first_blood` · `feather_cut` 빠짐 | (나) — 1526~1527행 아침 플래그 단언은 그대로 |

- 이 표 밖에서 골든으로 바뀌는 것(T584 `MIX_PINS` · T582 쌍둥이 목록 · 걷기 골든 · 이벤트 골든 · 옛 달력 장 시나리오 골든)은 D10 그대로.

## 작업 0에서 볼 것 (메인)

1. 가지 `R13g-regulars`가 `9eeef02` 위인지, 바탕 `-Full` OK 키 `k1-a58e2fc`(R13f 보고서).
2. 번호: `docs/DECISIONS.md` 끝 5435 · 5436~5449 0줄 · 5450~5462 0줄. 스토리 나무 `C:\godot\bravi-096e2`의 `docs/DECISIONS.md`에 54xx가 생겼는지 Grep. `T588` · `T598` · `T599` · `T600`이 두 나무 `tests/`에 0줄.
3. 새 이름 0줄(두 나무, `docs/` 밖): `perfect_flags` · `PERFECT_SCORE` · `RECALL_COPIES` · `regulars_tests` · `ines_topple` · `ines_fair` · `sister_hat_topple` · `sister_hat_fair` · `first_blood_again` · `feather_cut_again` · 플래그 머리 `ines.` · `emilio.` · `clara.` · 봇 걸음 `r13gtopple` · `r13gfair`. 그리고 `tests/impact.psd1`에 `regulars`가 든 줄기 0.
4. 뼈대 나무 견줌(읽기만): 그쪽 가지에서 `data/commissions/throw_match.tres` · `variants/sister_hat.tres` · `first_blood.tres` · `feather_cut.tres` · `variants/throw_match_s1_late.tres` · `data/days/day_02~30` · `tail_2` · `tail_6` · `tail_7` · `docs/story/characters.md`의 bartolo · ines · clara · emilio 절을 이 나무의 바탕과 다르게 고쳤는지(`git -C C:\godot\bravi-096e2 diff 9eeef02 -- <파일>`로 줄 수만). 크게 다르면 보고서 "합칠 때"에 적는다(이 계획은 그쪽을 안 고친다).
5. 바르톨로 단의 셈: `opponent_01.tres`의 tiers 차례와 `verify.ps1` 267행(`father4` — 37일차 `-Tier 7`)로 7일차 = 5단 · 9일차 = 6단인지 맞춘다. 다르면 D9의 `-Tier` 값을 고쳐 구현자에게 넘긴다.
6. 사연 초안의 낱말(D3 · 사다리 표 · 에밀리오 · 클라라 표)을 T572 133~145행 · `COUNT_WORDS` · `DROP_WORDS`로 손셈하고, 글자 수(사연 280자 · 문단 둘 — T117, 한마디 56자 · 흥정 44자 — `client_line_tests.gd` 50~51행)를 센다. 버릇 귀띔("막히면")은 첫 문단에 있는지.
7. (v2 — T1) 1~30일 목록을 박은 테스트: `tests/`에서 Grep 한 번 — `_stems\(|WEEK2?\b|"taken"\]|front ==|base_stems|want_front|"throw_match"|"first_blood"|"feather_cut"|"sister_hat"` — 걸린 줄을 "1~30일 목록을 박은 테스트" 표와 견준다. 표에 없는 줄은 (가) · (나) 가운데 고르고 표에 줄을 더해 구현자 지시문(C2a #16 · C3 #6)에 옮긴다.
8. (v2 — T3) `data/day_schedule.tres`의 `days`에서 `tail_2` · `tail_6` · `tail_7`이 31일 뒤에 다시 쓰이는 수(tech 셈 2 · 3 · 4번)와, 사본을 받는 머리 날 파일(`day_02`~`day_30`)이 31일 뒤 자리에 쓰이지 않음을 확인. 다르면 D11 · T598 ③의 기대를 그 값으로.
9. (v2 — T4) "하루 손님 셋" 표의 바닥 셈을 Grep(`data/days`의 목록 줄 · `data/commissions`의 `requires_flags`)으로 한 번 맞춘다 — 다르면 표를 고치고 모자란 날을 D13 규칙으로 채운다.

## 작업 목록

구현은 implementer(Sonnet) 네 번: **C1**(틀) → 메인 확인 ①② · 커밋 → **C2a**(이네스 데이터 · 표 · 봇 걸음) → 메인 봇(확인 ③, D9) → **C2b**(이네스 테스트) → 메인 확인 ④ · 골든 · 커밋 → **C3**(에밀리오 · 클라라) → 메인 확인 ⑤⑥ · 골든 · 커밋 → 메인 문서 커밋. 지시문에는 "어느 줄 뒤 · 몇 탭"을 그대로 옮긴다. 30KB 넘는 파일은 읽지 않는다(`day_state.gd`는 아래 줄 범위만). `.tres`를 고칠 때 `load_steps`를 늘린 `ext_resource` 수만큼 올리고, `ext_resource` id는 파일 안에서 새 이름(`r13g_…`)으로. 불러온 자원은 고치지 않는다(테스트는 `duplicate()` 사본에만).

### C1 — 틀: `perfect_flags` (코드 + 테스트, 데이터 0)

| # | 대상 | 고침 | 완료 확인 |
|---|---|---|---|
| 1 | `scripts/commission/commission.gd` 167~168행 | `success_flags` 바로 뒤에 `## 충족도 100(뜻이 있는 판은 뜻까지)일 때만 남기는 플래그(R13g 5450). 비면 정산 그대로.` + `@export var perfect_flags := PackedStringArray()` | 파스 OK |
| 2 | `scripts/economy/day_state.gd` 862~873행 | 871행(`success_flags` 루프의 끝) 다음, 872행 `if _story_on():` **앞**에 같은 들여쓰기(탭 둘)로: `if int(result["score"]) >= PERFECT_SCORE and (commission.intent == null or result.get("intent_state", "") == "done"):` 안에서 `perfect_flags`를 `success_flags`와 같은 꼴로 얹음. 상수 `const PERFECT_SCORE := 100`은 파일 머리 상수들 곁(Grep `^const `로 자리)에 주석 한 줄("완벽 플래그의 문턱 — 충족도의 끝값, R13g 5450"). `success` 블록 **안**에 둔다(100 > 70이라 뜻이 같고, 궂은일 판의 문턱 예외를 따로 안 만든다) | 파스 OK · C1 확인 ① |
| 3 | `scripts/economy/tale_line.gd` 432~440행 | `_makes_flag`의 조건에 `or commission.perfect_flags.has(flag)`, 주석 "두 길" → "세 길" | 파스 OK |
| 4 | `tests/character_tests.gd` 88~97행 `_entry_of` | `flags.append_array(c.perfect_flags)`를 `success_flags` 줄 뒤에 | T425 OK |
| 5 | 새 `tests/regulars_tests.gd` | 꼴은 `tests/moment_tests.gd`의 머리(`list` · `cleanup` · `_expect`)를 본뜸. **T600** "완벽 플래그": DayState 정산 틀은 `tests/intent_tests.gd`의 정산 하네스(96행 `DayState.new` · 139행 `finish_duel` · 220~237행 — v2, tech 권고: v1의 "T590 300~330행"은 데이터 규칙 테스트였다)를 본뜨고 점수는 `tests/story_walk.gd`의 `WalkScore`(59~66행 — `score_now`)처럼 정해진 점수를 내는 조건으로. 단언: ① 100점 · `perfect_flags ["p"]` · `success_flags ["s"]` → 플래그에 p · s ② 99점 → s만(p 없음) ③ 뜻이 있는 판 100점 · 뜻 놓침 → p 없음, 뜻 해냄 → p ④ `perfect_flags`가 빈 판 100점 → 결과 사전의 열쇠 · 플래그가 칸을 안 넣은 같은 판과 같음 ⑤ `TaleLine._makes_flag`가 `perfect_flags`의 플래그에 true(이야기 하나를 만들어). **if로 감싼 단언 금지** — 표의 줄마다 `_expect` 하나. 돈을 셀 일이 있으면 `DayState.payout(score, base_reward, tip_max, rules)` 인자 넷 | T600 PASS |
| 6 | `tests/run_tests.gd` · `tests/impact.psd1` | `regulars_tests`를 테스트 목록에 더함(`moment_tests` 줄을 Grep해 같은 꼴), impact는 `scripts/commission/commission.gd` · `scripts/economy/day_state.gd` · `scripts/economy/tale_line.gd` · `data/commissions/` · `data/days/` · `tests/story_tables.gd` → `regulars_tests`(그 파일의 `moment_tests` 줄 꼴 그대로) | `check -DryRun`이 `regulars_tests`를 고름 |

### C2a — 이네스 사다리의 데이터 · 노트 · 표 · 봇 걸음

| # | 대상 | 고침 | 완료 확인 |
|---|---|---|---|
| 1 | `data/commissions/throw_match.tres` 59행 | D4의 네 칸(`sets_flags` · `success_flags` · `perfect_flags` · `excluded_flags` 차례 그대로) — 사연 · `moment_lines`(27~39행) · 값은 0줄 | — |
| 2 | `data/commissions/variants/throw_match_s1_late.tres` 46행 | `excluded_flags = PackedStringArray("knot.fathers_sword", "ines.throw_taken")`(throw_match와 글자 · 차례까지 같게) | T426 OK |
| 3 | `data/commissions/variants/sister_hat.tres` 37행 | D4의 `sets_flags` · `excluded_flags` | — |
| 4 | 새 `data/commissions/variants/ines_topple.tres` | D3 값 · 사다리 표의 문 칸 · `sets_flags ["ines.topple_taken"]` · `success_flags ["ines.topple_kept"]` · 순간 줄(D7). 꼴은 `variants/pair_baker.tres`(조건)와 `throw_match.tres`(그림 · 순간 줄)를 본뜸. 사연 초안은 아래 "사연 초안" | T117 · T572 · T601 OK |
| 5 | 새 `variants/ines_topple_proud.tres` | `ines_topple`의 사본 — 첫 문단만 "사연 초안"의 2가′, 문 칸은 표대로(요구 `ines.throw_perfect` / 거름 `ines.topple_taken`), `sets_flags` · `success_flags`는 2가와 같게 | 〃 |
| 6 | 새 `variants/ines_fair.tres` | D3 값 · 문 칸 · `sets_flags ["ines.fair_taken"]` · `success_flags ["ines.fair_kept"]` · 순간 줄. 꼴은 `variants/sister_sword.tres`(조건 · 평판)를 본뜸 | T530 · T572 OK |
| 7 | 새 `variants/sister_hat_topple.tres` · `sister_hat_fair.tres` | `sister_hat`의 사본 — 사연 첫 문장만 표대로, 문 칸 표대로, `sets_flags ["ines.hat_taken"]` | T598 OK |
| 8 | 날 목록 | **2가 · 2나는 날마다의 닻 바로 뒤**(사다리 표 아래 줄 — v2, tech T2. `throw_match`는 4~9일차 목록의 넷째~아홉째라 그 뒤에 두면 앞 셋을 맡는 손이 못 만난다. 맡지 않은 손에게는 걸러져 목록이 지금과 같다): `ines_fair`는 `day_04`(`spar` 뒤) · `day_05`(`court_beehive` 뒤) · `day_06`(**`washer_ledger` 뒤**) · `day_07`(**`noble_baker` 뒤**), `ines_topple` · `ines_topple_proud` 차례로 `day_07`(`ines_fair` 뒤) · `day_08`(**`first_blood_usurer` 뒤**) · `day_09`(`proxy_challenge` 뒤). `sister_hat`이 있는 1~30일 목록(`day_15` · `day_22` · `day_24` · `day_27` · `day_29` · `tail_6`)에서 `sister_hat` 묶음(tail_6은 `sister_hat` · `_s1_kept` · `_s1_failed`) 바로 뒤에 `sister_hat_topple` · `sister_hat_fair` 차례로. `base_guests` · 다른 판의 차례는 0줄 | T426 ⑤ OK · T588 |
| 9 | `tests/story_tables.gd` | `PAIRED`에 D8 두 줄(58행 끝 `]` 앞). 106행(`RECURRING_STEPS`의 `]`) 뒤에 새 상수 `RECALL_COPIES`(주석 한 줄 "같은 판 기억 사본(R13g 5454): 첫 문단만 다르고 1~30일 목록에서 S0 묶음 바로 뒤") — 이 묶음의 줄 셋(`ines_topple_proud` → `ines_topple`, `sister_hat_topple` · `sister_hat_fair` → `sister_hat`), 경로는 `res://` 전체 | — |
| 10 | `tests/chain_tests.gd` 492~509행 `_same_duel_base` | `DOOR_SLOTS` 고리 뒤에 `RECALL_COPIES` 고리 — `copy`의 파일 이름이면 `base`의 파일 이름을 돌려줌 | T404 OK |
| 11 | `tests/stage6_tests.gd` 184~204행 · 408~419행 | `_without_same_duel_copies`에 `RECALL_COPIES`의 `copy`를 `copies`에 더함. `_w2_flags`의 새 플래그 셈에서 머리(첫 `.` 앞)가 `Tables.CHARACTER_KINDS`의 열쇠인 플래그를 뺌(주석 "기억 플래그는 2주차 묶음의 새 플래그가 아니다 — R13g 5451") | T198 OK |
| 12 | 판 표들 | `counter_art_tests.gd`(새 다섯 → `ines.png`) · `stage_tests.gd`(`ines_topple` · `_proud` court, `ines_fair` piazza, `sister_hat_*` alley) · `sixth_opponent_tests.gd` 226~227행(목록과 실패 글에 `sister_hat_fair.tres` · `sister_hat_topple.tres`를 정렬 자리에, 계획 이름 끝에 "R13g") · `disarm_tests.gd` 978행 `T530_FILES`에 `ines_fair.tres` · `moment_tests.gd` 37행 `REAL_TABLE`에 `ines_fair` · `ines_topple` · `ines_topple_proud` · `story_words_tests.gd` 19~27행 `STORY_PENDING`에 `sister_hat_fair` · `sister_hat_topple`(정렬 자리) | 그 테스트들 OK |
| 13 | `tests/score_script_tests.gd` | 18행 `ROW_COUNT` 220 → 224, 줄 넷: `ines_topple` 아는 손(넘어뜨리기 셋 · 베지 않음 → 100, 끝남) · 게으른 손(팔 스침 → 칼 쪽 위 유효타 — 베어 버림 → 100 아님) / `ines_fair` 아는 손(베기를 받아넘긴 직후 칼 든 손 둘 → 100, 끝남) · 게으른 손(팔 스침 → 손 유효타 → 100 아님). 꼴은 같은 파일의 대련 줄 511행(`r10a_spar_bell`)과 무장 해제 줄 128~140행(`wedding_1`)을 본뜸(v2, tech 권고 — v1의 `pair_baker` · `sister_sword` 줄은 이 파일에 없다), `lo` · `hi`는 해냄 100 · 100 / 게으른 손 0 · 70 | T490 OK |
| 14 | `tests/verify.ps1` | 걸음 둘(이름 표 · 인자 표 · 출력 줄 — R13f의 `r13fhandthrust`를 Grep해 같은 세 자리에, 주석 `# Plan R13g decision 5458: Ines ladder 2a/2b at the last day of each window (day 9 = tier 6, day 7 = tier 5); not in the -Stats list.`): `r13gtopple = @('-Commission', 'res://data/commissions/variants/ines_topple.tres', '-Opening', '3', '-Nine', '-Finisher', 'off', '-Runs', '60', '-Tier', '6')` · `r13gfair = @('-Commission', 'res://data/commissions/variants/ines_fair.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '5', '-Guard', 'parry', '-Jitter', '0.15', '-Counter', 'disarm', '-Finisher', 'off')`. 출력은 `'^(stat|score),'` | `verify.ps1 -DryRun` OK |
| 15 | `docs/story/characters.md` | ines 절: 61행 겉의 바람에 "넘어뜨리기" 한 낱말(져 주기 · 넘어뜨리기 · 모자 떨구기 · 칼 떨구기), 65행 S0을 걸음 1~3으로(판 · 플래그 백틱 — `ines.throw_taken` · `ines.throw_kept` · `ines.throw_perfect` · `ines.topple_kept` · `ines.fair_kept` · `ines.hat_taken`, 경로 `data/commissions/variants/ines_topple.tres` 등), 67행 S2 줄 끝에 D12의 두 문장, 71행 나오는 판에 새 다섯. bartolo 절 57행 나오는 판에 `ines_topple` · `ines_topple_proud` · `ines_fair`(상대로) | T423 · T425 OK |
| 16 | 1~30일 목록을 박은 테스트(v2 — T1) | "1~30일 목록을 박은 테스트" 표의 **C2a 뒤** 칸: #1 `pair_tests.gd` T148 ②(뜻을 고침) · #2 `WEEK`(`ines_*`을 닻 뒤에) · #3 T157 ⑥(빈 플래그로 거른 기준 다섯) · #5 `WEEK2`(8 · 9일차) 은 (가)로 이 단계에서 고침. #4 T158 · #6 · #7 · #8 의 (나)는 구현자가 **고치지 않고** 메인이 확인 ④에서 실제 값을 보고 기대를 정해 다시 부른다(지시문에 "바뀐 날 · 판 · 까닭" 한 줄씩) — 손셈 "예상"과 같으면 그 값 | T148 · T157 · T192 · T158 · old14 (나) 줄 OK |

**사연 초안**(design 검토가 글을 다듬는다 — 낱말 · 길이는 작업 0 ⑥이 센다):

- `ines_topple`: 「그날 이기고 나서 오라버니가 더 설치고 다녀요. 이번엔 술집 주인한테까지 결투장을 냈대요. 오라버니는 공격이 막히면 성질을 못 이기고 크게 휘둘러요.」 / 「다치지 않게 세 번만 넘어뜨려 주세요. 피는 보면 안 돼요. 사람들 앞에서 세 번 넘어지면 기가 좀 꺾이겠지요. 제가 보낸 건 오라버니가 모르게요.」 — 한마디: 해냄 "세 번이나 넘어지고는 운이 나빴대요. 그래도 사흘은 조용했어요." · 반쯤(25 · 50점 둘 다 덮음 — 1회차 D2) "넘어지긴 했는데 세 번은 못 됐대요. 기가 덜 꺾였어요. 그만큼 덜어 낼게요." · 못 함(베어 버림 · 한 번도 못 넘어뜨림 둘 다 덮음) "베였거나 한 번도 안 넘어졌대요. 오라버니가 또 기세등등해요. 보수는 못 드려요." · 거절 "알겠어요. 제가 어떻게든 말려 볼게요." · 흥정 둘은 `throw_match`의 꼴.
- `ines_topple_proud`: 첫 문단만 「오라버니가 정말 제 힘으로 이긴 줄 알고 술집마다 자랑이에요. 이번엔 술집 주인한테까지 결투장을 냈대요. 오라버니는 공격이 막히면 성질을 못 이기고 크게 휘둘러요.」
- `ines_fair`: 「지난번 일로 오라버니가 더 성을 내요. 봐준 거냐고, 날 놀리는 거냐고요. 오라버니는 공격이 막히면 성질을 못 이기고 크게 휘둘러요.」 / 「이번엔 정정당당하게 이겨 주세요. 피는 보지 말고 칼만 두 번 떨어뜨려서요. 베기를 받아넘기면 칼이 크게 튕기니, 그때 바로 칼 쥔 쪽 위를 치세요. 찌르기를 받아넘긴 뒤엔 손을 쳐도 칼을 안 놓아요.」(짧은 틈의 감점 · 조준 자리를 사연에 — 1회차 D1, `sister_sword` 22~23행의 본) — 한마디: 해냄 "칼을 두 번 놓치고 오라버니가 한참 말이 없었어요. 봐준 거냐는 말은 안 해요." · 반쯤(한 번만 떨굼 · 피를 봄 둘 다 덮음 — D2) "칼이 한 번뿐이었거나 피를 봤어요. 오라버니가 또 이를 갈아요. 그만큼 덜어 낼게요." · 못 함 "칼이 그대로예요. 오라버니는 거보란 듯 또 나가요. 보수는 못 드려요." · 거절 "…알겠어요. 오라버니 성이 가라앉기를 기다려 볼게요." · 흥정 둘은 `sister_sword`의 꼴.
- `sister_hat_topple` · `sister_hat_fair` · `first_blood_again` · `feather_cut_again`: 첫 문장만 표대로 바꾸고 나머지는 S0 글자 그대로.

### C2b — 이네스의 테스트

| # | 대상 | 고침 | 완료 확인 |
|---|---|---|---|
| 1 | `tests/regulars_tests.gd` **T598** "기억 사본의 규칙" | `RECALL_COPIES`의 줄마다 D5의 다섯(판 값 · 한마디 · 순간 줄 · `success_flags` 같음 / 둘째 문단 같음 · 첫 문단 다름 / 문의 배타 — 그 S0 묶음의 문 칸 플래그 전 조합에서 S0 · 사본 가운데 서는 것 ≤ 1 / 자리 — 1~30일 목록(일정 `days[1..29]`의 자원)에서 S0 묶음 바로 뒤 · 빠짐없이 · S0 없는 목록에 없음, 그리고 **일정 전체에서 사본이 든 날 자원은 `days[1..29]`의 자원 집합 안**(31일 뒤 자리는 그 꼬리 셋을 다시 쓸 때만 사본이 선다 — 같은 파일이라 같은 자리, v2 · tech T3 (b)) / `STORY_PENDING`의 같이 듦). 판 값은 `character_tests.gd`의 `same_problems`(Grep으로 자리 — 인스턴스로 불러 씀) 또는 같은 칸 목록을 직접. 반증 둘: 첫 문단이 같은 사본 · S0 없는 목록에 둔 사본이 걸림(`duplicate()` 사본으로) | T598 PASS |
| 2 | `tests/regulars_tests.gd` **T588** "이네스 사다리" | 표 `LADDER_PATHS`(경로 이름 → 플래그 묶음 → 1~30일에 설 판과 날)로: 실제 일정의 1~30일 목록을 `DayData.for_flags`로 걸러 이네스 사다리 판(`throw_match` · `ines_topple` · `ines_topple_proud` · `ines_fair` · `sister_hat` · `sister_hat_topple` · `sister_hat_fair`)이 서는 날 집합을 견줌(날 집합은 표에 글자 그대로 박는다 — 데이터에서 다시 셈하지 않는다: `throw_match` 1~14 · 16 · 18 · 19 · 21 · 23 · 25 · 26 · 28 · 30, `sister_hat`류 15 · 20 · 22 · 24 · 27 · 29, `ines_fair` 4~7, `ines_topple`류 7~9 — 작업 0의 Grep과 다르면 그 Grep 값). 경로: 빈 플래그(1~30의 지금 자리에 `throw_match` · 15일차~ `sister_hat`, 새 판 0) · 완벽 `{throw_taken, throw_kept, throw_perfect}`(`throw_match` 0 · `ines_topple_proud`만 7~9) · 해냄 `{throw_taken, throw_kept}`(`ines_topple`만 7~9) · 못 함 `{throw_taken}`(`ines_fair`만 4~7) · 2가 해냄 · 2나 해냄 · 2나 못 함 · 3 맡음(`ines.hat_taken` — 셋 다 0). 그리고(v2 — tech T2 · T4) ② 모든 경로에서 한 목록에 사다리 판이 둘 이상 안 섬 ③ **날 파일의 자리**: 표 `ANCHORS`({4: `spar`, 5: `court_beehive`, 6: `washer_ledger`, 7: `noble_baker`, 8: `first_blood_usurer`, 9: `proxy_challenge`} 글자 그대로)의 닻 바로 뒤에 4~7일차 `ines_fair`, `ines_topple` · `ines_topple_proud`는 7일차 `ines_fair` 바로 뒤 · 8 · 9일차 닻 바로 뒤에 이 차례로 붙어 있음 — 걸러진 목록의 차례는 이 단언에 넣지 않는다 ④ **7일차 경로 표**(걸러진 7일차 목록에서 사다리 판의 자리, 0부터): 이 단계(C3 앞)에는 경로 플래그 + 편 없음 2 · `sided_hatter` 3 · `sided_baker` 3(앞에 `after_*` · `first_blood` · `noble_baker`) — C3 #5가 1일차 셋의 맡음 플래그를 더해 1 · 2 · 2로 고친다 ⑤ **창마다 앞 셋인 날 하루 이상**: 2나 못 함 · 2가 해냄 · 2가′ 완벽 경로 × 갈래 플래그(`week_tests.gd` 109~110행 `_flag_sets`의 base 일곱을 글자로 옮김)마다, 그 경로의 판이 창(4~7 / 7~9) 가운데 하루 이상 걸러진 목록의 앞 셋(자리 < 3)에 섬 ⑥ **기억 경로의 불변식**(공용 함수 `_path_invariants(errs, flags, label)` — T599 ⑤도 씀): 이 표의 경로 × 갈래 플래그마다 2~30일(일정 `days[1..29]`) 걸러진 목록에서 — 별 1~최대 모두 `ReputationRules.guest_count(...) >= 3`, 목록 전체에 같은 의뢰인 둘 없음, 6일차 `tomaso_helped`이고 `washer_done` 없으면 `washer_ledger` 자리 < 3 · 7일차 `noble_baker` 자리 < 3(T157 ③), 8~30일 이웃한 같은 틀 없음(`week2_frame_tests.gd` 988~995행의 `_class_key` 꼴을 옮김), 15~30일 앞 셋에 같은 상대 둘 없음(T406의 규칙). **받아들인 예외 표 `RECALL_ACCEPTED`**(날 · 경로 · 까닭 · 넘긴 곳 — 처음엔 빈 채)에 든 줄만 건너뛴다. 깨지는 줄이 나오면 구현자는 데이터를 고치지 않고 멈춰 메인에게: 메인이 사다리 판 자리 때문이면 그날 닻을 한 칸 뒤로(⑤가 지켜지는 안에서), 판이 빠져서면 D13 규칙(있는 판을 더함)으로 풀고, 안 풀리면 받아들여 이 표에 박고 R13i로 넘긴다(대신 고름 — 보고서 4번). 손셈으로 미리 본 것은 "하루 손님 셋" 절 아래 줄. ⑦ `throw_match_s1_late`도 맡은 경로에서 안 섬(`allowed_by`) | T588 PASS |
| 3 | `tests/twin_alarm_tests.gd` 16~37행 | T582가 내는 새 목록을 옮김 — 더해질 수 있는 것은 `variants/sister_hat_fair` · `variants/sister_hat_topple`(A)뿐이어야 하고 `ines_*`가 들면 멈추고 메인(완료 ⑦) | T582 OK |

### C3 — 에밀리오 · 클라라

| # | 대상 | 고침 | 완료 확인 |
|---|---|---|---|
| 1 | `data/commissions/first_blood.tres` · `feather_cut.tres` | 표의 `sets_flags` · `success_flags` · `excluded_flags`(파일 끝). 사연 · 순간 줄 · 값 0줄 | — |
| 2 | 새 `variants/first_blood_again.tres` · `variants/feather_cut_again.tres` | S0의 사본(`moment_lines`까지) — 첫 문장 · 문 칸 · `sets_flags`만 표대로 | T598 · T593 OK |
| 3 | 날 목록(1~30일, 1일차 빼고) | `first_blood` 바로 뒤에 `first_blood_again`: `day_02`~`day_15` 가운데 `first_blood`가 있는 날 전부(02 · 03 · 04 · 05 · 06 · 07 · 08 · 09 · 10 · 11 · 12 · 13 · 14 · 15) · 17 · 22 · 24 · 26 · 27 · 29 · `tail_6`. `feather_cut` 바로 뒤에 `feather_cut_again`: 02 · 03 · 04 · 06 · 07 · 08 · 09 · 10 · 11 · 12 · 13 · 14 · 15 · 18 · 19 · 22 · 23 · 25 · 26 · 29 · 30 · `tail_2`. (작업 0이 `Grep 'commissions/(first_blood|feather_cut)\.tres' data/days`로 다시 셈 — 이 목록은 2026-12-21 Grep). **그리고 D13: `day_11` 목록 끝(`throw_bet` 뒤)에 `legs_only`**(`ext_resource` 하나 · `load_steps` +1, `base_guests` 5 그대로) | T598 · T599 ⑤ OK |
| 4 | 표들 | `RECALL_COPIES`에 두 줄 · `counter_art_tests.gd`(`emilio.png` · `clara.png`) · `stage_tests.gd`(S0과 같은 무대) · `moment_tests.gd` `REAL_TABLE`에 `feather_cut_again` · `first_blood_again` · `STORY_PENDING`에 `feather_cut_again` · `twin_alarm_tests.gd`(A에 `feather_cut_again` · `first_blood_again`, B에 `first_blood_again` — T582가 내는 목록과 같아야 함) | 그 테스트들 OK |
| 5 | `tests/regulars_tests.gd` **T599** "에밀리오 · 클라라의 기억" | T588의 꼴로 경로 넷씩: 빈 플래그(S0만) · 맡음 + 해냄(S0 · 사본 0) · 맡음만(사본만, S0이 있던 1~30일 목록에서) · 맡음 + again(둘 다 0). 그리고 한 목록에 S0 · 사본이 함께 안 섬. **⑤ 1일차 셋을 맡은 경로의 불변식**(v2 — tech T4): 경로 넷 — "셋 다 해냄"(`ines.throw_taken` · `_kept` · `emilio.first_taken` · `_kept` · `clara.feather_taken` · `_kept`) · "셋 다 못 함"(`*_taken`만) · "셋 다 못 하고 again도 맡음"(+ `emilio.first_again` · `clara.feather_again`) · "셋 다 해냄 + 3 맡음"(+ `ines.hat_taken`) — 을 T588 ⑥의 갈래 플래그와 곱해 `_path_invariants`로 2~30일을 돈다(손님 셋 이상이 "하루 손님 셋" 절의 손셈을 데이터로 박는 단언). **⑥ T588 ④의 7일차 경로 표를 고침**: "셋 다 해냄" 경로에서 편 없음 1 · `sided_hatter` 2 · `sided_baker` 2(`first_blood`가 빠짐) | T599 · T588 PASS |
| 6 | 1~30일 목록을 박은 테스트(v2 — T1) | "1~30일 목록을 박은 테스트" 표의 **C3 뒤** 칸: #1 T148 ②(`day_02`~`day_05` — C2a #16의 뜻 고침이 그대로 덮는지 확인) · #2 `WEEK`(`*_again`) · #5 `WEEK2`(`*_again` · `day_11`의 `legs_only`)를 (가)로. #4 · #6 · #7 · #8의 (나)는 C2a #16처럼 메인이 확인 ⑤에서 정해 다시 부른다 | T148 · T157 · T192 · T158 · old14 (나) 줄 OK |
| 7 | `docs/story/characters.md` | clara 79행 S0에 `feather_cut`의 플래그(`clara.feather_taken` · `clara.feather_kept`)와 사본, 85행 나오는 판에 `feather_cut_again`. emilio 152행 S0에 `first_blood`의 플래그(`emilio.first_taken` · `emilio.first_kept`)와 사본, 158행에 `first_blood_again`. bartolo 57행 나오는 판에 사본 둘(상대로) | T423 · T425 OK |

### 문서 커밋 (메인)

`docs/DECISIONS.md` 5450~5462(D1~D13), `docs/rules/commissions.md`("이야기 손님" 절 뒤 "이름 있는 인물"의 되풀이 사본 줄에 **기억 사본과 기억 플래그** — 맡음 · 해냄 · 완벽 · again, `perfect_flags`, `RECALL_COPIES`, 1~30일 자리 · 31일 뒤 머리 날에는 없음(다시 쓰이는 꼬리에는 섬 — D11), 기억이 목록을 줄여도 하루 손님 셋(D13), 이네스 사다리 1~3을 한 문단), 필드 줄에 `perfect_flags`, `docs/story/characters-audit.md`의 ines · clara · emilio · bartolo 줄(판 수), `docs/PROGRESS.md`, 보고서 `docs/reports/R13g-regulars.md`(봇 표 · 래칫 · 골든의 바뀐 날과 판 · 합칠 때 · 알림 글), HANDOFF(다음은 R13h — 판 R17은 열린 채), HANDOFF의 스토리 알림 블록에 "스토리 갈래에게" 절의 글.

## 확인 (메인 — 모두 `C:\godot\bravi-r02b`에서 전경, `PARTIAL`이면 같은 명령을 다시)

기본 한 줄은 늘 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-r02b\tests\check.ps1 -Turn rules -Budget 450`이다. 새 의뢰는 봇 단계 대신 대본 채점 줄(T490)이고, 봇은 새 짝(01 × 대련 · 01 × 무장 해제) 둘에만.

| # | 언제 | 명령 | 기대 요약 |
|---|---|---|---|
| ① | C1 뒤 | 기본 한 줄 | 테스트 전부 PASS(T600 새로), **이벤트 골든 · 걷기 골든 · UI 모두 same**(데이터 0줄 — 칸이 빈 판은 같음, 완료 ⑤) |
| ② | C1 뒤 | 같은 줄에 `-Long` | 걷기 골든(`storygold*` · `-Long`의 storylong) same |
| ③ | C2a 뒤 | 기본 한 줄에 `-Base HEAD -Head HEAD -Bots r13gtopple,r13gfair` | 걸음마다 OK, `score,` · `stat,` 줄로 D9의 문(아는 손 full ≥ 30/60 · 평균 30~150초). 못 넘으면 D9 ①→③ 차례(v2 — 자세 단계를 뺌, 한 걸음마다 이 줄을 다시). 결과는 보고서 봇 표 |
| ④ | C2b 뒤 | 기본 한 줄, 이어서 `-Long` | T588 · T598 · T600 · T404 · T198 · T426 · T490 · T530 · T572 · T593 · T582 · T584 · T423 · T425 · T148 · T157 · T192(C2a #16의 (가)로 고친 것) PASS. 다른 것은 **"1~30일 목록을 박은 테스트" 표의 (나) 줄과 골든뿐**이어야 한다(v2 — tech T1): (나) 줄은 메인이 실제 값을 표의 "C2a 뒤 · 예상"과 견주어 기대를 정하고(같으면 그대로, 다르면 까닭을 보고서에) 구현자를 다시 불러 박은 뒤 이 줄을 다시. 골든은 걷기 골든 · 옛 달력 장 시나리오 골든 · (플래그를 싣는다면) 이벤트 골든 — 메인이 diff로 "바뀐 날 · 바뀐 판이 기억 플래그로 거른 자리"인지 보고 다시 쓰고(R13a 보고서의 다시 쓰기 길) `MIX_PINS`를 D10대로. UI는 same이거나 연습 목록 장만 다름(새 판) — 다른 장이면 PNG를 sonnet 눈 판정(글이 잘리지 않음 · 새 판 이름이 보임). UI 글 기록은 same이어도 새 화면은 PNG로 본다 |
| ⑤ | C3 뒤 | 기본 한 줄, 이어서 `-Long` | ④와 같은 꼴(표의 "C3 뒤" 칸) + T599 PASS(⑤ 손님 셋 · 불변식 — `RECALL_ACCEPTED`에 든 줄은 보고서에 날 · 경로 · 까닭) · T588 ④ 고친 7일차 표 PASS. 골든은 ④처럼 다시 씀 — `-Long` 31일 뒤 차이는 D11의 두 까닭(S0이 걸러진 자리를 뒤 판이 이음 / 못 해낸 손에게 다시 쓰인 꼬리 날의 사본)으로 가르고, 11일차의 `legs_only`(D13)는 따로 한 줄 |
| ⑥ | C3 뒤 | `-Long` 로그의 `walkrepeat` 줄(always · fail 손 — 그 손 줄이 없으면 always · half) | 1-30 창에서 `throw_match` · `sister_hat`(사본 포함 각 파일) · `first_blood` · `first_blood_again` · `feather_cut` · `feather_cut_again` · `ines_*`가 **파일마다 두 번 이하**(완료 ⑥). 2가′가 always 손에서 7~9일차 가운데 한 번 섬(완료 ④) |
| ⑦ | 끝 | 기본 한 줄에 `-Full` | 묶음의 믿는 바탕(키를 보고서에) |

## 완료 기준

1. C1 뒤 골든 전부 same(확인 ①②), T600 PASS.
2. "이네스 사다리의 표"의 걸음 1~3이 데이터로 선다 — T588 PASS, 걷기 always 손에서 `throw_match` 1번 · 2가′ 1번 · 3가 1번(확인 ⑥).
3. 에밀리오 · 클라라의 표가 데이터로 선다 — T599 PASS.
4. 기억 사본 다섯이 같은 판 · 첫 문단만 다름 · 1~30일 자리 · 문의 배타 — T598 PASS, T404 · T198이 사본을 S0과 한 단위로 센다.
5. 2가 · 2나: T490 네 줄(아는 손 100 · 게으른 손 100 아님), T582 쌍둥이 목록에 없음, 봇 아는 손 100점 ≥ 30/60 · 평균 30~150초(D9 — 또는 D9 ③으로 멈춰 사용자에게).
6. 같은 사연 30일에 둘까지(확인 ⑥).
7. 래칫 · 골든 · "1~30일 목록을 박은 테스트"의 (나) 줄을 다시 쓴 곳마다 바뀐 날 · 판 · 까닭이 커밋 글과 보고서에 있다(D10).
8. 노트(T423 · T425)와 문서 커밋(5450~5462 · 규칙 문서 · 알림 글).
9. (v2) 1일차 셋을 맡은 경로에서 2~30일 날마다 손님 셋 이상 · 기존 불변식 — T588 ⑥ · T599 ⑤ PASS(받아들인 예외는 `RECALL_ACCEPTED` 표와 보고서에 날 · 경로 · 까닭 · R13i), 2가 · 2나가 창마다 하루 이상 앞 셋(T588 ⑤).

## 위험

- ~~W1~~ (v2 — tech T4: 위험이 아니라 확정이라 D13 · "하루 손님 셋" 절 · T588 ⑥ · T599 ⑤로 옮김). 남는 위험: 손셈 밖의 불변식 깨짐(상대 · 틀 겹침 — 29일차 하나를 미리 봄)이 여럿 나오면 `RECALL_ACCEPTED`가 길어져 R13i의 짐이 는다 — 다섯 줄을 넘으면 메인이 멈추고 "목록 차례를 이 계획에서 고침 / R13i 앞당김"을 사용자에게. T582(R13a — "목록이 정말 비는 날에도 실패")가 걸리면 그 날을 보고서에.
- **W2 래칫이 오름**(D10) — 평범한 판이 맡은 판의 자리를 이어 `MIX_PINS`의 평범 칸이 오를 수 있다. 한 칸 +3까지는 까닭을 적고 다시 못 박고, 넘으면 메인이 고른다.
- **W3 옛 달력(old14)의 장 시나리오** — `tests/old14.gd`가 `day_01~14`를 8일차부터 돌려 쓰니 맡은 판이 빠진 목록이 장 시나리오 골든에도 번진다. 장이 열리는 날의 띠(`story_walk.gd` 18~19행 `BANDS`)를 벗어나면 골든 다시 쓰기로 넘기지 말고 멈추고 메인(띠는 장의 문 값 — 이 계획 밖).
- **W4 2나의 첫선이 이름** — 무장 해제(R04: 받아넘긴 직후 칼 든 손)가 4~7일차에 처음 선다(지금은 37일차). 사연 둘째 문단이 받아넘기는 법을 말하고, 봇 문이 2~5단에서 본다. 사람 손에 버거우면 판 R18 ③이 말한다(R13r).
- **W5 뼈대 나무와 부딪침** — `throw_match` · `sister_hat` · `first_blood` · `feather_cut`과 1~30일 날 파일 · 인물 노트를 그쪽이 고쳤으면 합칠 때 겹친다(작업 0 ④). 이 계획은 그쪽을 안 고친다.
- **W6 기억 사본이 R13i에 묶임** — R13i가 1~30일을 다시 깔 때 T598의 자리 규칙(S0 묶음 바로 뒤 · 빠짐없이)을 지켜야 한다. 사본이 열을 넘으면 첫 문장 칸으로(D5 끝).

## 사용자 결정 필요

1. ~~이네스 사다리의 표~~ — **답함**(2026-12-21 "고칠 곳 없음"). v2에서 표 칸은 그대로, 바뀐 것(날마다의 닻 · 자세 2 · 1)은 표 아래 줄에만.
2. (막지 않음) 돌려보낸 손에게 `throw_match`가 1~30일에 지금처럼 여러 번 서는 것은 R13i가 "둘까지"로 줄인다 — 이 계획은 안 건드린다.
3. (D9 ③에 이를 때만) 봇 문을 못 넘는 걸음을 15일차 뒤로 미룰지 · 뺄지.
4. (알림 — 막지 않음, v2) 사용자가 본 표의 2가 칸 "자세 3 · 1"을 design 권고로 **2 · 1로 시작**한다(38일차 거울보다 두껍지 않게 — 난이도의 길). 3 · 1이 좋으면 그 한 값만 되돌린다.
5. (생길 때만) 2~30일 가운데 손님 셋 미만인 날을 있는 판으로 못 채우면(지금 손셈으로는 없음 — 11일차는 `legs_only`로 채움) 그 날을 빈 채 둘지 · 새 판을 지을지(새 판은 이 계획 밖).

## 스토리 갈래에게 (알림 — 이 계획은 스토리 나무를 고치지 않는다)

메인이 HANDOFF의 스토리 알림 블록에 옮긴다(로드맵 9절 365~367행의 글 + 이 계획에서 정해진 것):

> R13g가 1~30일에 단골의 기억을 깔았다(사용자 S3 답 5402 — 노트의 차례와 개선안의 사다리를 엮음). 이네스: 1 져 주기(`throw_match` + `ines.throw_taken` · `ines.throw_kept` · `ines.throw_perfect`) → 2가 몰래 세 번 넘어뜨리기(`ines_topple` · 완벽 사본 `ines_topple_proud`, 대련 3, 7~9일차) / 2나 정정당당하게 칼만(`ines_fair`, 무장 해제 2, 4~7일차) → 3 `sister_hat`(+ `ines.hat_taken`) · 사본 `sister_hat_topple` · `sister_hat_fair` → 4 아버지 칼(그대로). 에밀리오 `first_blood` · 클라라 `feather_cut`도 맡으면 다시 안 서고(`emilio.first_*` · `clara.feather_*`), 못 해낸 손에게만 사본 `first_blood_again` · `feather_cut_again`이 1~30일 목록에서 한 번. 새 칸 `Commission.perfect_flags`(충족도 100에서만 남음). 맞출 것:
> ① `throw_match_s1_kept` 첫 문단이 2가를 되받게("그때 몰래 넘어뜨린 것도 이제 오라버니가 알아요" — `ines.topple_kept`로 사본을 가를지 그쪽이 고름).
> ② 개선안 넷째 "바르톨로가 직접 와서 제 칼을 시험해 달라"를 그쪽 이네스 S2 사본(102) · 바르톨로 S2와 견줌.
> ③ `throw_match` · `throw_match_s1_late` · `sister_hat` · `first_blood` · `feather_cut`이 맡은 손에게 걸러진다 — **31일 뒤 목록(그쪽 `tail_*` · `tail_b*` · `tail_c*` · 머리 날)에서 그 자리가 비고 뒤 판이 잇는다**. 31일 뒤 머리 날 · 31일 뒤에만 쓰이는 꼬리에는 기억 사본이 없다. 다만 1~30일 꼬리 `tail_2` · `tail_6` · `tail_7`은 31일 뒤에도 다시 쓰이므로 거기 든 사본(`feather_cut_again` — tail_2, `first_blood_again` · `sister_hat_topple` · `sister_hat_fair` — tail_6)이 31일 뒤 그 꼬리 날에도 같은 자리로 선다(못 해내고 아직 안 맡은 손에게 한 번 — `*_again`은 맡으면 끝, `sister_hat_*`은 `knot.fathers_sword`로 S0과 함께 걸러짐). 그쪽이 꼬리를 옮기거나 새 꼬리를 만들면 사본은 S0 묶음 바로 뒤를 따라간다(T598 ③). 79일 뒤 문 자리 `first_blood_pre_gown`은 거름이 없어 맡은 손에게도 첫날 사연이 한 번 설 수 있다(T426 ⑧이 그 칸을 박음).
> ④ 노트를 합칠 때 ines 절의 S0 · 나오는 판 · S2 끝의 "(뼈대에 넘김)" 두 문장은 이쪽, S2~S4의 나머지는 그쪽. clara · emilio · bartolo 절의 S0 · 나오는 판도 이쪽.
> ⑤ T404: 01 × 대련 · 01 × 무장 해제가 둘씩 꽉 참 — 그쪽 2막 판이 바르톨로에 이 둘을 더 놓으면 걸림.
> ⑤′ 1~30일 날 파일의 차례: 2가 · 2나는 날마다의 닻(4 `spar` · 5 `court_beehive` · 6 `washer_ledger` · 7 `noble_baker` · 8 `first_blood_usurer` · 9 `proxy_challenge`) 바로 뒤, `day_11` 목록 끝에 `legs_only`(1일차 셋을 다 맡은 손에게 손님 둘만 남던 날을 채움 — D13). 그쪽이 같은 날 파일을 고쳤으면 합칠 때 줄 단위로.
> ⑥ T198 ⑪은 머리가 인물 id인 기억 플래그를 셈 밖에 둔다. 테스트 표 `RECALL_COPIES` · `PAIRED` 두 줄 · `REAL_TABLE` 아홉 · `ROW_COUNT` 224는 합칠 때 줄 단위로.
> ⑦ 합친 뒤 걷기 골든 `-Write` · `run_event_digest.ps1 -Write`를 한 번, `MIX_PINS`는 그 나무 값으로 다시.

## 다음 덧계획에 넘기는 것

- **R13h**(문밖 줄): 기억 사본은 S0과 같은 의뢰인 · 그림이라 문밖 띠의 얼굴 · 이름이 같다. 낌새 한 줄(`door_hint`)을 사본에도 둘지는 R13h가 고른다(S0과 같은 값이면 T598의 판 값 목록에 `door_hint`를 더한다).
- **R13i**(1~30일 다시 깔기): T598의 자리 규칙(S0 묶음 바로 뒤 · 1~30일 목록에 빠짐없이 · 사본이 든 날 자원은 1~30일 자리 자원 안)을 지킨다. 새 머리 날 16 · 20 · 28은 `tail_2` · `tail_6` · `tail_7`에 있던 기억 사본을 그대로 옮긴다 — 그 꼬리가 31일 뒤에만 남으면 꼬리에서 사본을 거둘지 고른다(거두면 D11의 받아들임이 풀림 · T598 ③과 걷기 골든을 함께). 1일차 셋을 맡은 경로의 손님 셋 · 불변식(T588 ⑥ · T599 ⑤)을 지키고, 11일차의 덧자리 `legs_only`(D13)와 `RECALL_ACCEPTED`의 줄은 다시 깔며 거둔다. "정확히 셋인 날"(6 · 8 · 9 · 10 · 13 · 24 · 27 · 29 · 30 — 바닥 경로)도 넘긴다. 이네스 같은 사연 둘까지(돌려보낸 손의 `throw_match`). 2가 · 2나의 날(7~9 · 4~7)과 날마다의 닻(v2)는 사다리 표가 정한 것이다 — 옮기면 T588의 날 집합을 함께. T404로 01 × 대련 · 무장 해제는 더 못 놓는다.
- **R13j**(편 고르기): 바르톨로를 상대로 대련 · 무장 해제는 못 쓴다(T404).
- **R13k**(진짜 판에 가산 · 첫 닿음): `first_blood`(1일차 — 칸 0) · `first_blood_again`도 칸 0. `feather_cut` · `sister_hat`의 사연을 T572에 맞게 고치면 그 사본(`feather_cut_again` · `sister_hat_topple` · `sister_hat_fair`)의 둘째 문단도 같이 고치고 `STORY_PENDING`에서 함께 뺀다(T598이 같이 듦을 본다). 가산을 S0에 얹으면 사본에도(판 값이 같아야 한다 — T598).
- **R13m**(점검): 판 R18 ③(손님이 기억해 반가웠나)의 볼 판 — 1~14일 새 가게로 1일차 이네스를 일부러 들키게 져 보고 4~7일차 2나를, 다른 저장에서 해내고 7~9일차 2가를, 15일차 3의 첫 문장을.
