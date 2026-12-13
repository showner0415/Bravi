# 073b — 095 가지 합침 · 오타비아의 판 하나

- 계획 번호 073b(073의 덧계획), 버전 **v2**(2026-12-12)
- **v2 고침(실행 중 변경)**: v1 2744의 전제("12는 무장 해제로 선 적이 없다")가 틀렸다 — `variants/matteo_signature_*`가 이미 무장 해제 × 12라 C2a에서 T198 ② · T404 ②가 떨어졌다. 오타비아 판을 **받아 주기 × 12 페루초**로 바꾸고(2744 · 2746 · 2748 · 2751, C2a "v1에서 고칠 것"), C1의 소식 자리 옮김을 2754로 적었다. 이름 · 날 · 문 · 무대 · 그림 · 값은 그대로.
- 단계: 1~6단계 끝, 진행 중 ① 메인 스토리. 073 결정 2704 ④("1막 사람의 판이 셋 미만이면 073b")와 BACKLOG 073-2 · 073-3의 몫. 6단계 안 — 단계를 넘지 않는다.
- 크기: 중간. 합침(충돌 18파일) + 새 의뢰 하나 · 이야기 하나 · 머리 날 파일 하나 + 저장 날 고침 + 문서. 그림 0 · 상대 파일 0 · `scripts/` 0줄 · 테스트 함수 0줄(표 · 수 · 명단 · 상수만).
- 번호: 새 결정 **2740~2754**(2754는 v2 — 실행 중에 정한 것. 아래 2740 — 두 가지의 끝 2710 · 2739 뒤). 새 테스트 id 0(다음 빈 번호 **T452** 그대로 — 095 쪽도 새 id 0).
- 작업 나무 `C:\godot\bravi-096e2`, 가지 `story-073b`(바탕 `story-073` d15cf38). 합칠 가지 `story-095b` 98c335f(작업 폴더 `C:\godot\bravi-095` — 같은 저장소의 가지라 이 나무에서 바로 합친다). 차례표 이름 `story-096e2`. 걷기 · 골든 산출 폴더 `C:\godot\bravi-073b-gold\`(나무 밖, 새로).
- 검토: **두 검토**(일정 · 조건 · 글 · 테스트 표가 함께 걸림).

## 사용자 결정 필요

**막는 물음 0.** 묶음 규칙대로 메인이 아래 기본값으로 간다.

1. **095c-2 — 76일차 멧돼지 판의 자리**(BACKLOG 095c-2, 095 결정 2739): 기본 **76일차 그대로**. 073b는 합친 나무에서 반반 손의 5장 · 엔딩이 띠(5장 68~78 · 엔딩 85 이하) 안인지만 다시 보고 적는다(2743). 사용자가 옮기기를 고르면 095d(T426 ⑤ 라를 넓힘 — 86 · 88 · 89 · 91 가운데로)가 든다 — 073b의 결과는 달라지지 않는다.
2. **오타비아 판의 꼴**(2744~2747): 기본 **70일차 · 받아 주기(받아냄 8) × 12 페루초 · 광장 · 문 `knot.veteran`**(v2 — v1의 무장 해제는 `matteo_signature`와 같은 조합), 글 · 값은 임시. 판 S-L 계열에서 손맛 · 글이 어긋나면 뒤집는다(버린 길은 2751). 되돌리기 쉽다(파일 넷 + 표 줄).
3. **알림(결정 아님)**: 판 S-L-2의 반반 손 저장 날이 바뀔 수 있다(지금 `-Day 82`). 합침과 새 판으로 반반 손의 1막 끝이 당겨지면 저장 날을 그 날 + 1로 고친다(2749) — 판의 물음 · 답 칸은 그대로다. 보고서 4번에 새 날을 적는다.
4. **판 S-L-2**(`docs/HANDOFF_BOARDS.md` 370~401행): 답 칸이 비었다. L-4 · L-11 · L-13 · L-14는 "답 없을 때" 값 그대로라 **073b에서 할 것 없음** — 표를 고치지 않는다(저장 날 한 줄만 2749).

## 근거

- **095 가지가 한 일**(`C:\godot\bravi-095\docs\reports\095*.md` 1절 · `DECISIONS.md` 4688~4740행):
  - 095(글만): 데이터 다섯 · 노트 넷, 골든 SAME. 095 결정 2700~2709.
  - 095b: `variants/porter_price`(80일차 `tail_b3`, 토마소 × 14 우고, 칼 든 팔 유효타만) · `variants/washer_bank`(85일차 `tail_b1`, 넬라 × 13 마르치아, 첫 피), 문 둘 다 `knot.dyers`(T410 `GATED_ONE_OFFS`), 소식 `dyers_pact` · `washer_downstream`. 095 결정 2710~2722.
  - 095c: `variants/boar_ledger`(76일차 `tail_6`, 마테오 × 09, 몸통 유효타만) · `variants/silvio_band`(83일차 `tail_b6`, 실비오 × 06, 무장 해제 셋 — 조건은 `chains/wedding_1` 그대로), 문 없음(T410 `ONE_OFFS`), 소식 `boar_feast`. 095 결정 2725~2739.
  - 수: T490 줄 +8(74 → 82), 의뢰 나무 +4(125 → 129), `day_schedule.tres` `load_steps` +11(181 → 192), 새 테스트 id 0 · 테스트 함수 0줄 · `scripts/` 0줄(보고서 095b · 095c 14행). `tests/run_tests.gd` · `tests/impact.psd1`는 095 쪽에서 안 고침(새 이름 Grep 0).
  - 095c 실행에서 W2가 걸렸다(095 결정 2739): 반반 손의 5장 열쇠 78 → 77 · 엔딩 81 → 77(띠 안). 메인이 76 그대로를 골랐다.
- **이 나무(073 쪽)의 수**: T490 `ROW_COUNT` 82(`tests/score_script_tests.gd` 18행 — 096d 뒤 74에 088b · 088c · 072의 +8), 의뢰 나무 137(`sequence_tests.gd` 193 · `timed_tests.gd` 239 · `provoke_tests.gd` 270행), `load_steps` 210, `character_tests.gd` `KNOWN_SHORT` 열 줄(17~27행 — 멧돼지 · 라파엘레 · 오타비아 `{"games": 2, "to": "073b"}`, 토마소 `{"games": 1, "to": "097"}`, 되풀이 의뢰인 여섯 `stages 1`) · `STRICT_IDS` 37. 결정은 2618~2710, 다음 빈 2711.
- **결정 번호 겹침**: 두 가지 모두 2700부터 썼다 — 073 쪽 2700(072)~2710(073), 095 쪽 2700~2739. 겹치는 것은 **2700~2710** 열한 개. 이 나무의 코드 · 테스트 주석은 이미 "073 2704" · "073 2706" 꼴로 계획 번호를 붙여 가리키고(`tests/character_tests.gd` 14 · 59행, `tests/story_save.gd` 160 · 162행, `tools/play-story-ch1.ps1` 16행), 095 쪽 주석은 2719 · 2734만 가리킨다(`tests/score_script_tests.gd` 194 · 201행, `tests/chain_tests.gd` 24행) — 겹치는 범위 밖.
- **오타비아**: 노트 `docs/story/characters.md` 447~459행 — 판은 `chains/veteran_2`(× 11 로산나, 다리) · `chains/veteran_4`(× 07 굴리엘모, 대련, `knot.veteran` · 해냄 `veteran_kept`) 둘. 소식 둘(`veteran_sergeant` · `veteran_line`)에는 이름이 없어 T424는 2로 센다(자리 표 40행의 4는 틀림 — BACKLOG 073-3). S1(칙령의 소문)은 〔노트만 → 097〕 — 칙령은 아직 데이터 어디에도 없다(Grep 0). ④ 연계의 날은 36 · 41 · 47 · 52(날 파일 Grep).
- **61~78의 빈 날**(095c 계획 22 · 80~92 · 263행, 합친 뒤의 날 파일 Glob): 머리 날 파일이 없는 날은 65(`tail_2`) · 68(`tail_5`) · 70(`tail_7`) · 71(`tail_1`) · 75(`tail_5`) · 77(`tail_7`). 79~91의 머리 자리는 0(80 · 83 · 85 · 87 · 90이 참, 나머지는 `late_base`), 92~98은 T420 ③ 금지. 그날의 앞 셋(머리 · 둘째 · 셋째): 65 = ? · 07|04 · 06, 68 · 75 = ? · 07 · 01, 70 · 77 = ? · 07 · 03, 71 = ? · 06 · 01. 이웃 머리: 64 `physician_1` × 12, 66 `wedding_3` × 07, 67 `relic_2` × 09, 69 `physician_2` × 14, 72 `customs_dice` × 08, 74 `physician_3` × 05, 76 `boar_ledger` × 09, 78 `relic_4` × 14.
- **R08의 새 조건**: 이 나무에 실려 있다(`tests/sequence_tests.gd` T514 · `timed_tests.gd` T517 · `provoke_tests.gd`). 판 R8은 아직(`HANDOFF_BOARDS.md`에 "판 R8" 0건) — 095 결정 2737과 같이 스토리 판에 먼저 쓰지 않는다.
- **판 S-L-2 저장**(073 결정 2706): `tests/story_save.gd` 161 · 163행 `SAVE_DAYS` · `ACT_END_HANDS {61: always, 82: half, 87: fail}`, `tests/story_save_main.gd` 123행(1막 끝 + 1 ≠ 저장 날이면 FAIL), `tools/play-story-ch1.ps1` 16 · 21 · 31행(`ValidateSet`). 엔딩은 `-Shop lasting` 걷기의 `ending=`(073 계획 V0 ⑤).
- **도구 꼴**: `docs/rules/workflow.md` 41행. 골든 500일 쓰기는 `tests/run_story_walk.ps1 -Mode base -Long -Hands always -WriteGolden`(그 파일 18행), 날 견줌은 `tests/golden_day_diff.ps1`(골든 넷).

## 목표와 범위

1. `story-095b`가 `story-073b`에 들고, 합친 나무가 `check.ps1`로 OK다(C1 — 합침 커밋 하나).
2. 오타비아의 판이 셋이 된다(`INFO T424` ottavia 3/4, `KNOWN_SHORT` 그 줄이 `{"games": 1, "to": "097"}`), 새 판은 70일차 머리에 선다(C2).
3. 합친 나무 · 새 판 뒤에도 모든 손의 장 띠 · 엔딩 띠가 안이다(095c-2를 다시 봄). 판 S-L-2의 세 저장 날이 실제 1막 끝 + 1과 맞는다.
4. `docs/story/characters-audit.md`의 "지금" 판 칸이 마지막 나무의 `INFO T424`와 같다(BACKLOG 073-2 · 073-3 닫음).
5. 마지막 나무에서 `-Full -Long` OK(계획 번호가 097로 바뀌는 자리).

범위 밖: 095c-2의 자리 옮기기(095d), 오타비아 S1(칙령 — 097), 멧돼지 · 라파엘레 · 토마소의 문턱 4 채우기(097), 판 S-L-2의 답 반영, R08 조건을 스토리 판에.

## 설계 결정

2740. **번호**. 결정 번호를 고쳐 쓰지 않는다. 2700~2710은 두 계획의 것이 같은 번호로 함께 있고, `docs/DECISIONS.md`의 095 절 머리에 한 줄을 둔다: "이 절의 2700~2710은 073 쪽(072 · 073)의 2700~2710과 번호가 겹친다 — 그 범위를 가리킬 때는 계획 번호를 붙인다('095 2707' · '073 2704'). 번호는 고쳐 쓰지 않았다(073b 2740)." 다른 문서의 맨 번호 2700~2710 인용은 고치지 않는다(모두 그 절 안 · 그 계획 문서 안이라 문맥으로 갈린다). 073b의 새 결정은 두 끝(2710 · 2739) 뒤인 **2740**부터. 새 테스트 id 없음, 다음 빈 T452. 되돌리기: 쉽다.

2741. **합침의 걸음과 가름**. 메인이 `git merge --no-ff --no-commit story-095b`로 합치고, 충돌 18파일을 셋으로 가른다. (가) 문서 열(`CLAUDE.md` · `docs/BACKLOG.md` · `DECISIONS.md` · `HANDOFF_BOARDS.md` · `HANDOFF_HISTORY.md` · `PROGRESS.md` · `docs/rules/day-and-reputation.md` · `docs/story/characters-audit.md` · `characters.md`)은 메인이 푼다. (나) 데이터 · 테스트 다섯(`data/day_schedule.tres` · `tests/provoke_tests.gd` · `score_script_tests.gd` · `sequence_tests.gd` · `timed_tests.gd`)과 저절로 합쳐진 `tests/character_tests.gd` `KNOWN_SHORT`는 구현자가 푼다. (다) 골든 넷은 손으로 합치지 않는다 — 메인이 073 쪽 것(`git checkout --ours`)으로 충돌만 닫고, Godot가 필요한 다시 쓰기는 차례표를 받아 verifier가 한다. 푸는 규칙: **두 쪽의 더한 줄을 모두 남기고, 같은 줄을 둘 다 고쳤으면 073 쪽(먼저 공용에 갈 줄) 뜻을 앞에, 095 쪽 뜻을 뒤에** 붙인다(095 결정 2703 · 2708의 "공용 줄 먼저"). 순서가 있는 목록(`DECISIONS` 절 · `PROGRESS` · `BACKLOG` 절)은 073 쪽 끝 뒤에 095 쪽을 잇는다. 뜻이 서로 어긋나는 줄이 나오면 고치지 말고 메인에게 보고한다. 되돌리기: 합침 커밋 하나를 되돌리면 된다.

2742. **합친 나무의 기대 수**(테스트가 실제 수를 찍으니 다르면 그 수가 095 쪽 몫으로 설명되는지 보고): T490 `ROW_COUNT` 82 + 8 = **90**, 의뢰 나무 137 + 4 = **141**(세 파일 다), `day_schedule.tres` `load_steps` = ext · sub 줄 수 + 1(기대 210 + 11 = **221**), `tests/run_tests.gd` · `tests/impact.psd1`은 073 쪽과 글자까지 같음(`git diff story-073b -- tests/run_tests.gd tests/impact.psd1`이 빔). `KNOWN_SHORT`(095 쪽 판이 든 뒤 — 2704 ①의 "배정 있는 줄만"): **멧돼지 줄 뺌**(095c 판 + 소식 → 4), **토마소 줄 뺌**(095b `porter_price` → 4), **라파엘레 `{"games": 1, "stages": 0, "to": "097"}`**(095b 소식 `dyers_pact` → 3 — 노트 · 자리 표의 배정 "097 · 3막(+1 → 4)"), 오타비아는 C1에서 그대로(`{"games": 2, ..., "to": "073b"}`). 기대와 다르면 `INFO T424`의 실제 수로 고치고 보고한다. 되돌리기: 쉽다.

2743. **095c-2를 합친 나무에서 다시 본다**(76 그대로): V1 ①의 `band,` · `bandend,` 줄이 여섯 손 모두 OK(반반 5장 68~78 · 엔딩 85 이하, 못 해냄 둘 5장 1~80 · 엔딩 100 이하)면 그대로 간다. 반반 손의 값은 보고서에 바탕(073 쪽 81) → 합친 뒤로 적는다(095 쪽에선 77). 어느 손이든 띠 밖이면 **C1 커밋 전에 멈추고** 메인에게 — 그때의 길은 095c-2의 095d(사용자 몫)이고, 073b는 C2로 가지 않는다.

2744. **오타비아의 판 `watch_gown`**(v2): 70일차(`tail_7`), **받아 주기(받아냄 8) × 12 페루초**(6단 — 55일차부터), 광장, 문 `knot.veteran`. 까닭:
- 오타비아의 장점이 곧 약점(야경대는 먼저 칼을 들지 않는다)이 조건 그 자체가 된다: 학생은 학칙의 사람이라 야경대가 손을 못 대지만, "학생이 먼저 칼을 든 판"이면 야경대 일지에 적을 수 있다 — 그래서 대리인도 같은 규정으로 서서 다 받아 낸 뒤에 끝낸다. S1("대리인 판을 시민의 일로 적어 둔다")의 앞 그림이 되고 칙령은 말하지 않는다(S1은 097 몫).
- ① 조건이 그녀의 다른 판(`veteran_1` 첫 피 × 07 · `veteran_2` 부위 × 11 · `veteran_3` 부위 × 08 · `veteran_4` 대련 × 07)과 모두 다르다.
- ② 70일차 줄(`day_70.tres`): 머리 → 둘째가 받아 주기 → 머리(`bet_head`, 07)라 T406 ④(이웃한 틀 — 첫 조건의 클래스 파일, 부위 의뢰만 부위까지)에 안 걸린다. 같은 줄의 `milliner_hold_pre_mask`(받아 주기 × 06, `knot.carnival`이면 빠짐)는 이웃이 아니다 — 다만 `knot.carnival`이 없고 `first_blood_usurer`가 빠지는 손(`knot.dojo`)에서는 그날 첫 셋에 받아 주기가 둘 선다(볼 거리, 막지 않음 — C2a ⑥).
- ③ 페루초의 버릇(칼 든 손을 두 번 스치면 교본 첫 장 — 허리 좌우 베기)은 트리거가 "스친 부위"라 받아 주기의 막기 · 받아넘김으로는 걸리지 않는다. 받아냄을 채우기 전의 스침은 하나에 −45이므로 귀띔은 "손을 스치면 감점에 허리 베기까지 받는다"는 경고로 읽히고, 다 채운 뒤에는 이미 아는 패턴이라 끝내는 유효타의 빈틈이 된다 — `chains/masterpiece_2`(받아 주기 × 13, 스친 부위 버릇의 귀띔을 그대로 둠)의 선례. 귀띔 문구는 v1 그대로.
- ④ 열쇠 `hold_condition.gd | opponent_12.tres`는 의뢰 나무에 없다(Grep — 받아 주기는 01~09 · 13뿐) — T404 ② · T198 ②에 새 짝이 생기지 않고, 둘인 열쇠는 v1 전의 15로 돌아간다. `PAIRED` 0줄.
- 메인의 생각과 다른 한 곳: 받아 주기는 **유효타로 끝나므로** "피는 안 돼요"는 글에서 뺀다(사연 · `haggle_agree_line` — 2746).
- 조건 · 자세 칸은 `chains/masterpiece_2.tres` 그대로(받아냄 8 · 먼저 댄 칼 −45 · 상대 자세 6 / 회복 3), 게이지 글만 오타비아 말로(`early_hint` "아직이에요" · `ready_text` "이제 끝내 주세요"). 값(임시, v1 그대로): 보수 45 · 팁 25(`relic_2` 받아 주기와 같음) · 평판 `{"accept": 0, "success": 2, "fail": -1, "win": 1}` · 흥정 별 3.
- 되돌리기: 쉽다(의뢰 파일 한 장 + T490 두 줄).

2745. **날 — 70**(095 결정 2714 · 2729의 규칙 그대로 센 표):

| 날(꼬리) | 앞 셋 | T406 ④(머리 → 둘째) | 그 밖 | 고름 |
|---|---|---|---|---|
| 65(`tail_2`) | 12 · 07\|04 · 06 | 무장 해제 → 몸통 | 64일차 머리가 12(`physician_1`) — 이틀 잇달아 페루초. 61~67이 모두 머리 날이 됨 | 안 씀 |
| 68(`tail_5`) | 12 · 07 · 01 | → 머리 | 67 · 69가 머리 날 | 예비 아님 |
| **70(`tail_7`)** | 12 · 07 · 03 | 받아 주기 → 머리(`bet_head`)(v2) | 64와 엿새 사이, 앞뒤 69 머리 · 71 꼬리 | **`watch_gown`** |
| 71(`tail_1`) | 12 · 06 · 01 | 무장 해제 → 칼 든 손(`usurer_hand`) — 틀은 다름(`week2_frame_tests.gd` 840행: 첫 조건의 클래스 파일, 부위 의뢰만 부위까지) | 앞 셋에 가장 잦은 06 · 01, 앞뒤 70 꼬리 · 72 머리 | 첫째 예비 |
| 75(`tail_5`) | 12 · 07 · 01 | → 머리 | 74 · 76이 머리 날 | 셋째 예비 |
| 77(`tail_7`) | 12 · 07 · 03 | → 머리 | 76 · 78이 머리 날 | 둘째 예비 |

- 70은 반반 손의 5장 띠(68~78) 안이다 — 65 말고는 모든 빈 날이 띠 안이고, 095c가 보였듯 띠 앞의 날이라도 판 하나가 차례를 밀 수 있어 띠를 피하는 날은 따로 없다. 걷기로 본다(2750 · W2).
- v2: 표의 "무장 해제 →"는 모두 "받아 주기 →"로 읽는다 — 예비 날의 둘째(몸통 · 머리 · 칼 든 손)와 모두 틀이 다르다. 71(`tail_1`)에는 받아 주기 판이 없어 2744 ②의 "하루 받아 주기 둘"도 없다.
- 70을 71보다 앞에 둔 것은 앞 셋에 가장 잦은 06(`walkfoe` 1-98 약 55)이 서지 않고 07 · 03이 서기 때문이다. T406 · T192 · T409 · T429가 70에서 떨어지면 날을 71 → 77 → 75 차례로 옮긴다(옮기면 2747 · 2748의 날 · 꼬리 · `GATED_ONE_OFFS`의 `day`를 같이). 넷 다 떨어지면 멈추고 메인에게.

2746. **글(초안, v2 — 글 · 값은 임시, 해요체, 오타비아의 말투는 `veteran_2` · `veteran_4` 그대로)**. v1에서 바뀐 칸은 사연 둘째 문단 · `success_line` · `partial_line` · `fail_line` · `haggle_agree_line` · 게이지 글 둘이고, 첫 문단 · `decline_line` · `haggle_refuse_line`은 v1 그대로:

| 칸 | 글 |
|---|---|
| `client_name` | 야경대장 오타비아 |
| 사연 첫 문단(버릇 귀띔 포함) | 오타비아예요. 밤마다 분수 앞 자리를 두고 학생들과 도제들이 시비예요. 오늘 밤엔 학생들이 장학생 페루초를 세웠대요. 그 학생은 칼 든 손을 두 번 스치면 교본 첫 장으로 돌아가 허리를 좌우로 베요. |
| 사연 둘째 문단 | 학생은 학칙의 사람이라 야경대가 손을 못 대요. 그래도 학생이 먼저 칼을 든 판이면 야경대 일지에 적을 수 있어요. 다 받아 내실 때까지 먼저 칼을 대지 마세요. 그다음에 끝내 주세요. 브루노는 판 둘레를 지켜요. |
| `success_line` | 다 받아 내고 끝냈어요. 일지에 학생이 먼저 들었다고 적었어요. |
| `partial_line` | 끝은 냈는데 먼저 칼을 댄 줄도 일지에 남았어요. 그만큼 덜게요. |
| `fail_line` | 일지에 적을 게 없어요. 값은 못 드려요. 브루노는 오늘 밤도 줄만 지켜요. |
| `decline_line` | 알겠어요. 오늘 밤은 학생 회관에 글이나 한 장 써 볼게요. |
| `haggle_agree_line` | 야경대 등잔 기름 값에서 덜어 볼게요. 대신 먼저 들면 안 돼요. |
| `haggle_refuse_line` | 시의회가 정한 값이라 더는 못 드려요. 처음 값으로 해요. |

- 사연은 280자 · 문단 둘 안(T117), 귀띔은 첫 문단 — 문구는 `chains/town_gown_1.tres`의 귀띔 그대로. 한마디는 정산 56 · 흥정 44 안(`client_line_tests`). 구현자는 `.Length`로 세어 보고한다.
- 모든 갈래에 같은 글이 선다: `knot.veteran`이 선 손은 결과와 상관없이 브루노가 야경대 줄에 섰다(소식 `veteran_sergeant` · `veteran_line` 둘 다). ⑧(학생 대 장인)의 결과 · 학장의 경고는 말하지 않는다(`knot.town_gown`이 없는 손에도 서므로).
- 게이지 글: `early_hint` "아직이에요" · `ready_text` "이제 끝내 주세요"(`masterpiece_2`와 같은 길이).
- v2: 이 판은 페루초를 벌하는 판이 아니라 "누가 먼저 들었나"를 적는 판이다 — `town_gown_2`의 "장학금을 거두신다"를 아는 손에게 내쫓는 판으로 읽히지 않게 학장 · 장학금은 말하지 않는다. "적힌다"의 꼴이 `variants/washer_ledger`("먼저 찌르면 비겁하다고 적힌다", 받아 주기 × 03)와 닮았으나 적히는 쪽이 반대(대리인이 아니라 학생)이고 적는 이가 야경대 규정이다 — 판 S-L에서 겹쳐 읽히면 글만 고친다.

2747. **문 · 자리**(095 결정 2707 · 2715의 꼴): 의뢰 `data/commissions/variants/watch_gown.tres` — 플래그 칸은 `requires_flags = ["knot.veteran"]` 하나(`success_flags` · `sets_flags` · `excluded_flags` · 짝 없음 — 한 번뿐인 판은 그 날의 머리에만 선다), 꼴은 095b `variants/porter_price.tres`(합친 뒤 이 나무에 있음)를 본뜬다. 이야기 `data/tales/watch_gown.tres`(`from_day` 70 — `data/tales/porter_price.tres`를 본뜸). 날 파일 `data/days/day_70.tres` = `watch_gown` + `tail_7` 전부(꼬리 파일을 복사해 머리를 맨 앞에 — 손으로 옮기지 않음). `data/day_schedule.tres` ext 둘(날 · 이야기) · `load_steps` +2 · `days` 70번째 칸 `tl_7` → `d_day70` · `tales` 끝에 하나. 소식 0. `knot.veteran`이 없는 손의 70일차는 지금과 같은 `tail_7`이다.

2748. **표 · 테스트**(테스트 함수 0줄 · `scripts/` 0줄 · 상대 파일 0줄): T410 `GATED_ONE_OFFS` +1(`"watch_gown": {"day": 70, "gate": "knot.veteran"}` — 주석 끝에 2748), T490 줄 +2(v2: `masterpiece_2` · `relic_2`의 받아 주기 두 줄 — `held` → 이김 100 · `rash` → 이김 55 — 과 같은 사건 · 띠를 경로만 바꿔, 주석 한 줄 "073b의 판(결정 2748): 조건 칸이 masterpiece_2와 같아(받아냄 8 · −45) 같은 사건 · 띠를 경로만 바꿔 쓴다."), `ROW_COUNT` 90 → **92**, 의뢰 나무 141 → **142**(세 파일), 명단: `counter_art_tests` `PORTRAITS`(`"watch_gown.tres": "ottavia.png"`) · `stage_tests` `ASSIGNED`(`"watch_gown.tres": "piazza.tres"`) · 12 페루초의 상대 명단(`physician_1.tres`가 든 `tests/*_opponent_tests.gd`의 그 목록 — 구현자가 Grep으로 찾아 명단을 보고) · 한 번뿐인 판 목록(`silvio_band.tres` · `porter_price.tres`가 든 다른 정확한 명단이 있으면 같은 꼴로). `KNOWN_SHORT` 오타비아 → `{"games": 1, "stages": 0, "to": "097"}`. T404 `PAIRED` 0줄(v2: 열쇠 `hold_condition.gd | opponent_12.tres`는 하나뿐 — 2744 ④). v2에서 `ROW_COUNT` 92 · 의뢰 나무 142 · 명단(상대 · 그림 · 무대 · 한 번뿐인 판)은 v1 그대로다 — 바뀌는 것은 조건뿐.

2749. **판 S-L-2 저장 날**(073 결정 2706을 합친 나무에 맞춤): V2 ②의 `-Shop lasting` 걷기에서 세 손(`always` · `half` · `fail`)의 `ending=`을 읽어 `SAVE_DAYS` · `ACT_END_HANDS`를 그 값 + 1로 고친다(`tests/story_save.gd` 161 · 163행, `tests/story_save_main.gd` 79행 주석, `tools/play-story-ch1.ps1` 16 · 21행 주석 · 31행 `ValidateSet`, `docs/HANDOFF_BOARDS.md` 371행의 `-Day` 셋). 기대: 61(늘 해냄 60)과 87(못 해냄 86)은 그대로, 반반은 82 → 78 안팎(095 쪽 엔딩 77). 값이 그대로면 0줄. 판의 물음 · 답은 고치지 않는다. 되돌리기: 쉽다.

2750. **골든 · 걷기의 기대**:
- **C1(합침)**: 골든 넷(`story_walk_100` · `tale_walk_100` · `tale_walk_100_nostory` · `story_walk_500`)을 다시 쓴다. `OLD14` 42일 셋 · 이벤트 골든은 SAME. `golden_day_diff -MinDay 76`(옛 = 073 쪽) → `RESULT: OK`(75일차까지 같음 — 095의 글 고침은 골든에 안 실리고 095 쪽 첫 판이 76). 새 이름 ⊆ {`porter_price`, `washer_bank`, `boar_ledger`, `silvio_band`}. 걷기 `RESULT OK`, 띠는 2743.
- **C2(오타비아)**: 골든 넷을 다시 쓴다. `golden_day_diff -MinDay 70`(옛 = C1 골든) → `RESULT: OK`. 새 이름 ⊆ {`watch_gown`}. `knot.veteran`이 없는 골든 손은 SAME일 수 있다(그대로 적는다). 걷기 `RESULT OK`, `band` · `bandend` · `walkchain` · `walkknot` 여섯 손 모두 띠 안 — C1 값과 달라도 띠 안이면 간다(2743의 길과 같음, 보고서에 바뀜을 적음). 다른 줄은 `walkfoe` · `walkfoeweek`(12가 늘고 그날 셋째 얼굴이 줄어듦) · `walkratio` · `walksum`(돈)만 기대.

2751. **버린 길**: (가) 받아 주기 × 13 마르치아 — `chains/masterpiece_2`가 같은 상대 · 같은 조건에 "물음을 끝까지 받아 낸 손"까지 같다. (나) 받아 주기 × 03 로렌초 — `variants/washer_ledger`가 "먼저 찌르면 비겁하다고 적힌다"로 같다. (다) 무장 해제 × 03 · 13 · 05 · 01 — `town_gown_2` · `wedding_1` · `silvio_scale` · `sister_sword`와 같은 짝. (라) 65일차 — 64일차 머리 12와 잇달음(2745). (마) 차례 · 시간 창 · 끌어내기 · 덧조건 — 판 R8 전(095 결정 2737). (바) 칙령의 소문을 이 판에 — S1은 097 몫이고 칙령은 아직 데이터에 없다. (사) 오타비아의 이름이 든 소식 하나를 더해 문턱 4까지 — 073 결정 2704 ④가 "셋 이상 문턱 미만은 097"로 갈랐다. (아, v2) **무장 해제 × 12 — `matteo_signature_kept` · `_failed` · `_declined`(1막 끝 플래그 뒤 판, 이야기 `from_day` 60 — 늘 해냄 손은 61일차 안팎부터 서서 70과 가깝다)와 같은 조합(v1의 전제 틀림)**. `PAIRED`에 줄을 더해 둘로 두는 길도 같은 까닭(가까운 날에 같은 상대 · 같은 조건이 잇달음)으로 버린다. (자, v2) 무장 해제 × 02 · 04 · 09 · 11 — 빈 짝이지만 상대가 학생 페루초가 아니면 사연의 학생 · 학칙 줄이 무너지고, 11은 `veteran_2`의 상대다. (차, v2) 부위 × 12의 빈 부위 — 오타비아에게 이미 부위 판(`veteran_2` · `veteran_3`)이 있고 "먼저 들지 않는다"는 규정과 이어지지 않는다.

2752. **노트 · 자리 표**(C3): `characters.md` 오타비아 S0 줄 끝에 "`data/commissions/variants/watch_gown.tres`(70일차, 문 `knot.veteran` — 학생이 먼저 든 판을 규정대로 받아 내고 일지에 적는 판, v2) 〔판〕", 나오는 판에 그 경로. 페루초 절의 S1 줄 끝에 같은 경로 한 구절(70일차 야경대 판의 상대). 자리 표: 모든 줄의 "판" 칸을 마지막 나무의 `INFO T424`로 다시 적는다(BACKLOG 073-2 · 073-3), 오타비아 줄 "판 3 · 모자란 것 판 1 · 고칠 계획 073b 끝(+1 → 3) · 097(+1 → 4)", 멧돼지 · 토마소 · 라파엘레 줄은 095 가지의 몫과 수로, 57행 아래에 "073b의 셈" 한 줄, 81행 배정 줄 "끝". S-L-2 표 · 판의 답 칸은 그대로(사용자 결정 4).

2753. **073 결정 2704 ②(멧돼지 097 판 하나)**: 095c가 판 하나 · 소식 하나로 멧돼지를 4에 올렸으므로 문턱 몫이 아니다. 자리 표 41행의 "097 +1(073 결정 2704 ②)"를 "095c 끝(→ 4) — 097의 판 하나는 문턱 몫 아님(노트 S2 '칼 없이 리본만 끊는 몰이'는 097 planner가 고름)"으로 고치고, 097에 넘길 줄로 보고서 5번에 적는다.

**실행 중에 정한 것(v2)**

2754. **C1 소식 자리 옮김**(메인, C1 실행 중 — `f22451e`에 듦): 095 쪽 소식 셋이 073 쪽 소식과 `scar` 5 · 6 자리에서 겹쳐 T411 ⑦이 떨어졌다. `boar_feast` → `ledger` 9, `dyers_pact` · `washer_downstream` → `ledger` 10으로 옮겼다. 늘 해냄 손에서 42 · 43일차에 서고, 약조 소식(`dyers_pact`)이 44일차 `raffaele_pond`보다 하루 앞선다 — 사용자 볼 거리(C3에서 `HANDOFF_BOARDS` 볼 거리 줄에 함께, 막지 않음). 되돌리기: 쉽다(소식 칸 셋).

## 작업 목록

차례: C0(바탕) → C1(합침 · 다시 셈) → V1(걷기 · 골든) → C1 커밋 → C2a(오타비아 판) → V2(걷기 · 골든 · 엔딩) → C2b(저장 날) → V3(저장 도구) → C2 커밋 → C3(문서) → 마지막 확인 → C3 커밋 → HANDOFF 커밋 · 멈춤.

Godot가 필요한 verifier 묶음(V1 · V2 · V3)은 메인이 먼저 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi\tests\wait_turn.ps1 -Name story-096e2 -MaxWaitSec 0`을 **백그라운드로** 걸어 "TURN"을 받고, 끝나면(실패해도) `-Release`. verifier에는 명령 하나씩(각 175000ms 안), 출력은 `C:\godot\bravi-073b-gold\<V>\`에 UTF-8 파일로, 견줌은 기계로(스크래치패드의 일회용 스크립트). `check.ps1`은 메인이 전경으로(차례를 스스로 받고 놓는다), `PARTIAL`이면 같은 명령을 다시.

### C0 — 바탕(메인)

| # | 할 일 | 확인 |
|---|---|---|
| ① | `git -C C:\godot\bravi-096e2 status`가 깨끗하고 가지가 `story-073b`, `git rev-parse story-095b`가 98c335f | 다르면 멈춤(다른 세션이 그 가지를 옮겼을 수 있음) |
| ② | 걷기 바탕: `git diff --stat 5188dde story-073b -- data scripts tests/run_story_walk.ps1 tests/story_walk.gd`가 비었고 `C:\godot\bravi-073-gold\v0\walk.txt` · `shop.txt`가 있으면 그 둘을 바탕으로 쓴다. 아니면 V1 앞에 verifier가 지금 나무(합치기 전)에서 V1 ① · ②와 같은 명령을 `C:\godot\bravi-073b-gold\v0\`로 | 바탕 파일 경로 둘 |

### C1 — 합침과 충돌 풀기(메인 + 구현자, 커밋은 V1 뒤)

| # | 누가 | 대상 | 할 일 | 확인 |
|---|---|---|---|---|
| ① | 메인 | 저장소 | `git merge --no-ff --no-commit story-095b` → 충돌 목록이 미리 본 18파일과 같은가 | 다르면(더 많으면) 새 파일을 2741의 갈래에 넣어 같은 규칙으로 |
| ② | 메인 | 골든 넷 | `git checkout --ours -- tests/golden/story_walk_100.txt tests/golden/story_walk_500.txt tests/golden/tale_walk_100.txt tests/golden/tale_walk_100_nostory.txt` 뒤 `git add` (손으로 합치지 않음 — V1 ③이 다시 씀) | 넷이 073 쪽과 같음 |
| ③ | 메인 | 문서 아홉(2741 가) | 2741의 규칙으로 푼다. `DECISIONS.md`는 073 쪽 2710 절 뒤에 095 · 095b · 095c 절을 잇고 095 절 머리에 2740의 한 줄. `CLAUDE.md` 9장 진행 줄은 073 쪽 줄에 "095 · 095b · 095c 끝(073b에서 합침)"을 넣는 꼴(나머지 갱신은 C3). `characters-audit.md`의 수 칸은 C3에서 `INFO T424`로 다시 적으니 여기서는 두 쪽 "고칠 계획" 글을 합치기만. `characters.md`는 사람 절마다 두 쪽 줄을 남기고, 같은 줄이면 073 쪽 뜻 + 095 쪽 구절 | `git diff --check` 깨끗, 충돌 표시(`<<<<<<<` · `>>>>>>>`) 0 — `Grep '^(<<<<<<<|>>>>>>>|=======)$'` |
| ④ | 구현자 | `data/day_schedule.tres` | 두 쪽의 ext 줄을 모두 남김(id 겹침이 있으면 095 쪽 id를 바꾸고 그 id를 쓰는 칸도), `days`는 칸마다 — 095 쪽이 바꾼 76 · 80 · 83 · 85번째 칸(`d_day76` · `d_day80` · `d_day83` · `d_day85`)과 073 쪽이 바꾼 칸을 모두 살림(같은 칸을 둘 다 바꿨으면 멈추고 보고), `tales` · `news`는 073 쪽 끝 뒤에 095 쪽 더한 것, `load_steps` = ext + sub 줄 수 + 1 | 2742(기대 221), 고친 칸 목록 보고 |
| ⑤ | 구현자 | `tests/score_script_tests.gd` | 두 쪽의 줄 묶음(073 쪽 088b · 088c · 072, 095 쪽 095b · 095c)을 모두 남기고 `ROW_COUNT := 90` | 2742 |
| ⑥ | 구현자 | `tests/sequence_tests.gd` 193 · `timed_tests.gd` 239 · `provoke_tests.gd` 270행 | 의뢰 나무 수 → **141**(셋 다, 메시지 글의 수도) | 2742 |
| ⑦ | 구현자 | `tests/character_tests.gd` `KNOWN_SHORT` | 2742의 꼴(멧돼지 · 토마소 줄 뺌, 라파엘레 `games 1 · to "097"`, 오타비아 그대로), 16행 주석은 그대로 | 확인 ⑨의 `INFO T424`와 맞댐 |
| ⑧ | 구현자 | 저절로 합쳐진 파일 | `tests/chain_tests.gd`(073 쪽 T451 · 095 쪽 `GATED_ONE_OFFS` · `ONE_OFFS`), 명단 다섯(`counter_art_tests` · `stage_tests` · `second` · `sixth` · `ninth_opponent_tests`)에 두 쪽 줄이 다 있고 겹친 줄이 없는가만 읽어 보고(고칠 것이 있으면 고치고 보고). `git diff story-073b -- tests/run_tests.gd tests/impact.psd1`이 비었는가 | 보고 |
| ⑨ | 메인 | 확인 ① | `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn story-096e2 -Budget 450 -Steps storygold500` (작업 나무에서, 전경). 기대: 빠른 층 · 통계 층 ALL PASS, `fail:`은 `storygold100` · `storygold500`(골든 — 다시 쓰기 전)뿐. 빠른 층이 끝났으면 `PARTIAL`이어도 다시 돌리지 않고 V1로(095 결정 2736의 교훈). 요약 끝 `logs:`의 `tests-*.log`에서 `INFO T424` 줄을 Grep — 표가 낡음 · 표 밖 모자람이 있으면 ⑦을 그 수로 | 다른 `fail:`이면 구현자에게(T406 · T409 · T410 · T426 · T429이면 095 쪽 날 파일과 073 쪽 꼬리가 어긋난 것부터 본다) |

- 구현자 지시문의 주의: Edit로만 고치고 다시 읽지 않기, 세션 폴더 밖이니 고칠 범위를 먼저 Read, `day_schedule.tres`는 한 줄이 길어 Grep으로 줄을 찾고 그 줄만, 로드한 자원은 고치지 않음, 범위 밖 떨어짐은 고치지 말고 보고.

### V1 — 합친 나무의 걷기 · 골든(verifier, C1 커밋 전)

| # | 명령(작업 나무에서) | 파일 | 판정 줄 |
|---|---|---|---|
| ① | `powershell -ExecutionPolicy Bypass -File tests/run_story_walk.ps1 -Mode base -Hands always,half,halfb,declinekey,fail,failhurt` | `v1\walk.txt` | `RESULT OK`. `^(band\|bandend\|walksum\|walkchain\|walkknot,[a-z]+,100\|walkratio\|walkfoe\|walkfoeweek),` 줄을 바탕(C0 ②)과 기계로 견준 다른 줄 목록(바탕 → 새). **띠 밖이 하나라도 있으면 여기서 멈춤**(2743) |
| ② | `powershell -ExecutionPolicy Bypass -File tests/run_story_walk.ps1 -Mode base -Hands always,half,fail -Shop lasting` | `v1\shop.txt` | 세 손의 `ending=`(2749의 참고 — 여기서는 적기만) |
| ③ | 지금 골든 넷을 `C:\godot\bravi-073b-gold\v1\golden-old\`에 복사 → `run_story_walk.ps1 -Mode base -WriteGolden` · `-Mode base -NoStory -WriteGolden` · `-Mode base -Hands always -WriteGolden` · `-Mode base -Long -Hands always -WriteGolden` | `v1\golden.txt` | `RESULT: OK` 넷. `OLD14` 셋은 쓰지 않음 |
| ④ | `powershell -ExecutionPolicy Bypass -File tests/golden_day_diff.ps1 -Before C:\godot\bravi-073b-gold\v1\golden-old -After tests\golden -MinDay 76` | `v1\daydiff.txt` | `RESULT: OK`, 골든마다 처음 다른 날 · 바뀐 열쇠 수. `EARLY`면 새 골든을 `golden-old`로 되돌리고 멈춤 |
| ⑤ | 새 이름 견줌(095b V1 ③ 꼴의 일회용 스크립트 — 새 골든의 `walk` 앞 셋 칸 이름 집합 − 옛 집합) | `v1\names.txt` | ⊆ {`porter_price`, `washer_bank`, `boar_ledger`, `silvio_band`} |

- 메인: V1 뒤 확인 ② `check.ps1 -Turn story-096e2 -Budget 450 -Steps storygold500` → **`CHECK: OK`**(PARTIAL이면 다시). 그 뒤 `git commit`(합침 커밋 C1 — 메시지에 "story-095b(98c335f)를 story-073b로 합침 — 충돌 18 해소, T490 90 · 의뢰 141 · 골든 넷 다시 씀, 결정 2740~2743"). **C1이 OK가 아니면 C2로 가지 않는다.**

### C2a — 오타비아의 판(구현자, 데이터 · 표)

| # | 대상 | 할 일 | 확인 |
|---|---|---|---|
| ① | `data/commissions/variants/watch_gown.tres`(새) | 2744 · 2746 · 2747. 파일 머리의 ext 줄 · 조건 · 자세 칸은 `chains/masterpiece_2.tres`에서(v2 — v1은 `wedding_1`, 고침은 ⑥), 플래그 칸의 꼴은 `variants/porter_price.tres`에서, 상대 `opponent_12`, 무대 `piazza`, 그림 `assets/art/clients/ottavia.png`, 플래그는 `requires_flags = ["knot.veteran"]`만 | T117(280자 · 문단 둘 · 귀띔 첫 문단) · `client_line_tests`, 글자 수 보고 |
| ② | `data/tales/watch_gown.tres`(새) | `data/tales/porter_price.tres`를 본떠 `from_day` 70 | T305 · T196 |
| ③ | `data/days/day_70.tres`(새) | `data/days/tail_7.tres`를 복사하고 `watch_gown`을 맨 앞에(2747) | T409 · T406 · T426 ⑤ · T429 |
| ④ | `data/day_schedule.tres` | ext 둘 · `load_steps` +2(기대 223) · `days` 70번째 칸 `d_day70` · `tales` 끝에 하나 | T406 · T420 |
| ⑤ | `tests/chain_tests.gd` · `score_script_tests.gd` · `sequence_tests` · `timed_tests` · `provoke_tests` · 명단 · `character_tests.gd` | 2748 그대로(`ROW_COUNT` 92, 의뢰 나무 142, 오타비아 `KNOWN_SHORT`) | 확인 ③ |

- 이름 겹침: `watch_gown`을 저장소 전체에서 Grep(0이어야).

**v2 — v1대로 넣은 파일에서 고칠 것**(구현자, 이 덩이만 보고 고친다. ② 이야기 · ③ `day_70` · ④ 일정 · 명단 · `ROW_COUNT` · 의뢰 나무 수 · `GATED_ONE_OFFS` · `KNOWN_SHORT` · 저장 날은 그대로):

| # | 대상 | 할 일 | 확인 |
|---|---|---|---|
| ⑥ | `data/commissions/variants/watch_gown.tres` | 조건을 받아 주기로: 무장 해제 스크립트의 ext 줄을 `chains/masterpiece_2.tres` 5행(`hold_condition.gd`, id `3_hold`)으로, `[sub_resource]` 덩이를 `masterpiece_2` 10~15행(`condition_hold` — 받아냄 8 · −45)으로 갈되 `early_hint` "아직이에요" · `ready_text` "이제 끝내 주세요", `conditions`는 `SubResource("condition_hold")` 하나, `opponent_posture_max` 6 · `opponent_recover_posture` 3(`masterpiece_2` 23 · 24행). `wedding_1`에서 온 다른 조건 · 자세 칸이 있으면 지운다(ext · sub 수가 같으면 `load_steps` 그대로). 글 칸: `dialogue`의 둘째 문단 · `success_line` · `partial_line` · `fail_line` · `haggle_agree_line`을 2746 v2 글로. 그 밖(이름 · 첫 문단 · 상대 `opponent_12` · 무대 · 그림 · 값 · 플래그 · `decline_line` · `haggle_refuse_line`)은 그대로 | T117 · `client_line_tests`, 사연 · 한마디의 `.Length` 보고 · `disarm`을 이 파일에서 Grep(0) |
| ⑦ | `tests/score_script_tests.gd` 223~225행 | 주석을 2748 v2 글로, 두 줄을 `_row(VARIANTS + "watch_gown.tres", "해냄", held, win, 100, 100, true)` · `_row(VARIANTS + "watch_gown.tres", "실수", rash, win, 55, 55, true)`로(139 · 140행 `relic_2` 꼴). `held` · `rash`가 그 자리에서 보이지 않으면 세 줄을 140행 바로 아래로 옮긴다. 줄 수 그대로(`ROW_COUNT` 92) | T490 |
| ⑧ | 보고만(0줄) | `day_70.tres`를 플래그 갈래(`knot.veteran` × `knot.carnival` × `knot.dojo`)로 걸러 첫 셋에 받아 주기가 둘 서는 갈래가 있는가(2744 ②) — 있으면 보고, 날은 옮기지 않는다(메인이 판 S-L 볼 거리로) | 보고 |

- v2 확인 ③에 더함: T198 ② · T404 ②가 통과(둘인 열쇠 15 = 짝 표 15줄). 통계 층에 `hold,watch_gown` 줄이 나오면 채운 판 · 채운 시각 평균을 `masterpiece_2` · `relic_2` 줄과 함께 보고(W5).
- 확인 ③(메인): `check.ps1 -Turn story-096e2 -Budget 450 -Steps storygold500` → 빠른 층 · 통계 층 ALL PASS, `fail:`은 `storygold100` · `storygold500`뿐(`knot.veteran` 손이 골든에 없으면 그것도 PASS일 수 있음). 빠른 층이 끝났으면 `PARTIAL`이어도 V2로. T406 · T192 · T409 · T429가 떨어지면 2745의 예비 날로 옮겨 다시(구현자).

### V2 — 새 판 뒤의 걷기 · 골든 · 엔딩(verifier)

V1 ①~⑤와 같은 명령을 `v2\`로. 다른 것만:
- ① 바탕은 `v1\walk.txt`. 판정은 2750 C2 줄 — 띠 밖이면 멈춤(W2), `walkchain`에서 ④ 연계(`veteran`)의 매듭 날이 그대로인가.
- ② `ending=` 셋 → 2749의 값(메인이 C2b 지시문에 옮김).
- ④ `-Before C:\godot\bravi-073b-gold\v2\golden-old -MinDay 70`, ⑤ 새 이름 ⊆ {`watch_gown`}. 골든마다 `watch_gown`이 든 줄 수를 적는다(0이면 그 손에 `knot.veteran`이 없다는 뜻 — 보고만).

### C2b — 저장 날(구현자) · V3(verifier)

| # | 대상 | 할 일 | 확인 |
|---|---|---|---|
| ① | `tests/story_save.gd` 161 · 163행 · `tests/story_save_main.gd` 79행 주석 · `tools/play-story-ch1.ps1` 16 · 21행 주석과 31행 `ValidateSet` | 2749 — V2 ②의 세 손 `ending=` + 1. 값이 그대로면 0줄(이 걸음을 건너뜀). 주석은 "073 2706 · 073b 2749" 꼴로 날만 바꿈 | V3 |
| ② | V3(verifier) | `powershell -ExecutionPolicy Bypass -File tools/play-story-ch1.ps1 -Day <늘 해냄> -NoPlay` · `-Day <반반> -NoPlay` · `-Day <못 해냄> -NoPlay`, 옛 날 하나 `-Day 55 -NoPlay`, 출력 `v3\save.txt` | `RESULT: OK` 넷, `STORY SAVE ACTEND hand=… ending=…` 셋이 V2 ②와 같음. `STORY SAVE FAIL`이면 멈춤 |

- 메인: 확인 ④ `check.ps1 -Turn story-096e2 -Budget 450 -Steps storygold500` → **`CHECK: OK`**. 같은 트리에서 `check.ps1 -Turn story-096e2 -Budget 450 -Tests character_tests` → 로그의 `INFO T424` 줄 전부를 `C:\godot\bravi-073b-gold\t424.txt`로(C3 ③의 바탕). 그 뒤 C2 커밋("073b C2: 오타비아의 판 watch_gown 70일차 × 12 받아 주기 · 저장 날 — 결정 2744~2749").

### C3 — 문서(메인, 코드 0줄)

| 파일 | 할 일 |
|---|---|
| `docs/DECISIONS.md` | "계획 073b" 절 — 2740~2753 한 줄씩 + 실행 줄(합침 커밋 · 띠의 실제 값 · 옮긴 날이 있으면 그 날) |
| `docs/story/characters.md` | 2752(오타비아 S0 · 나오는 판, 페루초 S1 한 구절) |
| `docs/story/characters-audit.md` | 2752 · 2753 — "판" 칸 모두를 `t424.txt`로, 오타비아 · 멧돼지 · 토마소 · 라파엘레 줄, 57행 아래 "073b의 셈" 한 줄, 81행 배정 줄 "끝" |
| `docs/rules/commissions.md` | `GATED_ONE_OFFS`의 줄 수와 `watch_gown` 한 구절(70일차, 문 `knot.veteran`) |
| `docs/rules/day-and-reputation.md` | 머리 날 파일에 61~78 창의 70(`watch_gown` + `tail_7`) 한 구절 |
| `docs/BACKLOG.md` | 073-2 · 073-3 닫음(073b), 095c-2에 "073b: 합친 나무 · 70일차 판 뒤 반반 5장 ○○ · 엔딩 ○○(띠 안)" 덧줄 — 사용자 결정은 그대로 열어 둠 |
| `docs/HANDOFF_BOARDS.md` | S-L-2 371행의 `-Day` 셋을 2749 값으로(물음 · 답 칸은 그대로), 볼 거리 한 줄(073b — 70일차 받아 주기 × 페루초 6단: "먼저 들지 않는다"는 규정이 조건으로 읽히는가 · 버릇 "교본 첫 장"의 귀띔이 받아 주기에서 경고로 읽히는가 · 그날 받아 주기 둘이 서는 손(C2a ⑧) · 2754의 약조 소식이 44일차 `raffaele_pond`보다 하루 앞섬, 막지 않음) |
| `docs/plans/091-long-run-roadmap.md` | 415행(073 줄)에 "073b 끝(2740~2753)" |
| `docs/PROGRESS.md` 끝 · `CLAUDE.md` 9장 진행 줄(073b 끝 · 095 묶음 합침 · 다음 097) · `docs/HANDOFF.md`(스토리 갈래 문단 — 앞 문단은 `HANDOFF_HISTORY.md` 머리로) | 10장 규칙 |
| `docs/reports/073b-merge-095b-ottavia.md` | 10장 형식: 합침(충돌 18의 풂 · 어긋남), 다시 센 수(2742 기대 대 실제), V1 · V2의 띠 · 골든 날 · 새 이름, 저장 날, 글자 수, `check.ps1` 요약 줄(확인 ② · ④ · 마지막), `storylong`의 `bandact,` · `walkratio,` 줄(못 해냄 · 다친 손), 4번(사용자 결정 1 · 2 · 3), 5번(097 — 2753의 멧돼지 · 라파엘레 · 토마소 · 오타비아 문턱 몫) |

### 마지막 확인(메인, C3를 쓴 트리에서)

1. `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn story-096e2 -Budget 450 -Steps storygold500` → `CHECK: OK`.
2. 계획 번호가 097로 바뀌는 자리라 같은 트리에서 `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn story-096e2 -Budget 450 -Full -Long` → `CHECK: OK`(`-Full`만으로는 `storylong`이 돌지 않는다 — 095 결정 2736). 요약에서 `tests wall:`을 073 2709(661초)와 견줘 적고, `storylong`의 `bandact,` 줄(못 해냄 · 다친 손 5장 · 엔딩 띠 안)을 보고서에.
3. C3 커밋 → `docs/HANDOFF.md` 1번을 "다음은 097"로 고쳐 커밋 → 멈추고 `/clear`를 청한다(CLAUDE.md 11장).

## 규칙 갈래에 알릴 파일

`scripts/` 0줄(합침도 — 095 가지는 `scripts/` · 상대 파일 0줄, 073b의 새 판은 기존 조건 · 상대만 씀). 규칙 갈래가 공용에서 같이 만질 수 있는 것:

| 파일 | 바뀜 |
|---|---|
| `data/day_schedule.tres` | ext +13(095 쪽 11 · 073b 2), `load_steps` 223(기대), `days` 70 · 76 · 80 · 83 · 85번째 칸, `tales` +5, `news` +3 |
| `tests/score_script_tests.gd` | T490 `ROW_COUNT` 82 → 92(095 쪽 +8 · 073b +2) |
| `tests/sequence_tests.gd` · `timed_tests.gd` · `provoke_tests.gd` | 의뢰 나무 수 137 → 142 |
| `tests/chain_tests.gd` | `GATED_ONE_OFFS` +3 · `ONE_OFFS` +2 |
| `tests/character_tests.gd` | `KNOWN_SHORT` 열 줄 → 여덟 줄(멧돼지 · 토마소 뺌, 라파엘레 · 오타비아 `to "097"`) |
| 명단 | `counter_art_tests` `PORTRAITS` · `stage_tests` `ASSIGNED` · `second` · `sixth` · `ninth` · 12의 상대 테스트 |
| `tests/story_save.gd` · `story_save_main.gd` · `tools/play-story-ch1.ps1` | 저장 날(2749 — 값이 바뀔 때만) |
| 골든 | `story_walk_100` · `tale_walk_100` · `tale_walk_100_nostory` · `story_walk_500`(두 번 다시 씀) |
| 문서 | `docs/rules/commissions.md` · `day-and-reputation.md`(한 구절씩), `DECISIONS.md`의 2700~2710 겹침 한 줄(2740) |

규칙 갈래(R09 등)가 공용에 먼저 들면 늦게 드는 쪽이 골든을 다시 쓰고 위 수 · 명단을 합친 트리에서 다시 센다.

## 위험

- **W1 날 파일과 꼬리의 어긋남**: 095 쪽 날 파일 넷(76 · 80 · 83 · 85)은 그때의 꼬리 사본이다. 지금 두 나무의 `tail_6` · `tail_b1` · `tail_b3` · `tail_b6`은 의뢰 줄 수가 같다(16 · 14 · 13 · 17 — Grep). 073 쪽이 꼬리 안의 줄을 바꿨다면 T409가 잡는다 — 그 날 파일을 지금 꼬리로 다시 지어(꼬리 복사 + 머리) 고친다(구현자, 보고).
- **W2 띠**: 095c가 보였듯 판 하나가 번갈아 해내는 손의 차례를 밀어 반반 손의 5장 · 엔딩이 움직인다. 띠 안이면 가고(값은 보고), 밖이면 C1이면 커밋 전에, C2면 날을 예비로 옮기기 전에 멈추고 메인에게. 옮겨도 띠 밖이면 `watch_gown`을 빼고 097로 넘기는 길이 남는다(메인이 고름).
- **W3 결정 번호의 맨 인용**: 2700~2710을 계획 번호 없이 적은 옛 줄이 있다(두 계획 문서 · BACKLOG · HANDOFF_BOARDS). 고치지 않고 2740의 한 줄로 가린다. 새로 쓰는 글에서는 계획 번호를 붙인다.
- **W4 저장 날**: 반반 손의 엔딩이 바뀌면 판 S-L-2를 이미 `-Day 82`로 해 본 사용자는 `-Day`가 막힌다(`ValidateSet`). 보고서 4번과 HANDOFF_BOARDS 371행에 새 날을 적는다.
- **W5 12 페루초의 손맛**(v2): 받아냄 8 × 6단은 재지 않았다(봇 단계 0 — T490 줄로). 통계 층의 `hold,watch_gown` 줄에서 채운 시각 평균이 `masterpiece_2` · `relic_2`보다 크게 늦거나(100초 넘음) 채운 판이 절반 아래면, 또는 판 S-L 계열에서 버겁다면 받아냄 8 → 6은 조건 한 칸 + T490 두 줄(`held` · `rash`를 그 자리에서 여섯으로)의 작은 고침(결정 7110 꼴)이다.

## 완료 기준

1. 합침 커밋 C1의 트리에서 `check.ps1 … -Steps storygold500`이 `CHECK: OK`, 다시 센 수가 2742와 같거나 차이가 095 쪽 몫으로 설명됨.
2. V1 · V2의 `band,` · `bandend,` 줄이 여섯 손 모두 띠 안, 골든 날 견줌 `RESULT: OK`(76 · 70), 새 이름이 2750의 집합 안.
3. `INFO T424` ottavia 3(문턱 4, `KNOWN_SHORT` `games 1 · to "097"`), 1막 사람 서른일곱의 판이 모두 셋 이상.
4. 저장 도구의 세 날이 `RESULT: OK`(`ending + 1 = day`).
5. 자리 표의 판 칸이 마지막 `INFO T424`와 같고 BACKLOG 073-2 · 073-3이 닫힘.
6. 마지막 트리에서 `-Steps storygold500`과 `-Full -Long`이 `CHECK: OK`.
