# 계획 R13k5 — 순간 줄 넓히기 ㄴ 뒤 몫 (12~29일차 판 열)

- 계획 번호: R13k5 (로드맵 R13의 덧계획 — 같은 번호 R13이라 `/clear` 자리 아님, 200k 규칙만)
- 버전: v1.1 (2026-12-24)
- 고침(v1 → v1.1, 메인 — 1회차 design REVISE D1 · D2 / tech APPROVE): **D1** `pair_busker` 줄 1을 "노래가 됐다"가 아닌 그림(사범이 되레 배워 감)으로 · 틀 표 BIG_FINISH 행에 `busker_song`의 뜻 틀 "그 대목이 노래가 되다"를 적고 다시 안 씀을 밝힘 · "같은 의뢰인 둘 판" 항의 풀비오 근거를 고침(D2 줄 표 · 틀 표 · 그 항). **D2** `guild_hat` 줄 2를 "전할 거리가 없다"가 아닌 그림(회관 법 · 선을 못 넘다)으로 · 뜻 틀 ⑦은 `pair_busker` 하나만(D2 줄 표 · 틀 표). 비차단: D1 표 `boar_drive` 근거 문장(치받기는 엄니를 세 번 막은 뒤의 버릇 반응 — "엄니 왼/오"는 is_big 아님) · `draper_silk` 줄 2의 첫머리("귀하 옷에" → "귀하에게", `customs_boots`와 가까움) · `straw_stall` 줄 2의 첫 낱말("구경꾼들이" → "장터 사람들이", `busker_song` 줄 2와 같음) · 확인 절의 verifier 부름 상한 9 → 6(tech — W3의 끊는 조건과 맞춤). `hive_pipe` 줄 1 · `straw_stall` 줄 1의 "X 뒤로는"은 그대로(열쇠가 다르고 고치면 금지 꼴 "N번 · 손이"나 "끝에"에 걸린다).
- 개발 단계: 6단계 끝 뒤 규칙 갈래 · 퀘스트 다양화 — 여섯째 묶음 "의뢰 재미"(로드맵 `docs/plans/R13-commission-play-roadmap.md` 37행). 단계를 넘지 않는다.
- 작업 나무: `C:\godot\bravi-r02b`, 가지 `R13k5-moment-rest`(바탕 `77e7d6a7` = R13k4 끝).
- 검토: 둘 다(줄의 글 · 말투 · 걸린 것 · 틀 겹침 — design / 열쇠가 SUCCESS에서 서는가 · `count` 규칙 · 봇 인자 · 확인 — tech)
- **메인이 물을 것: 없음.** 범위 · 완료 기준은 묶음의 위임(로드맵 194행)으로 메인이 대신 고를 수 있는 것뿐이다(끝 절 "메인이 대신 고른 것").

## 근거

- 넘겨받은 것: BACKLOG R13k4-1(1179 — 판 열) · R13k4-2(1180 — `straw_credit` PARRIED `count`), 계획 R13k4 "R13k5에 넘길 것"(225~231) · D1 표의 R13k5 열(78~87) · D2 줄 틀 · 뜻 틀 · 규칙 항(107~116) · D3(118~123) · D4 잼 보고 꼴(150), 보고서 R13k4 2절 잼 표. 줄을 고르는 규칙 5536 · 5542 · 5543(`docs/rules/commissions.md` 143행)은 다시 따지지 않는다.
- 열쇠의 참(`scripts/commission/moment_line.gd` 31~89): UNTOUCHED = 상대 STRIKE `count` 이상 · 그 가운데 GRAZE · HIT 0. PARRIED = STRIKE PARRIED `count` 이상. BIG_FINISH = `CommissionIntent._judge_big`의 `finish == 1`(`commission_intent.gd` 84~119 — 끝 사유 CONDITION · 마지막 ATTACK이 HIT · 마지막 STAGGER_START가 is_big 예비 동작의 빈틈 안). ONLY_PART = 내 ATTACK의 GRAZE · HIT이 모두 `part`이고 그 부위 GRAZE가 하나 이상(70~80).
- 짝 규칙(T593 `moment_tests.gd` `_key_pairing` 503~551): ONLY_PART = 판의 `TargetPartCondition.target_part`, BIG_FINISH = 상대에 is_big ≥ 1 · 무장 해제 판 아님(5542), UNTOUCHED = 받아 주기 · 끌어내기 판은 `count` > 받아낼 수(5543).
- 상대의 큰 칼질(Grep `is_big = true`): 06 · 08은 `attack_big_cut` "큰 베기" 하나뿐(`opponent_06.tres` 114~121, `opponent_08.tres` 115~122), 09는 버릇 반응 "크게 치받기" 하나뿐(`opponent_09.tres` 88~109 — 연속 막힘 3, `reset_on_touched false`), 05는 "큰 베기" 하나(115~122), **02는 is_big이 스물여섯**(`opponent_02.tres` 122~896 — 휩쓸기 · 되돌려 휩쓸기 · 둘레 휩쓸기가 모두 is_big).
- 받아넘김도 연속 막힘에 든다(`opponent_brain.gd` 181~186 — BLOCKED · PARRIED 둘 다 `_count_blocked`). 받아 주기는 막힘 · 받아넘김을 다 센다(`hold_condition.gd` 57~65).
- 봇의 인자(실제로 있는 것만 — 흠 3): `run_duel_stats.ps1` param 51~103(`-Tier` · `-Guard` · `-Jitter` · `-Counter` · `-Finisher` · `-Meet` · `-Patient` · `-Habits` · `-Provoke` · `-BigFinish` · `-Early` · `-Moments`), `duel_stats.gd` 인자 읽기 198~313(`--guard=` 214 · `--counter=` 202 · `--finisher=` 224 · `--big-finish` 293), guard 함수 593~601(`parry` 596 · `read` 599 — **`read`는 휩쓸기면 쥐고 나머지는 패리** · 그 밖 = `hold`/`wrong_height`), 받아치기 조준 622~644(`arm` 627 · `hand` 633 = 칼 쪽 윗줄 · `spread` 635 · `thrust` 640 · 그 밖 = `[공격 방향, 가운데]` 644), 끝내기 666~672(`top` = 칼 쪽 윗줄 — 모자 쓴 상대면 모자, 기본 = 가운데 찌르기). 조준이 모자에 걸리는 길: `duel_core.gd` 158~163(모자 쓴 상대의 윗줄 양옆 = 모자, 표보다 먼저).
- 번호: 결정 **5547~5551**. 새 시험 번호는 안 쓴다(T639는 비워 둠 — T593 `REAL_TABLE`만 넓힘).

## 목표와 범위

이 계획이 끝나면 확인할 결과:

1. **12~29일차 판 열(+ `sister_hat` 기억 사본 둘)에 순간 줄 둘씩**(D1 · D2): `boar_drive` · `dance_beat` · `sister_hat`(+ `_topple` · `_fair` 같은 줄) · `pair_busker` · `pair_straw` · `draper_silk` · `straw_stall` · `guild_hat` · `hive_pipe` · `dance_booth`. 줄 스물이 5536 · 5542 · 5543을 지나고, T593이 진짜 판 서른다섯을 본다.
2. **열쇠마다 "그 판이 SUCCESS일 때 설 수 있는가"가 조건 코드로 표에 선다**(D1 — 흠 4).
3. **줄 스물의 틀이 지금 진짜 판 스물셋의 줄 틀 · 뜻 틀과도, 서로와도 겹치지 않는다**(D2 틀 표 — 흠 2).
4. **판마다 두 손 60판의 `fired` · `holds`가 보고서 표에 선다**(D4 — 적기만, 문 아님): 줄 스물의 닿음 · 판 열의 갈림.
5. **`straw_credit` PARRIED `count`의 답**(D3): 3 그대로(까닭 · 되돌림).

범위 밖: `scripts/` 0줄, 사연 · 한마디 · 값 0줄(`moment_lines`만), `sister_hat_s1_kept` · `_s1_failed`(스토리 몫 — 0줄), 새 열쇠 · 새 조건 · 새 T593 규칙, 날 목록 · 걷기 · 핀, 사람 손의 손맛(판 R18), 묶음 점검(R13m).

## 설계 결정

### D0 — 끊지 않음 · 잼 줄이기 (5547, 메인이 대신 고름 ①)

- **한 계획으로 간다**(봇 걸음 20). R13k4가 걸음 16을 부름 셋(4분 49초 · 6분 49초 · 7분 08초)에 끝냈으니 20은 어림 3~5 부름 — 6 이하면 끊을 까닭이 없다. 줄 스물은 R13k4(열여섯)와 비슷한 검토 크기다.
- **끊을 자리(W3)**: 부름이 여섯을 넘으면 늦은 날 둘 — `hive_pipe`(26) · `dance_booth`(29)의 줄과 걸음 넷을 R13k6으로 되돌린다(`REAL_TABLE`도 그만큼). 새 열쇠 꼴이 몰린 `boar_drive` · `draper_silk` · `straw_stall`(BIG_FINISH)과 `sister_hat` · `guild_hat`(ONLY_PART — 진짜 판에서 처음)은 안 뺀다.
- 잼 줄이기는 R13k4 D0 그대로: 사본은 `sister_hat` 한 판만 잰다(T598이 사본 줄이 S0과 같음을 지킨다), `-Long` 안 씀(순간 줄은 판 · 돈 · 평판 · 날 목록을 안 바꾼다), 60판 그대로.

### D1 — 열쇠 표 확정 (5548 — 흠 4)

R13k4 D1 표의 R13k5 열을 판 파일 · 조건 코드로 다시 봤다. 단 · 날 목록 자리는 R13k4 D1 그대로(지금 걸음의 `-Tier`와 같다 — 작업 0 ③).

| 판(의뢰인) | 종류 × 상대 · 단 | 줄 1 | 줄 2 | SUCCESS에서 섬: 예 — 까닭 | R13k4 D1에서 바뀐 곳 |
|---|---|---|---|---|---|
| `boar_drive`(마테오) | 지정 부위 리본(모자 칸, 유효타만 · `graze_penalty 0`) × 09 · 1단 + 금지(멀리로 물러섬) | BIG_FINISH | UNTOUCHED 3 | BIG: 리본 유효타가 판을 끝내고(`target_part_condition.gd` 25~28) 감점은 물러섬뿐이라 100 — 마지막 ATTACK이 그 HIT, 무너뜨림이 "크게 치받기"의 빈틈이면 참. UNTOUCHED: 맞지 않기를 막는 칸 없음(점수는 리본 · 물러섬만 봄) | ONLY_PART → BIG_FINISH. 사연이 "가슴께를 먼저 찌르면 멈춰 선다"(맞받아 찌르기 = 몸통 스침)를 권해 ONLY_PART는 사연의 길을 안 탄 판에만 서고, 그 줄은 권한 길을 깎아내린다. "크게 치받기"는 엄니를 세 번 막은 뒤에 나오는 버릇 반응이다(`opponent_09.tres` 88~109 — is_big · 올려 막기 · 회수 1.6초. "엄니 왼/오" 66 · 81은 is_big이 아니다) — 그 빈틈에 끝내는 길은 돌진에 맞받아 찌르는 길과 갈린다 |
| `dance_beat`(오르솔라) | 첫 피 × 05 · 5단 + 금지(버릇을 부름) | PARRIED 3 | UNTOUCHED 3 | 첫 피는 첫 유효타로 끝나고 점수는 부위 · 버릇 부름만 봄(`first_blood_condition.gd` 31~47) — 무너뜨리려면 자세 7을 깎는 빈틈 여럿이 들어 상대 타격 셋 이상이 선다. 받아넘김은 버릇을 안 식힌다(근거 — 막힘과 같이 셈) → PARRIED는 금지와 엇갈리지 않고 "받아넘긴 수"만 말한다 | (바탕) 확정 |
| `sister_hat` · `_topple` · `_fair`(이네스) | 지정 부위 모자(유효타만) × 06 · 6단 | ONLY_PART(1) | UNTOUCHED 3 | ONLY_PART: 모자는 스칠 수 있고(`duel_core.gd` 721~731 — 자세가 남으면 GRAZE) 모자 유효타가 끝내 100. 다른 데를 안 건드린 판에 선다. UNTOUCHED: 위와 같음 | (바탕) 확정 |
| `pair_busker`(풀비오) | 차례(소매 → 다리 → 몸통 유효타) × 05 · 6단 | PARRIED 3 | UNTOUCHED 3 | 차례는 마지막 단계 유효타로 끝나고 감점은 차례 · 건너뜀 · 딴 데 유효타만(`sequence_condition.gd` 19~33) — 받아넘김 · 맞지 않음을 막는 칸 없음. BIG_FINISH는 같은 의뢰인의 `busker_song` 줄 1("마지막 소절") 틀이라 안 씀 | (바탕) 확정 |
| `pair_straw`(젬마) | 받아 주기 6 × 04 · 6단 | PARRIED 4 | UNTOUCHED 7 | 받아넘김도 받아냄으로 센다(`hold_condition.gd` 57~65) — 해낸 판에 받아냄 6 이상. UNTOUCHED 7 > 6(5543) | (바탕) 확정 · PARRIED `count 4` |
| `draper_silk`(에밀리오) | 지정 부위 몸통(유효타만) × 06 · 6단 + 금지(찌르기) | BIG_FINISH | UNTOUCHED 3 | BIG: 몸통 유효타가 끝냄, 찌르기 하나는 −25라 75 > 70(팁 문턱) — 봇의 끝내기가 찌르기여도 SUCCESS. UNTOUCHED: 위와 같음 | ONLY_PART(2) → BIG_FINISH. 봇에 "찌르지 않고 몸통만 스치는" 받아치기가 없어(조준 622~644에 몸통 베기 갈래 없음, `mid`는 가운데 공격에 찌르기로 받아침) ONLY_PART(2)는 두 손 모두 `holds` 0 어림 — 잴 수 없는 줄은 안 얹는다. 도구 후보로 넘김(R13m 절) |
| `straw_stall`(젬마) | 관중 앞에서(박수 2) × 08 · 5단 | BIG_FINISH | UNTOUCHED 3 | BIG: 관중 앞에서는 박수 뒤 유효타로 끝나고(`flourish_condition.gd` 93~108) 감점은 모자란 박수뿐 — R13k4 `busker_song`과 같은 꼴(그 판 B 손 55/60). UNTOUCHED: 위와 같음 | (바탕) 확정 |
| `guild_hat`(마테오) | 지정 부위 군모(**스침도 본다** · `graze_penalty 10`) × 02 · 7단 + 시간 창(종 90초 전) | ONLY_PART(1) | UNTOUCHED 3 | ONLY_PART: 다른 데 스침이 없으면 감점 0 → 종 전이면 100. 종 뒤면 70(PARTIAL)이라 SUCCESS 줄은 안 선다(그대로 맞음). UNTOUCHED: 위와 같음 | (바탕) 확정. 02라 BIG_FINISH는 안 씀(D2 규칙 항) |
| `hive_pipe`(체칠리아) | 차례(다리 → 손등 유효타) × 02 · 7단 | PARRIED 3 | UNTOUCHED 3 | 차례 판(위와 같음). 02의 휩쓸기는 패리가 없지만 찌르기 · 베기는 받아넘길 수 있다(R13k4 `r13k4returnparry` × 02 parried 48/60) | (바탕) 확정. 02라 BIG_FINISH 안 씀 |
| `dance_booth`(오르솔라) | 끌어내기 2(끝 = 몸통) × 08 · 6단 | BIG_FINISH | UNTOUCHED 3 | BIG: 끌어내기는 버릇 반응을 받아낸 뒤 몸통 유효타로 끝나고(`provoke_condition.gd` 24~40) 감점은 모자람 · 딴 데 유효타뿐 — 08 큰 베기 빈틈에 무너뜨리고 몸통을 치면 참. UNTOUCHED 3 > 2(5543) | PARRIED → BIG_FINISH(같은 의뢰인 `dance_beat`가 PARRIED를 쓰고, 두 손을 PARRIED로 가르면 B가 받아넘기는 손이라 R13k4 `after_hatter`와 같은 판이 된다) |

- **무장 해제 판 0** — 5542의 BIG_FINISH 흠이 이 몫에 없다. **져 주기 판 0** — FELL_* 0.
- 열쇠의 쓰임: BIG_FINISH 넷 · ONLY_PART 둘 · PARRIED 넷 · UNTOUCHED 열. UNTOUCHED가 많은 까닭: 이 몫의 판에서 SUCCESS에 늘 설 수 있는 열쇠가 UNTOUCHED · PARRIED뿐인 판이 넷(차례 둘 · 첫 피 · 받아 주기)이고, 줄 2는 닿음만 있으면 된다(갈림은 줄 1이 낸다 — D4). 대신 UNTOUCHED 열 줄은 D2 틀 표로 뜻 틀을 하나씩 따로 둔다.

### D2 — 줄 스물 (5549 — 흠 1 · 2)

`moment_lines`에 차례대로(첫 참 줄이 선다), 모두 `band = SUCCESS`(기본). 글자 수는 손셈 어림(공백 · 문장부호 포함) — 56자 · 말풍선 두 줄은 T593이 실제 글꼴로 잰다(넘으면 W5). 말투는 판의 사연 · 한마디를 따른다.

| 판(말투) | 줄 1 | 줄 2 | 걸린 것(사연 낱말) |
|---|---|---|---|
| `boar_drive`(마테오, 해요 + 더군요) | BIG_FINISH 「성나 치받고 숨 돌릴 새도 없이 리본이 끊겼다더군요. 아버지가 그 얘기만 두 번 물었어요.」(50) | UNTOUCHED `count 3` 「저 같으면 엄니에 걸려 굴렀을 텐데, 당신은 그 엄니를 끝내 몸에 안 대셨다더군요.」(46) | 리본 · 길드장 아버지 / 엄니 · "장부 넘기는 손뿐"인 저 |
| `dance_beat`(오르솔라, 해요) | PARRIED `count 3` 「받아넘기신 수만 세어도 춤 한 마디는 채웠대요. 그 사범, 발장난 소리는 이제 못 하겠죠.」(50) | UNTOUCHED `count 3` 「그 사범 칼이 박을 아무리 바꿔 와도 한 박도 당신한테 못 떨어졌대요. 박자 타령하던 분이요.」(51) | 춤 선생 · 발장난 / 박자(사범이 "박자도 모르는"이라 한 것) |
| `sister_hat` · `_topple` · `_fair`(이네스, 해요) | ONLY_PART `part 1` 「소매는 그대로 두고 모자만 떨구셨대요. 망신은 고스란히 그 여자 몫이에요.」(42) | UNTOUCHED `count 3` 「모자 가게 주인 칼끝이 당신 치수도 못 재 갔대요. 오라버니한테 꼭 들려줄 거예요.」(46) | 소매 두 번(귀띔) · 망신은 그쪽 몫 / 모자 가게 · 오라버니 |
| `pair_busker`(풀비오, 해요 + 죠) | PARRIED `count 3` 「사범이라는 그 영감이 받아넘기는 법은 당신한테 배워 갔다죠. 꾸짖던 분이 수업을 받았네요.」(51) | UNTOUCHED `count 3` 「그 영감 칼에 베인 데가 있어야 노랫말에 넣죠. 이번 노래엔 그 줄이 통째로 빠져요.」(47) | 아고스티노 사범 · 꾸짖듯 찌름 / 노래 |
| `pair_straw`(젬마, 해요) | PARRIED `count 4` 「제가 참은 석 달보다 받아넘기신 수가 많대요. 장터에서 제 밀짚 흉보던 입도 다물겠어요.」(49) | UNTOUCHED `count 7` 「그 여자 칼이 일곱 번을 와도 당신한테는 밀짚 한 오라기만큼도 못 걸렸대요.」(42) | 석 달을 참음 · 장터 소문 / 밀짚 |
| `draper_silk`(에밀리오, 하오) | BIG_FINISH 「그 여자가 큰 베기를 거두기도 전에 끝을 보셨다 하오. 좀 슨 비단 얘기는 못 꺼내겠지.」(49) | UNTOUCHED `count 3` 「그 여자 칼은 귀하에게 좀구멍만 한 자리도 못 냈다 하오. 좀은 그 창고에서나 스는 법이지.」(51) | 좀 슨 비단 / 좀 · 그 가게 창고 |
| `straw_stall`(젬마, 해요) | BIG_FINISH 「검사관이 큰 베기를 휘두른 뒤로는 다시 칼을 들 일이 없었대요. 노점에선 그 얘기부터 해요.」(51) | UNTOUCHED `count 3` 「장터 사람들이 당신 걱정에 아이고 하는 소리는 끝내 안 나왔대요. 박수만 나왔죠.」(44) | 검사관 · 노점 / 장터 사람들 · 박수 |
| `guild_hat`(마테오, 해요) | ONLY_PART `part 1` 「아저씨가 군모만 잃고 성한 몸으로 연회에 앉으셨대요. 길드가 퇴역병을 벤 꼴은 면했어요.」(49) | UNTOUCHED `count 3` 「회관 법도 안 지키던 아저씨 칼이 당신 앞에서는 끝내 선을 못 넘었대요. 연회상도 무사했고요.」(52) | 군모 · 퇴역병을 벤 꼴 · 연회 / 회관의 법 · 연회 |
| `hive_pipe`(체칠리아, 합쇼) | PARRIED `count 3` 「그 양반 칼이 세 번째로 받아넘겨진 뒤로는 칼집 두드리는 소리가 안 났답니다.」(43) | UNTOUCHED `count 3` 「벌통 덮개도 그보다 단단하진 않을 겁니다. 그 양반 칼이 당신을 못 뚫었다지요.」(44) | 칼집을 툭툭 침 / 벌통(덮개 — 돌려보낼 때의 한마디) |
| `dance_booth`(오르솔라, 해요) | BIG_FINISH 「검사관 큰 베기 뒤에 이어진 당신 칼이 춤의 마무리였대요. 제자들이 그 동작부터 따라 해요.」(51) | UNTOUCHED `count 3` 「당신 춤은 검사관 칼에 끊긴 데 없이 끝까지 갔대요. 광장도 다시 제자들 차지예요.」(46) | 검사관 · 제자들 / 광장 · 제자들 |

**틀 표**(흠 2 — 지금 진짜 판 스물셋의 줄 틀(INTENT_DONE · FIRST_TOUCH_MISSED · FELL_* 밖)과 이 계획의 스물. 구현자 · 검토자가 고칠 때 이 표와 견준다):

| 열쇠 | 이미 있는 틀(판) | 이 계획의 틀(판) | 뜻 틀 |
|---|---|---|---|
| UNTOUCHED | "옷깃 하나 못 스쳤다"(`first_blood` · `_pre_gown`) · "한 번도 안 닿았대요"(`ines_topple`) · "허공만 갈랐다"(`master_sweep`) · "몸에 줄 하나 못 세웠다"(`bet_head`) · "한 번도 못 찔렀다"(`porter_bolt`) · "근처에도 못 왔다"(`straw_credit`) · "빨래터에서 헹굴 데가 없다"(`washer_ledger`) · "반죽 치대듯 헛돌기만"(`after_hatter`) · "투구 없는 이를 끝내 못 건드리다"(`return_hatter`) · "박자를 못 맞추다 · 후렴 삼아 헛칼"(`busker_song`) · "내려앉을 자리를 못 찾다 · 벌보다 날래다"(`swarm_customs`) · "흔적조차 없소 · 통관"(`customs_boots`) | "엄니를 끝내 몸에 안 대다"(`boar_drive`) · "한 박도 못 떨어지다"(`dance_beat`) · "모자 장수 칼끝이 치수도 못 재다"(`sister_hat`) · "베인 데가 있어야 노랫말에"(`pair_busker`) · "밀짚 한 오라기만큼도 못 걸리다"(`pair_straw`) · "좀구멍만 한 자리도 못 내다"(`draper_silk`) · "장터 사람들의 아이고 소리가 안 나오다"(`straw_stall`) · "회관 법도 안 지키던 칼이 선을 못 넘다"(`guild_hat`) · "벌통 덮개처럼 못 뚫다"(`hive_pipe`) · "춤이 끊긴 데 없이 끝까지"(`dance_booth`) | ① "몸 · 옷에 자국이 없다"는 그 판에 묶인 꼴만 — 이 계획은 `draper_silk`(좀구멍만 한 자리 — 좀 다툼) · `pair_busker`(노랫말에 넣을 베인 데 — 노래) 둘. 아무 판에나 붙는 "칼자국이 없다"는 안 씀. ② "칼이 빗나가기만 했다(~만)" — 0(빗나감 · 비켜 감을 단정하는 말도 0: 막힘 · 받아넘김도 UNTOUCHED다). ⑥(새) "곁 사람의 반응이 없었다" — `straw_stall`(아이고 소리) 하나. ⑦(새) "전할 거리가 없다" — `pair_busker`(노랫말) **하나만**(v1.1 D2 — `guild_hat` 줄 2는 "무용담 거리"를 버리고 ⑧로). ⑧(새) "법 · 선을 안 지키던 이의 칼이 당신 앞에서는 선을 못 넘다" — `guild_hat` 하나(사연의 "회관에서는 모자를 벗는 게 법") |
| PARRIED | "받아넘기는 걸 … 봤다"(`first_blood`) · "받아넘기자마자"(`ines_fair`) · "막는 데서 그치지 않고"(`master_sweep`) · "죄다 받아넘겼다"(`bet_head`) · "찌르는 족족"(`porter_bolt`) · "받아넘기고 또"(`straw_credit`) · "때마다 곁 사람이 손을 멈추다"(`washer_ledger`) · "두 번은 튕겨 내다"(`after_hatter`) · "모자챙처럼 휘청"(`return_hatter`) · "세 번이나 · 봉인 찍던 손이 무디다"(`swarm_customs`) · "수가 셋은 된다"(`customs_boots`) | "받아넘기신 수만 세어도 춤 한 마디"(`dance_beat`) · "사범이 받아넘기는 법을 되레 배워 가다"(`pair_busker`) · "참은 석 달보다 받아넘기신 수가 많다"(`pair_straw`) · "세 번째로 받아넘겨진 뒤로는"(`hive_pipe`) | ③ 수 세기 꼴은 줄마다 다르게 — 넷 모두 위 열한 꼴과 다르다. "때마다" · "N번이나" · "손이 멈추다/무디다"는 안 씀(`hive_pipe`는 "칼집 두드리는 소리" — 상대의 손이 아니라 사연의 버릇). **열쇠의 참만**: 넷 모두 받아넘긴 수(또는 받아넘긴 일)만 말하고 무엇을 받아넘겼는지(휩쓸기 · 큰 베기 · 버릇 반응) 단정하지 않는다(흠 1 — 휩쓸기는 패리가 없다, `docs/rules/duel.md` 96행) |
| BIG_FINISH | "크게 휘두른 틈에"(`feather_cut` · `_again`) · "큰 베기 끝에 한 칼로 · 마지막 소절"(`busker_song` — 뜻 틀 **"그 대목이 노래가 되다"**: 이 계획의 줄은 어느 열쇠에서도 이 뜻("그 장면이 노래 · 소절 · 절이 됐다 / 짓는다")을 다시 쓰지 않는다, v1.1 D1) | "성나 치받고 숨 돌릴 새도 없이"(`boar_drive`) · "큰 베기를 거두기도 전에 끝을 보다"(`draper_silk`) · "큰 베기를 휘두른 뒤로는 다시 칼을 들 일이 없었다"(`straw_stall`) · "큰 베기 뒤에 이어진 칼이 춤의 마무리"(`dance_booth`) | ⑤(새) "큰 칼질 뒤에 끝냄"은 열쇠의 참이라 피할 수 없다 — 줄마다 다른 그림으로("틈에" · "끝에"는 안 씀). 넷 모두 큰 칼질을 막았는지 · 받아넘겼는지 · 헛치게 했는지 단정하지 않는다(그 빈틈에서 무너뜨려 끝냈다는 것만 — `_judge_big` 107~113) |
| ONLY_PART | (INTENT_DONE의 같은 뜻) "칼끝이 거의 모자에만 닿았다"(`feather_cut`) | "소매는 그대로 두고 모자만 떨구다"(`sister_hat`) · "군모만 잃고 성한 몸으로 연회에"(`guild_hat`) | ④(새) "거기 말고는 안 닿았다"는 열쇠의 참 — 판에 묶인 그림으로만(이네스 = 귀띔의 소매 · 마테오 = 퇴역병을 벤 꼴). "~에만 닿았다"는 안 씀 |

- **같은 의뢰인 둘 판**(마테오 `boar_drive` · `guild_hat`, 오르솔라 `dance_beat` · `dance_booth`, 젬마 `pair_straw` · `straw_stall`(+ R13k4 `straw_credit`), 풀비오 `pair_busker`(+ `busker_song`), 체칠리아 `hive_pipe`(+ `swarm_customs`)): 같은 의뢰인의 줄끼리 열쇠가 같아도 그림이 겹치지 않게 골랐다 — 풀비오의 `busker_song` 줄 1이 이미 "그 대목이 노래가 됐다"라 `pair_busker`는 열쇠(PARRIED · UNTOUCHED)뿐 아니라 그림도 달리 — 줄 1은 노래가 아니라 사범(되레 배워 감), 줄 2는 "노랫말에 넣을 베인 데가 없다"(노래가 되지 못한 것 — ⑦), 체칠리아의 UNTOUCHED는 이미 "벌보다 날래다"라 `hive_pipe`는 벌이 아니라 벌통 덮개로.
- **02 상대 판에는 BIG_FINISH를 안 쓴다**(5549 — 근거 02 is_big 스물여섯): 휩쓸기 셋 꼴이 모두 is_big이라 7단의 빈틈 대부분이 큰 칼질의 빈틈이다 — 거의 모든 해낸 판에 서는 "아무 손에나 하는 말"(R17-4 ㄷ)이 된다. 작업 0 ④가 02 7단 `attacks`의 is_big 비중을 적는다. T593 규칙으로는 안 만든다(비중의 문턱을 정할 근거가 아직 없다 — R13m 절).
- 돈 말 0("값 · 셈 · 외상 · 팔렸다" 꼴 안 씀 — `pair_straw`의 걸린 것 "외상 밀짚"은 "제 밀짚 흉보던 입"으로). "뜻대로" · "팁" 0.
- `sister_hat_topple` · `_fair`는 S0과 **같은 줄**(열쇠 · 구간 · 부위 · `count` · 글 — T598 `regulars_tests.gd` 198~215). `sister_hat_s1_kept` · `_s1_failed`는 `RECALL_COPIES`가 아니라 `RECURRING_STEPS`(`story_tables.gd` 94)라 T598이 안 보고, 스토리 몫이라 0줄.
- `MomentLine` `ext_resource`는 R13k4 판 꼴(`res://scripts/commission/moment_line.gd`, id `N_moment` — N은 그 파일의 다음 번호), `load_steps` +3(ext 하나 · sub 둘). 열쇠 값: ONLY_PART 2 · UNTOUCHED 3 · PARRIED 4 · BIG_FINISH 5(`MomentLine.Moment` 차례). ONLY_PART 줄은 `part = 1`.

### D3 — `straw_credit`의 PARRIED `count`는 3 그대로 (5550, 메인이 대신 고름 ② — BACKLOG R13k4-2)

- **안 갈린 까닭이 `count`가 아니다**: 그 판의 줄 1이 UNTOUCHED라 PARRIED는 UNTOUCHED가 거짓인 판에서만 `fired`된다. 잰 차 14는 줄 1(UNTOUCHED 24 대 10)에서 났고, PARRIED `count`를 4로 올려도 줄 1의 `fired`는 그대로다. 두 손이 모두 받아넘겨 무장 해제하는 손(`-Guard parry`, 흔들림만 0.15 · 0.3)이라 PARRIED의 `holds`는 두 손 모두에서 줄어들 뿐 차가 벌어질 길이 없다 — 무장 해제 판은 해낸 손이 모두 받아넘기는 손이다(R04 — 받아넘긴 직후 그 손).
- **3의 뜻이 이미 맞다**: `disarms_needed` 2 + 1 = "받아넘김의 반격이 한 번은 손을 놓친 판"(R13k4 D2 112행). 사람 손이 깔끔하게 두 번에 끝내면 안 서고, 한 번 놓치면 선다 — 사람 손의 빈도는 봇의 44/60과 다를 어림이라 판 R18(17일차 근처 3일차 판)에서 본다. 4는 "두 번 놓친 판"이라 드문 칭찬이 아니라 꾸중에 가까워진다. `porter_bolt`의 4는 6단(겹찌르기 · 찌르고 베기 — 한 예비 동작에 타격 여럿)이라 받아넘김이 빨리 쌓이는 판의 값이다.
- 바꾸면 걸음 둘(`r13k4straw` · `r13k4strawjit`)을 다시 돌려야 하는데 위 까닭으로 갈림이 안 날 어림이다. 그대로 두고 BACKLOG R13k4-2에 "R13k5 — 그대로(5550), 판 R18에서 사람 손 빈도"로 끝맺는다.
- 나(바꿈)면: 그 판의 `moment_lines[1].count` 3 → 4 한 칸, `r13k4straw*` 둘을 확인 ①의 `-Bots`에 더한다(22걸음). 사연 · 한마디 0줄.

### D4 — 봇: 판마다 두 손 60판 (5551 — 흠 3)

걸음 스물(모두 판 데이터 그대로 · 공통 `-Opening 3 -Nine -Runs 60 -Moments`). A는 지금 있는 걸음의 인자를 옮기고(작업 0 ③), B는 A에서 한두 칸만 바꿔 **줄 1의 열쇠를 가르게** 고른다. 쓰는 인자는 모두 근거의 줄 번호에 있다(`-Guard wrong` 같은 닿지 않는 값 0).

| 걸음 | 판 | 인자(공통 뒤) | 옮긴 걸음 · B의 뜻 |
|---|---|---|---|
| `r13k5boar` | `variants/boar_drive.tres` | `-Tier 1 -Finisher top -Meet mid` | `drive`(verify.ps1 203) — 맞받아 찌르는 손 |
| `r13k5boarbig` | 같음 | 위 + `-BigFinish` | B — 큰 칼질(치받기 — 버릇 반응도 is_big이면 안, `duel_bots.gd` 363~365)의 빈틈에서만 무너뜨림 |
| `r13k5dance` | `variants/dance_beat.tres` | `-Tier 5 -Habits` | `r09fdance`(481) |
| `r13k5danceparry` | 같음 | 위 + `-Guard parry -Jitter 0.15` | B — 받아넘기는 손(R13k3 꼴) |
| `r13k5hat` | `variants/sister_hat.tres` | `-Tier 6 -Finisher top` | `widehat`(280) — 받아치기 기본(`[공격 방향, 가운데]` — 팔 · 몸통을 스침) |
| `r13k5hatonly` | 같음 | `-Tier 6 -Counter hand -Finisher top` | B — 받아치기도 칼 쪽 윗줄(633~634) = 모자(`duel_core.gd` 162~163) |
| `r13k5busker` | `variants/pair_busker.tres` | `-Tier 6 -Counter spread` | `r13jbusker`(575) |
| `r13k5buskerparry` | 같음 | 위 + `-Guard parry -Jitter 0.15` | B |
| `r13k5straw` | `variants/pair_straw.tres` | `-Tier 6 -Patient` | `r13jstraw`(576) |
| `r13k5strawparry` | 같음 | 위 + `-Guard parry -Jitter 0.15` | B |
| `r13k5silk` | `variants/draper_silk.tres` | `-Tier 6 -Counter arm` | `oncesilk`(295) + `-Counter arm` — 아래 첫 항 |
| `r13k5silkbig` | 같음 | 위 + `-BigFinish` | B |
| `r13k5stall` | `variants/straw_stall.tres` | `-Tier 5 -Guard read -Jitter 0.15 -Provoke recipe -Habits` | `r13jstall`(577) |
| `r13k5stallbig` | 같음 | 위 + `-BigFinish` | B(R13k4 `r13k4buskerbig` 꼴) |
| `r13k5guild` | `variants/guild_hat.tres` | `-Tier 7 -Finisher top` | `oncehat`(297) — 팔 · 몸통을 스침(−10씩) |
| `r13k5guildonly` | 같음 | `-Tier 7 -Counter hand -Finisher top -Early 0.2` | `r13bguildhat`(540) 그대로 — 모자만 스침 |
| `r13k5pipe` | `variants/hive_pipe.tres` | `-Tier 7 -Counter hand -Finisher top` | `oncepipe`(301) |
| `r13k5piperead` | 같음 | 위 + `-Guard read -Jitter 0.15` | B — **휩쓸기는 쥐고 나머지는 패리**(guard 599~600). 02 7단은 휩쓸기가 많아 `-Guard parry`(596 — 휩쓸기에도 패리를 누름)는 맞음이 늘어 UNTOUCHED를 손 탓으로 흐린다 |
| `r13k5booth` | `variants/dance_booth.tres` | `-Tier 6 -Habits -Provoke on` | `r08fboothwise`(447) |
| `r13k5boothbig` | 같음 | 위 + `-BigFinish` | B |

- **`draper_silk`의 A를 바꾼 까닭**: `oncesilk`의 받아치기 기본은 가운데로 온 공격에 가운데(찌르기)로 받아쳐(644) 찌르기 금지(−25)를 판마다 여러 번 어기고, 끝내기 기본도 가운데 찌르기다(666~672 — 몸통 베기 갈래 없음) — 해낸 판(> 70)이 드물어 두 손 모두 `none`일 어림이다. `-Counter arm`(627~628 — 칼 든 팔 = 사연의 "소매")이면 찌르기는 끝내기 하나 → 75로 SUCCESS에 닿는다. 작업 0 ②가 `oncesilk`의 지금 100점 · 해낸 수를 이 컴퓨터 캐시(`C:\godot\.bravi-verify-cache\k1-*\…\bot.oncesilk.txt`)에서 한 줄 적는다(있으면 — 없으면 적지 않는다).
- **`-BigFinish`의 짝**: R13k4 작업 0 ②가 `--provoke=recipe` · `--guard=read`와 함께 받아짐을 봤다(`duel_stats.gd` 293 — 거절 줄 없음). 이번 새 짝 `-Meet mid` · `-Provoke on` · `-Counter arm`도 인자 읽기(198~313)에 서로를 거르는 갈래가 없음을 작업 0 ②가 Grep으로 확인한다.
- `verify.ps1`의 **세 자리**(R13k4 꼴): ⓐ 스크립트 표 125행(`r13k4busker …`) 뒤에 두 줄로 `r13k5… = 'run_duel_stats.ps1'` 스물 ⓑ 인자 표 628행(`r13k4splashmiss`) 뒤, 닫는 `}`(629) 앞에 ASCII 주석 `# Plan R13k5 decision 5551: moment lines on ten day 12-29 boards (two hands each).` ⓒ 출력 거름 747행 뒤 한 줄 — 스물의 이름 목록 · `'^(stat|score|habit|flourish|moment),'`. `impact.psd1` 0줄(R13k2~R13k4 선례).
- **잼 보고 꼴**(R13k4 D4 그대로): 판마다 A / B의 100점 수 · `fired`, 줄마다 두 손 `holds` 합(닿음 ≥ 10), 판의 갈림(|`fired` 차| ≥ 20인 열쇠), 갈림이 `none`에서만 났는가, **걸음 → 돈 부름의 `logs:` 폴더**. 문 아님 — 못 닿은 줄 · 안 갈린 판은 BACKLOG(R13k5-1)에 적고 R13m이 열쇠를 볼지 정한다.
- 어림(적기만): `sister_hat` · `guild_hat`은 B가 ONLY_PART, A가 UNTOUCHED · `none`으로 갈림. BIG_FINISH 넷은 B가 큰 칼질 빈틈에서만 무너뜨려 `big_finish`로 갈림(`busker_song` 9 대 55의 꼴). PARRIED 넷은 B가 `parried`, A가 `untouched` · `none`. `guild_hat`의 A는 다른 데 스침 감점(−10씩)으로 SUCCESS가 드물어 `none`이 클 어림 — 그러면 갈림은 B의 ONLY_PART에서만 나고 `none`만의 갈림이 아니다(B 쪽이 열쇠).

## 걸릴 시험 (R13k2-5 — 진짜 판을 도는 시험을 먼저 훑음)

| 시험 · 표 | 자리 | 고침 / 기대 |
|---|---|---|
| T593 `REAL_TABLE` | `moment_tests.gd` 37 | **고침** — 열둘 더함(스물셋 → 서른다섯: 판 열 + `sister_hat_topple` · `sister_hat_fair`) |
| T593 `_rule_problems` · `_key_pairing` | `moment_tests.gd` 460~551 | 기대 PASS(0줄) — ONLY_PART 부위 1 = 판의 `target_part` 1(`sister_hat` 셋 · `guild_hat`), BIG_FINISH 넷의 상대에 is_big 있음(06 · 08 큰 베기 · 09 크게 치받기) · 무장 해제 조건 없음, UNTOUCHED `pair_straw` 7 > 6 · `dance_booth` 3 > 2(`count` 기본 2 — `provoke_condition.gd` 6), (열쇠, 구간, 부위) 겹침 없음, 가산 판 0 |
| T598 순간 줄 | `regulars_tests.gd` 198~215 | 기대 PASS — `sister_hat_topple` · `_fair`에 S0과 같은 두 줄 |
| `sequel2_tests` ① `dance_beat` | `sequel2_tests.gd` 460 · 474 | 기대 PASS — 해냄 기록이 몸통 유효타 하나(STRIKE 0)라 UNTOUCHED · PARRIED가 안 섬 |
| `client_line_tests` | `client_line_tests.gd` 38(`dance_beat`) | 기대 PASS — 한마디 길이만 본다 |
| `pair_tests` ⑤ · `hold_tests` ④ | `pair_tests.gd` 880~885 · `hold_tests.gd` 595~600 | 기대 PASS — 표의 판에 이 계획의 판이 없다(`pair_hatter` · `after_*` · `close_baker` 등) |
| 스토리 S1 사본 | `story_tables.gd` 94 `RECURRING_STEPS` | 기대 PASS — `moment_lines`를 견주는 시험 0(Grep `moment_lines` — `regulars_tests` T598뿐) |
| 걷기 골든 · UI | `story_walk_42` · `_100` · UI 191장 | 기대 same — 줄은 걷기의 판 · 돈 · 평판을 안 바꾸고(R13k4 same), 이 판들의 UI 장은 모두 카운터(`ui_shots.gd` 1087 · 1092 · 1099 · 1364 · 1376 · 1486, `client_shots.gd` 24)라 순간 줄이 안 선다. **새 찍기 장 0** |

- 작업 0 ①이 한 번 더 훑는다: 열둘 판 이름 · `load_tree(COMMISSION_DIR)`를 도는 시험 가운데 정산 글을 단언하는 줄(`success_line` 견줌 · `["words"] ==` · `["reaction"] ==` · `reaction_words`). 표에 없는 자리가 나오면 R13k4 W1의 차례(먼저 `count`를 판의 뜻 안에서 올려 피함, 안 되면 그 시험의 기대 글을 순간 줄로 고쳐 보고서에).

## 작업 목록

**차례**: 작업 0 → 1~3 → 확인 ① → 커밋 C1 → 작업 4(문서) → 커밋 C2.

| # | 대상 | 할 일 | 완료 확인 |
|---|---|---|---|
| 0 | 읽기만(구현자 ①~④, 메인 ⑤) | ① "걸릴 시험" 끝 줄의 Grep ② `tests/duel_stats.gd` 198~313에서 `--big-finish`가 `--meet=mid` · `--provoke=on` · `--counter=arm`과 함께 받아지는지(거절하는 `print("stat,…")` 줄 Grep) — 안 되면 그 B를 A + `-Guard parry -Jitter 0.15`로(그 판 줄 1을 PARRIED로 바꾸지는 않음 — 보고서에 적고 W2) · 캐시의 `bot.oncesilk.txt` 100점 줄(있으면) ③ D4 A 인자 열이 옮긴 걸음과 같고 `-Tier`가 D1 표의 단과 같은지 ④ `opponent_02.tres` 7단 `tier_*`의 `attacks`에서 is_big인 것의 수 / 전체(D2 02 규칙의 근거 — 적기만) ⑤ 메인: `git -C C:\godot\bravi-r02b diff --stat 7a712c1b story-130 -- <열둘 판 경로> tests/moment_tests.gd tests/verify.ps1`(스토리 나무가 같은 파일을 고쳤는가 — 알림 ②) | 보고서 "작업 0"에 다섯 줄 |
| 1 | `data/commissions/variants/` 열둘(`boar_drive` · `dance_beat` · `sister_hat` · `sister_hat_topple` · `sister_hat_fair` · `pair_busker` · `pair_straw` · `draper_silk` · `straw_stall` · `guild_hat` · `hive_pipe` · `dance_booth`) | D2 — `moment_lines` 둘씩 · `ext_resource` · `load_steps` +3. 사본 둘은 S0과 같은 값. 다른 칸 0줄 | T593 PASS(INFO의 "가장 긴 줄" · 셈 높이를 판마다 보고) · T598 PASS |
| 2 | `tests/moment_tests.gd` | `REAL_TABLE` 열둘 더함(서른다섯). 규칙 · 반증 0줄 | T593 PASS |
| 3 | `tests/verify.ps1` | D4 걸음 스물 — 세 자리 | `check.ps1 -DryRun`의 표 검사 OK · 확인 ①에 걸음마다 `moment,` 줄 |
| — | 메인: `git -C C:\godot\bravi-r02b diff --stat`이 위 열네 파일 밖을 안 건드림(`scripts/` 0) | | 보고서 "한 일"의 파일 목록 |
| — | **커밋 C1**(작업 1~3 — 확인 ① 뒤) | | |
| 4 | 문서 | 아래 "문서" | — |
| — | **커밋 C2**(문서 — 메인) | | |

## 확인 (verifier 하나 — 메인은 요약과 로그 줄만)

세션 모델이 Fable이라 메인은 `check.ps1`을 직접 돌리지 않고 **verifier 하나**에게 한 명령을 맡긴다: PowerShell 도구 `timeout` 600000 · 전경, **`PARTIAL`이면 같은 명령을 다시, 많아야 6번 — 그래도 PARTIAL이면 멈추고 마지막 요약과 남은 걸음을 보고**(캐시에서 이어 감 — 메인이 그 자리에서 W3를 고른다). verifier가 PARTIAL 고리를 그때까지 맡고, 메인은 그 사이 둘째 verifier를 부르지 않는다(BACKLOG R13k4-4 — 같은 나무에서 `check.ps1` 두 벌). 백그라운드로 넘어가면 메인은 verifier가 알려 준 출력 파일의 `^CHECK:` 줄만 기다린다.

| # | 언제 | 명령(한 줄) | 기대 요약 |
|---|---|---|---|
| ① | 작업 1~3 뒤 | `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-r02b\tests\check.ps1 -Turn rules -Budget 240 -TestJobs 2 -Bots r13k5boar,r13k5boarbig,r13k5dance,r13k5danceparry,r13k5hat,r13k5hatonly,r13k5busker,r13k5buskerparry,r13k5straw,r13k5strawparry,r13k5silk,r13k5silkbig,r13k5stall,r13k5stallbig,r13k5guild,r13k5guildonly,r13k5pipe,r13k5piperead,r13k5booth,r13k5boothbig` | `CHECK: OK`(어림 3~5 부름). tests ALL PASS(T593 · T598 포함) · storygold 42 · 100 same · ui same(191장, 새 장 0) · 봇 스물이 돎(문 없음). `-Long` 안 씀(D0) |
| ② | ①에서 어떤 B가 인자를 거절했을 때만 | 작업 0 ②의 갈래로 그 걸음만 바꾼 뒤 ①과 같은 명령(나머지는 캐시) | `CHECK: OK` |

- **`moment,` 줄은 verifier에게 옮기게 하지 않는다**: 메인이 부름마다 요약의 `logs:` 폴더에서 Grep — `pattern "^(moment|stat|score|flourish),"`, `glob "main-bot-r13k5*"`. 그 줄은 **걸음이 실제로 돈 부름**의 `logs:` 폴더 안 `main-bot-<걸음>\godot-main-bot-<걸음>.log`에만 있다(캐시 `C:\godot\.bravi-verify-cache\k1-<열쇠>\<판>\bot.<걸음>.txt`에는 `moment`가 안 남는다 — BACKLOG R13k-2). 부름이 여럿이면 걸음마다 돈 부름의 폴더를 보고서 잼 표 끝 칸에 적는다. 줄의 꼴: `moment,<이름>,<종류>,opening=3<꼬리>,runs=60,fired=<열쇠>:<n>;…|none:<n>,holds=<열쇠>:<n>;…`.
- **기대 밖이면 멈춤**: 골든 · UI가 same이 아니면 원인을 보고(W4). 테스트 실패는 W1 · W5.
- 정산 화면에서 사람 눈으로 본 적은 없다 — 보고서 "확인 못 한 것"(말풍선 두 줄은 T593이 실제 글꼴로 잰다, R13k3 · R13k4 선례).

## 문서 (C2 — 메인)

- `docs/DECISIONS.md` 5547~5551(D0~D4 — 잰 값으로: 걸음 수 · 부름 수 · 판마다 두 손 `fired` · 가장 긴 줄).
- `docs/rules/commissions.md` 142행(줄 얹은 판에 R13k5 열둘 — `REAL_TABLE` 서른다섯), 143행 끝(R13k5 덧붙임 한 줄: 02 상대 판에는 BIG_FINISH를 안 쓴다 — 휩쓸기가 is_big · 뜻 틀 ④ ONLY_PART · ⑤ BIG_FINISH는 판에 묶인 그림으로, "나머지 1~30일 판 열은 R13k5" 꼬리를 지움).
- `docs/BACKLOG.md`: R13k4-1 끝맺음(R13k5), R13k4-2 끝맺음(5550 — 그대로, 판 R18에서 사람 손 빈도). 새 줄: R13k5-1 [R13m] 이 계획 잼에서 못 닿은 줄 · 안 갈린 판 · `none`만의 갈림, R13k5-2 [도구 갈래 후보] 찌르지 않고 몸통을 베는 받아치기 · 끝내기(`-Counter`/`-Finisher`의 몸통 베기 갈래 — `draper_silk` ONLY_PART(2)를 잴 길, D1).
- 로드맵 37행 R13k 줄 꼬리에 "R13k5(순간 줄 ㄴ 뒤 몫 — 끝)".
- `docs/PROGRESS.md` 끝 · 보고서 `docs/reports/R13k5-moment-rest.md`(D1 표 · 줄 표 · 두 손 `fired` 표 · 가장 긴 줄) · `docs/HANDOFF.md` 규칙 갈래 문단(다음은 R13m) · 스토리 알림 블록(아래). `docs/story/characters.md` 0줄, CLAUDE.md 0줄(R13m).

## 위험

- **W1 표에 없는 옛 정산 시험이 문다**: "걸릴 시험" 끝 줄의 차례. 판의 뜻에 맞는 `count`로 못 피하는 시험이 셋을 넘으면 멈추고 보고.
- **W2 봇 인자 거절 · B가 열쇠에 안 닿음**: 확인 ②. 그래도 안 되면 그 판은 B를 비우고(A만 잼) 보고서에 수 — 줄은 그대로(문 아님). ONLY_PART 두 판의 B(`-Counter hand`)가 모자를 못 무너뜨려(모자 1칸 — 스침 일곱) 시간 초과가 많으면 `guild_hat`은 종 뒤 70(PARTIAL)이라 `fired`가 `none`으로 몰릴 수 있다 — 적고 R13m으로.
- **W3 시간 · 메모리**(이 컴퓨터): 부름이 여섯을 넘으면 D0의 끊을 자리(`hive_pipe` · `dance_booth` → R13k6 — 줄 · `REAL_TABLE` · 걸음 넷을 되돌림).
- **W4 골든 · UI가 바뀜**: 멈춤 — 순간 줄이 걷기 기록이나 카운터에 실리는 길이 있다는 뜻이라 원인 날 · 장을 보고.
- **W5 줄이 두 줄을 넘음**: 같은 뜻 · 같은 틀로 줄여 보고서에 전 · 후(걸린 것 낱말은 남긴다). 고친 줄도 D2 틀 표와 견준다.
- **W6 스토리 나무와 합칠 때**: 작업 0 ⑤의 결과대로 — 그쪽이 같은 판 파일을 고쳤으면 행의 합. `sister_hat` 셋의 줄은 T598이 묶으니 그쪽이 사본을 고쳤으면 S0 줄과 같게.

## R13m에 넘길 것

- **R13m = 여섯째 묶음 점검**(묶음의 `-Full -Long` · 공용 `main` ff 받기 · CLAUDE.md 4장 요약이 달라지는지) → 그 뒤 판 R18.
- 이 계획 잼의 BACKLOG R13k5-1(못 닿은 줄 · 안 갈린 판)과 R13k4-2의 남은 적어 둠(대련 둘의 막는 봇 UNTOUCHED 60/60 · `customs_boots` UNTOUCHED `holds` 13)을 같이 본다 — 열쇠를 바꿀 판이 있으면 R13m의 덧계획으로.
- **T593 규칙 후보 둘**(이번엔 안 만듦): ① "상대의 그날 단 공격 대부분이 is_big이면 BIG_FINISH를 못 얹는다"(D2 02 규칙 — 작업 0 ④의 비중이 문턱의 근거) ② "ONLY_PART 줄은 그 판을 잴 봇 손이 있을 때만"(D1 `draper_silk` — 도구 R13k5-2가 생기면).
- 순간 줄을 얹은 1~30일 판이 R13k5로 다 찼는지(`REAL_TABLE` 서른다섯 · 줄 없는 1~30일 첫날 판의 목록)를 R13m이 한 번 훑는다 — 스토리 나무 몫의 판은 알림으로만.
- 판 R18 물음 후보: `straw_credit` PARRIED 3의 사람 손 빈도(D3), 줄 스물이 "짚었다"로 읽히는지(사람 눈 — 정산 말풍선).

## 스토리 나무에 알릴 것 (메인이 HANDOFF 스토리 알림 블록에)

"R13k5가 이 나무의 12~29일차 규칙 판 열(+ 기억 사본 둘)에 순간 줄을 둘씩 얹었다 — ① `variants/boar_drive` · `dance_beat` · `sister_hat` · `sister_hat_topple` · `sister_hat_fair` · `pair_busker` · `pair_straw` · `draper_silk` · `straw_stall` · `guild_hat` · `hive_pipe` · `dance_booth`(`moment_lines`만 — 사연 · 한마디 · 값 0줄. `sister_hat_s1_kept` · `_s1_failed`는 그쪽 몫이라 0줄). ② 고친 파일과 그쪽 가지(`story-130`, 갈림점 `7a712c1b`)의 견줌: <작업 0 ⑤의 결과 — 그쪽 0이면 '그쪽 0', 고쳤으면 '행의 합으로'> · `moment_tests.gd`(`REAL_TABLE` 서른다섯 — 합칠 때 두 쪽이 더한 판의 합) · `verify.ps1`(걸음 스물). ③ **줄 규칙 덧붙임**(5549): 02(브루노) 상대 판에는 BIG_FINISH 줄을 얹지 않는다(휩쓸기가 큰 칼질이라 거의 모든 끝에 선다). ONLY_PART · BIG_FINISH 줄은 판에 묶인 그림으로 — "~에만 닿았다" · "크게 휘두른 틈에" · "큰 베기 끝에"는 이미 쓰였다. `sister_hat`의 S1 사본에 순간 줄을 얹으려면 그쪽 계획에서(T598은 기억 사본만 묶는다). ④ 권고(R13k4 알림 ④ 그대로): 판마다 줄 둘, 걸린 것을 짚고 이 나무의 줄 틀과 겹치지 않게(계획 R13k5 D2 틀 표)."

## 메인이 대신 고른 것 (묶음 규칙 — 멈추지 않음. 사용자가 뒤집을 수 있음)

1. **끊지 않음**(D0 · 5547): 걸음 스물을 한 계획에. 끊을 자리는 `hive_pipe` · `dance_booth` → R13k6(부름 여섯 초과 때만). 되돌리기 쉬움 — 계획 경계뿐.
2. **`straw_credit` PARRIED `count` 3 그대로**(D3 · 5550): 안 갈림의 뿌리가 줄 1과 두 손의 같음이라 `count`로 못 고친다. 되돌리기 쉬움 — 한 칸 + 걸음 둘.
3. **R13k4 D1 표에서 열쇠를 바꾼 판 셋**(D1 · 5548): `boar_drive` ONLY_PART → BIG_FINISH(사연이 권한 맞받아 찌르기와 엇갈림), `draper_silk` ONLY_PART(2) → BIG_FINISH(봇이 잴 수 없음), `dance_booth` PARRIED → BIG_FINISH(같은 의뢰인 `dance_beat`와 겹침). 되돌리기 쉬움 — 줄 한 칸 + 걸음 하나.
4. **02 상대 판에 BIG_FINISH 안 씀**(D2 · 5549): 규칙 글 한 줄, T593 규칙은 안 만듦(R13m 후보).
5. **`draper_silk`의 A 손을 `-Counter arm`으로**(D4 · 5551): 옮긴 걸음 `oncesilk`에 한 칸 더함 — 찌르기 금지를 덜 어겨 SUCCESS에 닿게.
6. **`hive_pipe`의 B를 `-Guard read`로**(D4): 02의 휩쓸기에 패리를 누르지 않는 손.
