# 계획 R11b — 차례 + 밀착에서 끝내기의 진짜 판 (`chains/lace_1`)

- 계획 번호: R11b (로드맵 `docs/plans/R11-fourth-bundle-roadmap.md` v1.2 — 2절 #3(51행) · #11(69행) · #15(73행), 4절 180행, 5절 E1(189행) · E5(193행), 6절 R11b 줄(205행), 9절 R11b 줄(257행), 위험 W6(274행) · W8(276행). 넷째 묶음의 둘째 덧계획 — 판 R14 앞에서 멈춘다(5303))
- 버전: **v1.1** (2026-12-15)
- 고침(v1 → v1.1, 검토 1회차 design REVISE D1 · tech REVISE T1 — 메인이 통과 조건대로): D1 — 5313 둘째 문단의 넷째 문장을 "무너뜨린 뒤 코앞에서 다리를 베시오."로(106 → 110자, 끝 부위를 글자로 — 사용자 2026-12-15 "모든 의뢰는 사연 글에서 조건을 전부 찾을 수 있어야 한다"), 0-6의 수, 1-4 `R11B_KEEP`에 조건 낱말 셋. T1 — 0-3 명령에 `-Tests close_avoid_tests,counter_pages_tests`(0-3 줄 · 확인 표). 권고 — 확인 절에 "C1부터 Full로 골린다" 한 줄, C3에 사용자의 새 요구를 결정 · `commissions.md` 사연 규칙 한 줄로(나머지 의뢰 훑기는 BACKLOG).
- 개발 단계: CLAUDE.md 9장 단계 밖 갈래(규칙 갈래 R — 진행 중 ②). 어느 단계로도 넘어가지 않는다.
- 작업 나무: `C:/godot/bravi-r02b`, 가지 `R11b-sequence-close`(바탕 `ae33ac1` — R11a 끝). 아래 경로는 모두 이 폴더 기준. `C:/godot/bravi`는 읽지도 고치지도 않는다. 스토리 나무 `C:/godot/bravi-096e2`는 읽기만(작업 0-2).
- 검토: 조건 · 사연 · 일정(36일차)의 판 — **design · tech 둘 다**(로드맵 6절 R11b 줄).

## 사용자 결정 필요

없음 — 판은 5302(S3 가 — `lace_1`), 가르치는 손과 "뛰어드는 상대에게도 그대로"는 5267, 값은 R08f 5049 · R09d 5130의 기본값 그대로, 글 · 테스트 이름 · 봇 문은 위임(로드맵 3절). 아래 둘은 **터질 때만** 메인이 선택창 하나로 묻는다(대신 고르지 않는다):

- ① **W6(위험 R1) — 08이 안 섬**: C2의 봇 문(5315)에서 아는 손 `r11blacestep`의 밀착 감점이 든 판이 6/60을 넘거나 그 손이 판을 못 끝내면(같은 절의 끝내는 수 문), 메인이 위험 R1의 대안 판을 고른다(위임). 대안이 서지 않으면 → (가) S3 나 — 이 계획의 C1을 되돌리고 BACKLOG R10c-5를 "스토리 몫"으로 옮김(로드맵 3절 119행) / (나) 문을 넘지 못한 그대로 두고 판 R15가 손맛으로 가림. 모르는 손 `r11blace`가 띠(≥ 30/60) 밖이면 묻지 않는다 — 5267 ③(뛰어드는 상대에게도 그대로)대로 두고 보고서 4번에 수만 적는다(5236 꼴).
- ② **위험 R2 — 36일차의 밀착 둘**: design 검토가 5316(같은 날 `veteran_1`과 밀착 둘)을 차단으로 들면 → (가) 5316 그대로(사다리 — 첫 피 + 밀착 뒤 차례 + 밀착) / (나) S3 나로 돌아감(위 ①의 (가)와 같은 되돌림). 이 겹침은 R10c가 `lace_1`을 뺀 까닭(5256)이었고 5302가 그 판을 골랐다.

## 근거

- **사용자 결정**(뒤집지 않는다): 5302(S3 가 — 다리 판 하나를 차례 판으로, `lace_1`), 5267 ①(차례 + 밀착에서 끝내기는 "다른 손") · ③(뛰어드는 상대에게도 그대로 — R10a-1 닫음), 5303(판 R14 앞에서 멈춤), 5304(R11x 선입력은 판 R14 뒤 — R11b의 봇 띠는 R11x가 다시 잰다).
- **판의 지금 꼴**(`data/commissions/chains/lace_1.tres`, 37행): `load_steps=8`, ext `1_commission` · `2_condition` · `3_target_part` · `4_opponent`(08) · `5_stage`(court) · `6_portrait`(lorenzo), sub `condition_legs`(10~14행 — `target_part = 5` · `graze_penalty = 0` · `hit_penalty = 30`), 사연 19~20행(첫 문단 ≈144자 · 둘째 문단 ≈126자 — 둘 다 110 넘어 쪽 넷, 이미 `MAX_PAGES` 4), `conditions` 26행, 덧조건 · 덤 없음, 한마디 31~34행(해냄 "게시판에서 내 이름이 내려왔소. …" · 거절 "알겠소. 이름은 걸린 채로 두지." · 못 해냄 "다리는 멀쩡하오. 내 이름은 레이스 옆에 그대로 걸렸소." · 반쯤 "이름은 내려왔는데 검사관이 피를 봤다더군. 벌금은 내 몫이오. 덜겠소."), 플래그 `chain.lace.1`. 이야기 자리 `data/tales/lace_1.tres`(`from_day` 36 · `decline_returns` 0 — 이 계획은 0줄).
- **본보기**: 시험 `data/trials/r10a_seq_close.tres`(넬라 × 03 — 몸통 스침 → 다리 유효타 + 밀착 30, `load_steps=13`, ext 여덟 · sub 넷). 진짜 차례 판 넷(R08f 5061 — 모두 상단 과녁 끝, 덧조건 없음), 진짜 밀착 판 둘(`chains/veteran_1` 07 · `chains/dyers_1` 03 — 첫 피 · 부위 본 조건).
- **상대 08 코르넬리아**(`data/opponents/opponent_08.tres`): 36일차는 6단(`tier_6` `from_day` 21 — 골든 always 줄 `lace_1/opponent_08/6`). 어느 공격에도 `dive` · `shove` 칸이 없다(Grep `^dive = true|^shove = true` — 03 · 04 · 07 · 14만). 고유 검술 송곳 가림(`cover_columns`) — 빈틈의 가린 세로줄을 닫지만 **무너지면 풀린다**(`docs/rules/duel.md` 65행), 한 줄은 늘 빈다. 버릇 `habit_slash` — `trigger = 3`(스친 부위) · `part = 2`(몸통) · `count = 3`, 반응 검사필 빗금(2타). `sword_side = 0` · `graze_sword_arm = 2` · `stagger_time = 1.5` · `posture_max = 9`(판은 `opponent_posture_max = 7` · `opponent_recover_posture = 3`). 칼 든 팔은 가운데 줄의 칼 쪽 베기(`duel.md` 30행) — 버릇의 몸통과 다른 칸이다.
- **붙음의 여유**(T535 ⑨, `tests/close_avoid_tests.gd` 160~204행): 밀착에서 끝내기 판을 가진 상대마다 단마다 "붙음 중하단 여유 ≥ 0.10초"를 단언한다. 여유 = `stagger_time` − (레이피어 `recover_time` 0.3 + 반응 0.25) − (`step_time` 0.3 + 0.25) − 밀착 예비(중하단 — `cut_windup` 0.35 × `close_windup_multiplier` 0.6 = 0.21) ≈ **0.19초**. `stagger_time`이 열네 상대 모두 1.5라 08도 03 · 07과 같은 수다(어림 — 작업 0-3이 로그의 `INFO T535 ⑨ 코르넬리아` 줄로 확인).
- **채점 코드**(0줄 고침): `SequenceCondition`(`scripts/commission/sequence_condition.gd` — 감점 기본 `order_penalty` 25 · `skip_penalty` 50 · `hit_penalty` 30, `live_meter`가 있어 **게이지 판**이다), `SequenceStep`(`part` · `need_hit`), `CloseFinishCondition`(`miss_penalty` 기본 30 — 판을 끝낸 마지막 ATTACK의 간격). 판의 흐름: 옛 지정 부위 다리 = 차례의 끝 부위이므로 다리 유효타 이벤트에서 처음 `check_end`가 선다(건너뜀이어도 끝 — R08f 5064의 뜻). 밀착 덧조건은 판을 끝내지 않는다 → **같은 손 · 같은 씨앗이면 판이 한 이벤트도 다르지 않고 점수 · 결과 글 · HUD만 다르다**.
- **화면 자리**: 덧조건이 선 게이지 판은 게이지 · 위 왼쪽 패널을 조건 글 밑으로 내린다(R10a 5227, 한도 조건 칸 다섯 줄 · 패널 바닥 200 — T554가 진짜 트리 전부를 잰다), T75는 그 판을 건너뛴다(5230). 카드 조건 줄 `COND_LINES` 3(`scripts/commission/commission_select.gd` 45행, `condition_lines` 836행). 카운터 말풍선은 counterfit 830x440 · 글 바닥 494(R11a 5306 · T562 — 덤이 있는 판만 잰다, 이 판은 덤 없음). `lace_1`의 카운터 장은 UI 장 목록(`tests/ui_shots.gd`)에 없다 — `tests/client_shots.gd` 29행 `counter-lorenzo`는 그림 찍기라 counterfit을 안 낸다. 카드 꼴 장은 `_counter_sequel(path, day, flags, note)`(1161행)로 선다.
- **데이터 규칙**(이 판에 자동으로 걸림): T514 ①③(`tests/sequence_tests.gd` 146~185행 — 단계 둘 이상 · 부위 다름 · 끝은 유효타 · 감점 > 0, 둘째 문단에 "먼저" · "그다음" · 금지 낱말 하나 — 5021 "칼끝도" · "스치지도" · "스쳐도"), T537 ①④(`close_avoid_tests.gd` 209~253행 — 밀착은 덧조건에만 · 하나 · 짝 표 ○, 둘째 문단에 "코앞" · "무너뜨린 뒤", 사연에 숫자 없음), T553(`meter_mod_tests.gd` — 게이지 판 덧조건 하나 이하 · 짝 표 SEQUENCE × CLOSE ○ 27행), T554, T559 ⑥(`pool_mod_tests.gd` 146~170행 — 같은 상대 같은 덧조건 종류 둘까지: 08의 밀착 판은 이 판 하나), T404(`chain_tests.gd` 455~476행 `_combo_key` — 차례는 첫 단계 부위를 열쇠에 붙임 → 새 열쇠 `close_finish_condition.gd` 덧 + `sequence_condition.gd:3` | `opponent_08.tres`, 다른 단위와 안 겹침을 작업 0-4가 봄), T601(`counter_pages_tests.gd` 213~264행 — 데이터 전체 평균 넘김 ≤ 2.0, `SOFT_MAX` 110은 "이보다 길면" 나눔), T117(`practice_screen_tests.gd`), T426(`character_tests.gd`).
- **#15 `_condition_sig`**: `lace_1`은 같은 판 사본 · foe 묶음 · 문 자리에 없다(`tests/story_tables.gd`에 `lace_1` 0건 — 25 · 26행은 `lace_2` · `lace_3`의 인물 줄, `data/` 아래 `lace_1*`는 의뢰 하나와 이야기 자리 하나뿐) → **서명은 고치지 않는다**(BACKLOG R08f-3 그대로). 작업 0-4가 다시 Grep.
- **노트가 인용하는 글**(`docs/story/characters.md`): 191행 '이번엔 내 돈으로 대리를 사겠소'(**둘째 문단**), 192행 "손님 이름을 입에 올리지 않는 멋(lace_1)"(둘째 문단 끝 "빌려 쓰이는 칼은 손님 이름을 입에 올리지 않소."가 받침). 194 · 201 · 224 · 231행은 판 이름 · 플래그만. 조건("다리")을 말하는 노트 줄은 없다 → **이 두 글을 남기면 노트는 0줄**.
- **일정**(`tests/golden/story_walk_100.txt` 36행): `walk,always,36,…,veteran_1/opponent_07/6|lace_1/opponent_08/6|usurer_hand_s1_done/opponent_06/6` — 앞 셋의 첫째 `veteran_1`이 이미 첫 피 + 밀착에서 끝내기 + 버릇 피하기(R09f, 둘째 문단 "무너뜨린 뒤 한 걸음 붙어, 그 양반 코앞에서"). R10c는 이 겹침으로 `lace_1`을 덧조건 풀에서 뺐다(5256). 겹침 규칙 5073(둘 다 한 번뿐인 판이면서 결과가 플래그를 가르는 날만 바꿈).
- **봇**(`tests/verify.ps1`): `lace1` · `lace1wrong`(333 · 334행 — `-Commission lace_1 -Opening 3 -Nine -Runs 60 -Tier 6 -Finisher low`, `-Stats` 목록, `stat,` · `score,` · `parts,`를 찍음 — 30 · 332행 주석), `r10aseq` · `r10aseqstep`(504 · 505행 — 아는 손 `-CloseFinish -FinishReact 0.25`), `washx` · `washxarm`(511 · 512행 — `-Counter arm`), 걸음 이름 표 128행, 거름 줄 583 · 585행. 받아치기 기본 `mid`는 `[공격 방향, 가운데]`(`tests/duel_stats.gd` 498행 — 칼 쪽에서 온 공격이면 칼 든 팔, 아니면 몸통을 스친다), `arm`은 칼 든 팔(487행). 송곳 가림을 읽는 봇은 가린 줄이면 빈 줄의 **가운데 줄**로 바꾼다(`tests/duel_bots.gd` 53행 — 다리를 먼저 스치지 않는다). `modscore,`의 "감점이 든 판"은 덧조건 감점만(723행 — 이 판은 밀착 하나), `score,`의 수는 덧조건 감점을 뺀 최종 점수(742행).
- **대본 채점**(`tests/score_script_tests.gd`): `ROW_COUNT := 171`(18행), T490 이름 "의뢰 쉰넷"(24행), `r10a_seq_close` 줄 471~476행(`_attack` · `_dist` · `close` — 이 꼴을 그대로 쓴다), `lace_2` 줄 328~331행(같은 연계). `lace_1` 줄은 지금 0.
- **고름**(`tests/impact.psd1` 38행 `commissions`): Tests = overlay · swap · swap_mod · pool_mod · swap_main · score_script · timed · meter_mod · extra_order, Ui = select-many · select-story · select-posture · counter-washer · counter-bet-falls. T514(`sequence_tests`) · T537 · T535(`close_avoid_tests`) · T404(`chain_tests`) · T601(`counter_pages_tests`) · T117(`practice_screen_tests`) · T75(`manuscript_tests`) · T426(`character_tests`)는 데이터 고침으로 안 골릴 수 있다 → 확인 절에서 `-Tests`로 더한다(R08f 28행 꼴).
- **번호 자리**: 결정 **5312~5318**(5295~5299는 판 R14의 답 몫으로 비움), 테스트 **T563**(로드맵 8절 — T562~T600). 작업 0-1이 두 나무에서 다시 본다.

## 목표와 범위

이번 작업으로 확인할 결과:

1. **36일차 `lace_1`이 차례 + 밀착에서 끝내기 판이다** — 본 조건 차례(칼 든 팔 스침 → 다리 유효타, 감점 25 · 50 · 30), 덧조건 밀착에서 끝내기 -30. 사연 둘째 문단이 먼저 · 그다음 · 칼끝도 · 무너뜨린 뒤 · 코앞을 말하고 110자 안이다. 첫 문단 · 해냄 · 거절 줄 · 플래그 · 이야기 자리는 글자까지 그대로.
2. **판의 흐름이 한 이벤트도 다르지 않다**(E1의 예외 = 이 판의 점수 줄만): 다른 의뢰의 채점 · 이벤트 골든, 걷기 골든(42 · 100 · 500 · `tale_walk_*`)이 글자까지 같고, 봇 `lace1`의 `stat,` 줄이 바꾸기 전과 글자까지 같다(`score,`만 다름).
3. **대본 줄로 셈을 못 박는다** — 차례를 지키고 밀착에서 끝냄 100 · 교전에서 끝냄 70 · 건너뛰고 밀착 50 · 어기고 밀착 75.
4. **봇으로 "다른 손"을 잰다** — 모르는 손(교전에서 끝냄)의 밀착 감점 판 ≥ 30/60(5236의 띠), 가르치는 손(무너뜨린 뒤 붙어서 끝내기 — 5267)은 감점 판 ≤ 6/60이고 판을 끝낸다, 두 손 모두 평균 판 길이 30~150초.
5. **화면에 든다** — 결투 화면 조건 칸이 다섯 줄 안(T554 — 게이지가 글 밑으로), 카드 조건 셋째 줄 안, 카운터 말풍선 830x440 안(새 장 `counter-lace-seq`의 counterfit + 눈 판정).

범위 밖: 판정 · 뇌 · 이벤트 열쇠 · 채점 코드(`scripts/` 0줄 — E1), 연계 ⑥의 다른 판(`lace_2` · `lace_3` · `lace_4`) · 매듭 · 문 자리 · `data/tales/` · `data/days/` 0줄, `docs/story/characters.md` 0줄(인용 글이 남음 — 근거), 덤 주문(이 판은 R11c 풀에서 빠짐 — 5316), 다른 진짜 차례 판 넷의 덧조건(S3 다 — 안 고름), 선입력 뒤 다시 재기(R11x의 몫 — 5304), 창 확인(playtester — 사용자가 청할 때만, 손맛은 판 R15).

## 설계 결정 (임시 — "메인이 대신 고름"(로드맵 3절 — 글 · 테스트 이름 · 봇 문은 위임). 5302 · 5267의 뜻을 바꾸는 고침은 위임 밖. 번호는 작업 0-1이 다시 본다)

| 결정 | 내용 | 까닭 | 되돌리기 |
|---|---|---|---|
| 5312 | **판과 조건**(E5): `lace_1`의 본 조건을 `SequenceCondition` 하나로 — 단계 `[칼 든 팔(3) 스침(need_hit false), 다리(5) 유효타(need_hit true)]`, 감점은 기본값(25 · 50 · 30 — 5049, 칸을 안 적음). 덧조건 `CloseFinishCondition` 하나 `miss_penalty = 30`(R09d 5130 · R10a 시험과 같은 값, 칸을 적음). 덤 주문 없음. `.tres` 꼴은 아래 "고친 뒤의 꼴" | 끝 부위 = 갈음 전 지정 부위(다리)라 판의 흐름이 그대로다(R08f 5064). 앞 단계를 칼 든 팔로 두면 08의 버릇(몸통 셋)과 칸이 갈려, 차례를 지키는 손이 버릇을 부르지 않는다 — 몸통으로 두면 차례의 첫걸음이 버릇의 첫 스침이 된다. 칼 든 팔 → 끝 부위는 진짜 차례 판 셋의 꼴이고(5061), 로드맵 2절 #3이 예로 든 꼴 | 판 단위 — `.tres` 한 파일, `git checkout` |
| 5313 | **사연 · 한마디**(E5 · W8 · 5058 · 5066): 첫 문단은 한 글자도 안 바꾼다(버릇 귀띔 "그 검사관은 제복을 세 번 스치면 검사필 빗금을 긋소." 포함). **둘째 문단**(110자 — 옛 126자, `SOFT_MAX` 110은 "이보다 길면" 나눔): "이번엔 내 돈으로 대리를 사겠소. 먼저 칼 든 팔을 스치고, 다리는 그다음이오. 그 전엔 칼끝도 대지 마시오. 무너뜨린 뒤 코앞에서 다리를 베시오. 빌려 쓰이는 칼은 손님 이름을 입에 올리지 않소." **반쯤**(38자): "다리엔 그었는데 부탁한 대로는 아니었소. 벌금은 내 몫이오. 덜겠소." **못 해냄**(32자): "이래서는 소용없소. 내 이름은 레이스 옆에 그대로 걸렸소." 해냄 · 거절 줄은 그대로 | 둘째 문단: T514 ③(먼저 · 그다음 · 칼끝도) · T537 ④(코앞 · 무너뜨린 뒤 — 가르치는 손 5139 꼴) · 숫자 없음, 노트 인용 둘(191 · 192행)을 남김. 110자 안이라 쪽이 넷 → 셋, 데이터 평균 넘김이 내려간다(W8 — R10c-7에 여유). 덜어 낸 글은 옛 "세관 이의는 검사관의 걸음을 멈춘 쪽이 낸다 하오" · "다리에 한 줄이면 …" · "장화를 준 자는 묻지 마시오" — 다리의 까닭은 첫 문단의 장화 밑창이 받친다. 반쯤: 옛 "검사관이 피를 봤다"는 교전에서 끝낸 판 · 건너뛴 판에서 거짓(5058) → 5066 꼴(끝 부위에 그었는데 부탁대로는 아님 — 0 초과면 다리 유효타가 있었으니 늘 참). 못 해냄: 옛 "다리는 멀쩡하오"는 다리를 맞히고도 감점이 다 깎은 0점에서 거짓(5066). 해냄 "게시판에서 내 이름이 내려왔소. …"는 모든 해냄 구간에서 참. 셋 다 `SETTLE_MAX` 56 안 | 글 단위 — 같은 파일 |
| 5314 | **작업 0의 가름 — 08이 선다**(E5 · W6, 데이터로): ① 뛰어들기 · 밀치기 칸 0(08은 스스로 붙지 않는다 — R10a-1의 까닭이 없다), ② 송곳 가림은 무너지면 풀려 마무리를 안 막고, 가린 줄이 있어도 한 줄은 늘 빈다, ③ T535 ⑨의 붙음 중하단 여유가 모든 상대와 같은 ≈0.19초(≥ 0.10), ④ 버릇(몸통 셋)이 차례의 칸과 겹치지 않는다. 봇으로 확인할 문은 5315 | R10a-1(로렌초가 뛰어들어 모르는 손도 밀착에서 끝남 — 11/60)의 반대 꼴이라 모르는 손이 교전에서 끝나 감점이 서야 한다. 사용자는 뛰어드는 상대에게도 두라 했으니(5267 ③) 08이 아니어도 막히지 않지만, 로드맵 E5는 뛰어들지 않는 상대를 고르라 했다 | 기록 |
| 5315 | **봇 걸음 둘 · 문**(E5 ③ · 6절 완료 기준 ③): `r11blace` = `lace1`과 같은 인자(모르는 손 — 받아치기 `mid`, 교전에 머묾), `r11blacestep` = 그 위에 `-Counter arm -CloseFinish -FinishReact 0.25`(가르치는 손 — 칼 든 팔을 스치며 무너뜨리고, 무너지면 한 걸음 붙어 다리). 둘 다 `-Bots`에서만(`-Stats` 목록 밖 — R09f 5178 꼴), 거름 `stat|score|modscore|dist|cover`. **문**: ⓐ `r11blace`의 `modscore,` "감점이 든 판" ≥ 30/60. ⓑ `r11blacestep`의 "감점이 든 판" ≤ 6/60. ⓒ 아는 손이 판을 끝낸다 — `r11blacestep`의 `score,` `100점 + 부분` ≥ `r11blace`의 `100점 + 부분` − 6(R11a 5308 D1 꼴), 그리고 `100점` ≥ 30/60(차례와 밀착을 다 지켜 끝내는 길이 선다). ⓓ 두 걸음의 `stat,` 평균 판 길이 30~150초, 시간 끝 판 ≤ 6/60. ⓔ `r11blace`의 `stat,` 줄이 작업 0-3의 `lace1` `stat,` 줄과 꼬리표까지 같다(같은 인자 · 같은 판정 — 2번 목표). ⓑ · ⓒ 밖이면 멈추고 사용자 결정 ①. ⓐ 밖이면 보고서 4번에 수만(5236 꼴) | 5236의 띠(≥ 30)와 `r10aseqstep`의 문(≤ 6)을 그대로 쓴다. 모르는 손에 `lace1`과 같은 인자를 두면 "판의 흐름 그대로"를 같은 걸음으로 함께 잰다. 아는 손에 `-Counter arm`을 얹는 까닭: 봇은 차례를 모른다(R08b-5) — `mid`는 칼 쪽 공격에만 팔을 스쳐 건너뜀(-50)이 섞이니, 가르치는 손의 차례를 따로 세운다. 30/60 · −6은 임시 | 걸음 둘 · 거름 한 줄 |
| 5316 | **같은 날 겹침 · 덤 풀**(4절 180행 · R08 W6): 36일차 앞 셋에 바꾼 판이 둘 선다(`veteran_1` 첫 피 + 밀착 + 버릇 피하기 · `lace_1` 차례 + 밀착) — **받아들인다**. 둘 다 연계 첫 판이고 결과와 상관없이 표시가 서니 5073의 바꿀 조건(둘 다 한 번뿐인 판이면서 결과가 플래그를 가름)에 안 든다. 순서가 사다리다 — 첫째 판이 "무너뜨린 뒤 한 걸음 붙어 코앞에서"를 첫 피로 가르치고(오래 붙으면 밀치는 07), 둘째 판이 같은 손을 차례 위에 얹는다(붙음을 벌하지 않는 08). 다른 날(100 · 500 골든의 always 줄)에 바꾼 판 둘 이상이 새로 서는 날은 0이어야 한다(`lace_1`은 36일차만 — 작업 0-5). `lace_1`은 **R11c의 덤 풀에서 빠진다**(로드맵 3절 119행 S3 가 — C3가 BACKLOG R10d-1에서 지움) | R10c가 같은 겹침으로 이 판을 뺐지만(5256) 그때는 덤 · 덧조건 판을 고르는 자리였고, 이번엔 사용자가 이 판을 골랐다(5302). 판 R15에서 36일차를 꼭 볼 판으로 둔다(로드맵 7절 229행) | 사용자 결정 ② |
| 5317 | **테스트 · UI 장 · 고름 표**: 새 T563(`tests/pool_mod_tests.gd` — 표 `R11B_FILES`, 아래 C1 1-4), T490 줄 넷(`ROW_COUNT` 171 → 175, 이름 "의뢰 쉰넷" → "쉰다섯"), 새 UI 장 `counter-lace-seq`(카드 꼴 36일차 — `_counter_sequel`, 목록 끝, `tests/run_ui_shots.ps1` 91행 `$count` 161 → 162), `tests/impact.psd1` 38행 `commissions` 규칙 Ui에 `'counter-lace-seq'`. 새 테스트 파일은 만들지 않는다(`impact.psd1` 줄기 걱정 없음 — `pool_mod_tests`는 C 조각 86행 · `commissions` 규칙에 이미 있음) | R10c의 T559 · T560이 "진짜 판 바꾸기"의 자리다. 덤 없는 판이라 T562(말풍선 셈)는 안 잰다 — 창의 counterfit이 판정(R10d의 교훈 — 장을 일찍 찍는다) | 테스트 · 장 단위 |
| 5318 | (C3) **확인** — 작업 0 · C1 · C2의 check 요약, T563 · T554 · T601 · T535 ⑨의 INFO 수, 봇 수, 눈 판정, 고친 값이 있으면 | 기록 | — |

## 작업 0 (구현 전, 메인 — 깨끗한 나무에서, Godot 없이가 기본)

| # | 할 일 | 기록 |
|---|---|---|
| 0-1 | `git -C C:/godot/bravi-r02b log --oneline -1`이 `ae33ac1`(또는 그 위 이 계획 파일의 커밋), 가지 `R11b-sequence-close`. 번호: `docs/DECISIONS.md`에 `^- 531[2-8]\.` 0건, `tests/`에 `T563` 0건 — 스토리 나무 `C:/godot/bravi-096e2`의 `docs/DECISIONS.md` · `tests/`도 같은 Grep 0건. 새 이름 Grep 0건(`*.gd` · `*.ps1` · `*.psd1`): `R11B_FILES` · `t563` · `LACE1_FIRST` · `r11blace` · `counter-lace-seq` · `_counter_lace_seq` · `LACE_1_PATH`. 모자라면 다음 빈 번호 | 보고서 1번 |
| 0-2 | **스토리 나무 겹침**: `git -C C:/godot/bravi-096e2 merge-base HEAD <이 나무의 main>`으로 갈림을 찾고 `git -C C:/godot/bravi-096e2 diff <갈림> HEAD --stat -- data/commissions/chains/lace_1.tres data/tales/lace_1.tres docs/story/characters.md tests/score_script_tests.gd tests/pool_mod_tests.gd tests/ui_shots.gd tests/run_ui_shots.ps1 tests/verify.ps1 tests/impact.psd1 tests/golden/story_walk_100.txt`. 볼 것: 그쪽이 `lace_1.tres`의 사연 · 한마디를 고쳤는지(고쳤으면 5313의 글을 그 글 위에 다시 세움 — 첫 문단 · 노트 인용은 그쪽 글 그대로, design 재검토), 그쪽 `characters.md` 191 · 192행이 같은지, 36일차 앞 셋이 같은지 | 지시문 · 알림 절 |
| 0-3 | **바탕**: `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r11b -Budget 450 -Bots lace1 -Tests close_avoid_tests,counter_pages_tests`(깨끗한 나무에서는 고른 테스트가 0이라 INFO 줄 둘을 찍을 테스트를 손으로 더한다 — T1. 전경, `PARTIAL`이면 다시). 기대 `CHECK: OK`(R11a의 끝 트리). `lace1`의 `stat,` · `score,` 줄을 그대로 적는다(옛 조건 — 5315 ⓔ와 C2의 견줌). 로그의 `INFO T535 ⑨ 코르넬리아 6단` 줄의 "붙음 중하단" 수(≥ 0.10이어야 — 5314 ③, 어림 0.19)와 `pagestat,` 줄(평균 넘김 — 지금 2.000 어림)을 적는다 | 보고서 2번 |
| 0-4 | **#15 · T404 미리 보기**(Grep만): `tests/story_tables.gd` · `tests/chain_tests.gd`의 `DOOR_SLOTS` · `GATED_ONE_OFFS` · 사본 · foe 표에 `lace_1` 0건(있으면 C1 앞에 `_condition_sig`(`tests/character_tests.gd` 692행 근처)를 단계 자원의 `part` · `need_hit`로 풀어 적게 먼저 고친다 — BACKLOG R08f-3). `data/commissions`에서 `opponent_08`을 거는 차례 판이 0인지(새 열쇠가 홀로임 — T404) | 보고서 1번 |
| 0-5 | **같은 날 다시 세기**(5316): `tests/golden/story_walk_100.txt` · `story_walk_500.txt`의 `walk,always,` 줄에서 앞 셋(아홉째 칸)에 바꾼 판(R08e · R08f · R09f · R10c · R10c ㄴ · R10d · R11a의 판 + `lace_1`)이 둘 이상인 날을 적는다(쓸 때 본 것: 36일차 `veteran_1` + `lace_1`). `lace_1`이 36일차 밖에 서는 줄이 있는지(이야기 자리라 못 만나면 다시 선다 — 다른 손의 줄 `tale_walk_100*.txt`도 Grep). 36일차 밖에 둘이 새로 서는 날이 나오면 5073대로 가르고 보고 | 보고서 2번 |
| 0-6 | **사연 길이 세기**(W8): 5313의 둘째 문단 · 한마디 둘을 `String.length()`로 센 수가 계획의 수(110 · 38 · 32 — 둘째 문단이 110을 넘으면 멈추고 메인에게 보고)와 같은지 — 구현자가 1-2에서 T563 ②의 INFO로 찍는다. 첫 문단의 길이(어림 144)도 INFO로 — 사연 전체 ≤ 280 | C1 뒤 ① |

## 작업 목록

### C1 — 데이터 · 테스트 · 장 (커밋 하나)

| # | 대상 | 할 일 | 완료 확인 |
|---|---|---|---|
| 1-1 | `tests/ui_shots.gd`, `tests/run_ui_shots.ps1`, `tests/impact.psd1` | **장을 먼저**(R10d의 교훈): 상수 `LACE_1_PATH := "res://data/commissions/chains/lace_1.tres"`, 함수 `_counter_lace_seq()` = `_counter_sequel(LACE_1_PATH, 36, [], "카운터: 36일차 — 멋쟁이 로렌초의 레이스(차례 + 밀착에서 끝내기, 코르넬리아 6단)")`, 장 목록 **끝**에 `["counter-lace-seq", _counter_lace_seq]`(앞 장의 상태를 안 건드림 — 183행 꼴). `$count` 161 → 162. `impact.psd1` 38행 Ui에 `'counter-lace-seq'`. **`.tres`를 고치기 전에** 확인 "C1 앞 장"을 돌려 옛 판의 말풍선 수를 적는다 | 옛 판의 counterfit 줄(말풍선 크기 · 글 바닥) |
| 1-2 | `data/commissions/chains/lace_1.tres` | 아래 "고친 뒤의 꼴"대로: 1행 `load_steps=8` → `13`, ext 줄을 여덟로(`3_target_part` 줄을 지우고 `3_seq` · `4_step` · `5_close`를 넣으며 상대 · 무대 · 그림의 id를 `6_opponent` · `7_stage` · `8_portrait`로), sub `condition_legs`를 지우고 `step_arm` · `step_legs` · `condition_sequence` · `modifier_close`, `conditions` 줄을 `condition_sequence`로, 그 뒤에 `modifiers` 줄, 사연 둘째 문단 · `fail_line` · `partial_line`을 5313 글로. 첫 문단 · 해냄 · 거절 · 값(자세 7 · 3 · 기본 40 · 팁 20 · 평판 · 흥정 별 3) · 플래그는 글자까지 그대로 | `git diff`의 바뀐 줄이 1행 · ext(타깃 줄 지움 · 상대 · 무대 · 그림의 id) · sub(하나 지움 · 넷 더함) · `opponent` · `stage` · `client_portrait`의 id · `conditions` · 새 `modifiers` · 사연 둘째 문단 · 한마디 둘뿐 |
| 1-3 | `tests/score_script_tests.gd` | `r10a_seq_close` 줄(471~476행) 뒤에 `lace_1` 넷(`CHAINS + "lace_1.tres"`): **"해냄"** `[_attack(4.0, AR.GRAZE, PART.SWORD_ARM), _dist(6.0, DT.Distance.CLOSE), _attack(8.0, AR.HIT, PART.LEGS, close)]` → 100 · **"교전"** `[_attack(4.0, AR.GRAZE, PART.SWORD_ARM), _attack(8.0, AR.HIT, PART.LEGS)]` → 70 · **"건너뜀 + 밀착"** `[_dist(6.0, DT.Distance.CLOSE), _attack(8.0, AR.HIT, PART.LEGS, close)]` → 50 · **"차례 어김 + 밀착"** `[_attack(3.0, AR.GRAZE, PART.LEGS), _attack(5.0, AR.GRAZE, PART.SWORD_ARM), _dist(6.0, DT.Distance.CLOSE), _attack(8.0, AR.HIT, PART.LEGS, close)]` → 75. 모두 `win` · 끝남 참(lo = hi). 주석 한 줄 "R11b(5312): 레이스 첫 판은 차례(칼 든 팔 → 다리) + 밀착 -30". `ROW_COUNT` 175, T490 이름 "쉰다섯" | T490 PASS(175줄 · 넷 모두 마지막 이벤트에서 `check_end`) |
| 1-4 | `tests/pool_mod_tests.gd` | 머리 주석에 T563 한 줄, `list()`에 `{"id": "T563", "name": "차례 + 밀착 진짜 판의 데이터: 단계 · 감점 · 덧조건 하나 · 덤 없음 · 첫 문단 그대로 · 둘째 문단 110자 · 노트 인용 · 한마디 · 카드 줄 수", "fn": t563_seq_close_data}`. 상수 `R11B_FILES := {"lace_1": {"steps": [[3, false], [5, true]], "miss": 30}}` · `LACE1_FIRST`(옛 첫 문단 글 그대로 — 1-2 전의 `.tres` 19행에서 옮김) · `R11B_KEEP := {"lace_1": ["이번엔 내 돈으로 대리를 사겠소", "손님 이름을 입에 올리지 않소", "제복을 세 번 스치면 검사필 빗금을 긋소", "칼 든 팔을 스치", "다리를 베", "코앞"]}`(뒤의 셋은 사연만으로 조건 셋을 찾게 하는 낱말 — 사용자 2026-12-15, D1. ③은 이 셋이 **둘째 문단**에 있는지도 본다). 본문 ①~⑥: ① 본 조건 하나 = `SequenceCondition`, 단계가 표와 같고 감점 25 · 50 · 30, 덧조건 하나 = `CloseFinishCondition` `miss_penalty` 30, `extra_order` 없음. ② 사연 ≤ 280 · 문단 둘 · 숫자 없음 · 첫 문단 = `LACE1_FIRST` · 둘째 문단 `length()` ≤ `DialoguePages.SOFT_MAX`, INFO로 두 문단 길이. ③ `R11B_KEEP`이 사연에 있음. ④ 한마디 넷 ≤ `ClientLines.SETTLE_MAX`, 반쯤에 "부탁한 대로는 아니었", 못 해냄에 "멀쩡" 없음. ⑤ `SelectScript.condition_lines(c)` ≤ `COND_LINES`. ⑥ INFO — 결투 화면 줄(`text_lines(describe, 16, 310.0)`) · 카운터 줄(`text_lines(describe_compact, 18, 790.0)`), T559 ⑦ 꼴 | T563 PASS, INFO 줄 셋 |
| 1-5 | (확인) | 확인 절 "C1 뒤 ①"(tests · 골든 · UI) → "C1 뒤 ②"(새 장을 남겨 눈 판정) | 그 절의 기대 |

**고친 뒤의 꼴**(`lace_1.tres` 1~30행 — 사연 · 한마디의 글은 5313, 그 밖의 `[resource]` 칸은 옛 줄 그대로):

```
[gd_resource type="Resource" script_class="Commission" load_steps=13 format=3]

[ext_resource type="Script" path="res://scripts/commission/commission.gd" id="1_commission"]
[ext_resource type="Script" path="res://scripts/commission/commission_condition.gd" id="2_condition"]
[ext_resource type="Script" path="res://scripts/commission/sequence_condition.gd" id="3_seq"]
[ext_resource type="Script" path="res://scripts/commission/sequence_step.gd" id="4_step"]
[ext_resource type="Script" path="res://scripts/commission/close_finish_condition.gd" id="5_close"]
[ext_resource type="Resource" path="res://data/opponents/opponent_08.tres" id="6_opponent"]
[ext_resource type="Resource" path="res://data/stages/court.tres" id="7_stage"]
[ext_resource type="Texture2D" path="res://assets/art/clients/lorenzo.png" id="8_portrait"]

[sub_resource type="Resource" id="step_arm"]
script = ExtResource("4_step")
part = 3
need_hit = false

[sub_resource type="Resource" id="step_legs"]
script = ExtResource("4_step")
part = 5
need_hit = true

[sub_resource type="Resource" id="condition_sequence"]
script = ExtResource("3_seq")
steps = Array[ExtResource("4_step")]([SubResource("step_arm"), SubResource("step_legs")])

[sub_resource type="Resource" id="modifier_close"]
script = ExtResource("5_close")
miss_penalty = 30

[resource]
script = ExtResource("1_commission")
client_name = "멋쟁이 로렌초"
dialogue = "<첫 문단 그대로>
<5313의 둘째 문단>"
opponent = ExtResource("6_opponent")
… (opponent_posture_max · opponent_recover_posture 그대로)
stage = ExtResource("7_stage")
client_portrait = ExtResource("8_portrait")
conditions = Array[ExtResource("2_condition")]([SubResource("condition_sequence")])
modifiers = Array[ExtResource("2_condition")]([SubResource("modifier_close")])
… (base_reward ~ decline_line 그대로, fail_line · partial_line은 5313, 플래그 그대로)
```

### C2 — 봇 · 재기 (커밋 하나)

| # | 대상 | 할 일 | 완료 확인 |
|---|---|---|---|
| 2-1 | `tests/verify.ps1` | 512행 뒤에 주석 한 줄 "Plan R11b decision 5315: lace_1 as sequence + close finish. r11blace = lace1 (the unknowing hand: mid counter, finishes at engage), r11blacestep = arm counter + step in on the stagger (the taught hand)." 과 `r11blace = @('-Commission', 'res://data/commissions/chains/lace_1.tres', '-Opening', '3', '-Nine', '-Runs', '60', '-Tier', '6', '-Finisher', 'low')` · `r11blacestep = @(… 같은 인자 …, '-Counter', 'arm', '-CloseFinish', '-FinishReact', '0.25')`. 걸음 이름 표 128행 끝에 `r11blace = 'run_duel_stats.ps1'; r11blacestep = 'run_duel_stats.ps1';`. 거름 줄 585행 뒤에 `if (@('r11blace', 'r11blacestep') -contains $step) { … '^(stat|score|modscore|dist|cover),' … }`. 30 · 332행 주석의 `lace1*` "parts," 말에 "(lace_1 is a sequence board since R11b: no parts line)"를 붙임(그 줄을 고칠 때만 — 이번엔 고침) | `check.ps1 -DryRun`이 표 어김 0(종료 코드 0) |
| 2-2 | (재기) | 확인 절 "C2 뒤 ①"(봇) · "C2 뒤 ②"(`-Long`). 5315의 문 ⓐ~ⓔ를 적는다. 판 길이 · 시간 끝 판 · `dist,`의 밀착 몫 · `cover,`의 걸린 몫 · `modscore,`의 본 조건 평균(차례 감점의 크기)을 보고서 2번에 | 5315 ⓐ~ⓔ |

### C3 — 문서 (커밋 하나, 코드 0줄)

| # | 대상 | 할 일 |
|---|---|---|
| 3-1 | `docs/DECISIONS.md` | 5312~5318(5318에 작업 0 · C1 · C2의 수) |
| 3-2 | `docs/rules/commissions.md` | 35행 "진짜 판 넷" → "진짜 판 다섯" + `chains/lace_1`(08 코르넬리아 — 칼 든 팔 → 다리, 덧조건 밀착에서 끝내기 30 — R11b 5312, 둘째 문단 "무너뜨린 뒤 코앞에서"). 65행 끝 "차례 + 밀착은 아직 진짜 판 없음(BACKLOG R10c-5)" → "차례 + 밀착의 진짜 판은 `chains/lace_1`(R11b — 36일차, 08은 뛰어들지 않는 상대, 봇 수는 5318)" |
| 3-3 | `docs/BACKLOG.md` | R10c-5 닫음(R11b 5312 · 5318), R10d-1에서 `lace_1`을 지움(S3 가 — 5316), R10c-7에 줄 하나(R11b 뒤 평균 넘김 — 0-3의 수 → C1 뒤의 수), 봇 띠가 R11x 뒤 다시 잼(5304)은 R11x 줄에 이미 있으면 0줄. 계획과 달리 한 것 · 띠 밖(ⓐ)이 있으면 새 줄 R11b-n |
| 3-4 | `docs/PROGRESS.md` · `docs/reports/R11b-sequence-close.md` · `docs/HANDOFF.md` | 끝에 경위, 보고서(10장 형식), HANDOFF 규칙 갈래 문단(다음 = 판 R14 앞에서 멈춤 — 5303) · 스토리 알림 모음(아래 "스토리 갈래에 알릴 것") |
| 3-5 | `CLAUDE.md` 9장 ② | 상태가 바뀔 때만 한 줄(R11a · R11b 끝 → 판 R14 앞에서 멈춤) — 메인 |

## 확인

메인이 차례대로 돈다. 자동 확인은 `tests\check.ps1`을 **전경**으로, `PARTIAL`이면 같은 명령을 다시(캐시에서 이어 감). 요약 25줄만 읽고, INFO 수는 요약의 `logs:` 폴더에서 `INFO T563\|INFO T554 ②\|INFO T535 ⑨ 코르넬리아\|pagestat,\|INFO T537 ⑤\|INFO T514`를 Grep해 적는다. 계획 번호가 안 바뀌니 `-Full`은 안 돌린다(판 R14 앞에서 멈춤 — 5303). 다만 C1의 1-1이 `tests/impact.psd1`(Full 목록)을 고치니 "C1 앞 장"부터의 실행은 통계 층까지 도는 Full로 골린다 — `PARTIAL`이 여러 번 나온다(같은 명령을 다시). C3 문서에는 사용자의 새 요구(2026-12-15 "모든 의뢰는 사연 글에서 조건을 전부 찾을 수 있어야 한다")를 결정 한 줄 · `docs/rules/commissions.md` 사연 규칙 한 줄로 남기고, 나머지 의뢰 전체를 훑는 일은 BACKLOG에 넘긴다.

| 때 | 명령 | 기대 |
|---|---|---|
| 작업 0-3 | `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r11b -Budget 450 -Bots lace1 -Tests close_avoid_tests,counter_pages_tests` | `CHECK: OK`, `lace1`의 `stat,` · `score,` 줄을 적음, T535 ⑨ 코르넬리아 붙음 중하단 ≥ 0.10, `pagestat,` 평균 넘김을 적음 |
| C1 앞 장(1-1 뒤 · 1-2 앞) | `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r11b -Budget 450 -Ui counter-lace-seq -Shots <스크래치패드>\r11b-c0` | `CHECK: OK`(새 장은 바탕 없음), 로그의 `counterfit counter-lace-seq` 줄(옛 판 — 말풍선 크기 · 글 바닥)을 적음 |
| C1 뒤 ① | `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r11b -Budget 450 -Tests sequence_tests,close_avoid_tests,chain_tests,counter_pages_tests,practice_screen_tests,manuscript_tests,character_tests` | `CHECK: OK` — tests FAIL 0(T563 · T490 175줄 · T514 · T537 · T535 ⑨ · T553 · T554 · T559 · T404 · T601 · T609 · T117 · T75 · T426), 이벤트 골든 same, UI OK · counterfit 실패 줄 0(`counter-lace-seq` ≤ 830x440 · 글 바닥 ≤ 494). INFO: `T554 ②` 진짜 게이지 + 덧조건 판 수가 하나 늘고 실패 0, `T537 ⑤` 의뢰 트리 밀착 판 2 → 3, `T514` 차례 판 +1, `pagestat,`의 평균 넘김이 0-3보다 작음(쪽 넷 → 셋), `T563 ⑥` 결투 화면 ≤ 5줄 · 카드 ≤ 3줄. `ui_shots.gd`가 바뀌어 UI를 넓게 고를 수 있다 — `PARTIAL`이면 같은 명령을 다시 |
| C1 뒤 ② | `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r11b -Budget 450 -Ui counter-lace-seq -Shots <스크래치패드>\r11b-c1` | `CHECK: OK`, 장 하나 — **눈 판정**: 새 하위 에이전트(sonnet)에게 `r11b-c0` · `r11b-c1`의 장 경로만 주고 판정 줄을 받는다(볼 것: 말풍선 넘침 · 잘림 0, 조건 글의 차례 줄과 덧조건 줄이 다 보임, 단추와 겹침 0, 깨진 글자 0). 메인은 장을 Read하지 않는다 |
| C2 뒤 ① | `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r11b -Budget 450 -Bots lace1,r11blace,r11blacestep` | `CHECK: OK`. `lace1`의 `stat,` = 작업 0-3과 글자까지 같음(`score,`만 다름), `r11blace`의 `stat,` = `lace1`의 `stat,`. 5315 ⓐ~ⓓ. `verify.ps1`이 Full 목록이라 통계 층까지 돈다 — `PARTIAL`이 몇 번 더(같은 명령을 다시) |
| C2 뒤 ② | `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn r11b -Budget 450 -Long` | `CHECK: OK` — 걷기 골든(42 · 100 · 500 · `tale_walk_*`) same, `storylong` OK. diff가 나면 멈추고 `golden_day_diff`로 36일차 줄뿐인지 가른다(R08f 꼴 — 점수 손은 조건을 `WalkScore`로 갈고 덧조건을 비우며, 기록 손은 유효타 없이 끝나 두 조건 모두 0점이라 같아야 한다) |

## 위험

- **R1 08이 안 섬(W6)** — 아는 손이 붙으면 08의 밀착 예비(× `close_tell_multiplier` 0.8)에 맞거나 엉킴으로 밀려 마무리를 놓쳐 5315 ⓑ · ⓒ를 못 넘으면: 메인이 대안 판을 고른다(위임). 후보(작업 0을 쓸 때 본 것 — 다리 · 몸통 지정, 덧조건 없음, R08 5-2의 "바꾸지 않는 판" 밖): `variants/court_beehive`(몸통 · 04 세라피나 · 5일차 — 1주차라 R09f R3와 부딪힘, 04에 뛰어들기 · 밀치기 칸 하나). 빠진 것: `dyers_3`(매듭 끝 판), `noble_baker`(`success_flags` 이야기 판), `legs_only*`(사본 묶음), `lace_3`(스토리 나무가 한마디를 고침 · 03 뛰어듦), `physician_2`(14 — 뛰어듦 칸 일곱). 대안이 1주차 판뿐이라 **사실상 사용자 결정 ①**로 간다.
- **R2 36일차의 밀착 둘**(5316) — 같은 날 둘째 판이 또 "붙어서 끝내기"라 새 손이 덜 새로울 수 있다. 사다리(첫 피 → 차례)로 읽히는지는 판 R15의 몫. design이 막으면 사용자 결정 ②.
- **R3 화면 줄 수** — "칼 든 팔"이 시험의 "몸통"보다 세 글자 길어 카드 조건이 넷째 줄로 넘거나(T563 ⑤) 결투 화면이 여섯 줄이면(T554) — 덧조건 글은 코드라 못 줄인다. 그때는 앞 단계를 몸통으로 바꿔 시험과 같은 길이로(5312의 까닭 — 버릇과 칸이 겹치는 대가, 사연 둘째 문단도 "몸통을 살짝"으로) — 메인이 고르고 design에 알림.
- **R4 걷기 골든이 움직임** — 걷기의 기록 손이 36일차에 유효타로 판을 끝내는 길이 있으면 점수가 달라질 수 있다(R08f는 같았다). C2 뒤 ②가 가른다 — 36일차 줄뿐이면 골든을 다시 쓰고 스토리 갈래에 알림, 그 밖이면 멈춤.
- **R5 W8 T601** — 둘째 문단을 110자 안으로 줄여 쪽이 하나 준다(평균 넘김이 내려감). 글을 다시 고치는 검토 답이 오면 0-6을 다시 센다 — 110을 넘기는 고침은 받지 않는다(넘기면 쪽 수는 그대로지만 이 묶음의 "110 넘는 문단을 새로 만들지 않는다" 규칙에 걸림).

## 스토리 갈래에 알릴 것 (로드맵 9절 R11b 줄 — HANDOFF 스토리 알림 모음에 한 문단)

- `data/commissions/chains/lace_1.tres`: 본 조건이 부위(다리) → 차례(칼 든 팔 스침 → 다리 유효타) + 덧조건 밀착에서 끝내기 30, ext · sub 블록이 갈림(`load_steps` 13). 사연 **둘째 문단**(5313 글) · `fail_line` · `partial_line`이 바뀜. 첫 문단 · 해냄 · 거절 · 값 · 플래그 · `data/tales/lace_1.tres`는 0줄. 그쪽이 이 판의 글을 고칠 계획이면 먼저 알려 달라(합칠 때 둘째 문단이 부딪힘).
- `docs/story/characters.md`: 0줄 — 191행 '이번엔 내 돈으로 대리를 사겠소'와 192행의 "손님 이름을 입에 올리지 않는 멋"을 받치는 글은 둘째 문단에 그대로 남는다. 덜어 낸 글("세관 이의는 검사관의 걸음을 멈춘 쪽이 낸다 하오" · "다리에 한 줄이면 …" · "장화를 준 자는 묻지 마시오")을 노트가 인용하면 알려 달라.
- 걷기 골든: 점수 손 · 기록 손 모두 같아야 한다 — 확인한 줄 `story_walk_100.txt` · `story_walk_500.txt` 36행, `tale_walk_100*.txt`의 36 · 136행(C2 뒤 ②). 그쪽 나무가 2막 골든을 다시 쓸 때 이 판의 줄은 안 움직인다.
- 같은 날: 36일차 앞 셋에 `veteran_1`(밀착 + 버릇 피하기)과 `lace_1`(차례 + 밀착) — 두 판의 순서를 바꾸는 일정 고침이 있으면 알려 달라(5316의 사다리).
- 덤: `lace_1`은 R11c의 덤 풀에서 빠졌다(BACKLOG R10d-1).
- 봇: R11x(선입력, 판 R14 뒤)가 `r11blace` · `r11blacestep`을 다시 잰다(5304). 그쪽 나무가 `tests/verify.ps1` · `score_script_tests.gd` · `ui_shots.gd` · `run_ui_shots.ps1` · `impact.psd1`을 고쳤으면 합칠 때 겹친다(R11a 5311 ① 꼴).
