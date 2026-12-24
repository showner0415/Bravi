# 계획 R13k4 — 순간 줄 넓히기 ㄴ (앞 몫: 3~13일차 판 여덟)

- 계획 번호: R13k4 (로드맵 R13의 덧계획 — 같은 번호 R13이라 `/clear` 자리 아님, 200k 규칙만)
- 버전: v2 (2026-12-24) — v1의 1회차 검토 차단 넷 수용(반박 없음)
  - **D1**(design): `return_hatter` 줄 1을 휩쓸기 · "따라가" 없이 받아넘긴 일 + 모자 · 피로 — D2 표.
  - **D2**(design): `return_hatter` 줄 2(투구 모욕에 묶음) · `washer_ledger` 줄 2(빨래 한 문장)를 다시 씀, 틀 목록에 뜻 틀 둘(+ PARRIED 수 세기 꼴) — D2 표 · 첫 항.
  - **T1**(tech): `porter_splash`의 B를 `-Guard wrong`(봇에 안 닿음) → `-Miss 0.2`(`wrong_height` → WRONG_GUARD), 걸음 이름 `r13k4splashmiss` — D1 표 · D4 · 작업 0 ③ · 확인 ② · W2.
  - **T2**(tech): `straw_credit` 줄 2를 BIG_FINISH → PARRIED `count 3`(무장 해제 판은 BIG_FINISH가 SUCCESS에 못 섬), T593 `_key_pairing`에 "무장 해제 판의 BIG_FINISH는 어김" 한 줄 + 반증 — D1 · D2 · 걸릴 시험 · 작업 2 · R13k5에 넘길 것.
  - 비차단 둘 받음: design(`after_hatter` · `customs_boots` 줄 1을 받아넘긴 수만 말하게) · tech(잼 표에 "걸음 → 돈 부름 폴더" 칸 — D4).
  - **2회차(v2) — design APPROVE · tech APPROVE**(상한 다 씀). 2회차의 비차단 둘을 메인이 받음(재검토 없음 — 승인 근거 안): design 신규 — `return_hatter` 줄 2의 "맨머리인 당신"(게임이 플레이어의 머리를 정한 적 없음)을 검토자의 글 "투구 없는 당신을 끝내"로(D2 표 · 틀 목록). tech 신규 — `straw_credit`의 PARRIED `count 3`은 06의 바탕 단에 여러 번 치는 패턴이 있으면 해낸 판 거의 모두에서 설 수 있다(PARRIED는 타격마다 셈): 보고서에서 `r13k4straw` · `r13k4strawjit`의 PARRIED `fired` 차를 보고 안 갈리면 BACKLOG R13k4-2에(R13k5가 `count 4`를 볼지).
- 개발 단계: 6단계 끝 뒤 규칙 갈래 · 퀘스트 다양화 — 여섯째 묶음 "의뢰 재미"(로드맵 `docs/plans/R13-commission-play-roadmap.md` 37행). 단계를 넘지 않는다.
- 작업 나무: `C:\godot\bravi-r02b`, 가지 `R13k4-moment-wide`(바탕 `22222edc` = R13k3 끝). 끊었으니(D0) 이 가지는 R13k4 몫만, R13k5는 새 가지.
- 검토: 둘 다(줄의 글 · 말투 · 걸린 것 — design / 열쇠 짝 · `count` 규칙 · 걸릴 시험 · 봇 인자 · 확인 — tech)
- **메인이 물을 것: 없음.** 범위 · 완료 기준은 묶음의 위임(로드맵 194행)으로 메인이 대신 고를 수 있는 것뿐이다(끝 절).

## 근거

- 넘겨받은 것: BACKLOG R13k3-1(1174 — ㄴ 판 전부 · `bet_head` UNTOUCHED), R13k3-4(1177 — T490 피 본 줄), 계획 R13k3 233~236("R13k4에 넘길 것"). 줄을 고르는 규칙은 결정 5536(R13k3 D4 첫 두 항, `docs/rules/commissions.md` 143행) — 다시 따지지 않는다.
- 열쇠의 참(`scripts/commission/moment_line.gd` 31~67): UNTOUCHED = 상대 STRIKE가 `count` 이상이고 그 가운데 스침 · 유효타 0, PARRIED = 받아넘김 `count` 이상, BIG_FINISH = `CommissionIntent` BIG_FINISH의 `finish == 1`(끝낸 칼이 `is_big` 공격의 창 안), FELL_GUARDING / FELL_ATTACKING = 마지막 맞음의 상황이 WRONG_GUARD / IN_ATTACK. 짝 규칙(`moment_tests.gd` `_key_pairing` 497~535): BIG_FINISH = 상대에 `is_big` ≥ 1, FELL_* = 져 주기 판, ONLY_PART = 지정 부위와 같은 `part`.
- 봇의 잼(`tests/duel_stats.gd` 984~1012): `holds`는 판마다 줄의 열쇠를 한 번씩 센다(줄의 글 · 차례와 무관 — 기록만 본다), `fired`는 `moment_words`의 첫 참 줄(SUCCESS 구간만, 아니면 `none`). 줄 `moment,<…>,runs=N,fired=<열쇠>:<n>;…|none:<n>,holds=<열쇠>:<n>;…`. 캐시 거름 `$botKeep`에 `moment`가 없어(BACKLOG R13k-2) 그 걸음이 돈 실행의 `logs:` 폴더에서만 읽힌다.
- R13k3가 잰 것(보고서 67~75): ㄱ 셋 줄 여섯 모두 닿음 · 판 셋 모두 갈림. `-Guard parry`에는 `-Miss`가 안 먹는다(받아넘김이 먼저) → 흔들림은 `-Jitter`로(R13k3 보고서 40행).
- 옛 정산 시험(R13k2-5의 교훈 — 진짜 판을 도는 시험을 먼저 훑음): `week_tests.gd` 495(`washer_ledger` 해냄 = 막기 8 · 맞음 0 → `success_line` 기대), `sequel2_tests.gd` 459 · 474(`customs_boots` 해냄 = 막기 3 · 맞음 0 → `success_line` 기대), `pair_tests.gd` 883 · 894(`after_hatter` 해냄 = 막기 2), `sequel_tests.gd` 526 · `sequel2_tests.gd` 457(`return_hatter` · `swarm_customs` 해냄 = STRIKE 0). 받아낼 만큼만 막은 기록에서 UNTOUCHED가 서면 앞의 둘이 깬다 → D3.
- 상대의 큰 칼질: 01~09 · 12~14 모두 `is_big` 공격이 있다(Grep `is_big = true`). 06 베아트리체 · 08 코르넬리아는 `attack_big_cut`("큰 베기", `weight 2.0`)이 바탕 줄과 모든 단의 `attacks`에 든다(`opponent_06.tres` 549~600, `opponent_08.tres` 616~667).
- 번호: 결정 **5540~5546**. 새 시험 번호는 안 쓴다(T639는 비워 둠 — T593에 규칙 두 줄(D3 · D2), T490에 줄 하나).

## 목표와 범위

이 계획이 끝나면 확인할 결과:

1. **ㄴ 판의 열쇠 표가 데이터로 선다**(D1): 열여덟 판의 종류 · 상대 · 그날의 단 · 큰 칼질 · 날 목록의 자리 · 열쇠 · B 손을 `data/`에서 다시 본 표. R13k3 D4 표와 다른 곳을 짚는다.
2. **3~13일차 판 여덟에 순간 줄 둘씩**(D2): `straw_credit` · `washer_ledger` · `after_hatter` · `return_hatter` · `busker_song` · `swarm_customs` · `customs_boots` · `porter_splash`. 줄은 5536의 규칙(걸린 것을 짚음 · 판끼리 틀을 나눠 쓰지 않음)을 지나고, T593이 진짜 판 스물셋을 본다.
3. **판마다 두 손 60판의 `fired` · `holds`가 보고서 표에 선다**(D4 — 적기만, 문 아님): 줄 열여섯의 닿음 · 판 여덟의 갈림, 갈림이 `none`에서만 난 판은 따로 표시.
4. **옛 정산 시험이 그대로 지난다**(D3): UNTOUCHED의 `count`는 그 판이 요구하는 받아냄 수보다 크다 — T593이 그 규칙을 지킨다.
5. **R13k3에서 넘어온 물음 넷에 답이 선다**: ① 06 · 08의 큰 칼질(D1) ② `bet_head` UNTOUCHED 그대로(D5) ③ T490에 `porter_bolt` 피 본 줄(D6) ④ 표 확정(D1).

범위 밖: R13k5 몫의 판 열(D0 · 끝 절), `scripts/` 0줄, 새 열쇠 종류 · 새 조건, 날 목록 · 걷기 문 · 핀, 스토리 나무 몫의 판(권고만 — 알림), 사람 손의 손맛(판 R18).

## 설계 결정

### D0 — 끊음 · 잼 줄이기 (5540, 메인이 대신 고름 ① ②)

**끊는다**: R13k4 = 3~13일차에 처음 서는 판 여덟(봇 걸음 16), R13k5 = 12~29일차 판 열(+ 사본 둘 · 짝 건너편, 걸음 20 어림).

| | 한 계획(열여덟 판) | 끊음(고름) |
|---|---|---|
| 봇 걸음 | 36(R13k3의 여섯 배) | 16 / 20 |
| 확인 부름(`-Budget 240 -TestJobs 2`) | 어림 7~10 — 이 컴퓨터(16GB · 여유 2~4GB)에서 PARTIAL이 길게 이어짐 | 어림 3~5 / 4~6 |
| 글의 검토 | 줄 서른여덟을 한 번에 — 2회 상한 안에 틀 겹침을 다 잡기 어렵다 | 열여섯 / 스물 남짓 |
| 메인 컨텍스트 | 로그 Grep 36 · 줄 표 · 보고서 — 200k 규칙에 걸릴 어림 | 한 번에 절반 |

- **앞 몫을 이른 날로**: 판 R18이 먼저 만나는 날(3~13)이고, 새로 쓰는 열쇠 꼴(FELL_* · BIG_FINISH)이 이 몫에 있어 잼의 길을 작은 쪽에서 먼저 시험한다. 12일차 `boar_drive` · `dance_beat`는 덧조건 판이라 같은 날 둘을 R13k5에 함께 둔다.
- 되돌리기 쉬움: 계획 경계일 뿐 — R13k5가 한 번 더 끊어도(R13k6) 같은 꼴.

**잼 줄이기**:

| 길 | 줄어듦 | 잃는 것 | 고름 |
|---|---|---|---|
| 사본은 한 판만(`sister_hat` 셋) | R13k5 걸음 4 | 없음 — T598(`regulars_tests` 198~215)이 사본의 판 값 · `moment_lines`가 S0과 같음을 지킨다. 기록이 같은 결투다 | **씀**(R13k5) |
| 같은 종류 × 같은 상대는 한 판만 | 걸음 2(`after_hatter` · `customs_boots` — 끌어내기 × 03) | 단이 2 · 4로 다르고 받아낼 수(2 · 3) · 끝 부위(손 · 다리)가 달라 두 손의 갈림이 판마다 다르다. 다른 판의 수를 빌리면 "판마다 열쇠 · 빈도"(R17-4)가 아니게 된다 | 안 씀 |
| B 손을 묶음마다 한 꼴 | 걸음 0(설계 · 검토만 줆) | 판에 맞춘 B가 열쇠를 더 잘 가른다 | **부분**: 기본 꼴은 A + `-Guard parry -Jitter 0.15`(R13k3 선례), 그 꼴로는 열쇠가 안 갈리는 셋(무장 해제 · 관중 앞에서 · 져 주기)만 따로(D4) |
| 60판 → 30판 | 시간 절반 | 문턱(닿음 10 · 갈림 20)이 60판에 맞춰져 있다 — 30판이면 5 · 10으로 바꿔야 하고, p≈0.5에서 두 손 차의 흔들림(표준오차)이 약 9%p → 13%p로 커져 갈림 33%p가 3.6 → 2.6 표준오차가 된다. R13k3 표와 나란히 못 본다 | 안 씀 |
| `-Long` 빼기 | 긴 걷기(storylong · 500일 골든) | 없음 — 순간 줄은 판 · 돈 · 평판 · 날 목록을 안 바꾼다. 묶음의 `-Full -Long`은 R13m | **씀** |

### D1 — ㄴ 열쇠 표 확정 (5541 — 물음 ① ④)

R13k3 D4 표를 데이터로 다시 봤다: 상대는 판의 `opponent`, 단은 그 상대 `tiers`의 `from_day`(바탕 = 1단)와 그 판이 날 목록(`data/days/day_NN.tres`의 `commissions`, 플래그로 거르기 전)에 선 날, 큰 칼질은 그날 단의 `attacks`에 `is_big` 공격이 드는가. 그 단은 지금 있는 걸음(`verify.ps1`)의 `-Tier`와 모두 같다.

| 판 | 종류 × 상대 · 그날 단 | 날 목록(자리, 0부터) | 큰 칼질 | 열쇠(첫 · 둘째) | B 손 | 몫 |
|---|---|---|---|---|---|---|
| `straw_credit` | 무장 해제 2 × 06 · 1단 | 3(7) | 있음(큰 베기 2.0) — 그러나 무장 해제 판이라 BIG_FINISH 못 씀(D2) | UNTOUCHED 3 · PARRIED 3(`disarms_needed` 2 + 1) | 흔들림 0.3 | **R13k4** |
| `washer_ledger` | 받아 주기 8 × 03 · 1단(+ 덤: 찌르기 금지) | 6(2, `tomaso_helped`) | 있음 | PARRIED 4 · UNTOUCHED 9 | 받아넘기는 손 | **R13k4** |
| `after_hatter` | 끌어내기 2 × 03 · 2단(끝 = 칼 든 손) | 7(0, `sided_hatter`) | 있음 | PARRIED 2 · UNTOUCHED 3 | 받아넘기는 손 | **R13k4** |
| `return_hatter` | 대련 3 × 02 · 5단 | 8(1, `sided_hatter`) | 있음 | PARRIED 3 · UNTOUCHED 3 | 받아넘기는 손 | **R13k4** |
| `busker_song` | 관중 앞에서(박수 2, 헛손질 2) × 06 · 3단 | 9(4) | 있음(큰 베기 2.0) | BIG_FINISH · UNTOUCHED 3 | 큰 칼질을 기다리는 손 | **R13k4** |
| `swarm_customs` | 대련 3 × 08 · 1단 | 10(0) | 있음(큰 베기 2.0) | PARRIED 3 · UNTOUCHED 3 | 받아넘기는 손 | **R13k4** |
| `customs_boots` | 끌어내기 3 × 03 · 4단(끝 = 다리) | 11(0) | 있음 | PARRIED 3 · UNTOUCHED 4 | 받아넘기는 손 | **R13k4** |
| `porter_splash` | 져 주기 × 02 · 7단(9일차는 6단) | 9(10) · 11(1) · 12(5) · 13(1) · 14(5) | 있음 | FELL_GUARDING · FELL_ATTACKING | 막기 높이를 틀리는 손(`-Miss`) | **R13k4** |
| `boar_drive` | **지정 부위(리본 = `target_part 1`, 모자 칸) × 09 · 1단 + 금지(`kind 1`)** — R13k3 표의 "첫 피"는 틀림 | 12(0) | 있음(크게 치받기) | ONLY_PART(1) · UNTOUCHED 3(바탕) | 막는 손(`driveblock` 꼴) | R13k5 |
| `dance_beat` | 첫 피 × 05 · 5단 + 금지(`kind 3`) | 12(1) | 있음 | UNTOUCHED · PARRIED(바탕) | 받아넘기는 손 | R13k5 |
| `sister_hat`(+ `_topple` · `_fair`) | 지정 부위 모자(1) × 06 · 6단 | 15(5) · 20(6) · 22(8) · 24(7) · 27(4) · 28(2) · 29(7) | 있음 | ONLY_PART(1) · UNTOUCHED(바탕) | 다른 부위를 스치는 손 | R13k5(사본은 같은 줄 — T598) |
| `pair_busker` | 차례 × 05 · 6단(짝) | 16(0) | 있음 | UNTOUCHED · PARRIED(바탕) | 받아넘기는 손 | R13k5 |
| `pair_straw` | **받아 주기 6 × 04 · 6단**(짝 건너편 — 날 목록에는 없음) | (16 — 짝으로) | 있음 | PARRIED · UNTOUCHED 7(D3) | 받아넘기는 손 | R13k5 |
| `draper_silk` | 지정 부위(`target_part 2`) × 06 · 6단 + 금지(`kind 0`) | 19(0) | 있음 | ONLY_PART(2) · UNTOUCHED(바탕) | 다른 부위를 스치는 손 | R13k5 |
| `straw_stall` | 관중 앞에서(박수 2) × 08 · 5단 | 19(1, `fulvio.side_taken`) | 있음(큰 베기 2.0) | BIG_FINISH · UNTOUCHED(바탕) | 큰 칼질을 기다리는 손 | R13k5 |
| `guild_hat` | 지정 부위 모자(1) × 02 · 7단 + 시간 창 | 22(0) | 있음 | ONLY_PART(1) · UNTOUCHED(바탕) | 다른 부위를 스치는 손 | R13k5 |
| `hive_pipe` | 차례 × 02 · 7단 | 26(0) | 있음 | UNTOUCHED · PARRIED(바탕) | 받아넘기는 손 | R13k5 |
| `dance_booth` | 끌어내기 × 08 · 6단 | 29(0) | 있음 | PARRIED · UNTOUCHED(바탕, `count`는 D3) | 받아넘기는 손 | R13k5 |

- **물음 ①**: `busker_song`(× 06) · `straw_stall`(× 08)은 그날 단에 큰 베기가 있고 관중 앞에서 판이라 유효타로 끝난다 — BIG_FINISH의 짝이 맞는다. `straw_credit`(× 06)도 큰 베기는 있지만 무장 해제 판이라 BIG_FINISH가 SUCCESS에 설 수 없다(`_judge_big`의 `finish == 1`은 마지막 ATTACK이 HIT이어야 하는데 그러면 `hit_penalty 40`으로 60점 — 팁 문턱 70 밑, D2) → 줄 2를 PARRIED로.
- R13k3 표와 다른 곳: `boar_drive`의 종류(지정 부위 리본 — ONLY_PART를 쓸 수 있다), `pair_straw`의 종류(받아 주기 × 04), `customs_boots`의 PARRIED 3(받아낼 수가 3이라 — R13k3 표는 2), `straw_credit`의 열쇠(BIG_FINISH → PARRIED 3)와 B(`-Miss` → `-Jitter 0.3` — R13k3 작업 0 ⑦), `porter_splash`의 B(아래 D4 — `-Throw <초>`는 늦게 넘어질 뿐 늘 공격 중에 맞아 FELL 둘을 못 가른다).
- R13k5 몫 행의 "(바탕)"은 R13k5 작업 0이 판 파일을 읽고 확정한다.

### D2 — R13k4 판 여덟의 줄 (5542)

`moment_lines`에 차례대로(첫 참 줄이 선다). 모두 `band = SUCCESS`(기본). 글은 초안 — 56자 · 말풍선 두 줄은 T593이 잰다(넘으면 같은 뜻으로 줄이고 보고서에 전 · 후). 말투는 판의 사연 · 한마디를 따른다(인물 노트 `characters.md`에 말투 칸은 없다).

| 판(의뢰인, 말투) | 줄 1 | 줄 2 | 걸린 것 |
|---|---|---|---|
| `straw_credit`(젬마, 해요) | UNTOUCHED `count 3` 「그 여자 칼끝이 소매 근처에도 못 왔대요. 하나뿐인 단골이랑 얼굴 붉힐 일도 없겠어요.」 | PARRIED `count 3` 「그 여자 칼을 받아넘기고 또 받아넘기셨대요. 밀짚 띠 엮는 손보다 바쁘셨겠어요.」 | 하나뿐인 단골 / 밀짚 띠 |
| `washer_ledger`(넬라, 해요 · 전해 들음) | PARRIED `count 4` 「받아넘길 때마다 세라피나가 장부 넘기던 손을 멈췄대요. 비겁하단 줄은 쓸 데가 없었고요.」 | UNTOUCHED `count 9` 「그날 입으신 옷은 빨래터에 가져와도 헹굴 데가 한 군데 없겠대요.」 | 장부 · 비겁 / 빨래터 · 헹굼 |
| `after_hatter`(굴리엘모, 합쇼 + 죠) | PARRIED `count 2` 「모자 구긴 그자 칼을 두 번은 튕겨 내셨답죠. 그 양반이 그 얘기에 웃었습죠.」 | UNTOUCHED `count 3` 「성나 뛰어든 칼이 반죽 치대듯 헛돌기만 했답죠. 그 양반 가게 문이 다시 열렸습죠.」 | 모자를 구긴 손 / 그 양반 가게 |
| `return_hatter`(베아트리체, 해요 + 잖아요?) | PARRIED `count 3` 「받아넘긴 그 양반 칼이 바람 맞은 모자챙처럼 휘청였다면서요? 씌운 모자엔 피 한 점 없고요.」 | UNTOUCHED `count 3` 「모자는 투구면 족하다더니, 그 양반 칼은 투구 없는 당신을 끝내 못 건드렸잖아요?」 | 모자 · 피 묻으면 못 팖 / "모자는 투구 하나면 족하다"는 모욕 |
| `busker_song`(풀비오, 해요 + 죠) | BIG_FINISH 「그 여자 큰 베기 끝에 한 칼로 끝내셨다죠. 제 노래 마지막 소절이 거기서 나왔어요.」 | UNTOUCHED `count 3` 「그 여자 칼이 끝내 박자를 못 맞췄다죠. 구경꾼들이 후렴 삼아 헛칼을 세더래요.」 | 노래 · 소절 / 구경꾼 |
| `swarm_customs`(체칠리아, 합쇼) | PARRIED `count 3` 「검사관 칼을 세 번이나 받아넘기셨다지요. 봉인 찍던 손이 한동안 무디겠습니다.」 | UNTOUCHED `count 3` 「검사관 칼이 몸에 내려앉을 자리를 끝내 못 찾았다지요. 우리 벌보다 날래셨습니다.」 | 봉인 / 벌 |
| `customs_boots`(코르넬리아, 하오) | PARRIED `count 3` 「받아넘긴 수가 셋은 된다고 들었소. 항구 법 문서 여백에 적어 둘 일이오.」 | UNTOUCHED `count 4` 「검사해 보니 귀하 옷엔 그자 칼이 지나간 흔적조차 없소. 깨끗한 통관이오.」 | 항구 법 / 검사관 |
| `porter_splash`(토마소, 합쇼) | FELL_GUARDING 「몇 번 막아 내시다 무너지셨다니 짐꾼들이 브루노 나리 칼이 세긴 세다고 수군댑니다.」 | FELL_ATTACKING 「칼을 내미시다 쓰러지셨다니 나리가 장화 흙탕물 일은 잊으셨답니다.」 | 짐꾼(짐 부리는 자리) / 장화 흙탕물 |

- **틀을 나눠 쓰지 않음**(5536): 지금 진짜 판 줄의 틀 — "옷깃 하나 못 스쳤다"(`first_blood`) · "한 번도 안 닿았대요"(`ines_topple`) · "허공만 갈랐다"(`master_sweep`) · "줄 하나 못 세웠다"(`bet_head`) · "한 번도 못 찔렀다" · "찌르는 족족 받아넘기셨다"(`porter_bolt`) · "받아넘기는 걸 … 봤다"(`first_blood`) · "받아넘기자마자"(`ines_fair`) · "크게 휘두른 틈에"(`feather_cut`) · "막다가 밀려 맞으신 걸로 봤대요" · "칼을 내다 한발 늦으신 걸로 보였대요"(`throw_match`) — 와 이 표의 줄끼리 같은 틀이 없게 골랐다(UNTOUCHED는 "근처에도 못 왔다" · "빨래터에서 헹굴 데가 없다" · "반죽 치대듯 헛돌다" · "투구면 족하다더니 투구 없는 이를 못 건드리다" · "박자를 못 맞추다" · "내려앉을 자리를 못 찾다" · "흔적조차 없다"). 구현자 · 검토자가 고칠 때도 이 목록과 견준다.
- **뜻 틀**(구절이 달라도 뜻이 같으면 같은 틀 — v2): ① "몸 · 옷에 자국이 없다" — 그 판에 묶인 꼴로만 쓴다: `customs_boots`(검사 · 통관 — "흔적조차 없소") · `washer_ledger`(빨래터의 헹굼). 아무 판에나 붙는 "몸엔 칼자국이 없다" 꼴은 안 쓴다. ② "칼이 빗나가기만 했다(~만)" — `master_sweep`("허공만") · `after_hatter`("반죽 치대듯 헛돌기만")로 이미 둘이고 둘 다 상대 03이라 더 안 쓴다. 가까운 `busker_song` 줄 2("후렴 삼아 헛칼을 세다")는 노래 · 후렴에 묶여 남기고, "구경꾼만 늘다" 꼴은 뺐다(v1 `return_hatter`). ③ PARRIED의 수 세기 — 받아넘긴 수는 열쇠의 참이라 줄마다 다른 꼴로: "찌르는 족족"(`porter_bolt`) · "세 번이나"(`swarm_customs`) · "수가 셋은 된다"(`customs_boots` — 세는 검사관) · "두 번은 튕겨 내다"(`after_hatter`) · "받아넘기고 또"(`straw_credit`) · "모자챙처럼 휘청"(`return_hatter`) · "때마다 곁 사람이"(`washer_ledger`). 같은 꼴 둘은 안 쓴다.
- **열쇠의 참만 말한다**(v2 — D1 · 비차단): PARRIED는 판 전체에서 받아넘긴 수만 센다 — 줄은 무엇을 받아넘겼는지(휩쓸기 · 뛰어든 칼 · 큰 베기) 단정하지 않는다. 휩쓸기는 패리가 없어(`docs/rules/duel.md` 96행) "휩쓰는 칼을 받아넘겼다"는 틀린 규칙을 가르친다.
- 돈 말 0: "값 · 팔렸다 · 셈" 꼴을 줄에서 뺐다(T593의 `MONEY_WORDS` 밖이어도 5536의 "돈 말 0"을 따름).
- `straw_credit`의 줄 2는 PARRIED `count 3`(v2 — T2): 무장 해제 하나에 받아넘김 하나가 드니(R04) 해낸 판은 늘 받아넘김 둘 이상 — `count`를 `disarms_needed` 2 + 1로 두어 받아넘김의 반격이 한 번은 손을 놓친 판에서만 선다(D3과 같은 뜻 — 해낸 판마다 서는 말이 되지 않게). 같은 무장 해제 판 `porter_bolt`는 `count 4`.
- **무장 해제 판에는 BIG_FINISH를 안 쓴다**(v2 — T2): `MomentLine`의 BIG_FINISH는 `CommissionIntent._judge_big`의 `finish == 1` — 끝 사유 CONDITION · 마지막 ATTACK이 HIT · 큰 칼질 창 안의 STAGGER_START(`commission_intent.gd` 102~118). 무장 해제 판은 손을 스치기만 해도(GRAZE) 끝나고, 마지막이 HIT이면 `DisarmCondition`이 `hit_penalty 40 × 유효타 1`을 깎아 60(`disarm_condition.gd` 51~58) — 팁 문턱 70 밑이라 SUCCESS 줄을 고르지 않는다. **T593에 한 줄**(`_key_pairing`의 BIG_FINISH 갈래, 513~515 뒤): 판의 `conditions`에 `DisarmCondition`이 있으면 "무장 해제 판의 BIG_FINISH는 SUCCESS에서 설 수 없다(5542)". 지금 BIG_FINISH를 쓰는 진짜 판은 `feather_cut` · `feather_cut_again`(지정 부위)뿐이라 아무 판도 안 깬다. 반증 하나(D3 반증 곁): `straw_credit` 사본(`_load_copy`)의 `moment_lines[1]`을 BIG_FINISH · SUCCESS(글은 v1 「그 여자가 힘껏 내리친 칼을 받아 쳐서 떨궜대요.」)로 바꾸면 `_rule_problems`가 비지 않는다 — 06에 큰 베기가 있어 "상대에게 큰 칼질이 없다" 갈래로는 안 걸리니 새 줄만 문다.
- `busker_song`의 BIG_FINISH: 박수 둘 뒤 큰 베기의 빈틈에 유효타로 끝낸 판(관중 앞에서 판은 유효타로 끝난다 — 위 흠이 없다).
- `porter_splash`의 FELL 둘은 서로 배타라 차례가 뜻을 안 바꾼다. 져 주기 조건이 둔 들키지 않는 두 길(`wrong_guard_suspicion 0` · `in_attack_suspicion 0`)을 그대로 짚는다.
- `MomentLine` `ext_resource`는 `master_sweep.tres` 꼴(`res://scripts/commission/moment_line.gd`, id `N_moment`), `load_steps` +3(ext 하나 · sub 둘). 열쇠 값: UNTOUCHED 3 · PARRIED 4 · BIG_FINISH 5 · FELL_GUARDING 6 · FELL_ATTACKING 7(`MomentLine.Moment` 차례).

### D3 — UNTOUCHED의 `count`는 받아낼 수보다 크게 (5543)

- **규칙**: 받아 주기(`HoldCondition.blocks_needed`) · 끌어내기(`ProvokeCondition.count`) 판의 UNTOUCHED 줄은 `count` ≥ 받아낼 수 + 1. 그 밖의 판은 3(R13k3 꼴).
- 까닭: 옛 정산 시험이 "받아낼 만큼만 막고 맞지 않은" 최소 기록으로 해냄 구간의 글이 `success_line`임을 단언한다(근거 — `week_tests` ③ 막기 8, `sequel2_tests` ① 막기 3). `count`가 받아낼 수와 같으면 그 기록에서 UNTOUCHED가 서서 두 시험이 깬다. 진짜 결투는 받아낸 뒤에도 끝낼 때까지 타격이 더 와서 `+1`은 사람 손에서 거의 늘 찬다. `master_sweep` · `bet_head`(끌어내기 2 · UNTOUCHED 3)는 이미 이 꼴이다.
- **T593에 한 줄**(`moment_tests.gd` `_key_pairing`에 `MomentLine.Moment.UNTOUCHED` 갈래): 판의 조건에 `HoldCondition`이 있으면 `m.count > blocks_needed`, `ProvokeCondition`이 있으면 `m.count > count` — 아니면 "UNTOUCHED count가 받아낼 수 이하(5543)". 반증 하나: `washer_ledger` 사본(`_load_copy`)의 UNTOUCHED 줄 `count`를 8로 바꾸면 `_rule_problems`가 비지 않는다. 지금 판(진짜 · 시험) 모두 지나야 한다.
- 되돌리기 쉬움: 규칙 줄 하나와 반증 하나. 되돌리면 두 옛 시험의 기대 글을 순간 줄로 고쳐야 한다.

### D4 — 봇: 판마다 두 손 60판 (5544)

걸음 열여섯(모두 판 데이터 그대로 · `-Opening 3 -Nine -Runs 60 -Moments`). A 손은 지금 있는 걸음의 인자를 그대로 옮긴다(단이 D1 표와 같음을 작업 0 ④가 확인).

| 걸음 | 판 | 인자(공통 뒤) | 옮긴 걸음 |
|---|---|---|---|
| `r13k4straw` | `variants/straw_credit.tres` | `-Tier 1 -Guard parry -Jitter 0.15 -Counter disarm -Finisher off` | `r13i2straw`(570) |
| `r13k4strawjit` | 같음 | 위의 `-Jitter`만 `0.3` | B(R13k3 `r13k3boltmiss` 꼴) |
| `r13k4ledger` | `variants/washer_ledger.tres` | `-Patient` | `ledger`(164) |
| `r13k4ledgerparry` | 같음 | `-Patient -Guard parry -Jitter 0.15` | B |
| `r13k4after` | `variants/after_hatter.tres` | `-Tier 2 -Finisher top -Habits -Route late -Provoke on` | `r08fhatwise`(442) |
| `r13k4afterparry` | 같음 | 위 + `-Guard parry -Jitter 0.15` | B |
| `r13k4return` | `variants/return_hatter.tres` | `-Finisher off -Tier 5` | `returnhat`(174) |
| `r13k4returnparry` | 같음 | 위 + `-Guard parry -Jitter 0.15` | B |
| `r13k4busker` | `variants/busker_song.tres` | `-Tier 3 -Guard read -Jitter 0.15 -Provoke recipe -Habits` | `r13i2crowd`(571) |
| `r13k4buskerbig` | 같음 | 위 + `-BigFinish` | B(작업 0 ②가 안 받는다고 보면 A + `-Guard parry -Jitter 0.15` — 헛손질에 더 속는 손) |
| `r13k4swarm` | `variants/swarm_customs.tres` | `-Finisher off -Aim last -Tier 1` | `swarm`(182) |
| `r13k4swarmparry` | 같음 | 위 + `-Guard parry -Jitter 0.15` | B |
| `r13k4boots` | `variants/customs_boots.tres` | `-Tier 4 -Finisher low -Habits -Route late -Provoke on` | `r09gbootwise`(492) |
| `r13k4bootsparry` | 같음 | 위 + `-Guard parry -Jitter 0.15` | B |
| `r13k4splash` | `variants/porter_splash.tres` | `-Tier 7 -Finisher off -Throw ready` | `r13bsplash`(537) — 풀린 뒤 공격 중에 맞는 손 |
| `r13k4splashmiss` | 같음 | `-Tier 7 -Finisher off -Miss 0.2`(`-Throw` 없음 — p와 `-Throw`는 작업 0 ③이 정함) | B — 막기 높이를 틀려 막는 중에 맞는 손(`duel_stats.gd` 601 `&"wrong_height"` → `duel_bots` 392 → `duel_core.gd` 541 `Situation.WRONG_GUARD`) |

- `verify.ps1`의 **세 자리**에(R13k3 D7 꼴): ⓐ 123행 스크립트 표 끝에 `r13k4… = 'run_duel_stats.ps1'` 열여섯 ⓑ 인자 표 609행(`r13k3boltalt`) 뒤, ASCII 주석 `# Plan R13k4 decision 5544: moment lines on eight day 3-13 boards (two hands each).` ⓒ 출력 거름 727행 뒤 한 줄 — `'^(stat|score|disarm|habit|throw|moment),'`. `impact.psd1` 0줄(R13k2 · R13k3 선례).
- **`porter_splash`의 B가 약한 까닭**: 지금 봇에 "막다가 지는 져 주기 손"이 없다(`-Throw`는 풀린 뒤 막지 않고 공격한다 — `duel_stats.gd` 18행, `--guard=wrong`은 guard 함수 593~601에 갈래가 없어 봇에 안 닿는다 — v1의 틀림). `-Miss p`는 `-Throw` 없이 막다가 높이를 틀려 맞으니 마지막 맞음이 WRONG_GUARD로 서지만, 일부러 지지 않아 넘어짐은 쌓인 맞음에서만 오고 그 때가 져 주기 게이지(`pending`)와 안 맞으면 이른 넘어짐 · 막기 부족 의심으로 SUCCESS에 덜 닿을 어림이다 — 그러면 `holds` FELL_GUARDING은 차고(닿음) 갈림은 `none`에서만 날 수 있다. 그대로 적고 BACKLOG에 도구 갈래 후보("막다가 지는 져 주기 봇 — `--throw`의 막기 갈래")를 남긴다(이 계획은 `tests/duel_stats.gd`를 안 고친다 — Full 경로라 확인이 커진다).
- **잼 보고 꼴**(R13k3 2절 표 + 두 칸): 판마다 A / B의 `fired`, 줄마다 두 손 `holds` 합(닿음 ≥ 10), 판의 갈림(|fired 차| ≥ 20인 열쇠), **갈림이 `none`에서만 났는가**, 두 손의 100점 수(`stat,` · `score,` 줄), **걸음 → 돈 부름의 `logs:` 폴더**(v2 — tech 비차단: R13k5에서 Grep할 폴더를 바로 찾게). `straw_credit`의 두 손은 받아넘기는 손의 흔들림만 다르다 — UNTOUCHED(맞음 0)는 흔들림이 크면 덜 서고, PARRIED 3은 반격이 손을 놓친 판에서 선다. 문 아님 — 못 닿은 줄 · 안 갈린 판 · `none`만의 갈림은 BACKLOG(R13k4-2)에 적고 R13k5(또는 R13m)가 열쇠를 볼지 정한다.

### D5 — `bet_head`의 UNTOUCHED는 그대로 (5545, 메인이 대신 고름 ④ — 물음 ②)

- 두 손 모두 11/60 · 닿음 22(문턱 10 위)이고 판의 갈림은 PARRIED(0 대 37)가 이미 낸다. 밀치기 판에서 한 판 내내 안 맞기는 드문 일이라 드물게 서는 칭찬은 "아무 손에나 하는 말"(R17-4 ㄷ)이 아니다. 바꾸면 걸음 둘(`r13k3bet` · `r13k3betparry`)을 다시 돌려야 하는데 더 나은 짝 열쇠가 없다(BIG_FINISH는 머리로 끝내는 판의 끝과 겹친다).
- 나(바꿈)면: R13k5가 `bet_head`의 둘째 줄을 BIG_FINISH로 바꾸고 두 걸음을 다시 잰다.

### D6 — T490에 `porter_bolt` 피 본 줄 (5546 — 물음 ③, BACKLOG R13k3-4)

- `score_script_tests.gd` 644행 뒤에 한 줄: `rows.append(_row(bolt_known, "피 봄", <_gap(5.0, 1.5, AR.GRAZE)> + [_attack(8.0, AR.HIT, PART.TORSO)] + <_gap(12.0, 1.5, AR.GRAZE)>, win, 60, 60, true))`. 기대 점수의 셈: 무장 해제 둘이 찼으니 `100 − hit_penalty 40 × 유효타 1 = 60`, 짧은 틈 누름 0(두 `_gap`의 회수 1.5초는 `min_margin 0.5` 위)이라 `short_penalty` 0 — `disarm_condition.gd` 48~58. 60은 팁 문턱 70 이하라 반쯤 구간이다. `ROW_COUNT` 238 → 239.
- T490이 60 밖을 내면 구현자는 값을 맞추지 않고 실제 수를 보고한다(메인이 그 줄을 빼거나 셈을 다시 본다).

## 걸릴 시험 (R13k2-5 — 진짜 판을 도는 시험을 먼저 훑음)

| 시험 · 표 | 자리 | 고침 / 기대 |
|---|---|---|
| T593 `REAL_TABLE` | `moment_tests.gd` 37 | **고침** — 여덟 더함(열다섯 → 스물셋) |
| T593 `_key_pairing` | `moment_tests.gd` 497~535 · 반증 409~428 꼴 | **고침** — D3 규칙 한 줄(UNTOUCHED) · D2 규칙 한 줄(무장 해제 판의 BIG_FINISH) · 반증 둘 |
| T490 · `ROW_COUNT` | `score_script_tests.gd` 18 · 644 | **고침** — D6 |
| `week_tests` ③ 넬라 해냄(막기 8) | `week_tests.gd` 495 · 504 | 기대 PASS — UNTOUCHED `count 9` > 막기 8, PARRIED는 막기 기록에서 안 섬 |
| `sequel2_tests` ① `customs_boots` 해냄(막기 3) | `sequel2_tests.gd` 459 · 474 | 기대 PASS — UNTOUCHED `count 4` > 3 |
| `pair_tests` ⑤ `after_hatter` 해냄(막기 2) | `pair_tests.gd` 883 · 894 | 기대 PASS — UNTOUCHED `count 3` > 2 |
| `sequel_tests` ① `return_hatter` · `sequel2_tests` ① `swarm_customs`(STRIKE 0) | `sequel_tests.gd` 526 · `sequel2_tests.gd` 457 | 기대 PASS — 타격이 없어 UNTOUCHED · PARRIED가 안 섬 |
| T598 · `character_tests` ⑧ | `regulars_tests` · `character_tests` | 기대 PASS — 여덟 판 모두 기억 사본 · 문 자리 사본의 S0이 아니다(`story_tables.gd` `RECALL_COPIES` · `DOOR_SLOTS` Grep 0, `variants/<판>_*.tres` 0) |
| `client_line_tests` · `reputation_tests` · `day_tests` · `extra_order_tests` · `flourish_tests` · `disarm_tests` | 판 이름 표 · 길이 · 값 | 기대 PASS — 한마디 · 사연 · 값을 안 고친다(`moment_lines`를 보는 줄 Grep 0) |
| 걷기 골든 · UI | `story_walk_42` · `_100` · UI 191장 | 기대 same — 줄은 걷기의 판 · 돈 · 평판을 안 바꾸고(R13k3에서 줄을 얹은 9일차 `master_sweep`의 날이 안 바뀜) 카운터 화면에 순간 줄이 없다 |

- 작업 0 ①이 한 번 더 훑는다: 여덟 판 이름 · `load_tree(COMMISSION_DIR)`를 도는 시험 가운데 정산 글을 단언하는 줄(`success_line` 견줌 · `["words"] ==` · `["reaction"] ==` · `reaction_words`). 표에 없는 자리가 나오면 **먼저 `count`를 올려 피할 수 있는지**(D3의 뜻 안에서) 보고, 안 되면 그 시험의 기대 글을 순간 줄로 고쳐 보고서에 적는다(계획은 그대로).

## 작업 목록

**차례**: 작업 0 → 1~4 → 확인 ① → 커밋 C1 → 작업 5(문서) → 커밋 C2.

| # | 대상 | 할 일 | 완료 확인 |
|---|---|---|---|
| 0 | 읽기만(구현자 ① ~ ④, 메인 ⑤) | ① "걸릴 시험" 끝 줄의 Grep ② `tests/duel_stats.gd`에서 `--big-finish`가 `--provoke=recipe` · `--guard=read`와 함께 받아지는지(거절하는 `print("stat,…")` 줄 Grep) — 안 되면 `r13k4buskerbig`을 D4의 갈래로 ③ 고른 B(`r13k4splashmiss` — `-Miss 0.2`, `-Throw` 없음)가 WRONG_GUARD 마지막 맞음을 내는가: `duel_stats.gd` 601 `&"wrong_height"` → `duel_bots` 392 → `duel_core.gd` 541 `Situation.WRONG_GUARD`의 길 · `porter_splash`의 `wrong_guard_suspicion 0`(판 파일 13행) · 져 주기 조건이 게이지 전의 넘어짐을 어떻게 세는지(`throw_undetected_condition.gd`)를 읽고, p(0.2 그대로 / 다른 값)와 `-Throw <초>`를 붙일지 정해 D4 걸음 인자로 ④ D4 열여섯의 A 인자가 옮긴 걸음과 같고 `-Tier`가 D1 표의 단과 같은지 ⑤ 메인: `git -C C:\godot\bravi-r02b diff --stat 7a712c1b story-130 -- <여덟 판 경로> tests/moment_tests.gd tests/score_script_tests.gd tests/verify.ps1`(스토리 나무가 같은 파일을 고쳤는가 — 알림 ②) | 보고서 "작업 0"에 다섯 줄 |
| 1 | `data/commissions/variants/` 여덟(`straw_credit` · `washer_ledger` · `after_hatter` · `return_hatter` · `busker_song` · `swarm_customs` · `customs_boots` · `porter_splash`) | D2 — `moment_lines` 둘씩 · `ext_resource` · `load_steps` +3. 다른 칸은 0줄 | T593 PASS(INFO의 "가장 긴 줄" · 셈 높이를 판마다 보고) |
| 2 | `tests/moment_tests.gd` | `REAL_TABLE` 여덟 · D3 규칙 한 줄 · D2 규칙 한 줄(무장 해제 판의 BIG_FINISH) · 반증 둘 | T593 PASS · 반증 둘이 문다 |
| 3 | `tests/score_script_tests.gd` | D6 줄 하나 · `ROW_COUNT` 239 | T490 PASS(60 · 60) |
| 4 | `tests/verify.ps1` | D4 걸음 열여섯 — 세 자리 | `check.ps1 -DryRun`의 표 검사 OK · 확인 ①에 걸음마다 `moment,` 줄 |
| — | 메인: `git -C C:\godot\bravi-r02b diff --stat`이 위 열한 파일 밖을 안 건드림 | | 보고서 "한 일"의 파일 목록 |
| — | **커밋 C1**(작업 1~4 — 확인 ① 뒤) | | |
| 5 | 문서 | 아래 "문서" | — |
| — | **커밋 C2**(문서 — 메인) | | |

## 확인 (verifier — 메인은 요약과 로그 줄만)

세션 모델이 Fable이라 메인은 `check.ps1`을 직접 돌리지 않고 verifier에게 **한 명령**을 맡긴다. PowerShell 도구 `timeout` 600000 · 전경, `PARTIAL`이면 같은 명령을 다시(캐시에서 이어 감 — BACKLOG R13k3-5: 지시문에 `timeout`을 박는다).

| # | 언제 | 명령(한 줄) | 기대 요약 |
|---|---|---|---|
| ① | 작업 1~4 뒤 | `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-r02b\tests\check.ps1 -Turn rules -Budget 240 -TestJobs 2 -Bots r13k4straw,r13k4strawjit,r13k4ledger,r13k4ledgerparry,r13k4after,r13k4afterparry,r13k4return,r13k4returnparry,r13k4busker,r13k4buskerbig,r13k4swarm,r13k4swarmparry,r13k4boots,r13k4bootsparry,r13k4splash,r13k4splashmiss` | `CHECK: OK`(어림 3~5 부름). tests ALL PASS(`verify.ps1`이 Full이라 전부) · storygold 42 · 100 same · ui same(DIFF 0) · 봇 열여섯이 돎(문 없음). `-Long` 안 씀(D0) |
| ② | ①에서 `r13k4buskerbig`이 인자를 거절했을 때, 또는 `r13k4splashmiss`가 돌았지만 그 줄의 FELL_GUARDING `fired` · `holds`가 둘 다 0일 때만 | `r13k4buskerbig`은 작업 0 ②의 갈래로, `r13k4splashmiss`는 `-Miss`를 0.4로(한 번만) 바꾼 뒤 ①과 같은 명령(나머지 봇은 캐시). 그래도 FELL_GUARDING `holds` 0이면 B를 비운다(W2) | `CHECK: OK` |

- **`moment,` 줄은 verifier에게 옮기게 하지 않는다**: 메인이 부름마다 요약의 `logs:` 폴더에서 Grep — `pattern "^(moment|stat|score|throw|disarm),"`, `glob "main-bot-r13k4*"`(부름이 여럿이면 걸음이 돈 부름의 폴더 — 캐시 `C:\godot\.bravi-verify-cache\k1-<열쇠>\<판>\bot.<걸음>.txt`에는 `moment`가 안 남는다, BACKLOG R13k-2). 줄의 꼴: `moment,<이름>,<종류>,opening=3<꼬리>,runs=60,fired=<열쇠>:<n>;…|none:<n>,holds=<열쇠>:<n>;…`.
- **기대 밖이면 멈춤**: 골든 · UI가 same이 아니면 원인을 보고(줄이 걷기 · 화면을 바꿀 길이 없어야 한다 — W4). 테스트 실패는 W1 · W5.
- 새 찍기 장 · UI 글 기록 없음: 카운터 화면에는 순간 줄이 안 서고, 정산 말풍선의 두 줄은 T593이 실제 글꼴로 잰다(R13k3 선례). 정산 화면에서 사람 눈으로 본 적은 없다 — 보고서 "확인 못 한 것".

## 문서 (C2 — 메인)

- `docs/DECISIONS.md` 5540~5546(D0~D6 — 잰 값으로: 걸음 수 · 부름 수 · 판마다 두 손 `fired` · 가장 긴 줄).
- `docs/rules/commissions.md` 142행(줄 얹은 판에 R13k4 여덟 — `REAL_TABLE` 스물셋), 143행(UNTOUCHED `count` 규칙 5543 한 줄 · 무장 해제 판에 BIG_FINISH 안 씀 5542 한 줄 · 나머지 1~30일 판은 R13k5).
- `docs/BACKLOG.md`: R13k3-1에 끝맺음(R13k4 여덟 · 나머지 R13k5 → 새 R13k4-1), R13k3-4 닫음(D6). 새 줄: R13k4-1 [R13k5] D1 표의 R13k5 몫 열(+ 사본 둘 · `pair_straw`), R13k4-2 [R13k5 · R13m] 이 계획 잼에서 못 닿은 줄 · 안 갈린 판 · `none`만의 갈림(`porter_splash` 어림), R13k4-3 [도구 갈래 후보] 막다가 지는 져 주기 봇(D4).
- 로드맵 37행 R13k 줄 꼬리에 "R13k4(순간 줄 ㄴ 앞 몫 — 끝) · R13k5(ㄴ 뒤 몫)".
- `docs/PROGRESS.md` 끝 · 보고서 `docs/reports/R13k4-moment-wide.md`(D1 표 · 줄 표 · 두 손 `fired` 표 · 가장 긴 줄) · `docs/HANDOFF.md` 규칙 갈래 문단(다음은 R13k5) · 스토리 알림 블록(아래). `docs/story/characters.md` 0줄(나오는 판이 안 바뀜). CLAUDE.md 0줄(R13m).

## 위험

- **W1 표에 없는 옛 정산 시험이 문다**: "걸릴 시험" 끝 줄의 차례(먼저 `count`, 안 되면 기대 글). 판의 뜻에 맞는 `count`로 못 피하는 시험이 셋을 넘으면 멈추고 보고.
- **W2 봇 인자 거절 · B가 열쇠에 안 닿음**: 확인 ②. 대신할 손도 없으면 그 판은 B를 비우고(A만 잼) 보고서에 수 — 줄은 그대로 둔다(문 아님). `porter_splash`는 `-Miss 0.4`로도 FELL_GUARDING `holds` 0이면 B를 비우고 FELL_GUARDING 줄은 사람 손(판 R18)에만 맡긴다고 보고서에 적는다(BACKLOG R13k4-3).
- **W3 시간 · 메모리**(이 컴퓨터): 부름이 여섯을 넘으면 줄일 차례 — `r13k4bootsparry` · `r13k4boots` → `r13k4swarmparry` · `r13k4swarm`(뺀 판은 줄을 되돌려 R13k5로, `REAL_TABLE`도 그만큼). `r13k4splash*` · `r13k4busker*`(새 열쇠 꼴) · `r13k4straw*`(T593 새 무장 해제 줄의 첫 진짜 판)는 안 뺀다.
- **W4 골든 · UI가 바뀜**: 멈춤 — 순간 줄이 걷기 기록이나 카운터에 실리는 길이 있다는 뜻이라 원인 날 · 장을 보고.
- **W5 줄이 두 줄을 넘음**: 같은 뜻으로 줄여 보고서에 전 · 후(걸린 것 낱말은 남긴다).
- **W6 스토리 나무와 합칠 때**: 작업 0 ⑤의 결과대로 — 그쪽이 같은 판 파일을 고쳤으면 행의 합. T593의 새 규칙은 그쪽 받아 주기 · 끌어내기 판 줄에도 걸린다(알림 ③).

## R13k5에 넘길 것

- **R13k5 = 순간 줄 넓히기 ㄴ 뒤 몫**: D1 표의 R13k5 열 — `boar_drive` · `dance_beat`(12) · `sister_hat` 셋(15~) · `pair_busker` + `pair_straw`(16) · `draper_silk` · `straw_stall`(19) · `guild_hat`(22) · `hive_pipe`(26) · `dance_booth`(29). 걸음 20 어림(사본은 `sister_hat` 한 판만 잼 — D0, 줄은 셋 모두 같게 — T598).
- 그 계획의 작업 0: "(바탕)" 열쇠를 판 파일로 확정 · A 손의 지금 걸음(`drive` · `driveblock` 201~203, `dance` · `r09fdance` · `r13kdance`, `widehat` 278, `r13jbusker` · `r13jstraw` · `r13jstall` 573~575, `oncesilk` 293, `oncehat` · `r13bguildhat` 295 · 538, `oncepipe` 299, `oncebooth` · `r08fboothwise` 301 · 445) · 옛 정산 시험 훑기(이 계획 "걸릴 시험" 끝 줄의 꼴 — `sequel2_tests` 460 `dance_beat`, `pair_tests`, `hold_tests`) · D3 규칙(`pair_straw` UNTOUCHED ≥ 7, `dance_booth` ≥ 끌어내기 수 + 1).
- 열쇠 고름의 두 흠(v2): ① `straw_stall`의 BIG_FINISH는 관중 앞에서 판(유효타로 끝남)이라 무장 해제 판의 흠이 없다 — T593의 새 BIG_FINISH 줄도 안 문다(R13k5 몫에 무장 해제 판은 없다 — D1 표). ② PARRIED 줄은 받아넘긴 수만 말하는지(무엇을 받아넘겼는지 · 휩쓸기를 받아넘겼다고 단정하지 않는지 — D2 "열쇠의 참만 말한다")를 작업 0에서 훑고, D2의 뜻 틀 목록과 견준다.
- 이 계획 잼의 BACKLOG R13k4-2(못 닿은 줄 · 안 갈린 판)를 같이 본다. 보고서 잼 표의 "걸음 → 돈 부름 폴더" 칸을 그대로 잇는다. 그 뒤 R13m(점검 · 묶음의 `-Full -Long` · 공용 ff) → 판 R18.

## 스토리 나무에 알릴 것 (메인이 HANDOFF 스토리 알림 블록에)

"R13k4가 이 나무의 1~13일차 규칙 판 여덟에 순간 줄을 둘씩 얹었다 — ① `variants/straw_credit` · `washer_ledger` · `after_hatter` · `return_hatter` · `busker_song` · `swarm_customs` · `customs_boots` · `porter_splash`(`moment_lines`만 — 사연 · 한마디 · 값 0줄). ② 고친 파일과 그쪽 가지(`story-130`, 갈림점 `7a712c1b`)의 견줌: <작업 0 ⑤의 결과 — 그쪽 0이면 '그쪽 0', 고쳤으면 '행의 합으로'> · `moment_tests.gd`(`REAL_TABLE` 스물셋 · `_key_pairing`) · `score_script_tests.gd`(T490 한 줄 · `ROW_COUNT` 239 — 합칠 때 두 쪽이 더한 수의 합) · `verify.ps1`(걸음 열여섯). ③ **T593 새 규칙 둘**: (5543) 받아 주기 · 끌어내기 판의 UNTOUCHED 줄은 `count` > 받아낼 수 — 그쪽이 그런 판에 순간 줄을 얹을 때 따른다(받아낼 만큼만 막은 기록으로 `success_line`을 단언하는 옛 시험을 깨지 않게). (5542) 무장 해제 판에는 BIG_FINISH 줄을 못 얹는다(SUCCESS에서 설 수 없다). ④ 권고(그쪽 몫 판 — R13k3 알림 ④ 그대로): 판마다 줄 둘, 걸린 것을 짚고 이 나무의 줄 틀과 겹치지 않게(계획 R13k4 D2 첫 항의 틀 목록)."

## 메인이 대신 고른 것 (묶음 규칙 — 답에 따라 달라지는 것)

- ① **R13k4 / R13k5로 끊음 · 이른 날 여덟을 앞에**(D0): 나(한 계획)면 걸음 36 · 확인 어림 7~10 부름 — D1 표의 R13k5 열을 이 계획에 붙이고 작업 · 확인만 늘린다. 나(다른 나눔)면 D1 표의 "몫" 열만 바뀐다.
- ② **잼 줄이기 — 사본 한 판 · B 기본 꼴 · `-Long` 뺌만, 60판 그대로 · 같은 종류 × 상대 한 판 재기 안 씀**(D0): 나(30판)면 D4의 `-Runs 30`과 문턱 5 · 10으로, 보고서에 R13k3 표와 못 견준다고 적는다.
- ③ **`porter_splash`는 FELL 둘 · B는 막기 높이를 틀리는 손(`-Miss`)**(D1 · D4): 나(재기 쉬운 쪽)면 줄 1을 PARRIED `count 2`(B = `-Throw ready -Guard parry -Jitter 0.15` — 받아넘기다 공격 중에 넘어짐)로 바꾼다. 그 길은 두 손이 SUCCESS에서 갈리지만 사람이 가장 흔히 고르는 "막다가 넘어짐"을 안 짚는다.
- ④ **`bet_head` UNTOUCHED 그대로**(D5): 나면 R13k5에 걸음 둘 · BIG_FINISH 줄.
- ⑤ **UNTOUCHED `count` = 받아낼 수 + 1 · T593 규칙**(D3): 나(옛 시험을 고침)면 `count`를 받아낼 수로 두고 `week_tests` ③ · `sequel2_tests` ①의 해냄 기대 글을 순간 줄로 고친다(스토리 나무와 겹침 둘 늘어남).
- ⑥ **T490에 피 본 줄**(D6): 나면 R13k3-4를 BACKLOG에 그대로 둔다.
